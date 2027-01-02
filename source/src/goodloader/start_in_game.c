// ============================================================================
//  Start In Game
//  Finds the game, puts the mod host into it and watches over it.
//
//  In this file:
//    Start In Game                                61
// ============================================================================

#include "functions.h"

// ============================================================================
//  Start In Game
// ============================================================================

#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/goodloader/start_in_game.s.
void *__cxa_get_globals(void) {
    int value_1;
    void *result;
    void *pointer_1;
    void *pointer_2;

    if (pthread_once(&flag_, __cxxabiv1::construct_))
        abort_message("execute once failure in __cxa_get_globals_fast()");
    result = pthread_getspecific(key_);
    if (!result) {
        pointer_1 = __calloc_with_fallback(1, 16);
        if (!pointer_1)
            abort_message("cannot allocate __cxa_eh_globals");
        pointer_2 = pointer_1;
        value_1 = pthread_setspecific(key_, pointer_1);
        result = pointer_2;
        if (value_1)
            abort_message("_UNKNOWN failure in __cxa_get_globals()");
    }
    return result;
}
#endif

#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/goodloader/start_in_game.s.
void *__cxa_get_globals_fast(void) {
    if (pthread_once(&flag_, __cxxabiv1::construct_))
        abort_message("execute once failure in __cxa_get_globals_fast()");
    return pthread_getspecific(key_);
}
#endif

int64 unwind_phase2(int64 arg_1, const void *pointer_1, uint64 *pointer_2) {
    int value_1, proc_info, value_2;
    char logUnwinding_2;
    uint32 value_3;
    int64 value_5;
    char *text;
    void *pointer_3;
    uint64 buffer_1[64];
    uint64 buffer_2[3];
    int64 (*value_4)(int64, uint64, uint64, uint64 *, void *);
    uint64 buffer_3[6];

    unw_init_local(pointer_1, arg_1);
    if (logUnwinding()) {
        fprintf(__stderrp, "libunwind: unwind_phase2(ex_obj=%p)\n", pointer_2);
        fflush(__stderrp);
    }
    value_1 = __unw_step_stage2(pointer_1);
    if (value_1) {
        while (value_1 >= 0) {
            unw_get_reg(pointer_1, 0xFFFFFFFE, buffer_3);
            proc_info = unw_get_proc_info(pointer_1, buffer_2);
            logUnwinding_2 = logUnwinding();
            if (proc_info) {
                if (logUnwinding_2) {
                    fprintf(__stderrp, "libunwind: unwind_phase2(ex_obj=%p): __unw_get_proc_info failed => _URC_FATAL_PHASE1_ERROR\n",
                            pointer_2);
                    pointer_3 = __stderrp;
                    goto LABEL_34;
                }
                return 2;
            }
            if (logUnwinding_2) {
                if ((uint32)unw_get_proc_name(pointer_1, buffer_1, 512, &value_5) ||
                    (text = (char *)buffer_1, (uint64)(buffer_2[0] + value_5) > buffer_2[1]))
                    text = ".anonymous.";
                if (logUnwinding()) {
                    fprintf(__stderrp,
                            "libunwind: unwind_phase2(ex_obj=%p): start_ip=0x%lx, func=%s, sp=0x%lx, lsda=0x%lx, personality=0x%lx\n",
                            pointer_2, buffer_2[0], text, buffer_3[0], buffer_2[2], value_4);
                    fflush(__stderrp);
                }
            }
            if (value_4) {
                value_2 = value_4(1, 4 * (uint32)(buffer_3[0] == pointer_2[3]) + 2, *pointer_2, pointer_2, pointer_1);
                if (value_2 != 8) {
                    if (value_2 == 7) {
                        if (logUnwinding()) {
                            fprintf(__stderrp, "libunwind: unwind_phase2(ex_obj=%p): _URC_INSTALL_CONTEXT\n", pointer_2);
                            fflush(__stderrp);
                        }
                        if (logUnwinding()) {
                            unw_get_reg(pointer_1, 0xFFFFFFFF, buffer_1);
                            unw_get_reg(pointer_1, 0xFFFFFFFE, buffer_3);
                            if (logUnwinding()) {
                                fprintf(__stderrp, "libunwind: unwind_phase2(ex_obj=%p): re-entering user code with ip=0x%lx, sp=0x%lx\n",
                                        pointer_2, buffer_1[0], buffer_3[0]);
                                fflush(__stderrp);
                            }
                        }
                        unw_resume(pointer_1);
                        return 2;
                    }
                    fprintf(__stderrp, "libunwind: personality function returned unknown result %d\n", value_2);
                    pointer_3 = __stderrp;
                LABEL_34:
                    fflush(pointer_3);
                    return 2;
                }
                if (logUnwinding()) {
                    fprintf(__stderrp, "libunwind: unwind_phase2(ex_obj=%p): _URC_CONTINUE_UNWIND\n", pointer_2);
                    fflush(__stderrp);
                }
                if (buffer_3[0] == pointer_2[3]) {
                    fprintf(__stderrp, "libunwind: %s - %s\n", "unwind_phase2",
                            "during phase1 personality function said it would stop here, but now in phase2 it did not stop here");
                    fflush(__stderrp);
                    abort();
                }
            }
            value_1 = __unw_step_stage2(pointer_1);
            if (!value_1)
                goto LABEL_19;
        }
        value_3 = 2;
        if (!logUnwinding())
            return value_3;
        fprintf(__stderrp, "libunwind: unwind_phase2(ex_obj=%p): __unw_step_stage2 failed => _URC_FATAL_PHASE1_ERROR\n", pointer_2);
        goto LABEL_30;
    }
LABEL_19:
    value_3 = 5;
    if (logUnwinding()) {
        fprintf(__stderrp, "libunwind: unwind_phase2(ex_obj=%p): __unw_step_stage2() reached bottom => _URC_END_OF_STACK\n", pointer_2);
    LABEL_30:
        fflush(__stderrp);
    }
    return value_3;
}

char unwind_phase2_forced(uint128 *pointer_1, uint64 *pointer_2, uint64 *pointer_3,
                          int64 (*pointer_4)(int64, int64, uint64, uint64 *, uint64 *, int64), int64 arg_1) {
    int proc_info, value_1, value_2;
    char result;
    int64 value_3, value_5;
    char *text;
    void *pointer_5;
    uint8 buffer_1[520];
    uint64 buffer_2[3];
    void *pointer_6;
    int64 (*value_4)(int64, int64, uint64, uint64 *, uint64 *, int64);

    value_5 = arg_1;
    value_4 = pointer_4;
    unw_init_local(pointer_2, pointer_1);
    if ((int)__unw_step_stage2(pointer_2) <= 0) {
    LABEL_24:
        if (logUnwinding()) {
            fprintf(__stderrp, "libunwind: unwind_phase2_forced(ex_obj=%p): calling stop function with _UA_END_OF_STACK\n", pointer_3);
            fflush(__stderrp);
        }
        return value_4(1, 26, *pointer_3, pointer_3, pointer_2, value_5);
    }
    while (1) {
        proc_info = unw_get_proc_info(pointer_2, buffer_2);
        result = logUnwinding();
        if (proc_info) {
            if (!result)
                return result;
            fprintf(__stderrp, "libunwind: unwind_phase2_forced(ex_obj=%p): __unw_get_proc_info failed => _URC_END_OF_STACK\n", pointer_3);
            return fflush(__stderrp);
        }
        if (result) {
            if ((uint32)unw_get_proc_name(pointer_2, buffer_1, 512, &value_3) ||
                (text = buffer_1, (uint64)(buffer_2[0] + value_3) > buffer_2[1]))
                text = ".anonymous.";
            if (logUnwinding()) {
                fprintf(__stderrp, "libunwind: unwind_phase2_forced(ex_obj=%p): start_ip=0x%lx, func=%s, lsda=0x%lx, personality=0x%lx\n",
                        pointer_3, buffer_2[0], text, buffer_2[2], pointer_6);
                fflush(__stderrp);
            }
        }
        value_1 = value_4(1, 10, *pointer_3, pointer_3, pointer_2, value_5);
        if (logUnwinding()) {
            fprintf(__stderrp, "libunwind: unwind_phase2_forced(ex_obj=%p): stop function returned %d\n", pointer_3, value_1);
            fflush(__stderrp);
        }
        if (value_1) {
            result = logUnwinding();
            if (!result)
                return result;
            fprintf(__stderrp, "libunwind: unwind_phase2_forced(ex_obj=%p): stopped by stop function\n", pointer_3);
            return fflush(__stderrp);
        }
        pointer_5 = pointer_6;
        if (pointer_6)
            break;
    LABEL_4:
        if ((int)__unw_step_stage2(pointer_2) <= 0)
            goto LABEL_24;
    }
    if (logUnwinding()) {
        fprintf(__stderrp, "libunwind: unwind_phase2_forced(ex_obj=%p): calling personality function %p\n", pointer_3, pointer_5);
        fflush(__stderrp);
    }
    value_2 = ((int64 (*)(int64, int64, uint64, uint64 *, uint64 *))pointer_5)(1, 10, *pointer_3, pointer_3, pointer_2);
    result = logUnwinding();
    if (value_2 == 7) {
        if (result) {
            fprintf(__stderrp, "libunwind: unwind_phase2_forced(ex_obj=%p): personality returned _URC_INSTALL_CONTEXT\n", pointer_3);
            fflush(__stderrp);
        }
        unw_resume(pointer_2);
        goto LABEL_4;
    }
    if (value_2 == 8) {
        if (result) {
            fprintf(__stderrp, "libunwind: unwind_phase2_forced(ex_obj=%p): personality returned _URC_CONTINUE_UNWIND\n", pointer_3);
            fflush(__stderrp);
        }
        goto LABEL_4;
    }
    if (result) {
        fprintf(__stderrp, "libunwind: unwind_phase2_forced(ex_obj=%p): personality returned %d, _URC_FATAL_PHASE2_ERROR\n", pointer_3,
                value_2);
        return fflush(__stderrp);
    }
    return result;
}

#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/goodloader/start_in_game.s.
char logAPIs(void) {
    char result;
    char *text_1;

    if (uint8 == 1)
        return uint8 != 0;
    text_1 = getenv("LIBUNWIND_PRINT_APIS");
    uint8 = 1;
    result = text_1 != 0;
    uint8 = result;
    return result;
}
#endif

#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/goodloader/start_in_game.s.
char logUnwinding(void) {
    char result;
    char *text_1;

    if (uint8 == 1)
        return uint8 != 0;
    text_1 = getenv("LIBUNWIND_PRINT_UNWINDING");
    uint8 = 1;
    result = text_1 != 0;
    uint8 = result;
    return result;
}
#endif

void __noreturn __assert(const char *text_1, const char *text_2, int arg_1, const char *text_3) {
    if (!text_1) {
        fprintf(__stderrp, "Assertion failed: (%s), file %s, line %d.\n", text_3, text_2, arg_1);
        abort();
    }
    fprintf(__stderrp, "Assertion failed: (%s), function %s, file %s, line %d.\n", text_3, text_1, text_2, arg_1);
    abort();
}

#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/goodloader/start_in_game.s.
char *__cxa_allocate_exception(int64 arg_1) {
    char *text_1;
    char *text_2;

    text_1 = (char *)__aligned_malloc_with_fallback((arg_1 + 143) & 0xFFFFFFFFFFFFFFF0LL);
    if (!text_1)
        uint8();
    text_2 = text_1;
    memset(text_1, 0, (arg_1 + 143) & 0xFFFFFFFFFFFFFFF0LL);
    return text_2 + 128;
}
#endif

#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/goodloader/start_in_game.s.
void *__cxa_begin_catch(void *pointer_1) {
    bool isOurExceptionClass;
    int64 value_1;
    int value_2;
    uint32 *globals;
    char *value_3;

    isOurExceptionClass = __isOurExceptionClass(pointer_1);
    globals = __cxa_get_globals();
    value_1 = cxa_exception_from_exception_unwind_exception(pointer_1);
    if (isOurExceptionClass) {
        value_2 = -AT(uint32, value_1, 56);
        if (AT(int, value_1, 56) > 0)
            value_2 = AT(uint32, value_1, 56);
        AT(uint32, value_1, 56) = value_2 + 1;
        if (value_1 != *(uint64 *)globals) {
            AT(uint64, value_1, 48) = *(uint64 *)globals;
            *(uint64 *)globals = value_1;
        }
        --globals[2];
        return *(void **)(value_1 + 88);
    } else {
        if (*(uint64 *)globals)
            uint8();
        value_3 = (char *)pointer_1 + 32;
        *(uint64 *)globals = value_1;
    }
    return value_3;
}
#endif

#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/goodloader/start_in_game.s.
int64 __cxa_init_primary_exception(int64 arg_1, int64 arg_2, int64 arg_3) {
    int64 result;

    *(uint64 *)(arg_1 - 120) = 0;
    *(uint64 *)(arg_1 - 96) = uint8();
    *(uint64 *)(arg_1 - 88) = uint8();
    *(uint64 *)(arg_1 - 112) = arg_2;
    *(uint64 *)(arg_1 - 104) = arg_3;
    result = arg_1 - 128;
    *(uint64 *)(arg_1 - 32) = 0x434C4E47432B2B00LL;
    *(uint64 *)(arg_1 - 24) = exception_cleanup_func;
    return result;
}
#endif

#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/goodloader/start_in_game.s.
uint128 *__cxa_allocate_dependent_exception(void) {
    uint128 *result;

    result = (uint128 *)__aligned_malloc_with_fallback(128);
    if (!result)
        uint8();
    result[6] = 0u;
    result[7] = 0u;
    result[4] = 0u;
    result[5] = 0u;
    result[2] = 0u;
    result[3] = 0u;
    *result = 0u;
    result[1] = 0u;
    return result;
}
#endif

#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/goodloader/start_in_game.s.
void __noreturn __cxa_throw(int64 arg_1, int64 arg_2, int64 arg_3) {
    int64 inited;
    uint32 *globals;

    globals = __cxa_get_globals();
    ++globals[2];
    inited = __cxa_init_primary_exception(arg_1, arg_2, arg_3);
    AT(uint64, inited, 8) = 1;
    _Unwind_RaiseException((uint64 *)(inited + 96));
    failed_throw(inited);
}
#endif

#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/goodloader/start_in_game.s.
int64 __cxa_end_catch(void) {
    int64 result, value_1, value_4, value_5, value_7;
    int value_2, value_3, value_6;
    void (*value_8)(int64);

    result = (int64)__cxa_get_globals_fast();
    value_1 = *(uint64 *)result;
    if (!*(uint64 *)result)
        return result;
    if (AT(uint64, value_1, 96) >> 8 != 0x434C4E47432B2BLL) {
        value_4 = result;
        _Unwind_DeleteException((uint64 *)(value_1 + 96));
        result = value_4;
        value_5 = 0;
        goto LABEL_7;
    }
    value_2 = AT(uint32, value_1, 56);
    if (value_2 < 0) {
        value_6 = value_2 + 1;
        AT(uint32, value_1, 56) = value_6;
        if (value_6)
            return result;
        value_5 = AT(uint64, value_1, 48);
    LABEL_7:
        *(uint64 *)result = value_5;
        return result;
    }
    value_3 = value_2 - 1;
    AT(uint32, value_1, 56) = value_3;
    if (!value_3) {
        *(uint64 *)result = AT(uint64, value_1, 48);
        if (AT(uint8, value_1, 96) == 1) {
            value_7 = AT(uint64, value_1, 8) - 128LL;
            result = __aligned_free_with_fallback((int64 *)value_1);
            value_1 = value_7;
        }
        if (!_InterlockedDecrement64((volatile int64 *)(value_1 + 8))) {
            value_8 = *(void (**)(int64))(value_1 + 24);
            if (value_8)
                value_8(value_1 + 128);
            return __aligned_free_with_fallback((int64 *)value_1);
        }
    }
    return result;
}
#endif

#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/goodloader/start_in_game.s.
int64 __cxa_decrement_exception_refcount(int64 arg_1) {
    int64 result;
    void (*value_1)(int64);

    if (arg_1 && !_InterlockedDecrement64((volatile int64 *)(arg_1 - 120))) {
        value_1 = *(void (**)(int64))(arg_1 - 104);
        if (value_1)
            value_1(arg_1);
        return __aligned_free_with_fallback((int64 *)(arg_1 - 128));
    }
    return result;
}
#endif

struct type_info *__cxa_current_exception_type(void) {
    int64 value_1;
    int64 *globals_fast;

    globals_fast = (int64 *)__cxa_get_globals_fast();
    if (globals_fast && (value_1 = *globals_fast) != 0 && AT(uint64, value_1, 96) >> 8 == 0x434C4E47432B2BLL)
        return *(struct type_info **)(value_1 + 16);
    else
        return 0;
}

#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/goodloader/start_in_game.s.
void __noreturn __cxa_rethrow(void) {
    int64 value_1;
    uint64 value_2;
    uint32 *globals;

    globals = __cxa_get_globals();
    value_1 = *(uint64 *)globals;
    if (*(uint64 *)globals) {
        value_2 = AT(uint64, value_1, 96) & 0xFFFFFFFFFFFFFF00LL;
        if (value_2 == 0x434C4E47432B2B00LL) {
            AT(uint32, value_1, 56) = -AT(uint32, value_1, 56);
            ++globals[2];
        } else {
            *(uint64 *)globals = 0;
        }
        _Unwind_RaiseException((uint64 *)(value_1 + 96));
        __cxa_begin_catch((void *)(value_1 + 96));
        if (value_2 == 0x434C4E47432B2B00LL)
            uint8(*(void (**)(void))(value_1 + 40));
    }
    uint8();
}
#endif

int64 __cxa_current_primary_exception(void) {
    int64 value_1;
    uint64 value_2;
    int64 *globals_fast;

    globals_fast = (int64 *)__cxa_get_globals_fast();
    if (!globals_fast)
        return 0;
    value_1 = *globals_fast;
    if (!value_1)
        return 0;
    value_2 = AT(uint64, value_1, 96);
    if (value_2 >> 8 != 0x434C4E47432B2BLL)
        return 0;
    if ((uint8)value_2 == 1)
        value_1 = AT(uint64, value_1, 8) - 128LL;
    _InterlockedIncrement64((volatile int64 *)(value_1 + 8));
    return value_1 + 128;
}

#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/goodloader/start_in_game.s.
void *__cxa_rethrow_primary_exception(int64 arg_1) {
    int64 value_1;
    void *result;
    uint64 *pointer_1;
    uint64 *pointer_2;
    uint32 *globals;

    if (arg_1) {
        value_1 = __aligned_malloc_with_fallback(128);
        if (!value_1)
            uint8();
        pointer_1 = (uint64 *)value_1;
        *(uint128 *)value_1 = 0u;
        AT(uint128, value_1, 16) = 0u;
        AT(uint128, value_1, 96) = 0u;
        AT(uint128, value_1, 112) = 0u;
        AT(uint128, value_1, 64) = 0u;
        AT(uint128, value_1, 80) = 0u;
        AT(uint128, value_1, 32) = 0u;
        AT(uint128, value_1, 48) = 0u;
        AT(uint64, value_1, 8) = arg_1;
        pointer_2 = (uint64 *)(value_1 + 96);
        _InterlockedIncrement64((volatile int64 *)(arg_1 - 120));
        AT(uint64, value_1, 16) = *(uint64 *)(arg_1 - 112);
        AT(uint64, value_1, 32) = uint8();
        pointer_1[5] = uint8();
        pointer_1[12] = 0x434C4E47432B2B01LL;
        globals = __cxa_get_globals();
        ++globals[2];
        pointer_1[13] = dependent_exception_cleanup;
        _Unwind_RaiseException(pointer_2);
        return __cxa_begin_catch(pointer_2);
    }
    return result;
}
#endif

#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/goodloader/start_in_game.s.
int64 __dynamic_cast(void *this, int64 arg_1, int64 arg_2, void *pointer_1) {
    void *value_1;
    bool value_2;
    void *pointer_2;
    int64 result;
    void *pointer_3;
    void *value_3;
    void *value_4;

    dyn_cast_get_derived_info(&pointer_3, this);
    value_1 = value_3;
    value_2 = is_equal(value_3, arg_2, 0);
    pointer_2 = pointer_3;
    if (value_2)
        return dyn_cast_to_derived(this, pointer_3, arg_1, arg_2, value_4, pointer_1);
    result = dyn_cast_try_downcast(this, pointer_3, arg_2, value_1, pointer_1);
    if (!result)
        return dyn_cast_slow(this, pointer_2, arg_1, arg_2, value_1, pointer_1);
    return result;
}
#endif

#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/goodloader/start_in_game.s.
int __cxa_guard_acquire(void *pointer_1) {
    int64 value_1;
    char value_2;

    LOW32(value_1) = 0;
    if (!*(uint8 *)pointer_1) {
        if (pthread_mutex_lock(&data_672768))
            abort_message("%s failed to acquire mutex", "__cxa_guard_acquire");
        while (1) {
            value_2 = *((uint8 *)pointer_1 + 1);
            if ((value_2 & 2) == 0)
                break;
            *((uint8 *)pointer_1 + 1) = value_2 | 4;
            pthread_cond_wait(&uint8, &data_672768);
        }
        if (value_2 != 1)
            *((uint8 *)pointer_1 + 1) = 2;
        if (pthread_mutex_unlock(&data_672768))
            abort_message("%s failed to release mutex", "__cxa_guard_acquire");
        return value_2 != 1;
    }
    return value_1;
}
#endif

#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/goodloader/start_in_game.s.
void __cxa_guard_release(void *pointer_1) {
    char value_1;
    char *text;

    *(uint8 *)pointer_1 = 1;
    if (pthread_mutex_lock(&data_672768)) {
        text = "%s failed to acquire mutex";
        goto LABEL_9;
    }
    value_1 = *((uint8 *)pointer_1 + 1);
    *((uint8 *)pointer_1 + 1) = 1;
    if (pthread_mutex_unlock(&data_672768))
        abort_message("%s failed to release mutex");
    if ((value_1 & 4) != 0 && pthread_cond_broadcast(&uint8)) {
        text = "%s failed to broadcast";
    LABEL_9:
        abort_message(text);
    }
}
#endif

#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/goodloader/start_in_game.s.
void __cxa_guard_abort(void *pointer_1) {
    char value_1;
    char *text;

    if (pthread_mutex_lock(&data_672768)) {
        text = "%s failed to acquire mutex";
        goto LABEL_9;
    }
    value_1 = *((uint8 *)pointer_1 + 1);
    *((uint8 *)pointer_1 + 1) = 0;
    if (pthread_mutex_unlock(&data_672768))
        abort_message("%s failed to release mutex");
    if ((value_1 & 4) != 0 && pthread_cond_broadcast(&uint8)) {
        text = "%s failed to broadcast";
    LABEL_9:
        abort_message(text);
    }
}
#endif

#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/goodloader/start_in_game.s.
int64 main(double amount_1) {
    uint32 value_1, game;
    int value_2, value_3, fw_version, value_10, value_11;
    char value_4;
    int64 value_5, value_8, value_9, value_12;
    int64 value_6;
    BOOL value_7;
    Vec128 vector_1, vector_2, vector_3;
    int128 wide_1, wide_2;
    uint64 value_13;
    char *text_1;
    char *text_2;
    void *pointer_1;
    void *pointer_2;
    void *pointer_3;
    void *pointer_4;
    char *text_3;
    char *text_4;
    char *text_5;
    char *text_6;
    uint32 *pointer_5;
    int128 wide_3; // rdx OVERLAPPED
    uint32 value_14;
    char *text_7;
    int64 value_15;
    int *pointer_6;
    int value_16;
    char value_17;
    char *text_8;
    int *pointer_7;
    char value_18;
    bool value_19;
    char value_20;
    uint8 value_21;
    uint8 value_22;
    char value_23;
    char value_24;
    char value_25;
    char value_26;
    uint8 value_27;
    uint8 value_28;
    uint8 value_29;
    uint32 value_30;
    char *text_9;
    int64 value_31;
    int *pointer_8;
    int value_32;
    char value_33;
    char *text_10;
    int *pointer_9;
    char value_34;
    char value_35;
    uint8 value_36;
    uint8 value_37;
    char value_38;
    char value_39;
    char value_40;
    char value_41;
    uint8 value_42;
    uint8 value_43;
    uint8 value_44;
    char *text_11;
    int value_45;
    int value_46;
    int value_47;
    char value_48;
    uint32 value_49;
    char *text;
    int value_50;
    uint64 value_51;
    char *text_12;
    uint64 value_52;
    char *text_13;
    char *text_14;
    uint32 *mod_2;
    int suspected_2;
    char *text_15;
    char *text_16;
    uint64 value_53;
    int suspected_3;
    char *text_17;
    Vec128 vector_4;
    Vec256 vector_5;
    int64 value_54;
    int64 value_55;
    int64 value_56;
    Vec128 vector_6;
    Vec256 vector_7;
    int128 wide_4;
    Vec256 vector_8;
    int suspected_4;
    int value_57;
    int suspected_5;
    char *text_18;
    int64 value_58;
    int value_59;
    int value_60;
    int value_61;
    int value_62;
    int64 value_63;
    int value_64;
    int serve_reads_2;
    int value_65;
    uint32 value_66;
    char value_67;
    int value_68;
    int64 value_69;
    int64 value_70;
    uint64 value_71;
    int value_72;
    bool mem_write_2;
    int64 *pointer_10;
    char *text_19;
    int64 text_20;
    int mem_write_3;
    int64 value_73;
    char *text_21;
    int64 value_74;
    uint32 value_75;
    uint32 value_76;
    int64 value_77;
    int64 value_78;
    Vec256 vector_9;
    int64 value_79;
    int64 value_80;
    int gate_add_2;
    uint32 value_81;
    uint32 value_82;
    int64 value_83;
    int64 value_84;
    int128 wide_5;
    int128 wide_6;
    Vec256 vector_10;
    int64 text_22;
    char *text_23;
    int value_85;
    bool value_86;
    uint64 value_87;
    int mem_write_4;
    int64 value_88;
    float amount_2;
    int64 value_89;
    uint64 value_90;
    int64 value_91;
    uint64 value_92;
    int64 value_93;
    uint32 value_94;
    void *pointer_11;
    void *pointer_12;
    char *text_24;
    char *text_25;
    int value_95;
    char *text_26;
    uint64 value_96;
    uint64 current_can_enter_since;
    int install_2;
    int64 value_97;
    char *text_27;
    int mode;
    char value_98;
    int64 value_99;
    char **pointer_13;
    int64 value_100;
    uint32 value_101;
    uint32 value_102;
    int64 value_103;
    int64 value_104;
    int128 wide_7;
    int128 wide_8;
    Vec256 vector_11;
    char *text_28;
    int128 wide_9;
    int128 wide_10;
    Vec256 vector_12;
    char *text_29;
    int128 wide_11;
    int128 wide_12;
    Vec256 vector_13;
    char *text_30;
    int128 wide_13;
    int128 wide_14;
    Vec256 vector_14;
    char *text_31;
    int128 wide_15;
    int128 wide_16;
    Vec256 vector_15;
    char *text_32;
    int128 wide_17;
    int128 wide_18;
    Vec256 vector_16;
    int64 value_105;
    int64 current_base_glob;
    uint64 value_106;
    uint32 value_107;
    int64 value_108;
    int64 value_109;
    uint32 value_110;
    uint32 value_111;
    int64 value_112;
    int64 value_113;
    int64 value_114;
    uint32 value_115;
    int64 value_116;
    uint32 value_117;
    int64 value_118;
    int64 value_119;
    int64 value_120;
    int64 value_121;
    char value_122;
    int64 value_123;
    char **pointer_14;
    uint32 value_124;
    uint32 value_125;
    int64 value_126;
    int64 value_127;
    char *text_33;
    int mod_roots_2;
    int value_128;
    uint32 value_129;
    int64 value_130;
    int value_131;
    uint32 value_132;
    uint32 value_133;
    int64 value_134;
    int64 value_135;
    int64 i;
    int64 value_136;
    uint32 value_137;
    int game_2;
    uint64 value_138;
    char *text_34;
    int value_139;
    int64 value_140;
    int value_141;
    int value_142;
    int value_143;
    char *text_35;
    uint64 value_144;
    char *mod_3;
    BOOL home;
    int64 value_145;
    char *text_36;
    char *mod_4;
    int128 wide_19;
    int128 wide_20;
    int128 wide_21;
    int64 value_146;
    uint32 value_147;
    uint32 value_148;
    int64 value_149;
    int64 value_150;
    uint32 value_151;
    char *mod_5;
    int *pointer_15;
    char *text_37;
    char *left_out_2;
    char *mod_6;
    char *mod_7;
    int *pointer_16;
    char *text_38;
    char *mod_8;
    int64 value_152;
    char *text_39;
    char **pointer_17;
    char *text_40;
    uint32 value_153;
    uint32 value_154;
    int64 value_155;
    int64 value_156;
    char *text_41;
    char *text_42;
    char *text_43;
    char *text_44;
    char *text_45;
    Vec256 vector_17;
    Vec256 vector_18;
    char value_157;
    int64 value_158;
    uint64 value_159;
    uint32 value_160;
    uint32 value_161;
    int64 value_162;
    int64 value_163;
    char **current_g_game;
    char *text_46;
    bool only_runs_2;
    char *text_47;
    int only_runs_3;
    uint64 value_164;
    uint64 value_165;
    int data_marks_seen_2;
    int data_marks_seen_3;
    int64 page_tables_2;
    int64 value_166;
    char *text_48;
    int value_167;
    char *current_g_mods;
    int64 value_168;
    int64 value_169;
    char *current_g_mods_2;
    char *text_49;
    int value_170;
    char *current_g_mods_3;
    int64 value_171;
    int64 value_172;
    char *text_50;
    int value_173;
    char *current_g_mods_4;
    int64 value_174;
    int64 value_175;
    char *text_51;
    int value_176;
    char *current_g_mods_5;
    int64 j;
    char *text_52;
    char *text_53;
    char *text_54;
    char *text_55;
    char *text_56;
    char fd;
    uint32 fda;
    char fdb;
    int fdc;
    int fdd;
    char *text_57;
    uint32 value_177;
    uint32 value_178;
    int value_179;
    int value_180;
    char *text_58;
    char *text_59;
    char *s2;
    char *s2a;
    bool s2b;
    int s2c;
    uint32 value_181;
    uint64 value_182;
    int value_183;
    char *text_60;
    int64 value_184;
    int value_185;
    int value_186;
    int value_187;
    char *text_61;
    void *ptr;
    int64 value_188;
    int64 value_189;
    uint32 *pointer_18;
    char value_190;
    int value_191;
    int64 value_192;
    char buffer_1[48];
    int128 wide_22;
    Vec256 vector_19;
    Vec256 vector_20;
    Vec256 vector_21;
    Vec256 vector_22;
    Vec256 vector_23;
    Vec256 vector_24;
    Vec256 vector_25;
    Vec256 vector_26;
    Vec256 vector_27;
    Vec256 vector_28;
    Vec256 vector_29;
    Vec256 vector_30;
    Vec256 vector_31;
    Vec256 vector_32;
    Vec128 vector_33;
    Vec256 vector_34;
    Vec256 vector_35;
    Vec256 vector_36;
    char src[48];
    char buffer_2[464];
    char s[584];

    // Never set in the original either: leftovers of the registers.
    value_9 = 0;
    value_77 = 0;
    value_78 = 0;
    value_83 = 0;
    value_84 = 0;
    value_103 = 0;
    value_104 = 0;
    value_108 = 0;
    value_109 = 0;
    value_112 = 0;
    value_113 = 0;
    value_118 = 0;
    value_119 = 0;
    value_126 = 0;
    value_127 = 0;
    value_134 = 0;
    value_135 = 0;
    value_149 = 0;
    value_150 = 0;
    value_155 = 0;
    value_156 = 0;
    value_162 = 0;
    value_163 = 0;
    value_1 = 1;
    setvbuf(__stdoutp, 0, 1, 0);
    signal(13, (char *)0x0LL + 1);
    atexit(kernel_rest);
    signal(1, rest_and_die);
    signal(2, rest_and_die);
    signal(3, rest_and_die);
    signal(4, rest_and_die);
    signal(6, rest_and_die);
    signal(8, rest_and_die);
    signal(10, rest_and_die);
    signal(11, rest_and_die);
    signal(15, rest_and_die);
    value_2 = socket(2, 1, 0);
    if (value_2 < 0)
        goto LABEL_14;
    amount_1 = 0.0;
    value_3 = value_2;
    *(uint128 *)buffer_1 = 0u;
    buffer_1[1] = 2;
    *(uint16 *)&buffer_1[2] = 4381;
    *(uint32 *)&buffer_1[4] = 16777343;
    if (bind(value_2, buffer_1, 0x10u)) {
        usleep(0x186A0u);
        if (bind(value_3, buffer_1, 0x10u)) {
            usleep(0x186A0u);
            if (bind(value_3, buffer_1, 0x10u)) {
                usleep(0x186A0u);
                if (bind(value_3, buffer_1, 0x10u)) {
                    usleep(0x186A0u);
                    if (bind(value_3, buffer_1, 0x10u)) {
                        usleep(0x186A0u);
                        if (bind(value_3, buffer_1, 0x10u)) {
                            usleep(0x186A0u);
                            if (bind(value_3, buffer_1, 0x10u)) {
                                usleep(0x186A0u);
                                if (bind(value_3, buffer_1, 0x10u)) {
                                    usleep(0x186A0u);
                                    if (bind(value_3, buffer_1, 0x10u)) {
                                        usleep(0x186A0u);
                                        if (bind(value_3, buffer_1, 0x10u)) {
                                            usleep(0x186A0u);
                                        LABEL_14:
                                            notice("already running.", amount_1);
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
    }
    if (listen(value_3, 1))
        goto LABEL_14;
    sceKernelSetProcessName("GoodLoader.elf");
    value_4 = 1;
    value_5 = 0;
    do {
        fd = value_4;
        text_57 = kKinds[value_5];
        snprintf((char *)&vector_34, 0x80u, "/data/leonida/mods/thirdparty/%s", text_57);
        snprintf(buffer_1, 0x100u, "%s", (char *)&vector_34);
        text_1 = strchr(&buffer_1[1], 47);
        if (text_1) {
            text_2 = text_1;
            do {
                *text_2 = 0;
                mkdir(buffer_1, 0x1FFu);
                *text_2 = 47;
                text_2 = strchr(text_2 + 1, 47);
            } while (text_2);
        }
        mkdir(buffer_1, 0x1FFu);
        snprintf((char *)&vector_34, 0x80u, "/data/leonida/mods/thirdparty/%s/README.txt", text_57);
        memset(&vector_19, 0, sizeof(vector_19));
        wide_22 = 0u;
        memset(buffer_1, 0, sizeof(buffer_1));
        pointer_1 = fopen((char *)&vector_34, "rb");
        if (!pointer_1) {
            if (*__error() != 2)
                goto LABEL_16;
        LABEL_27:
            pointer_3 = fopen((char *)&vector_34, "wb");
            if (pointer_3) {
                pointer_4 = pointer_3;
                fwrite("GoodLoader 0.1: PC mods for GTA VI on the PS5\r\n"
                       "\r\n"
                       "What to copy\r\n"
                       "- Unpack the mod on your computer and copy its .asi or .dll file here.\r\n"
                       "- The folder with the same name as the file goes beside it: Example.asi and Example/.\r\n"
                       "- A mod that comes as folders named mods, plugins, scripts or packages: make one folder with the name of the mod "
                       "here and put them into it.\r\n"
                       "- A Lua mod, that is a folder with a main.lua in it, goes here as it is. ViceMenu.asi or ViceLua.asi runs it.\r\n"
                       "- Not needed: installers, .exe files, ViceHook.dll, vise_core.dll, xinput1_4.dll.\r\n"
                       "- The folders asi and dll are equal, a file works in either of them. A USB drive works too: "
                       "leonida/mods/thirdparty/asi and leonida/mods/thirdparty/dl"
                       "l on the drive.\r\n"
                       "- Mods start with the game. After a change close the game and open it again.\r\n"
                       "\r\n"
                       "On and off\r\n"
                       "- /data/leonida/mods/thirdparty/switches.cfg has one line per mod: write on or off behind its name.\r\n"
                       "- A mod that closes the game is switched off by itself, its line then says crashed. Write on to try it again.\r\n"
                       "- /data/leonida/mods/thirdparty/state.txt says what became of every mod.\r\n"
                       "\r\n"
                       "What a mod saves\r\n"
                       "- Settings and other files that a mod writes go into its own folder here, as on a PC. What belongs to no mod is in "
                       "/data/leonida/mods/thirdparty/.good"
                       "loader/saves.\r\n"
                       "\r\n"
                       "Logs\r\n"
                       "- /data/leonida/logs/goodloader.log, and one file per mod in /data/leonida/logs/goodloader/\r\n"
                       "\r\n"
                       "GoodLoader is based on VIModLoader by flashierpeak (GPL-3.0).\r\n",
                       0x5ADu, 1u, pointer_3);
                fclose(pointer_4);
            }
            goto LABEL_16;
        }
        pointer_2 = pointer_1;
        LOW32(value_6) = 0;
        if (fgets(buffer_1, 96, pointer_1) &&
            !(*(uint64 *)buffer_1 ^ 0x64616F4C646F6F47LL | *(uint64 *)&buffer_1[3] ^ 0x20726564616F4C64LL))
            value_6 = strstr(buffer_1, ": PC mods for GTA VI on the PS5") != 0;
        fclose(pointer_2);
        if (value_6)
            goto LABEL_27;
    LABEL_16:
        value_5 = 1;
        value_4 = 0;
    } while ((fd & 1) != 0);
    strcpy(buffer_1, "/data/leonida/mods/thirdparty/.goodloader/saves");
    text_3 = strchr(&buffer_1[1], 47);
    if (text_3) {
        text_4 = text_3;
        do {
            *text_4 = 0;
            mkdir(buffer_1, 0x1FFu);
            *text_4 = 47;
            text_4 = strchr(text_4 + 1, 47);
        } while (text_4);
    }
    mkdir(buffer_1, 0x1FFu);
    strcpy(buffer_1, "/data/leonida/logs/goodloader");
    text_5 = strchr(&buffer_1[1], 47);
    if (text_5) {
        text_6 = text_5;
        do {
            *text_6 = 0;
            mkdir(buffer_1, 0x1FFu);
            *text_6 = 47;
            text_6 = strchr(text_6 + 1, 47);
        } while (text_6);
    }
    mkdir(buffer_1, 0x1FFu);
    fw_version = kernel_get_fw_version();
    value_7 = 0;
    say("GoodLoader 0.1 (GPL-3.0, see README), firmware %08x\n", fw_version);
    pthread_mutex_lock(&g_say_lock);
    say_write(g_say_all, 1);
    say_write(data_672e38, 0);
    pthread_mutex_unlock(&g_say_lock);
    prepare_begin(&kPrepareHooks, "/data/leonida/mods/thirdparty/.goodloader/converted");
    g_loose_refused = (int64)prepare_refused;
    if ((int)find_game(-1) < 0) {
        list_mods();
        notice("version 0.1 is ready.\nMods folder: /data/leonida/mods/thirdparty%s", tell_needs_text);
    }
    value_8 = (uint32)getpid();
    g_own_authid = kernel_get_ucred_authid(value_8);
    if (g_own_authid)
        value_7 = kernel_get_ucred_caps((uint32)value_8, &g_own_caps, value_9) == 0;
    g_own_known = value_7;
    say("waiting for the game\n");
    pthread_mutex_lock(&g_say_lock);
    say_write(g_say_all, 1);
    say_write(data_672e38, 0);
    pthread_mutex_unlock(&g_say_lock);
    unlink("/data/leonida/mods/thirdparty/.goodloader/stop");
    if (!unlink("/data/leonida/mods/thirdparty/.goodloader/stop")) {
        text_56 = (char *)&data_d2228;
        goto LABEL_665;
    }
    vector_1.m128i_i32[0] = 2;
    vector_1.m128i_i32[1] = 2;
    vector_1.m128i_i32[2] = 2;
    vector_1.m128i_i32[3] = 2;
    vector_3.m128i_i32[0] = 2;
    vector_3.m128i_i32[1] = 2;
    vector_3.m128i_i32[2] = 2;
    vector_3.m128i_i32[3] = 2;
    LOW32(wide_1) = 2;
    DWORD1(wide_1) = 2;
    DWORD2(wide_1) = 2;
    HIGH32(wide_1) = 2;
    vector_2 = vector_3;
    value_10 = -1;
    fda = -1;
    value_181 = -1;
    value_179 = -1;
    value_187 = 0;
    value_185 = 0;
    value_192 = KERNEL_OFFSET_PROC_P_PID;
    vector_33 = vector_1;
    *(Vec128 *)vector_35.m256_f32 = vector_3;
    *(uint128 *)&vector_35.m256_f32[4] = wide_1;
    while (2) {
        clock_gettime(4, buffer_1);
        game = find_game(value_10);
        if (value_10 <= 0 || (int)game > 0) {
            wide_2 = 0x431BDE82D7B634DBuLL;
            LOW32(wide_2) = -1;
            s2 = 0;
            if ((int)game <= 0)
                game = -1;
            goto LABEL_51;
        }
        BYTE8(wide_2) = 1;
        if (game == -2) {
            game = value_10;
            goto LABEL_220;
        }
        clock_gettime(4, buffer_1);
        s2 = (char *)(1000LL * *(uint64 *)buffer_1 + *(uint64 *)&buffer_1[8] / 0xF4240uLL);
        kernel_rest();
        usleep(0x3D090u);
        LOW32(wide_2) = find_game(value_10);
        game = wide_2;
        if ((int)wide_2 > 0) {
        LABEL_51:
            value_177 = game;
            BYTE8(wide_2) = game == value_10;
            if (game == value_10)
                goto LABEL_216;
            if (!g_run[0])
                goto LABEL_215;
            value_11 = -1;
            *(uint128 *)vector_34.m256_f32 = block_cfdb0;
            if (fd >= 0) {
                LOW32(wide_2) = kevent((uint32)fd, 0, 0, buffer_1, 1, &vector_34);
                if ((uint32)wide_2 == 1) {
                    value_11 = -1;
                    if (*(int *)&buffer_1[12] < 0)
                        value_11 = *(uint32 *)&buffer_1[16];
                } else {
                    value_11 = -1;
                }
            }
            value_12 = long_670270;
            if (long_670270) {
                if (LOW32(ymmword_6702D8.m256_f32[0])) {
                    if (int_6702b0 || (LOW32(wide_2) = 0, long_670298) && (uint64)&s2[-long_670298] <= 0x1388) {
                        LOW32(wide_2) = 3000;
                        LOW8(wide_2) = long_670290 <= (uint64)(long_670280 + 3000);
                    }
                } else {
                    LOW8(wide_2) = (uint64)&s2[-long_670280] >= 0xBB9;
                }
            } else {
                LOW32(wide_2) = 0;
            }
            value_13 = (uint64)&s2[-long_670278];
            pointer_5 = (uint32 *)LOW32(ymmword_6702B8.m256_f32[0]);
            LOW32(value_188) = wide_2;
            if (!LOW32(ymmword_6702B8.m256_f32[0]))
                pointer_5 = (uint32 *)LOW32(ymmword_6702B8.m256_f32[1]);
            wide_3 = value_13 >> 3;
            *(int128 *)((char *)&wide_3 - 8) = 0x20C49BA5E353F7CFuLL;
            pointer_18 = pointer_5;
            value_182 = (uint64)&s2[-long_670278];
            ptr = (void *)((wide_3 * (uint128)0x20C49BA5E353F7CFuLL) >> 64);
            value_14 = LOW8(ymmword_6702B8.m256_f32[3]) - 1;
            if (value_14 > 0x1F || g_code_count <= 0) {
                text_61 = 0;
            } else {
                text_7 = (char *)&data_6b2f31;
                value_15 = 0;
                value_189 = long_670270;
                value_186 = value_11;
                pointer_6 = &g_run[48 * value_14 + 108];
                while (1) {
                    value_16 = 0;
                    value_17 = *((uint8 *)&g_code + 100 * value_15);
                    if (value_17) {
                        text_8 = text_7;
                        pointer_7 = pointer_6;
                        while (1) {
                            value_18 = value_17;
                            if (value_17 == 92)
                                value_18 = 47;
                            value_19 = (uint8)(value_17 - 65) < 0x1Au;
                            value_20 = *(uint8 *)pointer_7;
                            value_21 = value_17 | 0x20;
                            if (!value_19)
                                value_21 = value_18;
                            value_22 = value_20 - 65;
                            value_23 = value_20 | 0x20;
                            if (value_20 == 92)
                                value_20 = 47;
                            value_19 = value_22 < 0x1Au;
                            value_24 = value_23;
                            if (!value_19)
                                value_24 = value_20;
                            if (value_21 != value_24)
                                break;
                            value_17 = *text_8;
                            pointer_7 = (int *)((char *)pointer_7 + 1);
                            ++text_8;
                            if (!value_17)
                                goto LABEL_92;
                        }
                        value_16 = value_21;
                    } else {
                        pointer_7 = pointer_6;
                    }
                LABEL_92:
                    value_25 = *(uint8 *)pointer_7;
                    value_26 = *(uint8 *)pointer_7;
                    value_27 = *(uint8 *)pointer_7 - 65;
                    value_28 = value_26 | 0x20;
                    if (value_25 == 92)
                        value_25 = 47;
                    value_19 = value_27 < 0x1Au;
                    value_29 = value_28;
                    if (!value_19)
                        value_29 = value_25;
                    if (value_16 == value_29)
                        break;
                    ++value_15;
                    text_7 += 100;
                    if (value_15 == g_code_count) {
                        text_61 = 0;
                        goto LABEL_101;
                    }
                }
                text_61 = &g_mods[664 * *((int *)&g_code + 25 * value_15 + 24)];
            LABEL_101:
                value_13 = (uint64)&s2[-long_670278];
                LOW8(pointer_5) = (uint8)pointer_18;
                value_11 = value_186;
                value_12 = value_189;
            }
            value_30 = (uint8)pointer_5 - 1;
            if (value_30 > 0x1F || g_code_count <= 0) {
                text_11 = 0;
            } else {
                text_9 = (char *)&data_6b2f31;
                value_31 = 0;
                value_189 = value_12;
                value_186 = value_11;
                pointer_8 = &g_run[48 * value_30 + 108];
                while (1) {
                    value_32 = 0;
                    value_33 = *((uint8 *)&g_code + 100 * value_31);
                    if (value_33) {
                        text_10 = text_9;
                        pointer_9 = pointer_8;
                        while (1) {
                            value_34 = value_33;
                            if (value_33 == 92)
                                value_34 = 47;
                            value_19 = (uint8)(value_33 - 65) < 0x1Au;
                            value_35 = *(uint8 *)pointer_9;
                            value_36 = value_33 | 0x20;
                            if (!value_19)
                                value_36 = value_34;
                            value_37 = value_35 - 65;
                            value_38 = value_35 | 0x20;
                            if (value_35 == 92)
                                value_35 = 47;
                            value_19 = value_37 < 0x1Au;
                            value_39 = value_38;
                            if (!value_19)
                                value_39 = value_35;
                            if (value_36 != value_39)
                                break;
                            value_33 = *text_10;
                            pointer_9 = (int *)((char *)pointer_9 + 1);
                            ++text_10;
                            if (!value_33)
                                goto LABEL_120;
                        }
                        value_32 = value_36;
                    } else {
                        pointer_9 = pointer_8;
                    }
                LABEL_120:
                    value_40 = *(uint8 *)pointer_9;
                    value_41 = *(uint8 *)pointer_9;
                    value_42 = *(uint8 *)pointer_9 - 65;
                    value_43 = value_41 | 0x20;
                    if (value_40 == 92)
                        value_40 = 47;
                    value_19 = value_42 < 0x1Au;
                    value_44 = value_43;
                    if (!value_19)
                        value_44 = value_40;
                    if (value_32 == value_44)
                        break;
                    ++value_31;
                    text_9 += 100;
                    if (value_31 == g_code_count) {
                        text_11 = 0;
                        goto LABEL_129;
                    }
                }
                text_11 = &g_mods[664 * *((int *)&g_code + 25 * value_31 + 24)];
            LABEL_129:
                value_13 = (uint64)&s2[-long_670278];
                value_11 = value_186;
                value_12 = value_189;
            }
            if (value_11 < 0) {
                value_45 = 9;
                if (value_13 < 0xEA60)
                    goto LABEL_140;
            } else {
                value_45 = 0;
                value_46 = value_11 & 0x7F;
                if (value_46 != 127) {
                    if (value_11 == 19)
                        value_46 = 0;
                    value_45 = value_46;
                }
                if (value_13 < 0xEA60) {
                LABEL_140:
                    value_47 = 2 * (int_6702a4 == 0) + 1;
                    if (!text_61)
                        value_47 = 3;
                    if (int_6702a4) {
                    LABEL_143:
                        vector_1.m128i_i64[0] = 0x6E20736920776F68LL;
                        strcpy(buffer_1, "how is not known");
                        buffer_1[17] = 0;
                        *(uint16 *)&buffer_1[18] = 0;
                        *(uint32 *)&buffer_1[20] = 0;
                        *(uint64 *)&buffer_1[24] = 0;
                        if (value_11 >= 0) {
                            value_48 = value_11;
                            value_49 = (uint32)value_11 >> 8;
                            text = "signal %d";
                            value_50 = value_48 & 0x7F;
                            if (value_50)
                                value_49 = value_50;
                            else
                                text = "exit %d";
                            snprintf(buffer_1, 0x20u, text, value_49, 2.973270616528118e222, *(double *)vector_2.m128i_i64);
                            value_12 = long_670270;
                        }
                        value_51 = (uint64)ptr >> 4;
                        if (value_12) {
                            text_12 = (char *)&data_d2228;
                            value_52 = (uint64)ptr >> 4;
                            if ((uint8)value_188)
                                text_12 = ", under the console's own menu";
                            if (!LOW32(ymmword_6702D8.m256_f32[0]))
                                text_12 = ", and it has never asked whether it is covered";
                            text_13 = "no mod is named";
                            if (value_47 == 1)
                                text_13 = "a mod is named";
                            if (!value_47)
                                text_13 = "a clean end";
                            say_for(0, "the game ended %u s after the mods were started: %s, last drawing %u ms before%s, %s", value_51,
                                    buffer_1, (uint32)s2 - long_670280, text_12, text_13);
                            if (value_47 != 2) {
                            LABEL_158:
                                if (value_47 == 1) {
                                    text_14 = "closed the game";
                                    if (int_6702a4 == 2)
                                        text_14 = "ended the game by itself";
                                    mod_crashed(text_61, text_14, data_670378);
                                    goto LABEL_179;
                                }
                                value_53 = value_182;
                                if (value_47 == 3 && value_182 <= 0xEA5F && long_670270) {
                                    suspected_3 = suspected("/nobody");
                                    snprintf((char *)&vector_34, 0xCu, "%d", suspected_3 + 1);
                                    if (!((uint32)long_6b2ef8 |
                                          (uint32)cfg_set(&g_suspects, "/nobody", &vector_34, 0, 2.973270616528118e222)))
                                        replace_file("/data/leonida/mods/thirdparty/.goodloader/suspects.txt", g_suspects,
                                                     *(&g_suspects + 1));
                                    text_17 = "not for the first time: the next start is without mods";
                                    if ((int)suspected("/nobody") < 2)
                                        text_17 = "if the game ends like that once more, it is started without mods";
                                    say_for(0, text_17, 2.973270616528118e222, *(double *)vector_2.m128i_i64);
                                    goto LABEL_179;
                                }
                                goto LABEL_180;
                            }
                        } else {
                            value_52 = (uint64)ptr >> 4;
                            say_for(0, "the game ended %u s after it was left without mods: %s", value_51, buffer_1);
                            if (value_47 != 2)
                                goto LABEL_158;
                        }
                        mod_2 = (uint32 *)text_11;
                        suspected_2 = suspected(text_11);
                        mod_set(mod_2, mod_2[162], "suspected: the game ended %u s after the mods were started, and this mod ran last",
                                value_52);
                        text_15 = "at work";
                        if ((uint32)pointer_18 <= 0x8FF)
                            text_15 = (char *)data_dcbf8 + data_dcbf8[(uint32)pointer_18 >> 8];
                        text_16 = ", and it is not the first time";
                        if (!suspected_2)
                            text_16 = ". It stays on; if that happens again at the next start, it is switched off";
                        say_for(
                            mod_2,
                            "suspected: the game ended %u s after the mods were started and nothing names a mod; this one ran last (%s)%s",
                            (uint32)value_52, text_15, text_16, 2.973270616528118e222, *(double *)vector_2.m128i_i64);
                        if (suspected_2)
                            mod_crashed(mod_2, "closed the game", "the game ended twice shortly after its start, this mod ran last");
                        snprintf((char *)&vector_34, 0xCu, "%d", suspected_2 == 0);
                        if (!((uint32)long_6b2ef8 | (uint32)cfg_set(&g_suspects, mod_2, &vector_34, 0, 2.973270616528118e222)))
                            replace_file("/data/leonida/mods/thirdparty/.goodloader/suspects.txt", g_suspects, *(&g_suspects + 1));
                    LABEL_179:
                        value_53 = value_182;
                    LABEL_180:
                        if (!value_47 || value_53 >= 0xEA60) {
                            suspected("/nobody");
                            free(g_suspects);
                            vector_1.m128i_i64[0] = 0;
                            long_6b2ef8 = 0;
                            *(uint128 *)&g_suspects = 0u;
                            unlink("/data/leonida/mods/thirdparty/.goodloader/suspects.txt");
                        }
                        vector_4 = vector_33;
                        vector_5 = vector_35;
                        g_ended_well = value_47 == 0;
                        value_54 = (uint32)int_6a0748;
                        if (int_6a0748 > 0) {
                            if ((uint32)int_6a0748 < 8) {
                                value_55 = 0;
                                goto LABEL_335;
                            }
                            value_56 = 0;
                            value_55 = int_6a0748 & 0x7FFFFFF8;
                            do {
                                vector_6.m128i_i32[0] = *(uint32 *)&g_mods[value_56 + 648];
                                vector_6.m128i_i32[1] = *(uint32 *)&g_mods[value_56 + 1312];
                                vector_6.m128i_i32[2] = *(uint32 *)&g_mods[value_56 + 1976];
                                vector_6.m128i_i32[3] = *(uint32 *)&g_mods[value_56 + 2640];
                                *(Vec128 *)vector_7.m256i_i8 = vector_6;
                                if ((v_pcmpeqd(vector_6, vector_4).m128i_u8[0] & 1) != 0)
                                    *(uint32 *)&g_mods[value_56 + 648] = 0;
                                LOW32(wide_4) = *(uint32 *)&g_mods[value_56 + 3304];
                                DWORD1(wide_4) = *(uint32 *)&g_mods[value_56 + 3968];
                                DWORD2(wide_4) = *(uint32 *)&g_mods[value_56 + 4632];
                                HIGH32(wide_4) = *(uint32 *)&g_mods[value_56 + 5296];
                                *(uint128 *)&vector_7.m256i_u64[2] = wide_4;
                                if ((v_pcmpeqd(vector_6, vector_4).m128i_i8[4] & 1) != 0)
                                    *(uint32 *)&g_mods[value_56 + 1312] = 0;
                                if ((v_pcmpeqd(v_pshufd(vector_6, 170), vector_4).m128i_i8[4] & 1) != 0)
                                    *(uint32 *)&g_mods[value_56 + 1976] = 0;
                                vector_2 = v_pcmpeqd(vector_6, vector_4);
                                if ((vector_2.m128i_i8[12] & 1) != 0)
                                    *(uint32 *)&g_mods[value_56 + 2640] = 0;
                                vector_8 = v256_pcmpeqd(vector_7, (Vec256)vector_5);
                                vector_1 = *(Vec128 *)&vector_8.m256i_u64[2];
                                *(uint128 *)vector_8.m256i_i8 = *(uint128 *)&vector_8.m256i_u64[2];
                                if ((vector_8.m256i_i8[0] & 1) != 0)
                                    *(uint32 *)&g_mods[value_56 + 3304] = 0;
                                if ((vector_1.m128i_i8[4] & 1) != 0)
                                    *(uint32 *)&g_mods[value_56 + 3968] = 0;
                                if ((vector_1.m128i_i8[8] & 1) != 0)
                                    *(uint32 *)&g_mods[value_56 + 4632] = 0;
                                if ((vector_1.m128i_i8[12] & 1) != 0)
                                    *(uint32 *)&g_mods[value_56 + 5296] = 0;
                                value_56 += 5312;
                            } while (5312LL * (((uint32)value_54 >> 3) & 0xFFFFFFF) != value_56);
                            if (value_55 != value_54) {
                            LABEL_335:
                                value_97 = value_54 - value_55;
                                text_27 = &g_mods[664 * value_55 + 648];
                                do {
                                    if (*(uint32 *)text_27 == 2)
                                        *(uint32 *)text_27 = 0;
                                    text_27 += 664;
                                    --value_97;
                                } while (value_97);
                            }
                        }
                        int_6a0768 = 0;
                        suspected_4 = suspected("/nobody");
                        value_57 = int_6a0748;
                        if (int_6a0748 > 0) {
                            suspected_5 = suspected_4;
                            text_18 = s1;
                            value_58 = 0;
                            do {
                                if (!*((uint32 *)text_18 + 74) && *((uint32 *)text_18 + 76)) {
                                    if (suspected_5 >= 2) {
                                        mod_set(text_18 - 352, 0, "%s",
                                                "waits: the game closed twice within a minute and nothing names a mod. Back at the next "
                                                "start after a minute of play without mods");
                                        value_57 = int_6a0748;
                                    } else if (!strcmp(text_18, "waits: the game closed twice within a minute and nothing names a mod. "
                                                                "Back at the next start after a minute of play without mods")) {
                                        *text_18 = 0;
                                    }
                                }
                                ++value_58;
                                text_18 += 664;
                            } while (value_58 < value_57);
                        }
                        state_write();
                        game = value_177;
                        g_run[0] = 0;
                    LABEL_215:
                        clock_gettime(4, buffer_1);
                        *((uint64 *)&wide_2 + 1) = 0;
                        g_born = 1000LL * *(uint64 *)buffer_1 + *(uint64 *)&buffer_1[8] / 0xF4240uLL;
                    LABEL_216:
                        if ((game & 0x80000000) == 0) {
                            value_59 = value_185;
                            if (game != value_10)
                                value_59 = 0;
                            value_185 = value_59;
                            goto LABEL_220;
                        }
                        if (!value_187) {
                            if (*((int *)&g_disk + 7) >= 0)
                                close(*((int *)&g_disk + 7));
                            *((uint32 *)&g_disk + 7) = -1;
                            say("no game\n", buffer_1, *((uint64 *)&wide_2 + 1), *(double *)vector_1.m128i_i64,
                                *(double *)vector_2.m128i_i64);
                        }
                        if (g_data_shown) {
                            pointer_11 = opendir("/mnt/sandbox");
                            if (pointer_11) {
                                pointer_12 = pointer_11;
                                text_24 = (char *)readdir(pointer_11);
                                if (text_24) {
                                    text_25 = text_24;
                                    value_95 = 0;
                                    do {
                                        text_26 = text_25 + 8;
                                        if (!strncmp(text_26, "PPSA", 4u)) {
                                            snprintf(buffer_1, 0x514u, "%s/%s/data/leonida/mods/thirdparty", "/mnt/sandbox", text_26);
                                            if ((uint32)box_ours(buffer_1)) {
                                                if ((uint32)unmount((int *)buffer_1, 0)) {
                                                    ++value_95;
                                                } else {
                                                    value_96 = strlen(text_26) + 13;
                                                    if (strlen(buffer_1) <= value_96) {
                                                        game = value_177;
                                                    } else {
                                                        game = value_177;
                                                        do {
                                                            if (rmdir(buffer_1))
                                                                break;
                                                            *strrchr(buffer_1, 47) = 0;
                                                        } while (strlen(buffer_1) > value_96);
                                                    }
                                                }
                                            }
                                        }
                                        text_25 = (char *)readdir(pointer_12);
                                    } while (text_25);
                                } else {
                                    value_95 = 0;
                                }
                                closedir(pointer_12);
                                if (g_data_shown == 2) {
                                LABEL_399:
                                    text_33 = "still in use, taken away later";
                                    if (!value_95)
                                        text_33 = "taken away";
                                    say("the mods' folder in the game's sandbox: %s\n", text_33, *(double *)vector_1.m128i_i64,
                                        *(double *)vector_2.m128i_i64);
                                }
                            } else {
                                value_95 = 0;
                                if (g_data_shown == 2)
                                    goto LABEL_399;
                            }
                            g_data_shown = value_95 != 0;
                        }
                        switches_load(*(double *)vector_1.m128i_i64);
                        mod_roots_2 = mod_roots(buffer_1);
                        value_128 = prepare_idle_wait--;
                        if (value_128 <= 0)
                            prepare_idle_wait = 5 * ((uint32)prepare_look(buffer_1, mod_roots_2, 1) != 1);
                        ++value_187;
                        value_60 = 0;
                        fda = -1;
                        goto LABEL_406;
                    }
                    if (value_45 && value_45 != 15) {
                        value_47 = 0;
                        if (((value_45 == 9) & (uint8)value_188) == 0)
                            value_47 = (text_11 != 0 && value_13 < 0xEA60) ^ 3;
                        goto LABEL_143;
                    }
                LABEL_139:
                    value_47 = 0;
                    goto LABEL_143;
                }
            }
            if (int_6702a4 != 2)
                goto LABEL_140;
            goto LABEL_139;
        }
        if ((uint32)wide_2 != -2) {
            kernel_rest();
            usleep(0x3D090u);
            LOW32(wide_2) = find_game(value_10);
            game = wide_2;
            if ((int)wide_2 <= 0) {
                game = -1;
                if ((uint32)wide_2 == -2)
                    game = value_10;
            }
            goto LABEL_51;
        }
        game = value_10;
        BYTE8(wide_2) = 1;
    LABEL_220:
        value_178 = game;
        if (game == value_181) {
            value_60 = 0;
            watch(value_181, 0);
            goto LABEL_222;
        }
        if (game == fda) {
            print_log(fda);
            value_184 = 0;
            if ((uint32)mdbg_copyout(fda, base_glob + 160, &value_184, 8)) {
                value_94 = getpid();
                if (!g_own_known)
                    goto LABEL_369;
            LABEL_367:
                value_107 = value_94;
                if (kernel_get_ucred_authid(value_94) != g_own_authid) {
                    kernel_set_ucred_authid(value_107, g_own_authid, value_108);
                    kernel_set_ucred_caps(value_107, &g_own_caps, value_109);
                }
            LABEL_369:
                if (base_glob) {
                    vector_1.m128i_i64[0] = 0;
                    memset(buffer_1, 0, 32);
                    if ((uint32)mdbg_copyout(fda, base_glob + 56, buffer_1, 32) ||
                        (vector_1.m128i_i64[0] = 0, memset(&vector_34, 0, 24),
                         (uint32)mdbg_copyout(fda, base_glob + 112, &vector_34, 24))) {
                        value_110 = getpid();
                        if (g_own_known) {
                            value_111 = value_110;
                            if (kernel_get_ucred_authid(value_110) != g_own_authid) {
                                kernel_set_ucred_authid(value_111, g_own_authid, value_112);
                                kernel_set_ucred_caps(value_111, &g_own_caps, value_113);
                            }
                        }
                        goto LABEL_375;
                    }
                    vector_1.m128i_i64[0] = *(uint64 *)vector_34.m256_f32;
                    fprintf(__stdoutp, "dbg in %llu tick %llu body %llu out %llu | frames %llu drawn %llu busy %llu\n", *(uint64 *)buffer_1,
                            *(uint64 *)&buffer_1[8], *(uint64 *)&buffer_1[16], *(uint64 *)&buffer_1[24], *(uint64 *)vector_34.m256_f32,
                            *(uint64 *)&vector_34.m256_f32[2], *(uint64 *)&vector_34.m256_f32[4]);
                    if (g_only_data != 1) {
                    LABEL_415:
                        value_130 = AT(uint64, g_game, 256);
                        buffer_1[0] = 0;
                        value_131 = mdbg_copyout(fda, value_130, buffer_1, 1);
                        if (value_131) {
                            value_132 = getpid();
                            if (g_own_known) {
                                value_133 = value_132;
                                if (kernel_get_ucred_authid(value_132) != g_own_authid) {
                                    kernel_set_ucred_authid(value_133, g_own_authid, value_134);
                                    kernel_set_ucred_caps(value_133, &g_own_caps, value_135);
                                }
                            }
                        }
                        LOW32(value_116) = value_131 != 0 || buffer_1[0] == -23;
                        goto LABEL_420;
                    }
                } else {
                LABEL_375:
                    if (g_only_data != 1)
                        goto LABEL_415;
                }
                value_114 = AT(uint64, g_game, 656);
                *(uint64 *)buffer_1 = 0;
                if ((uint32)mdbg_copyout(fda, value_114, buffer_1, 8)) {
                    value_115 = getpid();
                    LOW32(value_116) = 1;
                    if (g_own_known) {
                        value_117 = value_115;
                        if (kernel_get_ucred_authid(value_115) != g_own_authid) {
                            kernel_set_ucred_authid(value_117, g_own_authid, value_118);
                            kernel_set_ucred_caps(value_117, &g_own_caps, value_119);
                        }
                    }
                } else {
                    value_116 = *(uint64 *)buffer_1 != AT(uint64, g_game, 664);
                }
            LABEL_420:
                value_61 = value_179;
                value_62 = fda;
                value_60 = 0;
                if (!value_116 && value_179 != fda) {
                    value_60 = 0;
                    say("another program has taken our entry out of this game: the mods stand still until the game is opened again\n",
                        *(double *)vector_1.m128i_i64, *(double *)vector_2.m128i_i64);
                    value_62 = fda;
                    value_61 = fda;
                }
                goto LABEL_223;
            }
            value_105 = value_184;
            if (!value_184)
                goto LABEL_369;
            current_base_glob = base_glob;
            value_106 = 0;
            do {
                memset(&sync_files_at_t[value_106], 0, 0x800u);
                if ((uint32)mdbg_copyout(fda, value_105 + value_106, (int64)&sync_files_at_t[value_106], 2048))
                    goto LABEL_366;
                value_19 = value_106 < 0x8000;
                value_106 += 2048LL;
            } while (value_19);
            vector_34.m256_f32[0] = 0.0;
            if ((uint32)mdbg_copyout(fda, current_base_glob, &vector_34, 4)) {
            LABEL_366:
                value_94 = getpid();
                game = value_178;
                if (!g_own_known)
                    goto LABEL_369;
                goto LABEL_367;
            }
            game = value_178;
            if (LOW32(vector_34.m256_f32[0]) != 1414744150)
                goto LABEL_369;
            if (!page_tables(fda) || !g_record || (uint32)kernel_copyout(g_record + value_192 - 12, buffer_1, 16) ||
                *(uint32 *)&buffer_1[12] != fda || !g_record_odd && (*(uint32 *)&buffer_1[8] != 1 || (*(uint16 *)buffer_1 & 0x2000) != 0)) {
                if (game_alive_told != fda) {
                    game_alive_told = fda;
                    say("the game is closing: nothing more is written into it\n", *(double *)vector_1.m128i_i64,
                        *(double *)vector_2.m128i_i64);
                }
                goto LABEL_369;
            }
            for (i = 95; i != 34911; i += 136)
                sync_files_at_t[i] = 0;
            value_136 = 0;
            while (2) {
                if (g_saved_name[96 * value_136] && strcmp(&g_saved_name[96 * value_136], &sync_files_at_t[136 * value_136])) {
                    if (strncmp(sync_files_at_t, &g_saved_name[96 * value_136], 0x60u)) {
                        value_138 = -1;
                        text_34 = byte_6b6308;
                        while (value_138 != 254) {
                            value_139 = strncmp(text_34, &g_saved_name[96 * value_136], 0x60u);
                            ++value_138;
                            text_34 += 136;
                            if (!value_139) {
                                if (value_138 < 0xFF)
                                    goto LABEL_455;
                                break;
                            }
                        }
                        if ((uint32)saved_path(&g_saved_name[96 * value_136], buffer_1, *(double *)vector_1.m128i_i64,
                                               *(double *)vector_2.m128i_i64)) {
                            put_away(&g_saved_name[96 * value_136], buffer_1, (char *)&wide_22);
                            if (home_of(&g_saved_name[96 * value_136], (char *)&vector_34))
                                put_away(&g_saved_name[96 * value_136], (char *)&vector_34, (char *)&wide_22);
                        }
                    }
                LABEL_455:
                    g_saved_name[96 * value_136] = 0;
                }
                value_140 = 136 * value_136;
                if (!sync_files_at_t[136 * value_136] || (value_141 = *(uint32 *)&sync_files_at_t[value_140 + 112]) == 0 ||
                    value_141 == g_saved_version[value_136] && !strcmp(&sync_files_at_t[value_140], &g_saved_name[96 * value_136]) ||
                    *(uint32 *)&sync_files_at_t[value_140 + 124]) {
                LABEL_444:
                    game = value_178;
                    if (++value_136 == 256)
                        goto LABEL_369;
                    continue;
                }
                break;
            }
            value_142 = *(uint32 *)&sync_files_at_t[value_140 + 120];
            if (value_142 == 1)
                goto LABEL_466;
            if (!value_142) {
                g_held[2 * value_136 + 1] = 0;
                goto LABEL_468;
            }
            if (value_141 != g_held[2 * value_136]) {
            LABEL_466:
                value_143 = g_held[2 * value_136 + 1] + 1;
                g_held[2 * value_136 + 1] = value_143;
            } else {
                value_143 = g_held[2 * value_136 + 1];
            }
            g_held[2 * value_136] = value_141;
            if (value_143 < 6)
                goto LABEL_444;
        LABEL_468:
            text_60 = &sync_files_at_t[value_140 + 112];
            text_59 = &sync_files_at_t[value_140];
            if (!(uint32)saved_path(&sync_files_at_t[value_140], src, *(double *)vector_1.m128i_i64, *(double *)vector_2.m128i_i64)) {
                value_144 = strlen(&sync_files_at_t[value_140]);
                text_35 = &g_saved_name[96 * value_136];
                if (value_144 >= 4 && !strcasecmp(&text_59[value_144 - 4], ".tmp") && !g_tmp_told++) {
                    mod_3 = mod_of_data(text_59);
                    say_for(mod_3, "%s is not saved: no file whose name ends in .tmp is", text_59);
                }
                goto LABEL_480;
            }
            if (*(uint32 *)&sync_files_at_t[value_140 + 116]) {
                text_35 = &g_saved_name[96 * value_136];
                if ((uint32)saved_path(text_59, buffer_1, *(double *)vector_1.m128i_i64, *(double *)vector_2.m128i_i64)) {
                    put_away(text_59, buffer_1, (char *)&wide_22);
                    if (home_of(text_59, (char *)&vector_34))
                        put_away(text_59, (char *)&vector_34, (char *)&wide_22);
                }
                goto LABEL_480;
            }
            home = home_of(text_59, (char *)&vector_36);
            value_145 = *(uint32 *)&sync_files_at_t[value_140 + 104];
            text_36 = &sync_files_at_t[value_140 + 104];
            if ((uint32)value_145 > ((uint8)home << 22) + 0x400000) {
                mod_4 = mod_of_data(text_59);
                say_for(mod_4, "error: %s is too large to be saved (%u bytes)", text_59, *(uint32 *)text_36);
            LABEL_479:
                text_35 = &g_saved_name[96 * value_136];
            LABEL_480:
                g_saved_version[value_136] = *(uint32 *)text_60;
                wide_19 = *((uint128 *)text_59 + 1);
                vector_1 = *(Vec128 *)text_59;
                wide_20 = *((uint128 *)text_59 + 3);
                vector_2 = *((Vec128 *)text_59 + 2);
                wide_21 = *((uint128 *)text_59 + 5);
                *((uint128 *)text_35 + 4) = *((uint128 *)text_59 + 4);
                *((uint128 *)text_35 + 5) = wide_21;
                *((Vec128 *)text_35 + 2) = vector_2;
                *((uint128 *)text_35 + 3) = wide_20;
                *(Vec128 *)text_35 = vector_1;
                *((uint128 *)text_35 + 1) = wide_19;
                goto LABEL_444;
            }
            LOW32(text_61) = home;
            value_146 = value_145;
            ptr = malloc(value_145 + 1);
            if (!ptr)
                goto LABEL_444;
            if (!value_146 || !(uint32)mem_read((void *)fda, *(uint64 *)&sync_files_at_t[value_140 + 96], ptr, value_146)) {
                vector_1.m128i_i64[0] = 0;
                *(uint64 *)vector_21.m256_f32 = 0;
                memset(&vector_20, 0, sizeof(vector_20));
                memset(&vector_19, 0, sizeof(vector_19));
                wide_22 = 0u;
                memset(buffer_1, 0, sizeof(buffer_1));
                if ((uint32)mdbg_copyout(fda, value_105 + value_140, buffer_1, 136)) {
                    value_147 = getpid();
                    if (g_own_known) {
                        value_148 = value_147;
                        if (kernel_get_ucred_authid(value_147) != g_own_authid) {
                            kernel_set_ucred_authid(value_148, g_own_authid, value_149);
                            kernel_set_ucred_caps(value_148, &g_own_caps, value_150);
                        }
                    }
                    goto LABEL_498;
                }
                if (LOW32(vector_20.m256_f32[4]) == *(uint32 *)text_60 && !LOW32(vector_20.m256_f32[7])) {
                    if (!(uint32)text_61)
                        goto LABEL_493;
                    value_151 = (uint32)strrchr((char *)&vector_36, 47);
                    snprintf(s, 0x200u, "%.*s", value_151 - (uint32)&vector_36, (char *)&vector_36);
                    make_folders(s);
                    if ((uint32)replace_file(&vector_36, ptr, *(uint32 *)text_36)) {
                        mod_5 = mod_of_data(text_59);
                        pointer_15 = __error();
                        text_37 = strerror(*pointer_15);
                        say_for(mod_5, "could not write %s: %s", (char *)&vector_36, text_37);
                    LABEL_493:
                        left_out_2 = left_out(buffer_2);
                        if (left_out_2) {
                            if (*((int64 *)left_out_2 + 36) >= 0) {
                                *((uint64 *)left_out_2 + 36) = -1;
                                mod_6 = mod_of_data(text_59);
                                say_for(mod_6,
                                        "%s is not written: what lies there did not go into the game at its start, and the mod does not "
                                        "know it",
                                        src);
                            }
                            goto LABEL_501;
                        }
                        strcpy((char *)&vector_36, src);
                        if ((uint32)replace_file(&vector_36, ptr, *(uint32 *)text_36)) {
                            mod_7 = mod_of_data(text_59);
                            pointer_16 = __error();
                            text_38 = strerror(*pointer_16);
                            say_for(mod_7, "error: could not save %s: %s", text_59, text_38);
                            goto LABEL_498;
                        }
                    } else {
                        put_away(text_59, src, buffer_2);
                    }
                    mod_8 = mod_of_data(text_59);
                    say_for(mod_8, "saved to the disk: %s (%u bytes)", (char *)&vector_36, *(uint32 *)text_36);
                LABEL_501:
                    free(ptr);
                    goto LABEL_479;
                }
            }
        LABEL_498:
            free(ptr);
            goto LABEL_444;
        }
        if (BYTE8(wide_2)) {
            if (g_game) {
                if (can_enter_seen_pid == game)
                    goto LABEL_323;
                goto LABEL_322;
            }
        } else {
            say("new game, pid %d\n", game);
            g_game = 0;
        }
        mode = read_mode();
        g_only_data = 0;
        g_ours_count = 0;
        g_shift = 0;
        s2c = mode;
        if (mode != 13)
            goto LABEL_384;
        value_98 = 1;
        value_99 = 0;
        pointer_13 = 0;
        while (2) {
            value_100 = 88 * value_99;
            vector_1.m128i_i64[0] = 0;
            memset(buffer_1, 0, 32);
            if ((uint32)mdbg_copyout(value_178, (int64)(&kGames)[88 * value_99 + 2], buffer_1, 32)) {
            LABEL_343:
                value_101 = getpid();
                if (g_own_known) {
                    value_102 = value_101;
                    if (kernel_get_ucred_authid(value_101) != g_own_authid) {
                        kernel_set_ucred_authid(value_102, g_own_authid, value_103);
                        kernel_set_ucred_caps(value_102, &g_own_caps, value_104);
                    }
                }
            } else {
                wide_7 = *(uint128 *)buffer_1;
                wide_8 = *(uint128 *)&buffer_1[16];
                *(uint128 *)vector_11.m256i_i8 =
                    JOIN128(*((uint64 *)&wide_7 + 1), *(uint64 *)buffer_1) ^ *(uint128 *)&(&kGames)[value_100 + 3];
                *(uint128 *)&vector_11.m256i_u64[2] =
                    JOIN128(*((uint64 *)&wide_8 + 1), *(uint64 *)&buffer_1[16]) ^ *(uint128 *)&(&kGames)[value_100 + 5];
                vector_1 = *(Vec128 *)vector_11.m256i_i8;
                if (v256_ptestz(vector_11, vector_11)) {
                    vector_1.m128i_i64[0] = 0;
                    text_28 = (&kGames)[value_100 + 7];
                    memset(buffer_1, 0, 32);
                    if ((uint32)mdbg_copyout(value_178, text_28, buffer_1, 32))
                        goto LABEL_343;
                    wide_9 = *(uint128 *)buffer_1;
                    wide_10 = *(uint128 *)&buffer_1[16];
                    *(uint128 *)vector_12.m256i_i8 =
                        JOIN128(*((uint64 *)&wide_9 + 1), *(uint64 *)buffer_1) ^ *(uint128 *)&(&kGames)[value_100 + 8];
                    *(uint128 *)&vector_12.m256i_u64[2] =
                        JOIN128(*((uint64 *)&wide_10 + 1), *(uint64 *)&buffer_1[16]) ^ *(uint128 *)&(&kGames)[value_100 + 10];
                    vector_1 = *(Vec128 *)vector_12.m256i_i8;
                    if (v256_ptestz(vector_12, vector_12)) {
                        vector_1.m128i_i64[0] = 0;
                        text_29 = (&kGames)[value_100 + 12];
                        memset(buffer_1, 0, 32);
                        if ((uint32)mdbg_copyout(value_178, text_29, buffer_1, 32))
                            goto LABEL_343;
                        wide_11 = *(uint128 *)buffer_1;
                        wide_12 = *(uint128 *)&buffer_1[16];
                        *(uint128 *)vector_13.m256i_i8 =
                            JOIN128(*((uint64 *)&wide_11 + 1), *(uint64 *)buffer_1) ^ *(uint128 *)&(&kGames)[value_100 + 13];
                        *(uint128 *)&vector_13.m256i_u64[2] =
                            JOIN128(*((uint64 *)&wide_12 + 1), *(uint64 *)&buffer_1[16]) ^ *(uint128 *)&(&kGames)[value_100 + 15];
                        vector_1 = *(Vec128 *)vector_13.m256i_i8;
                        if (v256_ptestz(vector_13, vector_13)) {
                            vector_1.m128i_i64[0] = 0;
                            text_30 = (&kGames)[value_100 + 17];
                            memset(buffer_1, 0, 32);
                            if ((uint32)mdbg_copyout(value_178, text_30, buffer_1, 32))
                                goto LABEL_343;
                            wide_13 = *(uint128 *)buffer_1;
                            wide_14 = *(uint128 *)&buffer_1[16];
                            *(uint128 *)vector_14.m256i_i8 =
                                JOIN128(*((uint64 *)&wide_13 + 1), *(uint64 *)buffer_1) ^ *(uint128 *)&(&kGames)[value_100 + 18];
                            *(uint128 *)&vector_14.m256i_u64[2] =
                                JOIN128(*((uint64 *)&wide_14 + 1), *(uint64 *)&buffer_1[16]) ^ *(uint128 *)&(&kGames)[value_100 + 20];
                            vector_1 = *(Vec128 *)vector_14.m256i_i8;
                            if (v256_ptestz(vector_14, vector_14)) {
                                vector_1.m128i_i64[0] = 0;
                                text_31 = (&kGames)[value_100 + 22];
                                memset(buffer_1, 0, 32);
                                if ((uint32)mdbg_copyout(value_178, text_31, buffer_1, 32))
                                    goto LABEL_343;
                                wide_15 = *(uint128 *)buffer_1;
                                wide_16 = *(uint128 *)&buffer_1[16];
                                *(uint128 *)vector_15.m256i_i8 =
                                    JOIN128(*((uint64 *)&wide_15 + 1), *(uint64 *)buffer_1) ^ *(uint128 *)&(&kGames)[value_100 + 23];
                                *(uint128 *)&vector_15.m256i_u64[2] =
                                    JOIN128(*((uint64 *)&wide_16 + 1), *(uint64 *)&buffer_1[16]) ^ *(uint128 *)&(&kGames)[value_100 + 25];
                                vector_1 = *(Vec128 *)vector_15.m256i_i8;
                                if (v256_ptestz(vector_15, vector_15)) {
                                    vector_1.m128i_i64[0] = 0;
                                    text_32 = (&kGames)[value_100 + 27];
                                    memset(buffer_1, 0, 32);
                                    if ((uint32)mdbg_copyout(value_178, text_32, buffer_1, 32))
                                        goto LABEL_343;
                                    wide_17 = *(uint128 *)buffer_1;
                                    wide_18 = *(uint128 *)&buffer_1[16];
                                    *(uint128 *)vector_16.m256i_i8 =
                                        JOIN128(*((uint64 *)&wide_17 + 1), *(uint64 *)buffer_1) ^ *(uint128 *)&(&kGames)[value_100 + 28];
                                    *(uint128 *)&vector_16.m256i_u64[2] = JOIN128(*((uint64 *)&wide_18 + 1), *(uint64 *)&buffer_1[16]) ^
                                                                          *(uint128 *)&(&kGames)[value_100 + 30];
                                    vector_1 = *(Vec128 *)vector_16.m256i_i8;
                                    if (v256_ptestz(vector_16, vector_16)) {
                                        game = value_178;
                                        if (pointer_13)
                                            goto LABEL_384;
                                        pointer_13 = &(&kGames)[value_100];
                                    }
                                }
                            }
                        }
                    }
                }
            }
            value_99 = 1;
            mem_write_2 = (value_98 & 1) == 0;
            value_98 = 0;
            if (!mem_write_2)
                continue;
            break;
        }
        game = value_178;
        g_game = (int64)pointer_13;
        if (pointer_13) {
            if ((uint32)only_runs(value_178, 0x400000u) || (uint32)only_runs(value_178, (uint64)pointer_13[32]) ||
                (uint32)only_runs(value_178, (uint64)pointer_13[2])) {
            LABEL_384:
                g_game = 0;
                goto LABEL_385;
            }
            current_g_game = (char **)g_game;
            if (!g_game)
                goto LABEL_385;
        LABEL_559:
            say("game version: %s\n", *current_g_game);
            text_46 = "code is changed, the mode file asks for it";
            if (g_only_data)
                text_46 = "only data is changed";
            say("way in: %s. The game starts at 0x%llx\n", text_46, g_shift + 0x400000);
            if (can_enter_seen_pid == game) {
            LABEL_323:
                value_60 = 1;
                if (!import_at(game, AT(uint64, g_game, 376)) || !import_at(game, AT(uint64, g_game, 392)))
                    goto LABEL_222;
                current_can_enter_since = can_enter_since;
                if (g_only_data == 1) {
                    if (!can_enter_since) {
                        clock_gettime(4, buffer_1);
                        current_can_enter_since = *(uint64 *)&buffer_1[8] / 0xF4240uLL;
                    }
                    can_enter_since = current_can_enter_since;
                }
                if (!current_can_enter_since ||
                    (clock_gettime(4, buffer_1),
                     1000LL * *(uint64 *)buffer_1 + *(uint64 *)&buffer_1[8] / 0xF4240uLL - can_enter_since <= 0x1F3)) {
                    clock_gettime(4, buffer_1);
                    if (1000LL * *(uint64 *)buffer_1 + *(uint64 *)&buffer_1[8] / 0xF4240uLL - g_born < 0x1770)
                        goto LABEL_222;
                }
                base_glob = 0;
                install_2 = install(game, *(double *)vector_1.m128i_i64);
                if (install_2 == -2) {
                    value_137 = game;
                } else {
                    if (!install_2) {
                        value_62 = game;
                        goto LABEL_440;
                    }
                    ++value_185;
                    value_137 = value_181;
                    if (value_185 == 30) {
                        value_60 = 0;
                        say("unknown game: giving up\n", *(double *)vector_1.m128i_i64, *(double *)vector_2.m128i_i64);
                        value_185 = 30;
                        goto LABEL_596;
                    }
                }
                value_60 = 0;
                if (value_137 != game || value_185 > 29) {
                    value_181 = value_137;
                    goto LABEL_222;
                }
                game_2 = find_game(game);
                value_62 = fda;
                value_181 = game;
                if (game_2 == game) {
                LABEL_440:
                    if (g_start) {
                        fdd = value_62;
                        if (g_start == 2) {
                            notice("this start is without mods: the game closed twice within a minute and nothing says which mod it was.\n"
                                   "They are back at the next start after a minute of play. Best switch off first what you added last.",
                                   *(double *)vector_1.m128i_i64, *(double *)vector_2.m128i_i64);
                            goto LABEL_654;
                        }
                        value_167 = int_6a0748;
                        buffer_1[0] = 0;
                        if (int_6a0748 <= 0) {
                            current_g_mods = g_mods;
                            LOW8(vector_34.m256_f32[0]) = 0;
                        } else {
                            current_g_mods = g_mods;
                            value_168 = 0;
                            value_169 = 0;
                            current_g_mods_2 = g_mods;
                            do {
                                if (*((uint32 *)current_g_mods_2 + 164) && (*((uint32 *)current_g_mods_2 + 162) & 0xFFFFFFFD) == 0) {
                                    if (value_169 + strlen(current_g_mods_2) + 3 <= 0x2BB) {
                                        text_49 = ", ";
                                        if (!value_169)
                                            text_49 = (char *)&data_d2228;
                                        value_170 = snprintf(&buffer_1[value_169], 700 - value_169, "%s%s", text_49, current_g_mods_2,
                                                             *(double *)vector_1.m128i_i64, *(double *)vector_2.m128i_i64);
                                        value_167 = int_6a0748;
                                        value_169 += value_170;
                                    }
                                    current_g_mods = g_mods;
                                }
                                ++value_168;
                                current_g_mods_2 += 664;
                            } while (value_168 < value_167);
                            LOW8(vector_34.m256_f32[0]) = 0;
                            if (value_167 > 0) {
                                current_g_mods_3 = g_mods;
                                value_171 = 0;
                                value_172 = 0;
                                do {
                                    if (*((uint32 *)current_g_mods_3 + 164) && *((uint32 *)current_g_mods_3 + 162) == 3) {
                                        if (value_172 + strlen(current_g_mods_3) + 3 <= 0x18F) {
                                            text_50 = ", ";
                                            if (!value_172)
                                                text_50 = (char *)&data_d2228;
                                            value_173 =
                                                snprintf((char *)&vector_34 + value_172, 400 - value_172, "%s%s", text_50, current_g_mods_3,
                                                         *(double *)vector_1.m128i_i64, *(double *)vector_2.m128i_i64);
                                            value_167 = int_6a0748;
                                            value_172 += value_173;
                                        }
                                        current_g_mods = g_mods;
                                    }
                                    ++value_171;
                                    current_g_mods_3 += 664;
                                } while (value_171 < value_167);
                                LOW8(vector_36.m256_f32[0]) = 0;
                                if (value_167 > 0) {
                                    current_g_mods_4 = g_mods;
                                    value_174 = 0;
                                    value_175 = 0;
                                    do {
                                        if (*((uint32 *)current_g_mods_4 + 164) && *((uint32 *)current_g_mods_4 + 162) == 4) {
                                            if (value_175 + strlen(current_g_mods_4) + 3 <= 0x18F) {
                                                text_51 = ", ";
                                                if (!value_175)
                                                    text_51 = (char *)&data_d2228;
                                                value_176 = snprintf((char *)&vector_36 + value_175, 400 - value_175, "%s%s", text_51,
                                                                     current_g_mods_4, *(double *)vector_1.m128i_i64,
                                                                     *(double *)vector_2.m128i_i64);
                                                value_167 = int_6a0748;
                                                value_175 += value_176;
                                            }
                                            current_g_mods = g_mods;
                                        }
                                        ++value_174;
                                        current_g_mods_4 += 664;
                                    } while (value_174 < value_167);
                                }
                                goto LABEL_635;
                            }
                        }
                        LOW8(vector_36.m256_f32[0]) = 0;
                    LABEL_635:
                        if (install_2 && g_start == 3) {
                            game = value_178;
                            if (value_167 > 0) {
                                current_g_mods_5 = g_mods;
                                for (j = 0; j < value_167; ++j) {
                                    if (!*((uint32 *)current_g_mods_5 + 162)) {
                                        mod_set(current_g_mods_5, 3, "GoodLoader did not get into the game, the log says why",
                                                current_g_mods, *(double *)vector_1.m128i_i64, *(double *)vector_2.m128i_i64);
                                        value_167 = int_6a0748;
                                    }
                                    current_g_mods_5 += 664;
                                }
                            }
                            state_write();
                            notice("could not load the mods. Check /data/leonida/logs/goodloader.log", *(double *)vector_1.m128i_i64,
                                   *(double *)vector_2.m128i_i64);
                        LABEL_654:
                            value_62 = fdd;
                        } else {
                            text_52 = "no mod to start, see state.txt";
                            text_53 = "\nSwitched off after a crash: ";
                            if (!value_167)
                                text_52 = "no mods in /data/leonida/mods/thirdparty/asi or /dll";
                            text_54 = (char *)&data_d2228;
                            if (g_start == 3)
                                text_52 = "mods loaded\n";
                            text_55 = "\nNot running, see state.txt: ";
                            if (g_start == 3)
                                text_54 = buffer_1;
                            if (!LOW8(vector_34.m256_f32[0]))
                                text_55 = (char *)&data_d2228;
                            if (!LOW8(vector_36.m256_f32[0]))
                                text_53 = (char *)&data_d2228;
                            notice("%s%s%s%s%s%s", text_52, text_54, text_55, &vector_34, text_53, *(double *)vector_1.m128i_i64,
                                   *(double *)vector_2.m128i_i64, &vector_36);
                            value_62 = fdd;
                            game = value_178;
                        }
                    }
                    value_60 = 0;
                } else {
                    value_181 = game;
                }
                value_61 = value_179;
                goto LABEL_223;
            }
        LABEL_322:
            can_enter_seen_pid = game;
            can_enter_since = 0;
            goto LABEL_323;
        }
    LABEL_385:
        value_120 = kernel_dynlib_mapbase_addr(game, 0);
        value_121 = value_120 - 0x400000;
        text_58 = (char *)value_120;
        if ((uint64)(value_120 - 0x400000) > 0x7FBFFFFF || (value_120 & 0x3FFF) != 0) {
        LABEL_546:
            hidden_game_since = 0;
            goto LABEL_547;
        }
        value_122 = 1;
        value_123 = 0;
        pointer_14 = 0;
        while (2) {
            value_152 = 88 * value_123;
            text_39 = (&kGames)[88 * value_123 + 37];
            if ((&kGames)[value_152 + 39] > text_39)
                text_39 = (&kGames)[value_152 + 39];
            if ((&kGames)[value_152 + 41] > text_39)
                text_39 = (&kGames)[value_152 + 41];
            if ((uint64)&text_39[value_121] > 0x80000000)
                goto LABEL_504;
            pointer_17 = &(&kGames)[value_152];
            if ((uint32)data_marks_seen(value_178, (int64) & (&kGames)[value_152], value_121) != 6)
                goto LABEL_504;
            if (s2c != 13 || (uint32)only_runs(value_178, text_58) ||
                (uint32)only_runs(value_178, (uint64) & (&kGames)[value_152 + 32][value_121]) ||
                (uint32)only_runs(value_178, (uint64) & (&kGames)[value_152 + 2][value_121])) {
                goto LABEL_516;
            }
            vector_1.m128i_i64[0] = 0;
            text_40 = (&kGames)[value_152 + 2];
            memset(buffer_1, 0, 32);
            if ((uint32)mdbg_copyout(value_178, (int64)&text_40[value_121], buffer_1, 32)) {
            LABEL_519:
                value_153 = getpid();
                if (g_own_known) {
                    value_154 = value_153;
                    if (kernel_get_ucred_authid(value_153) != g_own_authid) {
                        kernel_set_ucred_authid(value_154, g_own_authid, value_155);
                        kernel_set_ucred_caps(value_154, &g_own_caps, value_156);
                    }
                }
                goto LABEL_504;
            }
            vector_1.m128i_i64[0] = *(uint64 *)buffer_1;
            if (!v256_ptestz(*(Vec256 *)buffer_1, *(Vec256 *)buffer_1))
                goto LABEL_504;
            vector_1.m128i_i64[0] = 0;
            text_41 = (&kGames)[value_152 + 7];
            memset(buffer_1, 0, 32);
            if ((uint32)mdbg_copyout(value_178, (int64)&text_41[value_121], buffer_1, 32))
                goto LABEL_519;
            vector_1.m128i_i64[0] = *(uint64 *)buffer_1;
            if (!v256_ptestz(*(Vec256 *)buffer_1, *(Vec256 *)buffer_1))
                goto LABEL_504;
            vector_1.m128i_i64[0] = 0;
            text_42 = (&kGames)[value_152 + 12];
            memset(buffer_1, 0, 32);
            if ((uint32)mdbg_copyout(value_178, (int64)&text_42[value_121], buffer_1, 32))
                goto LABEL_519;
            vector_1.m128i_i64[0] = *(uint64 *)buffer_1;
            if (!v256_ptestz(*(Vec256 *)buffer_1, *(Vec256 *)buffer_1))
                goto LABEL_504;
            vector_1.m128i_i64[0] = 0;
            text_43 = (&kGames)[value_152 + 17];
            memset(buffer_1, 0, 32);
            if ((uint32)mdbg_copyout(value_178, (int64)&text_43[value_121], buffer_1, 32))
                goto LABEL_519;
            vector_1.m128i_i64[0] = *(uint64 *)buffer_1;
            if (!v256_ptestz(*(Vec256 *)buffer_1, *(Vec256 *)buffer_1))
                goto LABEL_504;
            vector_1.m128i_i64[0] = 0;
            text_44 = (&kGames)[value_152 + 22];
            memset(buffer_1, 0, 32);
            if ((uint32)mdbg_copyout(value_178, (int64)&text_44[value_121], buffer_1, 32))
                goto LABEL_519;
            vector_1.m128i_i64[0] = *(uint64 *)buffer_1;
            if (!v256_ptestz(*(Vec256 *)buffer_1, *(Vec256 *)buffer_1))
                goto LABEL_504;
            vector_1.m128i_i64[0] = 0;
            text_45 = (&kGames)[value_152 + 27];
            memset(buffer_1, 0, 32);
            if ((uint32)mdbg_copyout(value_178, (int64)&text_45[value_121], buffer_1, 32))
                goto LABEL_519;
            vector_1.m128i_i64[0] = *(uint64 *)buffer_1;
            if (v256_ptestz(*(Vec256 *)buffer_1, *(Vec256 *)buffer_1)) {
            LABEL_516:
                game = value_178;
                mem_write_2 = pointer_14 == 0;
                pointer_14 = pointer_17;
                if (!mem_write_2)
                    goto LABEL_546;
            } else {
            LABEL_504:
                game = value_178;
            }
            value_123 = 1;
            mem_write_2 = (value_122 & 1) == 0;
            value_122 = 0;
            if (!mem_write_2)
                continue;
            break;
        }
        if (!pointer_14)
            goto LABEL_546;
        memcpy(&g_moved, pointer_14, 0x2C0u);
        g_shift = value_121;
        vector_17.m256i_i64[0] = value_121;
        vector_17.m256i_i64[1] = value_121;
        vector_17.m256i_i64[2] = value_121;
        vector_17.m256i_i64[3] = value_121;
        block_6c57c8 = (int128)v_paddq(*(Vec128 *)vector_17.m256i_i8, (Vec128)block_6c57c8);
        block_6c57e0 = (int128)v_paddq(*(Vec128 *)vector_17.m256i_i8, (Vec128)block_6c57e0);
        long_6c57f0 += value_121;
        block_6c5838 = (Vec256)v256_paddq(vector_17, (Vec256)block_6c5838);
        block_6c5858 = (int128)v_paddq(*(Vec128 *)vector_17.m256i_i8, (Vec128)block_6c5858);
        vector_18 = v256_paddq(vector_17, (Vec256)block_6c5958);
        vector_2 = *(Vec128 *)vector_18.m256i_i8;
        block_6c5958 = (Vec256)vector_18;
        vector_1 = v_paddq(*(Vec128 *)vector_17.m256i_i8, (Vec128)block_6c5978);
        block_6c5978 = (int128)vector_1;
        long_6c56d8 += value_121;
        long_6c5868 += value_121;
        long_6c5700 += value_121;
        long_6c5890 += value_121;
        long_6c5728 += value_121;
        long_6c58b8 += value_121;
        long_6c5750 += value_121;
        long_6c58e0 += value_121;
        long_6c5778 += value_121;
        long_6c5908 += value_121;
        long_6c57a0 += value_121;
        long_6c5930 += value_121;
        if (long_6c5800) {
            long_6c57f8 += value_121;
            long_6c5800 += value_121;
        }
        if (long_6c5810) {
            long_6c5808 += value_121;
            long_6c5810 += value_121;
        }
        if (long_6c5820) {
            long_6c5818 += value_121;
            long_6c5820 += value_121;
        }
        if (long_6c5830) {
            long_6c5828 += value_121;
            long_6c5830 += value_121;
        }
        if (hidden_game_seen_pid == game && hidden_game_since) {
            if (s2c != 13)
                goto LABEL_558;
        } else {
            hidden_game_seen_pid = game;
            clock_gettime(4, buffer_1);
            hidden_game_since = 1000LL * *(uint64 *)buffer_1 + *(uint64 *)&buffer_1[8] / 0xF4240uLL;
            if (s2c != 13)
                goto LABEL_558;
        }
        if ((uint32)only_runs(game, text_58) || (uint32)only_runs(game, block_6c57c8) ||
            (clock_gettime(4, buffer_1),
             1000LL * *(uint64 *)buffer_1 + *(uint64 *)&buffer_1[8] / 0xF4240uLL - hidden_game_since >= 0xBB8)) {
        LABEL_558:
            current_g_game = (char **)&g_moved;
            g_only_data = 1;
            g_game = (int64)&g_moved;
            goto LABEL_559;
        }
    LABEL_547:
        g_game = 0;
        clock_gettime(4, buffer_1);
        value_60 = 1;
        if (1000LL * *(uint64 *)buffer_1 + *(uint64 *)&buffer_1[8] / 0xF4240uLL - g_born >= 0x4E20) {
            value_157 = 0;
            value_158 = kernel_dynlib_mapbase_addr(game, 0);
            value_159 = value_158;
            if (value_158) {
                vector_1.m128i_i64[0] = 0;
                memset(buffer_1, 0, 32);
                if ((uint32)mdbg_copyout(game, value_158, buffer_1, 32)) {
                    value_160 = getpid();
                    if (g_own_known) {
                        value_161 = value_160;
                        if (kernel_get_ucred_authid(value_160) != g_own_authid) {
                            kernel_set_ucred_authid(value_161, g_own_authid, value_162);
                            kernel_set_ucred_caps(value_161, &g_own_caps, value_163);
                        }
                    }
                    value_157 = 0;
                } else {
                    value_157 = 1;
                }
            }
            only_runs_2 = (uint32)only_runs(game, value_159) != 0;
            if (!only_runs_2 && value_157) {
                vector_1.m128i_i64[0] = *(uint64 *)buffer_1;
                only_runs_2 = v256_ptestz(*(Vec256 *)buffer_1, *(Vec256 *)buffer_1) != 0;
            }
            mem_write_2 = value_157 == 0;
            text_47 = " and its code could not be read";
            only_runs_3 = only_runs_2;
            if (!mem_write_2)
                text_47 = (char *)&data_d2228;
            if (only_runs_2)
                text_47 = " and its code is protected";
            say("the game starts at 0x%llx%s\n", value_159, text_47, &data_d2228, *(double *)vector_1.m128i_i64,
                *(double *)vector_2.m128i_i64);
            g_hidden = only_runs_3;
            say("unknown game: it is left alone. Known:");
            value_164 = kernel_dynlib_mapbase_addr(game, 0);
            value_165 = value_164;
            if (value_164 <= 0x3FFFFF) {
                data_marks_seen_3 = 0;
                say(" %s (%d of %d of its constants)", "01.002.001", 0, 6);
            } else {
                data_marks_seen_2 = data_marks_seen(game, &kGames, value_164 - 0x400000);
                say(" %s (%d of %d of its constants)", "01.002.001", data_marks_seen_2, 6);
                data_marks_seen_3 = data_marks_seen(game, &pointer_ce970, value_165 - 0x400000);
            }
            say(" %s (%d of %d of its constants)", "01.003.001", data_marks_seen_3, 6);
            *(uint64 *)buffer_1 = 0;
            g_page_marks = 0;
            page_tables_2 = page_tables(game);
            if (page_tables_2) {
                if ((uint32)kernel_copyout(page_tables_2 + 8 * ((value_165 >> 39) & 0x1FF), buffer_1, 8))
                    goto LABEL_585;
                value_166 = *(uint64 *)buffer_1;
                if ((buffer_1[0] & 1) == 0)
                    goto LABEL_585;
                g_page_marks |= *(uint64 *)buffer_1 & 0x8400000000000000LL;
                if (buffer_1[0] < 0)
                    goto LABEL_587;
                if ((uint32)kernel_copyout(KERNEL_ADDRESS_DMAP_BASE + (*(uint64 *)buffer_1 & 0xFFFFFFFFFF000LL) +
                                               8 * ((value_165 >> 30) & 0x1FF),
                                           buffer_1, 8))
                    goto LABEL_585;
                value_166 = *(uint64 *)buffer_1;
                if ((buffer_1[0] & 1) == 0)
                    goto LABEL_585;
                g_page_marks |= *(uint64 *)buffer_1 & 0x8400000000000000LL;
                if (buffer_1[0] < 0)
                    goto LABEL_587;
                if ((uint32)kernel_copyout(KERNEL_ADDRESS_DMAP_BASE +
                                               (*(uint64 *)buffer_1 & 0xFFFFFFFFFF000LL | ((uint32)value_165 >> 18) & 0xFF8),
                                           (int64)buffer_1, 8) ||
                    (value_166 = *(uint64 *)buffer_1, (buffer_1[0] & 1) == 0)) {
                LABEL_585:
                    value_166 = 0;
                } else {
                    g_page_marks |= *(uint64 *)buffer_1 & 0x8400000000000000LL;
                    if (buffer_1[0] >= 0) {
                        if ((uint32)kernel_copyout(KERNEL_ADDRESS_DMAP_BASE +
                                                       (*(uint64 *)buffer_1 & 0xFFFFFFFFFF000LL | ((uint32)value_165 >> 9) & 0xFF8),
                                                   (int64)buffer_1, 8))
                            goto LABEL_585;
                        value_166 = *(uint64 *)buffer_1;
                        if ((buffer_1[0] & 1) != 0)
                            g_page_marks |= *(uint64 *)buffer_1 & 0x8400000000000000LL;
                        else
                            value_166 = 0;
                        game = value_178;
                    }
                }
            } else {
                value_166 = 0;
            }
        LABEL_587:
            say("\nfirst page: 0x%016llx\n", value_166);
            if ((uint32)box_title((void *)game, buffer_1)) {
                if (!(*(uint64 *)buffer_1 ^ 0x3035383341535050LL | *(uint16 *)&buffer_1[8] ^ 0x30LL))
                    goto LABEL_592;
                if (!(uint32)box_title((void *)game, buffer_1))
                    goto LABEL_595;
                if (*(uint64 *)buffer_1 ^ 0x3435313041535050LL | *(uint16 *)&buffer_1[8] ^ 0x37LL) {
                    box_title((void *)game, buffer_1);
                } else {
                LABEL_592:
                    text_48 = "this console protects the game code. It will open without mods.";
                    if (!g_hidden)
                        text_48 = "this version of the game is not supported. It will open without mods.";
                    notice(text_48);
                }
            }
        LABEL_595:
            value_60 = 0;
        LABEL_596:
            value_181 = game;
        }
    LABEL_222:
        value_61 = value_179;
        value_62 = fda;
    LABEL_223:
        value_187 = 0;
        value_179 = value_61;
        if (value_62 <= 0 || value_62 != game) {
            fda = value_62;
        LABEL_406:
            value_129 = 0;
            do {
                kernel_rest();
                usleep(0x30D40u);
                if (value_60) {
                    clock_gettime(4, buffer_1);
                    if (1000LL * *(uint64 *)buffer_1 + *(uint64 *)&buffer_1[8] / 0xF4240uLL - g_born < 0xEA60)
                        break;
                }
                if ((uint32)find_game(game) != game)
                    break;
                value_19 = value_129 < 0x708;
                value_129 += 200;
            } while (value_19);
            goto LABEL_42;
        }
        value_63 = 0;
        value_187 = 0;
        LOW32(ptr) = 0;
        LOW32(text_61) = 0;
        value_183 = 0;
        while (1) {
            value_64 = 10;
            if (wait_and_serve_busy > 0)
                value_64 = 3;
            kernel_rest();
            usleep(1000 * value_64);
            serve_reads_2 = serve_reads(game, g_reads);
            if (serve_reads_2 < 0)
                goto LABEL_41;
            value_180 = value_64;
            value_65 = wait_and_serve_busy - value_64;
            value_66 = game;
            if (serve_reads_2)
                value_65 = 500;
            wait_and_serve_busy = value_65;
            watch(game, (int)value_63 >= value_183);
            if ((int)value_63 >= value_183) {
                value_183 = value_63 + 400;
                if (g_watches)
                    break;
            }
        LABEL_275:
            game = value_66;
            value_85 = value_180;
            if ((int)value_63 < (int)ptr)
                goto LABEL_669;
            LOW32(ptr) = value_63 + 40;
            if (g_pak < 0 || !g_fetches)
                goto LABEL_669;
            vector_1.m128i_i64[0] = 0;
            memset(&vector_20, 0, sizeof(vector_20));
            memset(&vector_19, 0, sizeof(vector_19));
            wide_22 = 0u;
            memset(buffer_1, 0, sizeof(buffer_1));
            if ((uint32)mdbg_copyout(game, g_fetches, buffer_1, 128))
                goto LABEL_390;
            value_86 = 1;
            value_87 = 0;
            value_188 = value_63;
            do {
                if (*(uint32 *)&buffer_1[16 * value_87] == 1) {
                    value_88 = *(uint32 *)&buffer_1[16 * value_87 + 4];
                    LOW32(amount_2) = 3;
                    s2b = value_86;
                    if ((uint32)value_88 < int_6e6638) {
                        value_89 = 3 * value_88;
                        value_90 = (uint32)((int *)&g_index)[2 * value_89 + 7];
                        if (value_90 > 0x10000) {
                            game = value_178;
                        } else {
                            value_91 = (uint32)((int *)&g_index)[2 * value_89 + 6];
                            value_92 = 0;
                            pointer_18 = (uint32 *)&((int *)&g_index)[2 * value_89 + 7];
                            fdc = g_pak;
                            while (value_90 > value_92) {
                                value_93 = pread(fdc, (char *)&data_7b7390 + value_92, value_90 - value_92, value_92 + value_91);
                                value_92 += value_93;
                                if (value_93 <= 0) {
                                    game = value_178;
                                    value_85 = value_180;
                                    LOW32(amount_2) = 3;
                                    goto LABEL_281;
                                }
                            }
                            game = value_178;
                            value_85 = value_180;
                            LOW32(amount_2) =
                                (((uint32)mem_write(value_178, *(uint64 *)&buffer_1[16 * value_87 + 8], &data_7b7390, *pointer_18) |
                                  0x300000000uLL) -
                                 1) >>
                                32;
                        }
                    }
                LABEL_281:
                    vector_34.m256_f32[0] = amount_2;
                    mem_write_4 = mem_write(game, g_fetches + 16 * value_87, &vector_34, 4u);
                    value_86 = s2b;
                    if (mem_write_4)
                        break;
                }
                value_86 = value_87++ < 7;
            } while (value_87 != 8);
            LOW32(value_63) = value_188;
            if (!value_86) {
            LABEL_669:
                if ((int)value_63 >= (int)text_61) {
                    if ((uint32)serve_map(game, 0)) {
                        fda = game;
                        value_187 = 0;
                        goto LABEL_42;
                    }
                    LOW32(text_61) = value_63 + 30;
                }
                value_63 = (uint32)(value_85 + value_63);
                if ((uint32)value_63 < 0x7D0)
                    continue;
            }
            goto LABEL_41;
        }
        vector_1.m128i_i64[0] = 0;
        memset(&vector_32, 0, sizeof(vector_32));
        memset(&vector_31, 0, sizeof(vector_31));
        memset(&vector_30, 0, sizeof(vector_30));
        memset(&vector_29, 0, sizeof(vector_29));
        memset(&vector_28, 0, sizeof(vector_28));
        memset(&vector_27, 0, sizeof(vector_27));
        memset(&vector_26, 0, sizeof(vector_26));
        memset(&vector_25, 0, sizeof(vector_25));
        memset(&vector_24, 0, sizeof(vector_24));
        memset(&vector_23, 0, sizeof(vector_23));
        memset(&vector_22, 0, sizeof(vector_22));
        memset(&vector_21, 0, sizeof(vector_21));
        memset(&vector_20, 0, sizeof(vector_20));
        memset(&vector_19, 0, sizeof(vector_19));
        wide_22 = 0u;
        memset(buffer_1, 0, sizeof(buffer_1));
        if ((uint32)mdbg_copyout(game, g_watches, buffer_1, 512)) {
        LABEL_390:
            value_124 = getpid();
            if (g_own_known) {
                value_125 = value_124;
                if (kernel_get_ucred_authid(value_124) != g_own_authid) {
                    kernel_set_ucred_authid(value_125, g_own_authid, value_126);
                    kernel_set_ucred_caps(value_125, &g_own_caps, value_127);
                }
            }
        LABEL_41:
            fda = game;
            goto LABEL_42;
        }
        value_188 = value_63;
        value_67 = 1;
        value_68 = -69;
        value_69 = 2147483579;
        value_70 = 0;
        value_71 = 0;
        while (2) {
            if (*(uint32 *)&buffer_1[value_70] != 1)
                goto LABEL_240;
            fdb = value_67;
            pointer_10 = (int64 *)&buffer_1[value_70 + 8];
            text_19 = src;
            text_20 = value_70 + g_near + 64;
            *(uint64 *)src = text_20;
            if (g_only_data)
                text_19 = &buffer_1[value_70 + 8];
            *(uint64 *)s = *(uint64 *)text_19;
            if (g_only_data != 1) {
                value_74 = *pointer_10;
                s2a = &buffer_1[value_70 + 8];
                WORD2(value_184) = 0;
                LOW32(value_184) = 0;
                if ((uint32)mdbg_copyout(value_178, value_74, &value_184, 6)) {
                    value_75 = getpid();
                    if (g_own_known) {
                        value_76 = value_75;
                        if (kernel_get_ucred_authid(value_75) != g_own_authid) {
                            kernel_set_ucred_authid(value_76, g_own_authid, value_77);
                            kernel_set_ucred_caps(value_76, &g_own_caps, value_78);
                        }
                    }
                LABEL_237:
                    say("watch %d: 0x%llx does not start as expected\n", value_71, *(uint64 *)s2a);
                } else {
                    if ((uint32)value_184 ^ 0xE5894855 | WORD2(value_184) ^ 0x5741 &&
                        (uint32)value_184 ^ 0xE5894855 | WORD2(value_184) ^ 0x5641 &&
                        (uint32)value_184 ^ 0xE5894855 | WORD2(value_184) ^ 0x5053) {
                        goto LABEL_237;
                    }
                    vector_9 = (Vec256)v256_pbroadcastb(*(Vec128 *)&byte_dc300);
                    vector_1 = *(Vec128 *)vector_9.m256_f32;
                    value_79 = *(uint64 *)&buffer_1[value_70 + 8];
                    value_80 = *(uint64 *)&buffer_1[value_70 + 16];
                    vector_34 = vector_9;
                    LOW16(vector_34.m256_f32[5]) = 0;
                    LOW32(vector_34.m256_f32[4]) = 9727;
                    *(uint64 *)((char *)&vector_34.m256_f32[5] + 2) = value_80;
                    LOW32(vector_34.m256_f32[0]) = value_184;
                    LOW16(vector_34.m256_f32[1]) = WORD2(value_184);
                    if (!((uint64)(value_69 + value_79 - g_near) >> 32)) {
                        BYTE2(vector_34.m256_f32[1]) = -23;
                        *(uint32 *)((char *)&vector_34.m256_f32[1] + 3) = value_68 + value_79 - g_near;
                        if ((uint64)(value_70 + g_near - value_79 - 2147483573) >= 0xFFFFFFFF00000000LL &&
                            !(uint32)mem_write(value_178, text_20, &vector_34, 0x20u)) {
                            vector_1.m128i_i64[0] = 0;
                            memset(&vector_36, 0, sizeof(vector_36));
                            if ((uint32)mdbg_copyout(value_178, text_20, &vector_36, 32)) {
                                value_81 = getpid();
                                if (g_own_known) {
                                    value_82 = value_81;
                                    if (kernel_get_ucred_authid(value_81) != g_own_authid) {
                                        kernel_set_ucred_authid(value_82, g_own_authid, value_83);
                                        kernel_set_ucred_caps(value_82, &g_own_caps, value_84);
                                    }
                                }
                            } else {
                                wide_5 = *(uint128 *)vector_36.m256_f32;
                                wide_6 = *(uint128 *)&vector_36.m256_f32[4];
                                *(uint128 *)vector_10.m256i_i8 =
                                    JOIN128(*((uint64 *)&wide_5 + 1), *(uint64 *)vector_36.m256_f32) ^ *(uint128 *)vector_34.m256_f32;
                                *(uint128 *)&vector_10.m256i_u64[2] = JOIN128(*((uint64 *)&wide_6 + 1), *(uint64 *)&vector_36.m256_f32[4]) ^
                                                                      *(uint128 *)&vector_34.m256_f32[4];
                                vector_1 = *(Vec128 *)vector_10.m256i_i8;
                                if (v256_ptestz(vector_10, vector_10) &&
                                    !(uint32)mem_write(value_178, value_70 + g_watches + 24, src, 8u)) {
                                    text_22 = *(uint64 *)&buffer_1[value_70 + 8];
                                    text_23 = "target out of reach\n";
                                    if (!((uint64)(g_near - text_22 + value_70 + 0x80000000LL + 75) >> 32)) {
                                        value_190 = -23;
                                        value_191 = value_70 + g_near - text_22 + 75;
                                        text_23 = "patch failed\n";
                                        if (!(uint32)mem_write(value_178, text_22, &value_190, 5u)) {
                                            say("watch %d set at 0x%llx\n", value_71, *(uint64 *)s2a);
                                            value_72 = 2;
                                            goto LABEL_239;
                                        }
                                    }
                                    say(text_23, *(double *)vector_10.m256i_i64, *(double *)vector_2.m128i_i64);
                                }
                            }
                        }
                    }
                    say("watch %d: could not hook it\n", value_71);
                }
                value_72 = 3;
                goto LABEL_239;
            }
            if (*(uint32 *)&buffer_1[value_70 + 4] && (mem_write_3 = mem_write(value_178, value_70 + g_watches + 24, s, 8u),
                                                       pointer_10 = (int64 *)&buffer_1[value_70 + 8], !mem_write_3)) {
                gate_add_2 =
                    gate_add(value_178, g_near, (int)value_71 + 2, *(uint64 *)&buffer_1[value_70 + 8], *(uint64 *)&buffer_1[value_70 + 16]);
                value_73 = *(uint64 *)&buffer_1[value_70 + 8];
                if (gate_add_2)
                    goto LABEL_248;
                value_72 = 2;
                text_21 = "set in the gate";
            } else {
                value_73 = *pointer_10;
            LABEL_248:
                text_21 = "could not be set";
                value_72 = 3;
                if (!*(uint32 *)&buffer_1[value_70 + 4])
                    text_21 = "not one of the scripts' natives, not possible when entering through data";
            }
            say("watch %d: 0x%llx %s\n", value_71, value_73, text_21);
        LABEL_239:
            LOW32(vector_34.m256_f32[0]) = value_72;
            mem_write_2 = (uint32)mem_write(value_178, value_70 + g_watches, &vector_34, 4u) == 0;
            value_67 = fdb;
            if (!mem_write_2)
                break;
        LABEL_240:
            value_19 = value_71++ < 0xF;
            value_67 = value_19;
            value_70 += 32;
            value_68 -= 32;
            value_69 -= 32;
            if (value_70 != 512)
                continue;
            break;
        }
        value_66 = value_178;
        value_63 = value_188;
        if ((value_67 & 1) == 0)
            goto LABEL_275;
        game = value_178;
        fda = value_178;
    LABEL_42:
        value_10 = game;
        if (unlink("/data/leonida/mods/thirdparty/.goodloader/stop"))
            continue;
        break;
    }
    text_56 = (char *)&data_d2228;
    if ((int)fda > 0)
        text_56 = ": the mods in this game keep running, but nothing they save reaches the disk any more";
LABEL_665:
    value_1 = 0;
    say("told to stop (/data/leonida/mods/thirdparty/.goodloader/stop)%s\n", text_56);
    pthread_mutex_lock(&g_say_lock);
    say_write(g_say_all, 1);
    say_write(data_672e38, 0);
    pthread_mutex_unlock(&g_say_lock);
    return value_1;
}
#endif

int64 find_game(int arg_1) {
    int current_find_process_told, value_5;
    uint32 value_1, value_3, value_6;
    int64 value_2, value_4;
    bool value_7;
    uint64 value_8;
    size_t value_9;
    char *text_1;
    char *text_2;
    char *text_3;
    char *text_4;
    char *text_5;
    int *pointer_1;
    char *text_6;
    int name[4];
    size_t oldlenp[6];

    oldlenp[0] = 0;
    *(uint128 *)name = block_dc920;
    if (!sysctl(name, 4u, 0, oldlenp, 0, 0) && oldlenp[0]) {
        oldlenp[0] += (oldlenp[0] >> 2) + 0x2000;
        text_1 = (char *)malloc(oldlenp[0]);
        text_2 = text_1;
        if (text_1 && !sysctl(name, 4u, text_1, oldlenp, 0, 0))
            goto LABEL_23;
        free(text_2);
    }
    oldlenp[0] = 0;
    if (!sysctl(name, 4u, 0, oldlenp, 0, 0) && oldlenp[0]) {
        oldlenp[0] += (oldlenp[0] >> 2) + 0x2000;
        text_3 = (char *)malloc(oldlenp[0]);
        text_2 = text_3;
        if (text_3 && !sysctl(name, 4u, text_3, oldlenp, 0, 0))
            goto LABEL_23;
        free(text_2);
    }
    oldlenp[0] = 0;
    if (!sysctl(name, 4u, 0, oldlenp, 0, 0) && oldlenp[0]) {
        oldlenp[0] += (oldlenp[0] >> 2) + 0x2000;
        text_4 = (char *)malloc(oldlenp[0]);
        text_2 = text_4;
        if (text_4 && !sysctl(name, 4u, text_4, oldlenp, 0, 0))
            goto LABEL_23;
        free(text_2);
    }
    oldlenp[0] = 0;
    if (sysctl(name, 4u, 0, oldlenp, 0, 0) || !oldlenp[0]) {
    LABEL_21:
        current_find_process_told = find_process_told;
        value_1 = -2;
        ++find_process_told;
        if (!current_find_process_told) {
            pointer_1 = __error();
            text_6 = strerror(*pointer_1);
            say("the list of processes cannot be read: %s\n", text_6);
        }
        return value_1;
    }
    oldlenp[0] += (oldlenp[0] >> 2) + 0x2000;
    text_5 = (char *)malloc(oldlenp[0]);
    text_2 = text_5;
    if (!text_5 || sysctl(name, 4u, text_5, oldlenp, 0, 0)) {
        free(text_2);
        goto LABEL_21;
    }
LABEL_23:
    value_1 = -1;
    value_9 = oldlenp[0];
    if (oldlenp[0] >= 0x81) {
        value_2 = 0;
        do {
            value_3 = *(uint32 *)&text_2[value_2 + 72];
            if (!value_3)
                break;
            value_4 = *(int *)&text_2[value_2];
            if (!*(uint32 *)&text_2[value_2])
                break;
            value_5 = strncmp(&text_2[value_2 + 447], "eboot.bin", 0xAu);
            value_6 = value_1;
            if (value_3 == arg_1)
                value_6 = value_3;
            if (value_1 == -1)
                value_6 = value_3;
            value_7 = value_5 == 0;
            value_8 = value_2 + value_4 + 128;
            value_2 += value_4;
            if (value_7)
                value_1 = value_6;
        } while (value_8 < value_9);
    }
    free(text_2);
    return value_1;
}

extern long kqueue();
extern long kevent();
extern Vec256 ymmword_671C80;
extern Vec256 ymmword_DD250;
extern Vec256 ymmword_DD270;

int64 install(uint32 arg_1, double amount_1) {
    int mode, value_1, suspected_2, value_6, suspected_3, value_8, value_12, value_13, value_14, value_17, borrow_find_2, data_ready_2,
        value_28, value_31;
    int value_35, value_36, value_44, value_51, value_52, disk_layout_2, value_63, value_64, value_65, current_g_pak, gate_open_2, patch_2,
        value_84, value_85;
    int mem_write_2, value_100, value_108, value_120, value_121, map_new_2, borrow_ask_2, borrow_ask_3, page_set_execute_2, mem_read_2,
        value_171, value_175, value_183;
    uint64 value_2, value_5, value_10, value_11, value_16, value_22, value_23, value_25, value_26, value_29, value_30, value_34, value_37,
        value_38;
    uint64 value_40, value_43, value_46, value_47, value_48, value_53, value_55, value_58, value_59, value_62, value_66, value_68, value_69,
        value_71;
    uint64 value_77, value_82, value_93, value_101, value_104, value_106, value_109, value_115, value_117, value_118, value_123, value_124,
        value_125, value_126;
    uint64 value_128, value_130, value_131, value_132, value_133, value_134, value_135, value_137, value_138, value_140, value_141,
        value_142, value_146, value_148;
    uint64 value_149, value_153, value_154, value_162, value_169, value_174, import_7, value_176, value_177, value_180, value_185,
        value_186, value_188;
    int64 value_3, value_4, value_7, value_9, page_tables_2, page_tables_3, value_18, value_19, value_21, result, value_32, value_33,
        current_g_shift, i;
    int64 value_42, value_45, current_g_from_folder_2, value_49, value_50, value_54, value_56, value_57, value_60, value_61, value_67,
        value_70, value_72, current_g_near;
    int64 value_74, value_76, value_78, value_79, value_80, value_81, current_g_from_folder_1, current_g_game, value_87, value_88, value_91,
        value_92, text_16, value_94;
    int64 value_95, value_98, value_99, value_102, text_17, import, import_2, import_3, value_110, value_111, value_114, value_116,
        value_122, value_127;
    int64 value_129, value_136, value_139, value_144, value_145, value_147, import_4, value_150, value_151, import_5, import_6, value_152,
        value_155, value_156;
    int64 value_160, value_161, value_164, value_165, current_g_from_folder_3, value_166, value_167, value_168, value_170, value_172,
        value_173, import_8, current_g_from_folder_4, value_179;
    int64 value_181, value_184, import_9, ask_block_2;
    uint32 value_15, value_27, value_73, value_89, value_90, value_96, value_97, value_103, value_105, value_158, value_159, value_163,
        value_178, value_182;
    uint32 value_189;
    bool value_20, value_24, value_75, value_86, value_107;
    char value_39, value_41, value_83, value_112, value_113;
    double amount_2, amount_3;
    size_t value_119, value_143, n, value_187;
    int64 value_157;
    Vec256 vector_1, buf, vector_4, s2, vector_5;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11, wide_12, wide_13, wide_14;
    Vec256 vector_2, vector_3;
    uint32 *mem_map_2;
    void *mem_map_3;
    uint32 *pointer_1;
    char *text_1;
    uint32 *pointer_2;
    char *text;
    uint64 *mem_map_4;
    uint64 *pointer_3;
    char *text_2;
    char *text_3;
    void *pointer_4;
    uint64 *pointer_5;
    uint32 *pointer_6;
    char *text_4;
    uint64 *pointer_7;
    uint32 *pointer_8;
    void *pointer_9;
    void *pointer_10;
    void *pointer_11;
    char *text_5;
    char *text_6;
    Vec256 *p_s2;
    char *text_7;
    char *text_8;
    DIR *pointer_12;
    char *text_9;
    void *pointer_13;
    uint64 *current_g_disk;
    char *text_10;
    char *text_11;
    uint32 *pointer_14;
    void *pointer_15;
    uint32 *pointer_16;
    char *text_12;
    DIR *pointer_17;
    char *text_13;
    uint32 *pointer_18;
    char *text_14;
    char *text_15;
    size_t *p_n;
    char *text_18;
    char *text_19;
    DIR *slurp_2;
    char *text_20;
    uint64 *pointer_19;
    char *mod_2;
    uint8 *pointer_20;
    Vec256 *pointer_21;
    char *text_21;
    DIR *slurp_3;
    char *text_22;
    char *text_23;
    char *text_24;
    DIR *pointer_22;
    char *mod_3;
    uint64 *mem_map_5;
    uint64 *pointer_23;
    DIR *pointer_24;
    uint32 *pointer_25;
    uint64 *mem_map_6;
    uint64 *pointer_26;
    char *current_g_disk_2;
    char *text_25;
    char *text_26;
    uint64 *pointer_27;
    char *text_27;
    uint32 *pointer_28;
    char *text_28;
    uint32 *pointer_29;
    void *pointer_30;
    char *text_29;
    uint64 dest[63];
    uint128 tp[32];
    uint8 buffer_1[44];
    uint8 buffer_2[60];
    char *text_30;
    void *pointer_31;
    char *text_31;
    void *pointer_32;
    void *src;
    uint32 *pointer_33;
    DIR *pointer_34;
    char *s1;
    DIR *dirp;
    void *base;
    void *ptr;

    // Never set in the original either: leftovers of the registers.
    value_91 = 0;
    value_92 = 0;
    value_98 = 0;
    value_99 = 0;
    mode = read_mode();
    value_1 = 0;
    g_start = 0;
    if (mode != 13)
        value_1 = mode;
    if (value_1 == -1) {
        say("unknown mode: doing nothing\n", amount_1);
        return 4294967294LL;
    }
    if (value_1 == 11 || (g_only_data & 1) == 0) {
        if ((g_only_data & 1) != 0)
            goto LABEL_14;
    } else {
        if (!(uint32)data_ready(arg_1)) {
            say("the script slots do not hold what is expected: the game is still opening, or another program is in them\n", amount_1);
            return 0xFFFFFFFFLL;
        }
        if (g_only_data)
            goto LABEL_14;
    }
    if (!(uint32)has_prologue(arg_1, AT(uint64, g_game, 256), kPrologue)) {
        say("the first bytes of PLAYER_PED_ID are not the expected ones\n", amount_1);
        return 0xFFFFFFFFLL;
    }
    if (!g_only_data && !(uint32)has_prologue(arg_1, AT(uint64, g_game, 264), g_game + 272)) {
        say("the first bytes of the draw list function are not the expected ones\n", amount_1);
        return 0xFFFFFFFFLL;
    }
LABEL_14:
    value_189 = arg_1;
    if (value_1 == 11) {
        value_2 = 0x80000000LL;
        *(uint64 *)s2.m256_f32 = 0;
        mem_map_2 = mem_map((void *)arg_1, &s2);
        value_3 = *(uint64 *)s2.m256_f32;
        mem_map_3 = mem_map_2;
        src = 0;
        say("map: %zu pieces\n", *(size_t *)s2.m256_f32);
        ptr = mem_map_3;
        if (mem_map_3 && value_3) {
            value_4 = value_3;
            pointer_1 = (char *)ptr + 16;
            do {
                value_5 = *((uint64 *)pointer_1 - 2);
                if (value_5 < 0x80000000)
                    say("  0x%09llx-0x%09llx %d\n", value_5, *((uint64 *)pointer_1 - 1), *pointer_1);
                pointer_1 += 6;
                --value_4;
            } while (value_4);
            pointer_2 = (char *)ptr + 16;
            src = 0;
            do {
                value_10 = *((uint64 *)pointer_2 - 2);
                if (value_10 < 0x80000000)
                    goto LABEL_35;
                value_11 = *((uint64 *)pointer_2 - 1) - value_10;
                if (value_11 < 0x1000000)
                    goto LABEL_35;
                *(uint64 *)&tp[0] = 0;
                g_page_marks = 0;
                page_tables_2 = page_tables(value_189);
                if (page_tables_2) {
                    value_12 = kernel_copyout(page_tables_2 + 8 * ((value_10 >> 39) & 0x1FF), tp, 8);
                    src = 0x0LL + 3;
                    if (!value_12) {
                        value_9 = *(uint64 *)&tp[0];
                        if ((tp[0] & 1) != 0) {
                            g_page_marks |= *(uint64 *)&tp[0] & 0x8400000000000000LL;
                            if (LOW_INT8(tp[0]) < 0)
                                goto LABEL_34;
                            value_13 = kernel_copyout(
                                KERNEL_ADDRESS_DMAP_BASE + (*(uint64 *)&tp[0] & 0xFFFFFFFFFF000LL) + 8 * ((value_10 >> 30) & 0x1FF), tp, 8);
                            src = 0x0LL + 2;
                            if (!value_13) {
                                value_9 = *(uint64 *)&tp[0];
                                if ((tp[0] & 1) != 0) {
                                    g_page_marks |= *(uint64 *)&tp[0] & 0x8400000000000000LL;
                                    if (LOW_INT8(tp[0]) < 0)
                                        goto LABEL_34;
                                    value_14 = kernel_copyout(KERNEL_ADDRESS_DMAP_BASE + (*(uint64 *)&tp[0] & 0xFFFFFFFFFF000LL |
                                                                                          ((uint32)value_10 >> 18) & 0xFF8),
                                                              tp, 8);
                                    src = 0x0LL + 1;
                                    if (!value_14) {
                                        value_9 = *(uint64 *)&tp[0];
                                        if ((tp[0] & 1) != 0) {
                                            g_page_marks |= *(uint64 *)&tp[0] & 0x8400000000000000LL;
                                            if (LOW_INT8(tp[0]) < 0)
                                                goto LABEL_34;
                                            if ((uint32)kernel_copyout(KERNEL_ADDRESS_DMAP_BASE + (*(uint64 *)&tp[0] & 0xFFFFFFFFFF000LL |
                                                                                                   ((uint32)value_10 >> 9) & 0xFF8),
                                                                       (int64)tp, 8)) {
                                                value_9 = 0;
                                                src = 0;
                                                goto LABEL_34;
                                            }
                                            value_9 = *(uint64 *)&tp[0];
                                            src = 0;
                                            if ((tp[0] & 1) != 0) {
                                                g_page_marks |= *(uint64 *)&tp[0] & 0x8400000000000000LL;
                                                goto LABEL_34;
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
                value_9 = 0;
            LABEL_34:
                say("  0x%llx %llu KB rights %d page 0x%016llx level %d\n", value_10, value_11 >> 10, *pointer_2, value_9, (uint32)src);
            LABEL_35:
                pointer_2 += 6;
                --value_3;
            } while (value_3);
        }
        value_15 = value_189;
        value_16 = AT(uint64, g_game, 256);
        *(uint64 *)&tp[0] = 0;
        g_page_marks = 0;
        page_tables_3 = page_tables(value_189);
        if (!page_tables_3 ||
            (value_17 = kernel_copyout(page_tables_3 + 8 * ((value_16 >> 39) & 0x1FF), tp, 8), src = 0x0LL + 3, value_17) ||
            (value_18 = *(uint64 *)&tp[0], (tp[0] & 1) == 0)) {
            value_18 = 0;
        LABEL_56:
            say("page of the game's code: 0x%016llx level %d\n", value_18, (uint32)src);
            free(ptr);
            borrow_find_2 = borrow_find(value_15, tp);
            if (g_only_data) {
                value_19 = g_shift + 0x400000;
                data_ready_2 = data_ready(value_15);
                text = "as expected";
                if (!data_ready_2)
                    text = "different";
                say("through data: the game starts at 0x%llx; script slots: %s\n", value_19, text, amount_1);
            }
            value_20 = 0;
            say("padding: code 0x%llx data 0x%llx\n", *((uint64 *)&tp[0] + 1), *(uint64 *)&tp[1]);
            if (kernel_function(value_15, "mmap"))
                value_20 = kernel_function(value_15, "__error") != 0;
            dest[0] = 0;
            mem_map_4 = (uint64 *)mem_map((void *)value_15, dest);
            if (mem_map_4) {
                value_21 = dest[0];
                if (g_only_data)
                    value_2 = g_shift + 0x1003FC000LL;
                value_22 = (AT(uint64, g_game, 280) + 2113535LL) & 0xFFFFFFFFFFFFC000LL;
                if (dest[0]) {
                    pointer_3 = mem_map_4 + 1;
                    do {
                        if (*pointer_3 > value_22) {
                            value_23 = *(pointer_3 - 1);
                            value_24 = value_23 < value_22;
                            value_25 = value_23 - value_22;
                            if (!value_24 && value_25 > 0x3FFF)
                                break;
                            value_22 = (*pointer_3 + 0x3FFF) & 0xFFFFFFFFFFFFC000LL;
                        }
                        pointer_3 += 3;
                        --value_21;
                    } while (value_21);
                }
                value_26 = value_22;
                if (value_2 - value_22 < 0x4000)
                    value_26 = 0;
                if (value_2 <= value_22)
                    value_26 = 0;
            } else {
                value_26 = 0;
            }
            free(mem_map_4);
            say("free place nearby: 0x%llx\n", value_26);
            text_2 = "everything ready to ask for memory";
            if (!value_26)
                text_2 = "something is missing";
            if (!value_20)
                text_2 = "something is missing";
            if (borrow_find_2)
                text_2 = "something is missing";
            say("look: %s\n", text_2, amount_1);
            return 4294967294LL;
        }
        g_page_marks |= *(uint64 *)&tp[0] & 0x8400000000000000LL;
        if (LOW_INT8(tp[0]) < 0)
            goto LABEL_56;
        value_35 =
            kernel_copyout(KERNEL_ADDRESS_DMAP_BASE + (*(uint64 *)&tp[0] & 0xFFFFFFFFFF000LL) + 8 * ((value_16 >> 30) & 0x1FF), tp, 8);
        src = 0x0LL + 2;
        if (!value_35) {
            value_18 = *(uint64 *)&tp[0];
            if ((tp[0] & 1) != 0) {
                g_page_marks |= *(uint64 *)&tp[0] & 0x8400000000000000LL;
                if (LOW_INT8(tp[0]) < 0) {
                LABEL_119:
                    value_15 = value_189;
                    goto LABEL_56;
                }
                value_36 = kernel_copyout(
                    KERNEL_ADDRESS_DMAP_BASE + (*(uint64 *)&tp[0] & 0xFFFFFFFFFF000LL | ((uint32)value_16 >> 18) & 0xFF8), tp, 8);
                src = 0x0LL + 1;
                if (!value_36) {
                    value_18 = *(uint64 *)&tp[0];
                    if ((tp[0] & 1) != 0) {
                        g_page_marks |= *(uint64 *)&tp[0] & 0x8400000000000000LL;
                        if (LOW_INT8(tp[0]) < 0)
                            goto LABEL_119;
                        if ((uint32)kernel_copyout(KERNEL_ADDRESS_DMAP_BASE +
                                                       (*(uint64 *)&tp[0] & 0xFFFFFFFFFF000LL | ((uint32)value_16 >> 9) & 0xFF8),
                                                   (int64)tp, 8)) {
                            value_18 = 0;
                            src = 0;
                            goto LABEL_119;
                        }
                        value_18 = *(uint64 *)&tp[0];
                        src = 0;
                        if ((tp[0] & 1) != 0) {
                            g_page_marks |= *(uint64 *)&tp[0] & 0x8400000000000000LL;
                            goto LABEL_119;
                        }
                    }
                }
            }
        }
        value_18 = 0;
        goto LABEL_119;
    }
    if (suspected("/nobody") >= 2) {
        list_mods();
        suspected_2 = suspected("/nobody");
        value_6 = int_6a0748;
        if (int_6a0748 > 0) {
            LOW32(ptr) = value_1;
            suspected_3 = suspected_2;
            text_1 = s1;
            value_7 = 0;
            value_8 = 0;
            do {
                if (!*((uint32 *)text_1 + 74) && *((uint32 *)text_1 + 76)) {
                    if (suspected_3 >= 2) {
                        ++value_8;
                        mod_set(text_1 - 352, 0, "%s",
                                "waits: the game closed twice within a minute and nothing names a mod. Back at the next start after a "
                                "minute of play without mods");
                        value_6 = int_6a0748;
                    } else if (!strcmp(text_1, "waits: the game closed twice within a minute and nothing names a mod. Back at the next "
                                               "start after a minute of play without mods")) {
                        *text_1 = 0;
                    }
                }
                ++value_7;
                text_1 += 664;
            } while (value_7 < value_6);
            value_1 = (int)ptr;
            if (value_8) {
                value_27 = value_189;
                text_3 = "a start without mods: the game has ended early twice and nothing names a mod\n";
                value_28 = 2;
            LABEL_93:
                g_start = value_28;
                say(text_3, amount_1);
                clock_gettime(4, tp);
                value_30 = 1000LL * *(uint64 *)&tp[0] + *((uint64 *)&tp[0] + 1) / 0xF4240uLL;
                if (fd >= 0)
                    close(fd);
                memset(g_run, 0, 0x19B0u);
                g_run[0] = value_27;
                long_670280 = value_30;
                long_670278 = value_30;
                tp[0] = value_27;
                tp[1] = 0u;
                value_31 = kqueue();
                fd = value_31;
                if (value_31 >= 0 && (uint32)kevent((uint32)value_31, tp, 1, 0, 0, 0)) {
                    close(fd);
                    fd = -1;
                }
                return 4294967294LL;
            }
        }
    }
    value_27 = value_189;
    if (!(uint32)read_mods(value_189)) {
        text_3 = "no mods to start\n";
        value_28 = 1;
        goto LABEL_93;
    }
    g_start = 3;
    clock_gettime(4, tp);
    say("time: %s, %llu ms after the game was opened\n", "folder read",
        1000LL * *(uint64 *)&tp[0] + *((uint64 *)&tp[0] + 1) / 0xF4240uLL - g_born);
    value_29 = (char *)vp_host_end - "VHST\x1B";
    pointer_4 = malloc((char *)vp_host_end - "VHST\x1B");
    if (!pointer_4)
        return 0xFFFFFFFFLL;
    src = pointer_4;
    memcpy(pointer_4, "VHST\x1B", (char *)vp_host_end - "VHST\x1B");
    if (vp_host_end == (uint8 *__ptr32 *)"VHST\x1B") {
    LABEL_91:
        say("error: there is no in-game part for %s: the game is left alone\n", *(char **)g_game);
    LABEL_126:
        free(src);
        return 4294967294LL;
    }
    pointer_5 = src;
    while (1) {
        if (value_29 < 0x1F8 || *(uint32 *)pointer_5 != 1414744150) {
            say("error: /data/host.bin is not an in-game part\n", amount_1);
            goto LABEL_126;
        }
        value_32 = *((uint32 *)pointer_5 + 1);
        if ((uint32)value_32 != 27) {
            text_4 = "a new in-game part";
            if ((uint32)value_32 > 0x1B)
                text_4 = "the new loader";
            say("error: the in-game part is version %u and this loader is %u: %s is needed. The game is left alone\n", value_32, 27, text_4,
                amount_1);
            goto LABEL_126;
        }
        if (pointer_5[2] + 8LL > value_29 || pointer_5[12] + 8LL > value_29) {
            say("error: the in-game part has an odd header\n", amount_1);
            goto LABEL_126;
        }
        pointer_6 = (uint32 *)(pointer_5[35] + pointer_5[34]);
        value_33 = pointer_5[48];
        value_34 = (uint64)&pointer_6[value_33];
        if (value_34 < 0x1F8 || value_29 < value_34) {
            say("error: the in-game part is incomplete\n", amount_1);
            goto LABEL_126;
        }
        if (pointer_5[46] == AT(uint64, g_game, 8))
            break;
        pointer_5 = (uint64 *)((char *)pointer_5 + value_34);
        value_29 -= value_34;
        if (!value_29)
            goto LABEL_91;
    }
    current_g_shift = g_shift;
    if (!g_shift)
        goto LABEL_138;
    if (!value_33) {
        say("error: this in-game part cannot be moved\n", amount_1);
        goto LABEL_126;
    }
    for (i = 0; i != value_33; ++i) {
        value_37 = *(uint32 *)((char *)&pointer_6[i] + (uint64)pointer_5);
        if ((uint64)pointer_6 < value_37 || (uint64)pointer_6 - value_37 <= 3) {
            say("error: the address list of the in-game part is broken\n", amount_1);
            goto LABEL_126;
        }
        value_38 = *(uint32 *)((char *)pointer_5 + value_37);
        if (value_38 < 0x400000 || (current_g_shift + value_38) >> 31) {
            say("error: no game address at 0x%x of the in-game part\n", value_37);
            goto LABEL_126;
        }
        *(uint32 *)((char *)pointer_5 + value_37) = current_g_shift + value_38;
    }
    pointer_7 = pointer_5;
    pointer_8 = pointer_6;
    say("in-game part moved by 0x%llx: %llu addresses\n", current_g_shift, value_33);
    pointer_6 = pointer_8;
    pointer_5 = pointer_7;
LABEL_138:
    pointer_33 = pointer_6;
    pointer_32 = pointer_5;
    memcpy(dest, pointer_5, sizeof(dest));
    current_g_from_folder_4 = g_from_folder_1;
    pointer_9 = realloc(g_from_folder_0, g_from_folder_1 + 0x400000);
    if (!pointer_9) {
        say("error: no memory for the mods' files\n", amount_1);
        goto LABEL_126;
    }
    pointer_31 = pointer_9;
    g_from_folder_0 = 0;
    pointer_10 = opendir(block_d7074);
    if (!pointer_10)
        goto LABEL_185;
    pointer_11 = pointer_10;
    text_5 = (char *)readdir(pointer_10);
    if (!text_5) {
        closedir(pointer_11);
    LABEL_185:
        g_left_out_1 = 0;
        base = 0;
        goto LABEL_186;
    }
    LOW32(value_188) = 0;
    LOW32(ptr) = value_1;
    dirp = (DIR *)pointer_11;
    text_31 = (char *)pointer_31 + current_g_from_folder_4;
    value_186 = 0;
    base = 0;
    while (1) {
        value_39 = text_5[8];
        if (value_39 == 46)
            goto LABEL_171;
        s1 = text_5 + 8;
        value_40 = strlen(text_5 + 8);
        if (value_40 > 0x11F)
            goto LABEL_171;
        value_180 = value_40;
        if (value_40 >= 4) {
            text_6 = &s1[value_40 - 4];
            if (!strcasecmp(text_6, ".new") || !strcasecmp(text_6, ".log"))
                goto LABEL_171;
        }
        if (!strncmp(s1, "logs+", 5u))
            goto LABEL_171;
        p_s2 = &s2;
        if (value_39) {
            text_7 = s1;
            do {
                value_42 = 3;
                if (!strncmp(text_7, "%2B", 3u)) {
                    value_41 = 43;
                } else if (!strncmp(text_7, "%25", 3u)) {
                    value_41 = 37;
                } else if (!strncmp(text_7, "%2E", 3u)) {
                    value_41 = 46;
                } else {
                    value_41 = value_39;
                    value_42 = 1;
                    if (value_39 == 43)
                        value_41 = 47;
                }
                LOW8(p_s2->m256_f32[0]) = value_41;
                p_s2 = (Vec256 *)((char *)p_s2 + 1);
                value_39 = text_7[value_42];
                text_7 += value_42;
            } while (value_39);
        }
        LOW8(p_s2->m256_f32[0]) = 0;
        if (strlen((char *)&s2) <= 0x5F)
            break;
        value_27 = value_189;
        value_1 = (int)ptr;
    LABEL_171:
        pointer_12 = dirp;
    LABEL_172:
        text_5 = (char *)readdir(pointer_12);
        if (!text_5)
            goto LABEL_385;
    }
    value_27 = value_189;
    value_1 = (int)ptr;
    if (value_180 >= 4) {
        text_8 = &s1[value_180 - 4];
        if (!strcasecmp(text_8, ".asi") || !strcasecmp(text_8, ".dll")) {
            say("refused: a program among the files of the mods: %s\n", s1);
            goto LABEL_171;
        }
    }
    snprintf((char *)tp, 0x200u, "/data/leonida/mods/thirdparty/.goodloader/saves/%s", s1);
    if (stat((char *)tp, &buf))
        goto LABEL_171;
    if ((LOW16(buf.m256_f32[2]) & 0xF000) != 0x8000)
        goto LABEL_171;
    value_43 = strlen(s1);
    if (value_43 >= 4 && !strcasecmp(&s1[value_43 - 4], ".png") && *((int64 *)&wide_10 + 1) > 0x100000)
        goto LABEL_171;
    pointer_12 = dirp;
    if ((int)value_188 >= (int)value_186) {
        value_186 = (uint32)(2 * value_186 + 64);
        text_9 = (char *)realloc(base, 296LL * (int)value_186);
    } else {
        text_9 = (char *)base;
    }
    if (text_9) {
        value_44 = value_188;
        value_45 = 296LL * (int)value_188;
        strcpy(&text_9[value_45], s1);
        base = text_9;
        value_1 = (int)ptr;
        LOW32(value_188) = value_44 + 1;
        value_27 = value_189;
        *(uint64 *)&text_9[value_45 + 288] = *((uint64 *)&wide_10 + 1);
        goto LABEL_172;
    }
    value_27 = value_189;
    value_1 = (int)ptr;
LABEL_385:
    closedir(pointer_12);
    value_108 = value_188;
    if ((uint32)value_188) {
        qsort(base, (int)value_188, 0x128u, by_saved_size);
        g_left_out_1 = 0;
        if (value_108 > 0) {
            value_109 = 0;
            value_186 = (uint32)value_108;
            value_188 = 0;
            while (1) {
                value_111 = 296 * value_109;
                pointer_20 = base;
                value_180 = value_109;
                n = 0;
                s1 = (char *)base + 296 * value_109;
                snprintf((char *)tp, 0x200u, "/data/leonida/mods/thirdparty/.goodloader/saves/%s", s1);
                value_112 = pointer_20[value_111];
                pointer_21 = &s2;
                dirp = (DIR *)value_111;
                if (value_112) {
                    text_21 = s1;
                    do {
                        value_114 = 3;
                        if (!strncmp(text_21, "%2B", 3u)) {
                            value_113 = 43;
                        } else if (!strncmp(text_21, "%25", 3u)) {
                            value_113 = 37;
                        } else if (!strncmp(text_21, "%2E", 3u)) {
                            value_113 = 46;
                        } else {
                            value_113 = value_112;
                            value_114 = 1;
                            if (value_112 == 43)
                                value_113 = 47;
                        }
                        LOW8(pointer_21->m256_f32[0]) = value_113;
                        pointer_21 = (Vec256 *)((char *)pointer_21 + 1);
                        value_112 = text_21[value_114];
                        text_21 += value_114;
                    } while (value_112);
                }
                LOW8(pointer_21->m256_f32[0]) = 0;
                value_115 = strlen((char *)&s2);
                value_116 = value_115 + value_188 + 16;
                if ((uint64)(value_116 + *(uint64 *)((char *)dirp + (uint64)base + 288)) > 0x400000)
                    break;
                slurp_3 = (DIR *)((char *(*)())slurp)(tp, &n, amount_1);
                value_1 = (int)ptr;
                if (!slurp_3)
                    goto LABEL_389;
                slurp_2 = slurp_3;
                value_117 = n + value_116;
                if (value_117 < 0x400001) {
                    dirp = slurp_3;
                    value_118 = value_115 + 16;
                    value_119 = n;
                    value_120 = strlen((char *)&s2) | 0x80000000;
                    value_121 = stat((char *)tp, &buf);
                    text_22 = text_31;
                    value_122 = 10000000LL * *(uint64 *)&vector_4.m256_f32[2] + 116444736000000000LL;
                    value_123 = value_188;
                    if (value_121)
                        value_122 = 0;
                    *(uint32 *)&text_31[value_188] = value_120;
                    *(uint32 *)&text_22[value_123 + 4] = value_119;
                    *(uint64 *)&text_22[value_123 + 8] = value_122;
                    text_23 = &text_22[value_118 + value_123];
                    s1 = &text_22[value_123 + 16];
                    value_124 = strlen((char *)&s2);
                    memcpy(s1, &s2, value_124);
                    text_24 = text_23;
                    pointer_22 = dirp;
                    memcpy(text_24, dirp, value_119);
                    mod_3 = mod_of_data((char *)&s2);
                    say_for(mod_3, "saved file: %s (%zu bytes)", (char *)&s2, value_119);
                    free(pointer_22);
                    value_188 = value_117;
                    goto LABEL_391;
                }
            LABEL_390:
                text_20 = (char *)base;
                pointer_19 = (uint64 *)((char *)dirp + (uint64)base + 288);
                free(slurp_2);
                value_110 = 296LL * g_left_out_1++;
                memcpy(&text_20[value_110], s1, 0x128u);
                mod_2 = mod_of_data((char *)&s2);
                say_for(mod_2, "error: %s (%lld bytes) does not fit or cannot be read: the mod starts without it, and it stays as it is",
                        (char *)&s2, *pointer_19);
            LABEL_391:
                value_27 = value_189;
                value_109 = value_180 + 1;
                if (value_180 + 1 == value_186)
                    goto LABEL_187;
            }
            value_1 = (int)ptr;
        LABEL_389:
            slurp_2 = 0;
            goto LABEL_390;
        }
    } else {
        g_left_out_1 = 0;
    }
LABEL_186:
    value_188 = 0;
LABEL_187:
    free(g_left_out_0);
    g_from_folder_1 = 0;
    g_left_out_0 = base;
    memcpy(tp, pointer_32, 0x1F8u);
    pointer_13 = *(void **)&tp[17];
    if (*(uint64 *)&tp[17] < 0x1F8u ||
        (current_g_disk = (uint64 *)(*((uint64 *)&tp[17] + 1) + *(uint64 *)&tp[17]),
         (uint32 *)(*((uint64 *)&tp[17] + 1) + *(uint64 *)&tp[17]) != pointer_33) ||
        *((uint64 *)&tp[17] + 1) > *(uint64 *)&tp[18]) {
        text_10 = "error: the in-game part is incomplete\n";
    LABEL_265:
        value_49 = 0;
        say(text_10, amount_1);
        goto LABEL_266;
    }
    value_46 = *(uint64 *)&tp[2];
    current_g_from_folder_2 = g_from_folder_2;
    if (*(uint64 *)&tp[2] <= *(uint64 *)&tp[17])
        value_46 = *(uint64 *)&tp[17];
    if (g_from_folder_2) {
        current_g_disk = pointer_32;
        value_47 = (value_46 + 0x3FFF) & 0xFFFFFFFFFFFFC000LL;
        *((uint64 *)&tp[19] + 1) = value_47;
        *(uint64 *)&tp[20] = g_from_folder_2;
        *((uint64 *)pointer_32 + 39) = value_47;
        value_46 = current_g_from_folder_2 + value_47;
        current_g_disk[40] = current_g_from_folder_2;
    }
    value_48 = (value_46 + 4095) & 0xFFFFFFFFFFFFF000LL;
    if (value_48 >= 0x2000001) {
        value_49 = 0;
        say("error: the mods take %llu bytes and %u fit: the game is left alone\n", value_48, 0x2000000);
        goto LABEL_266;
    }
    value_50 = *(uint64 *)&tp[22];
    s1 = (char *)((value_46 + 4095) & 0xFFFFFFFFFFFFF000LL);
    value_180 = value_46;
    if (*(uint64 *)&tp[22]) {
        text_11 = 0;
        value_51 = open("/data/leonida/mods/thirdparty/.goodloader/files.pak", 0, amount_1);
        disk_clear();
        if (value_51 < 0) {
            dirp = (DIR *)"not there";
            goto LABEL_228;
        }
        value_52 = fstat(value_51, &s2);
        dirp = (DIR *)"not a package of this version";
        if (value_52) {
            text_11 = 0;
        LABEL_228:
            free(text_11);
        LABEL_229:
            say("files.pak: %s (%s)\n", (char *)dirp, "/data/leonida/mods/thirdparty/.goodloader/files.pak");
            disk_clear();
            if (value_51 >= 0)
                close(value_51);
            if (*((uint64 *)&tp[22] + 1)) {
                value_49 = 0;
                say("error: this in-game part needs its files.pak at /data/leonida/mods/thirdparty/.goodloader/files.pak: the game is left "
                    "alone\n");
                value_27 = value_189;
                goto LABEL_266;
            }
            say("going on without it: the mod cannot read its pictures and large files by itself\n");
            goto LABEL_234;
        }
        base = pointer_13;
        text_11 = 0;
        value_53 = 0;
        LOW32(ptr) = value_1;
        while (value_53 <= 0x27) {
            value_54 = pread(value_51, (char *)&buf + value_53, 40 - value_53, value_53);
            value_53 += value_54;
            if (value_54 <= 0)
                goto LABEL_227;
        }
        text_11 = 0;
        if (LOW32(buf.m256_f32[0]) == 1279870550) {
            value_1 = (int)ptr;
            pointer_13 = base;
            if (LOW32(buf.m256_f32[1]) != 1)
                goto LABEL_228;
            if (*(uint64 *)&buf.m256_f32[6] == *((uint64 *)&wide_12 + 1)) {
                if (*(uint64 *)&buf.m256_f32[4] == value_50) {
                    value_55 = LOW32(buf.m256_f32[2]);
                    value_56 = LOW32(buf.m256_f32[3]);
                    disk_clear();
                    text_11 = 0;
                    dirp = (DIR *)"its index does not fit";
                    if (value_55 <= 0x10000 && (uint32)value_56 <= 0x800000) {
                        pointer_14 = calloc(1u, value_56 + 40 * value_55 + 16);
                        g_disk = pointer_14;
                        pointer_15 = calloc(((uint32)value_55 == 0) + (uint32)value_55, 0x28u);
                        *(&g_disk + 2) = pointer_15;
                        if (pointer_14 && pointer_15) {
                            *((uint32 *)&g_disk + 2) = value_56 + 40 * value_55 + 16;
                            *((uint32 *)&g_disk + 3) = value_55;
                            *(uint64 *)pointer_14 = 0x14B534456LL;
                            pointer_14[2] = value_55;
                            value_57 = LOW32(buf.m256_f32[2]);
                            pointer_14[3] = value_56;
                            text_11 = (char *)malloc(8 * value_57 + 1);
                            dirp = (DIR *)"cannot be read";
                            if (text_11) {
                                pointer_16 = pointer_14 + 4;
                                value_58 = 0;
                                value_59 = 40 * value_57;
                                while (value_59 > value_58) {
                                    value_60 = pread(value_51, (char *)pointer_16 + value_58, value_59 - value_58, value_58 + 40);
                                    value_58 += value_60;
                                    if (value_60 <= 0)
                                        goto LABEL_227;
                                }
                                value_125 = 0;
                                value_186 = value_59 + 40;
                                value_126 = 8LL * LOW32(buf.m256_f32[2]);
                                while (value_126 > value_125) {
                                    value_127 = pread(value_51, &text_11[value_125], value_126 - value_125, value_125 + value_186);
                                    value_125 += value_127;
                                    if (value_127 <= 0)
                                        goto LABEL_227;
                                }
                                value_133 = LOW32(buf.m256_f32[3]);
                                pointer_25 = (uint32 *)((char *)g_disk + value_59 + 16);
                                value_134 = 0;
                                pointer_33 = pointer_25;
                                value_135 = value_186 + 8LL * LOW32(buf.m256_f32[2]);
                                while (value_133 > value_134) {
                                    value_136 =
                                        pread(value_51, (char *)pointer_33 + value_134, value_133 - value_134, value_135 + value_134);
                                    value_134 += value_136;
                                    if (value_136 <= 0)
                                        goto LABEL_227;
                                }
                                if (!LOW32(buf.m256_f32[2])) {
                                LABEL_468:
                                    free(text_11);
                                    amount_1 = *(double *)s2.m256_f32;
                                    *((uint32 *)&g_disk + 6) = value_51;
                                    *(uint128 *)ymmword_671C80.m256_f32 = wide_12;
                                    *(uint128 *)&ymmword_671C80.m256_f32[4] = *(uint128 *)buffer_2;
                                    data_671c40 = s2;
                                    data_671c60 = vector_5;
                                    *(uint128 *)&ymmword_671C80.m256_f32[6] = *(uint128 *)&buffer_2[8];
                                    data_671ca8 = *(uint128 *)&buffer_2[24];
                                    say("files.pak: %u files on the disk, index of %u KB\n", *((uint32 *)&g_disk + 3),
                                        *((uint32 *)&g_disk + 2) >> 10);
                                    value_1 = (int)ptr;
                                    pointer_13 = base;
                                    goto LABEL_234;
                                }
                                value_145 = (int64) * (&g_disk + 2);
                                value_146 = *(uint64 *)&buf.m256_f32[6];
                                current_g_disk_2 = (char *)g_disk;
                                value_147 = 0;
                                value_148 = 0;
                                while (1) {
                                    value_149 = *(uint64 *)&text_11[8 * value_148];
                                    *(uint64 *)(value_145 + value_147 + 8) = value_149;
                                    if (value_146 < value_149 || *(uint64 *)&current_g_disk_2[value_147 + 16] > value_146 - value_149)
                                        break;
                                    ++value_148;
                                    value_147 += 40;
                                    if (value_148 >= LOW32(buf.m256_f32[2]))
                                        goto LABEL_468;
                                }
                                free(text_11);
                                value_1 = (int)ptr;
                                pointer_13 = base;
                                dirp = (DIR *)"its index is broken";
                                goto LABEL_229;
                            }
                        } else {
                            disk_clear();
                        }
                        text_11 = 0;
                    }
                    goto LABEL_227;
                }
                text_12 = "belongs to another build";
            } else {
                text_12 = "copied only in part";
            }
            text_11 = 0;
            dirp = (DIR *)text_12;
        }
    LABEL_227:
        value_1 = (int)ptr;
        pointer_13 = base;
        goto LABEL_228;
    }
LABEL_234:
    base = pointer_13;
    LOW32(ptr) = value_1;
    if (!*((uint32 *)&g_disk + 3)) {
    LABEL_242:
        pointer_17 = 0;
        goto LABEL_243;
    }
    current_g_disk = g_disk;
    value_61 = 6;
    value_62 = 0;
    pointer_17 = 0;
    do {
        if ((current_g_disk[value_61] & 1) != 0) {
            disk_layout_2 = disk_layout((uint32)value_62, &disk_dll_size_l);
            current_g_disk = g_disk;
            if (!disk_layout_2)
                pointer_17 = (DIR *)((char *)pointer_17 + (((uint32)disk_dll_size_l + 0x3FFFLL) & 0x1FFFFC000LL));
        }
        ++value_62;
        value_61 += 5;
    } while (value_62 < *((uint32 *)&g_disk + 3));
    if ((uint64)pointer_17 >= 0x4000001) {
        say("error: the large DLLs take %llu KB and %u fit\n", (uint64)pointer_17 >> 10, 0x10000);
        goto LABEL_242;
    }
LABEL_243:
    if (g_pak >= 0)
        close(g_pak);
    value_63 = 0;
    value_64 = open("/data/leonida/mods/thirdparty/.goodloader/pictures.pak", 0, value_46, current_g_disk, amount_1);
    g_pak = value_64;
    dirp = pointer_17;
    if (value_64 < 0) {
        say("no picture package\n");
    } else {
        value_65 = value_64;
        value_66 = 0;
        while (value_66 <= 0xF) {
            value_67 = pread(value_65, (char *)&g_index + value_66, 16 - value_66, value_66);
            value_66 += value_67;
            if (value_67 <= 0)
                goto LABEL_257;
        }
        if (g_index != 1262571606 || int_6e6634 != 1 || (uint32)int_6e6638 > 0x5554uLL) {
        LABEL_257:
            value_63 = 0;
            say("the picture package is broken: going on without it\n");
            close(g_pak);
            g_pak = -1;
            goto LABEL_258;
        }
        current_g_pak = g_pak;
        value_68 = 0;
        value_69 = 24LL * (uint32)int_6e6638;
        while (value_69 > value_68) {
            value_70 = pread(current_g_pak, (char *)&g_index + value_68 + 16, value_69 - value_68, value_68 + 16);
            value_68 += value_70;
            if (value_70 <= 0)
                goto LABEL_257;
        }
        say("pictures: %u\n", int_6e6638);
        value_63 = 24 * int_6e6638 + 16;
    }
LABEL_258:
    text_13 = (char *)base;
    LOW32(value_186) = value_63;
    if ((uint64)base >= 0x518) {
        pointer_18 = 0;
        value_74 = 0;
        while (*(uint64 *)((char *)pointer_32 + value_74) != 0x31474D4943505056LL || *(uint64 *)((char *)pointer_32 + value_74 + 8) ||
               (uint32)(*(uint32 *)((char *)pointer_32 + value_74 + 20) - 1) >= 0xA0) {
            value_75 = value_74 + 1312 <= (uint64)base;
            value_74 += 8;
            if (!value_75)
                goto LABEL_260;
        }
        pointer_18 = (uint32 *)((char *)pointer_32 + value_74);
    } else {
        pointer_18 = 0;
    }
LABEL_260:
    value_27 = value_189;
    value_1 = (int)ptr;
    clock_gettime(4, &s2);
    say("time: %s, %llu ms after the game was opened\n", "files ready",
        1000LL * *(uint64 *)s2.m256_f32 + *(uint64 *)&s2.m256_f32[2] / 0xF4240uLL - g_born);
    install_lock();
    if (pointer_18) {
        value_71 = pointer_18[5];
        if (pointer_18[5]) {
            value_72 = pointer_18[6];
            if ((value_72 & 0x3FFF) != 0)
                goto LABEL_263;
            value_76 = pointer_18[7];
            if (!pointer_18[7])
                goto LABEL_263;
            if ((value_76 & 0x3FFF) != 0)
                goto LABEL_263;
            value_77 = pointer_18[4];
            if (value_72 + value_76 > value_77)
                goto LABEL_263;
            value_78 = 0;
            do {
                if (value_71 - 1 == value_78)
                    goto LABEL_307;
                value_79 = value_78;
                value_80 = pointer_18[2 * value_78 + 8];
                if ((value_80 & 0x3FFF) != 0)
                    break;
                value_81 = pointer_18[2 * value_79 + 9];
                if (!pointer_18[2 * value_79 + 9])
                    break;
                if ((value_81 & 0x3FFF) != 0)
                    break;
                value_82 = value_80 + value_81;
                value_78 = value_79 + 1;
            } while (value_82 <= value_77);
            if (value_79 + 1 < value_71) {
            LABEL_263:
                say("memory: the list of PC pieces is not valid\n");
            LABEL_264:
                text_10 = "giving up on this game\n";
                goto LABEL_265;
            }
        }
    }
LABEL_307:
    current_g_from_folder_1 = current_g_from_folder_4;
    pointer_33 = pointer_18;
    value_83 = 1;
    current_g_from_folder_4 = value_1;
    value_188 += current_g_from_folder_1;
    text_15 = &text_13[(uint64)pointer_32];
    value_84 = 0;
    text_31 = text_15;
    while (1) {
        while (1) {
            say("step: writing into the game's padding and asking the game for the memory (%d)\n", value_84);
            if ((value_83 & 1) != 0) {
                current_g_game = g_game;
                value_87 = 400;
            LABEL_315:
                value_88 = AT(uint64, value_87, current_g_game);
                goto LABEL_317;
            }
            if (g_only_data == 1) {
                current_g_game = g_game;
                value_87 = 368;
                goto LABEL_315;
            }
            value_88 = 0;
        LABEL_317:
            amount_1 = 0.0;
            value_182 = 0;
            value_183 = value_84;
            wide_14 = 0u;
            value_184 = value_88;
            value_185 = 0;
            if (!value_88)
                goto LABEL_560;
            value_185 = 0;
            if ((uint32)mdbg_copyout(value_27, value_88, &value_185, 8)) {
                value_89 = getpid();
                if (g_own_known) {
                    value_90 = value_89;
                    if (kernel_get_ucred_authid(value_89) != g_own_authid) {
                        kernel_set_ucred_authid(value_90, g_own_authid, value_91);
                        kernel_set_ucred_caps(value_90, &g_own_caps, value_92);
                    }
                }
                goto LABEL_310;
            }
            if (!(value_185 >> 47) && value_185 >= AT(uint64, g_game, 280) &&
                (!value_184 || physical_page(value_27, value_184 & 0xFFFFFFFFFFFFC000LL))) {
            LABEL_560:
                if (!(uint32)borrow_find(value_27, &value_182))
                    break;
            }
        LABEL_310:
            value_84 = 1;
            value_86 = (value_83 & 1) == 0;
            value_83 = 0;
            if (value_86)
                goto LABEL_264;
        }
        if (value_184) {
            amount_1 = *(double *)borrow_code_kCode.m256_f32;
            value_93 = 0x8B4818738B48107BLL;
            vector_5 = block_dd230;
            amount_2 = 5.007548444131791e-299;
            wide_12 = *(uint128 *)ymmword_DD250.m256_f32;
            *(uint128 *)buffer_2 = *(uint128 *)&ymmword_DD250.m256_f32[4];
            s2 = borrow_code_kCode;
            *(uint128 *)&buffer_2[14] = *(uint128 *)((char *)&ymmword_DD250.m256_f32[7] + 2);
            *(uint128 *)&buffer_2[30] = *(uint128 *)((char *)&ymmword_DD270.m256_f32[3] + 2);
            *(uint64 *)&s2.m256_f32[5] = *((uint64 *)&wide_14 + 1);
            *(uint32 *)&buffer_2[56] = -857473215;
            *(uint16 *)&buffer_2[46] = -17591;
            text_16 = wide_14;
            *(uint64 *)&buffer_2[48] = value_185;
        } else {
            amount_1 = *(double *)borrow_code_kCode.m256_f32;
            text_16 = wide_14;
            value_94 = AT(uint64, g_game, 264);
            vector_5 = block_dd230;
            wide_12 = *(uint128 *)ymmword_DD250.m256_f32;
            *(uint128 *)buffer_2 = *(uint128 *)&ymmword_DD250.m256_f32[4];
            value_93 = 0x200C4814824LL;
            amount_2 = 5.874480866972573e126;
            s2 = borrow_code_kCode;
            value_95 = value_94 - wide_14;
            *(uint128 *)&buffer_2[16] = *(uint128 *)ymmword_DD270.m256_f32;
            *(uint128 *)&buffer_2[28] = *(uint128 *)&ymmword_DD270.m256_f32[3];
            *(uint128 *)&buffer_2[44] = *(uint128 *)&ymmword_DD270.m256_f32[7];
            *(uint64 *)&s2.m256_f32[5] = *((uint64 *)&wide_14 + 1);
            *(uint16 *)&buffer_2[50] = AT(uint16, g_game, 276);
            *(uint32 *)&buffer_2[46] = AT(uint32, g_game, 272);
            value_85 = 1;
            if ((uint64)(value_95 + 2147483517) >> 32)
                goto LABEL_309;
            buffer_2[52] = -23;
            *(uint32 *)&buffer_2[53] = value_95 - 131;
        }
        mem_write_2 = mem_write(value_27, text_16, &s2, 0x8Cu);
        value_85 = 2;
        if (mem_write_2)
            goto LABEL_309;
        amount_1 = 0.0;
        memset(buffer_1, 0, sizeof(buffer_1));
        memset(&buf, 0, sizeof(buf));
        memset(&vector_4, 0, sizeof(vector_4));
        wide_10 = 0u;
        wide_11 = 0u;
        if ((uint32)mdbg_copyout(value_27, wide_14, &buf, 140)) {
            value_96 = getpid();
            if (g_own_known) {
                value_97 = value_96;
                if (kernel_get_ucred_authid(value_96) != g_own_authid) {
                    kernel_set_ucred_authid(value_97, g_own_authid, value_98);
                    kernel_set_ucred_caps(value_97, &g_own_caps, value_99);
                }
            }
            value_85 = 3;
        LABEL_309:
            say("could not write into the game's padding (step %d)\n", value_85);
            *(uint64 *)&wide_14 = 0;
            goto LABEL_310;
        }
        value_100 = memcmp(&buf, &s2, 0x8Cu);
        value_85 = 3;
        if (value_100)
            goto LABEL_309;
        if (g_only_data == 1) {
            value_101 = wide_14 & 0xFFFFFFFFFFFFC000LL;
            value_102 = ((wide_14 + 16523) & 0xFFFFFFFFFFFFC000LL) - (wide_14 & 0xFFFFFFFFFFFFC000LL);
            if ((uint32)mem_make_executable(value_189, wide_14 & 0xFFFFFFFFFFFFC000LL, value_102) ||
                (uint32)page_set_execute(value_189, value_101, value_102)) {
                say("could not make the padding in the data executable\n", 0.0, amount_2, *(double *)&value_93);
                *(uint64 *)&wide_14 = 0;
            LABEL_348:
                value_27 = value_189;
                value_1 = (int)ptr;
                goto LABEL_310;
            }
            kernel_rest();
            usleep(0xF4240u);
        }
        text_17 = value_184;
        if (value_184) {
            value_103 = value_189;
            value_104 = 8;
            p_n = (size_t *)&wide_14;
        } else {
            text_17 = AT(uint64, g_game, 264);
            if ((uint64)(wide_14 - text_17 + 2147483643) >> 32)
                goto LABEL_347;
            value_103 = value_182;
            value_104 = 5;
            p_n = &n;
            LOW8(n) = -23;
            *(uint32 *)((char *)&n + 1) = wide_14 - text_17 - 5;
        }
        if ((uint32)mem_write(value_103, text_17, p_n, value_104)) {
        LABEL_347:
            borrow_end(&value_182, 0.0);
            goto LABEL_348;
        }
        value_105 = value_182;
        ask_block_2 = kernel_function(value_182, "sceKernelAvailableFlexibleMemorySize");
        *(uint128 *)&buf.m256_f32[4] = 0u;
        *(uint128 *)vector_4.m256_f32 = 0u;
        *(uint128 *)buf.m256_f32 = (uint64)(*((uint64 *)&wide_14 + 1) + 72LL);
        import_9 = import_at(value_105, AT(uint64, g_game, 376));
        import = import_at(value_105, AT(uint64, g_game, 392));
        value_187 = kernel_function(value_105, "mmap");
        n = value_187;
        value_106 = kernel_function(value_105, "__error");
        text_30 = (char *)value_106;
        value_174 = kernel_function(value_105, "sceKernelMapNamedSystemFlexibleMemory");
        value_178 = value_105;
        amount_1 = 0.0;
        import_7 = kernel_function(value_105, "munmap");
        import_8 = import;
        value_175 = 0;
        value_173 = 0;
        value_176 = 0;
        value_177 = 0;
        value_172 = 0;
        wide_9 = 0u;
        if (!value_187 || !value_106 || !import_9 || !import) {
            say("memory: a system function is missing\n", 0.0, amount_2, *(double *)&value_93);
            goto LABEL_433;
        }
        if (ask_block_2 && !(uint32)borrow_ask(&value_182, ask_block_2, (int128 *)&buf, &wide_9, &value_173) && !value_173)
            say("memory: the game has %llu KB of flexible memory left\n", (uint64)wide_9 >> 10);
        ask_block_2 = ask_block(&value_182, import_9, import, s1, &value_176, "the in-game part and the mods");
        if (dirp && ask_block_2) {
            import_9 = ask_block(&value_182, import_9, import, dirp, &value_177, "the large DLLs");
            goto LABEL_362;
        }
        if (ask_block_2)
            break;
    LABEL_364:
        *(uint128 *)&s2.m256_f32[4] = 0u;
        *(uint128 *)vector_5.m256_f32 = 0u;
        *(uint128 *)s2.m256_f32 = value_176;
        if (value_176) {
            import_2 = import_at(value_182, AT(uint64, g_game, 384));
            if (import_2) {
                value_181 = 0;
                wide_13 = 0u;
                borrow_ask(&value_182, import_2, (int128 *)&s2, &wide_13, &value_179);
            }
        }
        amount_1 = 0.0;
        *(uint128 *)&s2.m256_f32[4] = 0u;
        *(uint128 *)vector_5.m256_f32 = 0u;
        *(uint128 *)s2.m256_f32 = value_177;
        if (value_177) {
            import_3 = import_at(value_182, AT(uint64, g_game, 384));
            if (import_3) {
                amount_1 = 0.0;
                value_181 = 0;
                wide_13 = 0u;
                borrow_ask(&value_182, import_3, (int128 *)&s2, &wide_13, &value_179);
            }
        }
        value_107 = value_183 == 0;
        borrow_end(&value_182, 0.0);
        value_84 = 1;
        value_1 = (int)ptr;
        value_86 = (value_107 & (uint8)value_83) == 0;
        value_27 = value_189;
        value_83 = 0;
        if (value_86)
            goto LABEL_264;
    }
    import_9 = 0;
    if (!dirp)
        goto LABEL_417;
LABEL_362:
    if (!import_9 && !value_183)
        goto LABEL_364;
LABEL_417:
    *(uint64 *)s2.m256_f32 = 0;
    mem_map_5 = (uint64 *)mem_map((void *)value_178, &s2);
    if (mem_map_5) {
        value_128 = 0x80000000LL;
        value_129 = *(uint64 *)s2.m256_f32;
        if (g_only_data)
            value_128 = g_shift + 0x1003FC000LL;
        value_130 = (AT(uint64, g_game, 280) + 2113535LL) & 0xFFFFFFFFFFFFC000LL;
        if (*(uint64 *)s2.m256_f32) {
            pointer_23 = mem_map_5 + 1;
            do {
                if (*pointer_23 > value_130) {
                    value_131 = *(pointer_23 - 1);
                    value_24 = value_131 < value_130;
                    value_132 = value_131 - value_130;
                    if (!value_24 && value_132 > 0x3FFF)
                        break;
                    value_130 = (*pointer_23 + 0x3FFF) & 0xFFFFFFFFFFFFC000LL;
                }
                pointer_23 += 3;
                --value_129;
            } while (value_129);
        }
        pointer_24 = (DIR *)value_130;
        if (value_128 - value_130 < 0x4000)
            pointer_24 = 0;
        if (value_128 <= value_130)
            pointer_24 = 0;
        pointer_34 = pointer_24;
    } else {
        pointer_34 = 0;
    }
    free(mem_map_5);
    map_new_2 = map_new(&value_182, &n, pointer_34, 0x4000u);
    if (!pointer_33 || map_new_2) {
        if (map_new_2) {
            say("memory: no room for %s\n", "the hooks");
            goto LABEL_488;
        }
        value_187 = 0;
    } else {
        value_137 = pointer_33[4];
        *(uint64 *)s2.m256_f32 = 0;
        mem_map_6 = (uint64 *)mem_map((void *)value_178, &s2);
        if (mem_map_6) {
            value_138 = 0x80000000LL;
            value_139 = *(uint64 *)s2.m256_f32;
            if (g_only_data)
                value_138 = g_shift + 0x1003FC000LL;
            value_140 = (AT(uint64, g_game, 280) + 2113535LL) & 0xFFFFFFFFFFFFC000LL;
            if (*(uint64 *)s2.m256_f32) {
                pointer_26 = mem_map_6 + 1;
                do {
                    if (*pointer_26 > value_140) {
                        value_141 = *(pointer_26 - 1);
                        value_24 = value_141 < value_140;
                        value_142 = value_141 - value_140;
                        if (!value_24 && value_142 >= value_137)
                            break;
                        value_140 = (*pointer_26 + 0x3FFF) & 0xFFFFFFFFFFFFC000LL;
                    }
                    pointer_26 += 3;
                    --value_139;
                } while (value_139);
            }
            value_143 = value_140;
            if (value_138 - value_140 < value_137)
                value_143 = 0;
            if (value_138 <= value_140)
                value_143 = 0;
            value_187 = value_143;
            free(mem_map_6);
            if (pointer_33[5]) {
                if (value_187) {
                    value_144 = 0;
                    while (!(uint32)map_new(&value_182, &n, value_187 + pointer_33[2 * value_144 + 6], pointer_33[2 * value_144 + 7])) {
                        if (++value_144 >= (uint64)pointer_33[5])
                            goto LABEL_472;
                    }
                } else {
                    value_144 = 0;
                    value_187 = 0;
                }
            LABEL_483:
                say("memory: no room for %s\n", "the PC image");
                import_4 = import_7;
                *(uint64 *)s2.m256_f32 = pointer_34;
                *(uint64 *)&s2.m256_f32[2] = 0x4000;
                *(uint128 *)&s2.m256_f32[4] = 0u;
                *(uint128 *)vector_5.m256_f32 = 0u;
                if (import_7) {
                    value_181 = 0;
                    wide_13 = 0u;
                    borrow_ask_2 = borrow_ask(&value_182, import_7, (int128 *)&s2, &wide_13, &value_179);
                    if (value_144) {
                        if (!borrow_ask_2) {
                            do {
                                value_150 = pointer_33[2 * value_144 + 4];
                                value_151 = pointer_33[2 * value_144 + 5];
                                value_181 = 0;
                                *(uint64 *)s2.m256_f32 = value_187 + value_150;
                                *(uint64 *)&s2.m256_f32[2] = value_151;
                                *(uint128 *)&s2.m256_f32[4] = 0u;
                                *(uint128 *)vector_5.m256_f32 = 0u;
                                wide_13 = 0u;
                                borrow_ask_3 = borrow_ask(&value_182, import_4, (int128 *)&s2, &wide_13, &value_179);
                                if (value_144 == 1)
                                    break;
                                --value_144;
                            } while (!borrow_ask_3);
                        }
                    }
                }
            LABEL_488:
                *(uint128 *)&s2.m256_f32[4] = 0u;
                *(uint128 *)vector_5.m256_f32 = 0u;
                *(uint128 *)s2.m256_f32 = value_176;
                if (value_176) {
                    import_5 = import_at(value_182, AT(uint64, g_game, 384));
                    if (import_5) {
                        value_181 = 0;
                        wide_13 = 0u;
                        borrow_ask(&value_182, import_5, (int128 *)&s2, &wide_13, &value_179);
                    }
                }
                amount_1 = 0.0;
                *(uint128 *)&s2.m256_f32[4] = 0u;
                *(uint128 *)vector_5.m256_f32 = 0u;
                *(uint128 *)s2.m256_f32 = value_177;
                if (value_177) {
                    import_6 = import_at(value_182, AT(uint64, g_game, 384));
                    if (import_6) {
                        amount_1 = 0.0;
                        value_181 = 0;
                        wide_13 = 0u;
                        borrow_ask(&value_182, import_6, (int128 *)&s2, &wide_13, &value_179);
                    }
                }
            LABEL_433:
                borrow_end(&value_182, 0.0);
            LABEL_480:
                value_27 = value_189;
                value_1 = (int)ptr;
                goto LABEL_264;
            }
        } else {
            value_144 = 0;
            value_187 = 0;
            if (pointer_33[5])
                goto LABEL_483;
        }
    }
LABEL_472:
    text_25 = "the system's pool";
    if (!value_175)
        text_25 = "the game's own budget";
    say("memory: hooks and PC image come from %s\n", text_25, 0.0, amount_2, *(double *)&value_93);
    borrow_end(&value_182, 0.0);
    text_26 = "at the game's first drawing";
    if ((value_83 & 1) != 0)
        text_26 = "while the game loads";
    say("memory: asked for %s\n", text_26);
    say("step: making the memory executable\n");
    if (!physical_page(value_189, pointer_34) || (uint32)mem_make_executable(value_189, pointer_34, 0x4000) ||
        (uint32)page_set_execute(value_189, pointer_34, 0x4000) || !physical_page(value_189, ask_block_2) ||
        (value_152 = ((uint32)s1 + 0x3FFF) & 0x7FFC000, (uint32)mem_make_executable(value_189, ask_block_2, value_152))) {
    LABEL_479:
        say("memory: a piece did not become executable\n");
        goto LABEL_480;
    }
    page_set_execute_2 = page_set_execute(value_189, ask_block_2, value_152);
    if (!pointer_33 || page_set_execute_2) {
        if (!page_set_execute_2)
            goto LABEL_505;
        goto LABEL_479;
    }
    value_153 = 0;
    while (value_153 < pointer_33[5]) {
        value_154 = value_187 + pointer_33[2 * value_153 + 6];
        value_155 = pointer_33[2 * value_153 + 7];
        if (physical_page(value_189, value_154)) {
            value_156 = (value_155 + 0x3FFF) & 0x1FFFFC000LL;
            if (!(uint32)mem_make_executable(value_189, value_154, value_156)) {
                ++value_153;
                if (!(uint32)page_set_execute(value_189, value_154, value_156))
                    continue;
            }
        }
        goto LABEL_479;
    }
LABEL_505:
    say("memory: code %llu KB at 0x%llx, hooks at 0x%llx, PC image at 0x%llx\n", (uint64)s1 >> 10, ask_block_2, pointer_34, value_187);
    if (import_9)
        say("memory: large DLLs %llu KB at 0x%llx\n", (uint64)dirp >> 10, import_9);
    tell_time("memory ready");
    if ((uint32)ptr == 12) {
        value_49 = 0;
        goto LABEL_512;
    }
    if (!(uint32)disk_place(value_189, import_9) || !*((uint64 *)&tp[22] + 1)) {
        tell_time("large DLLs in place");
        if (pointer_33)
            *((uint64 *)pointer_33 + 1) = value_187;
        dirp = pointer_34;
        s1 = (char *)(uint8)g_only_data;
        if (g_only_data == 1)
            dirp = *(DIR **)(g_game + 256);
        pointer_33 = (uint32 *)((char *)pointer_34 + 32);
        value_157 = (uint32)ptr == 0;
        say("memory at 0x%llx for %zu bytes (%llu in all)\n", ask_block_2, (size_t)base, value_180);
        value_158 = value_186;
        value_159 = value_189;
        pointer_27 = pointer_32;
        value_160 = value_189;
        *(uint64 *)&tp[13] = (uint32)value_186;
        *((uint64 *)pointer_32 + 26) = (uint32)value_186;
        *(uint64 *)&tp[14] = kernel_function(value_160, "sysarch");
        pointer_27[28] = *(uint64 *)&tp[14];
        *((uint64 *)&tp[14] + 1) = kernel_function(value_159, "sigaction");
        pointer_27[29] = *((uint64 *)&tp[14] + 1);
        *((uint64 *)&tp[30] + 1) = kernel_function(value_159, "sigaltstack");
        pointer_27[61] = *((uint64 *)&tp[30] + 1);
        *(uint64 *)&tp[31] = kernel_function(value_159, "sceKernelMprotect");
        pointer_27[62] = *(uint64 *)&tp[31];
        *(uint64 *)&tp[28] = g_shift + 0x400000;
        *((uint64 *)&tp[28] + 1) = AT(uint64, g_game, 296);
        value_161 = *((uint64 *)&tp[28] + 1);
        pointer_27[56] = g_shift + 0x400000;
        pointer_27[57] = value_161;
        value_162 = kernel_function(value_159, "mmap");
        value_163 = value_188;
        *((uint64 *)&tp[26] + 1) = value_162;
        pointer_27[53] = value_162;
        value_164 = *((uint32 *)&g_disk + 2);
        g_tmp_told = 0;
        value_165 = value_163;
        n = (size_t)pointer_31;
        text_30 = text_31;
        value_174 = JOIN64(value_158, value_163);
        pointer_27[42] = *((uint32 *)&g_disk + 2);
        *(uint64 *)&tp[11] = value_163;
        *(uint64 *)&tp[21] = value_164;
        import_7 = v_pshufd(*(Vec128 *)((char *)&tp[17] + 8), 232).m128i_u64[0];
        memset(&g_saved_version, 0, 0x400u);
        memset(&g_saved_name, 0, 0x6000u);
        memset(&g_held, 0, 0x800u);
        current_g_from_folder_3 = current_g_from_folder_4;
        text_27 = s1;
        *((uint64 *)&tp[6] + 1) = value_157;
        pointer_27[22] = value_165;
        value_86 = g_only_data == 1;
        g_log_seen = 0;
        long_6d59e8 = 0;
        g_list = 0u;
        amount_1 = 0.0;
        memset(&vector_5, 0, sizeof(vector_5));
        memset(&s2, 0, sizeof(s2));
        pointer_27[3] = current_g_from_folder_3;
        pointer_27[13] = value_157;
        pointer_27[49] = text_27;
        *(uint64 *)((char *)pointer_27 + *(uint64 *)&tp[1]) = dirp;
        pointer_28 = pointer_33;
        *(uint64 *)((char *)pointer_27 + *(uint64 *)&tp[6]) = pointer_33;
        if (value_86) {
            if ((uint32)gate_build(value_189, pointer_34) ||
                (uint32)gate_add(value_189, pointer_34, 0, AT(uint64, g_game, 256),
                                 ask_block_2 + *((uint64 *)&tp[2 * (uint32)((uint32)ptr == 10)] + 1)) ||
                (uint32)mem_read((void *)value_189, pointer_34, &s2, 64)) {
                text_28 = "could not prepare the gate\n";
                goto LABEL_529;
            }
        } else {
            vector_1 = (Vec256)v256_pbroadcastb(*(Vec128 *)&byte_dc301);
            *(uint128 *)&amount_1 = *(uint128 *)vector_1.m256_f32;
            pointer_29 = pointer_28;
            value_166 = AT(uint64, g_game, 256);
            value_167 = ask_block_2 + *((uint64 *)&tp[2 * (uint32)((uint32)ptr == 10)] + 1);
            s2 = vector_1;
            LOW16(s2.m256_f32[5]) = 0;
            LOW32(s2.m256_f32[4]) = 9727;
            *(uint64 *)((char *)&s2.m256_f32[5] + 2) = value_167;
            s2.m256_f32[0] = -8.1037312e22;
            LOW16(s2.m256_f32[1]) = 22337;
            if ((uint64)(value_166 - (uint64)pointer_34 + 2147483643) >> 32)
                goto LABEL_528;
            BYTE2(s2.m256_f32[1]) = -23;
            *(uint32 *)((char *)&s2.m256_f32[1] + 3) = value_166 - (uint32)pointer_34 - 5;
            if ((uint64)pointer_34 - value_166 - 2147483637 < 0xFFFFFFFF00000000LL)
                goto LABEL_528;
            value_168 = AT(uint64, g_game, 264);
            vector_5 = vector_1;
            LOW16(vector_5.m256_f32[5]) = 0;
            LOW32(vector_5.m256_f32[4]) = 9727;
            *(uint64 *)((char *)&vector_5.m256_f32[5] + 2) = ask_block_2 + *((uint64 *)&tp[5] + 1);
            vector_5.m256_f32[0] = AT(float, g_game, 272);
            LOW16(vector_5.m256_f32[1]) = AT(uint16, g_game, 276);
            if ((uint64)(value_168 - (uint64)pointer_29 + 2147483643) >> 32 ||
                (BYTE2(vector_5.m256_f32[1]) = -23, *(uint32 *)((char *)&vector_5.m256_f32[1] + 3) = value_168 - (uint32)pointer_29 - 5,
                 ((uint64)pointer_34 - value_168 + 2147483691u) >> 32)) {
            LABEL_528:
                text_28 = "hooks out of reach\n";
                goto LABEL_529;
            }
        }
        if ((uint32)mem_write(value_189, ask_block_2, pointer_32, (uint32)base)) {
            text_28 = "could not write the in-game part\n";
            goto LABEL_529;
        }
        if (!g_only_data && (uint32)mem_write(value_189, pointer_34, &s2, 0x40u)) {
            text_28 = "could not write the hook page\n";
            goto LABEL_529;
        }
        pointer_30 = malloc(base);
        if (!pointer_30)
            goto LABEL_541;
        text_29 = (char *)base;
        value_169 = 0;
        do {
            value_170 = 4096;
            if ((uint64)text_29 < 0x1000)
                value_170 = (int64)text_29;
            mem_read_2 = mem_read((void *)value_189, ask_block_2 + value_169, (int64)pointer_30 + value_169, value_170);
            if (mem_read_2)
                break;
            value_169 += 4096LL;
            text_29 -= 4096;
        } while (value_169 < (uint64)base);
        if (!mem_read_2) {
            value_171 = memcmp(pointer_30, pointer_32, base);
            free(pointer_30);
            tell_time("in-game part written");
            if (!value_171) {
                if (!(uint32)mem_read((void *)value_189, pointer_34, &buf, 64)) {
                    wide_1 = *(uint128 *)buf.m256_f32;
                    wide_2 = *(uint128 *)&buf.m256_f32[4];
                    wide_3 = *(uint128 *)vector_4.m256_f32;
                    wide_4 = *(uint128 *)&vector_4.m256_f32[4];
                    *(uint64 *)&amount_3 = *(uint64 *)vector_4.m256_f32 ^ *(uint64 *)vector_5.m256_f32;
                    *(uint128 *)vector_2.m256i_i8 =
                        JOIN128(*((uint64 *)&wide_1 + 1), *(uint64 *)buf.m256_f32) ^ *(uint128 *)s2.m256_f32 |
                        JOIN128(*((uint64 *)&wide_3 + 1), *(uint64 *)vector_4.m256_f32) ^ *(uint128 *)vector_5.m256_f32;
                    *(uint128 *)&vector_2.m256i_u64[2] =
                        JOIN128(*((uint64 *)&wide_2 + 1), *(uint64 *)&buf.m256_f32[4]) ^ *(uint128 *)&s2.m256_f32[4] |
                        JOIN128(*((uint64 *)&wide_4 + 1), *(uint64 *)&vector_4.m256_f32[4]) ^ *(uint128 *)&vector_5.m256_f32[4];
                    amount_1 = *(double *)vector_2.m256i_i64;
                    if (v256_ptestz(vector_2, vector_2)) {
                        kernel_rest();
                        usleep(0xF4240u);
                        g_near = (int64)pointer_34;
                        value_73 = -2;
                        if (!(uint32)start_host((void *)value_189, ask_block_2, &n, tp)) {
                            if (!(uint32)mem_read((void *)value_189, pointer_34, &buf, 64)) {
                                wide_5 = *(uint128 *)buf.m256_f32;
                                wide_6 = *(uint128 *)&buf.m256_f32[4];
                                wide_7 = *(uint128 *)vector_4.m256_f32;
                                wide_8 = *(uint128 *)&vector_4.m256_f32[4];
                                *(uint64 *)&amount_3 = *(uint64 *)vector_4.m256_f32 ^ *(uint64 *)vector_5.m256_f32;
                                *(uint128 *)vector_3.m256i_i8 =
                                    JOIN128(*((uint64 *)&wide_5 + 1), *(uint64 *)buf.m256_f32) ^ *(uint128 *)s2.m256_f32 |
                                    JOIN128(*((uint64 *)&wide_7 + 1), *(uint64 *)vector_4.m256_f32) ^ *(uint128 *)vector_5.m256_f32;
                                *(uint128 *)&vector_3.m256i_u64[2] =
                                    JOIN128(*((uint64 *)&wide_6 + 1), *(uint64 *)&buf.m256_f32[4]) ^ *(uint128 *)&s2.m256_f32[4] |
                                    JOIN128(*((uint64 *)&wide_8 + 1), *(uint64 *)&vector_4.m256_f32[4]) ^ *(uint128 *)&vector_5.m256_f32[4];
                                amount_1 = *(double *)vector_3.m256i_i64;
                                if (v256_ptestz(vector_3, vector_3)) {
                                    if ((uint32)ptr)
                                        unpatch_frame(value_189, ask_block_2, tp);
                                    if ((uint32)mem_read((void *)value_189, ask_block_2 + 216, &g_fetches, 8))
                                        g_fetches = 0;
                                    value_73 = 0;
                                    if ((uint32)mem_read((void *)value_189, ask_block_2 + 248, &g_watches, 8))
                                        g_watches = 0;
                                    goto LABEL_530;
                                }
                            }
                            say("the hook page changed during the start: nothing is hooked\n", amount_1, amount_3);
                            unpatch_frame(value_189, ask_block_2, tp);
                        }
                        ask_block_2 = 0;
                    LABEL_530:
                        value_27 = value_189;
                        value_1 = (int)ptr;
                        value_49 = ask_block_2;
                        goto LABEL_267;
                    }
                }
                text_28 = "the hook page was not written correctly: nothing is hooked\n";
            LABEL_529:
                ask_block_2 = 0;
                say(text_28, amount_1);
                value_73 = -2;
                goto LABEL_530;
            }
        } else {
        LABEL_541:
            free(pointer_30);
            tell_time("in-game part written");
        }
        text_28 = "the in-game part was not written correctly: it is not started\n";
        goto LABEL_529;
    }
    value_49 = 0;
    say("without that DLL there is no mod: the game is left alone\n");
LABEL_512:
    value_27 = value_189;
    value_1 = (int)ptr;
LABEL_266:
    value_73 = -2;
LABEL_267:
    if (g_install_lock >= 0)
        close(g_install_lock);
    g_install_lock = -1;
    free(pointer_31);
    free(src);
    result = value_73;
    if (!value_73) {
        base_glob = value_49;
        if (value_1 == 9) {
            current_g_near = g_near;
        } else {
            if (value_1 == 8) {
                say("mode init: nothing is hooked\n", amount_1);
                return 4294967294LL;
            }
            current_g_near = g_near + 16;
        }
        text_14 = "hook on the scripts' turn";
        if (g_only_data)
            text_14 = "the script slots";
        say("step: %s\n", text_14, amount_1);
        if (g_only_data == 1) {
            install_lock();
            if (!value_1 && (uint32)turn_on(value_27, value_49, dest)) {
                if (g_install_lock >= 0)
                    close(g_install_lock);
                g_install_lock = -1;
                goto LABEL_296;
            }
            gate_open_2 = gate_open(value_27, g_near);
            if (g_install_lock >= 0)
                close(g_install_lock);
            g_install_lock = -1;
            if (!gate_open_2) {
                say("in-game part installed through data: pid %d base 0x%llx gate 0x%llx\n", value_189, value_49, g_near + 1024);
                return 0;
            }
        LABEL_296:
            say("could not change the script slots\n", amount_1);
            return 4294967294LL;
        } else {
            patch_2 = patch(value_27, AT(uint64, g_game, 256), current_g_near);
            result = 4294967294LL;
            if (!patch_2) {
                *(uint64 *)&tp[0] = 0;
                *(uint64 *)s2.m256_f32 = value_49 + dest[23];
                if ((uint32)mem_read((void *)value_27, value_49 + 192, tp, 8)) {
                    *(uint64 *)&tp[0] = 0;
                } else if (*(uint64 *)&tp[0]) {
                    if ((uint32)slot_holds(value_189, AT(uint64, g_game, 368), *(int64 *)&tp[0])) {
                        text_18 = "failed";
                        if (!(uint32)mem_write(value_189, AT(uint64, g_game, 368), &s2, 8u))
                            text_18 = "in place";
                    } else {
                        text_18 = "left out, another program has changed the slot since";
                    }
                    say("pad filter: %s\n", text_18);
                }
                text_19 = "no";
                if (!value_1)
                    text_19 = "yes";
                say("in-game part installed: pid %d base 0x%llx target 0x%llx drawing %s\n", value_189, value_49, current_g_near, text_19);
                return 0;
            }
        }
    }
    return result;
}

void rest_and_die(int arg_1) {
    kernel_rest();
    signal(arg_1, 0);
    raise(arg_1);
}

int run_lives(int64 arg_1) {
    int result, suspected_2, value_1, suspected_3;
    int64 value_2;
    char *text_1;

    if (!int_6702a8 && (uint64)(arg_1 - long_670278) >= 0xEA60) {
        int_6702a8 = 1;
        suspected("/nobody");
        free(g_suspects);
        long_6b2ef8 = 0;
        *(uint128 *)&g_suspects = 0u;
        result = unlink("/data/leonida/mods/thirdparty/.goodloader/suspects.txt");
        if (!long_670270) {
            suspected_2 = suspected("/nobody");
            value_1 = int_6a0748;
            if (int_6a0748 > 0) {
                suspected_3 = suspected_2;
                text_1 = s1;
                value_2 = 0;
                do {
                    if (!*((uint32 *)text_1 + 74) && *((uint32 *)text_1 + 76)) {
                        if (suspected_3 >= 2) {
                            mod_set(text_1 - 352, 0, "%s",
                                    "waits: the game closed twice within a minute and nothing names a mod. Back at the next start after a "
                                    "minute of play without mods");
                            value_1 = int_6a0748;
                        } else if (!strcmp(text_1, "waits: the game closed twice within a minute and nothing names a mod. Back at the next "
                                                   "start after a minute of play without mods")) {
                            *text_1 = 0;
                        }
                    }
                    ++value_2;
                    text_1 += 664;
                } while (value_2 < value_1);
            }
            state_write();
        }
    }
    return result;
}

int64 mem_read(void *pointer_1, int64 text, int64 arg_1, int64 arg_2) {
    uint64 value_1;
    int64 value_2, result, value_4, value_5;
    uint32 value_3;

    // Never set in the original either: leftovers of the registers.
    value_4 = 0;
    value_5 = 0;
    if (!arg_2)
        return 0;
    value_1 = arg_2;
    while (1) {
        value_2 = 0x10000;
        if (value_1 < 0x10000)
            value_2 = value_1;
        memset((void *)arg_1, 0, value_2);
        if ((uint32)mdbg_copyout((int)pointer_1, text, arg_1, value_2))
            break;
        arg_1 += value_2;
        text += value_2;
        value_1 -= value_2;
        if (!value_1)
            return 0;
    }
    value_3 = getpid();
    result = 0xFFFFFFFFLL;
    if (g_own_known) {
        if (kernel_get_ucred_authid(value_3) != g_own_authid) {
            kernel_set_ucred_authid(value_3, g_own_authid, value_4);
            kernel_set_ucred_caps(value_3, &g_own_caps, value_5);
        }
        return 0xFFFFFFFFLL;
    }
    return result;
}

extern _UNKNOWN game_alive_told;

int64 mem_write(uint32 arg_1, int64 text, int64 text_2, uint64 arg_2) {
    uint64 value_1, value_3, value_5, value_6, value_8;
    int64 value_2, physical_page_2, value_4, value_7, result, text_3, physical_page_3, text_4;
    uint32 buffer_1[4];

    text_4 = text_2;
    if (!arg_2)
        return 0;
    value_1 = arg_2;
    while (2) {
        value_2 = text & 0x3FFF;
        physical_page_2 = physical_page(arg_1, text & 0xFFFFFFFFFFFFC000LL);
        value_3 = 0x4000 - value_2;
        if (value_1 < 0x4000 - value_2)
            value_3 = value_1;
        if (physical_page_2) {
            text_3 = text;
            value_8 = value_1;
            physical_page_3 = physical_page_2;
            value_4 = physical_page_2 + value_2;
            value_5 = value_3;
            value_6 = 0;
            do {
                if (!page_tables(arg_1) || !g_record || (uint32)kernel_copyout(g_record + KERNEL_OFFSET_PROC_P_PID - 12, buffer_1, 16) ||
                    buffer_1[3] != arg_1 || !g_record_odd && (buffer_1[2] != 1 || (buffer_1[0] & 0x2000) != 0)) {
                    result = 0xFFFFFFFFLL;
                    if (game_alive_told == arg_1)
                        return result;
                    game_alive_told = arg_1;
                    say("the game is closing: nothing more is written into it\n");
                    return 0xFFFFFFFFLL;
                }
                value_7 = 4096;
                if (value_5 < 0x1000)
                    value_7 = value_5;
                if ((uint32)kernel_copyin(text_4 + value_6, KERNEL_ADDRESS_DMAP_BASE + value_4 + value_6, value_7))
                    return 0xFFFFFFFFLL;
                value_6 += 4096LL;
                value_5 -= 4096LL;
            } while (value_6 < value_3);
            text_4 += value_3;
            physical_page_2 = physical_page_3;
            text = value_3 + text_3;
            value_1 = value_8 - value_3;
            if (value_8 != value_3)
                continue;
        }
        break;
    }
    return (uint32) - (physical_page_2 == 0);
}

int64 physical_page(uint32 arg_1, int64 arg_2) {
    uint64 value_1, value_3, value_10, value_13, value_20, value_21, value_25, value_34, value_35;
    bool value_2, value_9, value_12, value_24;
    int64 page_tables_2, value_5, value_6, value_11, page_tables_3, value_14, value_15, value_17, value_18, ucred_authid, value_28,
        value_29, value_30, value_31;
    int64 value_32, value_36;
    int value_4, value_7, value_8, value_16, value_19, value_23, value_33;
    char value_22;
    uint32 value_26, value_27;
    uint64 *pointer_1;
    char *text;
    char *text_2;
    char *text_3;
    char *text_4;
    int64 buffer_1[6];

    // Never set in the original either: leftovers of the registers.
    value_28 = 0;
    value_31 = 0;
    value_1 = 0;
    do {
        value_3 = value_1 + arg_2;
        buffer_1[0] = 0;
        g_page_marks = 0;
        page_tables_2 = page_tables(arg_1);
        if (!page_tables_2)
            goto LABEL_15;
        value_4 = kernel_copyout(page_tables_2 + 8 * ((value_3 >> 39) & 0x1FF), buffer_1, 8);
        value_5 = 3;
        if (value_4)
            goto LABEL_16;
        value_6 = buffer_1[0];
        if ((buffer_1[0] & 1) == 0)
            goto LABEL_16;
        g_page_marks |= buffer_1[0] & 0x8400000000000000LL;
        if (LOW_INT8(buffer_1[0]) < 0)
            goto LABEL_17;
        value_7 = kernel_copyout(KERNEL_ADDRESS_DMAP_BASE + (buffer_1[0] & 0xFFFFFFFFFF000LL) + 8 * ((value_3 >> 30) & 0x1FF), buffer_1, 8);
        value_5 = 2;
        if (value_7)
            goto LABEL_16;
        value_6 = buffer_1[0];
        if ((buffer_1[0] & 1) == 0)
            goto LABEL_16;
        g_page_marks |= buffer_1[0] & 0x8400000000000000LL;
        if (LOW_INT8(buffer_1[0]) < 0)
            goto LABEL_17;
        value_8 =
            kernel_copyout(KERNEL_ADDRESS_DMAP_BASE + (buffer_1[0] & 0xFFFFFFFFFF000LL | ((uint32)value_3 >> 18) & 0xFF8), buffer_1, 8);
        value_5 = 1;
        if (value_8)
            goto LABEL_16;
        value_6 = buffer_1[0];
        if ((buffer_1[0] & 1) == 0)
            goto LABEL_16;
        g_page_marks |= buffer_1[0] & 0x8400000000000000LL;
        if (LOW_INT8(buffer_1[0]) < 0)
            goto LABEL_17;
        if ((uint32)kernel_copyout(KERNEL_ADDRESS_DMAP_BASE + (buffer_1[0] & 0xFFFFFFFFFF000LL | ((uint32)value_3 >> 9) & 0xFF8), buffer_1,
                                   8)) {
        LABEL_15:
            value_5 = 0;
        LABEL_16:
            value_6 = 0;
            goto LABEL_17;
        }
        value_6 = buffer_1[0];
        value_5 = 0;
        if ((buffer_1[0] & 1) == 0)
            goto LABEL_16;
        g_page_marks |= buffer_1[0] & 0x8400000000000000LL;
    LABEL_17:
        if (g_only_data) {
            if ((value_6 & 4) == 0 || (g_page_marks & 0x400000000000000LL) != 0) {
            LABEL_31:
                value_12 = value_6 == 0;
                if ((value_6 & 4) != 0)
                    goto LABEL_73;
                text = "belongs to the system";
            LABEL_74:
                text_2 = "not there";
                if (!value_12)
                    text_2 = text;
                value_25 = value_1 + arg_2;
                value_14 = 0;
                say("page 0x%llx: %s, left alone (0x%016llx, level %d)\n", value_25, text_2, value_6, value_5);
                return value_14;
            }
            if ((value_6 & 2) == 0 && g_page_marks >= 0) {
                if (g_ours_count <= 0)
                    goto LABEL_72;
                value_9 = 1;
                value_10 = 1;
                pointer_1 = (uint64 *)&data_6b5bf8;
                do {
                    if (*(pointer_1 - 1) <= value_3 && *pointer_1 > value_3)
                        break;
                    value_11 = value_10 - (uint32)g_ours_count + 1;
                    value_9 = value_10++ < (uint32)g_ours_count;
                    pointer_1 += 2;
                } while (value_11 != 1);
                if (!value_9) {
                LABEL_72:
                    value_12 = value_6 == 0;
                LABEL_73:
                    text = "is code";
                    goto LABEL_74;
                }
            }
        } else if ((g_page_marks & 0x400000000000000LL) != 0) {
            goto LABEL_31;
        }
        value_2 = value_1 < 0x3000;
        value_1 += 4096LL;
    } while (value_2);
    buffer_1[0] = 0;
    g_page_marks = 0;
    page_tables_3 = page_tables(arg_1);
    if (!page_tables_3) {
        value_13 = arg_2;
        goto LABEL_78;
    }
    value_13 = arg_2;
    value_14 = 0;
    value_33 = 1;
    value_35 = 0;
    while (2) {
        if ((uint32)kernel_copyout(page_tables_3 + 8 * ((value_13 >> 39) & 0x1FF), buffer_1, 8) ||
            (value_15 = buffer_1[0], (buffer_1[0] & 1) == 0)) {
        LABEL_78:
            text_3 = "is not in the map";
            value_17 = 0;
            buffer_1[0] = 0;
            value_32 = 0;
        LABEL_79:
            value_14 = 0;
            say("page 0x%llx: %s (physical 0x%llx)\n", value_13, text_3, value_17);
            return value_14;
        }
        g_page_marks |= buffer_1[0] & 0x8400000000000000LL;
        value_16 = 39;
        if (LOW_INT8(buffer_1[0]) >= 0) {
            if ((uint32)kernel_copyout(KERNEL_ADDRESS_DMAP_BASE + (buffer_1[0] & 0xFFFFFFFFFF000LL) + 8 * ((value_13 >> 30) & 0x1FF),
                                       buffer_1, 8))
                goto LABEL_78;
            value_15 = buffer_1[0];
            if ((buffer_1[0] & 1) == 0)
                goto LABEL_78;
            g_page_marks |= buffer_1[0] & 0x8400000000000000LL;
            value_16 = 30;
            if (LOW_INT8(buffer_1[0]) >= 0) {
                if ((uint32)kernel_copyout(KERNEL_ADDRESS_DMAP_BASE + (buffer_1[0] & 0xFFFFFFFFFF000LL | ((uint32)value_13 >> 18) & 0xFF8),
                                           buffer_1, 8))
                    goto LABEL_78;
                value_15 = buffer_1[0];
                if ((buffer_1[0] & 1) == 0)
                    goto LABEL_78;
                g_page_marks |= buffer_1[0] & 0x8400000000000000LL;
                value_16 = 21;
                if (LOW_INT8(buffer_1[0]) >= 0) {
                    if ((uint32)kernel_copyout(
                            KERNEL_ADDRESS_DMAP_BASE + (buffer_1[0] & 0xFFFFFFFFFF000LL | ((uint32)value_13 >> 9) & 0xFF8), buffer_1, 8))
                        goto LABEL_78;
                    value_15 = buffer_1[0];
                    if ((buffer_1[0] & 1) == 0)
                        goto LABEL_78;
                    g_page_marks |= buffer_1[0] & 0x8400000000000000LL;
                    value_16 = 12;
                }
            }
        }
        buffer_1[0] = 0;
        value_32 = 0;
        value_17 = ((-1LL << value_16) & value_15 & 0xFFFFFFFFFF000LL) + _bzhi_u64(value_13, value_16);
        if (!value_17) {
            value_17 = 0;
            text_3 = "is not in the map";
            goto LABEL_79;
        }
        if (value_35) {
            if (value_17 != value_14 + value_35) {
            LABEL_89:
                text_3 = "is not contiguous";
                goto LABEL_79;
            }
        } else if (value_17 << 50) {
            goto LABEL_89;
        }
        if (g_proven != arg_1) {
            value_18 = value_17;
            if ((uint32)kernel_proc_getpaddr(arg_1, value_13, buffer_1, &value_32)) {
                text_3 = "the SDK says another one";
                value_17 = value_18;
                goto LABEL_79;
            }
            value_17 = value_18;
            if (buffer_1[0] != value_18) {
                text_3 = "the SDK says another one";
                goto LABEL_79;
            }
        }
        value_34 = value_13;
        value_19 = 100;
        value_36 = value_17;
        while (2) {
            memset(data_6b3bc0, 0, sizeof(data_6b3bc0));
            if ((uint32)mdbg_copyout(arg_1, value_34, data_6b3bc0, 4096)) {
                value_26 = getpid();
                text_4 = "cannot be read from the game";
                if (g_own_known) {
                    value_27 = value_26;
                    ucred_authid = kernel_get_ucred_authid(value_26);
                    value_29 = value_34;
                    if (ucred_authid != g_own_authid) {
                        kernel_set_ucred_authid(value_27, g_own_authid, value_28);
                        kernel_set_ucred_caps(value_27, &g_own_caps, value_31);
                    }
                    text_4 = "cannot be read from the game";
                } else {
                LABEL_85:
                    value_29 = value_34;
                }
            LABEL_86:
                value_30 = value_29;
                value_14 = 0;
                say("page 0x%llx: %s (physical 0x%llx)\n", value_30, text_4, value_36);
                return value_14;
            }
            if ((uint32)kernel_copyout(value_36 + KERNEL_ADDRESS_DMAP_BASE, &data_6b4bc0, 4096)) {
                value_29 = value_34;
                text_4 = "its physical page cannot be read";
                goto LABEL_86;
            }
            if (memcmp(data_6b3bc0, &data_6b4bc0, 0x1000u)) {
                if (!--value_19) {
                    text_4 = "does not match";
                    goto LABEL_85;
                }
                continue;
            }
            break;
        }
        value_20 = value_35;
        if (!value_35)
            value_14 = value_36;
        if (!value_33) {
            value_23 = 0;
            if (value_35 <= 0x2FFF)
                goto LABEL_70;
            goto LABEL_93;
        }
        value_21 = 0;
        do {
            value_22 = data_6b3bc0[value_21];
            if (value_22)
                break;
            value_2 = value_21++ < 0xFFF;
        } while (value_2);
        value_23 = 0;
        value_24 = value_22 == 0;
        if (value_35 <= 0x2FFF) {
            value_20 = value_35;
            LOW8(value_23) = value_24;
        LABEL_70:
            value_13 = value_20 + arg_2 + 4096;
            value_33 = value_23;
            buffer_1[0] = 0;
            g_page_marks = 0;
            value_35 = value_20 + 4096;
            page_tables_3 = page_tables(arg_1);
            if (page_tables_3)
                continue;
            goto LABEL_78;
        }
        break;
    }
    if (value_22) {
    LABEL_93:
        g_proven = arg_1;
    } else if (g_proven != arg_1) {
        value_14 = 0;
        say("page 0x%llx: empty, cannot be checked\n", arg_2);
    }
    return value_14;
}

int64 page_tables(int64 arg_1) {
    int value_1, value_2, value_3, value_5, value_6, value_8, value_9;
    int64 result, proc, value_4, value_10;
    int16 value_7;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    value_3 = 0;
    if (page_tables_known == (uint32)arg_1)
        return page_tables_tables;
    proc = kernel_get_proc(arg_1, value_3, value_1, value_2);
    value_10 = 0;
    if (!proc)
        return 0;
    value_4 = proc;
    value_5 = kernel_copyout(proc + KERNEL_OFFSET_PROC_P_VMSPACE, &value_10, 8);
    result = 0;
    if (!value_5) {
        if (value_10) {
            value_6 = kernel_copyout(value_10 + KERNEL_OFFSET_VMSPACE_VM_PMAP + 32, &page_tables_tables, 8);
            result = 0;
            if (!value_6) {
                if (page_tables_tables) {
                    page_tables_known = arg_1;
                    g_record = value_4;
                    g_record_odd = 0;
                    if ((uint32)kernel_copyout(value_4 + KERNEL_OFFSET_PROC_P_PID - 12, &value_7, 16) || value_9 != (uint32)arg_1) {
                        g_record_odd = 1;
                    } else {
                        if (g_record_odd) {
                            g_record_odd = 0;
                            return page_tables_tables;
                        }
                        g_record_odd = (value_8 ^ 1 | value_7 & 0x2000) != 0;
                        if (!(value_8 ^ 1 | value_7 & 0x2000))
                            return page_tables_tables;
                    }
                    say("the game's record is not as on the firmware we know: only its pid is asked before a write\n");
                    return page_tables_tables;
                }
            }
        }
    }
    return result;
}

int put_away(char *s, char *name, const char *text_1) {
    int result, value_1;
    char *slurp_2;
    char *slurp_3;
    char *mod;
    char *mod_2;
    char sa[600];
    uint64 n[5];

    n[0] = 0;
    result = access(name, 0);
    if (!result) {
        mkdir("/data/leonida/mods/thirdparty/.goodloader/saves/old", 0x1FFu);
        snprintf(sa, 0x258u, "/data/leonida/mods/thirdparty/.goodloader/saves/old/%s", text_1);
        if (rename(name, sa)) {
            slurp_2 = slurp(name, n);
            slurp_3 = slurp_2;
            if (!slurp_2 || (uint32)replace_file(sa, slurp_2, n[0])) {
                free(slurp_3);
            LABEL_6:
                mod = mod_of_data(s);
                return say_for(mod, "%s is gone in the game, but could not be put away: it stays", name);
            }
            value_1 = unlink(name);
            free(slurp_3);
            if (value_1)
                goto LABEL_6;
        }
        mod_2 = mod_of_data(s);
        return say_for(mod_2, "no longer used: %s, kept for a while as %s", name, sa);
    }
    return result;
}

int64 data_marks_seen(uint32 arg_1, int64 arg_2, int64 arg_3) {
    uint32 value_1, value_5, value_6;
    int64 value_2, value_4, value_7, value_8, value_9;
    bool value_3;
    int128 wide_1, wide_2;
    Vec256 vector_1;
    Vec256 vector_2;
    uint128 *pointer_1;

    // Never set in the original either: leftovers of the registers.
    value_7 = 0;
    value_8 = 0;
    value_1 = 0;
    value_2 = 6;
    value_9 = arg_3;
    pointer_1 = (uint128 *)(arg_2 + 424);
    do {
        value_4 = value_9 + *((uint64 *)pointer_1 - 1);
        memset(&vector_2, 0, sizeof(vector_2));
        if ((uint32)mdbg_copyout(arg_1, value_4, &vector_2, 32)) {
            value_5 = getpid();
            if (!g_own_known || (value_6 = value_5, kernel_get_ucred_authid(value_5) == g_own_authid)) {
                value_3 = 0;
            } else {
                kernel_set_ucred_authid(value_6, g_own_authid, value_7);
                kernel_set_ucred_caps(value_6, &g_own_caps, value_8);
                value_3 = 0;
            }
        } else {
            wide_1 = *(uint128 *)vector_2.m256_f32;
            wide_2 = *(uint128 *)&vector_2.m256_f32[4];
            *(uint128 *)vector_1.m256i_i8 = JOIN128(*((uint64 *)&wide_1 + 1), *(uint64 *)vector_2.m256_f32) ^ *pointer_1;
            *(uint128 *)&vector_1.m256i_u64[2] = JOIN128(*((uint64 *)&wide_2 + 1), *(uint64 *)&vector_2.m256_f32[4]) ^ pointer_1[1];
            value_3 = v256_ptestz(vector_1, vector_1) != 0;
        }
        pointer_1 = (uint128 *)((char *)pointer_1 + 40);
        value_1 += value_3;
        --value_2;
    } while (value_2);
    return value_1;
}

int64 import_at(int arg_1, int64 arg_2) {
    int value_1;
    uint32 value_2, value_3;
    int64 value_4, value_5, result;
    uint64 buffer_1[3];

    // Never set in the original either: leftovers of the registers.
    value_4 = 0;
    value_5 = 0;
    buffer_1[0] = 0;
    value_1 = mdbg_copyout(arg_1, arg_2, buffer_1, 8);
    if (value_1) {
        value_2 = getpid();
        if (g_own_known) {
            value_3 = value_2;
            if (kernel_get_ucred_authid(value_2) != g_own_authid) {
                kernel_set_ucred_authid(value_3, g_own_authid, value_4);
                kernel_set_ucred_caps(value_3, &g_own_caps, value_5);
            }
        }
    }
    result = buffer_1[0];
    if (buffer_1[0] >> 47)
        result = 0;
    if (!(buffer_1[0] >> 31))
        result = 0;
    if (value_1)
        return 0;
    return result;
}

// Careful: this C does not know where the original gets rax from; the ELF uses the exact code.
int64 data_ready(int64 arg_1) {
    int64 value_1, value_2, value_5, value_6, value_7, value_8, value_12, value_13;
    uint32 value_3, value_4, value_10, value_11;
    int value_9;
    uint64 buffer_1[4];

    // Never set in the original either: leftovers of the registers.
    value_5 = 0;
    value_6 = 0;
    value_12 = 0;
    value_13 = 0;
    value_1 = AT(uint64, g_game, 656);
    value_2 = AT(uint64, g_game, 664);
    buffer_1[0] = 0;
    if ((uint32)mdbg_copyout(arg_1, value_1, buffer_1, 8)) {
        value_3 = getpid();
        if (g_own_known) {
            value_4 = value_3;
            if (kernel_get_ucred_authid(value_3) != g_own_authid) {
                kernel_set_ucred_authid(value_4, g_own_authid, value_5);
                kernel_set_ucred_caps(value_4, &g_own_caps, value_6);
            }
        }
    } else if (buffer_1[0] == value_2) {
        goto LABEL_7;
    }
    if (!leonida_page((uint32)arg_1))
        return 0;
LABEL_7:
    value_7 = AT(uint64, g_game, 672);
    value_8 = AT(uint64, g_game, 680);
    buffer_1[0] = 0;
    value_9 = mdbg_copyout(arg_1, value_7, buffer_1, 8);
    if (value_9) {
        value_10 = getpid();
        if (g_own_known) {
            value_11 = value_10;
            if (kernel_get_ucred_authid(value_10) != g_own_authid) {
                kernel_set_ucred_authid(value_11, g_own_authid, value_12);
                kernel_set_ucred_caps(value_11, &g_own_caps, value_13);
            }
        }
    }
    return (value_9 == 0) & (uint8)(buffer_1[0] == value_8);
}

extern _UNKNOWN __SET_PAIR__;

int64 read_mods(uint32 arg_1) {
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11, wide_12, wide_13, wide_14;
    int128 wide_15, wide_16, wide_17, wide_18, wide_19, wide_20, wide_21, whole_3, wide_22, wide_23, wide_24, wide_25, buf, wide_26;
    uint32 value_1, value_11, value_13, value_67, value_68, value_94, value_95, value_108, value_112, value_145, value_146, value_156,
        value_158, value_171;
    uint32 value_172;
    int value_2, value_3, value_6, value_19, value_20, prepare_refused_2, value_31, value_32, value_33, value_36, value_37, j, value_39,
        value_46;
    int value_61, value_63, value_71, value_72, file_says_2, value_81, value_82, value_96, value_98, value_102, value_103, value_104,
        value_105, value_110;
    int value_116, value_118, value_122, value_123, value_124, value_132, value_133, value_137, value_138, value_139, value_140, value_141,
        value_144, value_149;
    int value_153, value_160, value_165, mod_roots_4;
    uint64 value_4, value_18, value_25, value_26, value_28, value_35, value_64, value_66, value_76, value_79, value_80, value_83, value_84,
        value_86;
    uint64 value_87, value_113, value_114, value_117, value_119, value_136, value_147, value_148, n, value_155, value_170, value_174;
    int64 value_5, value_7, value_8, value_9, value_10, i, prepare_folder_2, mod_roots_2, value_12, prepare_folder_3, value_14, value_15,
        value_16, value_17;
    int64 value_21, value_22, value_23, value_24, value_27, value_30, value_34, value_38, value_40, value_41, value_42, value_43, value_44,
        value_45;
    int64 value_59, value_60, value_62, value_65, value_69, value_70, k, value_73, value_74, m, value_75, value_77, value_78, value_85;
    int64 value_88, value_89, value_90, value_92, value_93, value_97, value_99, value_100, value_101, value_106, value_107, value_109,
        value_111, value_120;
    int64 value_126, value_134, value_135, value_142, value_143, value_150, value_152, value_157, value_159, value_161, value_164,
        value_166, value_167, value_168;
    int64 value_169, mod_roots_3, value_173, value_175;
    float amount_1, amount_2, amount_3, amount_4;
    char value_29, value_47, value_48, value_50, value_53, value_54, value_55, value_125, value_127, value_129, value_131;
    bool value_49, file_says_3, value_121, value_130, value_151, value_162, value_163;
    uint8 value_51, value_52, value_56, value_57, value_58, value_128;
    int64 value_91;
    BOOL value_115, value_154;
    Vec256 vector_1, vector_2, vector_3, vector_4;
    void *pointer_1;
    void *pointer_2;
    char *text_1;
    char *text_2;
    char *text;
    uint32 *store_front_2;
    Vec256 *pointer_3;
    void *pointer_4;
    char *text_3;
    void *pointer_5;
    char *text_4;
    char *text_5;
    int128 *pointer_6;
    void *pointer_7;
    char *text_6;
    char *text_7;
    void *pointer_8;
    char *text_8;
    char *text_9;
    char *text_10;
    char *text_11;
    char **pointer_9;
    char *text_12;
    char *text_13;
    char *text_14;
    char *text_15;
    char *text_16;
    char *text_17;
    char *text_18;
    char *text_19;
    FILE *pointer_10;
    char *text_20;
    char *text_21;
    void *pointer_11;
    void *pointer_12;
    char *text_22;
    char *text_23;
    char *text_24;
    uint64 *pointer_13;
    uint64 *pointer_14;
    char *text_25;
    char *text_26;
    void *mod_2;
    char *text_27;
    char **pointer_15;
    void *mod_3;
    FILE *pointer_16;
    char *text_28;
    char *text_29;
    FILE *pointer_17;
    FILE *pointer_18;
    char *text_30;
    char *text_31;
    char *text_32;
    char *text_33;
    char *text_34;
    char *text_35;
    char *text_36;
    char *text_37;
    void *mod_4;
    void **pointer_19;
    float *pointer_20;
    char *text_38;
    char *text_39;
    char *text_40;
    char *text_41;
    void **pointer_21;
    void *pointer_22;
    char *text_42;
    void *pointer_23;
    char *text_43;
    void *pointer_24;
    uint32 *pointer_25;
    char *whole;
    int64 *pointer_26;
    int64 *pointer_27;
    uint64 *pointer_28;
    uint32 *pointer_29;
    void *pointer_30;
    void *pointer_31;
    char *text_44;
    char *text_45;
    char *text_46;
    uint64 *pointer_32;
    char *text_47;
    char *text_48;
    char *text_49;
    FILE *pointer_33;
    char *text_50;
    char *text_51;
    FILE *pointer_34;
    char *whole_2;
    uint32 *pointer_35;
    char *text_52;
    char *current_g_mods;
    char *text_53;
    char *text_54;
    char *text_55;
    int *pointer_36;
    void *current_g_homes_0;
    void **pointer_37;
    FILE *pointer_38;
    FILE *pointer_39;
    char *text_56;
    char *text_57;
    char *text_58;
    char *text_59;
    char *text_60;
    char *text_61;
    char *text_62;
    uint32 *pointer_40;
    char s[1024];
    char buffer_1[16];
    uint8 buffer_2[5];
    Vec256 buffer_3[2];
    uint8 buffer_4[44];
    char *text_63;
    char *text_64;
    char *text_65;
    char *text_66;
    char *buffer_5[18];
    char *text_67;
    char *text_68;
    char *text_69;
    char *text_70;
    uint8 *pointer_41;
    char **pointer_42;
    char *s1;
    void *mod_5;
    void *pointer_43;
    void *base;
    FILE *stream;
    int fd[2];
    void *ptr[2];
    char *s2;

    *(uint64 *)&wide_1 = 0;
    value_1 = arg_1;
    wide_26 = 0u;
    memset(&vector_4, 0, sizeof(vector_4));
    memset(&vector_3, 0, sizeof(vector_3));
    memset(&vector_2, 0, sizeof(vector_2));
    mod_roots_4 = mod_roots(buffer_5);
    value_172 = arg_1;
    if (g_ended_well) {
        g_ended_well = 0;
        pointer_1 = opendir("/data/leonida/mods/thirdparty/.goodloader/saves/older");
        if (pointer_1) {
            pointer_2 = pointer_1;
            text_1 = (char *)readdir(pointer_1);
            if (text_1) {
                text_2 = text_1;
                do {
                    snprintf(buffer_4, 0x258u, "/data/leonida/mods/thirdparty/.goodloader/saves/older/%s", text_2 + 8);
                    if (text_2[8] != 46)
                        unlink(buffer_4);
                    text_2 = (char *)readdir(pointer_2);
                } while (text_2);
            }
            closedir(pointer_2);
            value_1 = value_172;
        }
        rmdir("/data/leonida/mods/thirdparty/.goodloader/saves/older");
        rename("/data/leonida/mods/thirdparty/.goodloader/saves/old", "/data/leonida/mods/thirdparty/.goodloader/saves/older");
    }
    g_code_count = 0;
    int_6a0748 = 0;
    switches_read();
    if ((uint32)prepare_look(buffer_5, mod_roots_4, 0) == 3)
        notice("there are new models to prepare. Close the game and wait for the notice.", s[0]);
    if ((int)((int64 (*)())box_each)(value_1, "/app0", s, box_folder, 0.0) > 0 && s[0]) {
    LABEL_21:
        snprintf(buffer_4, 0x400u, "%s/%s", s, "data/ttdb/ui/ttdb_ui.ttpf");
        text_67 = 0;
        value_171 = 0;
        buf = 0u;
        *(uint64 *)&wide_1 = 0;
        value_164 = 0;
        wide_24 = 0u;
        wide_22 = 0u;
        wide_23 = 0u;
        memset(buffer_3, 0, sizeof(buffer_3));
        *(uint128 *)buffer_1 = 0u;
        memset(&vector_1, 0, sizeof(vector_1));
        value_2 = open(buffer_4, 0, 0.0);
        if (value_2 < 0) {
            text = "cannot be read";
        } else {
            value_3 = value_2;
            text = "cannot be read";
            if (!fstat(value_2, buffer_3) && (LOW16(buffer_3[0].m256_f32[2]) & 0xF000) == 0x8000) {
                value_4 = 0;
                while (value_4 <= 0x17) {
                    value_5 = pread(value_3, (char *)&buf + value_4, 24 - value_4, value_4);
                    value_4 += value_5;
                    if (value_5 <= 0)
                        goto LABEL_40;
                }
                if ((uint32)buf == 894649426) {
                    text = "as on PC";
                } else if ((uint32)buf == 1179669573) {
                    store_read(buffer_1, value_3, *((uint64 *)&wide_22 + 1));
                    text = *(char **)&vector_1.m256_f32[6];
                    if (!*(uint64 *)&vector_1.m256_f32[6]) {
                        store_front_2 = store_front(buffer_1, &value_171);
                        close(value_3);
                        value_6 = LOW32(vector_2.m256_f32[2]);
                        if (store_front_2) {
                            text = "translated";
                            goto LABEL_45;
                        }
                        text = "out of memory";
                    LABEL_42:
                        if (strcmp(text, "as on PC")) {
                            pointer_4 = *(void **)&vector_1.m256_f32[4];
                            store_front_2 = 0;
                            goto LABEL_47;
                        }
                        store_front_2 = 0;
                    LABEL_45:
                        mods_note((char **)&vector_2, buffer_4, "data/ttdb/ui/ttdb_ui.ttpf", buffer_3);
                        pointer_4 = *(void **)&vector_1.m256_f32[4];
                        if (LOW_INT32(vector_2.m256_f32[2]) > value_6) {
                            value_7 = value_171;
                            value_8 = *(uint64 *)vector_2.m256_f32;
                            value_9 = 88LL * value_6;
                            value_10 = *(uint64 *)&vector_1.m256_f32[2] >> 12;
                            *(uint32 *)(*(uint64 *)vector_2.m256_f32 + value_9 + 44) = 1;
                            *(uint64 *)(value_8 + value_9 + 48) = store_front_2;
                            *(uint64 *)(value_8 + value_9 + 56) = pointer_4;
                            *(uint32 *)(value_8 + value_9 + 64) = value_7;
                            *(uint32 *)(value_8 + value_9 + 68) = value_10;
                            *(uint64 *)(*(uint64 *)vector_2.m256_f32 + value_9 + 16) += value_7;
                            goto LABEL_48;
                        }
                    LABEL_47:
                        free(store_front_2);
                        free(pointer_4);
                    LABEL_48:
                        say("game file: %s: %s, %llu bytes, %u textures from %llu,", "data/ttdb/ui/ttdb_ui.ttpf", text,
                            *((uint64 *)&wide_22 + 1), *(uint32 *)buffer_1, *(uint64 *)vector_1.m256_f32);
                        for (i = 0; i != 24; ++i) {
                            text_3 = (char *)&data_d2228;
                            if ((i & 3) == 0)
                                text_3 = " ";
                            say("%s%02x", text_3, *((uint8 *)&buf + i));
                        }
                        say("\n");
                        goto LABEL_53;
                    }
                } else {
                    text = "unknown format";
                }
            }
        LABEL_40:
            close(value_3);
        }
        value_6 = LOW32(vector_2.m256_f32[2]);
        goto LABEL_42;
    }
    if ((uint32)box_title((void *)value_1, buffer_3)) {
        snprintf(s, 0x400u, "%s/pfsmnt/%s-%s", "/mnt/sandbox", (char *)buffer_3, "app0-patch0-union");
        if (!stat(s, buffer_4) && (*(uint16 *)&buffer_4[8] & 0xF000) == 0x4000)
            goto LABEL_21;
        snprintf(s, 0x400u, "%s/pfsmnt/%s-%s", "/mnt/sandbox", (char *)buffer_3, "app0-patch0");
        if (!stat(s, buffer_4) && (*(uint16 *)&buffer_4[8] & 0xF000) == 0x4000)
            goto LABEL_21;
        snprintf(s, 0x400u, "%s/pfsmnt/%s-%s", "/mnt/sandbox", (char *)buffer_3, "app0");
        if (!stat(s, buffer_4) && (*(uint16 *)&buffer_4[8] & 0xF000) == 0x4000)
            goto LABEL_21;
        s[0] = 0;
    }
    say("game files: its folder was not found\n");
    pointer_3 = (Vec256 *)"unknown";
    if ((uint32)box_title((void *)value_1, buffer_3))
        pointer_3 = buffer_3;
    say("title of the game: %s\n", pointer_3);
    snprintf(buffer_4, 0x400u, "%s/pfsmnt", "/mnt/sandbox");
    box_names("/mnt/sandbox");
    box_names(buffer_4);
    ((int64 (*)())box_each)(value_1, &data_d2228, buffer_4, box_told, 0.0);
LABEL_53:
    tell_needs(buffer_5, mod_roots_4);
    *(uint32 *)buffer_4 = 0;
    prepare_folder_2 = prepare_folder(0, buffer_4);
    if (prepare_folder_2) {
        value_11 = 1;
        do {
            if (!*(uint32 *)buffer_4) {
                LOW32(vector_4.m256_f32[2]) = 1;
                mods_add_in(&vector_2, prepare_folder_2, &data_d2228);
                vector_4.m256_f32[2] = 0.0;
            }
            prepare_folder_2 = prepare_folder((void *)value_11++, buffer_4);
        } while (prepare_folder_2);
    }
    mod_roots_2 = (uint32)mod_roots_4;
    if (mod_roots_4 > 0) {
        mods_add_in(&vector_2, buffer_5[0], &data_d2228);
        if (mod_roots_4 != 1) {
            value_12 = 1;
            do {
                say("mods: also in %s\n", buffer_5[value_12]);
                mods_add_in(&vector_2, buffer_5[value_12++], &data_d2228);
            } while (mod_roots_2 != value_12);
        }
    }
    mod_roots_3 = mod_roots_2;
    *(uint32 *)buffer_4 = 0;
    LOW32(value_175) = 0;
    prepare_folder_3 = prepare_folder(0, buffer_4);
    if (prepare_folder_3) {
        value_13 = 1;
        do {
            if (*(uint32 *)buffer_4 == 1) {
                LOW32(vector_4.m256_f32[2]) = 1;
                mods_add_in(&vector_2, prepare_folder_3, &data_d2228);
                vector_4.m256_f32[2] = 0.0;
            }
            prepare_folder_3 = prepare_folder((void *)value_13++, buffer_4);
        } while (prepare_folder_3);
    }
    value_14 = LOW_INT32(vector_2.m256_f32[2]);
    pointer_5 = malloc(88LL * LOW_INT32(vector_2.m256_f32[2]) + 88);
    amount_1 = 0.0;
    ptr[0] = pointer_5;
    if (value_14 > 0) {
        text_4 = 0;
        amount_1 = 0.0;
        LOW32(value_175) = 0;
        pointer_42 = (char **)((char *)ptr[0] + 8);
        while (1) {
            value_15 = 88LL * (uint64)text_4;
            value_16 = *(uint64 *)vector_2.m256_f32;
            value_17 = *(uint64 *)vector_2.m256_f32 + 88LL * (uint64)text_4;
            if (ptr[0]) {
                value_18 = *(uint64 *)(*(uint64 *)vector_2.m256_f32 + value_15 + 16);
                if (value_18 >= 0x11) {
                    text_5 = *(char **)(*(uint64 *)vector_2.m256_f32 + value_15 + 8);
                    *(uint64 *)fd = text_4;
                    *(float *)&stream = amount_1;
                    value_19 = open(text_5, 0);
                    text_4 = *(char **)fd;
                    amount_1 = *(float *)&stream;
                    if (value_19 >= 0) {
                        value_20 = value_19;
                        s2 = (char *)read(value_19, buffer_1, 0x10u);
                        close(value_20);
                        text_4 = *(char **)fd;
                        amount_1 = *(float *)&stream;
                        if (s2 == (char *)0x10LL && *(uint32 *)buffer_1 == 943936338 &&
                            (*(uint32 *)&buffer_1[8] & 0x7FFFFFF0) + (uint64)(*(uint32 *)&buffer_1[12] & 0xFFFFFFF0) + 16 == value_18) {
                            break;
                        }
                    }
                }
            }
            wide_10 = AT(uint128, value_17, 16);
            wide_1 = *(uint128 *)value_17;
            wide_12 = AT(uint128, value_17, 48);
            wide_11 = AT(uint128, value_17, 32);
            wide_13 = AT(uint128, value_17, 72);
            value_23 = LOW_INT32(amount_1);
            value_24 = *(uint64 *)vector_2.m256_f32;
            ++LOW32(amount_1);
            value_23 *= 88;
            *(uint128 *)(*(uint64 *)vector_2.m256_f32 + value_23 + 56) = AT(uint128, value_17, 56);
            *(uint128 *)(value_24 + value_23 + 72) = wide_13;
            *(uint128 *)(value_24 + value_23 + 32) = wide_11;
            *(uint128 *)(value_24 + value_23 + 48) = wide_12;
            AT(uint128, value_24, value_23) = wide_1;
            *(uint128 *)(value_24 + value_23 + 16) = wide_10;
        LABEL_81:
            if ((int64)++text_4 >= LOW_INT32(vector_2.m256_f32[2]))
                goto LABEL_117;
        }
        wide_2 = AT(uint128, value_17, 60);
        pointer_6 = (int128 *)(value_16 + value_15 + 16);
        pointer_7 = *(void **)value_17;
        text_6 = *(char **)(value_17 + 8);
        text_7 = *(char **)value_17;
        *(uint128 *)&buffer_4[28] = AT(uint128, value_17, 44);
        wide_25 = wide_2;
        wide_3 = AT(uint128, value_17, 32);
        *(uint128 *)buffer_4 = AT(uint128, value_17, 16);
        *(uint128 *)&buffer_4[16] = wide_3;
        wide_4 = pointer_6[1];
        wide_1 = *pointer_6;
        wide_6 = *(int128 *)((char *)pointer_6 + 40);
        wide_5 = *(int128 *)((char *)pointer_6 + 24);
        LOW32(value_173) = AT(uint32, value_17, 76);
        pointer_8 = *(void **)(value_17 + 80);
        *(uint128 *)buffer_3[0].m256_f32 = wide_1;
        *(uint128 *)&buffer_3[0].m256_f32[4] = wide_4;
        *(uint128 *)&buffer_3[0].m256_f32[6] = wide_5;
        *(uint128 *)&buffer_3[1].m256_f32[2] = wide_6;
        mod_5 = pointer_8;
        *(uint64 *)&buf = AT(uint64, value_17, 76);
        DWORD2(buf) = AT(uint32, value_17, 84);
        text_8 = strdup(text_7);
        text_9 = strdup(text_6);
        text_10 = text_9;
        if (text_8 && text_9 && !(uint32)value_173) {
            value_21 = *(uint64 *)vector_2.m256_f32;
            value_22 = 88LL * (int)stream;
            LOW32(stream) = (uint32)stream + 1;
            *(uint64 *)(*(uint64 *)vector_2.m256_f32 + value_22) = text_8;
            *(uint64 *)(value_21 + value_22 + 8) = text_10;
            wide_7 = *(uint128 *)&buffer_3[0].m256_f32[4];
            *(uint64 *)&wide_1 = *(uint64 *)buffer_3[0].m256_f32;
            wide_9 = *(uint128 *)&buffer_3[1].m256_f32[2];
            wide_8 = *(uint128 *)&buffer_3[0].m256_f32[6];
            *(uint128 *)(value_21 + value_22 + 16) = *(uint128 *)buffer_3[0].m256_f32;
            *(uint128 *)(value_21 + value_22 + 32) = wide_7;
            *(uint128 *)(value_21 + value_22 + 40) = wide_8;
            *(uint128 *)(value_21 + value_22 + 56) = wide_9;
            *(uint32 *)(value_21 + value_22 + 72) = 1;
            *(uint64 *)(value_21 + value_22 + 76) = buf;
            *(uint32 *)(value_21 + value_22 + 84) = DWORD2(buf);
            if (!g_loose_refused)
                goto LABEL_86;
        } else {
            free(text_8);
            free(text_10);
            LOW32(vector_3.m256_f32[7]) += value_173 == 0;
            if (!g_loose_refused)
                goto LABEL_86;
        }
        prepare_refused_2 = prepare_refused(text_6);
        if (prepare_refused_2 == 2) {
        LABEL_110:
            free(pointer_7);
            free(text_6);
        LABEL_111:
            amount_1 = *(float *)&stream;
            text_4 = *(char **)fd;
            goto LABEL_81;
        }
        if (prepare_refused_2) {
            say_for(mod_5, "%s: cannot be used on the PS5", text_6);
        LABEL_109:
            ++LOW32(vector_3.m256_f32[7]);
            goto LABEL_110;
        }
    LABEL_86:
        if ((int)value_175 > 0) {
            pointer_43 = pointer_7;
            LOW32(value_26) = value_175;
            text_11 = strrchr(text_6, 47);
            pointer_9 = pointer_42;
            text_12 = text_11 + 1;
            value_130 = text_11 == 0;
            value_25 = (uint32)value_26;
            LOW8(value_26) = 1;
            s1 = text_6;
            if (value_130)
                text_12 = text_6;
            value_27 = 0;
            value_174 = value_25;
            s2 = text_12;
            while (1) {
                LOW32(base) = value_26;
                text_13 = *pointer_9;
                text_14 = strrchr(*pointer_9, 47);
                text_15 = text_14 + 1;
                if (!text_14)
                    text_15 = text_13;
                text_16 = strrchr(text_15, 46);
                value_26 = text_16 - text_15 + 1;
                if (text_16 && text_16 - text_15 != -1 && strlen(s2) > value_26 && text_15[value_26] &&
                    memchr("pPzZ", text_15[value_26], 5u) && memchr("pPzZ", s2[value_26], 5u)) {
                    if (strncasecmp(text_15, s2, value_26))
                        goto LABEL_102;
                    text_17 = &text_15[value_26 + 1];
                    value_26 += (uint64)(s2 + 1);
                    text_18 = (char *)value_26;
                } else {
                    text_18 = s2;
                    text_17 = text_15;
                }
                if (!strcasecmp(text_17, text_18)) {
                    text_6 = s1;
                    pointer_7 = pointer_43;
                    LOW8(value_26) = (uint8)base;
                    goto LABEL_107;
                }
            LABEL_102:
                LOW8(value_26) = ++value_27 < value_174;
                pointer_9 += 11;
                if (value_174 == value_27) {
                    text_6 = s1;
                    pointer_7 = pointer_43;
                    LOW32(value_27) = value_175;
                    goto LABEL_107;
                }
            }
        }
        LOW32(value_27) = 0;
        LOW8(value_26) = 0;
    LABEL_107:
        if (!strncmp(text_6, "/data/leonida/mods/thirdparty/", 0x1Eu)) {
            value_28 = strlen(text_6);
            if ((uint32)value_27 != 4096 && value_28 <= 0xF9) {
                value_29 = value_26;
                value_30 = 88LL * (uint32)value_27;
                text_19 = (char *)ptr[0] + value_30;
                if ((value_29 & 1) != 0) {
                    free(*(void **)text_19);
                    free(*(void **)((char *)ptr[0] + value_30 + 8));
                }
                wide_14 = *(uint128 *)&buffer_4[16];
                wide_1 = *(uint128 *)buffer_4;
                wide_16 = wide_25;
                wide_15 = *(uint128 *)&buffer_4[28];
                value_31 = value_173;
                *(uint64 *)text_19 = pointer_7;
                *((uint64 *)text_19 + 1) = text_6;
                value_32 = value_175;
                *((uint128 *)text_19 + 1) = wide_1;
                *((uint128 *)text_19 + 2) = wide_14;
                AT(uint128, text_19, 44) = wide_15;
                AT(uint128, text_19, 60) = wide_16;
                *((uint32 *)text_19 + 19) = value_31;
                *((uint64 *)text_19 + 10) = mod_5;
                LOW32(value_175) = ((uint32)value_27 == value_32) + value_32;
                goto LABEL_111;
            }
        }
        say_for(mod_5, "%s: the game cannot read it from there", text_6);
        goto LABEL_109;
    }
LABEL_117:
    value_33 = value_175;
    vector_2.m256_f32[2] = amount_1;
    LOW32(vector_4.m256_f32[1]) = value_175;
    unlink("/data/leonida/mods/thirdparty/.goodloader/loose.txt");
    if (value_33) {
        pointer_10 = (FILE *)fopen("/data/leonida/mods/thirdparty/.goodloader/loose.txt", "wb");
        text_20 = (char *)ptr[0];
        if ((int)value_175 > 0) {
            value_34 = 0;
            stream = pointer_10;
            *(uint64 *)fd = 88LL * (uint32)value_175;
            do {
                text_21 = *(char **)&text_20[value_34 + 8];
                if (pointer_10) {
                    value_35 = *(uint64 *)&text_20[value_34 + 16];
                    if (value_35 >= 0x11) {
                        value_36 = open(*(char **)&text_20[value_34 + 8], 0);
                        if (value_36 >= 0) {
                            value_37 = value_36;
                            value_38 = read(value_36, buffer_4, 0x10u);
                            close(value_37);
                            value_130 = value_38 == 16;
                            text_20 = (char *)ptr[0];
                            if (value_130 && *(uint32 *)buffer_4 == 943936338 &&
                                (*(uint32 *)&buffer_4[8] & 0x7FFFFFF0) + (uint64)(*(uint32 *)&buffer_4[12] & 0xFFFFFFF0) + 16 == value_35) {
                                fprintf(stream, "%x %x %x %llx %llx %s\n", *(uint32 *)&buffer_4[4], *(uint32 *)&buffer_4[8],
                                        *(uint32 *)&buffer_4[12], value_35, *(uint64 *)((char *)ptr[0] + value_34 + 24), text_21);
                            }
                        }
                    }
                }
                free(*(void **)&text_20[value_34]);
                free(text_21);
                pointer_10 = stream;
                value_34 += 88;
            } while (*(uint64 *)fd != value_34);
        }
        free(text_20);
        if (pointer_10) {
            pointer_11 = fopen("/data/leonida/mods/thirdparty/.goodloader/ask.txt", "rb");
            if (pointer_11) {
                pointer_12 = pointer_11;
                for (j = fgetc(pointer_11); j != -1; j = fgetc(pointer_12))
                    fputc(j, pointer_10);
                fclose(pointer_12);
                say("mods: with the requests of /data/leonida/mods/thirdparty/.goodloader/ask.txt\n");
            }
            if (!fclose(pointer_10) && !stat("/data/leonida/mods/thirdparty/.goodloader/loose.txt", buffer_4))
                mods_note((char **)&vector_2, "/data/leonida/mods/thirdparty/.goodloader/loose.txt", "layer/loose.txt", buffer_4);
        }
    } else {
        free(ptr[0]);
    }
    if (!stat("/data/leonida/mods/thirdparty/.goodloader/rows_off.txt", buffer_4))
        mods_note((char **)&vector_2, "/data/leonida/mods/thirdparty/.goodloader/rows_off.txt", "layer/rows_off.txt", buffer_4);
    value_39 = 0;
    if (LOW32(vector_2.m256_f32[2])) {
        qsort(*(void **)vector_2.m256_f32, LOW_INT32(vector_2.m256_f32[2]), 0x58u, by_place);
        amount_2 = vector_2.m256_f32[2];
        if (LOW_INT32(vector_2.m256_f32[2]) > 0) {
            value_40 = 0;
            value_39 = 0;
            do {
                value_43 = *(uint64 *)vector_2.m256_f32;
                value_44 = value_40 + 1;
                if (value_40 + 1 >= LOW_INT32(amount_2))
                    goto LABEL_142;
                value_45 = 88 * value_40;
                text_22 = *(char **)(*(uint64 *)vector_2.m256_f32 + 88 * value_40);
                text_23 = *(char **)(*(uint64 *)vector_2.m256_f32 + 88 * value_44);
                value_46 = 0;
                value_47 = *text_22;
                if (*text_22) {
                    text_24 = text_22 + 1;
                    while (1) {
                        value_48 = value_47;
                        if (value_47 == 92)
                            value_48 = 47;
                        value_49 = (uint8)(value_47 - 65) < 0x1Au;
                        value_50 = *text_23;
                        value_51 = value_47 | 0x20;
                        if (!value_49)
                            value_51 = value_48;
                        value_52 = value_50 - 65;
                        value_53 = value_50 | 0x20;
                        if (value_50 == 92)
                            value_50 = 47;
                        value_49 = value_52 < 0x1Au;
                        value_54 = value_53;
                        if (!value_49)
                            value_54 = value_50;
                        if (value_51 != value_54)
                            break;
                        value_47 = *text_24;
                        ++text_23;
                        ++text_24;
                        if (!value_47)
                            goto LABEL_159;
                    }
                    value_46 = value_51;
                }
            LABEL_159:
                value_55 = *text_23;
                value_56 = value_55 - 65;
                value_57 = value_55 | 0x20;
                if (value_55 == 92)
                    value_55 = 47;
                value_49 = value_56 < 0x1Au;
                value_58 = value_57;
                if (!value_49)
                    value_58 = value_55;
                if (value_46 == value_58) {
                    LOW32(ptr[0]) = value_39;
                    free(text_22);
                    free(*(void **)(value_43 + value_45 + 8));
                    free(*(void **)(value_43 + value_45 + 48));
                    free(*(void **)(value_43 + value_45 + 56));
                    value_39 = (int)ptr[0];
                    *(uint64 *)&wide_1 = 0;
                    *(uint64 *)(value_43 + value_45 + 64) = 0;
                    *(uint128 *)(value_43 + value_45 + 48) = 0u;
                } else {
                LABEL_142:
                    value_41 = 88 * value_40;
                    value_42 = value_39++;
                    value_42 *= 88;
                    wide_17 = *(uint128 *)(*(uint64 *)vector_2.m256_f32 + value_41 + 16);
                    wide_1 = *(uint128 *)(*(uint64 *)vector_2.m256_f32 + value_41);
                    wide_19 = *(uint128 *)(*(uint64 *)vector_2.m256_f32 + value_41 + 48);
                    wide_18 = *(uint128 *)(*(uint64 *)vector_2.m256_f32 + value_41 + 32);
                    wide_20 = *(uint128 *)(*(uint64 *)vector_2.m256_f32 + value_41 + 72);
                    *(uint128 *)(*(uint64 *)vector_2.m256_f32 + value_42 + 56) = *(uint128 *)(*(uint64 *)vector_2.m256_f32 + value_41 + 56);
                    *(uint128 *)(value_43 + value_42 + 72) = wide_20;
                    *(uint128 *)(value_43 + value_42 + 32) = wide_18;
                    *(uint128 *)(value_43 + value_42 + 48) = wide_19;
                    AT(uint128, value_43, value_42) = wide_1;
                    *(uint128 *)(value_43 + value_42 + 16) = wide_17;
                }
                amount_2 = vector_2.m256_f32[2];
                value_40 = value_44;
            } while (value_44 < LOW_INT32(vector_2.m256_f32[2]));
        }
    }
    LOW32(vector_2.m256_f32[2]) = value_39;
    pointer_13 = malloc(8LL * value_39 + 8);
    pointer_14 = pointer_13;
    if (value_39 <= 0)
        goto LABEL_213;
    base = pointer_13;
    value_59 = 0;
    value_60 = 0;
    LOW32(value_174) = 0;
    LOW32(value_175) = 0;
    stream = 0;
    do {
        value_62 = *(uint64 *)vector_2.m256_f32;
        text_25 = *(char **)(*(uint64 *)vector_2.m256_f32 + value_59);
        ptr[0] = (void *)(*(uint64 *)vector_2.m256_f32 + value_59);
        if ((uint32)is_mod_file(text_25)) {
            text_26 = strrchr(text_25, 47);
            mod_2 = *(void **)(value_62 + value_59 + 80);
            text_27 = text_26 + 1;
            if (!mod_2)
                mod_2 = text_26 + 1;
            if ((uint32)is_pc_only((int64)(text_26 + 1))) {
                say_for(mod_2, "%s is not needed here and not used", text_27);
                pointer_15 = (char **)ptr[0];
                *(uint32 *)(value_62 + value_59 + 36) = 3;
            } else {
                value_63 = open(*(char **)(value_62 + value_59 + 8), 0);
                if (value_63 >= 0 &&
                    (fd[0] = value_63, s2 = (char *)read(value_63, mods_dll_head, 0x10000u), close(fd[0]), (int64)s2 >= 64) &&
                    mods_dll_head[0] == 23117 && (uint64)s2 >= (uint32)int_6c5a0c && (uint64)&s2[-int_6c5a0c] >= 0x54 &&
                    *(uint32 *)((char *)mods_dll_head + (uint32)int_6c5a0c) == 17744 &&
                    (value_67 = *(uint32 *)((char *)&mods_dll_head[40] + (uint32)int_6c5a0c), value_67 <= 0xFFFFEFFF) &&
                    (value_68 = (value_67 + 4095) & 0xFFFFF000) != 0) {
                    value_69 = *(uint64 *)(value_62 + value_59 + 80);
                    pointer_15 = (char **)ptr[0];
                    if (value_69) {
                        text_29 = *(char **)ptr[0];
                        ++AT(uint32, value_69, 660);
                        if (g_code_count != 32) {
                            snprintf((char *)&g_code + 100 * g_code_count, 0x60u, "%s", text_29);
                            value_70 = 100LL * g_code_count++;
                            pointer_15 = (char **)ptr[0];
                            *(uint32 *)((char *)&g_code + value_70 + 96) = 724452315 * ((uint64)(value_69 - (uint64)g_mods) >> 3);
                        }
                    }
                    *(uint32 *)(value_62 + value_59 + 36) = 2 * (value_68 >= 0xC00001);
                    if (value_68 <= 0xC00000)
                        *(uint64 *)&vector_3.m256_f32[2] += value_68;
                    ++LOW32(vector_3.m256_f32[4]);
                } else {
                    say_for(mod_2, "%s is not a 64-bit Windows mod", *(char **)(value_62 + value_59 + 8));
                    mod_3 = *(void **)(value_62 + value_59 + 80);
                    if (mod_3)
                        mod_set(mod_3, 3, "%s is not a 64-bit Windows mod, or not copied completely", text_27);
                    *(uint32 *)(value_62 + value_59 + 36) = 3;
                    ++LOW32(vector_3.m256_f32[7]);
                    pointer_15 = (char **)ptr[0];
                }
            }
        } else if (*(uint64 *)(value_62 + value_59 + 48) || *(uint32 *)(value_62 + value_59 + 72) ||
                   (value_64 = strlen(text_25), value_64 >= 4) &&
                       ((text_28 = &text_25[value_64], value_66 = value_64, *(uint64 *)fd = text_28 - 4,
                         !strcasecmp(text_28 - 4, ".png")) ||
                        !strcasecmp(*(char **)fd, ".jpg") || value_66 != 4 && !strcasecmp(text_28 - 5, ".jpeg")) ||
                   !base || *(uint64 *)(value_62 + value_59 + 16) >= 0x100001u) {
            pointer_15 = (char **)ptr[0];
            *(uint32 *)(value_62 + value_59 + 36) = 1;
        } else {
            pointer_15 = (char **)ptr[0];
            value_65 = (int)value_175;
            LOW32(value_175) = value_175 + 1;
            *((void **)base + value_65) = ptr[0];
        }
        if ((uint32)is_mod_file(*pointer_15) && !*(uint32 *)(value_62 + value_59 + 36)) {
            pointer_16 = (FILE *)((char *)stream + *(uint64 *)(value_62 + value_59 + 16));
            LOW32(value_174) = value_174 + 1;
            stream = pointer_16;
        }
        value_61 = LOW32(vector_2.m256_f32[2]);
        ++value_60;
        value_59 += 88;
    } while (value_60 < LOW_INT32(vector_2.m256_f32[2]));
    value_71 = value_175;
    if ((uint32)value_175) {
        pointer_14 = base;
        qsort(base, (int)value_175, 8u, by_size);
        value_72 = value_174;
        pointer_17 = stream;
        if (value_71 > 0) {
            for (k = 0; k != value_71; ++k) {
                value_73 = pointer_14[k];
                if (value_72 == 192 || (uint64)pointer_17 + AT(uint64, value_73, 16) >= 0x1000001) {
                    AT(uint32, value_73, 36) = 1;
                } else {
                    ++value_72;
                    pointer_17 = (FILE *)((char *)pointer_17 + AT(uint64, value_73, 16));
                }
            }
        }
    LABEL_213:
        value_61 = LOW32(vector_2.m256_f32[2]);
        goto LABEL_215;
    }
    pointer_14 = base;
LABEL_215:
    free(pointer_14);
    if (value_61 <= 0)
        goto LABEL_265;
    value_74 = 40;
    for (m = 0; m < value_61; ++m) {
        value_75 = *(uint64 *)vector_2.m256_f32;
        if ((uint32)is_mod_file(*(char **)(*(uint64 *)vector_2.m256_f32 + value_74 - 40)) && *(uint32 *)(value_75 + value_74 - 4) != 3) {
            file_says_2 = file_says(*(char **)(value_75 + value_74 - 32), "createTexture");
            file_says_3 = 1;
            if (!file_says_2)
                file_says_3 = (uint32)file_says(*(char **)(value_75 + value_74 - 32), "vise.ui.draw_image") != 0;
            AT(uint32, value_75, value_74) = file_says_3;
            DWORD1(wide_26) |= file_says_3;
            value_61 = LOW32(vector_2.m256_f32[2]);
        }
        value_74 += 88;
    }
    if (value_61 <= 0)
        goto LABEL_265;
    pointer_18 = 0;
    do {
        text_30 = (char *)(88LL * (uint64)pointer_18);
        text_31 = *(char **)vector_2.m256_f32;
        stream = pointer_18;
        value_130 = *(uint32 *)(*(uint64 *)vector_2.m256_f32 + 88LL * (uint64)pointer_18 + 36) == 0;
        text_32 = *(char **)(*(uint64 *)vector_2.m256_f32 + 88LL * (uint64)pointer_18);
        *(uint64 *)fd = 88LL * (uint64)pointer_18;
        s2 = *(char **)vector_2.m256_f32;
        if (!value_130)
            goto LABEL_242;
        ptr[0] = (void *)&text_30[*(uint64 *)vector_2.m256_f32];
        value_76 = strlen(text_32);
        value_77 = *(uint64 *)&text_30[*(uint64 *)vector_2.m256_f32 + 16];
        value_78 = *(uint64 *)&vector_2.m256_f32[6];
        value_174 = value_76;
        base = (void *)(uint32)value_76;
        value_173 = value_77;
        value_175 = (uint32)value_76 + value_77 + 16;
        value_79 = *(uint64 *)&vector_2.m256_f32[6] + value_175;
        if ((uint64)(*(uint64 *)&vector_2.m256_f32[6] + value_175) > 0xC000000)
            goto LABEL_237;
        if (value_79 <= *(uint64 *)vector_3.m256_f32) {
            text_34 = *(char **)&vector_2.m256_f32[4];
        } else {
            value_80 = (3 * value_79) >> 1;
            text_33 = (char *)realloc(*(void **)&vector_2.m256_f32[4], value_80);
            if (!text_33)
                goto LABEL_237;
            *(uint64 *)&vector_2.m256_f32[4] = text_33;
            *(uint64 *)vector_3.m256_f32 = value_80;
            text_34 = text_33;
            value_78 = *(uint64 *)&vector_2.m256_f32[6];
        }
        value_81 = open(*(char **)&text_30[(uint64)text_31 + 8], 0);
        if (value_81 >= 0) {
            value_82 = value_81;
            text_35 = &text_34[value_78];
            value_83 = 0;
            value_84 = *(uint64 *)&text_30[(uint64)text_31 + 16];
            text_36 = (char *)base + (uint64)text_35 + 16;
            value_174 = (uint32)value_174 | 0x80000000;
            while (value_84 > value_83) {
                value_85 = pread(value_82, &text_36[value_83], value_84 - value_83, value_83);
                value_83 += value_85;
                if (value_85 <= 0) {
                    close(value_82);
                    text_30 = *(char **)fd;
                    text_31 = s2;
                    goto LABEL_237;
                }
            }
            close(value_82);
            text_42 = s2;
            pointer_19 = (void **)ptr[0];
            pointer_23 = base;
            *(uint32 *)text_35 = value_174;
            *((uint32 *)text_35 + 1) = value_173;
            *((uint64 *)text_35 + 1) = *(uint64 *)&text_42[*(uint64 *)fd + 24];
            memcpy(text_35 + 16, *pointer_19, pointer_23);
            *(uint64 *)&vector_2.m256_f32[6] += value_175;
            pointer_20 = &vector_3.m256_f32[5];
            goto LABEL_241;
        }
    LABEL_237:
        say_for(*(void **)&text_30[(uint64)text_31 + 80], "%s cannot be read: left out", *(char **)&text_30[(uint64)text_31 + 8]);
        text_37 = text_31;
        mod_4 = *(void **)&text_30[(uint64)text_31 + 80];
        pointer_19 = (void **)ptr[0];
        if (mod_4 && (uint32)is_mod_file(*(char **)ptr[0]))
            mod_set(mod_4, 3, "%s cannot be read, or there is no memory for it", *(char **)&text_30[(uint64)text_37 + 8]);
        *(uint32 *)&text_30[(uint64)text_37 + 36] = 3;
        pointer_20 = &vector_3.m256_f32[7];
    LABEL_241:
        ++*(uint32 *)pointer_20;
        text_32 = (char *)*pointer_19;
    LABEL_242:
        ptr[0] = (void *)text_32;
        value_86 = strlen(text_32);
        if (value_86 >= 4) {
            value_87 = value_86;
            text_38 = (char *)ptr[0] + value_86;
            text_39 = (char *)ptr[0] + value_86 - 4;
            if (!strcasecmp(text_39, ".png") || !strcasecmp(text_39, ".jpg") || value_87 != 4 && !strcasecmp(text_38 - 5, ".jpeg")) {
                if (LOW_INT32(vector_2.m256_f32[2]) <= 0)
                    goto LABEL_255;
                value_88 = *(uint64 *)vector_2.m256_f32;
                value_89 = 88LL * LOW32(vector_2.m256_f32[2]);
                value_90 = 0;
                while (1) {
                    text_40 = *(char **)(value_88 + value_90);
                    if ((uint32)is_mod_file(text_40)) {
                        if (*(uint32 *)(value_88 + value_90 + 36) != 3) {
                            text_41 = strrchr(text_40, 46);
                            value_91 = text_41 - text_40;
                            if (!strncasecmp((char *)ptr[0], text_40, text_41 - text_40) && *((uint8 *)ptr[0] + value_91) == 47)
                                break;
                        }
                    }
                    value_90 += 88;
                    if (value_89 == value_90)
                        goto LABEL_255;
                }
                if (*(uint32 *)(value_88 + value_90 + 40)) {
                LABEL_255:
                    pointer_21 = (void **)*((uint64 *)&wide_26 + 1);
                    if (*((uint64 *)&wide_26 + 1) ||
                        (pointer_21 = (void **)calloc(0x4000u, 0x18u), (*((uint64 *)&wide_26 + 1) = pointer_21) != 0)) {
                        if (LOW_INT32(vector_4.m256_f32[0]) <= 0x3FFFLL) {
                            value_92 = 3LL * LOW_INT32(vector_4.m256_f32[0]);
                            ++LOW32(vector_4.m256_f32[0]);
                            pointer_22 = *(void **)&s2[*(uint64 *)fd + 8];
                            pointer_21[value_92] = ptr[0];
                            pointer_21[value_92 + 1] = pointer_22;
                            pointer_21[value_92 + 2] = 0;
                        }
                    }
                }
            }
        }
        pointer_18 = (FILE *)((char *)stream + 1);
    } while ((int64)stream + 1 < LOW_INT32(vector_2.m256_f32[2]));
    if (LOW_INT32(vector_2.m256_f32[2]) <= 0) {
    LABEL_265:
        disk_clear();
        goto LABEL_266;
    }
    value_93 = 0;
    value_94 = 0;
    value_95 = 0;
    do {
        if ((uint32)(*(uint32 *)(*(uint64 *)vector_2.m256_f32 + value_93 + 36) - 1) <= 1) {
            ++value_94;
            value_95 += strlen(*(char **)(*(uint64 *)vector_2.m256_f32 + value_93)) + 1;
        }
        value_93 += 88;
    } while (88LL * LOW32(vector_2.m256_f32[2]) != value_93);
    disk_clear();
    if (value_94) {
        disk_clear();
        if (value_95 <= 0x800000 && value_94 <= 0x10000) {
            fd[0] = value_94;
            value_103 = value_95 + 40 * value_94 + 16;
            ptr[0] = (void *)(5LL * value_94);
            pointer_29 = calloc(1u, value_95 + 40LL * value_94 + 16);
            g_disk = pointer_29;
            pointer_30 = calloc(value_94, 0x28u);
            *(&g_disk + 2) = pointer_30;
            if (pointer_29 && pointer_30) {
                s2 = (char *)pointer_30;
                value_104 = fd[0];
                *((uint32 *)&g_disk + 2) = value_103;
                *(uint64 *)pointer_29 = 0x14B534456LL;
                value_105 = LOW32(vector_2.m256_f32[2]);
                pointer_29[2] = value_104;
                pointer_29[3] = value_95;
                *((uint32 *)&g_disk + 3) = value_104;
                if (value_105 > 0) {
                    value_106 = 0;
                    value_107 = 48;
                    value_108 = 0;
                    pointer_31 = 0;
                    base = &pointer_29[2 * (int64)ptr[0] + 4];
                    value_174 = (uint64)(pointer_29 + 4);
                    do {
                        value_109 = *(uint64 *)vector_2.m256_f32;
                        value_110 = *(uint32 *)(*(uint64 *)vector_2.m256_f32 + value_107 - 12);
                        if ((uint32)(value_110 - 1) <= 1) {
                            wide_21 = *(uint128 *)(*(uint64 *)vector_2.m256_f32 + value_107 - 32);
                            ptr[0] = pointer_31;
                            value_111 = 40LL * value_108;
                            value_112 = (value_110 == 2) + 4 * (*(uint32 *)(*(uint64 *)vector_2.m256_f32 + value_107 - 4) != 0);
                            value_113 = value_174;
                            LOW32(stream) = value_108 + 1;
                            AT(uint128, value_174, value_111) = wide_21;
                            *(uint64 *)(value_113 + value_111 + 16) = 0;
                            *(uint32 *)(value_113 + value_111 + 24) = 0;
                            *(uint32 *)(value_113 + value_111 + 28) = (uint32)pointer_31;
                            *(uint64 *)(value_113 + value_111 + 32) = value_112;
                            text_44 = strdup(*(char **)(value_109 + value_107 - 40));
                            text_45 = s2;
                            *(uint64 *)&s2[value_111] = text_44;
                            *(uint64 *)&text_45[value_111 + 32] = *(uint64 *)(value_109 + value_107 + 16);
                            *(uint128 *)&text_45[value_111 + 16] = AT(uint128, value_109, value_107);
                            *(uint64 *)&wide_1 = 0;
                            *(uint64 *)(value_109 + value_107 + 16) = 0;
                            text_46 = (char *)base + LOW32(ptr[0]);
                            AT(uint128, value_109, value_107) = 0u;
                            value_114 = strlen(*(char **)(value_109 + value_107 - 48));
                            value_104 = fd[0];
                            memcpy(text_46, *(void **)(value_109 + value_107 - 48), value_114 + 1);
                            value_108 = (uint32)stream;
                            pointer_31 = (void *)(LOW32(ptr[0]) + (uint32)strlen(*(char **)(value_109 + value_107 - 48)) + 1);
                            value_105 = LOW32(vector_2.m256_f32[2]);
                        }
                        ++value_106;
                        value_107 += 88;
                    } while (value_106 < value_105);
                }
                LOW32(vector_3.m256_f32[6]) = value_104;
                goto LABEL_266;
            }
            disk_clear();
            value_94 = fd[0];
        }
        say("mods: no memory for the index of %u files\n", value_94);
        LOW32(vector_3.m256_f32[7]) += value_94;
    }
LABEL_266:
    value_96 = int_6a0748;
    if (int_6a0748 > 0) {
        text_43 = s1;
        value_97 = 0;
        do {
            value_98 = *((uint32 *)text_43 + 74);
            if (value_98 != 1 && value_98 != 4 && !*((uint32 *)text_43 + 76) && text_43[200]) {
                *((uint32 *)text_43 + 76) = 1;
                mod_set(text_43 - 352, 3, "%s lies one folder too deep: move it and its folder out of here, up into asi or dll",
                        text_43 + 200);
                say_for(text_43 - 352, "%s", text_43);
                value_96 = int_6a0748;
            }
            ++value_97;
            text_43 += 664;
        } while (value_97 < value_96);
    }
    switches_complete();
    state_write();
    pointer_24 = 0;
    *(float *)&value_175 = vector_3.m256_f32[4];
    if (!LOW32(vector_3.m256_f32[4]))
        goto LABEL_358;
    if (!DWORD1(wide_26)) {
        unlink("/data/leonida/mods/thirdparty/.goodloader/pictures.pak");
        goto LABEL_358;
    }
    if (!LOW32(vector_4.m256_f32[0])) {
        unlink("/data/leonida/mods/thirdparty/.goodloader/pictures.pak");
        pointer_25 = 0;
        goto LABEL_355;
    }
    pointer_25 = calloc(LOW_INT32(vector_4.m256_f32[0]), 0x28u);
    unlink("/data/leonida/mods/thirdparty/.goodloader/pictures.pak");
    if (!pointer_25) {
        pointer_25 = 0;
        goto LABEL_355;
    }
    if (LOW_INT32(vector_4.m256_f32[0]) <= 0) {
    LABEL_355:
        *(uint64 *)&wide_1 = 0x14B415056LL;
        *(uint128 *)buffer_4 = block_cff80;
        goto LABEL_356;
    }
    value_99 = 0;
    value_100 = 0;
    pointer_43 = pointer_25;
    do {
        *(uint64 *)buffer_1 = 0;
        whole = read_whole(*(char **)(*((uint64 *)&wide_26 + 1) + value_99 + 8), (uint64 *)buffer_1);
        if (whole) {
            value_101 = *((uint64 *)&wide_26 + 1);
            *(uint64 *)&buffer_4[16] = 0;
            DWORD1(wide_25) = 0;
            value_165 = 0;
            text_65 = whole;
            text_63 = whole;
            text_66 = &whole[*(int *)buffer_1];
            text_64 = text_66;
            pointer_26 = (int64 *)calloc(1u, 0x4888u);
            if (pointer_26) {
                pointer_27 = pointer_26;
                *pointer_26 = (int64)buffer_4;
                value_102 = stbi__decode_jpeg_header(pointer_26, 2u);
                pointer_28 = (uint64 *)*pointer_27;
                if (value_102) {
                    *(uint128 *)ptr = *pointer_28;
                    free(pointer_27);
                    *(void **)&wide_1 = ptr[0];
                LABEL_281:
                    *(uint64 *)(value_101 + value_99 + 16) = wide_1;
                    goto LABEL_282;
                }
                wide_1 = *((uint128 *)pointer_28 + 13);
                *((uint128 *)pointer_28 + 12) = wide_1;
                free(pointer_27);
            }
            *(uint64 *)buffer_3[0].m256_f32 = buffer_4;
            if ((uint32)stbi__parse_png_file(buffer_3, 2, 0, *(double *)&wide_1)) {
                *(uint64 *)&wide_1 = **(uint64 **)buffer_3[0].m256_f32;
                goto LABEL_281;
            }
            wide_1 = *(uint128 *)(*(uint64 *)buffer_3[0].m256_f32 + 208LL);
            *(uint128 *)(*(uint64 *)buffer_3[0].m256_f32 + 192LL) = wide_1;
        }
    LABEL_282:
        free(whole);
        amount_3 = vector_4.m256_f32[0];
        ++value_100;
        value_99 += 24;
    } while (value_100 < LOW_INT32(vector_4.m256_f32[0]));
    if (LOW_INT32(vector_4.m256_f32[0]) <= 0)
        goto LABEL_354;
    value_115 = 0;
    value_116 = 0;
    value_117 = 0;
    mod_5 = 0;
    do {
        pointer_32 = (uint64 *)*((uint64 *)&wide_26 + 1);
        text_47 = (char *)(3 * value_117);
        value_174 = value_117;
        if (!value_116) {
            text_48 = *(char **)(*((uint64 *)&wide_26 + 1) + 24 * value_117);
            ptr[0] = *((void **)&wide_26 + 1);
            text_49 = strrchr(text_48, 47);
            pointer_32 = ptr[0];
            *(uint64 *)fd = text_48;
            s1 = (char *)(3 * value_117);
            LOW32(base) = 1;
            LOW32(value_173) = 0;
            LOW32(s2) = 0;
            pointer_33 = (FILE *)(text_49 - text_48);
            if (!text_49)
                pointer_33 = 0;
            value_118 = LOW32(amount_3) - value_117;
            value_116 = 0;
            stream = pointer_33;
            pointer_42 = (char **)((char *)ptr[0] + 24 * value_117 + 20);
            do {
                text_50 = (char *)pointer_32[3 * value_117];
                text_51 = strrchr(text_50, 47);
                pointer_34 = (FILE *)(text_51 - text_50);
                if (!text_51)
                    pointer_34 = 0;
                if (pointer_34 != stream || strncmp(text_50, *(char **)fd, stream)) {
                    pointer_32 = ptr[0];
                    goto LABEL_332;
                }
                value_119 = strlen(text_50);
                if (value_119 >= 4 && !strcasecmp(&text_50[value_119 - 4], ".png")) {
                    LOW32(value_120) = 0;
                    pointer_32 = ptr[0];
                    if ((uint32)base)
                        value_121 = *((uint32 *)ptr[0] + 6 * value_117 + 5) == *(uint32 *)pointer_42;
                    else
                        value_121 = 0;
                    value_122 = (int)s2;
                    if ((int)s2 > 0) {
                        value_120 = 0;
                        while (*(uint32 *)&buffer_4[4 * value_120] != *((uint32 *)ptr[0] + 6 * value_117 + 4)) {
                            if ((uint32)s2 == ++value_120) {
                                value_122 = (int)s2;
                                LOW32(value_120) = (uint32)s2;
                                goto LABEL_327;
                            }
                        }
                        value_122 = (int)s2;
                    }
                LABEL_327:
                    LOW32(value_173) = value_173 + 1;
                    LOW32(base) = value_121;
                    if (value_122 <= 63 && (uint32)value_120 == value_122) {
                        value_123 = *((uint32 *)ptr[0] + 6 * value_117 + 4);
                        LOW32(s2) = value_122 + 1;
                        *(uint32 *)&buffer_4[4 * value_122] = value_123;
                    }
                } else {
                    pointer_32 = ptr[0];
                }
                ++value_117;
                ++value_116;
            } while (value_116 != value_118);
            value_116 = value_118;
        LABEL_332:
            text_47 = s1;
            value_115 = (uint32)base != 0 && (int)value_173 >= 60 && (int)s2 >= 5;
        }
        *(uint64 *)&wide_1 = 0;
        *(uint64 *)buffer_3[0].m256_f32 = 0;
        memset(buffer_4, 0, 24);
        whole_2 = read_whole((char *)pointer_32[(uint64)text_47 + 1], (uint64 *)buffer_3);
        if (!whole_2)
            goto LABEL_304;
        *((uint64 *)&whole_3 + 1) = *(uint64 *)buffer_3[0].m256_f32;
        value_124 = 64;
        *(uint64 *)&whole_3 = whole_2;
        if (!value_115)
            value_124 = 256;
        if ((uint32)img_encode(whole_3, value_124, buffer_4, 0.0)) {
        LABEL_304:
            say("mods: picture empty or broken: %s\n", *(char **)(*((uint64 *)&wide_26 + 1) + 8LL * (uint64)text_47));
            goto LABEL_305;
        }
        pointer_35 = pointer_43;
        value_125 = 47;
        text_52 = *(char **)(*((uint64 *)&wide_26 + 1) + 8LL * (uint64)text_47);
        value_126 = 0xCBF29CE484222325LL;
        while (1) {
            value_131 = 47;
            if (*text_52 == 92)
                goto LABEL_338;
            if (!*text_52)
                break;
            value_131 = *text_52;
        LABEL_338:
            value_127 = value_131;
            value_49 = (uint8)(value_131 - 65) < 0x1Au;
            value_128 = value_131 | 0x20;
            value_129 = value_125;
            if (!value_49)
                value_128 = value_127;
            value_130 = ((uint8)value_125 ^ 0x2F | value_128 ^ 0x2F) == 0;
            if ((uint8)value_125 ^ 0x2F | value_128 ^ 0x2F)
                value_129 = value_128;
            value_125 = value_129;
            if (!value_130)
                value_126 = 0x100000001B3LL * (value_126 ^ value_128);
            ++text_52;
        }
        value_132 = *(uint32 *)&buffer_4[8];
        value_133 = *(uint32 *)&buffer_4[4];
        value_134 = *(uint64 *)&buffer_4[16];
        value_135 = 5LL * (int)mod_5;
        value_136 = (uint32)((uint32)mod_5 + 1);
        *((uint64 *)pointer_43 + value_135) = value_126;
        pointer_35[2 * value_135 + 2] = 0;
        pointer_35[2 * value_135 + 3] = value_132;
        value_137 = value_174;
        mod_5 = (void *)value_136;
        pointer_35[2 * value_135 + 4] = *(uint32 *)buffer_4;
        pointer_35[2 * value_135 + 5] = value_133;
        *(uint64 *)&pointer_35[2 * value_135 + 6] = value_134;
        pointer_35[2 * value_135 + 8] = value_137;
    LABEL_305:
        --value_116;
        free(whole_2);
        amount_3 = vector_4.m256_f32[0];
        value_117 = value_174 + 1;
    } while ((int64)(value_174 + 1) < LOW_INT32(vector_4.m256_f32[0]));
    pointer_24 = mod_5;
    if (!(uint32)mod_5) {
    LABEL_354:
        pointer_25 = pointer_43;
        goto LABEL_355;
    }
    pointer_25 = pointer_43;
    qsort(pointer_43, (int)mod_5, 0x28u, by_hash);
    value_138 = 0;
    *(uint64 *)buffer_4 = 0x14B415056LL;
    *(uint32 *)&buffer_4[8] = (uint32)pointer_24;
    *(uint32 *)&buffer_4[12] = 0;
    value_139 = open("/data/leonida/mods/thirdparty/.goodloader/pictures.pak", 1537, 438);
    value_140 = value_139;
    if (value_139 < 0) {
        if ((int)pointer_24 <= 0)
            goto LABEL_356;
    } else {
        value_138 = write(value_139, buffer_4, 0x10u) == 16;
        if ((int)pointer_24 <= 0) {
        LABEL_431:
            close(value_140);
            if (!value_138) {
                unlink("/data/leonida/mods/thirdparty/.goodloader/pictures.pak");
                goto LABEL_356;
            }
            goto LABEL_357;
        }
    }
    LOW32(ptr[0]) = value_140;
    value_159 = (uint32)pointer_24;
    value_160 = 24 * (uint32)pointer_24 + 16;
    value_161 = value_159;
    do {
        pointer_25[2] = value_160;
        if (value_138)
            value_162 = write((int)ptr[0], pointer_25, 0x18u) == 24;
        else
            value_162 = 0;
        value_160 += pointer_25[3];
        pointer_25 += 10;
        value_138 = value_162;
        --value_161;
    } while (value_161);
    pointer_24 = mod_5;
    value_140 = (int)ptr[0];
    pointer_40 = (uint32 *)((char *)pointer_43 + 12);
    do {
        if (value_138)
            value_163 = write(value_140, *(void **)(pointer_40 + 3), *pointer_40) == *pointer_40;
        else
            value_163 = 0;
        value_138 = value_163;
        free(*(void **)(pointer_40 + 3));
        pointer_40 += 10;
        --value_159;
    } while (value_159);
    if (value_140 >= 0) {
        pointer_25 = pointer_43;
        goto LABEL_431;
    }
    pointer_25 = pointer_43;
    if (!value_138)
    LABEL_356:
        pointer_24 = 0;
LABEL_357:
    free(pointer_25);
LABEL_358:
    value_141 = int_6a0748;
    buffer_1[0] = 0;
    amount_4 = vector_4.m256_f32[1];
    *(float *)&value_173 = vector_4.m256_f32[1];
    if (int_6a0748 > 0) {
        mod_5 = pointer_24;
        current_g_mods = g_mods;
        value_142 = 0;
        value_143 = 0;
        do {
            if (*((uint32 *)current_g_mods + 164) && !*((uint32 *)current_g_mods + 162) &&
                value_143 + strlen(current_g_mods) + 3 <= 0x3FF) {
                text_53 = ", ";
                if (!value_143)
                    text_53 = (char *)&data_d2228;
                value_144 = snprintf(&buffer_1[value_143], 1024 - value_143, "%s%s", text_53, current_g_mods);
                value_141 = int_6a0748;
                value_143 += value_144;
            }
            ++value_142;
            current_g_mods += 664;
        } while (value_142 < value_141);
        amount_4 = vector_4.m256_f32[1];
        LOW32(pointer_24) = (uint32)mod_5;
    }
    say("mods: %d files of code (%s), %d files in memory (%zu KB) and %d on the disk, %d left out, %d pictures, %d models, %llu KB of "
        "code\n",
        value_175, buffer_1, LOW32(vector_3.m256_f32[5]), *(uint64 *)&vector_2.m256_f32[6] >> 10, LOW32(vector_3.m256_f32[6]),
        LOW32(vector_3.m256_f32[7]), (uint32)pointer_24, LOW32(amount_4), *(uint64 *)&vector_3.m256_f32[2] >> 10);
    g_models_in = LOW32(vector_4.m256_f32[1]);
    if (LOW32(vector_4.m256_f32[1])) {
        value_145 = value_172;
        if ((int)((int64 (*)())box_each)(value_172, "/app0", buffer_3, box_folder, *(double *)&wide_1) > 0 &&
            LOW8(buffer_3[0].m256_f32[0])) {
            buffer_2[strlen((char *)buffer_3)] = 0;
            if (!LOW8(buffer_3[0].m256_f32[0]))
                goto LABEL_372;
        LABEL_374:
            snprintf(buffer_4, 0x514u, "%s/data/leonida/mods/thirdparty", (char *)buffer_3);
            if (stat(buffer_4, &buf) || (WORD4(buf) & 0xF000) != 0x4000) {
                *(uint64 *)&buf = "fstype";
                *((uint64 *)&buf + 1) = 7;
                text_67 = "nullfs";
                value_166 = 7;
                text_68 = "from";
                value_167 = 5;
                text_69 = "/data/leonida/mods/thirdparty";
                value_168 = 30;
                text_70 = "fspath";
                value_169 = 7;
                value_147 = strlen(buffer_4);
                pointer_41 = buffer_4;
                value_170 = value_147 + 1;
                value_148 = strlen((char *)buffer_3);
                text_54 = strchr(&buffer_4[value_148 + 1], 47);
                if (text_54) {
                    text_55 = text_54;
                    do {
                        *text_55 = 0;
                        mkdir(buffer_4, 0x1FFu);
                        *text_55 = 47;
                        text_55 = strchr(text_55 + 1, 47);
                    } while (text_55);
                }
                if (mkdir(buffer_4, 0x1FFu) || (uint32)nmount(&buf, 6, 1)) {
                    LOW32(ptr[0]) = *__error();
                    for (n = strlen((char *)buffer_3); strlen(buffer_4) > n; *strrchr(buffer_4, 47) = 0) {
                        if (rmdir(buffer_4))
                            break;
                    }
                    value_146 = 3;
                    *__error() = (int)ptr[0];
                } else {
                    value_146 = 2;
                }
            } else {
                value_146 = (((uint32)box_ours(buffer_4) | 0x200000000uLL) - 1) >> 32;
            }
        } else {
            ((int64 (*)())box_each)(value_145, &data_d2228, buffer_3, box_folder, *(double *)&wide_1);
            if (LOW8(buffer_3[0].m256_f32[0]))
                goto LABEL_374;
        LABEL_372:
            value_146 = 0;
        }
        say("the mods' folder in the game's sandbox: %s", (char *)&data_dd200 + *((int *)&data_dd200 + value_146));
        if (value_146 == 3) {
            pointer_36 = __error();
            say(" (errno %d)", *pointer_36);
            say("\n");
        } else {
            say("\n");
            if (value_146 == 2)
                g_data_shown = 2;
        }
    }
    free(g_from_folder_0);
    current_g_homes_0 = g_homes_0;
    ((long (*)())__SET_PAIR__)(g_from_folder_1, g_from_folder_0, *(uint128 *)&vector_2.m256_f32[4]);
    *(uint64 *)&vector_2.m256_f32[4] = 0;
    g_from_folder_2 = *(uint64 *)&vector_3.m256_f32[2];
    if (g_homes_1) {
        value_149 = g_homes_1 - 1;
        pointer_37 = (void **)((char *)g_homes_0 + 16 * g_homes_1 - 8);
        value_150 = g_homes_1 - 1LL;
        do {
            free(*(pointer_37 - 1));
            free(*pointer_37);
            --value_150;
            pointer_37 -= 2;
            value_130 = value_149 == 0;
            value_149 = value_150;
        } while (!value_130);
        g_homes_1 = 0;
    }
    free(current_g_homes_0);
    pointer_38 = (FILE *)LOW_INT32(vector_2.m256_f32[2]);
    g_homes_0 = malloc(16LL * LOW_INT32(vector_2.m256_f32[2]) + 16);
    base = g_homes_0;
    if (g_homes_0) {
        value_174 = 0;
        value_151 = (int)pointer_38 <= 0;
        if ((int)pointer_38 <= 0)
            pointer_38 = 0;
        stream = pointer_38;
        if (!value_151) {
            pointer_39 = 0;
            *(uint64 *)fd = *(uint64 *)vector_2.m256_f32;
            while (1) {
                if (mod_roots_4 <= 0)
                    goto LABEL_400;
                text_58 = (char *)(88LL * (uint64)pointer_39);
                ptr[0] = pointer_39;
                value_152 = 0;
                value_153 = 0;
                text_59 = *(char **)&text_58[*(uint64 *)fd + 8];
                s2 = text_58;
                do {
                    value_155 = strlen(buffer_5[value_152]);
                    if (!strncmp(text_59, buffer_5[value_152], value_155))
                        value_154 = text_59[value_155] == 47;
                    else
                        LOW8(value_154) = 0;
                    ++value_152;
                    value_153 |= value_154;
                } while (mod_roots_3 != value_152);
                if (!value_153)
                    break;
                text_60 = strdup(*(char **)&s2[*(uint64 *)fd]);
                text_61 = strdup(text_59);
                pointer_39 = (FILE *)ptr[0];
                text_57 = text_60;
                text_56 = text_61;
                if (text_60 && text_61) {
                    text_62 = (char *)base;
                    value_156 = value_174 + 1;
                    value_157 = 16LL * (int)value_174;
                    g_homes_1 = value_174 + 1;
                    *(uint64 *)((char *)base + value_157) = text_60;
                    *(uint64 *)&text_62[value_157 + 8] = text_56;
                    value_174 = value_156;
                    goto LABEL_402;
                }
            LABEL_401:
                free(text_57);
                free(text_56);
            LABEL_402:
                pointer_39 = (FILE *)((char *)pointer_39 + 1);
                if (pointer_39 == stream)
                    goto LABEL_413;
            }
            pointer_39 = (FILE *)ptr[0];
        LABEL_400:
            text_56 = 0;
            text_57 = 0;
            goto LABEL_401;
        }
    }
LABEL_413:
    value_158 = value_175 + value_173;
    mods_free((int *)&vector_2);
    return value_158;
}

void install_lock() {
    int value_1;
    uint32 i;
    int *pointer_1;
    char *text_1;
    char *text;
    int *pointer_2;

    if (g_install_lock < 0) {
        mkdir("/data/leonida", 0x1FFu);
        mkdir("/data/leonida/run", 0x1FFu);
        value_1 = open("/data/leonida/run/install.lock", 514, 438);
        g_install_lock = value_1;
        if (value_1 < 0) {
            pointer_1 = __error();
            text_1 = strerror(*pointer_1);
            say("install lock: no file (%s), going on without it\n", text_1);
            return;
        }
        if (flock(value_1, 6)) {
            i = 0;
            if (*__error() == 35) {
                say("install lock: Leonida's loader is working in the game, waiting for it\n");
                kernel_rest();
                usleep(0x186A0u);
                if (!flock(g_install_lock, 6))
                    return;
                for (i = 100; *__error() == 35 && i < 0x4E20; i += 100) {
                    kernel_rest();
                    usleep(0x186A0u);
                    if (!flock(g_install_lock, 6))
                        return;
                }
            }
            if (*__error() == 35) {
                text = "still taken";
            } else {
                pointer_2 = __error();
                text = strerror(*pointer_2);
            }
            say("install lock: %s after %d ms, going on\n", text, i);
            if (g_install_lock >= 0)
                close(g_install_lock);
            g_install_lock = -1;
        }
    }
}

int64 gate_open(int64 arg_1, int64 arg_2) {
    int64 value_1, value_2, value_5, value_6, leonida_page_2, leonida_page_3;
    uint32 value_3, value_4, value_7;
    uint64 buffer_1[5];

    // Never set in the original either: leftovers of the registers.
    value_5 = 0;
    value_6 = 0;
    value_1 = AT(uint64, g_game, 656);
    value_2 = AT(uint64, g_game, 664);
    buffer_1[0] = 0;
    if ((uint32)mdbg_copyout(arg_1, value_1, buffer_1, 8)) {
        value_3 = getpid();
        if (g_own_known) {
            value_4 = value_3;
            if (kernel_get_ucred_authid(value_3) != g_own_authid) {
                kernel_set_ucred_authid(value_4, g_own_authid, value_5);
                kernel_set_ucred_caps(value_4, &g_own_caps, value_6);
            }
        }
    } else if (buffer_1[0] == value_2) {
        return (uint32)slot_put((uint32)arg_1, AT(uint64, g_game, 656), arg_2 + 1024);
    }
    leonida_page_2 = leonida_page((uint32)arg_1);
    value_7 = -1;
    if (leonida_page_2) {
        leonida_page_3 = leonida_page_2;
        say("gate: Leonida is in the script interpreter's table already, we go behind it\n");
        if (!(uint32)slot_put((uint32)arg_1, leonida_page_3 + 80, arg_2 + 1024))
            return (uint32) - ((uint32)slot_put((uint32)arg_1, leonida_page_3 + 72, arg_2 + 16) != 0);
    }
    return value_7;
}

int64 slot_holds(int64 arg_1, int64 arg_2, int64 arg_3) {
    int value_1;
    uint32 value_2, value_3;
    int64 value_4, value_5;
    uint64 buffer_1[4];

    // Never set in the original either: leftovers of the registers.
    value_4 = 0;
    value_5 = 0;
    buffer_1[0] = 0;
    value_1 = mdbg_copyout(arg_1, arg_2, buffer_1, 8);
    if (value_1) {
        value_2 = getpid();
        if (g_own_known) {
            value_3 = value_2;
            if (kernel_get_ucred_authid(value_2) != g_own_authid) {
                kernel_set_ucred_authid(value_3, g_own_authid, value_4);
                kernel_set_ucred_caps(value_3, &g_own_caps, value_5);
            }
        }
    }
    return (value_1 == 0) & (uint8)(buffer_1[0] == arg_3);
}

int64 leonida_page(int64 arg_1) {
    uint32 value_1, value_3, value_4;
    int64 value_2, value_5, value_6, result;
    uint64 value_7, value_10, value_11, value_12;
    int value_8, value_9;
    uint32 *mem_map_2;
    uint32 *pointer_1;
    uint64 buffer_1[2];
    uint64 buffer_2[4];

    // Never set in the original either: leftovers of the registers.
    value_5 = 0;
    value_6 = 0;
    value_1 = arg_1;
    value_2 = AT(uint64, g_game, 656);
    buffer_2[0] = 0;
    if ((uint32)mdbg_copyout(arg_1, value_2, buffer_2, 8)) {
    LABEL_2:
        value_3 = getpid();
        if (g_own_known) {
            value_4 = value_3;
            if (kernel_get_ucred_authid(value_3) != g_own_authid) {
                kernel_set_ucred_authid(value_4, g_own_authid, value_5);
                kernel_set_ucred_caps(value_4, &g_own_caps, value_6);
            }
        }
        return 0;
    }
    value_7 = buffer_2[0];
    if ((buffer_2[0] & 0x3FFF) != 0x100)
        return 0;
    buffer_1[0] = 0;
    mem_map_2 = mem_map((void *)(uint32)arg_1, buffer_1);
    value_8 = -1;
    if (mem_map_2 && buffer_1[0]) {
        value_9 = 7;
        value_10 = 1;
        value_11 = value_7;
        pointer_1 = mem_map_2 + 4;
        do {
            value_12 = *((uint64 *)pointer_1 - 1);
            if (value_12 <= value_11) {
                value_12 = value_11;
            } else {
                if (*((uint64 *)pointer_1 - 2) > value_11)
                    goto LABEL_17;
                value_9 &= *pointer_1;
            }
            if (value_10 >= buffer_1[0])
                break;
            pointer_1 += 6;
            ++value_10;
            value_11 = value_12;
        } while (value_12 <= value_7);
        value_8 = -1;
        if (value_12 > value_7)
            value_8 = value_9;
    }
LABEL_17:
    free(mem_map_2);
    result = 0;
    if (value_8 > 0 && (value_8 & 4) != 0) {
        memset(buffer_1, 0, 15);
        buffer_2[0] -= 256LL;
        if (!(uint32)mdbg_copyout(value_1, buffer_2[0], buffer_1, 15)) {
            if (!(buffer_1[0] ^ 0x5F0000003915FF57LL | *(uint64 *)((char *)buffer_1 + 7) ^ 0xC30000003A25FF5FLL) &&
                (uint32)slot_holds(value_1, buffer_2[0] + 72, AT(uint64, g_game, 256)) &&
                (uint32)slot_holds(value_1, buffer_2[0] + 80, AT(uint64, g_game, 664))) {
                return buffer_2[0];
            }
            return 0;
        }
        goto LABEL_2;
    }
    return result;
}

uint32 *mem_map(void *pointer_1, int64 arg_1) {
    size_t current_mem_map_last, value_2;
    int64 value_3, value_4, value_5;
    int128 wide_1;
    int value_6, value_8, value_9;
    uint64 value_7;
    uint32 *value_1;
    char *text_1;
    uint32 *pointer_2;
    uint32 *pointer_3;
    uint32 *pointer_4;
    int name[2];
    size_t oldlenp[5];

    *(uint64 *)name = 0xE00000001LL;
    value_8 = 32;
    value_9 = (int)pointer_1;
    *(uint64 *)arg_1 = 0;
    current_mem_map_last = mem_map_last;
    oldlenp[0] = mem_map_last;
    if (!mem_map_last) {
        value_1 = 0;
        if (sysctl(name, 4u, 0, oldlenp, 0, 0))
            return value_1;
        current_mem_map_last = oldlenp[0];
        if (!oldlenp[0])
            return value_1;
    }
    oldlenp[0] = current_mem_map_last + (current_mem_map_last >> 2) + 0x2000;
    text_1 = (char *)malloc(oldlenp[0]);
    if (text_1 && (pointer_2 = malloc(0x18u)) != 0) {
        value_1 = pointer_2;
        if (!sysctl(name, 4u, text_1, oldlenp, 0, 0))
            goto LABEL_14;
    } else {
        value_1 = 0;
    }
    free(text_1);
    free(value_1);
    oldlenp[0] = 0;
    value_1 = 0;
    if (sysctl(name, 4u, 0, oldlenp, 0, 0) || !oldlenp[0])
        return value_1;
    oldlenp[0] += (oldlenp[0] >> 2) + 0x2000;
    text_1 = (char *)malloc(oldlenp[0]);
    if (!text_1 || (pointer_3 = malloc(0x18u)) == 0) {
        value_1 = 0;
        goto LABEL_17;
    }
    value_1 = pointer_3;
    if (sysctl(name, 4u, text_1, oldlenp, 0, 0)) {
    LABEL_17:
        free(text_1);
        free(value_1);
        return 0;
    }
LABEL_14:
    value_2 = oldlenp[0];
    mem_map_last = oldlenp[0];
    if (oldlenp[0] >= 0x88) {
        pointer_4 = value_1 + 4;
        value_3 = 0;
        value_4 = 0;
        do {
            value_5 = *(uint32 *)&text_1[value_4];
            if ((int)value_5 < 136)
                break;
            wide_1 = *(uint128 *)&text_1[value_4 + 8];
            value_6 = *(uint32 *)&text_1[value_4 + 56];
            value_7 = value_4 + value_5 + 136;
            ++value_3;
            value_4 += value_5;
            *((uint128 *)pointer_4 - 1) = wide_1;
            *pointer_4 = value_6;
            pointer_4 += 6;
        } while (value_7 <= value_2);
    } else {
        value_3 = 0;
    }
    free(text_1);
    *(uint64 *)arg_1 = value_3;
    return value_1;
}

extern Vec256 ymmword_777280;
extern Vec256 ymmword_7772A0;
extern Vec256 ymmword_7772C0;
extern Vec256 ymmword_7772E0;
extern Vec256 ymmword_777300;
extern Vec256 ymmword_777320;
extern Vec256 ymmword_777340;

int64 gate_build(int64 arg_1, uint64 arg_2) {
    int64 result, value_1, value_4, value_5;
    uint32 value_2, value_3;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5;
    Vec256 vector_1;
    int mem_write_2;
    Vec256 s1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8;
    uint8 buffer_1[48];

    // Never set in the original either: leftovers of the registers.
    value_4 = 0;
    value_5 = 0;
    g_gate_count = 0;
    *(uint128 *)g_gate_index.m256_f32 = 0u;
    *(uint128 *)&g_gate_index.m256_f32[4] = 0u;
    *(uint128 *)ymmword_777280.m256_f32 = 0u;
    *(uint128 *)&ymmword_777280.m256_f32[4] = 0u;
    *(uint128 *)ymmword_7772A0.m256_f32 = 0u;
    *(uint128 *)&ymmword_7772A0.m256_f32[4] = 0u;
    *(uint128 *)ymmword_7772C0.m256_f32 = 0u;
    *(uint128 *)&ymmword_7772C0.m256_f32[4] = 0u;
    *(uint128 *)ymmword_7772E0.m256_f32 = 0u;
    *(uint128 *)&ymmword_7772E0.m256_f32[4] = 0u;
    *(uint128 *)ymmword_777300.m256_f32 = 0u;
    *(uint128 *)&ymmword_777300.m256_f32[4] = 0u;
    *(uint128 *)ymmword_777320.m256_f32 = 0u;
    *(uint128 *)&ymmword_777320.m256_f32[4] = 0u;
    *(uint128 *)ymmword_777340.m256_f32 = 0u;
    *(uint128 *)&ymmword_777340.m256_f32[4] = 0u;
    if (AT(uint64, g_game, 256) >= arg_2 || arg_2 - 0x1003FC001LL - g_shift < 0xFFFFFFFEFFFFFFFFLL) {
        say("gate: the near page is out of reach\n", 0.0);
        return 0xFFFFFFFFLL;
    }
    value_1 = AT(uint64, g_game, 664);
    *(uint32 *)&buffer_1[44] = -858993460;
    *(uint32 *)&buffer_1[41] = -858993460;
    wide_5 = *(uint128 *)make_gate_code.m256_f32;
    buffer_1[0] = LOW8(make_gate_code.m256_f32[4]);
    *(uint128 *)&buffer_1[1] = *(uint128 *)((char *)&make_gate_code.m256_f32[4] + 1);
    *(uint128 *)&buffer_1[17] = data_dd361;
    *(uint32 *)((char *)&wide_5 + 11) = 1009;
    *(uint32 *)&buffer_1[10] = 1242;
    *(uint64 *)&buffer_1[33] = value_1;
    if ((uint32)mem_write(arg_1, arg_2 + 1024, &wide_5, 0x40u))
        return 1;
    memset(&vector_2, 0, sizeof(vector_2));
    memset(&s1, 0, sizeof(s1));
    if ((uint32)mdbg_copyout(arg_1, arg_2 + 1024, &s1, 64)) {
    LABEL_8:
        value_2 = getpid();
        if (g_own_known) {
            value_3 = value_2;
            if (kernel_get_ucred_authid(value_2) != g_own_authid) {
                kernel_set_ucred_authid(value_3, g_own_authid, value_4);
                kernel_set_ucred_caps(value_3, &g_own_caps, value_5);
            }
        }
        return 1;
    }
    wide_1 = *(uint128 *)s1.m256_f32;
    wide_2 = *(uint128 *)&s1.m256_f32[4];
    wide_3 = *(uint128 *)vector_2.m256_f32;
    wide_4 = *(uint128 *)&vector_2.m256_f32[4];
    result = 1;
    *(uint128 *)vector_1.m256i_i8 = JOIN128(*((uint64 *)&wide_1 + 1), *(uint64 *)s1.m256_f32) ^ wide_5 |
                                    JOIN128(*((uint64 *)&wide_3 + 1), *(uint64 *)vector_2.m256_f32) ^ *(uint128 *)&buffer_1[16];
    *(uint128 *)&vector_1.m256i_u64[2] = JOIN128(*((uint64 *)&wide_2 + 1), *(uint64 *)&s1.m256_f32[4]) ^ *(uint128 *)buffer_1 |
                                         JOIN128(*((uint64 *)&wide_4 + 1), *(uint64 *)&vector_2.m256_f32[4]) ^ *(uint128 *)&buffer_1[32];
    if (v256_ptestz(vector_1, vector_1)) {
        mem_write_2 = mem_write(arg_1, arg_2 + 2048, &g_gate_index, 0x100u);
        result = 1;
        if (!mem_write_2) {
            memset(&vector_8, 0, sizeof(vector_8));
            memset(&vector_7, 0, sizeof(vector_7));
            memset(&vector_6, 0, sizeof(vector_6));
            memset(&vector_5, 0, sizeof(vector_5));
            memset(&vector_4, 0, sizeof(vector_4));
            memset(&vector_3, 0, sizeof(vector_3));
            memset(&vector_2, 0, sizeof(vector_2));
            memset(&s1, 0, sizeof(s1));
            if (!(uint32)mdbg_copyout(arg_1, arg_2 + 2048, &s1, 256))
                return memcmp(&s1, &g_gate_index, 0x100u) != 0;
            goto LABEL_8;
        }
    }
    return result;
}

int64 gate_add(int64 arg_1, int64 arg_2, int arg_3, uint64 arg_4, int64 arg_5) {
    int64 result, value_2, value_4, text, value_7, value_8, text_2, text_3;
    int value_1;
    uint32 value_3, value_5, value_6;
    int128 wide_1, wide_2, wide_3, wide_4;
    Vec256 vector_1, vector_2;
    char value_9;

    // Never set in the original either: leftovers of the registers.
    value_7 = 0;
    value_8 = 0;
    result = 0xFFFFFFFFLL;
    if (g_gate_count <= 31) {
        value_1 = g_shift + 0x400000;
        if (arg_4 > g_shift + 0x400000 && AT(uint64, g_game, 288) > arg_4) {
            value_2 = 32LL * arg_3;
            LOW32(text_3) = arg_4 - value_1;
            value_3 = (uint32)(arg_4 - value_1) >> 4;
            HIGH32(text_3) = value_2 + arg_2 - g_shift - 4194288;
            do {
                value_4 = (uint8)value_3;
                LOW8(value_3) = value_3 + 1;
            } while (*((uint8 *)g_gate_index.m256_f32 + value_4));
            text = arg_2 + value_2;
            value_9 = g_gate_count + 1;
            vector_2 = v256_pbroadcastb(*(Vec128 *)&byte_dc31c);
            vector_2.m256i_i32[4] = 9727;
            vector_2.m256i_i16[10] = 0;
            *(int64 *)((char *)&vector_2.m256i_i64[2] + 6) = arg_5;
            if ((uint32)mem_write(arg_1, text, &vector_2, 0x20u))
                return 0xFFFFFFFFLL;
            wide_3 = 0u;
            wide_4 = 0u;
            if ((uint32)mdbg_copyout(arg_1, text, &wide_3, 32)) {
            LABEL_10:
                value_5 = getpid();
                if (g_own_known) {
                    value_6 = value_5;
                    if (kernel_get_ucred_authid(value_5) != g_own_authid) {
                        kernel_set_ucred_authid(value_6, g_own_authid, value_7);
                        kernel_set_ucred_caps(value_6, &g_own_caps, value_8);
                    }
                }
                return 0xFFFFFFFFLL;
            }
            wide_1 = wide_3;
            wide_2 = wide_4;
            result = 0xFFFFFFFFLL;
            *(uint128 *)vector_1.m256i_i8 = JOIN128(*((uint64 *)&wide_1 + 1), wide_3) ^ *(uint128 *)vector_2.m256i_i8;
            *(uint128 *)&vector_1.m256i_u64[2] = JOIN128(*((uint64 *)&wide_2 + 1), wide_4) ^ *(uint128 *)&vector_2.m256i_u64[2];
            if (v256_ptestz(vector_1, vector_1)) {
                text_2 = arg_2 + 8LL * g_gate_count + 2304;
                if ((uint32)mem_write(arg_1, text_2, &text_3, 8u))
                    return 0xFFFFFFFFLL;
                *(uint64 *)&wide_3 = 0;
                if ((uint32)mdbg_copyout(arg_1, text_2, &wide_3, 8))
                    goto LABEL_10;
                if ((uint64)wide_3 != text_3 || (uint32)mem_write(arg_1, arg_2 + value_4 + 2048, &value_9, 1u) ||
                    (uint32)mem_read((void *)(uint32)arg_1, arg_2 + value_4 + 2048, &wide_3, 1)) {
                    return 0xFFFFFFFFLL;
                }
                result = 0xFFFFFFFFLL;
                if ((uint8)wide_3 == value_9) {
                    ++g_gate_count;
                    result = 0;
                    *((uint8 *)g_gate_index.m256_f32 + value_4) = wide_3;
                }
            }
        }
    }
    return result;
}

int64 start_host(void *pointer_1, int64 arg_1, int64 arg_2, int64 arg_3) {
    int64 value_1, value_2, value_5, value_6, text_2, result, value_9, value_13, value_14, value_15, text_3, value_22, value_23, value_25;
    int64 value_26, value_29, value_30, value_34, value_35, current_g_pad_real, ucred_authid, value_38, current_g_reads, value_42, value_43,
        value_47, value_48, value_51;
    int64 value_52, value_55, value_56, value_57, value_58, text_5, text_6, value_59, value_60, text_7, ask_block_2, value_62, value_63,
        value_66;
    int64 value_67;
    uint32 value_3, value_4, value_11, value_12, value_19, value_21, value_27, value_28, value_32, value_33, value_36, value_37, value_39,
        value_40;
    uint32 value_41, value_45, value_46, value_49, value_50, value_53, value_54, value_65;
    int slot_put_2, value_10, value_16, value_17, value_18, value_20, value_24, value_44, value_61, value_64;
    uint64 value_7, value_8;
    bool value_31;
    char *text;
    char *text_4;
    int64 buf[143];
    uint64 tp[163];

    // Never set in the original either: leftovers of the registers.
    value_5 = 0;
    value_6 = 0;
    value_13 = 0;
    value_14 = 0;
    value_29 = 0;
    value_30 = 0;
    value_34 = 0;
    value_35 = 0;
    value_38 = 0;
    value_42 = 0;
    value_43 = 0;
    value_47 = 0;
    value_48 = 0;
    value_52 = 0;
    value_55 = 0;
    value_56 = 0;
    text = "draw hook";
    if (g_only_data)
        text = "the pad slot";
    say("step: %s\n", text);
    if (g_only_data != 1) {
        text_2 = AT(uint64, g_game, 264);
        if ((uint64)(g_near - text_2 + 2147483691LL) >> 32) {
            say("target out of reach\n");
        } else {
            LOW8(tp[0]) = -23;
            *(uint32 *)((char *)tp + 1) = g_near - text_2 + 43;
            if (!(uint32)mem_write((uint32)pointer_1, text_2, tp, 5u))
                goto LABEL_19;
            say("patch failed\n");
        }
        return 4294967294LL;
    }
    g_pad_real = real_pad_read((uint32)pointer_1);
    buf[15] = g_pad_real;
    if (!g_pad_real || !AT(uint64, arg_3, 400) || (uint32)mem_write((uint32)pointer_1, arg_1 + 192, (int64)&buf[15], 8u))
        return 4294967294LL;
    value_1 = buf[15];
    value_2 = AT(uint64, g_game, 368);
    tp[0] = 0;
    if ((uint32)mdbg_copyout((int)pointer_1, value_2, tp, 8)) {
        value_3 = getpid();
        if (g_own_known) {
            value_4 = value_3;
            if (kernel_get_ucred_authid(value_3) != g_own_authid) {
                kernel_set_ucred_authid(value_4, g_own_authid, value_5);
                kernel_set_ucred_caps(value_4, &g_own_caps, value_6);
            }
        }
        return 4294967294LL;
    }
    if (tp[0] != value_1)
        return 4294967294LL;
    slot_put_2 = slot_put((uint32)pointer_1, AT(uint64, g_game, 368), arg_1 + AT(uint64, arg_3, 400));
    result = 4294967294LL;
    if (slot_put_2)
        return result;
LABEL_19:
    LOW32(tp[0]) = 0;
    if ((uint32)kernel_dynlib_handle((uint32)pointer_1, "libSceSystemService.sprx", tp))
        goto LABEL_23;
    value_7 = kernel_dynlib_dlsym((uint32)pointer_1, tp[0], "sceSystemServiceGetStatus");
    value_8 = 0;
    if (!(value_7 >> 47))
        value_8 = value_7;
    if (value_7 <= 0x7FFFFFFF)
    LABEL_23:
        value_8 = 0;
    g_status_real = 0;
    value_9 = AT(uint64, g_game, 408);
    tp[0] = 0;
    value_10 = mdbg_copyout((int)pointer_1, value_9, tp, 8);
    value_67 = arg_2;
    if (value_10) {
        value_11 = getpid();
        if (g_own_known) {
            value_12 = value_11;
            if (kernel_get_ucred_authid(value_11) != g_own_authid) {
                kernel_set_ucred_authid(value_12, g_own_authid, value_13);
                kernel_set_ucred_caps(value_12, &g_own_caps, value_14);
            }
        }
        value_15 = tp[0];
        arg_2 = value_67;
    } else {
        value_15 = tp[0];
        if ((uint64)(tp[0] - 0x80000000LL) >> 31 <= 0xFFFE && (!value_8 || tp[0] == value_8)) {
            if ((uint32)mem_write((uint32)pointer_1, arg_1 + 480, tp, 8u) ||
                (uint32)slot_put((uint32)pointer_1, AT(uint64, g_game, 408), arg_1 + AT(uint64, arg_3, 472))) {
                say("the question whether the game is covered: not heard, the slot cannot be written\n");
            } else {
                g_status_real = tp[0];
                say("the question whether the game is covered: heard\n");
            }
            goto LABEL_33;
        }
    }
    say("the question whether the game is covered: not heard, the slot holds 0x%llx and the function is 0x%llx\n", value_15, value_8);
LABEL_33:
    value_62 = arg_3;
    if (g_install_lock >= 0)
        close(g_install_lock);
    g_install_lock = -1;
    clock_gettime(4, tp);
    say("time: %s, %llu ms after the game was opened\n", "hook in place", 1000LL * tp[0] + tp[1] / 0xF4240uLL - g_born);
    value_63 = 0;
    ask_block_2 = arg_1;
    value_64 = 0;
    value_16 = AT(uint32, arg_2, 16) + AT(uint32, arg_2, 20);
    value_59 = arg_1 + 432;
    text_5 = arg_1 + 192;
    value_17 = AT(uint32, arg_2, 24) + value_16;
    text_6 = arg_1 + 376;
    value_58 = arg_1 + 256;
    g_reads = 0;
    text_7 = arg_1 + 264;
    value_60 = arg_1 + 344;
    value_57 = arg_1 + 48;
    value_18 = *((uint32 *)&g_disk + 2) + value_17 == 0;
    value_19 = 0;
    value_20 = 0;
    do {
        text_3 = value_57;
        value_65 = value_19;
        value_66 = 0;
        if ((uint32)mdbg_copyout((int)pointer_1, value_57, &value_66, 8)) {
            value_45 = getpid();
            if (g_own_known) {
                value_46 = value_45;
                if (kernel_get_ucred_authid(value_45) != g_own_authid) {
                    kernel_set_ucred_authid(value_46, g_own_authid, value_47);
                    kernel_set_ucred_caps(value_46, &g_own_caps, value_48);
                }
            }
            say("the game closed during the start\n");
            return 4294967294LL;
        }
        value_23 = value_66;
        if (value_66 && !value_64) {
            clock_gettime(4, tp);
            text_3 = "first drawing of the game";
            say("time: %s, %llu ms after the game was opened\n", "first drawing of the game", 1000LL * tp[0] + tp[1] / 0xF4240uLL - g_born);
            value_23 = value_66;
            value_64 = 1;
        }
        if (value_23 == 5)
            break;
        if (!value_20 && value_23 == 6) {
            base_glob = ask_block_2;
            clock_gettime(4, tp);
            say("the in-game part is in, %llu ms after the game was opened: loose files are put in place from now on\n",
                1000LL * tp[0] + tp[1] / 0xF4240uLL - g_born);
            if (AT(uint64, value_62, 104) && (g_only_data & 1) != 0) {
                value_24 = value_18;
                value_25 = AT(uint64, g_game, 688);
                value_26 = AT(uint64, g_game, 696);
                tp[0] = 0;
                if ((uint32)mdbg_copyout((int)pointer_1, value_25, tp, 8)) {
                    value_27 = getpid();
                    if (g_own_known) {
                        value_28 = value_27;
                        if (kernel_get_ucred_authid(value_27) != g_own_authid) {
                            kernel_set_ucred_authid(value_28, g_own_authid, value_29);
                            kernel_set_ucred_caps(value_28, &g_own_caps, value_30);
                        }
                    }
                    value_18 = value_24;
                    goto LABEL_65;
                }
                value_31 = tp[0] == value_26;
                value_18 = value_24;
                if (!value_31)
                    goto LABEL_65;
                buf[15] = 0;
                if ((uint32)mdbg_copyout((int)pointer_1, value_59, (int64)&buf[15], 8)) {
                    value_32 = getpid();
                    if (g_own_known) {
                        value_33 = value_32;
                        if (kernel_get_ucred_authid(value_32) != g_own_authid) {
                            kernel_set_ucred_authid(value_33, g_own_authid, value_34);
                            kernel_set_ucred_caps(value_33, &g_own_caps, value_35);
                        }
                    }
                LABEL_65:
                    text_4 = "not possible, nobody will know when they are chosen";
                } else {
                    if (!buf[15])
                        goto LABEL_65;
                    text_4 = "not possible, nobody will know when they are chosen";
                    if (!(uint32)slot_put((uint32)pointer_1, AT(uint64, g_game, 688), buf[15]))
                        text_4 = "it will be known when they are chosen";
                }
                say("rows of the mods in the menus: %s\n", text_4);
            }
            watch((uint32)pointer_1, 1);
            goto LABEL_68;
        }
        if (!value_20) {
            value_20 = 0;
            goto LABEL_87;
        }
        watch((uint32)pointer_1, 1);
        if (value_20 != 1) {
            text_3 = 0;
            serve_map((uint32)pointer_1, 0);
            goto LABEL_86;
        }
    LABEL_68:
        text_3 = (int64)tp;
        clock_gettime(4, tp);
        value_20 = 1;
        value_22 = 0x431BDE82D7B634DBLL;
        if (1000LL * tp[0] + tp[1] / 0xF4240uLL - g_born >= 0x4E20) {
            if (!g_models_in)
                goto LABEL_78;
            if ((int)box_each((void *)(uint32)pointer_1, "/app0", (char *)&buf[15], (int64 (*)(char *))box_folder) > 0 && LOW8(buf[15])) {
                *((uint8 *)&buf[14] + strlen((char *)&buf[15]) + 3) = 0;
                if (!LOW8(buf[15]))
                    goto LABEL_78;
            } else {
                box_each((void *)(uint32)pointer_1, (char *)&data_d2228, (char *)&buf[15], (int64 (*)(char *))box_folder);
                if (!LOW8(buf[15]))
                    goto LABEL_78;
            }
            snprintf((char *)tp, 0x514u, "%s%s", (char *)&buf[15], "/data/leonida/mods/thirdparty");
            if (stat((char *)tp, buf) || (buf[1] & 0xF000) != 0x4000)
                notice("the models will not show up: the game cannot see their files. Check /data/leonida/logs/goodloader.log");
        LABEL_78:
            serve_map((uint32)pointer_1, 1);
            if (g_only_data == 1) {
                current_g_pad_real = g_pad_real;
            } else if (AT(uint64, value_62, 104)) {
                current_g_pad_real = real_pad_read((uint32)pointer_1);
            } else {
                current_g_pad_real = 0;
            }
            tp[0] = current_g_pad_real;
            buf[15] = 1;
            if ((uint32)mem_write((uint32)pointer_1, text_5, tp, 8u) || (uint32)mem_write((uint32)pointer_1, text_6, (int64)&buf[15], 8u)) {
                say("could not start the mods\n");
                goto LABEL_136;
            }
            clock_gettime(4, tp);
            text_3 = ask_block_2;
            watch_begin((uint32)pointer_1, ask_block_2, 1000LL * tp[0] + tp[1] / 0xF4240uLL);
        LABEL_86:
            value_20 = 2;
        }
    LABEL_87:
        if (value_66 == 3 && !value_18) {
            text_3 = value_58;
            tp[0] = 1;
            buf[15] = 0;
            if ((uint32)mdbg_copyout((int)pointer_1, value_58, (int64)&buf[15], 8)) {
                value_36 = getpid();
                value_18 = -1;
                if (g_own_known) {
                    value_37 = value_36;
                    ucred_authid = kernel_get_ucred_authid(value_36);
                    text_3 = g_own_authid;
                    if (ucred_authid != g_own_authid) {
                        kernel_set_ucred_authid(value_37, g_own_authid, value_22);
                        text_3 = (int64)&g_own_caps;
                        kernel_set_ucred_caps(value_37, &g_own_caps, value_38);
                    }
                }
            } else {
                text_3 = buf[15];
                if (buf[15]) {
                    if (!AT(uint32, value_67, 16) ||
                        (value_18 = -1, !(uint32)mem_write((uint32)pointer_1, buf[15], *(uint64 *)value_67, AT(uint32, value_67, 16)))) {
                        if (!AT(uint32, value_67, 20) ||
                            (text_3 = buf[15] + ((AT(uint32, value_67, 16) + 15LL) & 0x1FFFFFFF0LL), value_18 = -1,
                             !(uint32)mem_write((uint32)pointer_1, text_3, &g_index, AT(uint32, value_67, 20)))) {
                            if (!AT(uint32, value_67, 24) ||
                                (text_3 = buf[15] + ((AT(uint32, value_67, 20) + ((AT(uint32, value_67, 16) + 15LL) & 0x1FFFFFFF0LL) + 63) &
                                                     0x3FFFFFFC0LL),
                                 value_18 = -1,
                                 !(uint32)mem_write((uint32)pointer_1, text_3, AT(uint64, value_67, 8), AT(uint32, value_67, 24)))) {
                                if (!*((uint32 *)&g_disk + 2) ||
                                    (text_3 = buf[15] +
                                              ((AT(uint32, value_67, 28) +
                                                ((AT(uint32, value_67, 20) + ((AT(uint32, value_67, 16) + 15LL) & 0x1FFFFFFF0LL) + 63) &
                                                 0x3FFFFFFC0LL) +
                                                63) &
                                               0x7FFFFFFC0LL),
                                     value_18 = -1, !(uint32)mem_write((uint32)pointer_1, text_3, g_disk, *((uint32 *)&g_disk + 2)))) {
                                    text_3 = text_7;
                                    value_18 = -1;
                                    if (!(uint32)mem_write((uint32)pointer_1, text_7, tp, 8u)) {
                                        tell_time("data delivered");
                                        text_3 = (uint32)(*((uint32 *)&g_disk + 2) + AT(uint32, value_67, 24) + AT(uint32, value_67, 16) +
                                                          AT(uint32, value_67, 20));
                                        say("data: %u bytes at 0x%llx\n", text_3, buf[15]);
                                        value_18 = 1;
                                    }
                                }
                            }
                        }
                    }
                } else {
                    value_18 = 0;
                }
            }
        }
        if (value_18 < 0)
            goto LABEL_132;
        text_3 = text_7;
        value_63 = 0;
        if ((uint32)mdbg_copyout((int)pointer_1, text_7, &value_63, 8)) {
            value_49 = getpid();
            if (g_own_known) {
                value_50 = value_49;
                value_51 = kernel_get_ucred_authid(value_49);
                text_3 = g_own_authid;
                if (value_51 != g_own_authid) {
                    kernel_set_ucred_authid(value_50, g_own_authid, value_22);
                    text_3 = (int64)&g_own_caps;
                    kernel_set_ucred_caps(value_50, &g_own_caps, value_52);
                }
            }
        LABEL_132:
            say("could not hand the data over\n", text_3, value_22);
            break;
        }
        value_61 = value_18;
        value_39 = -3;
        do {
            current_g_reads = g_reads;
            if (!g_reads && value_63 == 2) {
                g_reads = 0;
                if ((uint32)mdbg_copyout((int)pointer_1, value_60, &g_reads, 8)) {
                    value_40 = getpid();
                    if (g_own_known) {
                        value_41 = value_40;
                        if (kernel_get_ucred_authid(value_40) != g_own_authid) {
                            kernel_set_ucred_authid(value_41, g_own_authid, value_42);
                            kernel_set_ucred_caps(value_41, &g_own_caps, value_43);
                        }
                    }
                    g_reads = 0;
                    current_g_reads = 0;
                } else {
                    current_g_reads = g_reads;
                }
            }
            serve_reads((uint32)pointer_1, current_g_reads);
            watch((uint32)pointer_1, 0);
            kernel_rest();
            usleep(0xBB8u);
            value_39 += 3;
        } while (value_39 < 0x2F);
        value_18 = value_61;
        value_44 = 0;
        if (value_20 == 2 || !value_66) {
            value_21 = value_65;
        } else {
            value_21 = value_65;
            if (value_66 != 6) {
                value_44 = 50;
                if (!(value_66 ^ 3 | value_63 ^ 1))
                    value_44 = 0;
                if (!value_61)
                    value_44 = 50;
            }
        }
        value_19 = value_44 + value_21;
    } while (value_19 < 0x2710);
    if (value_20 != 2)
        goto LABEL_137;
LABEL_136:
    watch((uint32)pointer_1, 1);
LABEL_137:
    say("start: stage %llu of %u\n", value_66, 5);
    if (value_66 == 5 && !g_reads) {
        if (*((uint32 *)&g_disk + 2)) {
            g_reads = 0;
            if ((uint32)mdbg_copyout((int)pointer_1, value_60, &g_reads, 8)) {
                value_53 = getpid();
                if (g_own_known) {
                    value_54 = value_53;
                    if (kernel_get_ucred_authid(value_53) != g_own_authid) {
                        kernel_set_ucred_authid(value_54, g_own_authid, value_55);
                        kernel_set_ucred_caps(value_54, &g_own_caps, value_56);
                    }
                }
                g_reads = 0;
            }
        }
    }
    result = 0;
    if (value_66 != 5) {
        say("start NOT finished: taking the hook out\n");
        base_glob = 0;
        unpatch_frame((uint32)pointer_1, ask_block_2, value_62);
        return 4294967294LL;
    }
    return result;
}

void unpatch_frame(uint32 arg_1, int64 ask_block_2, int64 arg_2) {
    int64 value_1, value_2, value_5, value_6, current_g_pad_real, value_7, value_8, value_11, value_12;
    uint32 value_3, value_4, value_9, value_10;
    char *text;
    uint64 buffer_1[5];

    // Never set in the original either: leftovers of the registers.
    value_5 = 0;
    value_6 = 0;
    value_11 = 0;
    value_12 = 0;
    if (g_status_real) {
        value_1 = AT(uint64, arg_2, 472);
        value_2 = AT(uint64, g_game, 408);
        buffer_1[0] = 0;
        if ((uint32)mdbg_copyout(arg_1, value_2, buffer_1, 8)) {
            value_3 = getpid();
            if (g_own_known) {
                value_4 = value_3;
                if (kernel_get_ucred_authid(value_3) != g_own_authid) {
                    kernel_set_ucred_authid(value_4, g_own_authid, value_5);
                    kernel_set_ucred_caps(value_4, &g_own_caps, value_6);
                }
            }
        } else if (buffer_1[0] == ask_block_2 + value_1 && (uint32)slot_put(arg_1, AT(uint64, g_game, 408), g_status_real)) {
            say("could not give the status slot back\n");
        }
    }
    if (g_only_data != 1) {
        if (!(uint32)mem_write(arg_1, AT(uint64, g_game, 264), g_game + 272, 6u))
            return;
        text = "could not take the draw hook out\n";
        goto LABEL_17;
    }
    current_g_pad_real = g_pad_real;
    if (!g_pad_real)
        return;
    value_7 = AT(uint64, arg_2, 400);
    value_8 = AT(uint64, g_game, 368);
    buffer_1[0] = 0;
    if (!(uint32)mdbg_copyout(arg_1, value_8, buffer_1, 8)) {
        if (buffer_1[0] != ask_block_2 + value_7 || !(uint32)slot_put(arg_1, AT(uint64, g_game, 368), current_g_pad_real))
            return;
        text = "could not give the pad slot back\n";
    LABEL_17:
        say(text);
        return;
    }
    value_9 = getpid();
    if (g_own_known) {
        value_10 = value_9;
        if (kernel_get_ucred_authid(value_9) != g_own_authid) {
            kernel_set_ucred_authid(value_10, g_own_authid, value_11);
            kernel_set_ucred_caps(value_10, &g_own_caps, value_12);
        }
    }
}

extern _UNKNOWN game_alive_told;

int64 mem_make_executable(uint32 arg_1, uint64 arg_2, int64 arg_3) {
    uint32 value_1, value_25;
    bool value_2, value_6, value_12, value_18;
    int64 value_3, value_8, value_10, value_20, value_24;
    uint64 value_4, value_5, value_7, value_11, value_13, value_15, value_16, value_19, value_21, value_22, value_23;
    int value_9, vmem_protection, current_vmem_protection, value_14, value_17, current_vmem_protection_2;
    uint64 *mem_map_2;
    uint64 *pointer_1;
    uint32 *mem_map_3;
    void *mem_map_4;
    uint32 *pointer_2;
    uint32 buffer_1[4];
    void *ptr;

    value_1 = arg_1;
    value_2 = 0;
    value_3 = 0;
    value_21 = arg_2;
    value_25 = arg_1;
    value_23 = arg_2 + arg_3;
    while (2) {
        value_18 = value_2;
        value_22 = 0;
        mem_map_2 = (uint64 *)mem_map((void *)value_1, &value_22);
        if (!mem_map_2)
            goto LABEL_38;
        value_4 = value_22;
        if (!value_22) {
            free(mem_map_2);
            goto LABEL_26;
        }
        value_5 = value_21;
        value_24 = value_3;
        value_6 = 1;
        value_7 = 1;
        ptr = mem_map_2;
        value_19 = value_22;
        value_8 = -(int64)value_22;
        pointer_1 = mem_map_2 + 1;
        value_20 = -(int64)value_22;
        while (1) {
            if (*pointer_1 > value_5) {
                value_11 = *(pointer_1 - 1);
                if (value_11 < value_23) {
                    if (value_11 <= value_5)
                        value_11 = value_5;
                    vmem_protection = kernel_get_vmem_protection(value_25, value_11, 1, value_5);
                    if (vmem_protection < 0)
                        goto LABEL_22;
                    value_5 = value_21;
                    value_4 = value_19;
                    value_8 = value_20;
                    current_vmem_protection = vmem_protection;
                    if ((vmem_protection & 4) == 0)
                        break;
                }
            }
        LABEL_7:
            value_10 = value_8 + value_7 + 1;
            value_6 = value_7 < value_4;
            pointer_1 += 3;
            ++value_7;
            if (value_10 == 1)
                goto LABEL_22;
        }
        current_vmem_protection_2 = vmem_protection;
        if (page_tables(value_25)) {
            if (g_record) {
                value_8 = (int64)buffer_1;
                if (!(uint32)kernel_copyout(KERNEL_OFFSET_PROC_P_PID - 12LL + g_record, buffer_1, 16) && buffer_1[3] == value_25 &&
                    (g_record_odd || buffer_1[2] == 1 && (buffer_1[0] & 0x2000) == 0)) {
                    value_9 = current_vmem_protection | 4;
                    if ((uint32)kernel_set_vmem_protection(value_25, value_11, 1, value_9))
                        goto LABEL_22;
                    say("rights at 0x%llx: 0x%x -> 0x%x\n", value_11, current_vmem_protection_2, value_9);
                    value_8 = value_20;
                    value_4 = value_19;
                    value_5 = value_21;
                    goto LABEL_7;
                }
            }
        }
        value_1 = value_25;
        if (game_alive_told == value_25) {
        LABEL_22:
            free(ptr);
            value_1 = value_25;
            goto LABEL_23;
        }
        game_alive_told = value_25;
        say("the game is closing: nothing more is written into it\n", value_8);
        free(ptr);
    LABEL_23:
        value_12 = !value_6;
        value_3 = value_24;
        if (!value_12)
            goto LABEL_38;
    LABEL_26:
        mem_map_3 = mem_map((void *)value_1, &value_22);
        if (!mem_map_3) {
        LABEL_38:
            mem_map_4 = 0;
        LABEL_39:
            free(mem_map_4);
        LABEL_40:
            kernel_rest();
            usleep(0x1388u);
            value_17 = value_3 + 1;
            value_2 = (uint32)value_3 >= 0x13;
            value_3 = (uint32)(value_3 + 1);
            if (value_17 == 20)
                return (uint32)-value_2;
            continue;
        }
        break;
    }
    value_13 = value_21;
    mem_map_4 = mem_map_3;
    if (value_23 <= value_21 || !value_22) {
        if (value_23 <= value_21) {
            free(mem_map_3);
            goto LABEL_46;
        }
        goto LABEL_39;
    }
    value_24 = value_3;
    value_14 = 7;
    value_15 = 1;
    pointer_2 = mem_map_3 + 4;
    while (2) {
        value_16 = *((uint64 *)pointer_2 - 1);
        if (value_16 <= value_13) {
            value_16 = value_13;
            if (value_15 >= value_22)
                goto LABEL_35;
        LABEL_31:
            pointer_2 += 6;
            ++value_15;
            value_13 = value_16;
            if (value_16 >= value_23)
                goto LABEL_35;
            continue;
        }
        break;
    }
    if (*((uint64 *)pointer_2 - 2) > value_13)
        goto LABEL_44;
    value_14 &= *pointer_2;
    if (value_15 < value_22)
        goto LABEL_31;
LABEL_35:
    if (value_16 < value_23) {
    LABEL_44:
        LOW32(value_3) = value_24;
        goto LABEL_39;
    }
    free(mem_map_3);
    value_12 = value_14 == 7;
    LOW32(value_3) = value_24;
    if (!value_12)
        goto LABEL_40;
LABEL_46:
    value_2 = value_18;
    return (uint32)-value_2;
}

extern _UNKNOWN game_alive_told;

int64 page_set_execute(uint32 arg_1, uint64 arg_2, int64 arg_3) {
    uint64 value_1, value_2, value_4;
    int64 page_tables_2, value_5, result, value_6, value_7;
    char value_3;
    int value_8, value_9;
    uint8 buffer_1[41];

    value_1 = arg_2 + arg_3;
    if (arg_2 + arg_3 <= arg_2) {
    LABEL_37:
        result = 0;
        if (g_ours_count <= 15LL) {
            value_6 = 16LL * g_ours_count++;
            *(uint64 *)((char *)&g_ours + value_6) = arg_2;
            *(uint64 *)((char *)&g_ours + value_6 + 8) = value_1;
        }
        return result;
    }
    value_2 = arg_2;
    while (1) {
        value_7 = 0;
        g_page_marks = 0;
        page_tables_2 = page_tables(arg_1);
        value_3 = 12;
        if (page_tables_2) {
            value_4 = page_tables_2 + 8 * ((value_2 >> 39) & 0x1FF);
            if (!(uint32)kernel_copyout(value_4, &value_7, 8) && (value_5 = value_7, (value_7 & 1) != 0)) {
                g_page_marks |= value_7 & 0x8400000000000000LL;
                if ((value_7 & 0x80u) != 0LL) {
                    value_3 = 39;
                    goto LABEL_11;
                }
                value_4 = KERNEL_ADDRESS_DMAP_BASE + (value_7 & 0xFFFFFFFFFF000LL) + 8 * ((value_2 >> 30) & 0x1FF);
                if (!(uint32)kernel_copyout(value_4, &value_7, 8) && (value_5 = value_7, (value_7 & 1) != 0)) {
                    g_page_marks |= value_7 & 0x8400000000000000LL;
                    if ((value_7 & 0x80u) != 0LL) {
                        value_3 = 30;
                        goto LABEL_11;
                    }
                    value_4 = KERNEL_ADDRESS_DMAP_BASE + (value_7 & 0xFFFFFFFFFF000LL) + 8LL * (((uint32)value_2 >> 21) & 0x1FF);
                    if (!(uint32)kernel_copyout(value_4, &value_7, 8) && (value_5 = value_7, (value_7 & 1) != 0)) {
                        g_page_marks |= value_7 & 0x8400000000000000LL;
                        if ((value_7 & 0x80u) != 0LL) {
                            value_3 = 21;
                            goto LABEL_11;
                        }
                        value_4 = KERNEL_ADDRESS_DMAP_BASE + (value_7 & 0xFFFFFFFFFF000LL) + 8LL * (((uint32)value_2 >> 12) & 0x1FF);
                        if (!(uint32)kernel_copyout(value_4, &value_7, 8)) {
                            value_5 = value_7;
                            if ((value_7 & 1) != 0) {
                                g_page_marks |= value_7 & 0x8400000000000000LL;
                                goto LABEL_11;
                            }
                        }
                    } else {
                        value_3 = 21;
                    }
                } else {
                    value_3 = 30;
                }
            } else {
                value_3 = 39;
            }
        } else {
            value_4 = 0;
        }
        value_5 = 0;
    LABEL_11:
        if (!value_5 || g_proven != arg_1) {
            say("0x%llx: its page entry does not add up, left alone\n", value_2);
            return 0xFFFFFFFFLL;
        }
        buffer_1[0] = HIGH8(value_5) & 0x7F;
        if (value_5 < 0)
            break;
    LABEL_4:
        value_2 = value_2 + (1LL << value_3) - (value_2 & ((1LL << value_3) - 1));
        if (value_2 >= value_1)
            goto LABEL_37;
    }
    if (page_tables(arg_1) && g_record && !(uint32)kernel_copyout(g_record + KERNEL_OFFSET_PROC_P_PID - 12, &value_7, 16) &&
        value_9 == arg_1 && (g_record_odd || value_8 == 1 && (value_7 & 0x2000) == 0)) {
        if ((uint32)kernel_copyin(buffer_1, value_4 + 7, 1))
            return 0xFFFFFFFFLL;
        goto LABEL_4;
    }
    if (game_alive_told != arg_1) {
        game_alive_told = arg_1;
        say("the game is closing: nothing more is written into it\n");
    }
    return 0xFFFFFFFFLL;
}

// Careful: this C does not know where the original gets r9 from; the ELF uses the exact code.
int64 ask_block(void *pointer_1, int64 import, int64 import_2, int64 arg_1, int64 arg_2, int64 text) {
    int64 value_1, value_2, value_3, result, value_4, value_5, value_6, value_7;
    int borrow_ask_2;
    Vec256 vector_1;
    int128 wide_1, wide_2, wide_3, wide_4;
    uint64 buffer_1[6];

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    buffer_1[0] = 0;
    *(uint128 *)&vector_1.m256_f32[4] = 0u;
    wide_1 = 0u;
    *(uint128 *)vector_1.m256_f32 = (uint64)(arg_1 + 0x4000);
    *(uint64 *)arg_2 = 0;
    value_5 = 0;
    wide_3 = 0u;
    if ((uint32)((int64 (*)(void *, int64, Vec256 *, int128 *, uint64 *, int64))borrow_ask)(pointer_1, import, &vector_1, &wide_3, buffer_1,
                                                                                            text))
        return 0;
    value_2 = buffer_1[0];
    if ((uint64)(buffer_1[0] - 1LL) >= 0x7FFFFFFFFFFFLL) {
        say("memory: the game does not give %llu KB for %s\n", (uint64)arg_1 >> 10, (char *)text);
        return 0;
    }
    *(uint64 *)arg_2 = buffer_1[0];
    value_7 = 0;
    value_4 = 0;
    value_3 = (value_2 + 0x3FFF) & 0xFFFFFFFFC000LL;
    wide_2 = 0u;
    wide_3 = (uint64)value_3;
    value_5 = arg_1;
    wide_4 = 0u;
    value_6 = 0;
    borrow_ask_2 = ((int64 (*)())borrow_ask)(pointer_1, import_2, &wide_3, &wide_2, &value_7, value_1, *(uint64 *)vector_1.m256_f32,
                                             *(uint64 *)&vector_1.m256_f32[2], *(uint64 *)&vector_1.m256_f32[4],
                                             *(uint64 *)&vector_1.m256_f32[6], wide_1, *((uint64 *)&wide_1 + 1));
    result = value_3;
    if (value_7 != value_3)
        result = 0;
    if (borrow_ask_2)
        return 0;
    return result;
}

int64 real_pad_read(uint32 arg_1) {
    int64 value_1, value_4, value_5, value_8, value_9, value_18, value_19;
    uint32 value_2, value_3, value_7, value_16, value_17;
    uint64 value_6, value_12, value_13, value_14;
    int value_10, value_11;
    char value_15;
    Vec256 vector_1;
    int128 wide_1;
    Vec256 *pointer_1;
    uint32 *mem_map_2;
    uint32 *pointer_2;
    uint16 buffer_1[14];
    int64 buffer_2[6];

    // Never set in the original either: leftovers of the registers.
    value_4 = 0;
    value_5 = 0;
    value_18 = 0;
    value_19 = 0;
    value_1 = AT(uint64, g_game, 368);
    buffer_2[0] = 0;
    if (!(uint32)mdbg_copyout(arg_1, value_1, buffer_2, 8)) {
        pointer_1 = &vector_1;
        value_7 = 0;
        do {
            value_6 = buffer_2[0];
            if ((uint64)buffer_2[0] >> 47)
                goto LABEL_5;
            if (buffer_2[0] >= 0x80000000uLL)
                return value_6;
            *(uint64 *)vector_1.m256_f32 = 0;
            value_9 = (int64)pointer_1;
            mem_map_2 = mem_map((void *)arg_1, pointer_1);
            value_10 = -1;
            if (!mem_map_2 || !*(uint64 *)vector_1.m256_f32)
                goto LABEL_24;
            pointer_2 = mem_map_2 + 4;
            value_11 = 7;
            value_12 = 1;
            value_13 = value_6;
            do {
                value_14 = *((uint64 *)pointer_2 - 1);
                if (value_14 <= value_13) {
                    value_14 = value_13;
                    if (value_12 >= *(uint64 *)vector_1.m256_f32)
                        break;
                    goto LABEL_20;
                }
                if (*((uint64 *)pointer_2 - 2) > value_13)
                    goto LABEL_24;
                value_11 &= *pointer_2;
                if (value_12 >= *(uint64 *)vector_1.m256_f32)
                    break;
            LABEL_20:
                pointer_2 += 6;
                ++value_12;
                value_13 = value_14;
            } while (value_14 <= value_6);
            if (value_14 <= value_6)
                value_11 = -1;
            value_10 = value_11;
        LABEL_24:
            free(mem_map_2);
            value_6 = buffer_2[0];
            value_15 = (value_10 > 0) & ((uint8)(value_10 & 4) >> 2);
            if (value_15 != 1 || buffer_2[0] >= 0x80000000uLL) {
                if (!value_15)
                    goto LABEL_5;
                goto LABEL_38;
            }
            pointer_1 = (Vec256 *)value_9;
            wide_1 = 0u;
            memset(buffer_1, 0, sizeof(buffer_1));
            memset(&vector_1, 0, sizeof(vector_1));
            if ((uint32)mdbg_copyout(arg_1, buffer_2[0], value_9, 76)) {
                value_16 = getpid();
                if (g_own_known) {
                    value_17 = value_16;
                    if (kernel_get_ucred_authid(value_16) != g_own_authid) {
                        kernel_set_ucred_authid(value_17, g_own_authid, value_18);
                        kernel_set_ucred_caps(value_17, &g_own_caps, value_19);
                    }
                }
            LABEL_37:
                value_6 = buffer_2[0];
            LABEL_38:
                if (value_6 < 0x80000000) {
                    say("another program reads the pad already: going in front of it and passing the call on\n");
                    return buffer_2[0];
                }
                return value_6;
            }
            if (LOW32(vector_1.m256_f32[0]) ^ 0x48565753 | LOW16(vector_1.m256_f32[1]) ^ 0x1D8D || buffer_1[11] != 9727)
                goto LABEL_37;
            if (value_7) {
                if (value_7 > 0x1387)
                    goto LABEL_5;
            } else {
                say("the pad slot holds a call that another loader makes just now (0x%llx): waiting until it is over\n", buffer_2[0]);
            }
            kernel_rest();
            usleep(0xC350u);
            value_7 += 50;
            value_8 = AT(uint64, g_game, 368);
            buffer_2[0] = 0;
        } while (!(uint32)mdbg_copyout(arg_1, value_8, buffer_2, 8));
    }
    value_2 = getpid();
    if (g_own_known) {
        value_3 = value_2;
        if (kernel_get_ucred_authid(value_2) != g_own_authid) {
            kernel_set_ucred_authid(value_3, g_own_authid, value_4);
            kernel_set_ucred_caps(value_3, &g_own_caps, value_5);
        }
    }
LABEL_5:
    value_6 = 0;
    say("odd pad slot (0x%llx): the buttons are not filtered\n", buffer_2[0]);
    return value_6;
}

int64 slot_put(int64 arg_1, int64 text, int64 arg_2) {
    int mem_write_2, value_2;
    int64 result, value_1, value_5, value_6, value_7;
    uint32 value_3, value_4;
    int64 buffer_1[4];

    // Never set in the original either: leftovers of the registers.
    value_5 = 0;
    value_6 = 0;
    buffer_1[0] = arg_2;
    mem_write_2 = mem_write(arg_1, text, buffer_1, 8u);
    result = 0xFFFFFFFFLL;
    if (!mem_write_2) {
        value_1 = buffer_1[0];
        value_7 = 0;
        value_2 = mdbg_copyout(arg_1, text, &value_7, 8);
        if (value_2) {
            value_3 = getpid();
            if (g_own_known) {
                value_4 = value_3;
                if (kernel_get_ucred_authid(value_3) != g_own_authid) {
                    kernel_set_ucred_authid(value_4, g_own_authid, value_5);
                    kernel_set_ucred_caps(value_4, &g_own_caps, value_6);
                }
            }
        }
        return (uint32) - (value_2 != 0 || value_7 != value_1);
    }
    return result;
}

// Careful: this C does not know where the original gets cf from; the ELF uses the exact code.
int64 mount(const char *text_1, int arg_1, int64 arg_2, int64 arg_3) {
    uint32 value_1;
    int64 value_2;
    int64 value_3;
    char value_4;

    // Never set in the original either: leftovers of the registers.
    value_4 = 0;
    value_1 = 0;
    value_2 = access(text_1, arg_1);
    value_3 = -value_2;
    if (!value_4)
        value_3 = value_2;
    if (value_3 < 0) {
        *__error() = -(int)value_3;
        return (uint32)-1;
    }
    return value_1;
}

// clang-format off
int64 nmount(int64 arg_1, int64 arg_2, int64 arg_3)
{
  __asm__ volatile("syscall");
  return 0;
}
// clang-format on

// Careful: this C does not know where the original gets cf from; the ELF uses the exact code.
int64 unmount(int *pointer_1, int64 arg_1) {
    uint32 value_1;
    int64 value_2;
    int64 value_3;
    char value_4;

    // Never set in the original either: leftovers of the registers.
    value_4 = 0;
    value_1 = 0;
    value_2 = pipe(pointer_1);
    value_3 = -value_2;
    if (!value_4)
        value_3 = value_2;
    if (value_3 < 0) {
        *__error() = -(int)value_3;
        return (uint32)-1;
    }
    return value_1;
}

int64 sys_strcasecmp_l(uint8 *pointer_1, uint8 *pointer_2) {
    int value_1, value_2, value_3, value_4;
    uint8 *pointer_3;

    value_1 = (uint8)*pointer_1;
    if (*pointer_1) {
        pointer_3 = pointer_1 + 1;
        do {
            value_2 = (uint8)*pointer_2;
            if (!*pointer_2)
                break;
            if ((uint8)value_1 != (uint8)value_2) {
                value_3 = tolower(value_1);
                if (value_3 != tolower(value_2))
                    break;
            }
            ++pointer_2;
            value_1 = (uint8)*pointer_3++;
        } while (value_1);
    }
    value_4 = tolower(value_1);
    return (uint32)(value_4 - tolower((uint8)*pointer_2));
}

#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/goodloader/start_in_game.s.
void uint8(char *text_1) {
    int64 value_1, value_2;
    void *pointer_1;

    _ZNSt3__16__treeINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS_4l_7b950((int64)(text_1 + 120), *((uint64 *)text_1 + 16));
    _ZNSt3__16__treeINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS_4l_7b950((int64)(text_1 + 96), *((uint64 *)text_1 + 13));
    value_1 = *((uint64 *)text_1 + 9);
    if (value_1) {
        value_2 = *((uint64 *)text_1 + 10);
        pointer_1 = (void *)*((uint64 *)text_1 + 9);
        if (value_2 != value_1) {
            do {
                if ((*(uint8 *)(value_2 - 32) & 1) != 0)
                    cxx_delete(*(void **)(value_2 - 16));
                value_2 -= 32;
            } while (value_2 != value_1);
            pointer_1 = (void *)*((uint64 *)text_1 + 9);
        }
        *((uint64 *)text_1 + 10) = value_1;
        cxx_delete(pointer_1);
    }
    if ((text_1[24] & 1) != 0)
        cxx_delete(*((void **)text_1 + 5));
}
#endif

#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/goodloader/start_in_game.s.
int64 uint8(void *this) {
    int value_1, value_2, value_3;
    int64 result;
    char s[176];

    value_1 = *((uint32 *)this + 2);
    value_2 = *((uint32 *)this + 3);
    *((uint32 *)this + 2) = value_1 + 1;
    result = (4 * value_1 + 4) / ((uint32)(value_2 == 0) + value_2);
    value_3 = result;
    if (!*((uint8 *)this + 32)) {
        result = uint8() - *(uint64 *)this;
        if ((double)result / 1000000000.0 < 10.0) {
            *((uint32 *)this + 4) = value_3;
            return result;
        }
        if (!*((uint8 *)this + 32)) {
            *((uint8 *)this + 32) = 1;
            result = data_7c73c0("Preparing mods. Do not open the game yet.");
        }
    }
    if (value_3 != 4 && value_3 > *((uint32 *)this + 4)) {
        *((uint32 *)this + 4) = value_3;
        snprintf(s, 0xA0u, "Preparing mods: %u of %u.\nDo not open the game yet.", *((uint32 *)this + 2), *((uint32 *)this + 3));
        return data_7c73c0(s);
    }
    return result;
}
#endif

#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/goodloader/start_in_game.s.
int _GLOBAL__sub_I_prepare_cpp(void) {
    long_7c7410 = 0;
    *(uint128 *)&block_7c7400 = 0u;
    block_7c7420 = 0u;
    data_7c73d8 = 0u;
    block_7c73e8 = 0u;
    data_7c73b8 = 0u;
    data_7c73c8 = 0u;
    *(uint32 *)((char *)&block_7c73e8 + 15) = 0;
    long_7c7418 = (int64)&block_7c7420;
    block_7c7438 = 0u;
    long_7c7430 = (int64)&block_7c7438;
    return __cxa_atexit(uint8, &data_7c73b8, convert__cost_of, 0.0, 0.0);
}
#endif

int64 __dlopen(int64 arg_1, int16 arg_2) {
    int64 result, value_1, value_2, value_4;
    uint32 value_3;

    if ((arg_2 & 3) == 0) {
        g_dlerrno = 22;
        return 0;
    }
    if ((arg_2 & 0x200) != 0 || (arg_2 & 0x2000) != 0) {
        g_dlerrno = 78;
        return 0;
    }
    result = g_root;
    if (arg_1) {
        value_1 = __rtld_lib_new(g_root, arg_1);
        if (value_1) {
            value_2 = value_1;
            g_dlerrno = __rtld_lib_open(value_1);
            if (g_dlerrno) {
                __rtld_lib_destroy(value_2);
                return 0;
            } else {
                if ((arg_2 & 0x100) != 0)
                    __rtld_lib_append_dep(g_root, value_2);
                value_3 = getargc();
                value_4 = getargv();
                __rtld_lib_init(value_2, value_3, value_4, environ);
                result = value_2;
                g_dlerrno = 0;
            }
        } else {
            g_dlerrno = 12;
            return 0;
        }
    }
    return result;
}

int64 __dladdr(void *pointer_1, int64 arg_1) {
    int64 value_1, value_2, value_3;

    value_1 = __rtld_lib_addr2lib((uint64 *)g_root, pointer_1);
    if (value_1) {
        value_2 = value_1;
        *(uint64 *)arg_1 = value_1 + 56;
        AT(uint64, arg_1, 8) = AT(uint64, value_1, 1080);
        value_3 = __rtld_lib_addr2sym(value_1, pointer_1);
        AT(uint64, arg_1, 16) = value_3;
        AT(uint64, arg_1, 24) = __rtld_lib_sym2addr(value_2, value_3);
        return 1;
    } else {
        g_dlerrno = 22;
        return 0;
    }
}

int64 __dlsym(int64 arg_1, int64 arg_2) {
    int value_1;
    int64 value_2, result;

    value_1 = 78;
    if ((uint64)(arg_1 + 1) < 2 || arg_1 == -3)
        goto LABEL_7;
    if (arg_1 == -2)
        arg_1 = g_root;
    value_2 = __rtld_lib_sym2lib(arg_1, arg_2);
    value_1 = 22;
    if (!value_2 || (result = __rtld_lib_sym2addr(value_2, arg_2)) == 0) {
    LABEL_7:
        g_dlerrno = value_1;
        return 0;
    }
    return result;
}

int64 __dlclose(int64 arg_1) {
    if (!arg_1 || g_root == arg_1) {
        g_dlerrno = -1;
        return 0xFFFFFFFFLL;
    } else {
        __rtld_lib_fini(arg_1);
        g_dlerrno = __rtld_lib_close(arg_1);
        __rtld_lib_destroy(arg_1);
        return (uint32)g_dlerrno;
    }
}

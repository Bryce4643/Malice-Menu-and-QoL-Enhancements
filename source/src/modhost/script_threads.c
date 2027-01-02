// ============================================================================
//  Script Threads
//  Scripts of the mods as threads of the game's scripts.
//
//  In this file:
//    Script Threads                               151
// ============================================================================

#include "functions.h"

// ============================================================================
//  Script Threads
// ============================================================================

// Clears the flag that marks the frame hook as running.
#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/modhost/script_threads.s.
void clear_frame_hook_busy_flag(int64 arg_1, int64 arg_2) {
    drive_host_startup_state();
    byte_1bd840 = 0;
    JUMPOUT(0);
}
#endif

// Counts a hooked tick, saves thread data, calls the original and restores it.
int64 run_hooked_script_tick(int64 arg_1, int64 arg_2) {
    uint32 current_frame_value;
    int64 result;
    uint128 buffer_1[5];

    _InterlockedIncrement64(&data_38);
    current_frame_value = get_current_frame_value();
    run_guarded_script_tick((int64 *)arg_1);
    restore_frame_usage_mark(current_frame_value);
    get_tick_statistics(buffer_1);
    script_threads_data_40 = *(uint64 *)&buffer_1[0];
    result = call_routine_with_context(arg_2, arg_1);
    _InterlockedIncrement64(&data_48);
    _InterlockedIncrement64(&script_threads_data_50);
    return result;
}

// Passes two arguments straight on to another helper.
int64 forward_to_thread_helper(int64 arg_1, int64 arg_2) {
    return run_hook_listeners(arg_1, arg_2);
}

// Runs the host step once when a frame was flagged, guarded against re-entry.
char run_host_frame_once(void) {
    char result;

    result = byte_480080;
    byte_480080 = 0;
    if (result) {
        result = byte_1bd840;
        byte_1bd840 = 1;
        if (!result) {
            result = drive_host_startup_state();
            byte_1bd840 = 0;
        }
    }
    return result;
}

// Saves thread data and a value, runs a callback and restores the value.
uint64 *run_call_preserving_value(int64 arg_1) {
    int64 value_1;
    uint32 current_frame_value;
    uint64 *result;

    value_1 = **(uint64 **)(arg_1 + 8);
    current_frame_value = get_current_frame_value();
    if ((uint8)run_function_holding_tick(arg_1, on_frame_hook))
        restore_frame_usage_mark(current_frame_value);
    result = *(uint64 **)(arg_1 + 8);
    *result = value_1;
    return result;
}

// Runs a tick routine and schedules itself again.
int64 rearm_tick_callback_with_args(double amount_1, double amount_2, double amount_3, double amount_4, double amount_5, double amount_6,
                                    double amount_7, double amount_8) {
    int64 result;

    update_controller_key_mapping(AS(vec_f4, amount_1), amount_2, amount_3, amount_4, amount_5, amount_6, amount_7, amount_8);
    check_still_vehicles();
    LOW8(result) = schedule_tick_callback(rearm_tick_callback_with_args, 0);
    return result;
}

// Repeating task that only reschedules itself.
int64 run_repeating_idle_tick(void) {
    int64 result;

    advance_pending_ped_builds();
    LOW8(result) = schedule_tick_callback(run_repeating_idle_tick, 0);
    return result;
}

// Stores a pointer or value given at setup.
void set_frame_count_source(int64 arg_1) {
    long_2084c0 = arg_1;
}

// Keeps the current and previous value of a tick counter.
int64 record_latest_tick_number(int arg_1) {
    int64 result;

    result = (uint32)int_2084c8;
    int_2084cc = int_2084c8;
    int_2084c8 = arg_1;
    return result;
}

// Adds a named or wildcard callback to a fixed list of 16 slots.
int64 register_named_callback(uint8 *pointer_1, int64 arg_1, int64 arg_2) {
    int64 result, value_3, value_5, value_6;
    int value_1;
    uint64 value_2, value_4;
    int *pointer_2;

    result = 0;
    if (pointer_1 && arg_1) {
        value_1 = *pointer_1;
        if (*pointer_1) {
            if (value_1 == 42 && !pointer_1[1]) {
            LABEL_14:
                if (script_threads_int_20d250) {
                    if (script_threads_int_20d2a8) {
                        if (script_threads_int_20d300) {
                            if (script_threads_int_20d358) {
                                if (script_threads_int_20d3b0) {
                                    if (script_threads_int_20d408) {
                                        if (script_threads_int_20d460) {
                                            if (script_threads_int_20d4b8) {
                                                if (script_threads_int_20d510) {
                                                    if (script_threads_int_20d568) {
                                                        if (script_threads_int_20d5c0) {
                                                            if (script_threads_int_20d618) {
                                                                if (script_threads_int_20d670) {
                                                                    if (script_threads_int_20d6c8) {
                                                                        if (script_threads_int_20d720) {
                                                                            if (script_threads_int_20d778)
                                                                                return result;
                                                                            value_5 = arg_1;
                                                                            value_6 = arg_2;
                                                                            pointer_2 = &script_threads_int_20d778;
                                                                        } else {
                                                                            value_5 = arg_1;
                                                                            value_6 = arg_2;
                                                                            pointer_2 = &script_threads_int_20d720;
                                                                        }
                                                                    } else {
                                                                        value_5 = arg_1;
                                                                        value_6 = arg_2;
                                                                        pointer_2 = &script_threads_int_20d6c8;
                                                                    }
                                                                } else {
                                                                    value_5 = arg_1;
                                                                    value_6 = arg_2;
                                                                    pointer_2 = &script_threads_int_20d670;
                                                                }
                                                            } else {
                                                                value_5 = arg_1;
                                                                value_6 = arg_2;
                                                                pointer_2 = &script_threads_int_20d618;
                                                            }
                                                        } else {
                                                            value_5 = arg_1;
                                                            value_6 = arg_2;
                                                            pointer_2 = &script_threads_int_20d5c0;
                                                        }
                                                    } else {
                                                        value_5 = arg_1;
                                                        value_6 = arg_2;
                                                        pointer_2 = &script_threads_int_20d568;
                                                    }
                                                } else {
                                                    value_5 = arg_1;
                                                    value_6 = arg_2;
                                                    pointer_2 = &script_threads_int_20d510;
                                                }
                                            } else {
                                                value_5 = arg_1;
                                                value_6 = arg_2;
                                                pointer_2 = &script_threads_int_20d4b8;
                                            }
                                        } else {
                                            value_5 = arg_1;
                                            value_6 = arg_2;
                                            pointer_2 = &script_threads_int_20d460;
                                        }
                                    } else {
                                        value_5 = arg_1;
                                        value_6 = arg_2;
                                        pointer_2 = &script_threads_int_20d408;
                                    }
                                } else {
                                    value_5 = arg_1;
                                    value_6 = arg_2;
                                    pointer_2 = &script_threads_int_20d3b0;
                                }
                            } else {
                                value_5 = arg_1;
                                value_6 = arg_2;
                                pointer_2 = &script_threads_int_20d358;
                            }
                        } else {
                            value_5 = arg_1;
                            value_6 = arg_2;
                            pointer_2 = &script_threads_int_20d300;
                        }
                    } else {
                        value_5 = arg_1;
                        value_6 = arg_2;
                        pointer_2 = &script_threads_int_20d2a8;
                    }
                } else {
                    value_5 = arg_1;
                    value_6 = arg_2;
                    pointer_2 = &script_threads_int_20d250;
                }
                strncpy();
                *((uint8 *)pointer_2 + 67) = 0;
                *((uint64 *)pointer_2 + 9) = value_5;
                *((uint64 *)pointer_2 + 10) = value_6;
                result = (uint32)(script_threads_int_20d7d0 + 1);
                script_threads_int_20d7d0 = result;
                *pointer_2 = result;
            } else {
                value_2 = -1;
                value_3 = 0x4000000000003LL;
                while (1) {
                    if ((uint8)(value_1 - 48) >= 0xBu && (uint8)((value_1 & 0xDF) - 65) >= 0x1Au) {
                        value_4 = (uint32)(uint8)value_1 - 45;
                        if ((uint32)value_4 > 0x32 || !_bittest64(&value_3, value_4))
                            break;
                    }
                    LOW8(value_1) = pointer_1[value_2++ + 2];
                    if (!(uint8)value_1) {
                        if (value_2 > 0x3E)
                            return result;
                        goto LABEL_14;
                    }
                }
            }
        } else {
            return *pointer_1;
        }
    }
    return result;
}

// Removes the callback slot with the given id.
char unregister_callback_by_id(int arg_1) {
    int *pointer_1;

    if (arg_1 > 0) {
        if (script_threads_int_20d250 == arg_1) {
            pointer_1 = &script_threads_int_20d250;
        LABEL_34:
            *pointer_1 = 0;
            return 1;
        }
        if (script_threads_int_20d2a8 == arg_1) {
            pointer_1 = &script_threads_int_20d2a8;
            goto LABEL_34;
        }
        if (script_threads_int_20d300 == arg_1) {
            pointer_1 = &script_threads_int_20d300;
            goto LABEL_34;
        }
        if (script_threads_int_20d358 == arg_1) {
            pointer_1 = &script_threads_int_20d358;
            goto LABEL_34;
        }
        if (script_threads_int_20d3b0 == arg_1) {
            pointer_1 = &script_threads_int_20d3b0;
            goto LABEL_34;
        }
        if (script_threads_int_20d408 == arg_1) {
            pointer_1 = &script_threads_int_20d408;
            goto LABEL_34;
        }
        if (script_threads_int_20d460 == arg_1) {
            pointer_1 = &script_threads_int_20d460;
            goto LABEL_34;
        }
        if (script_threads_int_20d4b8 == arg_1) {
            pointer_1 = &script_threads_int_20d4b8;
            goto LABEL_34;
        }
        if (script_threads_int_20d510 == arg_1) {
            pointer_1 = &script_threads_int_20d510;
            goto LABEL_34;
        }
        if (script_threads_int_20d568 == arg_1) {
            pointer_1 = &script_threads_int_20d568;
            goto LABEL_34;
        }
        if (script_threads_int_20d5c0 == arg_1) {
            pointer_1 = &script_threads_int_20d5c0;
            goto LABEL_34;
        }
        if (script_threads_int_20d618 == arg_1) {
            pointer_1 = &script_threads_int_20d618;
            goto LABEL_34;
        }
        if (script_threads_int_20d670 == arg_1) {
            pointer_1 = &script_threads_int_20d670;
            goto LABEL_34;
        }
        if (script_threads_int_20d6c8 == arg_1) {
            pointer_1 = &script_threads_int_20d6c8;
            goto LABEL_34;
        }
        if (script_threads_int_20d720 == arg_1) {
            pointer_1 = &script_threads_int_20d720;
            goto LABEL_34;
        }
        if (script_threads_int_20d778 == arg_1) {
            pointer_1 = &script_threads_int_20d778;
            goto LABEL_34;
        }
    }
    return 0;
}

// Checks an event name's characters and queues it, at most 16.
char queue_named_event(uint8 *pointer_1, char *text_1) {
    uint8 value_1;
    uint64 value_2, value_4, strlen_2;
    int64 value_3;
    char result;

    if (pointer_1) {
        value_1 = *pointer_1;
        if (*pointer_1) {
            value_2 = -1;
            value_3 = 0x4000000000003LL;
            while (1) {
                if ((uint8)(value_1 - 48) >= 0xBu && (uint8)((value_1 & 0xDF) - 65) >= 0x1Au) {
                    value_4 = (uint32)value_1 - 45;
                    if ((uint32)value_4 > 0x32 || !_bittest64(&value_3, value_4))
                        break;
                }
                value_1 = pointer_1[value_2++ + 2];
                if (!value_1) {
                    if (value_2 > 0x3E)
                        return 0;
                    strlen_2 = strlen();
                    result = 0;
                    if (strlen_2 <= 0xFF && script_threads_int_20d7d4 != 16) {
                        ++script_threads_int_20d7d4;
                        strncpy();
                        strncpy();
                        return 1;
                    }
                    return result;
                }
            }
        }
    }
    return 0;
}

// Calls every registered callback that matches each queued event name.
void dispatch_queued_events(void) {
    int value_1, value_2, value_3, value_4, value_5;
    int64 i;
    char buffer_1[64];
    char buffer_2[296];

    value_1 = script_threads_int_20d7d4;
    if (script_threads_int_20d7d4 > 0) {
        do {
            value_2 = script_threads_int_20ebe0;
            memcpy_import();
            value_3 = value_2 + 16;
            if (value_2 + 1 >= 0)
                value_3 = value_2 + 1;
            --script_threads_int_20d7d4;
            script_threads_int_20ebe0 = value_2 - (value_3 & 0xFFFFFFF0) + 1;
            value_4 = script_threads_int_20d7d0;
            for (i = 0; i != 352; i += 22) {
                value_5 = ((int *)&script_threads_int_20d250)[i];
                if (value_5 && value_5 <= value_4 &&
                    (LOW8(((int *)&script_threads_int_20d250)[i + 1]) == 42 && !BYTE1(((int *)&script_threads_int_20d250)[i + 1]) ||
                     !(uint32)strcmp()))
                    (*(void (**)(char *, char *, uint64)) & ((int *)&script_threads_int_20d250)[i + 18])(
                        buffer_1, buffer_2, *(uint64 *)&((int *)&script_threads_int_20d250)[i + 20]);
            }
        } while (value_1-- > 1);
    }
}

// Clears the queue and counters of events.
int64 reset_event_queue(void) {
    int64 result;

    result = memset();
    script_threads_int_20d7d0 = 0;
    script_threads_int_20d7d4 = 0;
    script_threads_int_20ebe0 = 0;
    return result;
}

// Stores game functions, resets the counters and installs two hooks.
int64 initialize_tick_watcher(uint64 *pointer_1) {
    uint32 value_1;
    int128 wide_1;

    LOW8(value_1) = *pointer_1 == 0 || pointer_1[1] == 0 || pointer_1[2] == 0;
    if (!(uint8)value_1) {
        script_threads_block_20f890 = 0;
        script_threads_long_20f880 = 0;
        script_threads_long_20f878 = 0;
        script_threads_byte_20f8a0 = 0;
        script_threads_int_1bde54 = -1;
        script_threads_int_1bde50 = -1;
        script_threads_int_1bde60 = -1;
        script_threads_int_1bde58 = -1;
        script_threads_int_1bde64 = -1;
        script_threads_int_1bde5c = -1;
        script_threads_int_20f8a4 = 0;
        script_threads_long_20f8a8 = 0;
        wide_1 = *((uint128 *)pointer_1 + 1);
        script_threads_block_20f850 = *(uint128 *)pointer_1;
        script_threads_block_20f860 = wide_1;
        script_threads_long_20f870 = pointer_1[4];
        set_clock_function(read_game_frame_count);
        set_tick_hook_callback(on_game_tick_hook, inside_e310);
    }
    LOW8(value_1) = value_1 ^ 1;
    return value_1;
}

// Clears all stored functions and counters of the tick watcher.
void reset_tick_watcher(void) {
    script_threads_block_20f860 = 0;
    script_threads_block_20f850 = 0;
    script_threads_long_20f870 = 0;
    script_threads_block_20f890 = 0;
    script_threads_long_20f880 = 0;
    script_threads_long_20f878 = 0;
    script_threads_byte_20f8a0 = 0;
    script_threads_int_1bde54 = -1;
    script_threads_int_1bde50 = -1;
    script_threads_int_1bde60 = -1;
    script_threads_int_1bde58 = -1;
    script_threads_int_1bde64 = -1;
    script_threads_int_1bde5c = -1;
    script_threads_int_20f8a4 = 0;
    script_threads_long_20f8a8 = 0;
}

// Hooked tick that reads frame and thread numbers and runs the host when due.
int64 on_game_tick_hook(void) {
    int value_1, value_2, value_4, value_7, is_script_program_supported_2, value_9;
    bool script_tick_slot;
    int64 value_3, value_5, value_6, value_8, value_10;
    int128 wide_1, wide_2, wide_3;
    int *pointer_1;
    char *text_1;
    uint32 *pointer_2;
    uint32 *pointer_3;
    int128 *pointer_4;
    int128 *pointer_5;

    wide_1 = 0;
    wide_3 = 0;
    wide_2 = 0;
    pointer_4 = &wide_1;
    pointer_5 = &wide_2;
    value_10 = 0x200000000LL;
    call_routine_with_context(script_threads_block_20f850, &pointer_4);
    value_1 = wide_2;
    if (script_threads_int_1bde50 == (uint32)wide_2 && !*((uint64 *)&script_threads_block_20f860 + 1))
        goto LABEL_53;
    wide_1 = 0;
    wide_3 = 0;
    wide_2 = 0;
    pointer_4 = &wide_1;
    pointer_5 = &wide_2;
    value_10 = 0x200000000LL;
    call_routine_with_context(script_threads_block_20f860, &pointer_4);
    value_2 = wide_2;
    if ((int)wide_2 <= 0)
        goto LABEL_53;
    script_tick_slot = claim_script_tick_slot(value_1, wide_2);
    if (script_threads_int_1bde5c == value_2)
        goto LABEL_5;
    if (script_threads_int_1bde5c != -1 && value_1 - script_threads_int_20f8a4 < 90)
        goto LABEL_44;
    value_4 = script_threads_int_1bde64;
    if (script_threads_int_1bde64 == -1) {
        script_threads_int_1bde64 = value_1;
        value_5 = 0;
        value_4 = value_1;
    LABEL_26:
        value_8 = 5 * value_5++;
        script_threads_long_20f8a8 = value_5;
        *((uint32 *)&script_threads_data_20f8b0 + value_8) = value_2;
        *((uint32 *)&script_threads_data_20f8b0 + value_8 + 1) = 1;
        *((uint32 *)&script_threads_data_20f8b0 + value_8 + 2) = value_1;
        *(uint64 *)((char *)&script_threads_data_20f8b0 + 4 * value_8 + 12) = 0xFFFFFFFFLL;
        goto LABEL_30;
    }
    value_5 = script_threads_long_20f8a8;
    if (!script_threads_long_20f8a8) {
        value_5 = 0;
        goto LABEL_26;
    }
    pointer_1 = (int *)&script_threads_data_20f8b8;
    value_6 = script_threads_long_20f8a8;
    do {
        if (*(pointer_1 - 2) == value_2) {
            if (*pointer_1 != value_1)
                ++*(pointer_1 - 1);
            *pointer_1 = value_1;
            goto LABEL_30;
        }
        pointer_1 += 5;
        --value_6;
    } while (value_6);
    if ((uint64)script_threads_long_20f8a8 <= 0x1F)
        goto LABEL_26;
LABEL_30:
    if (value_1 - value_4 >= 60) {
        pointer_2 = &script_threads_data_20f8b0;
        pointer_3 = 0;
        do {
            if (value_1 - pointer_2[2] <= 30) {
                if (!pointer_3 || (value_9 = pointer_3[1], pointer_2[1] > value_9) || pointer_2[1] == value_9 && *pointer_2 < *pointer_3)
                    pointer_3 = pointer_2;
            }
            pointer_2 += 5;
            --value_5;
        } while (value_5);
        if (pointer_3) {
            if (*pointer_3 == value_2) {
            LABEL_42:
                script_threads_int_1bde5c = value_2;
            LABEL_5:
                script_threads_int_20f8a4 = value_1;
                script_threads_int_1bde64 = -1;
                if (script_threads_long_20f870 && (get_thread_block_pointer(), memcpy_import(), wide_2) &&
                    (memcpy_import(), (uint64)wide_2 == script_threads_long_20f870)) {
                    memcpy_import();
                    value_3 = wide_2;
                } else {
                    value_3 = 0;
                }
                script_threads_long_20f878 = value_3;
                value_7 = value_1 - script_threads_int_1bde50;
                if (value_1 != script_threads_int_1bde50) {
                    if (script_threads_int_1bde50 != -1 && (uint32)(value_7 - 2) <= 0x57)
                        DWORD1(script_threads_block_20f890) = DWORD1(script_threads_block_20f890) + value_7 - 1;
                    LOW32(script_threads_block_20f890) = script_threads_block_20f890 + 1;
                    is_script_program_supported_2 = (uint8)is_script_program_supported();
                    text_1 = (char *)&script_threads_block_20f890 + 12;
                LABEL_52:
                    *(uint32 *)text_1 += is_script_program_supported_2;
                    script_threads_int_1bde50 = value_1;
                    LOW8(text_1) = 1;
                    return (uint32)text_1;
                }
                goto LABEL_53;
            }
        } else if (value_2 == -1) {
            goto LABEL_42;
        }
    }
LABEL_44:
    LOW32(text_1) = 0;
    if (script_tick_slot && script_threads_int_1bde54 != value_1 && script_threads_int_1bde50 != value_1) {
        if (run_script_tick()) {
            if (script_threads_int_1bde50 != -1 && (uint32)(value_1 - script_threads_int_1bde50 - 2) <= 0x57)
                DWORD1(script_threads_block_20f890) = DWORD1(script_threads_block_20f890) + value_1 - script_threads_int_1bde50 - 1;
            LOW32(script_threads_block_20f890) = script_threads_block_20f890 + 1;
            is_script_program_supported_2 = 1;
            text_1 = (char *)&script_threads_block_20f890 + 8;
            goto LABEL_52;
        }
    LABEL_53:
        LOW32(text_1) = 0;
    }
    return (uint32)text_1;
}

// Resets the running marker after a stack check.
int64 clear_running_tick_flag(int64 arg_1) {
    int64 result;

    memcpy_import();
    memcpy_import();
    result = memcpy_import();
    script_threads_long_20f880 = 0;
    return result;
}

// Decides whether this thread and frame may run the scripts, switching stalled owners.
bool claim_script_tick_slot(int arg_1, int arg_2) {
    bool result;
    int64 value_1, value_2, value_3, value_4, value_7;
    int value_5;
    uint64 value_6;
    char *text_1;
    char *text_2;
    char *text_3;
    char *text_4;
    char *text_5;
    uint32 *pointer_1;
    char *text_6;
    char *text_7;

    result = 0;
    if (!*((uint64 *)&script_threads_block_20f860 + 1) || !script_threads_long_20f870 || script_threads_int_1bde5c == -1)
        return result;
    value_1 = script_threads_long_20f8a8;
    if (script_threads_int_1bde5c == arg_2) {
        if (script_threads_long_20f8a8 && script_threads_int_1bde60 != arg_1) {
            if (script_threads_long_20f8a8 == 1) {
                value_2 = 0;
            } else {
                value_6 = script_threads_long_20f8a8 & 0xFFFFFFFFFFFFFFFELL;
                pointer_1 = &script_threads_data_20f8d4;
                value_2 = 0;
                do {
                    if (*(pointer_1 - 6) == arg_1)
                        *(pointer_1 - 5) = 0;
                    if (*(pointer_1 - 1) == arg_1)
                        *pointer_1 = 0;
                    value_2 += 2;
                    pointer_1 += 10;
                } while (value_6 != value_2);
            }
            if ((value_1 & 1) != 0 && *((uint32 *)&script_threads_data_20f8b0 + 5 * value_2 + 3) == arg_1)
                *((uint32 *)&script_threads_data_20f8b0 + 5 * value_2 + 4) = 0;
        }
        script_threads_int_1bde60 = arg_1;
        return 0;
    }
    if (!script_threads_long_20f8a8) {
        value_5 = script_threads_int_1bde60;
        if (script_threads_int_1bde60 == arg_1)
            goto LABEL_37;
        return 0;
    }
    value_3 = script_threads_long_20f8a8 & 3;
    if ((uint64)script_threads_long_20f8a8 >= 4) {
        text_2 = (char *)&script_threads_data_20f8d8;
        text_1 = 0;
        value_4 = 0;
        do {
            text_3 = text_2 - 40;
            if (*((uint32 *)text_2 - 10) != arg_2)
                text_3 = text_1;
            text_4 = text_2 - 20;
            if (*((uint32 *)text_2 - 5) != arg_2)
                text_4 = text_3;
            if (*(uint32 *)text_2 == arg_2)
                text_4 = text_2;
            text_1 = text_2 + 20;
            if (*((uint32 *)text_2 + 5) != arg_2)
                text_1 = text_4;
            value_4 += 4;
            text_2 += 80;
        } while ((script_threads_long_20f8a8 & 0xFFFFFFFFFFFFFFFCLL) != value_4);
    } else {
        text_1 = 0;
        value_4 = 0;
    }
    if ((script_threads_long_20f8a8 & 3) != 0) {
        text_5 = (char *)&script_threads_data_20f8b0 + 20 * value_4;
        do {
            if (*(uint32 *)text_5 == arg_2)
                text_1 = text_5;
            text_5 += 20;
            --value_3;
        } while (value_3);
    }
    value_5 = script_threads_int_1bde60;
    if (text_1)
        goto LABEL_39;
    if (script_threads_int_1bde60 != arg_1)
        return 0;
    if ((uint64)script_threads_long_20f8a8 < 0x20) {
    LABEL_37:
        ++script_threads_long_20f8a8;
        text_1 = (char *)&script_threads_data_20f8b0 + 20 * value_1;
    LABEL_38:
        *(uint32 *)text_1 = arg_2;
        AT(uint128, text_1, 4) = script_threads_block_16bb50;
    LABEL_39:
        if (*((uint32 *)text_1 + 3) != arg_1) {
            *((uint32 *)text_1 + 3) = arg_1;
            *((uint32 *)text_1 + 4) += value_5 == arg_1;
        }
        result = 1;
        if (value_5 != arg_1)
            return *((uint32 *)text_1 + 4) >= 8;
        return result;
    }
    text_1 = (char *)&script_threads_data_20f8b0;
    text_6 = (char *)&script_threads_data_20f8d8;
    value_7 = 640;
    do {
        if (*((uint32 *)text_6 - 7) < *((uint32 *)text_1 + 3))
            text_1 = text_6 - 40;
        if (*((uint32 *)text_6 - 2) < *((uint32 *)text_1 + 3))
            text_1 = text_6 - 20;
        text_7 = text_6;
        if (*((uint32 *)text_6 + 3) >= *((uint32 *)text_1 + 3))
            text_7 = text_1;
        if (*((uint32 *)text_6 + 8) >= *((uint32 *)text_7 + 3))
            text_1 = text_7;
        else
            text_1 = text_6 + 20;
        text_6 += 80;
        value_7 -= 80;
    } while (value_7);
    result = 1;
    if (arg_1 - *((uint32 *)text_1 + 3) > 89)
        goto LABEL_38;
    return result;
}

// Runs the mods' scripts on the claimed thread while saving its context. Careful: this C does not know where the
// original gets r8, r9, rcx, rdx from; the ELF uses the exact code.
char run_script_tick(void) {
    char result;
    int64 value_1, value_2, value_3, value_4, value_5, value_6, value_7, value_8, value_9, value_10, value_11;
    int128 wide_1, wide_2;
    uint8 buffer_1[16];
    uint8 *pointer_1;
    int128 *pointer_2;

    // Never set in the original either: leftovers of the registers.
    value_2 = 0;
    value_3 = 0;
    value_4 = 0;
    value_5 = 0;
    value_6 = 0;
    value_7 = 0;
    value_8 = 0;
    value_9 = 0;
    result = 0;
    if (!script_threads_byte_20f8a0 && script_threads_long_20f878) {
        get_thread_block_pointer();
        memcpy_import();
        value_1 = wide_1;
        if ((uint64)wide_1) {
            memcpy_import();
            if ((uint64)wide_1 == script_threads_long_20f870) {
                wide_2 = 0;
                wide_1 = 0;
                pointer_1 = buffer_1;
                pointer_2 = &wide_1;
                value_11 = 0x200000002LL;
                ((void (*)(uint64, uint8 **, int64, int64, int64, int64, uint64, uint64, int64))call_routine_with_context)(
                    *((uint64 *)&script_threads_block_20f860 + 1), &pointer_1, value_2, value_3, value_4, value_5,
                    (uint32)script_threads_int_1bde5c, 0, value_10);
                if ((uint8)wide_1) {
                    memcpy_import();
                    script_threads_long_20fb30 = wide_1;
                    memcpy_import();
                    script_threads_long_20fb40 = wide_1;
                    memcpy_import();
                    script_threads_long_20fb50 = wide_1;
                    *(uint64 *)&wide_1 = script_threads_long_20f878;
                    memcpy_import();
                    script_threads_long_20f880 = value_1;
                    wide_2 = 0;
                    wide_1 = 0;
                    pointer_1 = buffer_1;
                    pointer_2 = &wide_1;
                    value_11 = 0x200000000LL;
                    ((void (*)(uint64, uint8 **, int64, int64, int64, int64, uint64, uint64, int64))call_routine_with_context)(
                        script_threads_block_20f860, &pointer_1, value_6, value_7, value_8, value_9, 0, 0, value_10);
                    result = 1;
                    if (script_threads_int_1bde5c == (uint32)wide_1)
                        return result;
                    if (script_threads_long_20f880) {
                        *(uint64 *)&wide_1 = script_threads_long_20fb30;
                        memcpy_import();
                        *(uint64 *)&wide_1 = script_threads_long_20fb40;
                        memcpy_import();
                        *(uint64 *)&wide_1 = script_threads_long_20fb50;
                        memcpy_import();
                        script_threads_long_20f880 = 0;
                    }
                    script_threads_byte_20f8a0 = 1;
                }
            }
        }
        return 0;
    }
    return result;
}

// Hooked frame call that updates tick statistics and the last seen frame.
char on_frame_hook(void) {
    int value_1;
    bool script_tick_slot;
    char result;
    int128 wide_1, wide_2, wide_3;
    int64 value_2;
    int128 *pointer_1;
    int128 *pointer_2;

    wide_1 = 0;
    wide_3 = 0;
    wide_2 = 0;
    pointer_1 = &wide_1;
    pointer_2 = &wide_2;
    value_2 = 0x200000000LL;
    call_routine_with_context(script_threads_block_20f850, &pointer_1);
    value_1 = wide_2;
    wide_1 = 0;
    wide_3 = 0;
    wide_2 = 0;
    pointer_1 = &wide_1;
    pointer_2 = &wide_2;
    value_2 = 0x200000000LL;
    call_routine_with_context(script_threads_block_20f860, &pointer_1);
    if ((int)wide_2 <= 0)
        return 0;
    script_tick_slot = claim_script_tick_slot(value_1, wide_2);
    result = 0;
    if (!script_tick_slot || script_threads_int_1bde54 == value_1 || script_threads_int_1bde50 == value_1)
        return result;
    if (!run_script_tick())
        return 0;
    if (script_threads_int_1bde50 != -1 && (uint32)(value_1 - script_threads_int_1bde50 - 2) <= 0x57)
        DWORD1(script_threads_block_20f890) = DWORD1(script_threads_block_20f890) + value_1 - script_threads_int_1bde50 - 1;
    LOW32(script_threads_block_20f890) = script_threads_block_20f890 + 1;
    ++DWORD2(script_threads_block_20f890);
    script_threads_int_1bde50 = value_1;
    return 1;
}

// Returns true while a script tick is running.
bool is_script_tick_running(void) {
    return script_threads_long_20f880 != 0;
}

// Stores the next expected frame number and returns it.
int64 advance_expected_frame(void) {
    int64 result;

    result = (uint32)(script_threads_int_1bde50 + 1);
    script_threads_int_1bde54 = script_threads_int_1bde50 + 1;
    return result;
}

// Returns the number of ticks counted.
int64 get_script_tick_count(void) {
    return script_threads_block_20f890;
}

// Calls a native and tells whether its value differs from last time.
bool has_game_timer_changed(void) {
    int value_1;
    int128 wide_1;
    uint128 buffer_1[2];
    uint64 buffer_2[3];

    wide_1 = 0;
    ((int64 (*)())memset)(buffer_1, 0, sizeof(buffer_1));
    buffer_2[0] = &wide_1;
    buffer_2[1] = buffer_1;
    buffer_2[2] = 0x200000000LL;
    call_routine_with_context((int64 (*)(int64))script_threads_block_20f850, buffer_2);
    value_1 = script_threads_int_1bde58;
    if (script_threads_int_1bde58 != LOW32(buffer_1[0]))
        script_threads_int_1bde58 = buffer_1[0];
    return value_1 != LOW32(buffer_1[0]);
}

// Returns the id of the thread chosen to run the scripts.
int64 get_script_owner_thread_id(void) {
    return (uint32)script_threads_int_1bde5c;
}

// Exported wrapper that registers a named callback.
int64 export_register_event_callback(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    return register_named_callback((uint8 *)arg_2, arg_3, arg_4);
}

// Exported wrapper that removes a callback.
int64 export_unregister_event_callback(int64 arg_1) {
    return (uint8)unregister_callback_by_id(arg_1);
}

// Exported wrapper that queues a named event.
int64 export_queue_event(int64 arg_1, int64 arg_2) {
    return (uint8)queue_named_event((uint8 *)arg_1, (char *)arg_2);
}

// Probably: forwards two arguments to a routine of the game-facing part.
int64 forward_two_argument_call(int64 arg_1, int64 arg_2) {
    return create_script_routine(arg_1, arg_2);
}

// Probably: forwards to a routine of the game-facing part.
int64 forward_to_game_query_118d50(void) {
    return request_routine_stop();
}

// Probably: forwards to a second routine of the game-facing part.
int64 forward_to_game_query_118d70(void) {
    return get_routine_status_flag();
}

// Probably: forwards four arguments to a routine of the game-facing part.
int64 forward_four_argument_game_call(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    return wait_for_tick_claim(arg_1, arg_2, arg_3, arg_4);
}

// Probably: forwards to a routine of the game-facing part.
int64 forward_to_game_query_1192d0(void) {
    return end_script_routine_wait();
}

// Checks every one of 32 mod tasks for completion.
int64 poll_mod_tasks(void) {
    int64 i, result;
    uint8 *pointer_1;

    pointer_1 = &script_threads_data_2c9ba0;
    for (i = 0; i != 32; ++i) {
        if (*pointer_1) {
            if (*((uint64 *)pointer_1 - 2))
                result = finish_mod_task(i);
        }
        pointer_1 += 96;
    }
    return result;
}

// Reads a task's state, logs bad endings and frees its slot.
int64 finish_mod_task(int arg_1) {
    int64 value_1, result, value_2;
    int *pointer_1;

    value_1 = 96LL * arg_1;
    result = release_reference_get_state((int *)((char *)&script_threads_data_2c9b90 + value_1),
                                         (int64)&script_threads_data_2c9b90 + value_1 + 32);
    if (!*(uint64 *)((char *)&script_threads_data_2c9b90 + value_1)) {
        if ((uint32)result == 5) {
            LOW8(value_2) = *(uint64 *)((char *)&script_threads_data_2c9b90 + value_1 + 64) == 0;
            pointer_1 = (int *)&script_threads_data_2ca798;
            if (!*(uint64 *)((char *)&script_threads_data_2c9b90 + value_1 + 64))
                pointer_1 = &script_threads_int_2ca794;
        } else {
            pointer_1 = (int *)&script_threads_data_2ca798;
            value_2 = 0;
        }
        ++*pointer_1;
        if ((uint32)result != 5 && *((uint8 *)&script_threads_data_2c9b90 + value_1 + 17)) {
            *((uint8 *)&script_threads_data_2c9b90 + value_1 + 50) = 5;
            pointer_1 = (int *)&script_threads_data_19e130;
            *(uint64 *)((char *)&script_threads_data_2c9b90 + value_1 + 64) = &script_threads_data_19e130;
            *(uint128 *)((char *)&script_threads_data_2c9b90 + value_1 + 72) = 0;
        }
        if ((uint8)value_2) {
            if (script_threads_int_2ca794 == 1 ||
                (result = 10 * (script_threads_int_2ca794 / 0xAu), (value_2 = script_threads_int_2ca794 % 0xAu) == 0))
                result = write_log_line_cc1cc(aTasksOfTheModF, (uint32)script_threads_int_2ca794, pointer_1, value_2);
        } else {
            result = write_log_line_cc1cc(aATaskTheModAsk, (uint32)result, pointer_1, value_2);
        }
        if (*((uint8 *)&script_threads_data_2c9b90 + value_1 + 18)) {
            *((uint8 *)&script_threads_data_2c9b90 + value_1 + 16) = 0;
            result = (int64)script_threads_data_2ca8a0;
            script_threads_data_2ca8a0[arg_1] = 0;
        }
    }
    return result;
}

// Fills tables of pointers used by the script task system.
void *init_task_tables(int64 arg_1) {
    Vec128 vector_1;
    int64 i, value_1;
    int128 wide_1, wide_2;
    void *result;
    uint128 buffer_1[2];

    vector_1 = mm_shuffle_epi32((Vec128)(uint64)(arg_1 + 17280), 68);
    for (i = 0; i != 4; ++i)
        buffer_1[i] = AS(uint128, vector_1);
    value_1 = arg_1 + 17408;
    wide_1 = buffer_1[0];
    wide_2 = buffer_1[1];
    AT(uint128, arg_1, 17680) = wide_2;
    AT(uint128, arg_1, 17664) = wide_1;
    AT(uint64, arg_1, 17696) = value_1;
    add_patched_game_range(0x4500u, 0x40u);
    script_threads_long_2ca7a0 = arg_1 + 17664;
    script_threads_long_2cbfb0 = (int64)&script_threads_data_2ca8a0;
    script_threads_int_2cbfbc = 8;
    script_threads_long_2cd530 = (int64)&script_threads_data_2ca9a0;
    result = &script_threads_data_2cc0c0;
    script_threads_long_2cd538 = (int64)&script_threads_long_2ca7a0;
    return result;
}

// Waits for a script program and collects its type tables for making things.
char *build_script_program_types(void) {
    int64 current_script_program, value_1, value_2, value_3, value_5, value_8, value_10, value_12, value_14;
    int current_routine_index, script_type_count, value_4, value_13;
    uint64 value_6, value_7, value_9, value_11;
    char *text_1;
    char *text_2;
    char *text_3;
    char *text_4;
    char *text_5;
    char *text_6;
    char *text_7;
    char *text_8;
    char *text_9;
    char *text_10;
    char *text_11;
    char *text_12;
    char *text_13;
    char *text_14;

    text_1 = 0;
    while (is_script_tick_running()) {
        advance_expected_frame();
        if (!(uint8)give_mods_frame_turn(0))
            return text_1;
    }
    current_script_program = get_current_script_program();
    if (!current_script_program)
        return 0;
    text_1 = (char *)current_script_program;
    if ((int)find_free_task_slot() < 0 || !(uint32)count_free_object_slots())
        return 0;
    current_routine_index = get_current_routine_index();
    if (current_routine_index >= 0)
        data_2c9a90[current_routine_index] = text_1;
    script_type_count = read_script_type_count(text_1, &value_12);
    if (!script_type_count)
        return 0;
    text_2 = (char *)&script_threads_data_2cd890;
    value_1 = 0;
    text_3 = (char *)&script_threads_data_2cd640;
    while (1) {
        text_4 = *(char **)((char *)&script_threads_data_2cd640 + value_1);
        if (!text_4 || text_4 == text_1)
            break;
        text_3 = (char *)&script_threads_data_2cd640 + value_1 + 2536;
        value_1 += 2536;
        text_2 += 2536;
        if (value_1 == 20288)
            return text_1;
    }
    value_2 = value_12;
    if (!text_4 || *((uint64 *)text_3 + 1) != value_12 || *((uint32 *)text_3 + 4) != script_type_count) {
        text_12 = text_2;
        *(uint64 *)((char *)&script_threads_data_2cd640 + value_1) = text_1;
        *((uint64 *)text_3 + 1) = value_2;
        text_14 = text_3;
        *((uint32 *)text_3 + 4) = script_type_count;
        value_3 = 0;
        text_5 = (char *)&script_threads_data_2cd818;
        text_6 = (char *)&script_threads_data_2cd7e8;
        text_7 = (char *)&script_threads_data_2cde90;
        text_8 = (char *)&script_threads_data_2cde90;
        value_14 = 0;
        do {
            text_13 = text_5;
            if (find_script_type_table(*(uint64 *)((char *)&script_threads_data_2cd640 + value_1),
                                       *(uint64 *)((char *)&script_threads_data_19e170 + value_3), &value_13)) {
                memcpy_import();
                text_9 = text_13;
                *(uint64 *)&text_13[value_1] = &text_8[value_1];
                value_4 = value_13;
                value_5 = (uint32)value_14;
                value_14 = (uint32)(value_14 + 1);
                value_5 *= 3;
                text_10 = text_14;
                *(uint64 *)&text_14[8 * value_5 + 592] = &text_6[value_1];
                *(uint64 *)&text_10[8 * value_5 + 600] = 0;
                *(uint32 *)&text_10[8 * value_5 + 608] = value_4;
                *(uint32 *)&text_10[8 * value_5 + 612] = value_4 + 1;
            } else {
                text_9 = text_13;
            }
            value_3 += 8;
            text_5 = text_9 + 56;
            text_6 += 56;
            text_8 += 136;
            text_7 += 136;
        } while (value_3 != 24);
        text_3 = text_14;
        LOW32(value_6) = value_14;
        write_log_line_cc1cc("script program %#llx: %u type tables; for making things, %u of %u",
                             *(uint64 *)((char *)&script_threads_data_2cd640 + value_1), *((uint32 *)text_14 + 4), value_14, 3);
        value_7 = *((uint32 *)text_3 + 4);
        if (*((uint32 *)text_3 + 4) && (uint32)value_6 <= 0x3F) {
            value_8 = *((uint64 *)text_3 + 1);
            value_6 = (uint32)value_6;
            text_11 = &text_12[24 * (uint32)value_6];
            value_9 = 1;
            value_10 = 0;
            do {
                value_11 = value_6++;
                *(uint64 *)&text_11[value_10 + 16] = *(uint64 *)(value_8 + value_10 + 16);
                *(uint128 *)&text_11[value_10] = AT(uint128, value_8, value_10);
                if (value_11 > 0x3E)
                    break;
                value_10 += 24;
            } while (value_9++ < value_7);
        }
        *((uint32 *)text_3 + 87) = value_6;
        *((uint64 *)text_3 + 44) = text_3 + 592;
    }
    return text_3 + 24;
}

// Picks a free or oldest finished slot among 32 tasks.
int64 find_free_task_slot(void) {
    int64 result, value_1;
    uint32 *pointer_1;

    result = 0xFFFFFFFFLL;
    pointer_1 = &script_threads_data_2c9ba4;
    value_1 = 0;
    while (*((uint8 *)pointer_1 - 4)) {
        if (!*(uint64 *)(pointer_1 - 5) &&
            ((int)result < 0 || *pointer_1 - *((uint32 *)&script_threads_data_2c9b90 + 24 * (uint32)result + 5) < 0))
            result = (uint32)value_1;
        ++value_1;
        pointer_1 += 24;
        if (value_1 == 32)
            return result;
    }
    return (uint32)value_1;
}

extern _UNKNOWN inside_5aa65;

// Starts a task only when an output pointer is given. Careful: it goes on inside of another function, and this C
// does not show what it hands over; the ELF uses the exact code.
int64 start_mod_task_if_output(int64 arg_1) {
    int64 value_1;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    if (!arg_1)
        continue_at(inside_5aa65);
    return start_mod_task((uint64 *)arg_1, value_1);
}

// Fills a free task slot, returns its handle and checks it at once.
int64 start_mod_task(uint64 *pointer_1, int64 arg_1) {
    int64 result, value_2, value_5;
    uint32 value_1;
    bool value_3;
    int value_4;
    int128 wide_1, wide_2;
    char *text_1;

    *pointer_1 = 0;
    result = find_free_task_slot();
    if ((int)result >= 0) {
        value_1 = result;
        LOW8(result) = hold_script_object_reference(arg_1, &wide_2);
        if ((uint8)result) {
            get_native_call_statistics(&wide_1);
            value_2 = 96LL * value_1;
            text_1 = (char *)&script_threads_data_2c9b90 + value_2;
            value_3 = 1;
            if (value_5 != 0x84FAC91ED5FE7B56LL && value_5 != 0xB5D931480F975EE7LL)
                value_3 = value_5 == 0xE964952958DEF7B3LL;
            value_4 = script_threads_int_2d2580++;
            *(uint128 *)text_1 = wide_2;
            text_1[16] = 1;
            text_1[17] = value_3;
            *((uint16 *)text_1 + 9) = 0;
            *((uint32 *)text_1 + 5) = value_4;
            AT(uint128, text_1, 24) = 0;
            AT(uint128, text_1, 40) = 0;
            AT(uint128, text_1, 56) = 0;
            AT(uint128, text_1, 72) = 0;
            *((uint64 *)text_1 + 11) = 0;
            script_threads_data_2ca8a0[value_1] = ((uint64)&script_threads_data_2c9b90 + value_2 + 32) | 0x100000000000000LL;
            *pointer_1 = (16 * value_1) | 0x80000002;
            return finish_mod_task(value_1);
        }
    }
    return result;
}

// Releases a task by handle, or marks it to be freed when done.
void release_mod_task(uint32 *pointer_1) {
    uint32 value_1;
    int64 value_2, value_3;

    if (pointer_1) {
        value_1 = (*pointer_1 >> 4) & 0xFFFFFF;
        if (value_1 <= 0x1F && ((16 * value_1) | 0x80000002) == *pointer_1) {
            value_2 = 96 * value_1;
            if (*((uint8 *)&script_threads_data_2c9b90 + value_2 + 16)) {
                value_3 = 96 * value_1;
                if (!*((uint8 *)&script_threads_data_2c9b90 + value_3 + 18)) {
                    *(uint64 *)pointer_1 = 0;
                    if (*((uint64 *)&script_threads_data_2c9b90 + 12 * value_1))
                        *((uint8 *)&script_threads_data_2c9b90 + value_3 + 18) = 1;
                    else
                        *((uint8 *)&script_threads_data_2c9b90 + value_2 + 16) = 0;
                    script_threads_data_2ca8a0[value_1] = 0;
                }
            }
        }
    }
}

// Sets up pointers and values in the game image for script updates.
int64 init_script_hook_fields(int64 arg_1) {
    int64 result;

    long_2d4a40 = arg_1;
    script_threads_int_2d4a88 = 1;
    AT(uint64, arg_1, 64942080) = arg_1 + 64942088;
    AT(uint64, long_2d4a40, 64942088) = &data_2d4a48;
    AT(uint64, long_2d4a40, 64942096) = arg_1 + 64942096;
    AT(uint16, long_2d4a40, 64942104) = 1;
    AT(uint8, long_2d4a40, 64942106) = 0;
    add_patched_game_range(0x3DEF000u, 0x40u);
    AT(uint32, long_2d4a40, 64930081) = -64912805;
    AT(uint32, long_2d4a40, 64930086) = -64912810;
    AT(uint32, long_2d4a40, 64930092) = 12009;
    AT(uint32, long_2d4a40, 64930099) = 12002;
    AT(uint32, long_2d4a40, 64930109) = 11967;
    AT(uint32, long_2d4a40, 64930117) = 11983;
    AT(uint32, long_2d4a40, 64930177) = 64;
    AT(uint32, long_2d4a40, 64930186) = 72;
    AT(uint32, long_2d4a40, 64930340) = 7640;
    AT(uint32, long_2d4a40, 64930379) = 7729;
    AT(uint32, long_2d4a40, 64938018) = -64920742;
    AT(uint32, long_2d4a40, 64938026) = 210;
    AT(uint32, long_2d4a40, 64938125) = 3967;
    AT(uint32, long_2d4a40, 64938262) = 3814;
    result = long_2d4a40;
    AT(uint32, long_2d4a40, 43962520) = 20967540;
    return result;
}

extern _UNKNOWN inside_5b3e1;

// Adds the turn for hooked mods unless it already exists. Careful: it goes on inside of another function, and
// this C does not show what it hands over; the ELF uses the exact code.
int64 start_mod_turn_if_needed(void) {
    int64 value_1, value_2, value_3, value_4, value_5, value_6;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    value_3 = 0;
    value_4 = 0;
    value_5 = 0;
    value_6 = 0;
    if (byte_2d5249)
        continue_at(inside_5b3e1);
    return start_mod_turn(value_3, value_4, value_1, value_2, value_5, value_6);
}

// Adds a frame turn for mods hooked into the game and logs if no room.
int64 start_mod_turn(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6) {
    int64 result;

    result = forward_two_argument_call(run_hooked_mod_turn, 0);
    byte_2d5249 = result;
    if (!JOIN16(result, script_threads_byte_2d5248)) {
        script_threads_byte_2d5248 = 1;
        return write_log_line_cc1cc(aNoRoomForTheTu_0);
    }
    return result;
}

// Every frame calls the script update, camera and player hooks of mods.
int64 run_hooked_mod_turn(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 main_thread_block, result, current_caller_mod_2, value_1;
    uint32 current_caller_mod;
    int current_caller_mod_3, current_caller_mod_4, value_2, value_3;
    const char *text_1;
    int buffer_1[11];

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    main_thread_block = get_main_thread_block();
    result = switch_thread_block_start(main_thread_block);
    if ((uint8)result) {
        forward_to_game_query_118d50();
        while (!(uint8)is_game_world_ready()) {
            result = give_mods_frame_turn(0);
            if (!(uint8)result)
                return result;
        }
        if (long_2d4a40 && AT(uint32, long_2d4a40, 43962520) != 20967540) {
            text_1 = aTheScriptUpdat;
        } else {
            text_1 = aTheCamera;
            if ((uint8)is_player_field_ready())
                text_1 = aPlayerPedId;
        }
        write_log_line_cc1cc("a mod hooked %s", text_1);
        do {
            if (long_2d4a40 && AT(uint32, long_2d4a40, 43962520) != 20967540) {
                find_redirect_target(43962519);
                current_caller_mod = find_current_caller_mod();
                current_caller_mod_2 = current_caller_mod;
                enter_mod_context(&value_2, current_caller_mod, 7);
                ((void (*)(int *, int64, int64, void *))(long_2d4a40 + 43962506))(&value_2, current_caller_mod_2, value_1, &data_2d4a48);
                leave_mod_context(&value_2);
            }
            if ((uint8)is_player_field_ready() && !(uint8)forward_to_game_query_118d70()) {
                find_redirect_target(72369319);
                current_caller_mod_3 = find_current_caller_mod();
                enter_mod_context(&value_3, current_caller_mod_3, 7);
                call_game_player_function();
                leave_mod_context(&value_3);
            }
            current_caller_mod_4 = 0;
            if ((uint8)is_camera_director_ready()) {
                find_redirect_target(69354583);
                current_caller_mod_4 = find_current_caller_mod();
            }
            enter_mod_context(buffer_1, current_caller_mod_4, 7);
            if (!(uint8)forward_to_game_query_118d70())
                run_camera_apply_if_ready();
            leave_mod_context(buffer_1);
            result = give_mods_frame_turn(0);
        } while ((uint8)result);
    }
    return result;
}

extern _UNKNOWN inside_5b5df;

// Tells whether the game's fields show that the world is set up. Careful: it goes on inside of another function,
// and this C does not show what it hands over; the ELF uses the exact code.
int64 is_game_world_ready(void) {
    int64 result;

    if (long_2d4a40 && AT(uint32, long_2d4a40, 43962520) != 20967540)
        continue_at(inside_5b5df);
    LOW8(result) = is_player_or_camera_ready();
    return result;
}

// True if either the player field or the camera is set up.
char is_player_or_camera_ready(void) {
    if ((uint8)is_player_field_ready())
        return 1;
    else
        return is_camera_director_ready();
}

// Probably: the card shows it only returns zero.
int64 get_crash_time_stamp(void) {
    snprintf_import();
    return 0;
}

// Returns the stored time adjustment value.
int64 get_time_adjustment(void) {
    return long_35d388;
}

// Returns the tick count plus the offset gained by skipped waits.
int64 get_mod_tick_count(void) {
    return script_threads_int_35d390 + (uint32)get_game_tick_time();
}

// Returns the milliseconds of waiting that were skipped.
int64 get_skipped_wait_time(void) {
    return (uint32)script_threads_int_35d390;
}

// Returns a microsecond counter that includes the adjustments.
int64 get_mod_microsecond_counter(void) {
    int64 value_1;
    uint64 value_2;

    value_1 = 1000LL * (uint32)get_game_tick_time();
    value_2 = long_35d388;
    snprintf_import();
    return 1000LL * (uint32)script_threads_int_35d390 + keep_counter_steady(script_threads_data_35d398, value_1, value_2, 0);
}

// Adjusts a counter so it never goes backwards.
uint64 keep_counter_steady(int64 *pointer_1, int64 arg_1, uint64 arg_2, uint64 arg_3) {
    int64 value_1, value_4, value_7;
    char value_2;
    uint64 value_3, result;
    int64 value_5, value_6;

    value_1 = *pointer_1;
    value_2 = *((uint8 *)pointer_1 + 32);
    if (arg_2 - 1 >= arg_3) {
        arg_2 = arg_3;
        if (value_1 == arg_1)
            arg_2 = pointer_1[1];
        if (!value_2)
            arg_2 = arg_3;
    }
    if (value_1 == arg_1 && value_2) {
        if (arg_2 <= pointer_1[1] + 250000) {
            value_3 = pointer_1[3];
        } else {
            value_3 = arg_2 - arg_1;
            pointer_1[3] = arg_2 - arg_1;
        }
    } else {
        value_4 = pointer_1[3];
        value_5 = arg_2 - (value_4 + arg_1);
        value_6 = value_5 + 31;
        if (value_5 >= 0)
            value_6 = arg_2 - (value_4 + arg_1);
        value_7 = value_6 >> 5;
        if (value_5 < -80000)
            value_7 = arg_2 - (value_4 + arg_1);
        if (value_5 >= 80001)
            value_7 = arg_2 - (value_4 + arg_1);
        if (!value_2)
            value_7 = arg_2 - (value_4 + arg_1);
        value_3 = value_4 + value_7;
        pointer_1[3] = value_3;
        *pointer_1 = arg_1;
        pointer_1[1] = arg_2;
        *((uint8 *)pointer_1 + 32) = 1;
    }
    result = value_3 + arg_1 + arg_3 - arg_2;
    if (result <= pointer_1[2])
        result = pointer_1[2];
    pointer_1[2] = result;
    return result;
}

// Creates a mod thread with a start function and queues it.
int64 create_mod_thread(int64 arg_1, int64 arg_2, uint8 arg_3) {
    int64 thread_block, thread_block_2, value_1, i;
    int current_caller_mod, value_3, value_4, value_5, value_6;
    bool value_2;

    if (script_threads_int_35d560 == 32)
        return 0;
    if (!long_35d3d0)
        create_thread_block();
    thread_block = create_thread_block();
    if (!thread_block)
        return 0;
    thread_block_2 = thread_block;
    AT(uint64, thread_block, 7864) = arg_1;
    AT(uint64, thread_block, 7872) = arg_2;
    AT(uint32, thread_block, 7832) = arg_3;
    current_caller_mod = find_current_caller_mod();
    AT(uint32, thread_block_2, 7880) = current_caller_mod;
    if (!current_caller_mod) {
        if (LOW32(long_203d40[0])) {
            value_1 = long_203d68;
            value_2 = value_1 == get_thread_block_pointer();
            value_3 = LOW8(long_203d40[0]);
            if (!value_2)
                value_3 = 0;
        } else {
            value_3 = 0;
        }
        AT(uint32, thread_block_2, 7880) = value_3;
    }
    value_4 = script_threads_int_35d560++;
    value_5 = value_4 + script_threads_int_35d670 + 31;
    value_6 = script_threads_int_35d670 + value_4;
    if (value_6 >= 0)
        value_5 = value_6;
    script_threads_data_35d570[value_6 - (value_5 & 0xFFFFFFE0)] = thread_block_2;
    if (!(uint8)forward_two_argument_call(run_next_queued_thread, 1)) {
        --script_threads_int_35d560;
        for (i = 0; i != 16; ++i) {
            free();
            *(uint64 *)(thread_block_2 + 8 * i + 6656) = 0;
        }
        AT(uint8, thread_block_2, 7836) = 0;
        return 0;
    }
    return thread_block_2;
}

// Takes the next waiting mod thread from the queue and runs it.
int64 run_next_queued_thread(void) {
    int64 result, main_thread_block, value_6, value_7, thread_block_pointer, thread_block_pointer_2, i, value_13, value_14, value_18,
        value_19, savedregs;
    int value_1, value_3, value_4, value_5, value_8, value_12, value_15, value_16, value_17, value_20, value_21, value_22;
    uint64 value_2, value_9, value_10, value_11;
    uint64 *pointer_1;
    uint8 *pointer_2;

    result = (uint32)script_threads_int_35d560;
    if (script_threads_int_35d560) {
        main_thread_block = script_threads_data_35d570[script_threads_int_35d670];
        value_1 = script_threads_int_35d670 + 32;
        if (script_threads_int_35d670 + 1 >= 0)
            value_1 = script_threads_int_35d670 + 1;
        value_2 = -(value_1 & 0xFFFFFFE0);
        script_threads_int_35d670 += value_2 + 1;
        --script_threads_int_35d560;
        result = switch_thread_block_start(main_thread_block);
        if ((uint8)result) {
            value_20 = mm_getcsr();
            script_threads_int_1ea788 = value_20;
            value_21 = 8064;
            mm_setcsr(0x1F80u);
            value_19 = main_thread_block;
            value_3 = AT(uint32, main_thread_block, 7816);
            value_4 = value_3 - 4096;
            value_5 = value_3 - 4093;
            if (value_4 >= 0)
                value_5 = value_4;
            value_6 = 5LL * (value_5 >> 2);
            (&script_threads_data_35d680)[value_6] = (int64 (*)(void))&savedregs;
            (&script_threads_data_35d680)[value_6 + 2] = (int64 (*)(void))&value_18;
            (&script_threads_data_35d680)[value_6 + 1] = (int64 (*)(void))&script_threads_data_696ab;
            value_7 = value_19;
            if (AT(uint32, value_19, 7832))
                give_mods_frame_turn(0);
            if (!AT(uint8, value_7, 7839)) {
                pointer_1 = (uint64 *)("VHST\x1B" + 2);
                call_tls_callbacks_start();
                value_8 = AT(uint32, value_7, 7880) | 0x200;
                thread_block_pointer = get_thread_block_pointer();
                value_9 = __rdtsc();
                if (long_203d68 == thread_block_pointer && (uint8)long_203d40) {
                    value_2 = value_9 - long_2a3250;
                    pointer_1 = data_2a3260;
                    data_2a3260[(uint32)(uint8)long_203d40 - 1] += value_9 - long_2a3250;
                    long_2056c8 += value_2;
                }
                long_2a3250 = value_9;
                long_203d68 = thread_block_pointer;
                LOW32(long_203d40) = value_8;
                HIGH32(long_203d40[0]) = value_8;
                AT(uint32, value_7, 7824) = (*(int64(**)(uint64 *, uint64, uint64, uint64))(value_7 + 7864))(pointer_1, value_2, value_9,
                                                                                                             AT(uint64, value_7, 7872));
                thread_block_pointer_2 = get_thread_block_pointer();
                value_10 = __rdtsc();
                if (long_203d68 == thread_block_pointer_2 && (uint8)long_203d40) {
                    value_11 = value_10 - long_2a3250;
                    data_2a3260[(uint32)(uint8)long_203d40 - 1] += value_10 - long_2a3250;
                    long_2056c8 += value_11;
                }
                long_2a3250 = value_10;
                long_203d68 = thread_block_pointer_2;
                LOW32(long_203d40) = 0;
                pointer_2 = (uint8 *)long_35d4d0;
                if (!long_35d4d0) {
                    pointer_2 = (uint8 *)long_35d3d0;
                    if (!long_35d3d0) {
                        create_thread_block();
                        pointer_2 = (uint8 *)long_35d3d0;
                    }
                }
                retire_fiber_data(pointer_2);
                call_tls_callbacks_start();
                forward_to_memory_routine(pointer_2);
                for (i = 0; i != 16; ++i) {
                    free();
                    *(uint64 *)&pointer_2[8 * i + 6656] = 0;
                }
                pointer_2[7837] = 1;
                if (pointer_2[7838])
                    pointer_2[7836] = 0;
                result = (uint32)script_threads_int_1ea788;
                value_22 = script_threads_int_1ea788;
                mm_setcsr(script_threads_int_1ea788);
                return result;
            }
            value_12 = AT(uint32, value_7, 7824);
            value_13 = long_35d4d0;
            value_14 = long_35d3d0;
            if (!long_35d4d0) {
                if (long_35d3d0)
                    goto LABEL_33;
                create_thread_block();
                value_14 = long_35d3d0;
                value_13 = long_35d3d0;
            }
            if (!value_14) {
                create_thread_block();
                value_14 = long_35d3d0;
            }
            if (value_13 != value_14) {
                AT(uint32, value_13, 7824) = value_12;
                value_15 = AT(uint32, value_13, 7816);
                value_16 = value_15 - 4096;
                value_17 = value_15 - 4093;
                if (value_16 >= 0)
                    value_17 = value_16;
                return ((long (*)())(&script_threads_data_35d680)[5 * (value_17 >> 2) + 1])();
            }
            while (1)
            LABEL_33:
                give_mods_frame_turn(0);
        }
    }
    return result;
}

// Lets the mod threads run for a frame and logs long stalls. Careful: this C does not know where the original
// gets rdx from; the ELF uses the exact code.
int64 give_mods_frame_turn(uint32 arg_1) {
    int64 result, value_1, script_tick_count, value_3, script_tick_count_2, value_4, value_15, value_16, value_17;
    uint64 value_2, value_18, value_20, value_22;
    Vec128 si128, vector_10, vector_11;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9;
    double amount_1;
    int value_5, value_6, value_7, value_8, value_13, value_14, value_19, value_21, value_23, value_24;
    uint32 value_9, value_11, value_12, value_25;
    char sleep, sleep_2, is_large_window_active_2, is_input_event_recent_2;
    uint8 value_10;
    int128 wide_1;

    // Never set in the original either: leftovers of the registers.
    value_3 = 0;
    if (script_threads_long_35e818 && long_35d4d0 == script_threads_long_35e818)
        leave_mod_turn(0);
    if (is_running_on_signal_stack())
        return 0;
    value_1 = long_35d4d0;
    if (!long_35d4d0) {
        value_1 = long_35d3d0;
        if (!long_35d3d0) {
            create_thread_block();
            value_1 = long_35d3d0;
        }
    }
    get_frame_timing_report(&vector_10);
    wide_1 = 0;
    snprintf_import();
    value_2 = 1000000 * wide_1 + DWORD2(wide_1) - long_35d388;
    script_tick_count = get_script_tick_count();
    if (script_threads_int_35e860 != 6) {
        script_tick_count_2 = script_tick_count;
        value_4 = value_3;
        if ((uint32)(script_tick_count - script_threads_long_35e850) >= 0x258) {
            ++script_threads_int_35e860;
            write_log_line_cc1cc("turns of the mods: %u frames; in %u inside their script, with its program for making cars and people "
                                 "there, in %u another script stood in, and %u were lost",
                                 HIGH32(script_tick_count) + script_tick_count -
                                     (HIGH32(script_threads_long_35e850) + script_threads_long_35e850),
                                 HIGH32(value_3) - HIGH32(script_threads_long_35e858), value_3 - script_threads_long_35e858,
                                 HIGH32(script_tick_count) - HIGH32(script_threads_long_35e850));
            script_threads_long_35e850 = script_tick_count_2;
            script_threads_long_35e858 = value_4;
        }
    }
    if (value_2 >= 0x7A120 && vector_10.m128i_i64[1] && script_threads_int_35e848 != 20) {
        ++script_threads_int_35e848;
        si128 = mm_load_si128((const Vec128 *)&block_16b380);
        vector_1 = mm_sub_pd((Vec128)mm_unpacklo_epi32((Vec128)value_2, si128), (Vec128)block_16b100);
        amount_1 = mm_hadd_pd(vector_1, vector_1).m128d_f64[0];
        vector_2 = mm_sub_pd((Vec128)mm_unpacklo_epi32(mm_loadl_epi64(&vector_10), si128), (Vec128)block_16b100);
        vector_3 = mm_sub_pd((Vec128)mm_unpacklo_epi32((Vec128)vector_10.m128i_u64[1], si128), (Vec128)block_16b100);
        vector_3.m128d_f64[0] = mm_hadd_pd(vector_3, vector_3).m128d_f64[0];
        value_5 = (int)(mm_hadd_pd(vector_2, vector_2).m128d_f64[0] * amount_1 / vector_3.m128d_f64[0] / *(double *)&long_16d310);
        vector_4 = mm_sub_pd((Vec128)mm_unpacklo_epi32(mm_loadl_epi64(&vector_11), si128), (Vec128)block_16b100);
        write_log_line_cc1cc(
            "the mod stopped the game for %u ms: %u natives, %u ms; the longest, %016llx, %u times, %u ms", value_2 / 0x3E8, value_13,
            value_5, value_15, value_14,
            (int)(mm_hadd_pd(vector_4, vector_4).m128d_f64[0] * amount_1 / vector_3.m128d_f64[0] / *(double *)&long_16d310));
        vector_5 = mm_sub_pd((Vec128)mm_unpacklo_ps((Vec128)value_18, (Vec128)block_16b380), (Vec128)block_16b100);
        vector_6 = mm_sub_pd((Vec128)mm_unpacklo_ps((Vec128)vector_10.m128i_u64[1], (Vec128)block_16b380), (Vec128)block_16b100);
        vector_6.m128d_f64[0] = mm_hadd_pd(vector_6, vector_6).m128d_f64[0];
        value_6 = (int)(mm_hadd_pd(vector_5, vector_5).m128d_f64[0] * amount_1 / vector_6.m128d_f64[0] / *(double *)&long_16d310);
        vector_7 = mm_sub_pd((Vec128)mm_unpacklo_ps((Vec128)value_20, (Vec128)block_16b380), (Vec128)block_16b100);
        value_7 = (int)(mm_hadd_pd(vector_7, vector_7).m128d_f64[0] * amount_1 / vector_6.m128d_f64[0] / *(double *)&long_16d310);
        vector_8 = mm_sub_pd((Vec128)mm_unpacklo_ps((Vec128)value_22, (Vec128)block_16b380), (Vec128)block_16b100);
        value_8 = (int)(mm_hadd_pd(vector_8, vector_8).m128d_f64[0] * amount_1 / vector_6.m128d_f64[0] / *(double *)&long_16d310);
        vector_9 = mm_sub_pd((Vec128)mm_unpacklo_ps((Vec128)vector_11.m128i_u64[1], (Vec128)block_16b380), (Vec128)block_16b100);
        write_log_line_cc1cc(
            "outside of natives: texts %u ms (%u times), memory queries %u ms (%u), faults handled %u ms (%u); longest without a native, "
            "%u ms, between %016llx and %016llx",
            value_6, value_19, value_7, value_21, value_8, value_23,
            (int)(mm_hadd_pd(vector_9, vector_9).m128d_f64[0] * amount_1 / vector_6.m128d_f64[0] / *(double *)&long_16d310), value_16,
            value_17);
    }
    vector_10.m128i_i32[0] = mm_getcsr();
    value_9 = vector_10.m128i_i32[0];
    LOW32(wide_1) = script_threads_int_1ea788;
    mm_setcsr(script_threads_int_1ea788);
    clear_menu_busy_flag();
    sleep = sleep_or_keep_waiting(arg_1);
    value_24 = mm_getcsr();
    script_threads_int_1ea788 = value_24;
    value_25 = value_9;
    mm_setcsr(value_9);
    if (sleep) {
        do {
            value_10 = 1;
            if (!AT(uint32, value_1, 7832))
                break;
            if (AT(uint8, value_1, 7839))
                break;
            vector_10.m128i_i32[0] = mm_getcsr();
            value_11 = vector_10.m128i_i32[0];
            LOW32(wide_1) = script_threads_int_1ea788;
            mm_setcsr(script_threads_int_1ea788);
            clear_menu_busy_flag();
            value_10 = 0;
            sleep_2 = sleep_or_keep_waiting(0);
            value_24 = mm_getcsr();
            script_threads_int_1ea788 = value_24;
            value_25 = value_11;
            mm_setcsr(value_11);
        } while (sleep_2);
    } else {
        value_10 = 0;
    }
    LOW8(result) = restore_thread_block_after_turn((uint64 *)value_1, value_10);
    if (AT(uint8, value_1, 7839) && !AT(uint8, value_1, 7837)) {
        ((void (*)(uint64))inside_69860)(AT(uint32, value_1, 7824));
        is_large_window_active_2 = is_large_window_active();
        is_input_event_recent_2 = is_input_event_recent();
        value_12 = 11000;
        if (is_input_event_recent_2)
            value_12 = 40000;
        result = 0;
        if (is_large_window_active_2)
            result = value_12;
        if (script_threads_int_1ea770 > (uint32)result)
            return (uint32)script_threads_int_1ea770;
    }
    return result;
}

extern _UNKNOWN data_1ea774;

// Checks now and then how long a mod has run and yields.
int64 yield_if_running_too_long(void) {
    uint64 value_1, value_3, value_4, value_6;
    int64 result, value_2, value_5, savedregs;
    char is_large_window_active_2, is_input_event_recent_2, is_large_window_active_3;
    uint32 value_7, value_8, value_9, value_10;

    value_1 = __rdtsc();
    result = value_1 - script_threads_long_35db80;
    if (value_1 - script_threads_long_35db80 >= 0x10000) {
        script_threads_long_35db80 = value_1;
        result = script_threads_long_35e818;
        value_2 = long_35d4d0;
        if (!script_threads_long_35e818 || long_35d4d0 != script_threads_long_35e818) {
            result = long_35d3d0;
            if (!long_35d4d0) {
                if (long_35d3d0)
                    return result;
                create_thread_block();
                result = long_35d3d0;
                value_2 = long_35d3d0;
            }
            if (!result) {
                create_thread_block();
                result = long_35d3d0;
            }
            if (value_2 != result) {
                snprintf_import();
                value_3 = -long_35d388;
                is_large_window_active_2 = is_large_window_active();
                is_input_event_recent_2 = is_input_event_recent();
                value_4 = 11000;
                if (is_input_event_recent_2)
                    value_4 = 40000;
                if (!is_large_window_active_2)
                    value_4 = 0;
                result = (uint32)script_threads_int_1ea770;
                if (script_threads_int_1ea770 > (uint32)value_4)
                    value_4 = (uint32)script_threads_int_1ea770;
                if (value_3 > value_4) {
                    value_5 = long_35d388;
                    is_large_window_active_3 = is_large_window_active();
                    result = give_mods_frame_turn(0);
                    if (!is_large_window_active_3) {
                        if ((uint8)result) {
                            value_6 = long_35d388 - value_5;
                            savedregs = (int64)&savedregs;
                            if (value_6 >= 0xFA0) {
                                value_7 = 100000;
                                if (value_6 < 0x186A0)
                                    value_7 = long_35d388 - value_5;
                                value_8 = value_7;
                                if (*(uint32 *)data_1ea774 - 1 < value_7)
                                    value_8 = *(uint32 *)data_1ea774 + *(uint32 *)data_1ea774 / 0x64u;
                                *(uint32 *)data_1ea774 = value_8;
                                value_9 = value_8 / 3;
                                if (value_8 + value_8 / 0xA >= value_7)
                                    value_10 = script_threads_int_1ea770 + 1000;
                                else
                                    value_10 = 2 * script_threads_int_1ea770 / 3u;
                                if (value_10 < value_9)
                                    value_9 = value_10;
                                result = 2000;
                                if (value_9 >= 0x7D1)
                                    result = value_9;
                                script_threads_int_1ea770 = result;
                            }
                        }
                    }
                }
            }
        }
    }
    return result;
}

// Slows a mod thread that polls without sleeping.
void throttle_busy_polling_thread(void) {
    int64 value_1, value_2;
    uint64 value_3;
    const char **module;
    const char *text_1;

    value_1 = long_35d4d0;
    if (!long_35d4d0) {
        value_1 = long_35d3d0;
        if (!long_35d3d0) {
            create_thread_block();
            value_1 = long_35d3d0;
        }
    }
    if (AT(uint64, value_1, 7864) && (!script_threads_long_35e818 || long_35d4d0 != script_threads_long_35e818)) {
        ++AT(uint32, value_1, 7840);
        snprintf_import();
        if ((uint64)-long_35d388 >= 0x3E9) {
            if (AT(uint32, value_1, 7840) >= 0x65u) {
                value_2 = script_threads_long_35db88;
                value_3 = AT(uint32, value_1, 7880);
                if (!_bittest64(&value_2, value_3)) {
                    script_threads_long_35db88 |= 1LL << value_3;
                    module = (const char **)find_module_by_address();
                    if (module)
                        text_1 = *module;
                    else
                        text_1 = aAMod;
                    write_log_line_cc1cc("a thread of %s polls without Sleep: it gets 1 ms of each frame", text_1);
                }
            }
            if ((uint8)give_mods_frame_turn(0))
                AT(uint32, value_1, 7840) = 0;
        }
    }
}

// Stores why the turn ended and jumps back to the game.
void __noreturn leave_mod_turn(char arg_1) {
    script_threads_byte_35e830 = arg_1;
    store_stack_frame_pointer((uint64 *)&script_threads_block_35e838 + 1, script_threads_block_35e838);
    BUG();
}

// Restores thread records and the thread block after a switch.
char restore_thread_block_after_turn(uint64 *main_thread_block, int64 arg_1) {
    char value_1;
    int64 value_2, thread_block_pointer, thread_block_pointer_2;
    int value_3;
    uint64 value_4, value_5, value_6, value_7;

    value_1 = arg_1;
    if ((uint32)long_203d40) {
        value_2 = long_203d68;
        value_3 = 0;
        if (value_2 == get_thread_block_pointer())
            value_3 = long_203d40;
    } else {
        value_3 = 0;
    }
    thread_block_pointer = get_thread_block_pointer();
    value_4 = __rdtsc();
    if (long_203d68 == thread_block_pointer && (uint8)long_203d40) {
        value_5 = value_4 - long_2a3250;
        data_2a3260[(uint32)(uint8)long_203d40 - 1] += value_4 - long_2a3250;
        long_2056c8 += value_5;
    }
    long_2a3250 = value_4;
    long_203d68 = thread_block_pointer;
    LOW32(long_203d40) = 0;
    poll_mod_tasks();
    build_vehicle_part_catalogue();
    update_pad_actions_if_ready();
    update_timer_field_if_ready();
    ((void (*)(void))inside_5ba4d)();
    hook_pause_menu();
    start_pose_turn_if_hooked();
    update_camera_without_mod_turn();
    update_builtin_modules();
    check_lock_free_to_flag();
    thread_block_pointer_2 = get_thread_block_pointer();
    value_6 = __rdtsc();
    if (long_203d68 == thread_block_pointer_2 && (uint8)long_203d40) {
        value_7 = value_6 - long_2a3250;
        data_2a3260[(uint32)(uint8)long_203d40 - 1] += value_6 - long_2a3250;
        long_2056c8 += value_7;
    }
    long_2a3250 = value_6;
    long_203d68 = thread_block_pointer_2;
    LOW32(long_203d40) = value_3;
    if (value_3)
        HIGH32(long_203d40[0]) = value_3;
    return value_1 & switch_thread_block_start(main_thread_block);
}

// Queues a call for the game's script thread and returns its success.
char run_call_on_script_thread(uint32 arg_1, int64 arg_2, int64 arg_3) {
    char argument_game_call, value_1;
    uint64 buffer_1[2];

    buffer_1[0] = arg_2;
    buffer_1[1] = arg_3;
    value_1 = 0;
    argument_game_call = forward_four_argument_game_call(return_zero_task_result, arg_1, run_mod_script_turn, buffer_1);
    return (value_1 != 0) & argument_game_call;
}

// Returns zero.
uint64 return_zero_task_result(void) {
    snprintf_import();
    return 0;
}

// Waits, yielding as needed, until a test succeeds or time runs out.
int64 wait_until_condition_true(int64 (*pointer_1)(int64), int64 arg_1, uint32 arg_2) {
    int64 value_1, i, value_7;
    int game_tick_time, value_2, game_tick_time_2, value_8, value_9, value_10, value_11;
    char value_3, value_5, check_thread_can_switch_2, give_mods_frame_turn_2;
    uint32 value_4, value_6;

    value_1 = long_35d4d0;
    if (!long_35d4d0) {
        value_1 = ((int64 *)&long_35d3d0)[0];
        if (!((int64 *)&long_35d3d0)[0]) {
            create_thread_block();
            value_1 = ((int64 *)&long_35d3d0)[0];
        }
    }
    game_tick_time = get_game_tick_time();
    value_2 = script_threads_int_35d390;
    value_3 = pointer_1(arg_1);
    LOW8(value_4) = 1;
    if (!value_3) {
        value_9 = game_tick_time + value_2;
        value_11 = game_tick_time + value_2 + arg_2;
        value_5 = 0;
        while (1) {
            if (arg_2 == -1) {
                AT(uint16, value_1, 7844) = 1;
                AT(uint32, value_1, 7848) = value_11;
            } else {
                game_tick_time_2 = get_game_tick_time();
                value_6 = script_threads_int_35d390;
                if (script_threads_int_35d390 + game_tick_time_2 - value_9 >= arg_2)
                    return 0;
                AT(uint8, value_1, 7844) = 1;
                AT(uint8, value_1, 7845) = arg_2 != -1;
                AT(uint32, value_1, 7848) = value_11;
                if (value_6 <= (uint32)0x927BBLL + 4 && script_threads_int_35d560 <= 0) {
                    if ((uint8)check_thread_can_switch(value_1)) {
                        value_10 = AT(uint32, value_1, 7848) - (script_threads_int_35d390 + get_game_tick_time());
                        if (value_10 > 0) {
                            for (i = 0; i != 32; ++i) {
                                value_7 = ((int64 *)&long_35d3d0)[i];
                                if (value_7 != value_1) {
                                    check_thread_can_switch_2 = check_thread_can_switch(((int64 *)&long_35d3d0)[i]);
                                    if (value_5 && check_thread_can_switch_2) {
                                        if (!AT(uint8, value_7, 7844) ||
                                            AT(uint8, value_7, 7845) && AT(uint32, value_7, 7848) - AT(uint32, value_1, 7848) < 0)
                                            goto LABEL_28;
                                    } else if (check_thread_can_switch_2) {
                                        goto LABEL_28;
                                    }
                                }
                            }
                            if (value_5 || script_threads_int_35e870 <= 7) {
                                value_8 = script_threads_int_35e870 + 1;
                                if (value_5)
                                    value_8 = 1;
                                script_threads_int_35d390 += value_10;
                                script_threads_int_35e870 = value_8;
                                AT(uint8, value_1, 7844) = 0;
                                value_5 = 0;
                                goto LABEL_29;
                            }
                        }
                    }
                }
            }
        LABEL_28:
            give_mods_frame_turn_2 = give_mods_frame_turn(0);
            AT(uint8, value_1, 7844) = 0;
            value_5 = 1;
            if (!give_mods_frame_turn_2)
                return 0;
        LABEL_29:
            if ((uint8)pointer_1(arg_1)) {
                LOW8(value_4) = 1;
                return value_4;
            }
        }
    }
    return value_4;
}

// Repeats a test, giving up the turn until it succeeds or times out.
char block_thread_until_ready(int64 (*pointer_1)(int64), int64 arg_1, uint32 arg_2) {
    int64 value_1, value_4;
    char value_2, result, is_input_event_recent_2, wait, is_large_window_active_2;
    uint64 value_3;
    int value_5, value_7, value_10, value_11, value_14;
    uint32 value_6, value_8, value_12, value_13;
    bool value_9;
    uint8 forward_to_game_query;

    value_1 = long_35d4d0;
    if (!long_35d4d0) {
        value_1 = long_35d3d0;
        if (!long_35d3d0) {
            create_thread_block();
            value_1 = long_35d3d0;
        }
    }
    value_2 = pointer_1(arg_1);
    result = 1;
    if (!value_2) {
        if (script_threads_long_35e818 && long_35d4d0 == script_threads_long_35e818)
            leave_mod_turn(0);
        if (is_running_on_signal_stack()) {
            return 0;
        } else {
            snprintf_import();
            value_3 = -long_35d388;
            value_4 = long_35d3d0;
            if (!long_35d3d0) {
                create_thread_block();
                value_4 = long_35d3d0;
            }
            if (value_1 == value_4)
                goto LABEL_22;
            is_large_window_active_2 = is_large_window_active();
            is_input_event_recent_2 = is_input_event_recent();
            value_5 = 11000;
            if (is_input_event_recent_2)
                value_5 = 40000;
            value_6 = 0;
            if (is_large_window_active_2)
                value_6 = value_5;
            if (script_threads_int_1ea770 > value_6)
                value_6 = script_threads_int_1ea770;
            if (value_3 >= value_6 >> 1 || (value_7 = AT(uint32, value_1, 7856), value_7 <= 0) ||
                (value_8 = AT(uint32, value_1, 7852), value_9 = value_8 < arg_2, value_10 = value_8 - arg_2, value_9)) {
            LABEL_22:
                value_11 = script_threads_int_35d390 + get_game_tick_time();
                wait = wait_until_condition_true(pointer_1, arg_1, arg_2);
                value_12 = script_threads_int_35d390 + get_game_tick_time() - value_11;
                value_9 = value_12 < arg_2;
                value_13 = value_12 - arg_2;
                if (value_9)
                    value_13 = 0;
                value_14 = 33;
                if (value_13 < 0x21)
                    value_14 = value_13;
                AT(uint32, value_1, 7852) = value_14;
                AT(uint32, value_1, 7856) = 2;
                return wait;
            } else {
                AT(uint32, value_1, 7852) = value_10;
                AT(uint32, value_1, 7856) = value_7 - 1;
                mm_setcsr(script_threads_int_1ea788);
                clear_menu_busy_flag();
                forward_to_game_query = forward_to_game_query_1192d0();
                script_threads_int_1ea788 = mm_getcsr();
                mm_setcsr(mm_getcsr());
                restore_thread_block_after_turn((uint64 *)value_1, forward_to_game_query);
                long_35d388 -= value_3;
                return pointer_1(arg_1);
            }
        }
    }
    return result;
}

// Entry on the game's script thread that sets up the mod thread and runs it.
char run_mod_script_turn(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 thread_block, value_2, value_3, value_5, value_6, value_7, thread_block_pointer, value_11;
    bool value_1;
    uint64 value_4, value_9, value_10;
    int value_8;
    char result;
    uint64 buffer_1[6];

    script_threads_block_35e820 = *(uint128 *)arg_1;
    script_threads_byte_35e830 = 0;
    script_threads_block_35e838 = 0;
    thread_block = script_threads_long_35e818;
    if (!script_threads_long_35e818) {
        thread_block = create_thread_block();
        script_threads_long_35e818 = thread_block;
        if (thread_block)
            AT(uint8, thread_block, 7837) = 1;
        else
            thread_block = 0;
    }
    value_1 = 1;
    if (!script_threads_long_35e868) {
        script_threads_long_35e868 = allocate_guarded_mod_stack((uint64)0x7FFFALL + 6);
        thread_block = script_threads_long_35e818;
        value_1 = script_threads_long_35e868 != 0;
    }
    buffer_1[0] = 0;
    if (value_1 && thread_block && long_35d3c0 && !(uint32)((long (*)())long_35d3c0)(130, buffer_1, arg_3)) {
        value_2 = long_35d4d0;
        value_3 = long_35d388;
        if ((uint8)switch_thread_block_start(script_threads_long_35e818)) {
            value_4 = script_threads_long_35e868 & 0xFFFFFFFFFFFFFFF0LL;
            AT(uint64, value_4, 524280) = 0;
            AT(uint64, value_4, 524272) = jump_back_to_game;
            value_5 = value_4 + 524224;
            AT(uint128, value_4, 524224) = 0;
            AT(uint128, value_4, 524240) = 0;
            AT(uint128, value_4, 524256) = 0;
            if ((uint32)long_203d40) {
                value_11 = value_3;
                value_6 = value_2;
                value_7 = long_203d68;
                value_8 = 0;
                if (value_7 == get_thread_block_pointer())
                    value_8 = long_203d40;
                value_2 = value_6;
                value_3 = value_11;
            } else {
                value_8 = 0;
            }
            store_stack_frame_pointer(&script_threads_block_35e838, value_5);
            thread_block_pointer = get_thread_block_pointer();
            value_9 = __rdtsc();
            if (long_203d68 == thread_block_pointer && (uint8)long_203d40) {
                value_10 = value_9 - long_2a3250;
                data_2a3260[(uint32)(uint8)long_203d40 - 1] += value_9 - long_2a3250;
                long_2056c8 += value_10;
            }
            long_2a3250 = value_9;
            long_203d68 = thread_block_pointer;
            LOW32(long_203d40) = value_8;
            if (value_8)
                HIGH32(long_203d40[0]) = value_8;
            ((long (*)())long_35d3c0)(131, buffer_1, value_9);
            long_35e7f8 = 0;
        }
        long_35d4d0 = value_2;
        long_35d388 = value_3;
    }
    result = script_threads_byte_35e830;
    AT(uint8, arg_1, 16) = script_threads_byte_35e830;
    return result;
}

// Calls the saved return function.
void __noreturn jump_back_to_game(void) {
    script_threads_block_35e820(*(&script_threads_block_35e820 + 1));
    leave_mod_turn(1);
}

// Tells whether another thread block may be switched to.
int64 check_thread_can_switch(int64 arg_1) {
    int64 result;

    result = 0;
    if (arg_1 && long_35d3d0 != arg_1) {
        if (AT(uint8, arg_1, 7836) && !AT(uint8, arg_1, 7837))
            LOW8(result) = is_thread_not_finished(arg_1);
        else
            return 0;
    }
    return result;
}

// Returns the opposite of a thread state test.
char is_thread_not_finished(int64 arg_1) {
    return is_module_at_address_flagged() ^ 1;
}

// Probably: returns a fixed table of pointers.
char ***get_thread_export_table(void) {
    return &script_threads_pointer_1ea790;
}

// Tells whether the caller is on the game's script thread.
int64 is_on_script_thread(void) {
    int64 result;

    LOW8(result) = is_tick_claimed();
    return result;
}

// Script thread loop that keeps updating until told to stop.
int64 run_pause_menu_script(void) {
    int64 main_thread_block, result;

    main_thread_block = get_main_thread_block();
    for (result = switch_thread_block_start(main_thread_block); (uint8)result; result = give_mods_frame_turn(0))
        ;
    return result;
}

// Starts the worker script once and queues a request with a ticket.
int64 queue_spawn_request(int128 *pointer_1) {
    char forward_two_argument_call_2;
    int64 i;
    uint32 value_1;
    int128 wide_1, wide_2, wide_3;
    uint8 *pointer_2;

    if (script_threads_byte_3b5f12) {
        forward_two_argument_call_2 = script_threads_byte_3b5f11;
    } else {
        forward_two_argument_call_2 = forward_two_argument_call(run_spawn_request_thread, 0);
        script_threads_byte_3b5f11 = forward_two_argument_call_2;
        script_threads_byte_3b5f12 = 1;
    }
    if (!forward_two_argument_call_2)
        return 0;
    pointer_2 = 0;
    for (i = 0; i != 4096; i += 64) {
        value_1 = *(uint32 *)&data_3b5f20[i];
        if (!value_1) {
            pointer_2 = &data_3b5f20[i];
            goto LABEL_15;
        }
        if (!data_3b5f20[i + 12] && *(uint32 *)&data_3b5f20[i + 8] != 1 && (!pointer_2 || value_1 < *(uint32 *)pointer_2))
            pointer_2 = &data_3b5f20[i];
    }
    if (!pointer_2)
        return 0;
LABEL_15:
    wide_1 = *pointer_1;
    wide_2 = pointer_1[1];
    wide_3 = pointer_1[2];
    *((uint128 *)pointer_2 + 3) = pointer_1[3];
    *((uint128 *)pointer_2 + 2) = wide_3;
    *((uint128 *)pointer_2 + 1) = wide_2;
    *(uint128 *)pointer_2 = wide_1;
    *(uint32 *)pointer_2 = ++script_threads_int_3b5f14;
    *((uint32 *)pointer_2 + 2) = 1;
    return (uint32)script_threads_int_3b5f14;
}

// Script thread that carries out queued spawn and weapon requests.
void __noreturn run_spawn_request_thread(char *text_1, int128 *pointer_1) {
    int64 i, value_1;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7;
    int spawn_third_model_kind_2;
    bool value_3;
    uint8 *pointer_2;
    uint8 *pointer_3;
    int64 (*value_2)(char *, int128 *, uint64, uint128 *);
    uint128 buffer_1[4];

    pointer_2 = 0;
    pointer_3 = data_3b5f20;
    while (1) {
        for (i = 0; i != 4096; i += 64) {
            value_1 = *(uint32 *)&data_3b5f20[i];
            if ((uint32)value_1 && *((uint32 *)pointer_3 + 2) == 1 && (!pointer_2 || (uint32)value_1 < *(uint32 *)pointer_2))
                pointer_2 = pointer_3;
            pointer_3 = &data_3b5f20[i + 64];
        }
        if (pointer_2) {
            wide_1 = *(uint128 *)pointer_2;
            wide_2 = *((uint128 *)pointer_2 + 1);
            wide_3 = *((uint128 *)pointer_2 + 2);
            buffer_1[0] = *((uint128 *)pointer_2 + 3);
            wide_7 = wide_3;
            wide_6 = wide_2;
            wide_5 = wide_1;
            wide_4 = 0;
            switch (BYTE4(wide_1)) {
            case 0:
                text_1 = (char *)wide_6;
                pointer_1 = &wide_4;
                spawn_third_model_kind_2 = ((int64 (*)())spawn_third_model_kind)(
                    wide_6, &wide_4, value_1, pointer_3, *((double *)&wide_6 + 1), *(double *)&wide_7, *((float *)&wide_7 + 2));
                goto LABEL_18;
            case 1:
                text_1 = (char *)wide_6;
                pointer_1 = &wide_4;
                spawn_third_model_kind_2 = spawn_model_with_heading(wide_6, &wide_4, AS(vec_f4, (Vec128) * ((uint64 *)&wide_6 + 1)),
                                                                    AS(vec_f4, (Vec128)(uint64)wide_7), *((float *)&wide_7 + 2));
                goto LABEL_18;
            case 2:
                text_1 = (char *)wide_6;
                pointer_1 = &wide_4;
                spawn_third_model_kind_2 = ((int64 (*)())spawn_model_without_heading)(wide_6, &wide_4, value_1, pointer_3,
                                                                                      *((double *)&wide_6 + 1), *(double *)&wide_7);
                goto LABEL_18;
            case 3:
                if (script_threads_byte_3b6f28 == 1) {
                    value_2 = (int64 (*)(char *, int128 *, uint64, uint128 *))script_threads_long_3b6f20;
                } else {
                    text_1 = aGiveweapon;
                    value_2 = (int64 (*)(char *, int128 *, uint64, uint128 *))find_script_api_function(aGiveweapon);
                    script_threads_long_3b6f20 = (int64)value_2;
                    script_threads_byte_3b6f28 = 1;
                }
                spawn_third_model_kind_2 = value_2(text_1, pointer_1, (uint32)wide_6, buffer_1);
            LABEL_18:
                value_3 = spawn_third_model_kind_2 != 0;
                break;
            default:
                value_3 = 0;
                break;
            }
            if (*(uint32 *)pointer_2 == (uint32)wide_5) {
                *((uint128 *)pointer_2 + 3) = wide_4;
                *((uint32 *)pointer_2 + 2) = value_3 ^ 3;
            }
        } else {
            text_1 = 0;
            give_mods_frame_turn(0);
        }
        pointer_3 = data_3b5f20;
        pointer_2 = 0;
    }
}

// Stores addresses and offsets for reading the game's script engine.
int64 set_script_engine_layout(int64 arg_1) {
    int64 result;
    int128 wide_1, wide_2;

    result = AT(uint64, arg_1, 48);
    script_threads_long_3f4280 = result;
    wide_1 = *(uint128 *)arg_1;
    wide_2 = AT(uint128, arg_1, 16);
    script_threads_block_3f4270 = AT(uint128, arg_1, 32);
    script_threads_block_3f4260 = wide_2;
    script_threads_block_3f4250 = wide_1;
    return result;
}

// Writes the ids or names of running script threads to a buffer.
int64 list_running_scripts(int64 arg_1, int64 arg_2, int arg_3) {
    int64 value_1, value_3, value_6, value_7, value_8;
    uint16 value_2;
    int value_4, value_5, value_9;
    int64 *pointer_1;
    int64 *pointer_2;

    value_9 = 0;
    if ((uint64)script_threads_block_3f4250) {
        memcpy_import();
        value_1 = value_8;
        if ((uint64)(value_8 - 0x10000) >> 16 <= 0x7FFFFFFE && (value_8 & 7) == 0) {
            memcpy_import();
            if ((uint16)value_8) {
                value_2 = 256;
                if ((uint16)value_8 < 0x100u)
                    value_2 = value_8;
                value_3 = value_2;
                value_9 = 0;
                pointer_1 = &value_8;
                do {
                    memcpy_import();
                    if ((uint64)(value_8 - 0x10000) < 0x7FFFFFFF0000LL && (value_8 & 7) == 0) {
                        memcpy_import();
                        pointer_2 = pointer_1;
                        value_4 = value_8;
                        if ((uint32)value_8) {
                            memcpy_import();
                            if ((value_8 & 0xFC) != 4) {
                                value_5 = value_9;
                                if (value_9 < arg_3) {
                                    value_6 = value_9;
                                    *(uint32 *)(arg_1 + 4LL * value_9) = value_4;
                                    value_5 = value_9;
                                    if (arg_2) {
                                        value_7 = value_6;
                                        memcpy_import();
                                        *(uint32 *)(arg_2 + 4 * value_7) = value_8;
                                        value_5 = value_9;
                                    }
                                }
                                value_9 = value_5 + 1;
                            }
                            pointer_1 = &value_8;
                        } else {
                            pointer_1 = pointer_2;
                        }
                    }
                    value_1 += 8;
                    --value_3;
                } while (value_3);
            }
        }
    }
    return (uint32)value_9;
}

// Returns the address of a numbered variable of a running script.
int64 get_script_variable_address(int arg_1, uint32 arg_2) {
    int64 value_1, result, value_2;
    uint32 value_3;

    if (!arg_1)
        return 0;
    if (!find_script_thread_by_id(arg_1))
        return 0;
    memcpy_import();
    if ((uint64)(value_2 - 0x10000) >> 16 > 0x7FFFFFFE || (value_2 & 7) != 0)
        return 0;
    memcpy_import();
    memcpy_import();
    memcpy_import();
    value_1 = value_2;
    result = 0;
    if ((uint64)(value_2 - 0x10000) < 0x7FFFFFFF0000LL && (value_2 & 7) == 0) {
        if (read_script_array_entry(value_2, arg_2, &value_2))
            return value_3 + value_1;
        return 0;
    }
    return result;
}

// Searches the game's thread list for a script with the given id.
int64 find_script_thread_by_id(int arg_1) {
    int64 value_1, value_2, value_4, value_5;
    uint16 value_3;

    if (!(uint64)script_threads_block_3f4250)
        return 0;
    memcpy_import();
    value_1 = value_5;
    value_2 = 0;
    if ((uint64)(value_5 - 0x10000) >> 16 > 0x7FFFFFFE || (value_5 & 7) != 0)
        return value_2;
    memcpy_import();
    if (!(uint16)value_5)
        return 0;
    value_3 = 256;
    if ((uint16)value_5 < 0x100u)
        value_3 = value_5;
    value_4 = value_3;
    while (1) {
        memcpy_import();
        value_2 = value_5;
        if ((uint64)(value_5 - 0x10000) < 0x7FFFFFFF0000LL && (value_5 & 7) == 0) {
            memcpy_import();
            if ((uint32)value_5) {
                memcpy_import();
                if ((uint32)value_5 == arg_1 && (value_5 & 0xFC) != 4)
                    break;
            }
        }
        value_1 += 8;
        if (!--value_4)
            return 0;
    }
    return value_2;
}

// Validates and returns an entry address inside a script's memory.
bool read_script_array_entry(int64 arg_1, int arg_2, int64 arg_3) {
    bool result;
    int64 value_1, value_2, value_3, value_4;
    int128 wide_1;

    result = 0;
    if ((uint64)(arg_1 - 0x10000) >> 16 <= 0x7FFFFFFE && (arg_1 & 7) == 0) {
        memcpy_import();
        result = 0;
        if ((uint64)(wide_1 - 0x10000) < 0x7FFFFFFF0000LL && (wide_1 & 7) == 0) {
            memcpy_import();
            if (!(uint32)wide_1)
                return 0;
            value_1 = 512;
            if ((uint32)wide_1 < 0x200)
                value_1 = (uint32)wide_1;
            memcpy_import();
            *(uint128 *)arg_3 = wide_1;
            AT(uint64, arg_3, 16) = value_4;
            if (!arg_2 || (memcpy_import(), (uint32)wide_1 == arg_2)) {
                *(uint64 *)arg_3 = arg_1;
                return 1;
            }
            if ((uint32)wide_1 != 1) {
                value_2 = wide_1 + 24;
                value_3 = value_1 - 1;
                while (1) {
                    memcpy_import();
                    *(uint128 *)arg_3 = wide_1;
                    AT(uint64, arg_3, 16) = value_4;
                    if (AT(uint32, arg_3, 8) == arg_2)
                        break;
                    value_2 += 24;
                    result = 0;
                    if (!--value_3)
                        return result;
                }
                return (uint64)(*(uint64 *)arg_3 - 0x10000LL) < 0x7FFFFFFF0000LL && (*(uint64 *)arg_3 & 7) == 0;
            } else {
                return 0;
            }
        }
    }
    return result;
}

// Searches the loaded script programs for a name hash.
int64 find_script_program_by_hash(uint32 arg_1) {
    int64 result, value_3, value_4, value_6, value_7;
    uint32 value_1, value_2;
    int value_5;

    if (!(uint64)script_threads_block_3f4250)
        return 0;
    memcpy_import();
    result = 0;
    if ((uint64)(value_6 - 0x10000) >> 16 <= 0x7FFFFFFE && (value_6 & 7) == 0) {
        memcpy_import();
        value_1 = 256;
        if ((uint16)value_6 < 0x100u)
            value_1 = (uint16)value_6;
        if ((uint16)value_6) {
            value_2 = 0;
            do {
                while (1) {
                    memcpy_import();
                    if ((uint64)(value_6 - 0x10000) < 0x7FFFFFFF0000LL && (value_6 & 7) == 0) {
                        memcpy_import();
                        if ((uint32)value_6) {
                            memcpy_import();
                            if ((value_6 & 0xFC) != 4) {
                                memcpy_import();
                                value_3 = value_7;
                                if ((uint64)(value_7 - 0x10000) >= 0x7FFFFFFF0000LL) {
                                    value_4 = 0;
                                } else {
                                    value_4 = 0;
                                    if ((value_7 & 7) == 0) {
                                        memcpy_import();
                                        value_5 = value_7;
                                        memcpy_import();
                                        if (value_5 != (uint32)value_7)
                                            value_3 = 0;
                                        value_4 = value_3;
                                    }
                                }
                                if (read_script_array_entry(value_4, arg_1, &value_6))
                                    break;
                            }
                        }
                    }
                    if (++value_2 >= value_1)
                        return 0;
                }
                result = value_6;
                if (value_6)
                    break;
                ++value_2;
            } while (value_2 < value_1);
        } else {
            return 0;
        }
    }
    return result;
}

// Calls a function at an offset inside a game script program with arguments.
char *call_script_function(uint32 arg_1, uint32 arg_2, uint64 *pointer_1, uint32 arg_3, uint64 *pointer_2, uint32 arg_4) {
    int64 value_1, value_2, value_7, value_9, value_10, value_11;
    bool script_array_entry, value_8;
    int16 value_3;
    uint8 value_4;
    int value_5;
    char value_6;
    uint32 value_12, value_13;
    char *result;
    int64 *pointer_3;
    int64 *pointer_4;
    uint32 buffer_1[2];
    int64 *pointer_5;
    int64 *pointer_6;
    int64 buffer_2[4];

    if (script_threads_byte_3f4288)
        return aRefusedAnEarli;
    value_13 = arg_3;
    pointer_6 = pointer_1;
    pointer_5 = pointer_2;
    value_12 = arg_4;
    get_thread_block_pointer();
    memcpy_import();
    value_1 = buffer_2[0];
    result = aTheScriptWeRun;
    if ((uint64)(buffer_2[0] - 0x10000) >> 16 <= 0x7FFFFFFE && (buffer_2[0] & 7) == 0) {
        memcpy_import();
        script_array_entry = read_script_array_entry(buffer_2[0], arg_1, &value_9);
        result = aTheScriptWeRun;
        if (script_array_entry) {
            value_2 = value_9;
            memcpy_import();
            result = aNoFunctionWith;
            if ((uint64)(buffer_2[0] - 0x10000) < 0x7FFFFFFF0000LL) {
                value_11 = value_2;
                memcpy_import();
                if ((uint64)arg_2 + 8 <= LOW32(buffer_2[0])) {
                    memcpy_import();
                    value_3 = 13077 * LOW16(buffer_2[0]);
                    memcpy_import();
                    value_4 = 109 * (LOW8(buffer_2[0]) ^ 0x85);
                    if ((uint16)(value_3 - 131) > 1u) {
                        value_5 = value_4;
                        if (value_3 != 398)
                            value_5 = 0;
                    } else {
                        value_5 = value_4 >> 4;
                    }
                    result = aNoFunctionWith;
                    if (value_5 == value_13) {
                        buffer_1[0] = arg_2;
                        buffer_1[1] = 0;
                        value_10 = value_11;
                        ((int64 (*)())memset)(buffer_2, 0, sizeof(buffer_2));
                        value_6 = AT(uint8, value_1, 16);
                        AT(uint8, value_1, 16) = 1;
                        pointer_3 = pointer_6;
                        if (!pointer_6)
                            pointer_3 = buffer_2;
                        pointer_4 = pointer_5;
                        if (!pointer_5)
                            pointer_4 = buffer_2;
                        value_7 = value_12;
                        if (!pointer_5)
                            value_7 = 0;
                        ((long (*)())script_threads_block_3f4260)(value_1, buffer_1, value_13, pointer_3, pointer_4, value_7);
                        value_8 = AT(uint8, value_1, 16) == 2;
                        AT(uint8, value_1, 16) = value_6;
                        if (value_8) {
                            return 0;
                        } else {
                            script_threads_byte_3f4288 = 1;
                            return aItDidNotReturn;
                        }
                    }
                } else {
                    return aNoFunctionWith;
                }
            }
        }
    }
    return result;
}

// Chooses the script thread in whose context functions are called.
char select_call_script_thread(uint32 arg_1) {
    int64 script_thread, value_1;
    char result;

    if (script_threads_long_3f4290) {
        memcpy_import();
        script_threads_long_3f4290 = 0;
    }
    if (arg_1)
        script_thread = find_script_thread_by_id(arg_1);
    else
        script_thread = 0;
    get_thread_block_pointer();
    memcpy_import();
    if (!script_thread)
        return 0;
    result = 0;
    if ((uint64)(value_1 - 0x10000) >> 16 <= 0x7FFFFFFE && (value_1 & 7) == 0) {
        script_threads_long_3f4290 = value_1;
        memcpy_import();
        script_threads_long_3f4298 = value_1;
        memcpy_import();
        return 1;
    }
    return result;
}

// Returns the 136-byte record of a loaded script program.
int64 find_script_program_record(uint32 *pointer_1) {
    int64 result, value_4;
    int value_1, value_2;
    uint32 value_3;

    if (!find_script_program_by_hash(*pointer_1))
        return 0;
    memcpy_import();
    result = 0;
    if ((uint64)(value_4 - 0x10000) >> 16 <= 0x7FFFFFFE && (value_4 & 7) == 0) {
        memcpy_import();
        result = 0;
        if ((uint32)value_4) {
            value_1 = 0;
            value_2 = 0;
            while (1) {
                value_3 = pointer_1[1];
                if ((uint32)value_4 > value_3 + value_2) {
                    memcpy_import();
                    value_3 = pointer_1[1];
                    if (value_4 == *((uint64 *)pointer_1 + 1))
                        break;
                }
                if ((uint32)value_4 > value_1 + value_3) {
                    memcpy_import();
                    if (value_4 == *((uint64 *)pointer_1 + 1))
                        return value_4 + 136LL * (pointer_1[1] - value_2);
                }
                ++value_2;
                --value_1;
                if ((uint32)value_4 == value_2)
                    return 0;
            }
            return value_4 + 136LL * (value_3 + value_2);
        }
    }
    return result;
}

// Returns the start, end and tidy-up count of the scripts' memory. Careful: this C does not know where the
// original gets rax from; the ELF uses the exact code.
bool get_script_heap_range(uint64 *pointer_1) {
    int64 value_1, script_heap_generation, script_heap_generation_2, value_3;
    bool result;
    uint32 value_2;

    if (!*((uint64 *)&script_threads_block_3f4260 + 1))
        return 0;
    memcpy_import();
    result = 0;
    if ((uint64)(value_3 - 0x10000) >> 16 <= 0x7FFFFFFE && (value_3 & 7) == 0) {
        value_1 = value_3 + script_threads_block_3f4270;
        script_heap_generation = read_script_heap_generation();
        *pointer_1 = value_3;
        pointer_1[1] = value_1;
        pointer_1[2] = script_heap_generation;
        result = 1;
        if (!script_heap_generation) {
            value_2 = 0;
            do {
                mm_pause();
                script_heap_generation_2 = read_script_heap_generation();
                pointer_1[2] = script_heap_generation_2;
                result = script_heap_generation_2 != 0;
                if (result)
                    break;
            } while (value_2++ < 0x4E1F);
        }
    }
    return result;
}

// Reads a counter showing whether the scripts' memory is being tidied. Careful: this C does not know where the
// original gets rax from; the ELF uses the exact code.
int64 read_script_heap_generation() {
    int64 result, value_1, value_2, value_3;

    if (!*((uint64 *)&script_threads_block_3f4270 + 1))
        return 0;
    memcpy_import();
    result = 0;
    if ((uint64)(value_3 - 0x10000) >> 16 <= 0x7FFFFFFE && (value_3 & 7) == 0) {
        if (AT(uint8, value_3, 56))
            return 0;
        value_1 = AT(uint64, value_3, 14752);
        if (!*((uint64 *)&script_threads_block_3f4270 + 1))
            return 0;
        memcpy_import();
        result = 0;
        if ((uint64)(value_3 - 0x10000) >= 0x7FFFFFFF0000LL || (value_3 & 7) != 0)
            return result;
        if (AT(uint8, value_3, 56))
            return 0;
        value_2 = AT(uint64, value_3, 14752);
        if (!*((uint64 *)&script_threads_block_3f4270 + 1))
            return 0;
        memcpy_import();
        result = 0;
        if ((uint64)(value_3 - 0x10000) < 0x7FFFFFFF0000LL && (value_3 & 7) == 0) {
            if (!AT(uint8, value_3, 56))
                return value_1 + 1 + value_2 + AT(uint64, value_3, 14752);
            return 0;
        }
    }
    return result;
}

// Tells whether the tidy-up counter still matches an earlier reading.
bool is_script_heap_unchanged(int64 arg_1) {
    return read_script_heap_generation() == AT(uint64, arg_1, 16);
}

// Checks alignment, bounds, type pointer and size of an object in script memory.
bool is_script_object_valid(uint64 *pointer_1, uint64 arg_1, int64 script_program_record, uint32 arg_2) {
    bool result, value_2;
    uint64 value_1, value_3;

    result = 0;
    if ((arg_1 & 7) == 0 && *pointer_1 <= arg_1) {
        value_1 = pointer_1[1];
        result = 0;
        value_2 = value_1 <= arg_1;
        value_3 = value_1 - arg_1;
        if (!value_2) {
            if (script_program_record) {
                if (value_3 >= (uint64)arg_2 + 8) {
                    memcpy_import();
                    return script_program_record == 0;
                }
            }
        }
    }
    return result;
}

// Validates an array in script memory and returns its data and length.
bool read_script_array_header(uint64 *pointer_1, uint64 arg_1, int64 arg_2, uint32 arg_3, int64 arg_4) {
    bool result, value_2;
    uint64 value_1, value_3;
    int64 value_4, value_5;

    result = 0;
    if ((arg_1 & 7) == 0 && *pointer_1 <= arg_1) {
        value_1 = pointer_1[1];
        value_2 = value_1 <= arg_1;
        value_3 = value_1 - arg_1;
        if (value_2) {
            return 0;
        } else {
            value_4 = script_threads_long_3f4280;
            result = 0;
            if (script_threads_long_3f4280 && value_3 >= 0x28) {
                memcpy_import();
                if ((value_5 & 0xFFFFFFFFFFFFFFLL) == value_4 && (memcpy_import(), (uint32)value_5 == arg_3) &&
                    (!arg_2 || (memcpy_import(), value_5 == arg_2))) {
                    memcpy_import();
                    *(uint64 *)arg_4 = arg_1 + 40;
                    AT(uint32, arg_4, 8) = value_5;
                    return (uint32)value_5 * (uint64)arg_3 <= pointer_1[1] - arg_1 - 40;
                } else {
                    return 0;
                }
            }
        }
    }
    return result;
}

// Returns a stored script engine address.
int64 get_script_type_base(void) {
    return script_threads_long_3f4280;
}

// Returns the thread block pointer through a settable function or the FS register.
int64 get_thread_block_pointer(void) {
    if (script_threads_long_47a1a0)
        return script_threads_long_47a1a0();
    else
        return __readfsqword(0);
}

// Reads and validates a script program's type table size and address.
int64 read_script_type_count(int64 arg_1, int64 *pointer_1) {
    int64 result, value_1;
    uint32 value_2;

    memcpy_import();
    memcpy_import();
    result = value_2;
    DWORD2(script_threads_block_47a1a8) = value_2;
    if (value_2 >= 0x101)
        result = 0;
    *pointer_1 = value_1;
    if ((value_1 & 3) != 0)
        result = 0;
    if ((uint64)(value_1 - 0x10000) >> 16 >= 0x7FFFFFFF)
        return 0;
    return result;
}

// Looks up a type table of a script program and caches the answer.
int64 find_script_type_table(int64 thread_program_pointer, int64 arg_1, uint32 *pointer_1) {
    int64 value_1, value_2, value_4, value_5, value_8, value_9, value_11;
    uint64 value_3;
    uint32 value_6, value_7, value_10;

    if (script_threads_long_47a218 == thread_program_pointer && script_threads_long_47a220 == arg_1) {
        *pointer_1 = script_threads_int_47a230;
        return script_threads_long_47a228;
    } else {
        *pointer_1 = 0;
        memcpy_import();
        value_2 = value_11;
        memcpy_import();
        DWORD2(script_threads_block_47a1a8) = value_11;
        value_1 = 0;
        if ((uint64)(value_11 - 0x10000) >> 16 <= 0x7FFFFFFE && (value_11 & 3) == 0 && (uint32)(value_11 - 1) <= 0xFF) {
            value_3 = 0;
            while (1) {
                value_4 = value_2;
                value_5 = *(uint64 *)(value_2 + 24 * value_3);
                if ((uint64)(value_5 - 0x10000) < 0x7FFFFFFF0000LL && (value_5 & 3) == 0) {
                    value_6 = *(uint32 *)(value_2 + 24 * value_3 + 16);
                    value_7 = *(uint32 *)(value_2 + 24 * value_3 + 20);
                    value_10 = value_6;
                    if (value_7 > value_6 && value_7 - value_6 <= (uint32)0x100000LL) {
                        memcpy_import();
                        value_1 = value_11;
                        if ((uint64)(value_11 - 0x10000) < 0x7FFFFFFF0000LL && (value_11 & 3) == 0 && value_7 != value_10)
                            break;
                    }
                }
            LABEL_8:
                ++value_3;
                value_2 = value_4;
                if (value_3 >= (uint32)value_11)
                    return 0;
            }
            value_8 = -(int64)(value_7 - value_10);
            value_9 = 0;
            while (1) {
                memcpy_import();
                if (value_11 == arg_1)
                    break;
                --value_9;
                value_1 += 136;
                if (value_8 == value_9)
                    goto LABEL_8;
            }
            script_threads_long_47a218 = thread_program_pointer;
            script_threads_long_47a220 = arg_1;
            script_threads_int_47a230 = value_10 - value_9;
            script_threads_long_47a228 = value_1;
            *pointer_1 = value_10 - value_9;
        }
    }
    return value_1;
}

// Stores the type table and thread pointer function.
void set_script_object_functions(int64 arg_1, int64 arg_2) {
    script_threads_long_47a238 = arg_1;
    script_threads_long_47a1a0 = arg_2;
}

// Copies the record describing the last object creation attempt.
uint128 *get_spawn_diagnostics(uint128 *pointer_1) {
    uint128 *result;

    result = pointer_1;
    pointer_1[6] = script_threads_block_47a208;
    pointer_1[5] = block_47a1f8;
    pointer_1[4] = script_threads_block_47a1e8;
    pointer_1[3] = script_threads_block_47a1d8;
    pointer_1[2] = script_threads_block_47a1c8;
    pointer_1[1] = block_47a1b8;
    *pointer_1 = script_threads_block_47a1a8;
    return result;
}

// Puts an object into a free slot of the script reference pool. Careful: this C does not know where the original
// gets rax from; the ELF uses the exact code.
char hold_script_object_reference(int64 arg_1, int64 arg_2) {
    int64 value_1, value_2, value_4, value_5, value_6, value_10;
    uint64 value_3;
    char result;
    int value_7;
    int32 value_8, value_11;
    uint32 value_12;
    volatile int32 *value_9;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_12 = HIGH32(value_1);
    value_2 = arg_1;
    value_3 = (uint64)(arg_1 - 0x10000) >> 16;
    LOW32(arg_1) = 0;
    value_4 = 0;
    result = 0;
    if (value_3 <= 0x7FFFFFFE && (value_2 & 3) == 0) {
        if (script_threads_long_47a1a0)
            ((long (*)())script_threads_long_47a1a0)(0, arg_2, 0);
        memcpy_import();
        result = 0;
        DWORD2(block_47a1b8) = value_12;
        if (value_12 > 0x1FFuLL)
            goto LABEL_10;
        value_5 = script_threads_long_47a238;
        LOW32(arg_1) = 0;
        value_4 = 0;
        if (script_threads_long_47a238) {
            value_6 = 48LL * value_12;
            value_7 = *(uint32 *)(script_threads_long_47a238 + value_6 + 16);
            if (!value_7 || (value_8 = *(uint32 *)(script_threads_long_47a238 + value_6 + 20),
                             value_8 == *(uint32 *)(script_threads_long_47a238 + value_6 + 24))) {
            LABEL_9:
                result = 0;
            LABEL_10:
                LOW32(arg_1) = 0;
                value_4 = 0;
                goto LABEL_11;
            }
            value_4 = script_threads_long_47a238 + value_6;
            value_9 = (volatile int32 *)(script_threads_long_47a238 + value_6 + 20);
            while (1) {
                value_10 = (value_7 - 1) & (uint32)value_8;
                value_11 = *(uint32 *)(*(uint64 *)(value_5 + value_6 + 32) + 4 * value_10);
                if (value_11 == value_8 + 1 && value_8 == atomic_compare_exchange(value_9, value_11, value_8))
                    break;
                value_8 = *value_9;
                if (*value_9 == *(uint32 *)(value_5 + value_6 + 24))
                    goto LABEL_9;
            }
            arg_1 = *(int *)(*(uint64 *)(value_5 + value_6 + 40) + 4 * value_10);
            atomic_exchange((volatile int32 *)(*(uint64 *)(value_5 + value_6 + 32) + 4 * value_10), value_7 + value_8);
            *(uint64 *)(*(uint64 *)(value_5 + value_6 + 8) + 8 * arg_1) = value_2;
            result = 1;
        }
    }
LABEL_11:
    *(uint64 *)arg_2 = value_4;
    AT(uint32, arg_2, 8) = arg_1;
    return result;
}

// Returns the number of free entries for one object type.
int64 count_free_object_slots(void) {
    int64 result;
    uint32 value_1;

    if (script_threads_long_47a1a0)
        script_threads_long_47a1a0();
    memcpy_import();
    result = 0;
    if (value_1 <= 0x1FFuLL) {
        if (script_threads_long_47a238)
            return (uint32)(*(uint32 *)(script_threads_long_47a238 + 48LL * value_1 + 24) -
                            *(uint32 *)(script_threads_long_47a238 + 48LL * value_1 + 20));
    }
    return result;
}

// Returns the object held by a reference.
int64 get_referenced_script_object(int *pointer_1) {
    if (*(uint64 *)pointer_1)
        return *(uint64 *)(*(uint64 *)(*(uint64 *)pointer_1 + 8LL) + 8LL * pointer_1[2]);
    else
        return 0;
}

// Clears a reference slot and returns its index to the free ring.
void release_script_object_reference(int64 *pointer_1) {
    int64 value_1, value_2, value_5;
    int32 value_3;
    uint32 value_4;

    value_1 = *pointer_1;
    if (*pointer_1) {
        value_2 = *((int *)pointer_1 + 2);
        atomic_exchange((volatile int64 *)(AT(uint64, value_1, 8) + 8 * value_2), 0);
        while (1) {
            value_3 = AT(uint32, value_1, 24);
            value_4 = AT(uint32, value_1, 16);
            if (value_3 - AT(uint32, value_1, 20) >= value_4)
                break;
            value_5 = value_3 & (value_4 - 1);
            if (*(uint32 *)(AT(uint64, value_1, 32) + 4 * value_5) == value_3 &&
                value_3 == atomic_compare_exchange((volatile int32 *)(value_1 + 24), value_3 + 1, value_3)) {
                *(uint32 *)(AT(uint64, value_1, 40) + 4 * value_5) = value_2;
                atomic_exchange((volatile int32 *)(AT(uint64, value_1, 32) + 4 * value_5), value_3 + 1);
                break;
            }
        }
    }
    *pointer_1 = 0;
}

// Returns the validated program pointer of the running script.
int64 get_current_script_program(void) {
    int64 result;
    uint64 value_1;

    if (is_inside_script_routine() && !(uint8)is_native_call_running())
        result = find_thread_program_pointer();
    else
        result = 0;
    value_1 = (uint64)(result - 0x10000) >> 16;
    if ((result & 3) != 0)
        result = 0;
    if (value_1 >= 0x7FFFFFFF)
        return 0;
    return result;
}

// Searches the thread block entries for the script program pointer.
int64 find_thread_program_pointer(void) {
    int64 value_1, value_2, value_3, value_4;

    if (script_threads_long_47a1a0)
        script_threads_long_47a1a0();
    memcpy_import();
    value_3 = 0;
    if ((uint64)(value_4 - 0x10000) >> 16 <= 0x7FFFFFFE && (value_4 & 3) == 0) {
        memcpy_import();
        value_1 = value_4 + 24;
        value_3 = 0;
        value_2 = 0;
        while ((uint64)(value_1 - 65560) < 0x7FFFFFFF0000LL && (value_4 & 3) == 0) {
            memcpy_import();
            if (value_4) {
                memcpy_import();
                return value_4;
            }
            value_2 += 56;
            value_1 -= 56;
            if ((uint32)value_2 == 14336)
                return value_3;
        }
    }
    return value_3;
}

// Checks and caches per program whether objects can be made in it. Careful: this C does not know where the
// original gets rax from; the ELF uses the exact code.
int64 is_script_program_supported() {
    int64 value_1, thread_program_pointer, thread_program_pointer_2, script_type_table, value_4;
    uint32 value_2;
    int value_3;
    int64 *pointer_1;
    uint32 buffer_1[3];

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    buffer_1[0] = HIGH32(value_1);
    thread_program_pointer = find_thread_program_pointer();
    value_2 = 0;
    if ((uint64)(thread_program_pointer - 0x10000) >> 16 <= 0x7FFFFFFE && (thread_program_pointer & 3) == 0) {
        if (script_threads_long_47a240[0] == thread_program_pointer) {
            pointer_1 = script_threads_long_47a240;
        LABEL_11:
            LOW8(value_2) = *((uint8 *)pointer_1 + 8) != 0;
            return value_2;
        }
        if (script_threads_long_47a250 == thread_program_pointer) {
            pointer_1 = &script_threads_long_47a250;
            goto LABEL_11;
        }
        if (script_threads_long_47a260 == thread_program_pointer) {
            pointer_1 = &script_threads_long_47a260;
            goto LABEL_11;
        }
        if (script_threads_long_47a270 == thread_program_pointer) {
            pointer_1 = &script_threads_long_47a270;
            goto LABEL_11;
        }
        thread_program_pointer_2 = thread_program_pointer;
        script_type_table = find_script_type_table(thread_program_pointer, 0xB160382E3F59FF92LL, buffer_1);
        value_3 = script_threads_int_47a280 + 3;
        if (script_threads_int_47a280 >= 0)
            value_3 = script_threads_int_47a280;
        value_2 = script_threads_int_47a280 - (value_3 & 0xFFFFFFFC);
        value_4 = 2LL * (int)value_2;
        LOW8(value_2) = script_type_table != 0;
        ++script_threads_int_47a280;
        script_threads_long_47a240[value_4] = thread_program_pointer_2;
        LOW8(script_threads_long_47a240[value_4 + 1]) = script_type_table != 0;
    }
    return value_2;
}

// Returns the validated context pointer of the running script.
int64 get_current_script_context(void) {
    int64 result;
    uint64 value_1;

    if (is_inside_script_routine() && !(uint8)is_native_call_running()) {
        if (script_threads_long_47a1a0)
            script_threads_long_47a1a0();
        memcpy_import();
    } else {
        result = 0;
    }
    value_1 = (uint64)(result - 0x10000) >> 16;
    if ((result & 3) != 0)
        result = 0;
    if (value_1 >= 0x7FFFFFFF)
        return 0;
    return result;
}

// Reads an object's state byte and releases the reference when finished.
int64 release_reference_get_state(int *pointer_1, int64 arg_1) {
    uint32 value_1, value_6;
    int64 value_2, value_3, value_4, value_7;
    int32 value_5;

    value_1 = 0;
    if (*(uint64 *)pointer_1) {
        value_2 = *(uint64 *)(*(uint64 *)(*(uint64 *)pointer_1 + 8LL) + 8LL * pointer_1[2]);
        if ((uint64)(value_2 - 0x10000) >> 16 <= 0x7FFFFFFE && (value_2 & 3) == 0) {
            memcpy_import();
            value_1 = AT(uint8, arg_1, 18);
            if (value_1 - 5 <= 2) {
                value_3 = *(uint64 *)pointer_1;
                if (*(uint64 *)pointer_1) {
                    value_4 = pointer_1[2];
                    atomic_exchange((volatile int64 *)(AT(uint64, value_3, 8) + 8 * value_4), 0);
                    while (1) {
                        value_5 = AT(uint32, value_3, 24);
                        value_6 = AT(uint32, value_3, 16);
                        if (value_5 - AT(uint32, value_3, 20) >= value_6)
                            break;
                        value_7 = value_5 & (value_6 - 1);
                        if (*(uint32 *)(AT(uint64, value_3, 32) + 4 * value_7) == value_5 &&
                            value_5 == atomic_compare_exchange((volatile int32 *)(value_3 + 24), value_5 + 1, value_5)) {
                            *(uint32 *)(AT(uint64, value_3, 40) + 4 * value_7) = value_4;
                            atomic_exchange((volatile int32 *)(AT(uint64, value_3, 32) + 4 * value_7), value_5 + 1);
                            break;
                        }
                    }
                }
                *(uint64 *)pointer_1 = 0;
            }
        }
    }
    return value_1;
}

// Resets diagnostics, finds the maker function and checks the script context.
int64 begin_object_creation(int64 arg_1, uint128 *pointer_1) {
    int value_1;
    int64 thread_program_pointer, result;

    block_47a1b8 = 0;
    script_threads_block_47a1a8 = 0;
    script_threads_block_47a1c8 = 0;
    script_threads_block_47a1d8 = 0;
    script_threads_block_47a1e8 = 0;
    block_47a1f8 = 0;
    *(uint64 *)&script_threads_block_47a208 = 0;
    *((uint64 *)&block_47a1b8 + 1) = -1;
    *pointer_1 = 0;
    value_1 = 1;
    if (is_inside_script_routine() && !(uint8)is_native_call_running()) {
        while (is_script_tick_running()) {
            advance_expected_frame();
            if (!(uint8)yield_script_routine_frame())
                goto LABEL_10;
        }
        thread_program_pointer = find_thread_program_pointer();
        *(uint64 *)&script_threads_block_47a1a8 = thread_program_pointer;
        value_1 = 2;
        if ((uint64)(thread_program_pointer - 0x10000) >> 16 <= 0x7FFFFFFE && (thread_program_pointer & 3) == 0) {
            find_script_type_table(thread_program_pointer, arg_1, (uint32 *)&script_threads_block_47a1a8 + 3);
            result = HIGH32(script_threads_block_47a1a8);
            if (HIGH32(script_threads_block_47a1a8))
                return result;
            value_1 = 3;
        }
    }
LABEL_10:
    DWORD1(script_threads_block_47a1c8) = value_1;
    return 0;
}

// Calls the maker, takes a reference to the result and records each step.
char finish_object_creation(int64 arg_1, uint64 *pointer_1) {
    int value_1, release_reference_get_state_2;
    uint64 value_2, value_3;
    int buffer_1[14];

    *(uint64 *)&block_47a1b8 = arg_1;
    if ((uint64)(arg_1 - 0x10000) >> 16 > 0x7FFFFFFE || (arg_1 & 3) != 0) {
        DWORD1(script_threads_block_47a1c8) = 4;
        return 0;
    } else if (hold_script_object_reference(arg_1, buffer_1)) {
        HIGH32(block_47a1b8) = buffer_1[2];
        value_1 = 0;
        while (1) {
            LOW32(script_threads_block_47a1c8) = value_1;
            release_reference_get_state_2 = release_reference_get_state(buffer_1, (int64)&script_threads_block_47a1c8 + 8);
            if ((uint32)(release_reference_get_state_2 - 8) >= 0xFFFFFFFD)
                break;
            if (!(uint8)yield_script_routine_frame()) {
                DWORD1(script_threads_block_47a1c8) = 1;
                return 0;
            }
            if (++value_1 == 300) {
                DWORD1(script_threads_block_47a1c8) = 7;
                return 0;
            }
        }
        value_2 = *((uint64 *)&block_47a1f8 + 1);
        value_3 = block_47a1f8;
        *pointer_1 = block_47a1f8;
        pointer_1[1] = value_2;
        if (release_reference_get_state_2 != 5 || *((uint64 *)&script_threads_block_47a1e8 + 1) || JOIN128(value_3, value_2) == 0) {
            *(uint128 *)pointer_1 = 0;
            DWORD1(script_threads_block_47a1c8) = 6;
            return 0;
        } else {
            ++*((uint64 *)&script_threads_block_47a208 + 1);
            return 1;
        }
    } else {
        DWORD1(script_threads_block_47a1c8) = 5;
        return 0;
    }
}

// Returns the last story-script error text.
void *get_story_error_text_110610(void) {
    return script_threads_pointer_1fa250;
}

// Reads whether the story flow is busy, running or jumping from script memory.
char read_story_flow_state(int64 arg_1) {
    int value_1, story_node_index;
    char value_2, value_5, value_6;
    bool value_3;
    int64 value_4;
    char *text_1;
    char *text_2;
    char *text_3;
    uint64 buffer_1[3];

    value_4 = 0;
    *(uint16 *)arg_1 = 0;
    AT(uint8, arg_1, 2) = 0;
    AT(uint32, arg_1, 4) = 0;
    value_1 = 3;
    text_1 = aTheStorySScrip;
    while (1) {
        if (!get_script_heap_range(buffer_1)) {
            script_threads_pointer_1fa250 = aTheScriptsMemo;
            goto LABEL_20;
        }
        if ((uint32)read_game_frame_count() - script_threads_int_47a778 > 0x7D0 || script_threads_byte_47a77c != 1 ||
            !(uint8)check_story_flow_objects(buffer_1, script_threads_block_47a768) ||
            !(uint8)check_story_node_objects(buffer_1, *((int64 *)&script_threads_block_47a768 + 1), script_threads_block_47a768)) {
            locate_story_flow_structures(buffer_1);
        }
        text_2 = text_1;
        if (script_threads_byte_47a77c == 1) {
            text_2 = aTheStorySFlowI;
            if ((uint8)check_story_flow_objects(buffer_1, script_threads_block_47a768)) {
                text_2 = aTheStorySFlowI;
                if ((uint8)check_story_node_objects(buffer_1, *((int64 *)&script_threads_block_47a768 + 1), script_threads_block_47a768)) {
                    memcpy_import();
                    value_5 = value_6;
                    memcpy_import();
                    text_3 = text_1;
                    value_2 = value_6;
                    story_node_index = find_story_node_index(buffer_1, script_threads_block_47a768, 0x18u, 0, 0);
                    AT(uint8, arg_1, 1) = value_5 != 0;
                    value_3 = value_2 == 0;
                    text_1 = text_3;
                    *(uint8 *)arg_1 = 0;
                    AT(uint8, arg_1, 2) = !value_3;
                    AT(uint32, arg_1, 4) = story_node_index;
                    text_2 = (char *)&data_15b0c2;
                    if (story_node_index < 0)
                        text_2 = aTheStorySActiv;
                }
            }
        }
        if (is_script_heap_unchanged(buffer_1))
            break;
        if (!--value_1) {
            script_threads_pointer_1fa250 = aTheGameKeepsTi;
            goto LABEL_20;
        }
    }
    script_threads_pointer_1fa250 = text_2;
    if (!*text_2 && (uint8)call_story_flow_function(6u, &value_4)) {
        *(uint8 *)arg_1 = (uint8)value_4 != 0;
        return 1;
    }
LABEL_20:
    *(uint16 *)arg_1 = 0;
    AT(uint8, arg_1, 2) = 0;
    AT(uint32, arg_1, 4) = 0;
    return 0;
}

// Calls a function of the story flow controller on one node.
int64 call_story_flow_function(uint32 arg_1, int64 arg_2) {
    uint64 value_1;
    char *call_script_function_2;

    memcpy_import();
    memcpy_import();
    call_script_function_2 = aTheFlowSContro;
    if ((uint16)value_1 > arg_1) {
        memcpy_import();
        if (!HIGH32(value_1)) {
            call_script_function_2 =
                call_script_function(0x8D17348u, value_1, (uint64 *)&script_threads_block_47a768 + 1, 1u, (uint64 *)arg_2, arg_2 != 0);
            if (!call_script_function_2)
                return 1;
        }
    }
    script_threads_pointer_1fa250 = call_script_function_2;
    return 0;
}

// Reads the state of one story flow node, retrying while memory moves.
int64 get_story_node_state(int arg_1, int64 arg_2, uint32 arg_3) {
    uint32 value_1, value_4;
    int story_node_index, value_2;
    int64 value_3;
    char *text_1;
    char *text_2;
    uint64 buffer_1[3];

    value_1 = 0;
    value_3 = arg_2;
    if (arg_2)
        value_1 = arg_3;
    value_4 = 8 * arg_1 + 24;
    story_node_index = -1;
    value_2 = 3;
    while (1) {
        if (!get_script_heap_range(buffer_1)) {
            text_2 = aTheScriptsMemo;
            goto LABEL_22;
        }
        if ((uint32)read_game_frame_count() - script_threads_int_47a778 > 0x7D0 || script_threads_byte_47a77c != 1 ||
            !(uint8)check_story_flow_objects(buffer_1, script_threads_block_47a768) ||
            !(uint8)check_story_node_objects(buffer_1, *((int64 *)&script_threads_block_47a768 + 1), script_threads_block_47a768)) {
            locate_story_flow_structures(buffer_1);
        }
        if (script_threads_byte_47a77c == 1) {
            if ((uint8)check_story_flow_objects(buffer_1, script_threads_block_47a768)) {
                text_1 = aTheStorySFlowI;
                if ((uint8)check_story_node_objects(buffer_1, *((int64 *)&script_threads_block_47a768 + 1), script_threads_block_47a768)) {
                    story_node_index = find_story_node_index(buffer_1, script_threads_block_47a768, value_4, value_3, value_1);
                    text_1 = (char *)&data_15b0c2;
                    if (story_node_index < 0)
                        text_1 = aTheStorySNodes;
                }
            } else {
                text_1 = aTheStorySFlowI;
            }
        } else {
            text_1 = aTheStorySScrip;
        }
        if (is_script_heap_unchanged(buffer_1))
            break;
        if (!--value_2) {
            text_2 = aTheGameKeepsTi;
        LABEL_22:
            script_threads_pointer_1fa250 = text_2;
            return 0xFFFFFFFFLL;
        }
    }
    script_threads_pointer_1fa250 = text_1;
    return story_node_index | (uint32) - (*text_1 != 0);
}

// Requests a change of the story state and reports why it was refused.
int64 jump_story_flow(char arg_1) {
    uint32 value_1, value_2;
    char value_3, value_4, value_5, value_6;
    char *text_1;
    uint8 buffer_1[8];

    if (!read_story_flow_state(&value_4))
        return 0;
    if (value_4)
        script_threads_byte_47a730 = 0;
    LOW8(value_1) = 1;
    if (value_4 != arg_1) {
        if (value_6) {
            text_1 = aRefusedTheStor;
        LABEL_7:
            script_threads_pointer_1fa250 = text_1;
            return 0;
        }
        value_2 = 5;
        if (arg_1) {
            value_2 = 4;
            if (!((uint8)script_threads_byte_47a730 | (uint8)value_5)) {
                text_1 = aRefusedTheGame;
                goto LABEL_7;
            }
        }
        value_1 = 0;
        if ((uint8)call_story_flow_function(value_2, 0)) {
            value_1 = 0;
            if (read_story_flow_state(buffer_1)) {
                value_3 = value_5;
                if (arg_1)
                    value_3 = 0;
                if (buffer_1[0])
                    value_3 = 0;
                script_threads_byte_47a730 = value_3;
                LOW8(value_1) = 1;
                if (buffer_1[0] != arg_1) {
                    text_1 = aTheGameTookNoN;
                    goto LABEL_7;
                }
            }
        }
    }
    return value_1;
}

// Finds the flow controller and node type addresses in the scripts.
int64 locate_story_flow_structures(uint64 *pointer_1) {
    int64 result, value_3, value_6, value_7, value_8;
    uint64 value_1, value_4, value_5;
    int value_2, value_9;
    uint64 buffer_1[18];

    script_threads_block_47a738 = 0;
    script_threads_block_47a748 = 0;
    script_threads_block_47a758 = 0;
    script_threads_block_47a768 = 0;
    script_threads_byte_47a77c = 0;
    script_threads_int_47a778 = read_game_frame_count();
    result = find_script_program_record(script_threads_data_1bcae0);
    *(uint64 *)&script_threads_block_47a738 = result;
    if (result) {
        result = find_script_program_record(script_threads_data_1bcaf8);
        *((uint64 *)&script_threads_block_47a738 + 1) = result;
        if (result) {
            result = find_script_program_record(script_threads_data_1bcb10);
            *(uint64 *)&script_threads_block_47a748 = result;
            if (result) {
                result = find_script_program_record(script_threads_data_1bcb28);
                *((uint64 *)&script_threads_block_47a748 + 1) = result;
                if (result) {
                    result = find_script_program_record(script_threads_data_1bcb40);
                    *(uint64 *)&script_threads_block_47a758 = result;
                    if (result) {
                        result = find_script_program_record(script_threads_data_1bcb58);
                        *((uint64 *)&script_threads_block_47a758 + 1) = result;
                        if (result) {
                            value_1 = *pointer_1;
                            if (*pointer_1 < pointer_1[1]) {
                                value_9 = -1;
                                value_2 = 0;
                                do {
                                    memcpy_import();
                                    result = value_8 & 0xFFFFFFFFFFFFFFLL;
                                    if ((value_8 & 0xFFFFFFFFFFFFFFLL) == *((uint64 *)&script_threads_block_47a748 + 1) && value_2 <= 15) {
                                        value_3 = value_2++;
                                        buffer_1[value_3 + 1] = value_1;
                                    }
                                    if (result == (uint64)script_threads_block_47a738) {
                                        result = check_story_flow_objects(pointer_1, value_1);
                                        if ((uint8)result) {
                                            result = find_story_node_index(pointer_1, value_1, 0x18u, 0, 0);
                                            if ((int)result > value_9) {
                                                *(uint64 *)&script_threads_block_47a768 = value_1;
                                                value_9 = result;
                                            }
                                        }
                                    }
                                    value_1 += 8LL;
                                } while (value_1 < pointer_1[1]);
                                if (value_2 > 0 && !*((uint64 *)&script_threads_block_47a768 + 1)) {
                                    value_4 = (uint32)value_2;
                                    value_5 = 1;
                                    value_6 = script_threads_block_47a768;
                                    do {
                                        if (value_6) {
                                            value_7 = buffer_1[value_5];
                                            result = check_story_node_objects(pointer_1, value_7, value_6);
                                            value_6 = script_threads_block_47a768;
                                            if ((uint8)result) {
                                                *((uint64 *)&script_threads_block_47a768 + 1) = value_7;
                                                if (value_5 >= value_4)
                                                    break;
                                            } else {
                                                value_7 = *((uint64 *)&script_threads_block_47a768 + 1);
                                                if (value_5 >= value_4)
                                                    break;
                                            }
                                        } else {
                                            value_7 = 0;
                                            value_6 = 0;
                                            if (value_5 >= value_4)
                                                break;
                                        }
                                        ++value_5;
                                    } while (!value_7);
                                }
                            }
                            script_threads_byte_47a77c = 1;
                        }
                    }
                }
            }
        }
    }
    return result;
}

// Verifies the types of the flow's controller objects.
int64 check_story_flow_objects(int64 arg_1, int64 arg_2) {
    int64 result;
    uint64 value_1;

    if (!is_script_object_valid((uint64 *)arg_1, arg_2, script_threads_block_47a738, 0xE8u))
        return 0;
    memcpy_import();
    if (!value_1 || !is_script_object_valid((uint64 *)arg_1, value_1, *((int64 *)&script_threads_block_47a738 + 1), 0x28u))
        return 0;
    memcpy_import();
    LOW8(result) = is_script_object_valid((uint64 *)arg_1, value_1, script_threads_block_47a748, 0x20u);
    return result;
}

// Verifies the types of a story node's objects. Careful: this C does not know where the original gets rax from;
// the ELF uses the exact code.
int64 check_story_node_objects(int64 arg_1, int64 arg_2, int64 arg_3) {
    uint64 value_1;
    int64 result;

    if (!is_script_object_valid((uint64 *)arg_1, arg_2, *((int64 *)&script_threads_block_47a748 + 1), 0x38u))
        return 0;
    memcpy_import();
    if (value_1 != arg_3)
        return 0;
    memcpy_import();
    if (!is_script_object_valid((uint64 *)arg_1, value_1, script_threads_block_47a758, 0x50u))
        return 0;
    memcpy_import();
    LOW8(result) = is_script_object_valid((uint64 *)arg_1, value_1, *((int64 *)&script_threads_block_47a758 + 1), 0x58u);
    return result;
}

// Searches the flow's node list for a name and returns its position.
int64 find_story_node_index(uint64 *pointer_1, int64 arg_1, uint32 arg_2, int64 arg_3, int arg_4) {
    int64 result, value_4;
    uint64 value_1, value_3, value_5, value_8;
    bool value_2, script_array_header;
    int value_6;
    uint32 value_7, value_9;

    memcpy_import();
    memcpy_import();
    result = 0xFFFFFFFFLL;
    if ((value_8 & 7) == 0 && *pointer_1 <= value_8) {
        value_1 = pointer_1[1];
        value_2 = value_1 <= value_8;
        value_3 = value_1 - value_8;
        if (!value_2 && value_3 >= 0x30) {
            memcpy_import();
            memcpy_import();
            memcpy_import();
            if (((value_8 & 0xFFFFFFFFFFFFFFLL) - 0x10000) >> 16 <= 0x7FFFFFFE &&
                (value_4 = (uint32)value_8, memcpy_import(), (uint32)value_8 == -2147483574)) {
                result = 0xFFFFFFFFLL;
                if (value_8 >= *pointer_1 && value_8 < pointer_1[1] - 40) {
                    memcpy_import();
                    result = 0xFFFFFFFFLL;
                    if (value_7 - 65 >= 0xFFFFFFCF) {
                        script_array_header = read_script_array_header(pointer_1, value_8, 0, value_7, &value_8);
                        result = 0xFFFFFFFFLL;
                        if (script_array_header && (uint32)value_4 <= value_9) {
                            value_5 = value_8;
                            LOW32(result) = 0;
                            do {
                                value_6 = result;
                                memcpy_import();
                                if ((value_8 & 0x80000000) != 0LL) {
                                    result = (uint32)value_6;
                                } else {
                                    if (value_6 < arg_4)
                                        *(uint32 *)(arg_3 + 4LL * value_6) = value_9;
                                    result = (uint32)(value_6 + 1);
                                }
                                value_5 += value_7;
                                --value_4;
                            } while (value_4);
                        }
                    }
                }
            } else {
                return 0xFFFFFFFFLL;
            }
        }
    }
    return result;
}

// Adds a function and argument to the queue run on a later game tick.
bool schedule_tick_callback(int64 arg_1, int64 arg_2) {
    int64 value_1, value_2, value_3;
    bool result;
    int64 *pointer_1;

    value_1 = script_threads_long_484048;
    result = arg_1 != 0 && (uint64)script_threads_long_484048 < 0x40;
    if (result) {
        value_2 = script_threads_long_484080;
        value_3 = 3LL * (((uint8)script_threads_long_484048 + (uint8)script_threads_long_484040) & 0x3F);
        script_threads_data_483a40[value_3] = arg_1;
        script_threads_data_483a40[value_3 + 1] = arg_2;
        script_threads_data_483a40[value_3 + 2] = value_2;
        pointer_1 = &script_threads_long_484048;
    } else {
        pointer_1 = (int64 *)&script_threads_block_484070;
        value_1 = script_threads_block_484070;
    }
    *pointer_1 = value_1 + 1;
    return result;
}

// Returns the number of queued tick callbacks.
int64 get_tick_queue_length(void) {
    return script_threads_long_484048;
}

// Claims the tick, runs the tick work once per frame and records time spent.
char run_guarded_script_tick(int64 *pointer_1) {
    uint64 value_1, value_2;
    int64 value_3, value_4, value_5, i, value_6, value_7, value_8, value_9;
    int64 value_10;

    LOW8(value_1) = script_threads_byte_484088;
    script_threads_byte_484088 = 1;
    if ((value_1 & 1) != 0) {
        _InterlockedIncrement64((uint64 *)&script_threads_block_484060 + 1);
        return value_1;
    }
    value_2 = __rdtsc();
    value_3 = (uint32)value_2;
    value_4 = HIGH32(value_2);
    value_5 = long_2056c8;
    if (!script_threads_long_484090 || (uint8)((long (*)())script_threads_long_484090)(pointer_1)) {
        process_tick_queue(pointer_1);
        if (script_threads_long_484098)
            script_threads_long_484098(pointer_1);
        goto LABEL_50;
    }
    if (!script_threads_long_4840b8 || (uint32)script_threads_int_4840b0 < 6 || script_threads_int_4840b0 == script_threads_int_484608) {
        ++*((uint64 *)&script_threads_block_484070 + 1);
        goto LABEL_50;
    }
    script_threads_int_484608 = script_threads_int_4840b0;
    script_threads_long_4840d8 = (int64)pointer_1;
    script_threads_byte_4840c8 = 1;
    script_threads_byte_4840d0 = 0;
    if (!(uint8)((long (*)())script_threads_long_4840b8)(pointer_1))
        goto LABEL_49;
    script_threads_int_4840cc = script_threads_int_4840b0;
    for (i = 0; i != 1280; i += 40) {
        if (*((uint8 *)&script_threads_data_484100 + i + 15) &&
            (uint32)(*(uint32 *)((char *)&script_threads_data_484100 + i + 8) - 1) <= 1) {
            if (!*((uint8 *)&script_threads_data_484100 + i + 12))
                goto LABEL_12;
            if (script_threads_long_4840e0) {
                if ((int)(((long (*)())script_threads_long_4840e0)(pointer_1) -
                          *(uint32 *)((char *)&script_threads_data_484100 + i + 16)) >= 0)
                    goto LABEL_12;
            } else if ((int)(1000 * script_threads_long_484080 / 0x3CuLL - *(uint32 *)((char *)&script_threads_data_484100 + i + 16)) >=
                       0) {
            LABEL_12:
                *((uint8 *)&script_threads_data_484100 + i + 14) = 0;
                *((uint8 *)&script_threads_data_484100 + i + 12) = 0;
                *(uint32 *)((char *)&script_threads_data_484100 + i + 8) = 2;
                script_threads_long_4840c0 = (int64)&script_threads_data_484100 + i;
                pointer_1 = &script_threads_long_484600;
                store_stack_frame_pointer(&script_threads_long_484600, *(uint64 *)((char *)&script_threads_data_484100 + i + 24));
                script_threads_long_4840c0 = 0;
                continue;
            }
            *(uint64 *)&script_threads_block_484060 = script_threads_block_484060 + 1;
        }
    }
    value_6 = 0;
    while (2) {
        if (*((uint8 *)&script_threads_data_484100 + value_6 + 15) && *((uint8 *)&script_threads_data_484100 + value_6 + 14) &&
            (uint32)(*(uint32 *)((char *)&script_threads_data_484100 + value_6 + 8) - 1) <= 1) {
            if (*((uint8 *)&script_threads_data_484100 + value_6 + 12)) {
                if (script_threads_long_4840e0) {
                    if ((int)(((long (*)())script_threads_long_4840e0)(pointer_1) -
                              *(uint32 *)((char *)&script_threads_data_484100 + value_6 + 16)) < 0) {
                    LABEL_34:
                        *(uint64 *)&script_threads_block_484060 = script_threads_block_484060 + 1;
                        goto LABEL_25;
                    }
                } else if ((int)(1000 * script_threads_long_484080 / 0x3CuLL -
                                 *(uint32 *)((char *)&script_threads_data_484100 + value_6 + 16)) < 0) {
                    goto LABEL_34;
                }
            }
            *((uint8 *)&script_threads_data_484100 + value_6 + 14) = 0;
            *((uint8 *)&script_threads_data_484100 + value_6 + 12) = 0;
            *(uint32 *)((char *)&script_threads_data_484100 + value_6 + 8) = 2;
            script_threads_long_4840c0 = (int64)&script_threads_data_484100 + value_6;
            pointer_1 = &script_threads_long_484600;
            store_stack_frame_pointer(&script_threads_long_484600, *(uint64 *)((char *)&script_threads_data_484100 + value_6 + 24));
            script_threads_long_4840c0 = 0;
        }
    LABEL_25:
        value_6 += 40;
        if (value_6 != 1280)
            continue;
        break;
    }
    value_7 = 0;
    while (2) {
        if (*((uint8 *)&script_threads_data_484100 + value_7 + 15) && *((uint8 *)&script_threads_data_484100 + value_7 + 14) &&
            (uint32)(*(uint32 *)((char *)&script_threads_data_484100 + value_7 + 8) - 1) <= 1) {
            if (*((uint8 *)&script_threads_data_484100 + value_7 + 12)) {
                if (script_threads_long_4840e0) {
                    if ((int)(((long (*)())script_threads_long_4840e0)(pointer_1) -
                              *(uint32 *)((char *)&script_threads_data_484100 + value_7 + 16)) < 0) {
                    LABEL_46:
                        *(uint64 *)&script_threads_block_484060 = script_threads_block_484060 + 1;
                        goto LABEL_37;
                    }
                } else if ((int)(1000 * script_threads_long_484080 / 0x3CuLL -
                                 *(uint32 *)((char *)&script_threads_data_484100 + value_7 + 16)) < 0) {
                    goto LABEL_46;
                }
            }
            *((uint8 *)&script_threads_data_484100 + value_7 + 14) = 0;
            *((uint8 *)&script_threads_data_484100 + value_7 + 12) = 0;
            *(uint32 *)((char *)&script_threads_data_484100 + value_7 + 8) = 2;
            script_threads_long_4840c0 = (int64)&script_threads_data_484100 + value_7;
            pointer_1 = &script_threads_long_484600;
            store_stack_frame_pointer(&script_threads_long_484600, *(uint64 *)((char *)&script_threads_data_484100 + value_7 + 24));
            script_threads_long_4840c0 = 0;
        }
    LABEL_37:
        value_7 += 40;
        if (value_7 != 1280)
            continue;
        break;
    }
    if (script_threads_long_4840f0)
        ((long (*)())script_threads_long_4840f0)(pointer_1);
LABEL_49:
    script_threads_byte_4840c8 = 0;
LABEL_50:
    value_8 = value_4 << 32;
    if (script_threads_long_4840a0 && (uint8)((long (*)())script_threads_long_4840a8)(pointer_1))
        script_threads_long_4840a0(pointer_1);
    value_9 = value_8 | value_3;
    if ((script_threads_byte_484088 & 1) != 0) {
        script_threads_long_4840d8 = 0;
        script_threads_byte_484088 = 0;
    }
    value_1 = __rdtsc();
    value_10 = ((uint32)value_1 | ((uint64)HIGH32(value_1) << 32)) - value_9 + value_5 - long_2056c8;
    if (value_10 > 0)
        _InterlockedAdd64(&long_2056d0, value_10);
    return value_1;
}

// Advances the frame count, runs due callbacks and resumes waiting routines.
void *process_tick_queue(int64 arg_1) {
    int64 i, value_4, value_5, value_6;
    int64 (*result)(void);
    void (**value_1)(int64);
    void (*value_2)(int64);
    void (*value_3)(int64);

    script_threads_long_4840d8 = arg_1;
    if (!script_threads_long_4840e8 || !(uint8)((long (*)())script_threads_long_4840e8)()) {
        script_threads_byte_4840d0 = (uint32)atomic_exchange(&script_threads_int_4840b0, 0) >= 6;
        ++script_threads_long_484080;
        *(uint64 *)&script_threads_block_484050 = script_threads_block_484050 + 1;
        for (i = script_threads_long_484048; script_threads_long_484048; i = script_threads_long_484048) {
            if (script_threads_data_483a40[3 * script_threads_long_484040 + 2] >= (uint64)script_threads_long_484080)
                break;
            value_1 = (void (**)(int64))&script_threads_data_483a40[3 * script_threads_long_484040];
            value_2 = *value_1;
            value_3 = value_1[1];
            script_threads_long_484040 = ((uint8)script_threads_long_484040 + 1) & 0x3F;
            script_threads_long_484048 = i - 1;
            ++*((uint64 *)&script_threads_block_484050 + 1);
            value_2(value_3);
        }
        value_4 = 0;
        while (1) {
            if ((uint32)(*(uint32 *)((char *)&script_threads_data_484100 + value_4 + 8) - 1) <= 1) {
                if (*((uint8 *)&script_threads_data_484100 + value_4 + 12)) {
                    if (script_threads_long_4840e0) {
                        if ((int)(script_threads_long_4840e0() - *(uint32 *)((char *)&script_threads_data_484100 + value_4 + 16)) < 0)
                            goto LABEL_17;
                    } else if ((int)(1000 * script_threads_long_484080 / 0x3CuLL -
                                     *(uint32 *)((char *)&script_threads_data_484100 + value_4 + 16)) < 0) {
                    LABEL_17:
                        *(uint64 *)&script_threads_block_484060 = script_threads_block_484060 + 1;
                        goto LABEL_10;
                    }
                }
                *((uint8 *)&script_threads_data_484100 + value_4 + 14) = 0;
                *((uint8 *)&script_threads_data_484100 + value_4 + 12) = 0;
                *(uint32 *)((char *)&script_threads_data_484100 + value_4 + 8) = 2;
                script_threads_long_4840c0 = (int64)&script_threads_data_484100 + value_4;
                store_stack_frame_pointer(&script_threads_long_484600, *(uint64 *)((char *)&script_threads_data_484100 + value_4 + 24));
                script_threads_long_4840c0 = 0;
            }
        LABEL_10:
            value_4 += 40;
            if (value_4 == 1280) {
                value_5 = 0;
                while (2) {
                    if (*((uint8 *)&script_threads_data_484100 + value_5 + 14) &&
                        (uint32)(*(uint32 *)((char *)&script_threads_data_484100 + value_5 + 8) - 1) <= 1) {
                        if (*((uint8 *)&script_threads_data_484100 + value_5 + 12)) {
                            if (script_threads_long_4840e0) {
                                if ((int)(script_threads_long_4840e0() - *(uint32 *)((char *)&script_threads_data_484100 + value_5 + 16)) <
                                    0) {
                                LABEL_28:
                                    *(uint64 *)&script_threads_block_484060 = script_threads_block_484060 + 1;
                                    goto LABEL_20;
                                }
                            } else if ((int)(1000 * script_threads_long_484080 / 0x3CuLL -
                                             *(uint32 *)((char *)&script_threads_data_484100 + value_5 + 16)) < 0) {
                                goto LABEL_28;
                            }
                        }
                        *((uint8 *)&script_threads_data_484100 + value_5 + 14) = 0;
                        *((uint8 *)&script_threads_data_484100 + value_5 + 12) = 0;
                        *(uint32 *)((char *)&script_threads_data_484100 + value_5 + 8) = 2;
                        script_threads_long_4840c0 = (int64)&script_threads_data_484100 + value_5;
                        store_stack_frame_pointer(&script_threads_long_484600,
                                                  *(uint64 *)((char *)&script_threads_data_484100 + value_5 + 24));
                        script_threads_long_4840c0 = 0;
                    }
                LABEL_20:
                    value_5 += 40;
                    if (value_5 != 1280)
                        continue;
                    break;
                }
                value_6 = 0;
            LABEL_32:
                if (*((uint8 *)&script_threads_data_484100 + value_6 + 14) &&
                    (uint32)(*(uint32 *)((char *)&script_threads_data_484100 + value_6 + 8) - 1) <= 1) {
                    if (*((uint8 *)&script_threads_data_484100 + value_6 + 12)) {
                        if (script_threads_long_4840e0) {
                            if ((int)(script_threads_long_4840e0() - *(uint32 *)((char *)&script_threads_data_484100 + value_6 + 16)) < 0) {
                            LABEL_39:
                                *(uint64 *)&script_threads_block_484060 = script_threads_block_484060 + 1;
                                goto LABEL_31;
                            }
                        } else if ((int)(1000 * script_threads_long_484080 / 0x3CuLL -
                                         *(uint32 *)((char *)&script_threads_data_484100 + value_6 + 16)) < 0) {
                            goto LABEL_39;
                        }
                    }
                    *((uint8 *)&script_threads_data_484100 + value_6 + 14) = 0;
                    *((uint8 *)&script_threads_data_484100 + value_6 + 12) = 0;
                    *(uint32 *)((char *)&script_threads_data_484100 + value_6 + 8) = 2;
                    script_threads_long_4840c0 = (int64)&script_threads_data_484100 + value_6;
                    store_stack_frame_pointer(&script_threads_long_484600, *(uint64 *)((char *)&script_threads_data_484100 + value_6 + 24));
                    script_threads_long_4840c0 = 0;
                }
            LABEL_31:
                value_6 += 40;
                if (value_6 == 1280)
                    break;
                goto LABEL_32;
            }
        }
    }
    result = script_threads_long_4840f0;
    if (script_threads_long_4840f0)
        return (int64 (*)(void))((long (*)())script_threads_long_4840f0)();
    return result;
}

// Clears the tick claim if it is held.
int64 release_tick_claim(void) {
    int64 result;

    result = (uint8)script_threads_byte_484088;
    if ((script_threads_byte_484088 & 1) != 0) {
        script_threads_long_4840d8 = 0;
        script_threads_byte_484088 = 0;
    }
    return result;
}

// Runs a function while holding the tick claim and records time spent.
int64 run_function_holding_tick(int64 arg_1, int64 (*pointer_1)(int64)) {
    char value_1;
    uint64 value_2, value_4, value_7, value_8;
    int64 value_3, value_5;
    uint32 value_6;
    int64 value_9;

    value_1 = script_threads_byte_484088;
    script_threads_byte_484088 = 1;
    if ((value_1 & 1) != 0) {
        return 0;
    } else {
        value_2 = __rdtsc();
        value_3 = (uint32)value_2;
        value_4 = (uint64)HIGH32(value_2) << 32;
        value_5 = long_2056c8;
        value_6 = pointer_1(arg_1);
        if ((uint8)value_6) {
            process_tick_queue(arg_1);
            if (script_threads_long_484098)
                script_threads_long_484098(arg_1);
            if (script_threads_long_4840a0 && (uint8)((long (*)())script_threads_long_4840a8)(arg_1))
                script_threads_long_4840a0(arg_1);
        }
        value_7 = value_4 | value_3;
        if ((script_threads_byte_484088 & 1) != 0) {
            script_threads_long_4840d8 = 0;
            script_threads_byte_484088 = 0;
        }
        value_8 = __rdtsc();
        value_9 = ((uint32)value_8 | ((uint64)HIGH32(value_8) << 32)) - value_7 + value_5 - long_2056c8;
        if (value_9 > 0)
            _InterlockedAdd64(&long_2056d0, value_9);
    }
    return value_6;
}

// Runs a callback only if the tick claim is free.
bool try_run_claimed_callback(void (*pointer_1)(uint64)) {
    char value_1;

    value_1 = script_threads_byte_484088;
    script_threads_byte_484088 = 1;
    if ((value_1 & 1) == 0) {
        pointer_1(pointer_1);
        if ((script_threads_byte_484088 & 1) != 0) {
            script_threads_long_4840d8 = 0;
            script_threads_byte_484088 = 0;
        }
    }
    return (value_1 & 1) == 0;
}

// Increments a counter and reports whether it passed a threshold.
bool count_tick_entry(void) {
    return (uint32)(atomic_fetch_add(&script_threads_int_4840b0, 1u) - 5) < 0xFFFFFFFA;
}

// Stores one value used by the routine scheduler.
void set_main_routine_marker(int64 arg_1) {
    script_threads_long_4840b8 = arg_1;
}

extern _UNKNOWN inside_118d65;

// Sets a stop flag only when a routine is running. Careful: it goes on inside of another function, and this C
// does not show what it hands over; the ELF uses the exact code.
int64 request_routine_stop(void) {
    if (!script_threads_long_4840c0)
        continue_at(inside_118d65);
    return set_routine_stop_flag();
}

// Sets the flag byte on the running routine. Careful: this C does not know where the original gets rax from; the
// ELF uses the exact code.
int64 set_routine_stop_flag() {
    int64 result;

    // Never set in the original either: leftovers of the registers.
    result = 0;
    AT(uint8, result, 15) = 1;
    return result;
}

// Returns one scheduler flag byte.
int64 get_routine_status_flag(void) {
    return (uint8)script_threads_byte_4840c8;
}

// Tells whether the entry counter is within a few calls after a mark.
bool is_in_tick_window(void) {
    bool result;

    result = 0;
    if (script_threads_long_4840b8 && (uint32)script_threads_int_4840cc >= 6 &&
        script_threads_int_4840b0 >= (uint32)script_threads_int_4840cc)
        return (uint32)(script_threads_int_4840b0 - script_threads_int_4840cc) < 6;
    return result;
}

// Tries to claim the tick until a time limit passes.
int64 wait_for_tick_claim(int64 (*pointer_1)(uint32 (*)(void)), uint32 arg_1, void (*pointer_2)(int64), int64 arg_2) {
    uint32 value_1;
    int value_2;
    char value_3;

    value_2 = pointer_1((uint32 (*)(void))pointer_1);
    LOW8(value_1) = 1;
    while (1) {
        value_3 = script_threads_byte_484088;
        script_threads_byte_484088 = 1;
        if ((value_3 & 1) == 0)
            break;
        if (((uint32 (*)(void))pointer_1)() - value_2 >= arg_1)
            return 0;
        mm_pause();
    }
    pointer_2(arg_2);
    if ((script_threads_byte_484088 & 1) != 0) {
        script_threads_long_4840d8 = 0;
        script_threads_byte_484088 = 0;
    }
    return value_1;
}

// Returns the flag set by the tick queue for this frame.
int64 get_new_frame_flag(void) {
    return (uint8)script_threads_byte_4840d0;
}

// Tells whether the tick is currently claimed.
char is_tick_claimed(void) {
    return script_threads_byte_484088 & 1;
}

// Forwards to another routine with its two arguments swapped.
int64 forward_tick_swapped_args(int64 arg_1, int64 arg_2) {
    run_guarded_script_tick((int64 *)arg_1);
    return call_routine_with_context(arg_2, arg_1);
}

// Stores the millisecond clock function.
void set_clock_function(int64 arg_1) {
    script_threads_long_4840e0 = arg_1;
}

// Stores a callback and its argument.
void set_tick_hook_callback(int64 arg_1, int64 arg_2) {
    script_threads_long_484090 = arg_1;
    if (!arg_1)
        arg_2 = 0;
    script_threads_long_484098 = arg_2;
}

// Stores the function that tells whether a new frame began.
void set_frame_check_function(int64 arg_1) {
    script_threads_long_4840e8 = arg_1;
}

// Stores a second callback and argument pair.
void set_routine_context_callback(int64 arg_1, int64 arg_2) {
    if (!arg_2)
        arg_1 = 0;
    script_threads_long_4840a0 = arg_1;
    script_threads_long_4840a8 = arg_2;
}

// Stores the function called after each processed tick.
void set_after_tick_function(int64 arg_1) {
    script_threads_long_4840f0 = arg_1;
}

// Returns the context of the tick in progress.
int64 get_current_tick_context(void) {
    return script_threads_long_4840d8;
}

// Returns milliseconds from the clock function or estimated from frames.
uint64 get_elapsed_milliseconds(void) {
    if (script_threads_long_4840e0)
        return script_threads_long_4840e0();
    else
        return 1000 * script_threads_long_484080 / 0x3CuLL;
}

// Returns the counted frames.
int64 get_frame_count(void) {
    return script_threads_long_484080;
}

// Copies the tick counters to the caller.
uint128 *get_tick_statistics(uint128 *pointer_1) {
    uint128 *result;

    result = pointer_1;
    pointer_1[2] = script_threads_block_484070;
    pointer_1[1] = script_threads_block_484060;
    *pointer_1 = script_threads_block_484050;
    return result;
}

// Stores one function pointer used by routines.
void set_routine_start_function(int64 arg_1) {
    script_threads_long_4840f8 = arg_1;
}

// Takes a free routine slot with its own stack for a function.
int64 create_script_routine(int64 arg_1, char arg_2) {
    uint32 value_1, value_4;
    bool value_2;
    int64 value_3, value_5, value_6;
    uint64 value_7;
    int *pointer_1;
    char *text_1;

    if (arg_1) {
        value_2 = 1;
        if ((uint32)(script_threads_int_484108 - 1) > 1) {
            pointer_1 = &script_threads_int_484108;
            value_3 = 0;
        } else {
            value_3 = 1;
            pointer_1 = (int *)&script_threads_block_484128 + 2;
            while (1) {
                LOW32(text_1) = *pointer_1 - 1;
                if ((uint32)text_1 > 1)
                    break;
                if (value_3 == 31) {
                    value_2 = 0;
                    goto LABEL_17;
                }
                value_4 = pointer_1[10] - 1;
                value_3 += 2;
                pointer_1 += 20;
                if (value_4 >= 2) {
                    value_2 = (uint64)(value_3 - 2) < 0x1F;
                    --value_3;
                    pointer_1 -= 10;
                    break;
                }
            }
        }
        if (script_threads_long_4840f8) {
            value_5 = 5 * value_3;
            value_6 = *((uint64 *)&script_threads_data_484100 + 5 * value_3 + 4);
            if (value_6 ||
                (value_6 = ((long (*)())script_threads_long_4840f8)(0x80000),
                 *((uint64 *)&script_threads_data_484100 + value_5 + 4) = value_6, LOW8(text_1) = 0, script_threads_long_4840f8) &&
                    value_6) {
                text_1 = (char *)&script_threads_data_484100 + 8 * value_5;
                value_7 = (value_6 + 0x80000) & 0xFFFFFFFFFFFFFFF0LL;
                *(uint64 *)(value_7 - 8) = 0;
                *(uint64 *)(value_7 - 16) = run_routine_entry;
                *(uint128 *)(value_7 - 32) = 0;
                *(uint128 *)(value_7 - 48) = 0;
                *(uint128 *)(value_7 - 64) = 0;
                *(uint64 *)text_1 = arg_1;
                *pointer_1 = 1;
                *((uint16 *)text_1 + 6) = 0;
                text_1[14] = 0;
                text_1[15] = arg_2;
                *((uint32 *)text_1 + 4) = 0;
                *((uint64 *)text_1 + 3) = value_7 - 64;
                LOW8(text_1) = 1;
            }
        } else {
            LOW8(text_1) = 0;
        }
    LABEL_17:
        LOW8(value_1) = (uint8)text_1 & value_2;
    } else {
        return 0;
    }
    return value_1;
}

// Tells whether any routine slot is in use.
bool has_active_routines(void) {
    int64 value_1;
    uint32 value_2;
    bool value_3;

    value_1 = 8;
    do {
        value_2 = *(uint32 *)((char *)&script_threads_data_484100 + value_1) - 1;
        if (value_2 < 2)
            break;
        value_3 = value_1 == 1248;
        value_1 += 40;
    } while (!value_3);
    return value_2 < 2;
}

// Tells whether a routine is currently running.
bool is_inside_script_routine(void) {
    return script_threads_long_4840c0 != 0;
}

// Suspends the running routine for a time and resumes it later.
char wait_in_script_routine(int64 arg_1, double amount_1) {
    char result;
    uint64 value_1, value_5, value_6, value_7, value_8;
    int64 value_2, value_3, thread_block_pointer, thread_block_pointer_2;
    int value_4;

    if (!script_threads_long_4840c0)
        return 0;
    if ((uint8)is_native_call_running())
        return 0;
    if (script_threads_long_4840e0)
        LOW32(value_1) = ((long (*)())script_threads_long_4840e0)(amount_1);
    else
        value_1 = 1000 * script_threads_long_484080 / 0x3CuLL;
    value_2 = script_threads_long_4840c0;
    AT(uint32, script_threads_long_4840c0, 16) = arg_1 + value_1;
    AT(uint8, value_2, 12) = 1;
    if (LOW32(long_203d40[0])) {
        value_3 = long_203d68;
        value_4 = 0;
        if (value_3 == get_thread_block_pointer())
            value_4 = long_203d40[0];
    } else {
        value_4 = 0;
    }
    thread_block_pointer = get_thread_block_pointer();
    value_5 = __rdtsc();
    if (long_203d68 == thread_block_pointer && LOW8(long_203d40[0])) {
        value_6 = value_5 - long_2a3250;
        data_2a3260[(uint32)LOW8(long_203d40[0]) - 1] += value_5 - long_2a3250;
        long_2056c8 += value_6;
    }
    long_2a3250 = value_5;
    long_203d68 = thread_block_pointer;
    LOW32(long_203d40[0]) = 0;
    store_stack_frame_pointer((uint64 *)(script_threads_long_4840c0 + 24), script_threads_long_484600);
    thread_block_pointer_2 = get_thread_block_pointer();
    value_7 = __rdtsc();
    if (long_203d68 == thread_block_pointer_2 && LOW8(long_203d40[0])) {
        value_8 = value_7 - long_2a3250;
        data_2a3260[(uint32)LOW8(long_203d40[0]) - 1] += value_7 - long_2a3250;
        long_2056c8 += value_8;
    }
    long_2a3250 = value_7;
    long_203d68 = thread_block_pointer_2;
    LOW32(long_203d40[0]) = value_4;
    result = 1;
    if (value_4)
        HIGH32(long_203d40[0]) = value_4;
    return result;
}

// Marks the routine and yields so it can finish. Careful: this C does not know where the original gets xmm0_8
// from; the ELF uses the exact code.
int64 end_script_routine_wait(void) {
    double amount_1;
    int64 result;

    // Never set in the original either: leftovers of the registers.
    amount_1 = 0;
    if (!script_threads_long_4840c0 || (uint8)is_native_call_running())
        return 0;
    AT(uint8, script_threads_long_4840c0, 14) = 1;
    LOW8(result) = wait_in_script_routine(0, amount_1);
    return result;
}

// Yields the running routine for one frame. Careful: this C does not know where the original gets xmm0_8 from;
// the ELF uses the exact code.
int64 yield_script_routine_frame(void) {
    double amount_1;
    int64 value_1, result;

    // Never set in the original either: leftovers of the registers.
    amount_1 = 0;
    value_1 = script_threads_long_4840c0;
    if (!script_threads_long_4840c0)
        return 0;
    AT(uint8, script_threads_long_4840c0, 13) = 1;
    LOW8(result) = wait_in_script_routine(0, amount_1);
    AT(uint8, value_1, 13) = 0;
    return result;
}

// Returns the slot number of the running routine or minus one.
int64 get_current_routine_index(void) {
    if (script_threads_long_4840c0)
        return -858993459 * (uint32)((uint64)(script_threads_long_4840c0 - (uint64)&script_threads_data_484100) >> 3);
    else
        return 0xFFFFFFFFLL;
}

// Tells whether a routine slot is active with its yield mark set.
bool is_routine_in_marked_yield(uint32 arg_1) {
    return arg_1 <= 0x1F && (uint32)(*((uint32 *)&script_threads_data_484100 + 10 * arg_1 + 2) - 1) <= 1 &&
           *((uint8 *)&script_threads_data_484100 + 40 * arg_1 + 13) != 0;
}

// Clears the tick queue and all routine slots.
int64 reset_script_routines(void) {
    int64 result;

    result = memset();
    script_threads_block_484050 = 0;
    script_threads_block_484060 = 0;
    script_threads_block_484070 = 0;
    script_threads_long_484080 = 0;
    script_threads_byte_484088 = 0;
    script_threads_long_4840e0 = 0;
    script_threads_long_4840e8 = 0;
    script_threads_long_484090 = 0;
    script_threads_long_484098 = 0;
    script_threads_long_4840a0 = 0;
    script_threads_long_4840f0 = 0;
    script_threads_long_4840a8 = 0;
    script_threads_int_4840b0 = 0;
    script_threads_byte_4840c8 = 0;
    script_threads_byte_4840d0 = 0;
    script_threads_long_4840b8 = 0;
    script_threads_int_4840cc = 0;
    script_threads_int_484608 = 0;
    script_threads_long_4840d8 = 0;
    script_threads_data_484100 = 0;
    script_threads_block_484110 = 0;
    script_threads_long_484120 = 0;
    script_threads_block_484128 = 0;
    script_threads_block_484138 = 0;
    script_threads_long_484148 = 0;
    script_threads_block_484150 = 0;
    script_threads_block_484160 = 0;
    script_threads_long_484170 = 0;
    script_threads_block_484178 = 0;
    script_threads_block_484188 = 0;
    script_threads_long_484198 = 0;
    script_threads_block_4841a0 = 0;
    script_threads_block_4841b0 = 0;
    script_threads_long_4841c0 = 0;
    script_threads_block_4841d8 = 0;
    script_threads_block_4841c8 = 0;
    script_threads_long_4841e8 = 0;
    script_threads_block_484200 = 0;
    script_threads_block_4841f0 = 0;
    script_threads_long_484210 = 0;
    script_threads_block_484228 = 0;
    script_threads_block_484218 = 0;
    script_threads_long_484238 = 0;
    script_threads_block_484250 = 0;
    script_threads_block_484240 = 0;
    script_threads_long_484260 = 0;
    script_threads_block_484278 = 0;
    script_threads_block_484268 = 0;
    script_threads_long_484288 = 0;
    script_threads_block_4842a0 = 0;
    script_threads_block_484290 = 0;
    script_threads_long_4842b0 = 0;
    script_threads_block_4842b8 = 0;
    script_threads_block_4842c8 = 0;
    script_threads_long_4842d8 = 0;
    script_threads_block_4842f0 = 0;
    script_threads_block_4842e0 = 0;
    script_threads_long_484300 = 0;
    script_threads_block_484318 = 0;
    script_threads_block_484308 = 0;
    script_threads_long_484328 = 0;
    script_threads_block_484340 = 0;
    script_threads_block_484330 = 0;
    script_threads_long_484350 = 0;
    script_threads_block_484368 = 0;
    script_threads_block_484358 = 0;
    script_threads_long_484378 = 0;
    script_threads_block_484390 = 0;
    script_threads_block_484380 = 0;
    script_threads_long_4843a0 = 0;
    script_threads_block_4843b8 = 0;
    script_threads_block_4843a8 = 0;
    script_threads_long_4843c8 = 0;
    script_threads_block_4843e0 = 0;
    script_threads_block_4843d0 = 0;
    script_threads_long_4843f0 = 0;
    script_threads_block_484408 = 0;
    script_threads_block_4843f8 = 0;
    script_threads_long_484418 = 0;
    script_threads_block_484430 = 0;
    script_threads_block_484420 = 0;
    script_threads_long_484440 = 0;
    script_threads_block_484458 = 0;
    script_threads_block_484448 = 0;
    script_threads_long_484468 = 0;
    script_threads_block_484480 = 0;
    script_threads_block_484470 = 0;
    script_threads_long_484490 = 0;
    script_threads_block_4844a8 = 0;
    script_threads_block_484498 = 0;
    script_threads_long_4844b8 = 0;
    script_threads_block_4844d0 = 0;
    script_threads_block_4844c0 = 0;
    script_threads_long_4844e0 = 0;
    script_threads_block_4844f8 = 0;
    script_threads_block_4844e8 = 0;
    script_threads_long_484508 = 0;
    script_threads_block_484520 = 0;
    script_threads_block_484510 = 0;
    script_threads_long_484530 = 0;
    script_threads_block_484548 = 0;
    script_threads_block_484538 = 0;
    script_threads_long_484558 = 0;
    script_threads_block_484570 = 0;
    script_threads_block_484560 = 0;
    script_threads_long_484580 = 0;
    script_threads_block_484598 = 0;
    script_threads_block_484588 = 0;
    script_threads_long_4845a8 = 0;
    script_threads_block_4845c0 = 0;
    script_threads_block_4845b0 = 0;
    script_threads_long_4845d0 = 0;
    script_threads_block_4845e8 = 0;
    script_threads_block_4845d8 = 0;
    script_threads_long_4845f8 = 0;
    script_threads_long_4840f8 = 0;
    script_threads_long_4840c0 = 0;
    script_threads_long_484600 = 0;
    return result;
}

// Entry of a routine: runs its function, marks it finished and switches back.
void __noreturn run_routine_entry(void) {
    int64 value_1;

    (*(void (**)(void))script_threads_long_4840c0)();
    value_1 = script_threads_long_4840c0;
    AT(uint32, script_threads_long_4840c0, 8) = 3;
    store_stack_frame_pointer((uint64 *)(value_1 + 24), script_threads_long_484600);
    BUG();
}

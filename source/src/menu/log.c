// ============================================================================
//  Log
//  Writing the menu's log file.
//
//  In this file:
//    Writing The Log                              5
//    Log Entries                                  3
// ============================================================================

#include "functions.h"

// ============================================================================
//  Writing The Log
// ============================================================================

// Formats a line, folds repeats and queues it for the menu log.
int64 write_log_line(int64 text, ...) {
    uint8 value_1;
    uint64 value_2;
    int64 i, value_3, value_6, value_9, result;
    int value_4, value_10, value_11;
    bool value_5;
    int128 wide_1, wide_2;
    char value_7;
    uint32 value_8;
    gcc_va_list va;
    int64 *pointer_1;
    uint8 *pointer_2;
    uint8 *pointer_3;
    uint8 *format_string_2;
    uint8 *format_string_args_2;
    uint8 *pointer_4;
    uint8 buffer_1[126];
    uint8 buffer_2[2];
    uint8 buffer_3[38];
    uint8 buffer_4[10];
    uint32 buffer_5[7];
    char buffer_6[2];
    uint8 buffer_7[33];

    value_1 = 63;
    value_2 = 0x100000;
    pointer_1 = &long_2ce9a0;
    for (i = 0; i != 3; ++i) {
        pointer_2 = (uint8 *)(*pointer_1 - (uint64)buffer_7);
        if (*pointer_1 <= (uint64)buffer_7)
            pointer_2 = &buffer_7[-*pointer_1];
        if (*pointer_1) {
            if ((uint64)pointer_2 < value_2) {
                value_1 = aPsa_0[i];
                value_2 = (uint64)pointer_2;
            }
        }
        ++pointer_1;
    }
    wide_2 = 0u;
    if (clock_gettime_function) {
        ((long (*)())clock_gettime_function)(&wide_2, buffer_7, value_2);
        value_3 = wide_2;
        if (!(log_byte_2d199c & 1 | ((int64)wide_2 <= 0)) && log_guard_function) {
            *(uint64 *)&va[0].gp_offset = 0;
            value_4 = log_guard_function(wide_2, va, buffer_3, buffer_5);
            value_5 = value_4 == 0 && *(uint64 *)&va[0].gp_offset > 0LL;
            value_3 = wide_2;
            if (value_5)
                log_long_2d19a0 = *(uint64 *)&va[0].gp_offset - wide_2;
            log_byte_2d199c = 1;
        }
    } else {
        value_3 = 0;
    }
    wide_1 = log_long_2d19a0 + value_3;
    buffer_5[0] = (uint32)(wide_1 % 86400) / 0xE10;
    buffer_5[1] = (uint32)(wide_1 % 86400) / 0x3C % 0x3C;
    buffer_5[2] = (uint32)(wide_1 % 86400) % 0x3C;
    value_6 = 0;
    buffer_5[3] = DWORD2(wide_2) / 0x3E8;
    pointer_3 = buffer_1;
    value_7 = (DWORD2(wide_2) / 0x186A0 % 0xA) | 0x30;
    while (value_6 != 4) {
        if (value_6 == 3)
            *pointer_3++ = value_7;
        value_8 = buffer_5[value_6];
        *pointer_3 = (value_8 / 0xA % 0xA) | 0x30;
        pointer_3[1] = (value_8 % 0xA) | 0x30;
        value_9 = 3LL * (value_6 == 2);
        if (value_6 == 3)
            value_9 = 2;
        ++value_6;
        pointer_3[2] = log_text_25fead[value_9];
        pointer_3 += 3;
    }
    buffer_6[0] = value_1;
    buffer_6[1] = 0;
    format_string_2 = (uint8 *)format_string(pointer_3, buffer_2, "f%u %s ", menu_frame_counter, buffer_6);
    va_start(va, text);
    format_string_args_2 = format_string_args(format_string_2, buffer_2, (char *)text, &va[0].gp_offset);
    *(uint16 *)format_string_args_2 = 10;
    pointer_4 = format_string_args_2 + 1;
    value_10 = -2128831035;
    while (format_string_2 < pointer_4) {
        value_11 = (uint8)*format_string_2++;
        value_10 = 16777619 * (value_11 ^ value_10);
    }
    lock_log_queue();
    if (value_10 == log_int_2d19a8) {
        ++log_line_count;
    } else {
        if (log_line_count) {
            *(uint8 *)format_string(buffer_3, buffer_4, "  (previous line x%u more)\n", log_line_count) = 0;
            queue_log_line(buffer_3);
        }
        log_line_count = 0;
        log_int_2d19a8 = value_10;
        queue_log_line(buffer_1);
    }
    log_queue_lock = 0;
    if (value_1 == 83)
        return flush_log_to_file();
    result = value_1;
    if (value_1 == 80)
        return flush_log_to_file();
    return result;
}

extern _UNKNOWN loc_1FB;

// Writes queued log lines to menu.log and rotates the file.
int64 flush_log_to_file() {
    int64 result, value_1, value_2, current_log_file_handle, value_3, value_4, value_5;
    uint32 i;
    int value_6;
    const char *text;
    char *text_1;
    uint8 buffer_1[184];

    // Never set in the original either: leftovers of the registers.
    value_4 = 0;
    value_5 = 0;
    result = (uint32)log_queue_read_index;
    if (log_queue_read_index != log_queue_write_index) {
        result = (uint32)atomic_exchange(&log_flush_requested, 1);
        if (!(uint32)result) {
            if (!has_log_been_flushed) {
                if (get_old_loader_block()) {
                    has_log_been_flushed = 1;
                    (*(uint64 *)0x9200000830) = 2;
                } else if (file_open_function && file_read_function && file_write_function && data_2cec28 && file_rename_function &&
                           data_2cec38) {
                    has_log_been_flushed = 1;
                    ((long (*)())data_2cec28)("/data/leonida", 511);
                    text = (uint8 *)(&loc_1FB + 4);
                    ((long (*)())data_2cec28)("/data/leonida/logs", 511);
                    open_menu_log(0);
                }
            }
            for (i = 0;; ++i) {
                result = (uint32)log_queue_read_index;
                if (log_queue_read_index == log_queue_write_index || i >= 6 && log_file_handle >= 0)
                    break;
                lock_log_queue();
                value_2 = 0;
                text_1 = (char *)&log_queue_lines + 128 * (log_queue_read_index & 0x3F);
                do {
                    LOW8(value_1) = text_1[value_2];
                    buffer_1[value_2++] = value_1;
                } while ((uint8)value_1);
                ++log_queue_read_index;
                log_queue_lock = 0;
                current_log_file_handle = (uint32)log_file_handle;
                if (log_file_handle >= 0) {
                    value_3 = -1;
                    while (buffer_1[++value_3] != 0)
                        ;
                    if ((int)value_3 + log_bytes_written < 262145 ||
                        (((long (*)())file_write_function)((uint32)log_file_handle, text, value_1, value_2),
                         text = "/data/leonida/logs/menu.log.1",
                         ((long (*)())file_rename_function)("/data/leonida/logs/menu.log", "/data/leonida/logs/menu.log.1"),
                         open_menu_log(1), current_log_file_handle = (uint32)log_file_handle, log_file_handle >= 0)) {
                        text = buffer_1;
                        value_6 = ((long (*)())file_read_function)(current_log_file_handle, buffer_1, value_3, value_2);
                        if (value_6 < 0) {
                            ((long (*)())file_write_function)((uint32)log_file_handle, buffer_1, value_4, value_5);
                            log_file_handle = -1;
                            (*(uint64 *)0x9200000830) = value_6;
                        } else {
                            log_bytes_written += value_3;
                        }
                    }
                }
            }
            log_flush_requested = 0;
        }
    }
    return result;
}

// Waits for and takes the log lock.
int64 lock_log_queue(void) {
    int64 result;

    result = 1;
    while (atomic_exchange(&log_queue_lock, 1))
        mm_pause();
    return result;
}

// Copies a line into the 64-slot log queue or counts it as dropped.
int64 queue_log_line(int64 arg_1) {
    int64 result, value_1;
    char value_2;
    uint8 *pointer_1;

    result = (uint32)(log_queue_write_index - log_queue_read_index);
    if ((uint32)result < 0x40) {
        value_1 = 0;
        pointer_1 = &log_queue_lines[128 * (log_queue_write_index & 0x3F)];
        while ((uint32)value_1 != 127) {
            value_2 = AT(uint8, arg_1, value_1);
            pointer_1[value_1] = value_2;
            if (!value_2)
                break;
            ++value_1;
        }
        log_queue_lines[128 * (log_queue_write_index & 0x3F) + 127] = 0;
        return (uint32)++log_queue_write_index;
    } else {
        ++int_2d19bc;
    }
    return result;
}

// Opens the menu log file, truncating or appending, and records its size.
int64 open_menu_log(int arg_1) {
    int value_1, value_2, value_3;
    int64 result;

    value_1 = file_open_function("/data/leonida/logs/menu.log", ((arg_1 != 0) << 10) | 0x209u, 438);
    log_file_handle = value_1;
    value_2 = 1;
    if (value_1 < 0)
        value_2 = value_1;
    (*(uint64 *)0x9200000830) = value_2;
    if (log_file_handle < 0) {
        result = 0;
    } else {
        value_3 = data_2cec38((uint32)log_file_handle, 0, 2);
        result = value_3 & (uint32) ~(value_3 >> 31);
    }
    log_bytes_written = result;
    return result;
}

// ============================================================================
//  Log Entries
// ============================================================================

// Records a failed pointer check in the shared guard ring and logs it.
int64 log_bad_pointer_guard(uint32 arg_1, int64 arg_2, int64 arg_3) {
    uint32 value_1;
    int64 value_2;
    char value_3, i;
    char *text;

    if ((*(uint64 *)0x9200000900) != 1196379207) {
        (*(uint64 *)0x9200000904) = 0;
        (*(uint64 *)0x9200000900) = 1196379207;
    }
    value_1 = 1;
    value_2 = 24LL * (atomic_fetch_add((volatile int32 *)0x9200000904LL, 1u) % 0x30u);
    AT(uint32, value_2, 0x9200000910LL) = menu_frame_counter;
    AT(uint32, value_2, 0x9200000914LL) = arg_1;
    AT(uint64, value_2, 0x9200000918LL) = arg_2;
    AT(uint64, value_2, 0x9200000920LL) = arg_3;
    text = "BOOT";
    while (1) {
        value_3 = *text;
        if (value_1 >= arg_1 || !value_3)
            break;
        ++text;
        for (i = 1; i; i = *text++)
            ;
        ++value_1;
    }
    if (!value_3)
        text = "?";
    return write_log_line("guard %s %x %x", text, arg_2);
}

// Appends a line made of a marker, label and value to a text buffer.
uint8 *append_info_line(uint8 *pointer_1, int64 arg_1, char arg_2, uint8 *pointer_2, uint8 *pointer_3) {
    uint64 value_1;
    uint8 *result;

    result = pointer_1;
    if ((uint64)pointer_1 < arg_1 - 4) {
        value_1 = arg_1 - 2;
        *pointer_1 = arg_2;
        while (1) {
            ++result;
            if (!pointer_2 || !*pointer_2 || (uint64)result >= value_1)
                break;
            *result = *pointer_2++;
        }
        while (pointer_3 && *pointer_3 && (uint64)result < value_1)
            *result++ = *pointer_3++;
        *(uint16 *)result++ = 10;
    }
    return result;
}

// Logs eight values of a wheel list entry.
int64 log_wheel_list_entry(int arg_1, int64 arg_2, uint32 arg_3) {
    return write_log_line("rwheel list: %s %x+%x: %x %x %x %x %x %x", arg_1, arg_2, arg_3, AT(uint64, arg_2, arg_3),
                          *(uint64 *)(arg_2 + arg_3 + 8), (uint32) * (uint128 *)(arg_2 + arg_3 + 16), *(uint64 *)(arg_2 + arg_3 + 24),
                          (uint32) * (uint128 *)(arg_2 + arg_3 + 32), *(uint64 *)(arg_2 + arg_3 + 40));
}

// ============================================================================
//  Log
//  Writes the kernel log and the log files of the loader, menu, television
//  and AirPlay.
//
//  In this file:
//    Kernel Log                                   4
//    Loader Log                                   2
//    Menu Logs                                    3
//    AirPlay Logs                                 5
//    Built Again For Game 1.003.001               5
// ============================================================================

#include "functions.h"

// ============================================================================
//  Kernel Log
// ============================================================================

// Formats a message, prefixes it with the process id and writes it to the kernel log.
int64 klog_printf(int64 text, ...) {
    void (*value_1)(uint8 *, int64, char *, ...);
    int64 text_2;
    int64 value_2;
    uint32 do_syscall_2;
    uint8 buffer_1[528];
    Vec256 vector_1;
    Vec256 vector_2;
    Vec256 vector_3;
    Vec256 vector_4;
    Vec256 vector_5;
    Vec256 vector_6;
    Vec256 vector_7;
    Vec256 vector_8;
    Vec256 vector_9;
    Vec256 vector_10;
    Vec256 vector_11;
    Vec256 vector_12;
    Vec256 vector_13;
    Vec256 vector_14;
    Vec256 vector_15;
    Vec256 vector_16;
    char buffer_2[32];
    gcc_va_list va;

    // Never set in the original either: leftovers of the registers.
    text_2 = 0;
    value_2 = 0;
    memset(&vector_16, 0, sizeof(vector_16));
    memset(&vector_15, 0, sizeof(vector_15));
    memset(&vector_14, 0, sizeof(vector_14));
    memset(&vector_13, 0, sizeof(vector_13));
    memset(&vector_12, 0, sizeof(vector_12));
    memset(&vector_11, 0, sizeof(vector_11));
    memset(&vector_10, 0, sizeof(vector_10));
    memset(&vector_9, 0, sizeof(vector_9));
    memset(&vector_8, 0, sizeof(vector_8));
    memset(&vector_7, 0, sizeof(vector_7));
    memset(&vector_6, 0, sizeof(vector_6));
    memset(&vector_5, 0, sizeof(vector_5));
    memset(&vector_4, 0, sizeof(vector_4));
    memset(&vector_3, 0, sizeof(vector_3));
    memset(&vector_2, 0, sizeof(vector_2));
    memset(&vector_1, 0, sizeof(vector_1));
    va_start(va, text);
    libc_vsnprintf(&vector_1, 512, text, va, 0.0);
    value_1 = (void (*)(uint8 *, int64, char *, ...))libc_snprintf;
    do_syscall_2 = do_syscall(20, 512, text_2, value_2);
    buffer_2[0] = 0;
    do_syscall(616, do_syscall_2, buffer_2, 32);
    if (!buffer_2[0])
        libc_snprintf(buffer_2, 32, "pid:%d", do_syscall_2);
    value_1(buffer_1, 528, "<118>[%s] %s", buffer_2, (char *)&vector_1);
    return do_syscall(601, 7, buffer_1, 0);
}

// Writes a plain text line with the process id to the kernel log.
int64 klog_puts(const char *text) {
    int64 text_2, value_1, text_3;
    void (*value_2)(uint8 *, int64, char *, ...);
    uint32 do_syscall_2;
    uint8 buffer_1[512];
    char buffer_2[64];

    // Never set in the original either: leftovers of the registers.
    text_2 = 0;
    value_1 = 0;
    text_3 = 0;
    value_2 = (void (*)(uint8 *, int64, char *, ...))libc_snprintf;
    do_syscall_2 = do_syscall(20, text_3, text_2, value_1);
    buffer_2[0] = 0;
    do_syscall(616, do_syscall_2, buffer_2, 32);
    if (!buffer_2[0])
        libc_snprintf(buffer_2, 32, "pid:%d", do_syscall_2);
    value_2(buffer_1, 512, "<118>[%s] %s\n", buffer_2, text);
    return do_syscall(601, 7, buffer_1, 0);
}

// Writes a text plus the current error string to the kernel log.
int64 klog_perror(const char *text) {
    int64 text_2, value_1, text_3;
    void (*value_2)(uint8 *, int64, char *, ...);
    uint32 do_syscall_2;
    int64 (*value_3)(uint64);
    uint32 *pointer_1;
    char *text_1;
    uint8 buffer_1[512];
    char buffer_2[64];

    // Never set in the original either: leftovers of the registers.
    text_2 = 0;
    value_1 = 0;
    text_3 = 0;
    value_2 = (void (*)(uint8 *, int64, char *, ...))libc_snprintf;
    do_syscall_2 = do_syscall(20, text_3, text_2, value_1);
    buffer_2[0] = 0;
    do_syscall(616, do_syscall_2, buffer_2, 32);
    if (!buffer_2[0])
        libc_snprintf(buffer_2, 32, "pid:%d", do_syscall_2);
    value_3 = (int64 (*)(uint64))libc_strerror;
    pointer_1 = (uint32 *)libc_error_function();
    text_1 = (char *)value_3(*pointer_1);
    value_2(buffer_1, 512, "<118>[%s] %s: %s\n", buffer_2, text, text_1);
    return do_syscall(601, 7, buffer_1, 0);
}

// Resolves snprintf, strerror, vsnprintf and __error.
int64 resolve_log_functions(void) {
    uint32 value_1;

    value_1 = -1;
    libc_snprintf = resolve_symbol_by_name(0xFFFFFFFF, 2u, "snprintf");
    if (libc_snprintf) {
        libc_strerror = resolve_symbol_by_name(0xFFFFFFFF, 2u, "strerror");
        if (libc_strerror) {
            libc_vsnprintf = resolve_symbol_by_name(0xFFFFFFFF, 2u, "vsnprintf");
            if (libc_vsnprintf) {
                libc_error_function = resolve_symbol_by_name(0xFFFFFFFF, 1u, "__error");
                if (libc_error_function)
                    return 0;
                libc_error_function = resolve_symbol_by_name(0xFFFFFFFF, 0x2001u, "__error");
                if (libc_error_function)
                    return 0;
            }
        }
    }
    return value_1;
}

// ============================================================================
//  Loader Log
// ============================================================================

// Appends a time stamped line to the loader log file.
int log_line(const char *text) {
    int value_1;
    void *pointer_1;
    void *pointer_2;
    char tp[56];
    char s[40];
    int64 buffer_1[5];

    pointer_1 = fopen("/data/leonida/logs/loader.log", "a");
    if (pointer_1 || (create_data_folders(), (pointer_1 = fopen("/data/leonida/logs/loader.log", "a")) != 0) ||
        (pointer_1 = fopen("/data/leonida/loader.log", "a")) != 0) {
        pointer_2 = pointer_1;
        buffer_1[0] = time(0);
        localtime_s(buffer_1, tp);
        strftime(s, 0x20u, "%Y-%m-%d %H:%M:%S", tp);
        fprintf(pointer_2, "[%s] %s\n", s, text);
        fclose(pointer_2);
        LOW32(pointer_1) = get_firmware_version();
        if ((uint32)pointer_1 >= 0x14000000) {
            LOW32(pointer_1) = open("/data/leonida/logs/loader.log", 1);
            if ((int)pointer_1 >= 0) {
                value_1 = (int)pointer_1;
                fsync((int)pointer_1);
                LOW32(pointer_1) = close(value_1);
            }
        }
    }
    return (int)pointer_1;
}

// Formats a message and writes it as a loader log line.
int log_printf(char *format, ...) {
    gcc_va_list arg;
    char s[512];

    va_start(arg, format);
    vsnprintf(s, 0x200u, format, arg);
    return log_line(s);
}

// ============================================================================
//  Menu Logs
// ============================================================================

// Copies the menu's black box record into a file, keeping the previous one.
int save_menu_blackbox(void) {
    int64 value_1;
    int128 wide_1, wide_2;
    Vec256 vector_1;
    int current_blackbox_saved_at;
    int128 wide_3; // rdx OVERLAPPED
    int value_2;
    int value_3;
    int value_4;
    int value_5;
    uint64 value_6;
    uint32 value_7;
    int menu_memory;
    int value_8;
    int128 wide_4;
    uint32 value_9;
    int value_10;
    int64 value_11;
    int value_12;
    int64 value_13;
    uint64 value_14;
    uint32 value_15;
    int value_16;
    int value_17;
    int *current_blackbox_read_buffer;
    int64 value_18;
    int value_19;
    int value_20;
    int value_21;
    uint64 buf[138];
    Vec256 vector_2;
    int128 wide_5;
    int value_22;
    int value_23;
    int64 value_24;
    uint64 value_25;
    int current_blackbox_byte_count;
    uint32 value_26;
    int current_blackbox_slow_until;
    int64 value_27;
    int value_28;
    uint64 value_29;
    int64 value_30;
    int64 tp;
    uint64 tp_8;
    Vec256 vector_3;
    int value_31;
    uint32 buffer_1[11];

    if (is_direct_memory_access_enabled) {
        LOW32(value_1) = copy_game_memory_direct(menu_mailbox_address + 1952, &vector_3, 0x20u, 0);
        if ((uint32)value_1)
            return value_1;
    } else {
        LOW32(value_1) = read_game_memory((void *)pid, (int)menu_mailbox_address + 1952, &vector_3, 32);
        if ((uint32)value_1)
            return value_1;
    }
    if (is_direct_memory_access_enabled) {
        LOW32(value_1) = copy_game_memory_direct(menu_mailbox_address + 1952, &vector_2, 0x20u, 0);
        if ((uint32)value_1)
            return value_1;
    } else {
        LOW32(value_1) = read_game_memory((void *)pid, (int)menu_mailbox_address + 1952, &vector_2, 32);
        if ((uint32)value_1)
            return value_1;
    }
    wide_1 = *(uint128 *)vector_3.m256_f32;
    wide_2 = *(uint128 *)&vector_3.m256_f32[4];
    *(uint128 *)vector_1.m256i_i8 = JOIN128(*((uint64 *)&wide_1 + 1), *(uint64 *)vector_3.m256_f32) ^ *(uint128 *)vector_2.m256_f32;
    *(uint128 *)&vector_1.m256i_u64[2] =
        JOIN128(*((uint64 *)&wide_2 + 1), *(uint64 *)&vector_3.m256_f32[4]) ^ *(uint128 *)&vector_2.m256_f32[4];
    if (v256_ptestz(vector_1, vector_1)) {
        *(float *)&value_1 = vector_3.m256_f32[4];
        if ((LOW32(vector_3.m256_f32[0]) ^ 0x31584242 | LOW32(vector_3.m256_f32[2]) ^ 0x800 | LOW32(vector_3.m256_f32[3]) ^ 0x40) == 0 &&
            *(uint64 *)&vector_3.m256_f32[4] != 0) {
            LOW32(value_1) = is_direct_memory_access_enabled
                                 ? copy_game_memory_direct(*(uint64 *)&vector_3.m256_f32[4], buffer_1, 4u, 0)
                                 : (uint32)read_game_memory((void *)pid, LOW32(vector_3.m256_f32[4]), buffer_1, 4);
            if (!(uint32)value_1) {
                if (menu_blackbox_file >= 0) {
                    if (LOW32(vector_3.m256_f32[1]) == log_int_443df00) {
                        *(float *)&value_1 = vector_3.m256_f32[4];
                        if (*(uint64 *)&vector_3.m256_f32[4] == log_long_443df08) {
                            current_blackbox_saved_at = blackbox_saved_at;
                        LABEL_26:
                            if (buffer_1[0] != current_blackbox_saved_at) {
                                clock_gettime(4, buf);
                                wide_3 = buf[1] >> 3;
                                *(int128 *)((char *)&wide_3 - 8) = 0x20C49BA5E353F7CFuLL;
                                value_2 = buffer_1[0];
                                value_29 = (wide_3 * (uint128)0x20C49BA5E353F7CFuLL) >> 64;
                                if (buffer_1[0] - blackbox_saved_at < 0) {
                                    value_3 = 0;
                                } else {
                                    value_3 = blackbox_saved_at - 16;
                                    if ((uint32)blackbox_saved_at < 0x10)
                                        value_3 = 0;
                                }
                                value_4 = buffer_1[0] - 2048;
                                if ((uint32)(buffer_1[0] - value_3) < 0x801)
                                    value_4 = value_3;
                                value_30 = buf[0];
                                if (value_4 == buffer_1[0]) {
                                    value_5 = buffer_1[0];
                                LABEL_36:
                                    value_6 = value_29 >> 4;
                                    clock_gettime(4, &tp);
                                    value_7 = 1000000 * (tp - value_30) + ((uint64)(((tp_8 >> 3) * (uint128)0LL) >> 64) >> 4) - value_6;
                                    if (blackbox_slow_until < value_7)
                                        blackbox_slow_until =
                                            1000000 * (tp - value_30) + ((uint64)(((tp_8 >> 3) * (uint128)0LL) >> 64) >> 4) - value_6;
                                    clock_gettime(0, &tp);
                                    menu_memory = read_menu_memory(menu_mailbox_address, buf, 0x450u);
                                    value_8 = 0;
                                    if (!menu_memory)
                                        value_8 = buf[1];
                                    wide_4 = log_block_ab7300;
                                    HIGH32(wide_4) = LOW32(vector_3.m256_f32[1]);
                                    wide_5 = wide_4;
                                    value_22 = buffer_1[0];
                                    value_23 = value_8;
                                    value_24 = *(uint64 *)&vector_3.m256_f32[6];
                                    value_25 = 1000 * tp + tp_8 / 0xF4240;
                                    current_blackbox_byte_count = blackbox_byte_count;
                                    value_26 = value_7;
                                    current_blackbox_slow_until = blackbox_slow_until;
                                    value_27 = 0;
                                    value_28 = 0;
                                    pwrite(menu_blackbox_file, &wide_5, 0x40u, 0);
                                    LOW32(value_1) = buffer_1[0];
                                    value_9 = buffer_1[0] - value_5;
                                    value_10 = value_5 + 16;
                                    if (value_9 < 0x11)
                                        value_10 = buffer_1[0];
                                    blackbox_saved_at = value_10;
                                } else {
                                    value_5 = buffer_1[0];
                                    while (1) {
                                        value_11 = (uint32)(value_2 - value_4);
                                        value_12 = value_4 & 0x7FF;
                                        if (2048 - value_12 < (uint32)value_11)
                                            value_11 = (uint32)(2048 - value_12);
                                        value_13 = (uint32)(value_12 << 6) + 64LL;
                                        value_14 = value_13 + *(uint64 *)&vector_3.m256_f32[4];
                                        value_15 = (uint32)value_11 << 6;
                                        LOW32(value_1) =
                                            is_direct_memory_access_enabled
                                                ? copy_game_memory_direct(value_14, &blackbox_read_buffer, value_15, 0)
                                                : (uint32)read_game_memory((void *)pid, value_14, &blackbox_read_buffer, value_15);
                                        if ((uint32)value_1)
                                            break;
                                        LOW32(value_1) = read_menu_memory(*(int64 *)&vector_3.m256_f32[4], &value_31, 4u);
                                        if ((uint32)value_1)
                                            break;
                                        value_16 = 0;
                                        value_17 = value_4;
                                        current_blackbox_read_buffer = (int *)&blackbox_read_buffer;
                                        value_18 = value_11;
                                        value_19 = value_31 - value_4;
                                        do {
                                            value_20 = *current_blackbox_read_buffer;
                                            value_21 = value_17 + 1;
                                            if (value_19 < 2049) {
                                                if (value_17 - value_5 >= 0)
                                                    value_17 = value_5;
                                                if (value_21 == value_20)
                                                    value_17 = value_5;
                                                value_5 = value_17;
                                            } else {
                                                *current_blackbox_read_buffer = 0;
                                                value_16 += value_21 == value_20;
                                            }
                                            current_blackbox_read_buffer += 16;
                                            --value_19;
                                            --value_18;
                                            value_17 = value_21;
                                        } while (value_18);
                                        blackbox_byte_count += value_16;
                                        value_1 =
                                            pwrite(menu_blackbox_file, &blackbox_read_buffer, (uint32)((uint32)value_11 << 6), value_13);
                                        if (value_1 < 0)
                                            break;
                                        value_4 += value_11;
                                        value_2 = buffer_1[0];
                                        if (value_4 == buffer_1[0])
                                            goto LABEL_36;
                                    }
                                }
                            }
                            return value_1;
                        }
                    }
                    close(menu_blackbox_file);
                }
                if (!stat("/data/leonida/logs/blackbox.bin", buf) && buf[9] >= 65LL)
                    rename("/data/leonida/logs/blackbox.bin", "/data/leonida/logs/blackbox.prev.bin");
                current_blackbox_saved_at = 0;
                LOW32(value_1) = open("/data/leonida/logs/blackbox.bin", 1538, 438, *(double *)vector_1.m256i_i64);
                menu_blackbox_file = value_1;
                if ((int)value_1 < 0)
                    return value_1;
                *(float *)&value_1 = vector_3.m256_f32[1];
                blackbox_saved_at = 0;
                blackbox_byte_count = 0;
                blackbox_slow_until = 0;
                log_int_443df00 = LOW32(vector_3.m256_f32[1]);
                log_long_443df08 = *(uint64 *)&vector_3.m256_f32[4];
                goto LABEL_26;
            }
        }
    }
    return value_1;
}

// Appends a time stamped line to the television log with size rotation.
int log_tv_message(const char *format, ...) {
    gcc_va_list arg;
    void *pointer_1;
    void *pointer_2;
    char s[408];
    char tp[56];
    char buffer_1[32];
    int64 buffer_2[3];

    if (!log_data_36bee90) {
        pthread_mutex_init(&log_data_36bee98, 0);
        log_data_36bee90 = &log_data_36bee98;
    }
    va_start(arg, format);
    vsnprintf(s, 0x190u, format, arg);
    buffer_2[0] = time(0);
    localtime_s(buffer_2, tp);
    strftime(buffer_1, 0x20u, "%Y-%m-%d %H:%M:%S", tp);
    pthread_mutex_lock(log_data_36bee90);
    pointer_1 = fopen("/data/leonida/tvm.log", "a");
    if (pointer_1) {
        pointer_2 = pointer_1;
        if (ftell(pointer_1) < 262145 || (fclose(pointer_2), rename("/data/leonida/tvm.log", "/data/leonida/tvm.log.1"),
                                          (pointer_2 = fopen("/data/leonida/tvm.log", "a")) != 0)) {
            fprintf(pointer_2, "[%s] %s\n", buffer_1, s);
            fclose(pointer_2);
        }
    }
    return pthread_mutex_unlock(log_data_36bee90);
}

// Appends the menu's log text to menu.log with size rotation.
void *append_menu_log(const void *pointer_1, uint64 arg_1) {
    int64 current_menu_log_length;
    void *pointer_2;
    void *result;

    pointer_2 = stream;
    if (stream) {
        current_menu_log_length = menu_log_length;
    } else {
        result = fopen("/data/leonida/logs/menu.log", "a");
        stream = result;
        if (!result)
            return result;
        fseek(result, 0, 2);
        current_menu_log_length = ftell(stream);
        pointer_2 = stream;
        menu_log_length = current_menu_log_length;
    }
    if ((int64)(arg_1 + current_menu_log_length) >= 262145) {
        fclose(pointer_2);
        rename("/data/leonida/logs/menu.log", "/data/leonida/logs/menu.log.1");
        result = fopen("/data/leonida/logs/menu.log", "a");
        stream = result;
        if (!result)
            return result;
        pointer_2 = result;
        menu_log_length = 0;
    }
    result = (void *)fwrite(pointer_1, 1u, arg_1, pointer_2);
    if (result == (void *)arg_1)
        menu_log_length += arg_1;
    return result;
}

// ============================================================================
//  AirPlay Logs
// ============================================================================

// Appends a timestamped line to airplay_rx.log.
int write_airplay_log(const char *text) {
    void *pointer_1;
    void *pointer_2;
    char tp[56];
    char s[40];
    int64 buffer_1[5];

    pointer_1 = fopen("/data/leonida/airplay_rx.log", "a");
    if (pointer_1) {
        pointer_2 = pointer_1;
        buffer_1[0] = time(0);
        localtime_s(buffer_1, tp);
        strftime(s, 0x20u, "%Y-%m-%d %H:%M:%S", tp);
        fprintf(pointer_2, "[%s] %s\n", s, text);
        LOW32(pointer_1) = fclose(pointer_2);
    }
    return (int)pointer_1;
}

// Formats a line and writes it to the AirPlay log.
int write_airplay_logf(char *format, ...) {
    gcc_va_list arg;
    char s[512];

    va_start(arg, format);
    vsnprintf(s, 0x200u, format, arg);
    return write_airplay_log(s);
}

extern Vec256 ymmword_54A1610;

// Formats a message and passes it to the receiver's log callback.
int64 log_airplay_receiver(char *format, ...) {
    int64 result;
    gcc_va_list arg;
    char s[608];

    if (*(uint64 *)&ymmword_54A1610.m256_f32[2]) {
        va_start(arg, format);
        vsnprintf(s, 0x258u, format, arg);
        return (*(int64(**)(char *)) & ymmword_54A1610.m256_f32[2])(s);
    }
    return result;
}

// Formats a message and passes it to the responder's log callback.
int64 log_mdns(char *format, ...) {
    int64 result;
    gcc_va_list arg;
    char s[304];

    if (mdns_log_function) {
        va_start(arg, format);
        vsnprintf(s, 0x12Cu, format, arg);
        return ((long (*)())mdns_log_function)(s);
    }
    return result;
}

// FFmpeg log callback that records a limited number of errors.
void log_ffmpeg_message(int64 arg_1, int arg_2, const char *text_1, void *pointer_1) {
    uint64 value_1;
    char buffer_1[280];

    if (arg_2 <= 24 && ffmpeg_log_function && log_int_54b1710 <= 79) {
        vsnprintf(buffer_1, 0xF0u, text_1, pointer_1);
        value_1 = strcspn(buffer_1, "\n");
        ++log_int_54b1710;
        buffer_1[value_1] = 0;
        ffmpeg_log_function("dec: ffmpeg[%d]: %s", arg_2, buffer_1);
    }
}

// ============================================================================
//  Built Again For Game 1.003.001
// ============================================================================

// Appends a time stamped line to the loader log file.
int log_line_7ede0(const char *text) {
    int value_1;
    void *pointer_1;
    void *pointer_2;
    char tp[56];
    char s[40];
    int64 buffer_1[5];

    pointer_1 = fopen("/data/leonida/logs/loader.log", "a");
    if (pointer_1 || (create_data_folders_92cf0(), (pointer_1 = fopen("/data/leonida/logs/loader.log", "a")) != 0) ||
        (pointer_1 = fopen("/data/leonida/loader.log", "a")) != 0) {
        pointer_2 = pointer_1;
        buffer_1[0] = time(0);
        localtime_s(buffer_1, tp);
        strftime(s, 0x20u, "%Y-%m-%d %H:%M:%S", tp);
        fprintf(pointer_2, "[%s] %s\n", s, text);
        fclose(pointer_2);
        LOW32(pointer_1) = get_firmware_version();
        if ((uint32)pointer_1 >= 0x14000000) {
            LOW32(pointer_1) = open("/data/leonida/logs/loader.log", 1);
            if ((int)pointer_1 >= 0) {
                value_1 = (int)pointer_1;
                fsync((int)pointer_1);
                LOW32(pointer_1) = close(value_1);
            }
        }
    }
    return (int)pointer_1;
}

// Formats a message and writes it as a loader log line.
int log_printf_7eef0(char *format, ...) {
    gcc_va_list arg;
    char s[512];

    va_start(arg, format);
    vsnprintf(s, 0x200u, format, arg);
    return log_line_7ede0(s);
}

// Copies the menu's black box record into a file, keeping the previous one.
int save_menu_blackbox_90fa0(void) {
    int64 value_1;
    int128 wide_1, wide_2;
    Vec256 vector_1;
    int current_blackbox_saved_at_v1003;
    int128 wide_3; // rdx OVERLAPPED
    int value_2;
    int value_3;
    int value_4;
    int value_5;
    uint64 value_6;
    uint32 value_7;
    int menu_memory_908c0;
    int value_8;
    int128 wide_4;
    uint32 value_9;
    int value_10;
    int64 value_11;
    int value_12;
    int64 value_13;
    void *pointer_1;
    uint32 value_14;
    int value_15;
    int value_16;
    int *current_blackbox_read_buffer_v1003;
    int64 value_17;
    int value_18;
    int value_19;
    int value_20;
    uint64 buf[138];
    Vec256 vector_2;
    int128 wide_5;
    int value_21;
    int value_22;
    int64 value_23;
    uint64 value_24;
    int current_blackbox_byte_count_v1003;
    uint32 value_25;
    int current_blackbox_slow_until_v1003;
    int64 value_26;
    int value_27;
    uint64 value_28;
    int64 value_29;
    int64 tp;
    uint64 tp_8;
    Vec256 vector_3;
    int value_30;
    uint32 buffer_1[11];

    if (is_direct_memory_access_enabled_v1003) {
        LOW32(value_1) = copy_game_memory_direct_944a0((void *)(menu_mailbox_address_v1003 + 1952), (uint32)&vector_3, 32, 0);
        if ((uint32)value_1)
            return value_1;
    } else {
        LOW32(value_1) = read_game_memory_81670((void *)game_process_pid_v1003, (int)menu_mailbox_address_v1003 + 1952, &vector_3, 32);
        if ((uint32)value_1)
            return value_1;
    }
    if (is_direct_memory_access_enabled_v1003) {
        LOW32(value_1) = copy_game_memory_direct_944a0((void *)(menu_mailbox_address_v1003 + 1952), (uint32)&vector_2, 32, 0);
        if ((uint32)value_1)
            return value_1;
    } else {
        LOW32(value_1) = read_game_memory_81670((void *)game_process_pid_v1003, (int)menu_mailbox_address_v1003 + 1952, &vector_2, 32);
        if ((uint32)value_1)
            return value_1;
    }
    wide_1 = *(uint128 *)vector_3.m256_f32;
    wide_2 = *(uint128 *)&vector_3.m256_f32[4];
    *(uint128 *)vector_1.m256i_i8 = JOIN128(*((uint64 *)&wide_1 + 1), *(uint64 *)vector_3.m256_f32) ^ *(uint128 *)vector_2.m256_f32;
    *(uint128 *)&vector_1.m256i_u64[2] =
        JOIN128(*((uint64 *)&wide_2 + 1), *(uint64 *)&vector_3.m256_f32[4]) ^ *(uint128 *)&vector_2.m256_f32[4];
    if (v256_ptestz(vector_1, vector_1)) {
        *(float *)&value_1 = vector_3.m256_f32[4];
        if ((LOW32(vector_3.m256_f32[0]) ^ 0x31584242 | LOW32(vector_3.m256_f32[2]) ^ 0x800 | LOW32(vector_3.m256_f32[3]) ^ 0x40) == 0 &&
            *(uint64 *)&vector_3.m256_f32[4] != 0) {
            LOW32(value_1) = is_direct_memory_access_enabled_v1003
                                 ? copy_game_memory_direct_944a0(*(void **)&vector_3.m256_f32[4], (uint32)buffer_1, 4, 0)
                                 : (uint32)read_game_memory_81670((void *)game_process_pid_v1003, LOW32(vector_3.m256_f32[4]), buffer_1, 4);
            if (!(uint32)value_1) {
                if (menu_blackbox_file_v1003 >= 0) {
                    if (LOW32(vector_3.m256_f32[1]) == log_int_5214420) {
                        *(float *)&value_1 = vector_3.m256_f32[4];
                        if (*(uint64 *)&vector_3.m256_f32[4] == log_long_5214428) {
                            current_blackbox_saved_at_v1003 = blackbox_saved_at_v1003;
                        LABEL_26:
                            if (buffer_1[0] != current_blackbox_saved_at_v1003) {
                                clock_gettime(4, buf);
                                wide_3 = buf[1] >> 3;
                                *(int128 *)((char *)&wide_3 - 8) = 0x20C49BA5E353F7CFuLL;
                                value_2 = buffer_1[0];
                                value_28 = (wide_3 * (uint128)0x20C49BA5E353F7CFuLL) >> 64;
                                if (buffer_1[0] - blackbox_saved_at_v1003 < 0) {
                                    value_3 = 0;
                                } else {
                                    value_3 = blackbox_saved_at_v1003 - 16;
                                    if ((uint32)blackbox_saved_at_v1003 < 0x10)
                                        value_3 = 0;
                                }
                                value_4 = buffer_1[0] - 2048;
                                if ((uint32)(buffer_1[0] - value_3) < 0x801)
                                    value_4 = value_3;
                                value_29 = buf[0];
                                if (value_4 == buffer_1[0]) {
                                    value_5 = buffer_1[0];
                                LABEL_36:
                                    value_6 = value_28 >> 4;
                                    clock_gettime(4, &tp);
                                    value_7 = 1000000 * (tp - value_29) + ((uint64)(((tp_8 >> 3) * (uint128)0LL) >> 64) >> 4) - value_6;
                                    if (blackbox_slow_until_v1003 < value_7)
                                        blackbox_slow_until_v1003 =
                                            1000000 * (tp - value_29) + ((uint64)(((tp_8 >> 3) * (uint128)0LL) >> 64) >> 4) - value_6;
                                    clock_gettime(0, &tp);
                                    menu_memory_908c0 = read_menu_memory_908c0(menu_mailbox_address_v1003, buf, 0x450u);
                                    value_8 = 0;
                                    if (!menu_memory_908c0)
                                        value_8 = buf[1];
                                    wide_4 = log_block_ab7300;
                                    HIGH32(wide_4) = LOW32(vector_3.m256_f32[1]);
                                    wide_5 = wide_4;
                                    value_21 = buffer_1[0];
                                    value_22 = value_8;
                                    value_23 = *(uint64 *)&vector_3.m256_f32[6];
                                    value_24 = 1000 * tp + tp_8 / 0xF4240;
                                    current_blackbox_byte_count_v1003 = blackbox_byte_count_v1003;
                                    value_25 = value_7;
                                    current_blackbox_slow_until_v1003 = blackbox_slow_until_v1003;
                                    value_26 = 0;
                                    value_27 = 0;
                                    pwrite(menu_blackbox_file_v1003, &wide_5, 0x40u, 0);
                                    LOW32(value_1) = buffer_1[0];
                                    value_9 = buffer_1[0] - value_5;
                                    value_10 = value_5 + 16;
                                    if (value_9 < 0x11)
                                        value_10 = buffer_1[0];
                                    blackbox_saved_at_v1003 = value_10;
                                } else {
                                    value_5 = buffer_1[0];
                                    while (1) {
                                        value_11 = (uint32)(value_2 - value_4);
                                        value_12 = value_4 & 0x7FF;
                                        if (2048 - value_12 < (uint32)value_11)
                                            value_11 = (uint32)(2048 - value_12);
                                        value_13 = (uint32)(value_12 << 6) + 64LL;
                                        pointer_1 = (void *)(value_13 + *(uint64 *)&vector_3.m256_f32[4]);
                                        value_14 = (uint32)value_11 << 6;
                                        LOW32(value_1) =
                                            is_direct_memory_access_enabled_v1003
                                                ? copy_game_memory_direct_944a0(pointer_1, (uint32)&blackbox_read_buffer_v1003, value_14, 0)
                                                : (uint32)read_game_memory_81670((void *)game_process_pid_v1003, (uint32)pointer_1,
                                                                                 &blackbox_read_buffer_v1003, value_14);
                                        if ((uint32)value_1)
                                            break;
                                        LOW32(value_1) = read_menu_memory_908c0(*(int64 *)&vector_3.m256_f32[4], &value_30, 4u);
                                        if ((uint32)value_1)
                                            break;
                                        value_15 = 0;
                                        value_16 = value_4;
                                        current_blackbox_read_buffer_v1003 = (int *)&blackbox_read_buffer_v1003;
                                        value_17 = value_11;
                                        value_18 = value_30 - value_4;
                                        do {
                                            value_19 = *current_blackbox_read_buffer_v1003;
                                            value_20 = value_16 + 1;
                                            if (value_18 < 2049) {
                                                if (value_16 - value_5 >= 0)
                                                    value_16 = value_5;
                                                if (value_20 == value_19)
                                                    value_16 = value_5;
                                                value_5 = value_16;
                                            } else {
                                                *current_blackbox_read_buffer_v1003 = 0;
                                                value_15 += value_20 == value_19;
                                            }
                                            current_blackbox_read_buffer_v1003 += 16;
                                            --value_18;
                                            --value_17;
                                            value_16 = value_20;
                                        } while (value_17);
                                        blackbox_byte_count_v1003 += value_15;
                                        value_1 = pwrite(menu_blackbox_file_v1003, &blackbox_read_buffer_v1003,
                                                         (uint32)((uint32)value_11 << 6), value_13);
                                        if (value_1 < 0)
                                            break;
                                        value_4 += value_11;
                                        value_2 = buffer_1[0];
                                        if (value_4 == buffer_1[0])
                                            goto LABEL_36;
                                    }
                                }
                            }
                            return value_1;
                        }
                    }
                    close(menu_blackbox_file_v1003);
                }
                if (!stat("/data/leonida/logs/blackbox.bin", buf) && buf[9] >= 65LL)
                    rename("/data/leonida/logs/blackbox.bin", "/data/leonida/logs/blackbox.prev.bin");
                current_blackbox_saved_at_v1003 = 0;
                LOW32(value_1) = open("/data/leonida/logs/blackbox.bin", 1538, 438, *(double *)vector_1.m256i_i64);
                menu_blackbox_file_v1003 = value_1;
                if ((int)value_1 < 0)
                    return value_1;
                *(float *)&value_1 = vector_3.m256_f32[1];
                blackbox_saved_at_v1003 = 0;
                blackbox_byte_count_v1003 = 0;
                blackbox_slow_until_v1003 = 0;
                log_int_5214420 = LOW32(vector_3.m256_f32[1]);
                log_long_5214428 = *(uint64 *)&vector_3.m256_f32[4];
                goto LABEL_26;
            }
        }
    }
    return value_1;
}

// Appends a time stamped line to the television log with size rotation.
int log_tv_message_947f0(char *format, ...) {
    gcc_va_list arg;
    void *pointer_1;
    void *pointer_2;
    char s[408];
    char tp[56];
    char buffer_1[32];
    int64 buffer_2[3];

    if (!log_data_44953b0) {
        pthread_mutex_init(&log_data_44953b8, 0);
        log_data_44953b0 = &log_data_44953b8;
    }
    va_start(arg, format);
    vsnprintf(s, 0x190u, format, arg);
    buffer_2[0] = time(0);
    localtime_s(buffer_2, tp);
    strftime(buffer_1, 0x20u, "%Y-%m-%d %H:%M:%S", tp);
    pthread_mutex_lock(log_data_44953b0);
    pointer_1 = fopen("/data/leonida/tvm.log", "a");
    if (pointer_1) {
        pointer_2 = pointer_1;
        if (ftell(pointer_1) < 262145 || (fclose(pointer_2), rename("/data/leonida/tvm.log", "/data/leonida/tvm.log.1"),
                                          (pointer_2 = fopen("/data/leonida/tvm.log", "a")) != 0)) {
            fprintf(pointer_2, "[%s] %s\n", buffer_1, s);
            fclose(pointer_2);
        }
    }
    return pthread_mutex_unlock(log_data_44953b0);
}

// Appends the menu's log text to menu.log with size rotation.
FILE *append_menu_log_a19c0(const void *pointer_1, uint64 arg_1) {
    int64 current_menu_log_length_v1003;
    FILE *pointer_2;
    FILE *result;

    pointer_2 = long_447af60;
    if (long_447af60) {
        current_menu_log_length_v1003 = menu_log_length_v1003;
    } else {
        result = (FILE *)fopen("/data/leonida/logs/menu.log", "a");
        long_447af60 = result;
        if (!result)
            return result;
        fseek(result, 0, 2);
        current_menu_log_length_v1003 = ftell(long_447af60);
        pointer_2 = long_447af60;
        menu_log_length_v1003 = current_menu_log_length_v1003;
    }
    if ((int64)(arg_1 + current_menu_log_length_v1003) >= 262145) {
        fclose(pointer_2);
        rename("/data/leonida/logs/menu.log", "/data/leonida/logs/menu.log.1");
        result = (FILE *)fopen("/data/leonida/logs/menu.log", "a");
        long_447af60 = result;
        if (!result)
            return result;
        pointer_2 = result;
        menu_log_length_v1003 = 0;
    }
    result = (FILE *)fwrite(pointer_1, 1u, arg_1, pointer_2);
    if (result == (FILE *)arg_1)
        menu_log_length_v1003 += arg_1;
    return result;
}

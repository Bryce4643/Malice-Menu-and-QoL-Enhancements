// ============================================================================
//  Game Process
//  Finds the running game, talks to ps5debug and reads, writes and protects
//  the memory of the game.
//
//  In this file:
//    Finding The Game                             6
//    Debugger Connection                          4
//    Game Memory Rights                           6
//    Reading Game Memory                          3
//    Writing Game Memory                          4
//    Built Again For Game 1.003.001               24
// ============================================================================

#include "functions.h"

// ============================================================================
//  Finding The Game
// ============================================================================

// Lists the running processes and returns the pid of eboot.bin, optionally logging them.
int64 find_game_process_id(int arg_1) {
    int value_1, value_12;
    bool value_2, value_5;
    uint64 value_3, value_7, value_9, value_10;
    uint32 value_4;
    int64 value_6, value_8, value_11;
    char *malloc_thunk_2;
    char *malloc_thunk_3;
    char *text_1;
    char *text_2;
    char *text;
    char s[400];
    int name[4];
    uint64 oldlenp[6];

    value_1 = arg_1;
    oldlenp[0] = 0;
    *(uint128 *)name = game_process_block_b00af0;
    value_2 = sysctl(name, 4u, 0, oldlenp, 0, 0) == 0;
    value_3 = oldlenp[0];
    value_4 = -2;
    if (value_2 && oldlenp[0] != 0) {
        oldlenp[0] += oldlenp[0] >> 2;
        malloc_thunk_2 = (char *)malloc_thunk(value_3 + (value_3 >> 2));
        malloc_thunk_3 = malloc_thunk_2;
        value_5 = 1;
        if (malloc_thunk_2) {
            if (!sysctl(name, 4u, malloc_thunk_2, oldlenp, 0, 0)) {
                value_4 = -1;
                if (oldlenp[0] >= 0x440u) {
                    value_12 = arg_1;
                    value_6 = 0;
                    value_7 = 0;
                    value_11 = 0;
                    do {
                        if (*(int *)&malloc_thunk_3[value_6] < 1088)
                            break;
                        text_1 = &malloc_thunk_3[value_6];
                        if (value_12) {
                            if (value_7 < 0x12D) {
                                text = " ";
                                text_2 = &s[value_7];
                                value_10 = 400 - value_7;
                                if (!value_7)
                                    text = &byte_a816a4;
                            } else {
                                log_printf("procs: %s");
                                text_2 = s;
                                value_10 = 400;
                                value_7 = 0;
                                text = &byte_a816a4;
                            }
                            value_7 += snprintf(text_2, value_10, "%s%s(%d)", text, text_1 + 447, *((uint32 *)text_1 + 18));
                            value_11 = (uint32)(value_11 + 1);
                        }
                        if (!(uint32)strcmp(text_1 + 447, "eboot.bin"))
                            value_4 = *((uint32 *)text_1 + 18);
                        value_8 = *(int *)text_1;
                        value_9 = value_6 + value_8 + 1088;
                        value_6 += value_8;
                    } while (value_9 <= oldlenp[0]);
                    value_1 = value_12;
                    value_5 = value_7 == 0;
                }
            }
        }
        if (value_1) {
            if (!value_5)
                log_printf("procs: %s");
            log_printf("%d processes");
        }
        free_thunk(malloc_thunk_3);
    }
    return value_4;
}

// Finds the base of eboot.bin in the game and computes the address slide.
int64 locate_game_image(void) {
    uint32 firmware_version_2, firmware_version;
    int64 result, module_base_address;
    char *text;
    char *text_2;
    uint32 buffer_1[5];

    buffer_1[0] = 0;
    if (pid != game_process_int_36a7770) {
        pthread_mutex_lock(&mutex);
        if ((uint32)find_dynlib_handle_by_name(pid, "eboot.bin", buffer_1)) {
            pthread_mutex_unlock(&mutex);
        } else {
            module_base_address = get_module_base_address(pid, buffer_1[0]);
            pthread_mutex_unlock(&mutex);
            if (module_base_address) {
                text = &byte_a816a4;
            LABEL_8:
                is_game_code_locked = 0;
                game_version_match_count = 0;
                game_image_base = module_base_address - 0x400000;
                game_process_int_36a7770 = pid;
                game_display_settings_address = module_base_address + 243039872;
                firmware_version = get_firmware_version();
                text_2 = &byte_a816a4;
                is_game_image_low = firmware_version < 0x14000000;
                if ((module_base_address & 0x3FFF) != 0 || (uint64)(game_image_base - 1900249088) < 0xFFFFFFFF80000000LL)
                    text_2 = ": NOT usable";
                game_address_direction =
                    (module_base_address & 0x3FFF) != 0 || (uint64)(game_image_base - 1900249088) < 0xFFFFFFFF80000000LL ? -1 : 1;
                log_printf("game image at 0x%lx%s, every address of ours + 0x%lx%s", module_base_address, text, game_image_base, text_2);
                return (uint32)game_address_direction;
            }
        }
        firmware_version_2 = get_firmware_version();
        result = 0;
        if (firmware_version_2 > 0x13FFFFFF)
            return result;
        module_base_address = 0x400000;
        text = " (no answer from the module list, taken for granted)";
        goto LABEL_8;
    }
    return (uint32)game_address_direction;
}

// Asks for the game's process information and takes the title id from it.
int64 read_game_title_id(int64 arg_1) {
    int value_1, value_2, kernel_memory, value_4, value_5, value_6, value_7, value_8, value_9, value_10, value_11, value_12;
    int64 kernel_process, result, value_3;
    uint64 buf;
    uint64 *p_buf;
    int *pointer_1;
    uint64 *pointer_2;
    uint64 *pointer_3;
    uint32 buffer_1[25];

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    if ((uint32)get_firmware_version() < 0x14000000) {
        value_4 = 12;
        p_buf = &buf;
        buf = 0xBDAA000AFFAABBCCLL;
        buffer_1[0] = 4;
        value_12 = pid;
        while (1) {
            value_5 = write(fd, p_buf, value_4);
            if (value_5 <= 0)
                break;
            p_buf = (uint64 *)((char *)p_buf + (value_5 & 0x7FFFFFFF));
            value_4 -= value_5;
            if (!value_4) {
                value_6 = 4;
                pointer_1 = &value_12;
                while (1) {
                    value_7 = write(fd, pointer_1, value_6);
                    if (value_7 <= 0)
                        goto LABEL_31;
                    pointer_1 = (int *)((char *)pointer_1 + (value_7 & 0x7FFFFFFF));
                    value_6 -= value_7;
                    if (!value_6) {
                        value_8 = 4;
                        pointer_2 = &buf;
                        LOW32(buf) = 0;
                        while (1) {
                            value_9 = read(fd, pointer_2, value_8);
                            if (value_9 <= 0)
                                goto LABEL_31;
                            pointer_2 = (uint64 *)((char *)pointer_2 + (value_9 & 0x7FFFFFFF));
                            value_8 -= value_9;
                            if (!value_8) {
                                result = 0xFFFFFFFFLL;
                                if (!__OFSUB__(0, (uint32)buf))
                                    return result;
                                value_10 = 188;
                                pointer_3 = &buf;
                                while (1) {
                                    value_11 = read(fd, pointer_3, value_10);
                                    if (value_11 <= 0)
                                        break;
                                    pointer_3 = (uint64 *)((char *)pointer_3 + (value_11 & 0x7FFFFFFF));
                                    value_10 -= value_11;
                                    if (!value_10) {
                                        AT(uint8, arg_1, 16) = 0;
                                        return 0;
                                    }
                                }
                                goto LABEL_31;
                            }
                        }
                    }
                }
            }
        }
    LABEL_31:
        is_ps5debug_broken = 1;
        return 0xFFFFFFFFLL;
    }
    AT(uint8, arg_1, 16) = 0;
    *(uint128 *)arg_1 = 0u;
    pthread_mutex_lock(&mutex);
    kernel_process = find_kernel_process(pid, value_1, value_2);
    if (!kernel_process) {
        pthread_mutex_unlock(&mutex);
        return 0xFFFFFFFFLL;
    }
    kernel_memory = read_kernel_memory(kernel_process + 1088, &buf, 512);
    pthread_mutex_unlock(&mutex);
    result = 0xFFFFFFFFLL;
    if (!kernel_memory) {
        value_3 = 0;
        while ((uint8)(*((uint8 *)&buffer_1[-2] + value_3) - 65) > 0x19u || (uint8)(*((uint8 *)&buf + value_3 + 1) - 65) > 0x19u ||
               (uint8)(*((uint8 *)&buf + value_3 + 2) - 65) > 0x19u || (uint8)(*((uint8 *)&buf + value_3 + 3) - 65) > 0x19u ||
               (uint8)(*((uint8 *)&buffer_1[-1] + value_3) - 48) > 9u || (uint8)(*((uint8 *)&buf + value_3 + 5) - 48) > 9u ||
               (uint8)(*((uint8 *)&buf + value_3 + 6) - 48) > 9u || (uint8)(*((uint8 *)&buf + value_3 + 7) - 48) > 9u ||
               (uint8)(*((uint8 *)buffer_1 + value_3) - 48) > 9u) {
            if (++value_3 == 504)
                return result;
        }
        AT(uint8, arg_1, 8) = *((uint8 *)buffer_1 + value_3);
        *(uint64 *)arg_1 = *(uint64 *)((char *)&buffer_1[-2] + value_3);
        return 0;
    }
    return result;
}

// Walks the game's HUD Flash movies and returns the one with enough children.
int64 find_hud_movie_object(void) {
    float amount_1, amount_2;
    uint32 value_1, value_3, value_5, value_7, value_8, value_9, value_10, value_11, value_12, value_13, value_14, value_16, value_17,
        value_20;
    uint32 value_21;
    uint64 value_2;
    int64 value_4, value_6, value_15, value_18, result, value_19;
    Vec256 vector_1, vector_2, vector_3, vector_4;
    uint32 buffer_1[12];

    *(uint64 *)vector_1.m256_f32 = 0;
    read_game_memory((void *)pid, game_image_base + 246871248, &vector_1, 8);
    amount_1 = vector_1.m256_f32[0];
    if (!*(uint64 *)vector_1.m256_f32)
        return 0;
    value_20 = 0;
    read_game_memory((void *)pid, LOW32(vector_1.m256_f32[0]) + 28, &value_20, 4);
    *(uint64 *)vector_1.m256_f32 = 0;
    read_game_memory((void *)pid, LOW32(amount_1) + 32, &vector_1, 8);
    if (!value_20) {
        hud_movie_child_count = 0;
        return 0;
    }
    value_1 = LOW32(vector_1.m256_f32[0]);
    value_2 = 0;
    value_19 = 0;
    value_21 = 0;
    do {
        value_3 = pid;
        *(uint64 *)vector_1.m256_f32 = 0;
        read_game_memory((void *)pid, value_1, &vector_1, 8);
        amount_2 = vector_1.m256_f32[0];
        *(uint64 *)vector_1.m256_f32 = 0;
        read_game_memory((void *)value_3, LOW32(amount_2) + 4936, &vector_1, 8);
        value_4 = *(uint64 *)vector_1.m256_f32;
        if (*(uint64 *)vector_1.m256_f32) {
            value_5 = LOW32(vector_1.m256_f32[0]) + 192;
            *(uint64 *)vector_1.m256_f32 = 0;
            read_game_memory((void *)pid, value_5, &vector_1, 8);
            value_6 = *(uint64 *)vector_1.m256_f32;
            if (*(uint64 *)vector_1.m256_f32) {
                value_7 = LOW32(vector_1.m256_f32[0]) + 72;
                *(uint64 *)vector_1.m256_f32 = 0;
                read_game_memory((void *)pid, value_7, &vector_1, 8);
                if (*(uint64 *)vector_1.m256_f32) {
                    value_8 = pid;
                    value_9 = LOW32(vector_1.m256_f32[0]) + 104;
                    *(uint64 *)buffer_1 = 0;
                    memset(&vector_4, 0, sizeof(vector_4));
                    memset(&vector_3, 0, sizeof(vector_3));
                    memset(&vector_2, 0, sizeof(vector_2));
                    memset(&vector_1, 0, sizeof(vector_1));
                    read_game_memory((void *)pid, value_9, buffer_1, 8);
                    if (!(uint32)read_game_memory((void *)value_8, buffer_1[0], &vector_1, 128)) {
                        HIGH8(vector_4.m256_f32[7]) = 0;
                        if (strstr((char *)&vector_1, ",824569,")) {
                            value_10 = pid;
                            *(uint64 *)buffer_1 = 0;
                            read_game_memory((void *)pid, value_6 + 88, buffer_1, 8);
                            value_11 = buffer_1[0];
                            *(uint64 *)buffer_1 = 0;
                            read_game_memory((void *)value_10, value_11 + 216, buffer_1, 8);
                            value_12 = buffer_1[0];
                            value_13 = 0;
                            if (*(uint64 *)buffer_1) {
                                *(uint64 *)buffer_1 = 0;
                                read_game_memory((void *)pid, value_12, buffer_1, 8);
                                value_13 = 0;
                                if (*(uint64 *)buffer_1) {
                                    value_14 = buffer_1[0] + 224;
                                    *(uint64 *)buffer_1 = 0;
                                    read_game_memory((void *)pid, value_14, buffer_1, 8);
                                    value_13 = buffer_1[0];
                                }
                            }
                            if (is_hud_search_logged == 1) {
                                value_15 = value_6;
                                value_16 = value_13;
                                log_printf("hud copy %u: holder 0x%lx movie 0x%lx children %u", value_2, value_4, value_15, value_13);
                                value_13 = value_16;
                            }
                            value_17 = value_21;
                            value_18 = value_19;
                            if (value_13 > value_21)
                                value_17 = value_13;
                            if (value_13 >= value_21)
                                value_18 = value_4;
                            value_21 = value_17;
                            value_19 = value_18;
                        }
                    }
                }
            }
        }
        if (value_2 + 1 >= value_20)
            break;
        value_1 += 8;
    } while (value_2++ < 0x3F);
    result = 0;
    hud_movie_child_count = value_21;
    if (value_21 >= 0xA)
        return value_19;
    return result;
}

// Looks up a symbol NID in one of the game's modules.
int64 resolve_game_symbol(int64 text) {
    int64 result;

    result = resolve_nid_in_process(pid, 1, text);
    if (!result)
        return resolve_nid_in_process(pid, 8193, text);
    return result;
}

// Checks once a second whether the game process is gone three times in a row.
int64 is_game_closed(uint64 arg_1) {
    int64 result;
    int game_process_id, value_1;

    result = 0;
    if (arg_1 >= game_process_long_4439ef0) {
        game_process_long_4439ef0 = arg_1 + 1000;
        game_process_id = find_game_process_id(0);
        value_1 = 3;
        if (game_process_id <= 0)
            value_1 = game_process_int_4439ef8 + 1;
        if (game_process_id == pid)
            value_1 = 0;
        if (game_process_id == -2)
            value_1 = 0;
        game_process_int_4439ef8 = value_1;
        return value_1 >= 3;
    }
    return result;
}

// ============================================================================
//  Debugger Connection
// ============================================================================

// Waits for ps5debug-NG on port 744 and checks that its version is new enough.
int64 wait_for_ps5debug() {
    int value_1, value_3;
    uint32 value_2, value_4, firmware_version;
    char *text;
    char *text_1;
    char *text_2;
    char *text_3;
    char *text_4;
    char *text_5;
    int *pointer_1;
    char *text_6;
    char *text_7;
    char *text_8;
    char haystack[256];
    char *text_9;

    text = "ps5debug-NG";
    if ((uint32)get_firmware_version() >= 0x14000000)
        text = "ps5debug-NG 1.3.4 or newer";
    if (!connect_ps5debug())
        goto LABEL_10;
    value_1 = *__error();
    text_1 = strerror(value_1);
    log_printf("ps5debug: port 744 %s (errno %d)%s", text_1, value_1, ", waiting up to 3 min");
    text_9 = text;
    notify_and_log("waiting for ps5debug... Load %s (port 744): the loader goes on by itself. No \"loaded!\" from NG = it did not start "
                   "(check kstuff / payload loader).",
                   text);
    value_2 = 2;
    sleep(2u);
    if (!connect_ps5debug()) {
    LABEL_9:
        log_printf("ps5debug: port 744 answered after %d s", value_2);
    LABEL_10:
        *__error() = 0;
        switch ((uint32)check_debugger_version(haystack)) {
        case 0u:
            text_3 = strstr(haystack, "v1.3.2");
            text_4 = &byte_a816a4;
            if (!text_3)
                text_4 = " (untested version)";
            value_4 = 0;
            log_printf("debugger: %s%s", haystack, text_4);
            is_ps5debug_retry_needed = 1;
            return value_4;
        case 1u:
            if (*__error()) {
                pointer_1 = __error();
                text_6 = strerror(*pointer_1);
            } else {
                text_6 = "connection closed or bad length";
            }
            log_printf("ps5debug: no version answer (%s)", text_6);
            text_8 = "1.3+";
            if ((uint32)get_firmware_version() >= 0x14000000)
                text_8 = "1.3.4+";
            notify_and_log("the debugger on port 744 is not ps5debug-NG (no version answer). Load ps5debug-NG %s.", text_8);
            goto LABEL_25;
        case 2u:
            firmware_version = get_firmware_version();
            text_5 = "1.3";
            if (firmware_version >= 0x14000000)
                text_5 = "1.3.4";
            notify_and_log("wrong debugger \"%.60s\". Needs ps5debug-NG %s or newer.", haystack, text_5);
            goto LABEL_25;
        case 3u:
            notify_and_log("ps5debug does not report a PS5. Wrong payload?");
        LABEL_25:
            value_4 = 7;
            log_printf("exit %d (log: /data/leonida/logs/loader.log)", 7);
            break;
        }
        return value_4;
    }
    while (1) {
        value_3 = value_1;
        value_1 = *__error();
        if (value_1 != value_3) {
            text_2 = strerror(value_1);
            log_printf("ps5debug: port 744 %s (errno %d)%s", text_2, value_1, &byte_a816a4);
        }
        if (value_2 > 0xB3)
            break;
        sleep(2u);
        value_2 += 2;
        if (!connect_ps5debug())
            goto LABEL_9;
    }
    text_7 = strerror(value_1);
    notify_and_log("ps5debug is not running (port 744: %s). Load %s first (wait for its \"loaded!\"; none = it did not start, check "
                   "kstuff), then send the loader again.",
                   text_7, text_9);
    value_4 = 2;
    log_printf("exit %d (log: /data/leonida/logs/loader.log)", 2);
    return value_4;
}

// Opens a socket to the local debugger on port 744.
int connect_ps5debug(void) {
    int value_1;
    int128 optval;
    uint128 addr[2];

    if (fd >= 0)
        close(fd);
    is_ps5debug_broken = 0;
    value_1 = socket(2, 1, 0);
    fd = value_1;
    if (value_1 < 0)
        return -1;
    optval = game_process_block_ab6110;
    setsockopt(value_1, 0xFFFF, 4102, &optval, 0x10u);
    setsockopt(fd, 0xFFFF, 4101, &optval, 0x10u);
    LOW32(addr[0]) = 1;
    setsockopt(fd, 6, 1, addr, 4u);
    addr[0] = 0u;
    BYTE1(addr[0]) = 2;
    WORD1(addr[0]) = -6142;
    DWORD1(addr[0]) = 16777343;
    return connect(fd, addr, 0x10u);
}

// Asks the debugger for its version and platform and classifies the answer.
int64 check_debugger_version(char *haystack) {
    int value_1, value_2, value_3, value_4, value_5, value_6, value_8, value_10, value_11, value_12, value_13, value_14, value_15, value_16;
    int value_17;
    int64 result;
    bool value_7, value_9;
    uint64 buf;
    uint64 *p_buf;
    uint32 *pointer_1;
    uint64 *pointer_2;
    uint64 *pointer_3;
    char *text_1;
    uint32 *pointer_4;
    uint32 buffer_1[11];

    value_1 = 12;
    p_buf = &buf;
    value_15 = 0;
    value_16 = 0;
    value_17 = 0;
    buffer_1[0] = 0;
    buf = 0xBD000501FFAABBCCLL;
    value_14 = 0;
    while (1) {
        value_2 = write(fd, p_buf, value_1);
        if (value_2 <= 0)
            break;
        p_buf = (uint64 *)((char *)p_buf + (value_2 & 0x7FFFFFFF));
        value_1 -= value_2;
        if (!value_1) {
            value_3 = 4;
            pointer_1 = buffer_1;
            while (1) {
                value_4 = read(fd, pointer_1, value_3);
                if (value_4 <= 0)
                    goto LABEL_8;
                pointer_1 = (uint32 *)((char *)pointer_1 + (value_4 & 0x7FFFFFFF));
                value_3 -= value_4;
                if (!value_3) {
                    value_5 = buffer_1[0];
                    if ((uint32)(buffer_1[0] - 513) > 0xFFFFFDFF) {
                        pointer_2 = &buf;
                        while (1) {
                            value_6 = read(fd, pointer_2, value_5);
                            if (value_6 <= 0)
                                break;
                            pointer_2 = (uint64 *)((char *)pointer_2 + (value_6 & 0x7FFFFFFF));
                            value_5 -= value_6;
                            if (!value_5) {
                                pointer_3 = &buf;
                                *((uint8 *)&buf + buffer_1[0]) = 0;
                                strncpy(haystack, (char *)&buf, 0xFFu);
                                haystack[255] = 0;
                                text_1 = strstr(haystack, " v");
                                value_7 = strstr(haystack, "ps5debug-NG") != 0 && text_1 != 0;
                                result = 2;
                                if (value_7) {
                                    if (sscanf(text_1 + 2, "%d.%d.%d", &value_15, &value_16, &value_17) >= 2) {
                                        value_8 = value_17 + 10000 * value_15 + 100 * value_16;
                                        value_9 = value_8 < 4 * ((uint32)get_firmware_version() >= 0x14000000) + 10300;
                                        result = 2;
                                        if (!value_9) {
                                            value_10 = 12;
                                            LOW16(buffer_1[0]) = 0;
                                            buf = 0xBD000502FFAABBCCLL;
                                            value_14 = 0;
                                            while (1) {
                                                value_11 = write(fd, pointer_3, value_10);
                                                if (value_11 <= 0)
                                                    break;
                                                pointer_3 = (uint64 *)((char *)pointer_3 + (value_11 & 0x7FFFFFFF));
                                                value_10 -= value_11;
                                                if (!value_10) {
                                                    value_12 = 2;
                                                    pointer_4 = buffer_1;
                                                    while (1) {
                                                        value_13 = read(fd, pointer_4, value_12);
                                                        if (value_13 <= 0)
                                                            break;
                                                        pointer_4 = (uint32 *)((char *)pointer_4 + (value_13 & 0x7FFFFFFF));
                                                        value_12 -= value_13;
                                                        if (!value_12)
                                                            return 3 * (uint32)(LOW16(buffer_1[0]) != 5);
                                                    }
                                                    break;
                                                }
                                            }
                                            is_ps5debug_broken = 1;
                                            return 3;
                                        }
                                    } else {
                                        return 2;
                                    }
                                }
                                return result;
                            }
                        }
                    }
                    goto LABEL_8;
                }
            }
        }
    }
LABEL_8:
    is_ps5debug_broken = 1;
    return 1;
}

// Reads an exact number of bytes from the debugger socket.
int64 read_debugger_bytes(char *buf, int arg_1) {
    uint32 value_1;
    int value_2, value_3;

    value_1 = 0;
    if (arg_1) {
        value_2 = arg_1;
        while (1) {
            value_3 = read(fd, buf, value_2);
            if (value_3 <= 0)
                break;
            buf += value_3 & 0x7FFFFFFF;
            value_2 -= value_3;
            if (!value_2)
                return value_1;
        }
        is_ps5debug_broken = 1;
        return (uint32)-1;
    }
    return value_1;
}

// ============================================================================
//  Game Memory Rights
// ============================================================================

// Reads the game's kernel record to see whether its code is locked against reading and writing.
int64 check_game_code_lock(void) {
    int value_1, value_2, kernel_memory;
    int64 kernel_process;
    int64 value_3;
    uint32 buffer_1[4];
    uint128 buffer_2[3];

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    buffer_2[0] = 0u;
    pthread_mutex_lock(&mutex);
    kernel_process = find_kernel_process(pid, value_1, value_2) + data_aba050 - 12;
    read_kernel_memory(kernel_process, buffer_2, 16);
    is_direct_write_usable = 0;
    kernel_memory = read_kernel_memory(kernel_process, buffer_1, 16);
    LOW32(value_3) = 1;
    if (!kernel_memory && buffer_1[3] == pid) {
        LOW32(value_3) = 0;
        if (!is_direct_write_usable)
            value_3 = (buffer_1[2] ^ 1 | buffer_1[0] & 0x2000) != 0;
    }
    is_direct_write_usable = value_3;
    pthread_mutex_unlock(&mutex);
    is_game_code_locked = 1;
    log_printf(
        "this copy's code is LOCKED (it can be run, not read, not changed), its data is 01.002.001's: the menu comes in through data only",
        buffer_1[0]);
    return log_printf("the game's record: flags 0x%x, state %u, pid %u (%d)%s", buffer_1[0]);
}

// Asks the debugger for the game's memory maps and returns the one holding an address.
int64 find_game_memory_map(void *pointer_1, int64 arg_1, int64 arg_2, int64 arg_3) {
    int value_1, value_2, value_3, value_4, value_5, value_6, value_7, value_10, value_11, value_16;
    int64 value_8, vm_map_entry, current_vm_map_entry, value_13;
    int128 wide_1, wide_2;
    uint32 value_9, value_12, value_17;
    Vec256 buf;
    uint64 value_14, value_15;
    Vec256 *p_buf;
    int *pointer_2;
    Vec256 *pointer_3;
    Vec256 *pointer_4;
    uint8 buffer_1[44];

    // Never set in the original either: leftovers of the registers.
    value_8 = 0;
    value_16 = (int)pointer_1;
    buffer_1[0] = 0;
    LOW8(value_14) = 0;
    memset(&buf, 0, sizeof(buf));
    if (is_game_image_low) {
        value_1 = 12;
        p_buf = &buf;
        *(uint32 *)buffer_1 = 0;
        *(uint64 *)buf.m256_f32 = 0xBDAA0004FFAABBCCLL;
        LOW32(buf.m256_f32[2]) = 4;
        while (1) {
            value_2 = write(fd, p_buf, value_1);
            if (value_2 <= 0)
                break;
            p_buf = (Vec256 *)((char *)p_buf + (value_2 & 0x7FFFFFFF));
            value_1 -= value_2;
            if (!value_1) {
                value_3 = 4;
                pointer_2 = &value_16;
                while (1) {
                    value_4 = write(fd, pointer_2, value_3);
                    if (value_4 <= 0)
                        goto LABEL_42;
                    pointer_2 = (int *)((char *)pointer_2 + (value_4 & 0x7FFFFFFF));
                    value_3 -= value_4;
                    if (!value_3) {
                        value_5 = 4;
                        pointer_3 = &buf;
                        buf.m256_f32[0] = 0.0;
                        while (1) {
                            value_6 = read(fd, pointer_3, value_5);
                            if (value_6 <= 0)
                                goto LABEL_42;
                            pointer_3 = (Vec256 *)((char *)pointer_3 + (value_6 & 0x7FFFFFFF));
                            value_5 -= value_6;
                            if (!value_5) {
                                value_7 = -1;
                                if (__OFSUB__(0, LOW32(buf.m256_f32[0])) && !(uint32)((int64 (*)())read_debugger_bytes)(buffer_1)) {
                                    if (*(uint32 *)buffer_1 > 0x30D40u) {
                                        is_ps5debug_broken = 1;
                                        return (uint32)value_7;
                                    }
                                    value_7 = 0;
                                    if (*(uint32 *)buffer_1) {
                                        pointer_4 = &buf;
                                        value_9 = 0;
                                        value_13 = arg_3;
                                    LABEL_27:
                                        value_10 = 58;
                                        value_17 = value_9;
                                        while (1) {
                                            value_11 = read(fd, pointer_4, value_10);
                                            if (value_11 <= 0)
                                                goto LABEL_42;
                                            pointer_4 = (Vec256 *)((char *)pointer_4 + (value_11 & 0x7FFFFFFF));
                                            value_10 -= value_11;
                                            if (!value_10) {
                                                if (value_7) {
                                                    value_12 = value_17;
                                                    pointer_4 = &buf;
                                                } else {
                                                    value_12 = value_17;
                                                    pointer_4 = &buf;
                                                    if (arg_1 >= value_14 && arg_1 < value_15) {
                                                        if (LOW32(buf.m256_f32[0]) ^ 0x78756128 | LOW8(buf.m256_f32[1]) ^ 0x29) {
                                                            if (arg_2)
                                                                value_7 = 1;
                                                            if (value_13) {
                                                                wide_2 = *(uint128 *)&buf.m256_f32[4];
                                                                *(uint128 *)value_13 = *(uint128 *)buf.m256_f32;
                                                                AT(uint128, value_13, 16) = wide_2;
                                                                AT(uint8, value_13, 32) = 0;
                                                            }
                                                        } else {
                                                            value_7 = 0;
                                                        }
                                                    }
                                                }
                                                value_9 = value_12 + 1;
                                                if (value_9 < *(uint32 *)buffer_1)
                                                    goto LABEL_27;
                                                return (uint32)value_7;
                                            }
                                        }
                                    }
                                }
                                return (uint32)value_7;
                            }
                        }
                    }
                }
            }
        }
    LABEL_42:
        is_ps5debug_broken = 1;
        return (uint32)-1;
    } else {
        pthread_mutex_lock(&mutex);
        vm_map_entry = find_vm_map_entry((uint32)pid, arg_1, value_8);
        if (vm_map_entry) {
            current_vm_map_entry = vm_map_entry;
            value_7 = -1;
            if (!(uint32)read_kernel_memory(vm_map_entry + 100, buffer_1, 1))
                value_7 = 2 * ((uint32)read_kernel_memory(current_vm_map_entry + 336, &buf, 32) == 0) - 1;
        } else {
            value_7 = 0;
        }
        pthread_mutex_unlock(&mutex);
        if (arg_2 && value_7 > 0)
            *(uint32 *)arg_2 = buffer_1[0];
        if (arg_3 && value_7 > 0) {
            value_7 = 1;
            AT(uint8, arg_3, 32) = value_14;
            wide_1 = *(uint128 *)&buf.m256_f32[4];
            *(uint128 *)arg_3 = *(uint128 *)buf.m256_f32;
            AT(uint128, arg_3, 16) = wide_1;
        }
    }
    return (uint32)value_7;
}

// Sends the debugger request that allocates memory in the game.
uint64 allocate_game_memory(int arg_1, int64 arg_2, int arg_3) {
    int value_1, value_2, value_3, value_4, value_5, value_6, value_8, value_9, value_10, value_12, value_13;
    BOOL value_7;
    int64 value_11;
    uint64 buf;
    uint64 *p_buf;
    int *pointer_1;
    uint64 *pointer_2;
    uint64 *pointer_3;

    value_1 = 12;
    p_buf = &buf;
    value_10 = arg_1;
    value_11 = arg_2;
    value_12 = arg_3;
    buf = 0xBDAA000EFFAABBCCLL;
    value_13 = 16;
    while (1) {
        value_2 = write(fd, p_buf, value_1);
        if (value_2 <= 0)
            break;
        p_buf = (uint64 *)((char *)p_buf + (value_2 & 0x7FFFFFFF));
        value_1 -= value_2;
        if (!value_1) {
            value_3 = 16;
            pointer_1 = &value_10;
            while (1) {
                value_4 = write(fd, pointer_1, value_3);
                if (value_4 <= 0)
                    goto LABEL_11;
                pointer_1 = (int *)((char *)pointer_1 + (value_4 & 0x7FFFFFFF));
                value_3 -= value_4;
                if (!value_3) {
                    value_5 = 4;
                    pointer_2 = &buf;
                    LOW32(buf) = 0;
                    while (1) {
                        value_6 = read(fd, pointer_2, value_5);
                        if (value_6 <= 0)
                            break;
                        pointer_2 = (uint64 *)((char *)pointer_2 + (value_6 & 0x7FFFFFFF));
                        value_5 -= value_6;
                        if (!value_5) {
                            value_7 = __OFSUB__(0, (uint32)buf);
                            goto LABEL_14;
                        }
                    }
                    is_ps5debug_broken = 1;
                    LOW8(value_7) = 0;
                LABEL_14:
                    value_8 = 8;
                    pointer_3 = &buf;
                    buf = 0;
                    while (1) {
                        value_9 = read(fd, pointer_3, value_8);
                        if (value_9 <= 0)
                            break;
                        pointer_3 = (uint64 *)((char *)pointer_3 + (value_9 & 0x7FFFFFFF));
                        value_8 -= value_9;
                        if (!value_8) {
                            if (!value_7)
                                return 0;
                            return buf;
                        }
                    }
                    is_ps5debug_broken = 1;
                    if (!value_7)
                        return 0;
                    return buf;
                }
            }
        }
    }
LABEL_11:
    is_ps5debug_broken = 1;
    return 0;
}

// Changes the access rights of a memory range in the game.
int64 set_game_memory_protection(int arg_1, int64 arg_2, uint32 arg_3, uint32 arg_4) {
    int value_1, value_2, value_3, value_4, value_5, value_6, value_7, set_vm_protection_2, value_8, value_12;
    int64 result, value_9;
    uint32 value_10, value_11;
    uint64 buf;
    uint64 *p_buf;
    int *pointer_1;
    uint64 *pointer_2;

    if (is_game_image_low) {
        value_8 = arg_1;
        value_9 = arg_2;
        value_10 = arg_3;
        value_11 = arg_4;
        value_1 = 0;
    LABEL_3:
        buf = 0xBDAA0008FFAABBCCLL;
        value_2 = 12;
        p_buf = &buf;
        value_12 = 20;
        while (1) {
            value_3 = write(fd, p_buf, value_2);
            if (value_3 <= 0)
                break;
            p_buf = (uint64 *)((char *)p_buf + (value_3 & 0x7FFFFFFF));
            value_2 -= value_3;
            if (!value_2) {
                value_4 = 20;
                pointer_1 = &value_8;
                while (1) {
                    value_5 = write(fd, pointer_1, value_4);
                    if (value_5 <= 0)
                        goto LABEL_16;
                    pointer_1 = (int *)((char *)pointer_1 + (value_5 & 0x7FFFFFFF));
                    value_4 -= value_5;
                    if (!value_4) {
                        value_6 = 4;
                        pointer_2 = &buf;
                        LOW32(buf) = 0;
                        while (1) {
                            value_7 = read(fd, pointer_2, value_6);
                            if (value_7 <= 0)
                                goto LABEL_16;
                            pointer_2 = (uint64 *)((char *)pointer_2 + (value_7 & 0x7FFFFFFF));
                            value_6 -= value_7;
                            if (!value_6) {
                                result = 0;
                                if (!__OFSUB__(0, (uint32)buf)) {
                                    result = 0xFFFFFFFFLL;
                                    if (!is_ps5debug_broken) {
                                        usleep(0xBB8u);
                                        result = 0xFFFFFFFFLL;
                                        if (++value_1 != 300)
                                            goto LABEL_3;
                                    }
                                }
                                return result;
                            }
                        }
                    }
                }
            }
        }
    LABEL_16:
        is_ps5debug_broken = 1;
        return 0xFFFFFFFFLL;
    } else {
        pthread_mutex_lock(&mutex);
        set_vm_protection_2 = set_vm_protection((uint32)pid, arg_2, arg_3, arg_4);
        pthread_mutex_unlock(&mutex);
        return (uint32) - (set_vm_protection_2 != 0);
    }
}

// Sends the debugger request that frees memory in the game.
int64 free_game_memory(int arg_1, int64 arg_2, int arg_3) {
    int value_1, value_2, value_3, value_4, value_6, value_7;
    int64 result, value_5;
    uint64 buf;
    uint64 *p_buf;
    int *pointer_1;
    uint64 *pointer_2;

    value_1 = 12;
    p_buf = &buf;
    value_4 = arg_1;
    value_5 = arg_2;
    value_6 = arg_3;
    buf = 0xBDAA000CFFAABBCCLL;
    value_7 = 16;
    while (1) {
        result = write(fd, p_buf, value_1);
        if ((int)result <= 0)
            break;
        p_buf = (uint64 *)((char *)p_buf + (result & 0x7FFFFFFF));
        value_1 -= result;
        if (!value_1) {
            value_2 = 16;
            pointer_1 = &value_4;
            while (1) {
                result = write(fd, pointer_1, value_2);
                if ((int)result <= 0)
                    goto LABEL_11;
                pointer_1 = (int *)((char *)pointer_1 + (result & 0x7FFFFFFF));
                value_2 -= result;
                if (!value_2) {
                    value_3 = 4;
                    pointer_2 = &buf;
                    LOW32(buf) = 0;
                    while (1) {
                        result = read(fd, pointer_2, value_3);
                        if ((int)result <= 0)
                            break;
                        pointer_2 = (uint64 *)((char *)pointer_2 + (result & 0x7FFFFFFF));
                        value_3 -= result;
                        if (!value_3)
                            return result;
                    }
                    goto LABEL_11;
                }
            }
        }
    }
LABEL_11:
    is_ps5debug_broken = 1;
    return result;
}

// Changes the protection of a range in the game when the kernel path is used.
int64 protect_game_range(int64 arg_1, uint32 arg_2, uint32 arg_3) {
    int64 result;
    int set_vm_protection_2;

    result = 2;
    if (!is_game_image_low) {
        pthread_mutex_lock(&mutex);
        set_vm_protection_2 = set_vm_protection(pid, arg_1, arg_2, arg_3);
        pthread_mutex_unlock(&mutex);
        return (uint32) - (set_vm_protection_2 != 0);
    }
    return result;
}

// ============================================================================
//  Reading Game Memory
// ============================================================================

// Reads bytes from the game's process, refusing execute only ranges.
int64 read_game_memory(void *pointer_1, uint32 arg_1, int64 arg_2, int64 arg_3) {
    uint32 value_1, value_18, value_22;
    int64 value_2, result, current_memory_access_log_index, value_11, value_12, value_13, value_14, value_15, value_16, value_24;
    int value_3, value_4, value_5, value_6, value_7, value_8, value_10, value_17, value_20, value_23, value_25, value_26;
    uint64 value_9, value_19, buf;
    Vec256 vector_1;
    bool value_21;
    uint64 *p_buf;
    int *pointer_2;
    uint64 *pointer_3;

    value_1 = arg_3;
    value_2 = *(uint64 *)&arg_1;
    if (!is_game_image_low) {
        pthread_mutex_lock(&mutex);
        value_9 = *(uint64 *)&arg_1 + value_1;
        if ((*(uint64 *)&arg_1 >= 0x800004000uLL || value_9 <= 0x800000000LL || (uint32)get_firmware_version() <= 0x13FFFFFF) &&
            (is_game_image_low || *(uint64 *)&arg_1 >= (uint64)(game_image_base + 154583040) || value_9 <= game_image_base + 0x400000)) {
            memset((void *)arg_2, 0, value_1);
            value_17 = -((uint32)copy_into_own_process(pid, *(int64 *)&arg_1, arg_2, value_1) != 0);
        } else {
            current_memory_access_log_index = (uint32)memory_access_log_index;
            if (!memory_access_log_index)
                goto LABEL_36;
            value_10 = 63;
            if ((uint32)(memory_access_log_index - 1) < 0x3F)
                value_10 = memory_access_log_index - 1;
            if ((uint32)memory_access_log_index < 4) {
                value_11 = 0;
            LABEL_23:
                value_12 = 63;
                if ((uint32)(memory_access_log_index - 1) < 0x3FuLL)
                    value_12 = (uint32)(memory_access_log_index - 1);
                value_13 = 0;
                value_14 = value_12 - value_11;
                value_15 = (uint32)(8 * value_11);
                value_16 = value_14 + 1;
                while (*(uint64 *)((char *)&memory_access_address_log[value_13] + value_15) != value_2) {
                    if (value_16 == ++value_13)
                        goto LABEL_35;
                }
                goto LABEL_37;
            }
            value_18 = value_10 + 1;
            value_19 = 0;
            value_11 = value_18 & 0x7C;
            vector_1.m256i_i64[0] = value_2;
            vector_1.m256i_i64[1] = value_2;
            vector_1.m256i_i64[2] = value_2;
            vector_1.m256i_i64[3] = value_2;
            do {
                value_20 = mm256_movemask_pd((Vec256)v256_pcmpeqq(vector_1, *(Vec256 *)&memory_access_address_log[value_19 / 8]));
                if (value_20)
                    break;
                value_21 = 32LL * (value_18 >> 2) - 32 == value_19;
                value_19 += 32LL;
            } while (!value_21);
            value_17 = -1;
            if ((uint8)value_20)
                goto LABEL_38;
            if ((uint32)value_11 != value_18)
                goto LABEL_23;
        LABEL_35:
            value_17 = -1;
            if ((uint32)memory_access_log_index <= 0x3F) {
            LABEL_36:
                ++memory_access_log_index;
                memory_access_address_log[current_memory_access_log_index] = value_2;
                log_printf("guard: %s 0x%lx (%u bytes) refused, that code can only be run", "read of", value_2, value_1);
            LABEL_37:
                value_17 = -1;
            }
        }
    LABEL_38:
        value_22 = value_17;
        pthread_mutex_unlock(&mutex);
        return value_22;
    }
    value_23 = (int)pointer_1;
    value_24 = *(uint64 *)&arg_1;
    value_3 = 12;
    p_buf = &buf;
    value_25 = arg_3;
    buf = 0xBDAA0002FFAABBCCLL;
    value_26 = 16;
    while (1) {
        value_4 = write(fd, p_buf, value_3);
        if (value_4 <= 0)
            break;
        p_buf = (uint64 *)((char *)p_buf + (value_4 & 0x7FFFFFFF));
        value_3 -= value_4;
        if (!value_3) {
            value_5 = 16;
            pointer_2 = &value_23;
            while (1) {
                value_6 = write(fd, pointer_2, value_5);
                if (value_6 <= 0)
                    goto LABEL_13;
                pointer_2 = (int *)((char *)pointer_2 + (value_6 & 0x7FFFFFFF));
                value_5 -= value_6;
                if (!value_5) {
                    value_7 = 4;
                    pointer_3 = &buf;
                    LOW32(buf) = 0;
                    while (1) {
                        value_8 = read(fd, pointer_3, value_7);
                        if (value_8 <= 0)
                            break;
                        pointer_3 = (uint64 *)((char *)pointer_3 + (value_8 & 0x7FFFFFFF));
                        value_7 -= value_8;
                        if (!value_7) {
                            result = 0xFFFFFFFFLL;
                            if (__OFSUB__(0, (uint32)buf))
                                return ((int64 (*)())read_debugger_bytes)((void *)arg_2);
                            return result;
                        }
                    }
                    goto LABEL_13;
                }
            }
        }
    }
LABEL_13:
    is_ps5debug_broken = 1;
    return 0xFFFFFFFFLL;
}

// Reads game memory by kernel copy or by the debugger, whichever is in use.
int64 read_menu_memory(int64 arg_1, int64 arg_2, uint32 arg_3) {
    if (is_direct_memory_access_enabled)
        return copy_game_memory_direct(arg_1, arg_2, arg_3, 0);
    else
        return read_game_memory((void *)pid, arg_1, arg_2, arg_3);
}

// Reads game memory with the debugger or the locked ptrace path.
int64 read_game_memory_locked(int64 arg_1, int64 arg_2, uint32 arg_3) {
    int into_own_process;

    if (is_game_image_low)
        return read_game_memory((void *)pid, arg_1, arg_2, arg_3);
    pthread_mutex_lock(&mutex);
    into_own_process = copy_into_own_process(pid, arg_1, arg_2, arg_3);
    pthread_mutex_unlock(&mutex);
    return (uint32) - (into_own_process != 0);
}

// ============================================================================
//  Writing Game Memory
// ============================================================================

// Writes bytes into the game's process, refusing execute only ranges.
int64 write_game_memory(void *pointer_1, uint32 arg_1, int64 text, int64 arg_2) {
    uint32 value_1, value_4, value_10, value_23, value_24, value_28, value_30;
    int64 value_2, result, current_memory_access_log_index, value_16, value_17, value_18, value_19, value_20, value_21;
    int value_3, value_5, value_6, value_7, value_8, value_9, value_11, value_12, value_13, value_15, value_22, write_game_memory_direct_2,
        value_26, value_29;
    int value_31;
    uint64 value_14, value_25, buf;
    Vec256 vector_1;
    bool value_27;
    uint64 *p_buf;
    uint32 *pointer_2;
    uint64 *pointer_3;
    char *text_2;
    uint64 *pointer_4;
    uint32 s[267];

    value_1 = arg_2;
    value_2 = *(uint64 *)&arg_1;
    if (!is_game_image_low) {
        pthread_mutex_lock(&mutex);
        value_14 = *(uint64 *)&arg_1 + value_1;
        if ((*(uint64 *)&arg_1 >= 0x800004000uLL || value_14 <= 0x800000000LL || (uint32)get_firmware_version() <= 0x13FFFFFF) &&
            (is_game_image_low || *(uint64 *)&arg_1 >= (uint64)(game_image_base + 154583040) || value_14 <= game_image_base + 0x400000)) {
            value_22 = -1;
            if (is_game_code_locked == 1) {
                memset(s, 0, 0x428u);
                do {
                    value_23 = value_1;
                    if (!value_1)
                        break;
                    write_game_memory_direct_2 = write_game_memory_direct((void *)value_2, text, value_1, s);
                    value_2 += (uint32)write_game_memory_direct_2;
                    LOW32(text) = write_game_memory_direct_2 + text;
                    value_1 -= write_game_memory_direct_2;
                } while (write_game_memory_direct_2 > 0);
                value_22 = -(value_23 != 0);
            }
            goto LABEL_56;
        }
        current_memory_access_log_index = (uint32)memory_access_log_index;
        if (memory_access_log_index) {
            value_15 = 63;
            if ((uint32)(memory_access_log_index - 1) < 0x3F)
                value_15 = memory_access_log_index - 1;
            if ((uint32)memory_access_log_index < 4) {
                value_16 = 0;
            LABEL_36:
                value_17 = 63;
                if ((uint32)(memory_access_log_index - 1) < 0x3FuLL)
                    value_17 = (uint32)(memory_access_log_index - 1);
                value_18 = 0;
                value_19 = value_17 - value_16;
                value_20 = (uint32)(8 * value_16);
                value_21 = value_19 + 1;
                while (*(uint64 *)((char *)&memory_access_address_log[value_18] + value_20) != value_2) {
                    if (value_21 == ++value_18)
                        goto LABEL_53;
                }
                goto LABEL_55;
            }
            value_24 = value_15 + 1;
            value_25 = 0;
            value_16 = value_24 & 0x7C;
            vector_1.m256i_i64[0] = value_2;
            vector_1.m256i_i64[1] = value_2;
            vector_1.m256i_i64[2] = value_2;
            vector_1.m256i_i64[3] = value_2;
            do {
                value_26 = mm256_movemask_pd((Vec256)v256_pcmpeqq(vector_1, *(Vec256 *)&memory_access_address_log[value_25 / 8]));
                if (value_26)
                    break;
                value_27 = 32LL * (value_24 >> 2) - 32 == value_25;
                value_25 += 32LL;
            } while (!value_27);
            value_22 = -1;
            if ((uint8)value_26)
                goto LABEL_56;
            if ((uint32)value_16 != value_24)
                goto LABEL_36;
        LABEL_53:
            value_22 = -1;
            if ((uint32)memory_access_log_index > 0x3F) {
            LABEL_56:
                value_28 = value_22;
                pthread_mutex_unlock(&mutex);
                return value_28;
            }
        }
        ++memory_access_log_index;
        memory_access_address_log[current_memory_access_log_index] = value_2;
        log_printf("guard: %s 0x%lx (%u bytes) refused, that code can only be run", "write to", value_2, value_1);
    LABEL_55:
        value_22 = -1;
        goto LABEL_56;
    }
    if (!(uint32)arg_2)
        return 0;
    p_buf = &buf;
    value_29 = (int)pointer_1;
LABEL_4:
    value_3 = 12;
    s[0] = (uint32)pointer_1;
    buf = 0xBDAA0003FFAABBCCLL;
    *(uint64 *)&s[1] = value_2;
    value_31 = 16;
    value_4 = 4096 - (value_2 & 0xFFF);
    if (value_4 >= value_1)
        value_4 = value_1;
    value_30 = value_4;
    s[3] = value_4;
    while (1) {
        value_5 = write(fd, p_buf, value_3);
        if (value_5 <= 0)
            break;
        p_buf = (uint64 *)((char *)p_buf + (value_5 & 0x7FFFFFFF));
        value_3 -= value_5;
        if (!value_3) {
            value_6 = 16;
            pointer_2 = s;
            while (1) {
                value_7 = write(fd, pointer_2, value_6);
                if (value_7 <= 0)
                    goto LABEL_25;
                pointer_2 = (uint32 *)((char *)pointer_2 + (value_7 & 0x7FFFFFFF));
                value_6 -= value_7;
                if (!value_6) {
                    value_8 = 4;
                    pointer_3 = &buf;
                    LOW32(buf) = 0;
                    while (1) {
                        value_9 = read(fd, pointer_3, value_8);
                        if (value_9 <= 0)
                            goto LABEL_25;
                        pointer_3 = (uint64 *)((char *)pointer_3 + (value_9 & 0x7FFFFFFF));
                        value_8 -= value_9;
                        if (!value_8) {
                            if (!__OFSUB__(0, (uint32)buf))
                                return 0xFFFFFFFFLL;
                            value_10 = value_30;
                            text_2 = (char *)text;
                            while (1) {
                                value_11 = write(fd, text_2, (int)value_10);
                                if (value_11 <= 0)
                                    goto LABEL_25;
                                text_2 += value_11 & 0x7FFFFFFF;
                                value_10 -= value_11;
                                if (!value_10) {
                                    value_12 = 4;
                                    pointer_4 = &buf;
                                    LOW32(buf) = 0;
                                    while (1) {
                                        value_13 = read(fd, pointer_4, value_12);
                                        if (value_13 <= 0)
                                            goto LABEL_25;
                                        pointer_4 = (uint64 *)((char *)pointer_4 + (value_13 & 0x7FFFFFFF));
                                        value_12 -= value_13;
                                        if (!value_12) {
                                            if (!__OFSUB__(0, (uint32)buf))
                                                return 0xFFFFFFFFLL;
                                            LOW32(pointer_1) = value_29;
                                            p_buf = &buf;
                                            value_2 += value_30;
                                            text += value_30;
                                            result = 0;
                                            value_1 -= value_30;
                                            if (value_1)
                                                goto LABEL_4;
                                            return result;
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
LABEL_25:
    is_ps5debug_broken = 1;
    return 0xFFFFFFFFLL;
}

// Reads or writes game memory through the kernel with range guards.
int64 copy_game_memory_direct(uint64 arg_1, int64 arg_2, uint32 arg_3, int arg_4) {
    uint64 value_1, value_2, value_12, value_16;
    int current_is_game_image_low, current_is_game_image_low_2, current_is_game_image_low_3, value_4, value_13, current_is_game_image_low_4,
        write_game_memory_direct_2, value_19;
    uint32 firmware_version, value_11, value_15, value_17, value_18;
    char value_3;
    int64 current_memory_access_log_index, value_5, value_6, value_7, value_8, value_9, value_10;
    Vec256 vector_1;
    bool value_14, into_own_process;
    uint8 s[1064];
    uint8 n[12];

    value_1 = arg_1;
    value_19 = arg_4;
    pthread_mutex_lock(&mutex);
    current_is_game_image_low = is_game_image_low;
    value_2 = arg_1 + arg_3;
    *(uint64 *)n = arg_3;
    current_is_game_image_low_2 = is_game_image_low;
    if (arg_1 < 0x800004000LL && value_2 > 0x800000000LL) {
        current_is_game_image_low_3 = is_game_image_low;
        firmware_version = get_firmware_version();
        current_is_game_image_low = current_is_game_image_low_3;
        if (firmware_version > 0x13FFFFFF)
            goto LABEL_6;
        current_is_game_image_low_2 = is_game_image_low;
    }
    value_3 = 1;
    if (!current_is_game_image_low_2 && arg_1 < game_image_base + 154583040 && value_2 > game_image_base + 0x400000) {
    LABEL_6:
        current_memory_access_log_index = (uint32)memory_access_log_index;
        if (memory_access_log_index) {
            value_4 = 63;
            if ((uint32)(memory_access_log_index - 1) < 0x3F)
                value_4 = memory_access_log_index - 1;
            if ((uint32)memory_access_log_index < 4) {
                value_5 = 0;
                goto LABEL_11;
            }
            value_11 = value_4 + 1;
            value_12 = 0;
            value_5 = value_11 & 0x7C;
            vector_1.m256i_i64[0] = arg_1;
            vector_1.m256i_i64[1] = arg_1;
            vector_1.m256i_i64[2] = arg_1;
            vector_1.m256i_i64[3] = arg_1;
            do {
                value_13 = mm256_movemask_pd((Vec256)v256_pcmpeqq(vector_1, *(Vec256 *)&memory_access_address_log[value_12 / 8]));
                if (value_13)
                    break;
                value_14 = 32LL * (value_11 >> 2) - 32 == value_12;
                value_12 += 32LL;
            } while (!value_14);
            if ((uint8)value_13)
                goto LABEL_24;
            if ((uint32)value_5 != value_11) {
            LABEL_11:
                value_6 = 63;
                if ((uint32)(memory_access_log_index - 1) < 0x3FuLL)
                    value_6 = (uint32)(memory_access_log_index - 1);
                value_7 = 0;
                value_8 = value_6 - value_5;
                value_9 = (uint32)(8 * value_5);
                value_10 = value_8 + 1;
                while (*(uint64 *)((char *)&memory_access_address_log[value_7] + value_9) != arg_1) {
                    if (value_10 == ++value_7)
                        goto LABEL_22;
                }
                goto LABEL_24;
            }
        LABEL_22:
            if ((uint32)memory_access_log_index > 0x3F) {
            LABEL_24:
                value_3 = 0;
                goto LABEL_25;
            }
        }
        current_is_game_image_low_4 = current_is_game_image_low;
        ++memory_access_log_index;
        memory_access_address_log[current_memory_access_log_index] = arg_1;
        value_3 = 0;
        log_printf("guard: %s 0x%lx (%u bytes) refused, that code can only be run");
        current_is_game_image_low = current_is_game_image_low_4;
    }
LABEL_25:
    value_15 = -1;
    if (current_is_game_image_low) {
        if (value_3) {
            if (arg_3) {
                while (1) {
                    value_16 = 4096 - (uint32)(value_1 & 0xFFF);
                    if ((uint32)value_16 >= arg_3)
                        value_16 = arg_3;
                    value_17 = value_19 ? write_process_memory_direct(pid, arg_2, value_1, value_16)
                                        : read_process_memory_direct((uint32)pid, value_1, arg_2, value_16);
                    value_15 = value_17;
                    if (value_17)
                        break;
                    value_1 += value_16;
                    arg_2 += value_16;
                    arg_3 -= value_16;
                    if (!arg_3)
                        goto LABEL_35;
                }
            } else {
            LABEL_35:
                value_15 = 0;
            }
        }
    } else if (value_3 && (!value_19 || (is_game_code_locked & 1) != 0)) {
        if (value_19) {
            memset(s, 0, sizeof(s));
            do {
                value_18 = arg_3;
                if (!arg_3)
                    break;
                write_game_memory_direct_2 = write_game_memory_direct((void *)value_1, arg_2, arg_3, s);
                value_1 += (uint32)write_game_memory_direct_2;
                LOW32(arg_2) = write_game_memory_direct_2 + arg_2;
                arg_3 -= write_game_memory_direct_2;
            } while (write_game_memory_direct_2 > 0);
            into_own_process = value_18 != 0;
        } else {
            memset((void *)arg_2, 0, *(uint64 *)n);
            into_own_process = (uint32)copy_into_own_process(pid, arg_1, arg_2, *(int64 *)n) != 0;
        }
        value_15 = -into_own_process;
    }
    pthread_mutex_unlock(&mutex);
    return value_15;
}

// Writes game memory by kernel copy or by the debugger, whichever is in use.
int64 write_menu_memory(int64 arg_1, int64 text, uint32 arg_2) {
    if (is_direct_memory_access_enabled)
        return copy_game_memory_direct(arg_1, text, arg_2, 1);
    else
        return write_game_memory((void *)pid, arg_1, text, arg_2);
}

// Writes a buffer into the game without crossing 4 KB pages.
int64 write_game_memory_paged(int64 arg_1, int64 text, uint32 arg_2) {
    uint32 value_1, value_2, value_3;

    value_1 = 0;
    if (arg_2) {
        value_2 = arg_2;
        do {
            value_3 = 4096 - (arg_1 & 0xFFF);
            if (value_3 >= value_2)
                value_3 = value_2;
            if (is_direct_memory_access_enabled) {
                if ((uint32)copy_game_memory_direct(arg_1, text, value_3, 1))
                    return (uint32)-1;
            } else if ((uint32)write_game_memory((void *)pid, arg_1, text, value_3)) {
                return (uint32)-1;
            }
            arg_1 += value_3;
            text += value_3;
            value_2 -= value_3;
        } while (value_2);
    }
    return value_1;
}

// ============================================================================
//  Built Again For Game 1.003.001
// ============================================================================

// Lists the running processes and returns the pid of eboot.bin, optionally logging them.
int64 find_game_process_id_7f0c0(int arg_1) {
    int value_1, value_12;
    bool value_2, value_5;
    uint64 value_3, value_7, value_9, value_10;
    uint32 value_4;
    int64 value_6, value_8, value_11;
    char *malloc_thunk_2;
    char *malloc_thunk_3;
    char *text_1;
    char *text_2;
    char *text;
    char s[400];
    int name[4];
    uint64 oldlenp[6];

    value_1 = arg_1;
    oldlenp[0] = 0;
    *(uint128 *)name = game_process_block_b00af0;
    value_2 = sysctl(name, 4u, 0, oldlenp, 0, 0) == 0;
    value_3 = oldlenp[0];
    value_4 = -2;
    if (value_2 && oldlenp[0] != 0) {
        oldlenp[0] += oldlenp[0] >> 2;
        malloc_thunk_2 = (char *)malloc_thunk(value_3 + (value_3 >> 2));
        malloc_thunk_3 = malloc_thunk_2;
        value_5 = 1;
        if (malloc_thunk_2) {
            if (!sysctl(name, 4u, malloc_thunk_2, oldlenp, 0, 0)) {
                value_4 = -1;
                if (oldlenp[0] >= 0x440u) {
                    value_12 = arg_1;
                    value_6 = 0;
                    value_7 = 0;
                    value_11 = 0;
                    do {
                        if (*(int *)&malloc_thunk_3[value_6] < 1088)
                            break;
                        text_1 = &malloc_thunk_3[value_6];
                        if (value_12) {
                            if (value_7 < 0x12D) {
                                text = " ";
                                text_2 = &s[value_7];
                                value_10 = 400 - value_7;
                                if (!value_7)
                                    text = &byte_a816a4;
                            } else {
                                log_printf_7eef0("procs: %s");
                                text_2 = s;
                                value_10 = 400;
                                value_7 = 0;
                                text = &byte_a816a4;
                            }
                            value_7 += snprintf(text_2, value_10, "%s%s(%d)", text, text_1 + 447, *((uint32 *)text_1 + 18));
                            value_11 = (uint32)(value_11 + 1);
                        }
                        if (!(uint32)strcmp(text_1 + 447, "eboot.bin"))
                            value_4 = *((uint32 *)text_1 + 18);
                        value_8 = *(int *)text_1;
                        value_9 = value_6 + value_8 + 1088;
                        value_6 += value_8;
                    } while (value_9 <= oldlenp[0]);
                    value_1 = value_12;
                    value_5 = value_7 == 0;
                }
            }
        }
        if (value_1) {
            if (!value_5)
                log_printf_7eef0("procs: %s");
            log_printf_7eef0("%d processes");
        }
        free_thunk(malloc_thunk_3);
    }
    return value_4;
}

// Waits for ps5debug-NG on port 744 and checks that its version is new enough.
int64 wait_for_ps5debug_7f2e0(void) {
    int value_1, value_3;
    uint32 value_2, value_4, firmware_version;
    char *text;
    char *text_1;
    char *text_2;
    char *text_3;
    char *text_4;
    char *text_5;
    int *pointer_1;
    char *text_6;
    char *text_7;
    char *text_8;
    char haystack[256];
    char *text_9;

    text = "ps5debug-NG";
    if ((uint32)get_firmware_version() >= 0x14000000)
        text = "ps5debug-NG 1.3.4 or newer";
    if (!connect_ps5debug_7f570())
        goto LABEL_10;
    value_1 = *__error();
    text_1 = strerror(value_1);
    log_printf_7eef0("ps5debug: port 744 %s (errno %d)%s", text_1, value_1, ", waiting up to 3 min");
    text_9 = text;
    notify_and_log_7efb0("waiting for ps5debug... Load %s (port 744): the loader goes on by itself. No \"loaded!\" from NG = it did not "
                         "start (check kstuff / payload loader).",
                         text);
    value_2 = 2;
    sleep(2u);
    if (!connect_ps5debug_7f570()) {
    LABEL_9:
        log_printf_7eef0("ps5debug: port 744 answered after %d s", value_2);
    LABEL_10:
        *__error() = 0;
        switch ((uint32)check_debugger_version_93110(haystack)) {
        case 0u:
            text_3 = strstr(haystack, "v1.3.2");
            text_4 = &byte_a816a4;
            if (!text_3)
                text_4 = " (untested version)";
            value_4 = 0;
            log_printf_7eef0("debugger: %s%s", haystack, text_4);
            is_ps5debug_retry_needed_v1003 = 1;
            return value_4;
        case 1u:
            if (*__error()) {
                pointer_1 = __error();
                text_6 = strerror(*pointer_1);
            } else {
                text_6 = "connection closed or bad length";
            }
            log_printf_7eef0("ps5debug: no version answer (%s)", text_6);
            text_8 = "1.3+";
            if ((uint32)get_firmware_version() >= 0x14000000)
                text_8 = "1.3.4+";
            notify_and_log_7efb0("the debugger on port 744 is not ps5debug-NG (no version answer). Load ps5debug-NG %s.", text_8);
            goto LABEL_25;
        case 2u:
            firmware_version = get_firmware_version();
            text_5 = "1.3";
            if (firmware_version >= 0x14000000)
                text_5 = "1.3.4";
            notify_and_log_7efb0("wrong debugger \"%.60s\". Needs ps5debug-NG %s or newer.", haystack, text_5);
            goto LABEL_25;
        case 3u:
            notify_and_log_7efb0("ps5debug does not report a PS5. Wrong payload?");
        LABEL_25:
            value_4 = 7;
            log_printf_7eef0("exit %d (log: /data/leonida/logs/loader.log)", 7);
            break;
        }
        return value_4;
    }
    while (1) {
        value_3 = value_1;
        value_1 = *__error();
        if (value_1 != value_3) {
            text_2 = strerror(value_1);
            log_printf_7eef0("ps5debug: port 744 %s (errno %d)%s", text_2, value_1, &byte_a816a4);
        }
        if (value_2 > 0xB3)
            break;
        sleep(2u);
        value_2 += 2;
        if (!connect_ps5debug_7f570())
            goto LABEL_9;
    }
    text_7 = strerror(value_1);
    notify_and_log_7efb0("ps5debug is not running (port 744: %s). Load %s first (wait for its \"loaded!\"; none = it did not start, check "
                         "kstuff), then send the loader again.",
                         text_7, text_9);
    value_4 = 2;
    log_printf_7eef0("exit %d (log: /data/leonida/logs/loader.log)", 2);
    return value_4;
}

// Opens a socket to the local debugger on port 744.
int connect_ps5debug_7f570(void) {
    int value_1;
    int128 optval;
    uint128 addr[2];

    if (ps5debug_socket_v1003 >= 0)
        close(ps5debug_socket_v1003);
    is_ps5debug_broken_v1003 = 0;
    value_1 = socket(2, 1, 0);
    ps5debug_socket_v1003 = value_1;
    if (value_1 < 0)
        return -1;
    optval = game_process_block_ab6110;
    setsockopt(value_1, 0xFFFF, 4102, &optval, 0x10u);
    setsockopt(ps5debug_socket_v1003, 0xFFFF, 4101, &optval, 0x10u);
    LOW32(addr[0]) = 1;
    setsockopt(ps5debug_socket_v1003, 6, 1, addr, 4u);
    addr[0] = 0u;
    BYTE1(addr[0]) = 2;
    WORD1(addr[0]) = -6142;
    DWORD1(addr[0]) = 16777343;
    return connect(ps5debug_socket_v1003, addr, 0x10u);
}

// Finds the base of eboot.bin in the game and computes the address slide.
int64 locate_game_image_7fb50(void) {
    uint32 firmware_version_2, firmware_version;
    int64 result, module_base_address;
    char *text;
    char *text_2;
    uint32 buffer_1[5];

    buffer_1[0] = 0;
    if (game_process_pid_v1003 != game_process_int_447dc90) {
        pthread_mutex_lock(&game_memory_lock_v1003);
        if ((uint32)find_dynlib_handle_by_name(game_process_pid_v1003, "eboot.bin", buffer_1)) {
            pthread_mutex_unlock(&game_memory_lock_v1003);
        } else {
            module_base_address = get_module_base_address(game_process_pid_v1003, buffer_1[0]);
            pthread_mutex_unlock(&game_memory_lock_v1003);
            if (module_base_address) {
                text = &byte_a816a4;
            LABEL_8:
                is_game_code_locked_v1003 = 0;
                game_version_match_count_v1003 = 0;
                game_image_base_v1003 = module_base_address - 0x400000;
                game_process_int_447dc90 = game_process_pid_v1003;
                game_display_settings_address_v1003 = module_base_address + 242105984;
                firmware_version = get_firmware_version();
                text_2 = &byte_a816a4;
                is_game_image_low_v1003 = firmware_version < 0x14000000;
                if ((module_base_address & 0x3FFF) != 0 || (uint64)(game_image_base_v1003 - 1901182976) < 0xFFFFFFFF80000000LL)
                    text_2 = ": NOT usable";
                game_address_direction_v1003 =
                    (module_base_address & 0x3FFF) != 0 || (uint64)(game_image_base_v1003 - 1901182976) < 0xFFFFFFFF80000000LL ? -1 : 1;
                log_printf_7eef0("game image at 0x%lx%s, every address of ours + 0x%lx%s", module_base_address, text, game_image_base_v1003,
                                 text_2);
                return (uint32)game_address_direction_v1003;
            }
        }
        firmware_version_2 = get_firmware_version();
        result = 0;
        if (firmware_version_2 > 0x13FFFFFF)
            return result;
        module_base_address = 0x400000;
        text = " (no answer from the module list, taken for granted)";
        goto LABEL_8;
    }
    return (uint32)game_address_direction_v1003;
}

// Reads the game's kernel record to see whether its code is locked against reading and writing.
int64 check_game_code_lock_802f0(void) {
    int value_1, value_2, kernel_memory_2;
    int64 kernel_process;
    uint32 kernel_memory;
    int64 value_3;
    int128 wide_1;
    char *text;
    uint32 buffer_1[4];

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    wide_1 = 0u;
    pthread_mutex_lock(&game_memory_lock_v1003);
    kernel_process = find_kernel_process(game_process_pid_v1003, value_1, value_2) + data_aba050 - 12;
    kernel_memory = read_kernel_memory(kernel_process, &wide_1, 16);
    is_direct_write_usable_v1003 = 0;
    kernel_memory_2 = read_kernel_memory(kernel_process, buffer_1, 16);
    LOW32(value_3) = 1;
    if (!kernel_memory_2 && buffer_1[3] == game_process_pid_v1003) {
        LOW32(value_3) = 0;
        if (!is_direct_write_usable_v1003)
            value_3 = (buffer_1[2] ^ 1 | buffer_1[0] & 0x2000) != 0;
    }
    is_direct_write_usable_v1003 = value_3;
    pthread_mutex_unlock(&game_memory_lock_v1003);
    is_game_code_locked_v1003 = 1;
    log_printf_7eef0(
        "this copy's code is LOCKED (it can be run, not read, not changed), its data is 01.003.001's: the menu comes in through data only");
    text = ": not as on older firmware, only its pid is asked before a write";
    if (!is_direct_write_usable_v1003)
        text = &byte_a816a4;
    return log_printf_7eef0("the game's record: flags 0x%x, state %u, pid %u (%d)%s", (uint32)wide_1, DWORD2(wide_1), HIGH32(wide_1),
                            kernel_memory, text);
}

// Asks for the game's process information and takes the title id from it.
int64 read_game_title_id_80400(void *pointer_1) {
    int value_1, value_2, kernel_memory, value_4, value_5, value_6, value_7, value_8, value_9, value_10, value_11,
        current_game_process_pid_v1003_2;
    int64 kernel_process, result, value_3;
    uint64 buf;
    uint64 *p_buf;
    int *current_game_process_pid_v1003;
    uint64 *pointer_2;
    uint64 *pointer_3;
    uint32 buffer_1[25];

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    if ((uint32)get_firmware_version() < 0x14000000) {
        value_4 = 12;
        p_buf = &buf;
        buf = 0xBDAA000AFFAABBCCLL;
        buffer_1[0] = 4;
        current_game_process_pid_v1003_2 = game_process_pid_v1003;
        while (1) {
            value_5 = write(ps5debug_socket_v1003, p_buf, value_4);
            if (value_5 <= 0)
                break;
            p_buf = (uint64 *)((char *)p_buf + (value_5 & 0x7FFFFFFF));
            value_4 -= value_5;
            if (!value_4) {
                value_6 = 4;
                current_game_process_pid_v1003 = &current_game_process_pid_v1003_2;
                while (1) {
                    value_7 = write(ps5debug_socket_v1003, current_game_process_pid_v1003, value_6);
                    if (value_7 <= 0)
                        goto LABEL_31;
                    current_game_process_pid_v1003 = (int *)((char *)current_game_process_pid_v1003 + (value_7 & 0x7FFFFFFF));
                    value_6 -= value_7;
                    if (!value_6) {
                        value_8 = 4;
                        pointer_2 = &buf;
                        LOW32(buf) = 0;
                        while (1) {
                            value_9 = read(ps5debug_socket_v1003, pointer_2, value_8);
                            if (value_9 <= 0)
                                goto LABEL_31;
                            pointer_2 = (uint64 *)((char *)pointer_2 + (value_9 & 0x7FFFFFFF));
                            value_8 -= value_9;
                            if (!value_8) {
                                result = 0xFFFFFFFFLL;
                                if (!__OFSUB__(0, (uint32)buf))
                                    return result;
                                value_10 = 188;
                                pointer_3 = &buf;
                                while (1) {
                                    value_11 = read(ps5debug_socket_v1003, pointer_3, value_10);
                                    if (value_11 <= 0)
                                        break;
                                    pointer_3 = (uint64 *)((char *)pointer_3 + (value_11 & 0x7FFFFFFF));
                                    value_10 -= value_11;
                                    if (!value_10) {
                                        *((uint8 *)pointer_1 + 16) = 0;
                                        return 0;
                                    }
                                }
                                goto LABEL_31;
                            }
                        }
                    }
                }
            }
        }
    LABEL_31:
        is_ps5debug_broken_v1003 = 1;
        return 0xFFFFFFFFLL;
    }
    *((uint8 *)pointer_1 + 16) = 0;
    *(uint128 *)pointer_1 = 0u;
    pthread_mutex_lock(&game_memory_lock_v1003);
    kernel_process = find_kernel_process(game_process_pid_v1003, value_1, value_2);
    if (!kernel_process) {
        pthread_mutex_unlock(&game_memory_lock_v1003);
        return 0xFFFFFFFFLL;
    }
    kernel_memory = read_kernel_memory(kernel_process + 1088, &buf, 512);
    pthread_mutex_unlock(&game_memory_lock_v1003);
    result = 0xFFFFFFFFLL;
    if (!kernel_memory) {
        value_3 = 0;
        while ((uint8)(*((uint8 *)&buffer_1[-2] + value_3) - 65) > 0x19u || (uint8)(*((uint8 *)&buf + value_3 + 1) - 65) > 0x19u ||
               (uint8)(*((uint8 *)&buf + value_3 + 2) - 65) > 0x19u || (uint8)(*((uint8 *)&buf + value_3 + 3) - 65) > 0x19u ||
               (uint8)(*((uint8 *)&buffer_1[-1] + value_3) - 48) > 9u || (uint8)(*((uint8 *)&buf + value_3 + 5) - 48) > 9u ||
               (uint8)(*((uint8 *)&buf + value_3 + 6) - 48) > 9u || (uint8)(*((uint8 *)&buf + value_3 + 7) - 48) > 9u ||
               (uint8)(*((uint8 *)buffer_1 + value_3) - 48) > 9u) {
            if (++value_3 == 504)
                return result;
        }
        *((uint8 *)pointer_1 + 8) = *((uint8 *)buffer_1 + value_3);
        *(uint64 *)pointer_1 = *(uint64 *)((char *)&buffer_1[-2] + value_3);
        return 0;
    }
    return result;
}

// Asks the debugger for the game's memory maps and returns the one holding an address.
int64 find_game_memory_map_80930(void *pointer_1, int64 arg_1, int64 arg_2, int64 arg_3) {
    int value_1, value_2, value_3, value_4, value_5, value_6, value_7, value_10, value_11, value_16;
    int64 value_8, vm_map_entry, current_vm_map_entry, value_13;
    int128 wide_1, wide_2;
    uint32 value_9, value_12, value_17;
    Vec256 buf;
    uint64 value_14, value_15;
    Vec256 *p_buf;
    int *pointer_2;
    Vec256 *pointer_3;
    Vec256 *pointer_4;
    uint8 buffer_1[44];

    // Never set in the original either: leftovers of the registers.
    value_8 = 0;
    value_16 = (int)pointer_1;
    buffer_1[0] = 0;
    LOW8(value_14) = 0;
    memset(&buf, 0, sizeof(buf));
    if (is_game_image_low_v1003) {
        value_1 = 12;
        p_buf = &buf;
        *(uint32 *)buffer_1 = 0;
        *(uint64 *)buf.m256_f32 = 0xBDAA0004FFAABBCCLL;
        LOW32(buf.m256_f32[2]) = 4;
        while (1) {
            value_2 = write(ps5debug_socket_v1003, p_buf, value_1);
            if (value_2 <= 0)
                break;
            p_buf = (Vec256 *)((char *)p_buf + (value_2 & 0x7FFFFFFF));
            value_1 -= value_2;
            if (!value_1) {
                value_3 = 4;
                pointer_2 = &value_16;
                while (1) {
                    value_4 = write(ps5debug_socket_v1003, pointer_2, value_3);
                    if (value_4 <= 0)
                        goto LABEL_42;
                    pointer_2 = (int *)((char *)pointer_2 + (value_4 & 0x7FFFFFFF));
                    value_3 -= value_4;
                    if (!value_3) {
                        value_5 = 4;
                        pointer_3 = &buf;
                        buf.m256_f32[0] = 0.0;
                        while (1) {
                            value_6 = read(ps5debug_socket_v1003, pointer_3, value_5);
                            if (value_6 <= 0)
                                goto LABEL_42;
                            pointer_3 = (Vec256 *)((char *)pointer_3 + (value_6 & 0x7FFFFFFF));
                            value_5 -= value_6;
                            if (!value_5) {
                                value_7 = -1;
                                if (__OFSUB__(0, LOW32(buf.m256_f32[0])) && !(uint32)((int64 (*)())read_debugger_bytes_933b0)(buffer_1)) {
                                    if (*(uint32 *)buffer_1 > 0x30D40u) {
                                        is_ps5debug_broken_v1003 = 1;
                                        return (uint32)value_7;
                                    }
                                    value_7 = 0;
                                    if (*(uint32 *)buffer_1) {
                                        pointer_4 = &buf;
                                        value_9 = 0;
                                        value_13 = arg_3;
                                    LABEL_27:
                                        value_10 = 58;
                                        value_17 = value_9;
                                        while (1) {
                                            value_11 = read(ps5debug_socket_v1003, pointer_4, value_10);
                                            if (value_11 <= 0)
                                                goto LABEL_42;
                                            pointer_4 = (Vec256 *)((char *)pointer_4 + (value_11 & 0x7FFFFFFF));
                                            value_10 -= value_11;
                                            if (!value_10) {
                                                if (value_7) {
                                                    value_12 = value_17;
                                                    pointer_4 = &buf;
                                                } else {
                                                    value_12 = value_17;
                                                    pointer_4 = &buf;
                                                    if (arg_1 >= value_14 && arg_1 < value_15) {
                                                        if (LOW32(buf.m256_f32[0]) ^ 0x78756128 | LOW8(buf.m256_f32[1]) ^ 0x29) {
                                                            if (arg_2)
                                                                value_7 = 1;
                                                            if (value_13) {
                                                                wide_2 = *(uint128 *)&buf.m256_f32[4];
                                                                *(uint128 *)value_13 = *(uint128 *)buf.m256_f32;
                                                                AT(uint128, value_13, 16) = wide_2;
                                                                AT(uint8, value_13, 32) = 0;
                                                            }
                                                        } else {
                                                            value_7 = 0;
                                                        }
                                                    }
                                                }
                                                value_9 = value_12 + 1;
                                                if (value_9 < *(uint32 *)buffer_1)
                                                    goto LABEL_27;
                                                return (uint32)value_7;
                                            }
                                        }
                                    }
                                }
                                return (uint32)value_7;
                            }
                        }
                    }
                }
            }
        }
    LABEL_42:
        is_ps5debug_broken_v1003 = 1;
        return (uint32)-1;
    } else {
        pthread_mutex_lock(&game_memory_lock_v1003);
        vm_map_entry = find_vm_map_entry((uint32)game_process_pid_v1003, arg_1, value_8);
        if (vm_map_entry) {
            current_vm_map_entry = vm_map_entry;
            value_7 = -1;
            if (!(uint32)read_kernel_memory(vm_map_entry + 100, buffer_1, 1))
                value_7 = 2 * ((uint32)read_kernel_memory(current_vm_map_entry + 336, &buf, 32) == 0) - 1;
        } else {
            value_7 = 0;
        }
        pthread_mutex_unlock(&game_memory_lock_v1003);
        if (arg_2 && value_7 > 0)
            *(uint32 *)arg_2 = buffer_1[0];
        if (arg_3 && value_7 > 0) {
            value_7 = 1;
            AT(uint8, arg_3, 32) = value_14;
            wide_1 = *(uint128 *)&buf.m256_f32[4];
            *(uint128 *)arg_3 = *(uint128 *)buf.m256_f32;
            AT(uint128, arg_3, 16) = wide_1;
        }
    }
    return (uint32)value_7;
}

// Walks the game's HUD Flash movies and returns the one with enough children.
int64 find_hud_movie_object_81310(void) {
    float amount_1, amount_2;
    uint32 value_1, current_game_process_pid_v1003, value_4, value_6, current_game_process_pid_v1003_2, value_7,
        current_game_process_pid_v1003_3, value_8, value_9, value_10, value_11, value_13, value_14, value_17;
    uint32 value_18;
    uint64 value_2;
    int64 value_3, value_5, value_12, value_15, result, value_16;
    Vec256 vector_1, vector_2, vector_3, vector_4;
    uint32 buffer_1[12];

    *(uint64 *)vector_1.m256_f32 = 0;
    read_game_memory_81670((void *)game_process_pid_v1003, game_image_base_v1003 + 245939200, &vector_1, 8);
    amount_1 = vector_1.m256_f32[0];
    if (!*(uint64 *)vector_1.m256_f32)
        return 0;
    value_17 = 0;
    read_game_memory_81670((void *)game_process_pid_v1003, LOW32(vector_1.m256_f32[0]) + 28, &value_17, 4);
    *(uint64 *)vector_1.m256_f32 = 0;
    read_game_memory_81670((void *)game_process_pid_v1003, LOW32(amount_1) + 32, &vector_1, 8);
    if (!value_17) {
        hud_movie_child_count_v1003 = 0;
        return 0;
    }
    value_1 = LOW32(vector_1.m256_f32[0]);
    value_2 = 0;
    value_16 = 0;
    value_18 = 0;
    do {
        current_game_process_pid_v1003 = game_process_pid_v1003;
        *(uint64 *)vector_1.m256_f32 = 0;
        read_game_memory_81670((void *)game_process_pid_v1003, value_1, &vector_1, 8);
        amount_2 = vector_1.m256_f32[0];
        *(uint64 *)vector_1.m256_f32 = 0;
        read_game_memory_81670((void *)current_game_process_pid_v1003, LOW32(amount_2) + 4936, &vector_1, 8);
        value_3 = *(uint64 *)vector_1.m256_f32;
        if (*(uint64 *)vector_1.m256_f32) {
            value_4 = LOW32(vector_1.m256_f32[0]) + 192;
            *(uint64 *)vector_1.m256_f32 = 0;
            read_game_memory_81670((void *)game_process_pid_v1003, value_4, &vector_1, 8);
            value_5 = *(uint64 *)vector_1.m256_f32;
            if (*(uint64 *)vector_1.m256_f32) {
                value_6 = LOW32(vector_1.m256_f32[0]) + 72;
                *(uint64 *)vector_1.m256_f32 = 0;
                read_game_memory_81670((void *)game_process_pid_v1003, value_6, &vector_1, 8);
                if (*(uint64 *)vector_1.m256_f32) {
                    current_game_process_pid_v1003_2 = game_process_pid_v1003;
                    value_7 = LOW32(vector_1.m256_f32[0]) + 104;
                    *(uint64 *)buffer_1 = 0;
                    memset(&vector_4, 0, sizeof(vector_4));
                    memset(&vector_3, 0, sizeof(vector_3));
                    memset(&vector_2, 0, sizeof(vector_2));
                    memset(&vector_1, 0, sizeof(vector_1));
                    read_game_memory_81670((void *)game_process_pid_v1003, value_7, buffer_1, 8);
                    if (!(uint32)read_game_memory_81670((void *)current_game_process_pid_v1003_2, buffer_1[0], &vector_1, 128)) {
                        HIGH8(vector_4.m256_f32[7]) = 0;
                        if (strstr((char *)&vector_1, ",824569,")) {
                            current_game_process_pid_v1003_3 = game_process_pid_v1003;
                            *(uint64 *)buffer_1 = 0;
                            read_game_memory_81670((void *)game_process_pid_v1003, value_5 + 88, buffer_1, 8);
                            value_8 = buffer_1[0];
                            *(uint64 *)buffer_1 = 0;
                            read_game_memory_81670((void *)current_game_process_pid_v1003_3, value_8 + 216, buffer_1, 8);
                            value_9 = buffer_1[0];
                            value_10 = 0;
                            if (*(uint64 *)buffer_1) {
                                *(uint64 *)buffer_1 = 0;
                                read_game_memory_81670((void *)game_process_pid_v1003, value_9, buffer_1, 8);
                                value_10 = 0;
                                if (*(uint64 *)buffer_1) {
                                    value_11 = buffer_1[0] + 224;
                                    *(uint64 *)buffer_1 = 0;
                                    read_game_memory_81670((void *)game_process_pid_v1003, value_11, buffer_1, 8);
                                    value_10 = buffer_1[0];
                                }
                            }
                            if (is_hud_search_logged_v1003 == 1) {
                                value_12 = value_5;
                                value_13 = value_10;
                                log_printf_7eef0("hud copy %u: holder 0x%lx movie 0x%lx children %u", value_2, value_3, value_12, value_10);
                                value_10 = value_13;
                            }
                            value_14 = value_18;
                            value_15 = value_16;
                            if (value_10 > value_18)
                                value_14 = value_10;
                            if (value_10 >= value_18)
                                value_15 = value_3;
                            value_18 = value_14;
                            value_16 = value_15;
                        }
                    }
                }
            }
        }
        if (value_2 + 1 >= value_17)
            break;
        value_1 += 8;
    } while (value_2++ < 0x3F);
    result = 0;
    hud_movie_child_count_v1003 = value_18;
    if (value_18 >= 0xA)
        return value_16;
    return result;
}

// Reads bytes from the game's process, refusing execute only ranges.
int64 read_game_memory_81670(void *pointer_1, uint32 arg_1, int64 arg_2, int64 arg_3) {
    uint32 value_1, value_18, value_22;
    int64 value_2, result, current_memory_access_log_index_v1003, value_11, value_12, value_13, value_14, value_15, value_16, value_24;
    int value_3, value_4, value_5, value_6, value_7, value_8, value_10, value_17, value_20, value_23, value_25, value_26;
    uint64 value_9, value_19, buf;
    Vec256 vector_1;
    bool value_21;
    uint64 *p_buf;
    int *pointer_2;
    uint64 *pointer_3;

    value_1 = arg_3;
    value_2 = *(uint64 *)&arg_1;
    if (!is_game_image_low_v1003) {
        pthread_mutex_lock(&game_memory_lock_v1003);
        value_9 = *(uint64 *)&arg_1 + value_1;
        if ((*(uint64 *)&arg_1 >= 0x800004000uLL || value_9 <= 0x800000000LL || (uint32)get_firmware_version() <= 0x13FFFFFF) &&
            (is_game_image_low_v1003 || *(uint64 *)&arg_1 >= (uint64)(game_image_base_v1003 + 153927680) ||
             value_9 <= game_image_base_v1003 + 0x400000)) {
            memset((void *)arg_2, 0, value_1);
            value_17 = -((uint32)copy_into_own_process(game_process_pid_v1003, *(int64 *)&arg_1, arg_2, value_1) != 0);
        } else {
            current_memory_access_log_index_v1003 = (uint32)memory_access_log_index_v1003;
            if (!memory_access_log_index_v1003)
                goto LABEL_36;
            value_10 = 63;
            if ((uint32)(memory_access_log_index_v1003 - 1) < 0x3F)
                value_10 = memory_access_log_index_v1003 - 1;
            if ((uint32)memory_access_log_index_v1003 < 4) {
                value_11 = 0;
            LABEL_23:
                value_12 = 63;
                if ((uint32)(memory_access_log_index_v1003 - 1) < 0x3FuLL)
                    value_12 = (uint32)(memory_access_log_index_v1003 - 1);
                value_13 = 0;
                value_14 = value_12 - value_11;
                value_15 = (uint32)(8 * value_11);
                value_16 = value_14 + 1;
                while (*(uint64 *)((char *)&memory_access_address_log_v1003[value_13] + value_15) != value_2) {
                    if (value_16 == ++value_13)
                        goto LABEL_35;
                }
                goto LABEL_37;
            }
            value_18 = value_10 + 1;
            value_19 = 0;
            value_11 = value_18 & 0x7C;
            vector_1.m256i_i64[0] = value_2;
            vector_1.m256i_i64[1] = value_2;
            vector_1.m256i_i64[2] = value_2;
            vector_1.m256i_i64[3] = value_2;
            do {
                value_20 = mm256_movemask_pd((Vec256)v256_pcmpeqq(vector_1, *(Vec256 *)&memory_access_address_log_v1003[value_19 / 8]));
                if (value_20)
                    break;
                value_21 = 32LL * (value_18 >> 2) - 32 == value_19;
                value_19 += 32LL;
            } while (!value_21);
            value_17 = -1;
            if ((uint8)value_20)
                goto LABEL_38;
            if ((uint32)value_11 != value_18)
                goto LABEL_23;
        LABEL_35:
            value_17 = -1;
            if ((uint32)memory_access_log_index_v1003 <= 0x3F) {
            LABEL_36:
                ++memory_access_log_index_v1003;
                memory_access_address_log_v1003[current_memory_access_log_index_v1003] = value_2;
                log_printf_7eef0("guard: %s 0x%lx (%u bytes) refused, that code can only be run", "read of", value_2, value_1);
            LABEL_37:
                value_17 = -1;
            }
        }
    LABEL_38:
        value_22 = value_17;
        pthread_mutex_unlock(&game_memory_lock_v1003);
        return value_22;
    }
    value_23 = (int)pointer_1;
    value_24 = *(uint64 *)&arg_1;
    value_3 = 12;
    p_buf = &buf;
    value_25 = arg_3;
    buf = 0xBDAA0002FFAABBCCLL;
    value_26 = 16;
    while (1) {
        value_4 = write(ps5debug_socket_v1003, p_buf, value_3);
        if (value_4 <= 0)
            break;
        p_buf = (uint64 *)((char *)p_buf + (value_4 & 0x7FFFFFFF));
        value_3 -= value_4;
        if (!value_3) {
            value_5 = 16;
            pointer_2 = &value_23;
            while (1) {
                value_6 = write(ps5debug_socket_v1003, pointer_2, value_5);
                if (value_6 <= 0)
                    goto LABEL_13;
                pointer_2 = (int *)((char *)pointer_2 + (value_6 & 0x7FFFFFFF));
                value_5 -= value_6;
                if (!value_5) {
                    value_7 = 4;
                    pointer_3 = &buf;
                    LOW32(buf) = 0;
                    while (1) {
                        value_8 = read(ps5debug_socket_v1003, pointer_3, value_7);
                        if (value_8 <= 0)
                            break;
                        pointer_3 = (uint64 *)((char *)pointer_3 + (value_8 & 0x7FFFFFFF));
                        value_7 -= value_8;
                        if (!value_7) {
                            result = 0xFFFFFFFFLL;
                            if (__OFSUB__(0, (uint32)buf))
                                return ((int64 (*)())read_debugger_bytes_933b0)((void *)arg_2);
                            return result;
                        }
                    }
                    goto LABEL_13;
                }
            }
        }
    }
LABEL_13:
    is_ps5debug_broken_v1003 = 1;
    return 0xFFFFFFFFLL;
}

// Looks up a symbol NID in one of the game's modules.
int64 resolve_game_symbol_81dd0(int64 text) {
    int64 result;

    result = resolve_nid_in_process(game_process_pid_v1003, 1, text);
    if (!result)
        return resolve_nid_in_process(game_process_pid_v1003, 8193, text);
    return result;
}

// Sends the debugger request that allocates memory in the game.
uint64 allocate_game_memory_83030(int arg_1, int64 arg_2, int arg_3) {
    int value_1, value_2, value_3, value_4, value_5, value_6, value_8, value_9, value_10, value_12, value_13;
    BOOL value_7;
    int64 value_11;
    uint64 buf;
    uint64 *p_buf;
    int *pointer_1;
    uint64 *pointer_2;
    uint64 *pointer_3;

    value_1 = 12;
    p_buf = &buf;
    value_10 = arg_1;
    value_11 = arg_2;
    value_12 = arg_3;
    buf = 0xBDAA000EFFAABBCCLL;
    value_13 = 16;
    while (1) {
        value_2 = write(ps5debug_socket_v1003, p_buf, value_1);
        if (value_2 <= 0)
            break;
        p_buf = (uint64 *)((char *)p_buf + (value_2 & 0x7FFFFFFF));
        value_1 -= value_2;
        if (!value_1) {
            value_3 = 16;
            pointer_1 = &value_10;
            while (1) {
                value_4 = write(ps5debug_socket_v1003, pointer_1, value_3);
                if (value_4 <= 0)
                    goto LABEL_11;
                pointer_1 = (int *)((char *)pointer_1 + (value_4 & 0x7FFFFFFF));
                value_3 -= value_4;
                if (!value_3) {
                    value_5 = 4;
                    pointer_2 = &buf;
                    LOW32(buf) = 0;
                    while (1) {
                        value_6 = read(ps5debug_socket_v1003, pointer_2, value_5);
                        if (value_6 <= 0)
                            break;
                        pointer_2 = (uint64 *)((char *)pointer_2 + (value_6 & 0x7FFFFFFF));
                        value_5 -= value_6;
                        if (!value_5) {
                            value_7 = __OFSUB__(0, (uint32)buf);
                            goto LABEL_14;
                        }
                    }
                    is_ps5debug_broken_v1003 = 1;
                    LOW8(value_7) = 0;
                LABEL_14:
                    value_8 = 8;
                    pointer_3 = &buf;
                    buf = 0;
                    while (1) {
                        value_9 = read(ps5debug_socket_v1003, pointer_3, value_8);
                        if (value_9 <= 0)
                            break;
                        pointer_3 = (uint64 *)((char *)pointer_3 + (value_9 & 0x7FFFFFFF));
                        value_8 -= value_9;
                        if (!value_8) {
                            if (!value_7)
                                return 0;
                            return buf;
                        }
                    }
                    is_ps5debug_broken_v1003 = 1;
                    if (!value_7)
                        return 0;
                    return buf;
                }
            }
        }
    }
LABEL_11:
    is_ps5debug_broken_v1003 = 1;
    return 0;
}

// Changes the access rights of a memory range in the game.
int64 set_game_memory_protection_83190(int arg_1, int64 arg_2, uint32 arg_3, uint32 arg_4) {
    int value_1, value_2, value_3, value_4, value_5, value_6, value_7, set_vm_protection_2, value_8, value_12;
    int64 result, value_9;
    uint32 value_10, value_11;
    uint64 buf;
    uint64 *p_buf;
    int *pointer_1;
    uint64 *pointer_2;

    if (is_game_image_low_v1003) {
        value_8 = arg_1;
        value_9 = arg_2;
        value_10 = arg_3;
        value_11 = arg_4;
        value_1 = 0;
    LABEL_3:
        buf = 0xBDAA0008FFAABBCCLL;
        value_2 = 12;
        p_buf = &buf;
        value_12 = 20;
        while (1) {
            value_3 = write(ps5debug_socket_v1003, p_buf, value_2);
            if (value_3 <= 0)
                break;
            p_buf = (uint64 *)((char *)p_buf + (value_3 & 0x7FFFFFFF));
            value_2 -= value_3;
            if (!value_2) {
                value_4 = 20;
                pointer_1 = &value_8;
                while (1) {
                    value_5 = write(ps5debug_socket_v1003, pointer_1, value_4);
                    if (value_5 <= 0)
                        goto LABEL_16;
                    pointer_1 = (int *)((char *)pointer_1 + (value_5 & 0x7FFFFFFF));
                    value_4 -= value_5;
                    if (!value_4) {
                        value_6 = 4;
                        pointer_2 = &buf;
                        LOW32(buf) = 0;
                        while (1) {
                            value_7 = read(ps5debug_socket_v1003, pointer_2, value_6);
                            if (value_7 <= 0)
                                goto LABEL_16;
                            pointer_2 = (uint64 *)((char *)pointer_2 + (value_7 & 0x7FFFFFFF));
                            value_6 -= value_7;
                            if (!value_6) {
                                result = 0;
                                if (!__OFSUB__(0, (uint32)buf)) {
                                    result = 0xFFFFFFFFLL;
                                    if (!is_ps5debug_broken_v1003) {
                                        usleep(0xBB8u);
                                        result = 0xFFFFFFFFLL;
                                        if (++value_1 != 300)
                                            goto LABEL_3;
                                    }
                                }
                                return result;
                            }
                        }
                    }
                }
            }
        }
    LABEL_16:
        is_ps5debug_broken_v1003 = 1;
        return 0xFFFFFFFFLL;
    } else {
        pthread_mutex_lock(&game_memory_lock_v1003);
        set_vm_protection_2 = set_vm_protection((uint32)game_process_pid_v1003, arg_2, arg_3, arg_4);
        pthread_mutex_unlock(&game_memory_lock_v1003);
        return (uint32) - (set_vm_protection_2 != 0);
    }
}

// Sends the debugger request that frees memory in the game.
int64 free_game_memory_83340(int arg_1, int64 arg_2, int arg_3) {
    int value_1, value_2, value_3, value_4, value_6, value_7;
    int64 result, value_5;
    uint64 buf;
    uint64 *p_buf;
    int *pointer_1;
    uint64 *pointer_2;

    value_1 = 12;
    p_buf = &buf;
    value_4 = arg_1;
    value_5 = arg_2;
    value_6 = arg_3;
    buf = 0xBDAA000CFFAABBCCLL;
    value_7 = 16;
    while (1) {
        result = write(ps5debug_socket_v1003, p_buf, value_1);
        if ((int)result <= 0)
            break;
        p_buf = (uint64 *)((char *)p_buf + (result & 0x7FFFFFFF));
        value_1 -= result;
        if (!value_1) {
            value_2 = 16;
            pointer_1 = &value_4;
            while (1) {
                result = write(ps5debug_socket_v1003, pointer_1, value_2);
                if ((int)result <= 0)
                    goto LABEL_11;
                pointer_1 = (int *)((char *)pointer_1 + (result & 0x7FFFFFFF));
                value_2 -= result;
                if (!value_2) {
                    value_3 = 4;
                    pointer_2 = &buf;
                    LOW32(buf) = 0;
                    while (1) {
                        result = read(ps5debug_socket_v1003, pointer_2, value_3);
                        if ((int)result <= 0)
                            break;
                        pointer_2 = (uint64 *)((char *)pointer_2 + (result & 0x7FFFFFFF));
                        value_3 -= result;
                        if (!value_3)
                            return result;
                    }
                    goto LABEL_11;
                }
            }
        }
    }
LABEL_11:
    is_ps5debug_broken_v1003 = 1;
    return result;
}

// Writes bytes into the game's process, refusing execute only ranges.
int64 write_game_memory_83b50(void *pointer_1, uint32 arg_1, int64 text, int64 arg_2) {
    uint32 value_1, value_4, value_10, value_23, value_24, value_28, value_30;
    int64 value_2, result, current_memory_access_log_index_v1003, value_16, value_17, value_18, value_19, value_20, value_21;
    int value_3, value_5, value_6, value_7, value_8, value_9, value_11, value_12, value_13, value_15, value_22, write_game_memory_direct_2,
        value_26, value_29;
    int value_31;
    uint64 value_14, value_25, buf;
    Vec256 vector_1;
    bool value_27;
    uint64 *p_buf;
    uint32 *pointer_2;
    uint64 *pointer_3;
    char *text_2;
    uint64 *pointer_4;
    uint32 s[267];

    value_1 = arg_2;
    value_2 = *(uint64 *)&arg_1;
    if (!is_game_image_low_v1003) {
        pthread_mutex_lock(&game_memory_lock_v1003);
        value_14 = *(uint64 *)&arg_1 + value_1;
        if ((*(uint64 *)&arg_1 >= 0x800004000uLL || value_14 <= 0x800000000LL || (uint32)get_firmware_version() <= 0x13FFFFFF) &&
            (is_game_image_low_v1003 || *(uint64 *)&arg_1 >= (uint64)(game_image_base_v1003 + 153927680) ||
             value_14 <= game_image_base_v1003 + 0x400000)) {
            value_22 = -1;
            if (is_game_code_locked_v1003 == 1) {
                memset(s, 0, 0x428u);
                do {
                    value_23 = value_1;
                    if (!value_1)
                        break;
                    write_game_memory_direct_2 = write_game_memory_direct_93ce0((void *)value_2, text, value_1, s);
                    value_2 += (uint32)write_game_memory_direct_2;
                    text += (uint32)write_game_memory_direct_2;
                    value_1 -= write_game_memory_direct_2;
                } while (write_game_memory_direct_2 > 0);
                value_22 = -(value_23 != 0);
            }
            goto LABEL_56;
        }
        current_memory_access_log_index_v1003 = (uint32)memory_access_log_index_v1003;
        if (memory_access_log_index_v1003) {
            value_15 = 63;
            if ((uint32)(memory_access_log_index_v1003 - 1) < 0x3F)
                value_15 = memory_access_log_index_v1003 - 1;
            if ((uint32)memory_access_log_index_v1003 < 4) {
                value_16 = 0;
            LABEL_36:
                value_17 = 63;
                if ((uint32)(memory_access_log_index_v1003 - 1) < 0x3FuLL)
                    value_17 = (uint32)(memory_access_log_index_v1003 - 1);
                value_18 = 0;
                value_19 = value_17 - value_16;
                value_20 = (uint32)(8 * value_16);
                value_21 = value_19 + 1;
                while (*(uint64 *)((char *)&memory_access_address_log_v1003[value_18] + value_20) != value_2) {
                    if (value_21 == ++value_18)
                        goto LABEL_53;
                }
                goto LABEL_55;
            }
            value_24 = value_15 + 1;
            value_25 = 0;
            value_16 = value_24 & 0x7C;
            vector_1.m256i_i64[0] = value_2;
            vector_1.m256i_i64[1] = value_2;
            vector_1.m256i_i64[2] = value_2;
            vector_1.m256i_i64[3] = value_2;
            do {
                value_26 = mm256_movemask_pd((Vec256)v256_pcmpeqq(vector_1, *(Vec256 *)&memory_access_address_log_v1003[value_25 / 8]));
                if (value_26)
                    break;
                value_27 = 32LL * (value_24 >> 2) - 32 == value_25;
                value_25 += 32LL;
            } while (!value_27);
            value_22 = -1;
            if ((uint8)value_26)
                goto LABEL_56;
            if ((uint32)value_16 != value_24)
                goto LABEL_36;
        LABEL_53:
            value_22 = -1;
            if ((uint32)memory_access_log_index_v1003 > 0x3F) {
            LABEL_56:
                value_28 = value_22;
                pthread_mutex_unlock(&game_memory_lock_v1003);
                return value_28;
            }
        }
        ++memory_access_log_index_v1003;
        memory_access_address_log_v1003[current_memory_access_log_index_v1003] = value_2;
        log_printf_7eef0("guard: %s 0x%lx (%u bytes) refused, that code can only be run");
    LABEL_55:
        value_22 = -1;
        goto LABEL_56;
    }
    if (!(uint32)arg_2)
        return 0;
    p_buf = &buf;
    value_29 = (int)pointer_1;
LABEL_4:
    value_3 = 12;
    s[0] = (uint32)pointer_1;
    buf = 0xBDAA0003FFAABBCCLL;
    *(uint64 *)&s[1] = value_2;
    value_31 = 16;
    value_4 = 4096 - (value_2 & 0xFFF);
    if (value_4 >= value_1)
        value_4 = value_1;
    value_30 = value_4;
    s[3] = value_4;
    while (1) {
        value_5 = write(ps5debug_socket_v1003, p_buf, value_3);
        if (value_5 <= 0)
            break;
        p_buf = (uint64 *)((char *)p_buf + (value_5 & 0x7FFFFFFF));
        value_3 -= value_5;
        if (!value_3) {
            value_6 = 16;
            pointer_2 = s;
            while (1) {
                value_7 = write(ps5debug_socket_v1003, pointer_2, value_6);
                if (value_7 <= 0)
                    goto LABEL_25;
                pointer_2 = (uint32 *)((char *)pointer_2 + (value_7 & 0x7FFFFFFF));
                value_6 -= value_7;
                if (!value_6) {
                    value_8 = 4;
                    pointer_3 = &buf;
                    LOW32(buf) = 0;
                    while (1) {
                        value_9 = read(ps5debug_socket_v1003, pointer_3, value_8);
                        if (value_9 <= 0)
                            goto LABEL_25;
                        pointer_3 = (uint64 *)((char *)pointer_3 + (value_9 & 0x7FFFFFFF));
                        value_8 -= value_9;
                        if (!value_8) {
                            if (!__OFSUB__(0, (uint32)buf))
                                return 0xFFFFFFFFLL;
                            value_10 = value_30;
                            text_2 = (char *)text;
                            while (1) {
                                value_11 = write(ps5debug_socket_v1003, text_2, (int)value_10);
                                if (value_11 <= 0)
                                    goto LABEL_25;
                                text_2 += value_11 & 0x7FFFFFFF;
                                value_10 -= value_11;
                                if (!value_10) {
                                    value_12 = 4;
                                    pointer_4 = &buf;
                                    LOW32(buf) = 0;
                                    while (1) {
                                        value_13 = read(ps5debug_socket_v1003, pointer_4, value_12);
                                        if (value_13 <= 0)
                                            goto LABEL_25;
                                        pointer_4 = (uint64 *)((char *)pointer_4 + (value_13 & 0x7FFFFFFF));
                                        value_12 -= value_13;
                                        if (!value_12) {
                                            if (!__OFSUB__(0, (uint32)buf))
                                                return 0xFFFFFFFFLL;
                                            LOW32(pointer_1) = value_29;
                                            p_buf = &buf;
                                            value_2 += value_30;
                                            text += value_30;
                                            result = 0;
                                            value_1 -= value_30;
                                            if (value_1)
                                                goto LABEL_4;
                                            return result;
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
LABEL_25:
    is_ps5debug_broken_v1003 = 1;
    return 0xFFFFFFFFLL;
}

// Checks once a second whether the game process is gone three times in a row.
int64 is_game_closed_907e0(uint64 arg_1) {
    int64 result;
    int game_process_id_7f0c0, value_1;

    result = 0;
    if (arg_1 >= game_process_long_5210410) {
        game_process_long_5210410 = arg_1 + 1000;
        game_process_id_7f0c0 = find_game_process_id_7f0c0(0);
        value_1 = 3;
        if (game_process_id_7f0c0 <= 0)
            value_1 = game_process_int_5210418 + 1;
        if (game_process_id_7f0c0 == game_process_pid_v1003)
            value_1 = 0;
        if (game_process_id_7f0c0 == -2)
            value_1 = 0;
        game_process_int_5210418 = value_1;
        return value_1 >= 3;
    }
    return result;
}

// Reads game memory by kernel copy or by the debugger, whichever is in use.
int64 read_menu_memory_908c0(int64 arg_1, int64 arg_2, uint32 arg_3) {
    if (is_direct_memory_access_enabled_v1003)
        return copy_game_memory_direct_944a0((void *)arg_1, arg_2, arg_3, 0);
    else
        return read_game_memory_81670((void *)game_process_pid_v1003, arg_1, arg_2, arg_3);
}

// Asks the debugger for its version and platform and classifies the answer.
int64 check_debugger_version_93110(char *haystack) {
    int value_1, value_2, value_3, value_4, value_5, value_6, value_8, value_10, value_11, value_12, value_13, value_14, value_15, value_16;
    int value_17;
    int64 result;
    bool value_7, value_9;
    uint64 buf;
    uint64 *p_buf;
    uint32 *pointer_1;
    uint64 *pointer_2;
    uint64 *pointer_3;
    char *text_1;
    uint32 *pointer_4;
    uint32 buffer_1[11];

    value_1 = 12;
    p_buf = &buf;
    value_15 = 0;
    value_16 = 0;
    value_17 = 0;
    buffer_1[0] = 0;
    buf = 0xBD000501FFAABBCCLL;
    value_14 = 0;
    while (1) {
        value_2 = write(ps5debug_socket_v1003, p_buf, value_1);
        if (value_2 <= 0)
            break;
        p_buf = (uint64 *)((char *)p_buf + (value_2 & 0x7FFFFFFF));
        value_1 -= value_2;
        if (!value_1) {
            value_3 = 4;
            pointer_1 = buffer_1;
            while (1) {
                value_4 = read(ps5debug_socket_v1003, pointer_1, value_3);
                if (value_4 <= 0)
                    goto LABEL_8;
                pointer_1 = (uint32 *)((char *)pointer_1 + (value_4 & 0x7FFFFFFF));
                value_3 -= value_4;
                if (!value_3) {
                    value_5 = buffer_1[0];
                    if ((uint32)(buffer_1[0] - 513) > 0xFFFFFDFF) {
                        pointer_2 = &buf;
                        while (1) {
                            value_6 = read(ps5debug_socket_v1003, pointer_2, value_5);
                            if (value_6 <= 0)
                                break;
                            pointer_2 = (uint64 *)((char *)pointer_2 + (value_6 & 0x7FFFFFFF));
                            value_5 -= value_6;
                            if (!value_5) {
                                pointer_3 = &buf;
                                *((uint8 *)&buf + buffer_1[0]) = 0;
                                strncpy(haystack, (char *)&buf, 0xFFu);
                                haystack[255] = 0;
                                text_1 = strstr(haystack, " v");
                                value_7 = strstr(haystack, "ps5debug-NG") != 0 && text_1 != 0;
                                result = 2;
                                if (value_7) {
                                    if (sscanf(text_1 + 2, "%d.%d.%d", &value_15, &value_16, &value_17) >= 2) {
                                        value_8 = value_17 + 10000 * value_15 + 100 * value_16;
                                        value_9 = value_8 < 4 * ((uint32)get_firmware_version() >= 0x14000000) + 10300;
                                        result = 2;
                                        if (!value_9) {
                                            value_10 = 12;
                                            LOW16(buffer_1[0]) = 0;
                                            buf = 0xBD000502FFAABBCCLL;
                                            value_14 = 0;
                                            while (1) {
                                                value_11 = write(ps5debug_socket_v1003, pointer_3, value_10);
                                                if (value_11 <= 0)
                                                    break;
                                                pointer_3 = (uint64 *)((char *)pointer_3 + (value_11 & 0x7FFFFFFF));
                                                value_10 -= value_11;
                                                if (!value_10) {
                                                    value_12 = 2;
                                                    pointer_4 = buffer_1;
                                                    while (1) {
                                                        value_13 = read(ps5debug_socket_v1003, pointer_4, value_12);
                                                        if (value_13 <= 0)
                                                            break;
                                                        pointer_4 = (uint32 *)((char *)pointer_4 + (value_13 & 0x7FFFFFFF));
                                                        value_12 -= value_13;
                                                        if (!value_12)
                                                            return 3 * (uint32)(LOW16(buffer_1[0]) != 5);
                                                    }
                                                    break;
                                                }
                                            }
                                            is_ps5debug_broken_v1003 = 1;
                                            return 3;
                                        }
                                    } else {
                                        return 2;
                                    }
                                }
                                return result;
                            }
                        }
                    }
                    goto LABEL_8;
                }
            }
        }
    }
LABEL_8:
    is_ps5debug_broken_v1003 = 1;
    return 1;
}

// Reads an exact number of bytes from the debugger socket.
int64 read_debugger_bytes_933b0(char *buf, int arg_1) {
    uint32 value_1;
    int value_2, value_3;

    value_1 = 0;
    if (arg_1) {
        value_2 = arg_1;
        while (1) {
            value_3 = read(ps5debug_socket_v1003, buf, value_2);
            if (value_3 <= 0)
                break;
            buf += value_3 & 0x7FFFFFFF;
            value_2 -= value_3;
            if (!value_2)
                return value_1;
        }
        is_ps5debug_broken_v1003 = 1;
        return (uint32)-1;
    }
    return value_1;
}

// Reads game memory with the debugger or the locked ptrace path.
int64 read_game_memory_locked_93590(int64 arg_1, int64 arg_2, uint32 arg_3) {
    int into_own_process;

    if (is_game_image_low_v1003)
        return read_game_memory_81670((void *)game_process_pid_v1003, arg_1, arg_2, arg_3);
    pthread_mutex_lock(&game_memory_lock_v1003);
    into_own_process = copy_into_own_process(game_process_pid_v1003, arg_1, arg_2, arg_3);
    pthread_mutex_unlock(&game_memory_lock_v1003);
    return (uint32) - (into_own_process != 0);
}

// Changes the protection of a range in the game when the kernel path is used.
int64 protect_game_range_93ad0(int64 arg_1, uint32 arg_2, uint32 arg_3) {
    int64 result;
    int set_vm_protection_2;

    result = 2;
    if (!is_game_image_low_v1003) {
        pthread_mutex_lock(&game_memory_lock_v1003);
        set_vm_protection_2 = set_vm_protection(game_process_pid_v1003, arg_1, arg_2, arg_3);
        pthread_mutex_unlock(&game_memory_lock_v1003);
        return (uint32) - (set_vm_protection_2 != 0);
    }
    return result;
}

// Reads or writes game memory through the kernel with range guards.
int64 copy_game_memory_direct_944a0(void *pointer_1, uint32 arg_1, int arg_2, int64 arg_3) {
    int64 value_1, current_memory_access_log_index_v1003, value_4, value_5, value_6, value_7, value_8, value_9, value_11;
    int current_is_game_image_low_v1003, current_is_game_image_low_v1003_2, current_is_game_image_low_v1003_3, value_3, value_12,
        current_is_game_image_low_v1003_4, value_17, write_game_memory_direct_2, value_18;
    uint32 firmware_version, value_10, value_14, value_16;
    char value_2;
    Vec256 vector_1;
    bool value_13, into_own_process;
    uint64 value_15;
    char *text_1;
    char *text_2;
    uint8 s[1064];
    uint8 n[12];

    value_1 = (int64)pointer_1;
    value_18 = arg_3;
    text_1 = *(char **)&arg_1;
    pthread_mutex_lock(&game_memory_lock_v1003);
    current_is_game_image_low_v1003 = is_game_image_low_v1003;
    text_2 = (char *)pointer_1 + (uint32)arg_2;
    *(uint64 *)n = (uint32)arg_2;
    current_is_game_image_low_v1003_2 = is_game_image_low_v1003;
    if ((uint64)pointer_1 < 0x800004000LL && (uint64)text_2 > 0x800000000LL) {
        current_is_game_image_low_v1003_3 = is_game_image_low_v1003;
        firmware_version = get_firmware_version();
        current_is_game_image_low_v1003 = current_is_game_image_low_v1003_3;
        if (firmware_version > 0x13FFFFFF)
            goto LABEL_6;
        current_is_game_image_low_v1003_2 = is_game_image_low_v1003;
    }
    value_2 = 1;
    if (!current_is_game_image_low_v1003_2 && (uint64)pointer_1 < game_image_base_v1003 + 153927680 &&
        (uint64)text_2 > game_image_base_v1003 + 0x400000) {
    LABEL_6:
        current_memory_access_log_index_v1003 = (uint32)memory_access_log_index_v1003;
        if (memory_access_log_index_v1003) {
            value_3 = 63;
            if ((uint32)(memory_access_log_index_v1003 - 1) < 0x3F)
                value_3 = memory_access_log_index_v1003 - 1;
            if ((uint32)memory_access_log_index_v1003 < 4) {
                value_4 = 0;
                goto LABEL_11;
            }
            value_10 = value_3 + 1;
            value_11 = 0;
            value_4 = value_10 & 0x7C;
            vector_1.m256i_i64[0] = (int64)pointer_1;
            vector_1.m256i_i64[1] = (int64)pointer_1;
            vector_1.m256i_i64[2] = (int64)pointer_1;
            vector_1.m256i_i64[3] = (int64)pointer_1;
            do {
                value_12 =
                    mm256_movemask_pd((Vec256)v256_pcmpeqq(vector_1, *(Vec256 *)((char *)&memory_access_address_log_v1003 + value_11)));
                if (value_12)
                    break;
                value_13 = 32LL * (value_10 >> 2) - 32 == value_11;
                value_11 += 32;
            } while (!value_13);
            if ((uint8)value_12)
                goto LABEL_24;
            if ((uint32)value_4 != value_10) {
            LABEL_11:
                value_5 = 63;
                if ((uint32)(memory_access_log_index_v1003 - 1) < 0x3FuLL)
                    value_5 = (uint32)(memory_access_log_index_v1003 - 1);
                value_6 = 0;
                value_7 = value_5 - value_4;
                value_8 = (uint32)(8 * value_4);
                value_9 = value_7 + 1;
                while (*(void **)((char *)&memory_access_address_log_v1003 + 8 * value_6 + value_8) != pointer_1) {
                    if (value_9 == ++value_6)
                        goto LABEL_22;
                }
                goto LABEL_24;
            }
        LABEL_22:
            if ((uint32)memory_access_log_index_v1003 > 0x3F) {
            LABEL_24:
                value_2 = 0;
                goto LABEL_25;
            }
        }
        current_is_game_image_low_v1003_4 = current_is_game_image_low_v1003;
        ++memory_access_log_index_v1003;
        *((uint64 *)&memory_access_address_log_v1003 + current_memory_access_log_index_v1003) = pointer_1;
        value_2 = 0;
        log_printf_7eef0("guard: %s 0x%lx (%u bytes) refused, that code can only be run");
        current_is_game_image_low_v1003 = current_is_game_image_low_v1003_4;
    }
LABEL_25:
    value_14 = -1;
    if (current_is_game_image_low_v1003) {
        if (value_2) {
            if (arg_2) {
                while (1) {
                    value_15 = 4096 - (uint32)(value_1 & 0xFFF);
                    if ((uint32)value_15 >= arg_2)
                        value_15 = (uint32)arg_2;
                    value_16 = value_18 ? write_process_memory_direct(game_process_pid_v1003, text_1, value_1, value_15)
                                        : read_process_memory_direct((uint32)game_process_pid_v1003, value_1, text_1, value_15);
                    value_14 = value_16;
                    if (value_16)
                        break;
                    value_1 += value_15;
                    text_1 += value_15;
                    arg_2 -= value_15;
                    if (!arg_2)
                        goto LABEL_35;
                }
            } else {
            LABEL_35:
                value_14 = 0;
            }
        }
    } else if (value_2 && (!value_18 || (is_game_code_locked_v1003 & 1) != 0)) {
        if (value_18) {
            memset(s, 0, sizeof(s));
            do {
                value_17 = arg_2;
                if (!arg_2)
                    break;
                write_game_memory_direct_2 = write_game_memory_direct_93ce0((void *)value_1, text_1, (uint32)arg_2, s);
                value_1 += (uint32)write_game_memory_direct_2;
                text_1 += (uint32)write_game_memory_direct_2;
                arg_2 -= write_game_memory_direct_2;
            } while (write_game_memory_direct_2 > 0);
            into_own_process = value_17 != 0;
        } else {
            memset(text_1, 0, *(uint64 *)n);
            into_own_process = (uint32)copy_into_own_process(game_process_pid_v1003, pointer_1, text_1, *(int64 *)n) != 0;
        }
        value_14 = -into_own_process;
    }
    pthread_mutex_unlock(&game_memory_lock_v1003);
    return value_14;
}

// Writes game memory by kernel copy or by the debugger, whichever is in use.
int64 write_menu_memory_947c0(int64 arg_1, int64 text, uint32 arg_2) {
    if (is_direct_memory_access_enabled_v1003)
        return copy_game_memory_direct_944a0((void *)arg_1, text, arg_2, 1);
    else
        return write_game_memory_83b50((void *)game_process_pid_v1003, arg_1, text, arg_2);
}

// Writes a buffer into the game without crossing 4 KB pages.
int64 write_game_memory_paged_b00a0(int64 arg_1, int64 text, uint32 arg_2) {
    uint32 value_1, value_2, value_3;

    value_1 = 0;
    if (arg_2) {
        value_2 = arg_2;
        do {
            value_3 = 4096 - (arg_1 & 0xFFF);
            if (value_3 >= value_2)
                value_3 = value_2;
            if (is_direct_memory_access_enabled_v1003) {
                if ((uint32)copy_game_memory_direct_944a0((void *)arg_1, text, value_3, 1))
                    return (uint32)-1;
            } else if ((uint32)write_game_memory_83b50((void *)game_process_pid_v1003, arg_1, text, value_3)) {
                return (uint32)-1;
            }
            arg_1 += value_3;
            text += value_3;
            value_2 -= value_3;
        } while (value_2);
    }
    return value_1;
}

// Writes a block to game memory in pieces that do not cross a 4 KB page.
int64 write_game_memory_paged_dfe60(int64 arg_1, int64 text, uint32 arg_2) {
    int game_memory_direct;
    uint32 value_1;

    do {
        if (!arg_2)
            return 0;
        value_1 = 4096 - (arg_1 & 0xFFF);
        if (value_1 >= arg_2)
            value_1 = arg_2;
        if (is_direct_memory_access_enabled_v1003)
            game_memory_direct = copy_game_memory_direct_944a0((void *)arg_1, text, value_1, 1);
        else
            game_memory_direct = write_game_memory_83b50((void *)game_process_pid_v1003, arg_1, text, value_1);
        arg_2 -= value_1;
        arg_1 += value_1;
        text += value_1;
    } while (!game_memory_direct);
    return 0xFFFFFFFFLL;
}

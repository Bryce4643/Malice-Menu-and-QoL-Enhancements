// ============================================================================
//  Lua Plugins
//  Notices when a third party PC mod closed the game and then holds back
//  saved settings.
//
//  In this file:
//    Mod Crash Check                              1
//    Built Again For Game 1.003.001               1
// ============================================================================

#include "functions.h"

// ============================================================================
//  Mod Crash Check
// ============================================================================

// Checks whether a PC mod closed the game and if so keeps saved settings from going in.
int64 check_third_party_mod_crash(void) {
    int value_1, value_4, local_port_socket, value_6;
    int64 value_2, value_7, current_vipatch_applying_since, current_risky_option_started_at;
    uint64 value_3;
    uint32 value_5;
    void *malloc_thunk_2;
    uint32 *pointer_1;
    uint32 *pointer_2;
    char *i;
    char *text_1;
    char *text_2;
    int *pointer_3;
    void *pointer_4;
    void *pointer_5;
    char tp[56];
    uint64 buf[19];

    value_1 = 0;
    current_risky_option_started_at = risky_option_started_at;
    current_vipatch_applying_since = vipatch_applying_since;
    while (1) {
        malloc_thunk_2 = (void *)malloc_thunk(262145);
        value_2 = time(0) - 30;
        value_7 = value_2;
        if (!malloc_thunk_2 || stat("/data/leonida/mods/thirdparty/state.txt", buf) || buf[5] < value_2)
            goto LABEL_21;
        pointer_1 = fopen("/data/leonida/mods/thirdparty/state.txt", "rb");
        if (pointer_1) {
            pointer_2 = pointer_1;
            value_3 = fread(malloc_thunk_2, 1u, 0x40000u, pointer_1);
            if (__isthreaded)
                value_4 = ferror(pointer_2);
            else
                value_4 = (pointer_2[4] >> 6) & 1;
            fclose(pointer_2);
            if (value_3 == 0x40000)
                LOW32(value_3) = -27;
            if (value_4)
                goto LABEL_21;
        } else {
            LOW32(value_3) = -*__error();
        }
        if ((int)value_3 <= 0)
            goto LABEL_21;
        *((uint8 *)malloc_thunk_2 + (uint32)value_3) = 0;
        localtime_s(&value_7, tp);
        strftime((char *)&buf[15], 0x18u, "%Y-%m-%d %H:%M", tp);
        if (strstr((char *)malloc_thunk_2, " | suspected: "))
            break;
        for (i = (char *)malloc_thunk_2;; i = text_2) {
            text_1 = strstr(i, " | crashed | ");
            if (!text_1)
                break;
            text_2 = text_1 + 13;
            if (text_1[13] == 50 && strncmp(text_1 + 13, (char *)&buf[15], 0x10u) >= 0)
                goto LABEL_26;
        }
    LABEL_21:
        free_thunk(malloc_thunk_2);
        value_5 = 0;
        if (value_1 == 4)
            return value_5;
        local_port_socket = open_local_port_socket(7441, 1);
        pointer_3 = __error();
        if (local_port_socket >= 0) {
            close(local_port_socket);
            return value_5;
        }
        if (*pointer_3 != 48)
            return value_5;
        sleep(1u);
        ++value_1;
    }
LABEL_26:
    free_thunk(malloc_thunk_2);
    if (current_risky_option_started_at)
        remove("/data/leonida/config/config.applying");
    if (current_vipatch_applying_since) {
        pointer_4 = fopen("/data/leonida/config/vipatch.applying", "r");
        LOW32(buf[0]) = 0;
        if (!pointer_4)
            goto LABEL_34;
        pointer_5 = pointer_4;
        if (fscanf(pointer_4, "%d", buf) != 1 || LOW_INT32(buf[0]) <= 0)
            LOW32(buf[0]) = 1;
        fclose(pointer_5);
        if (LOW_INT32(buf[0]) > 1) {
            value_6 = 99;
            if (LOW32(buf[0]) < 0x63)
                value_6 = buf[0];
            snprintf((char *)buf, 8u, "%d\n", (uint32)(value_6 - 1));
            ((int64 (*)())write_file_atomically)("/data/leonida/config/vipatch.applying", buf);
        } else {
        LABEL_34:
            remove("/data/leonida/config/vipatch.applying");
        }
    }
    log_printf("PC mods: the game was closed by a mod or GoodLoader suspects one (/data/leonida/mods/thirdparty/state.txt): the saved "
               "settings and VI-Patches stay as they are",
               tp[0]);
    value_5 = 1;
    vipatch_applying_since = 0;
    risky_option_started_at = 0;
    return value_5;
}

// ============================================================================
//  Built Again For Game 1.003.001
// ============================================================================

// Checks whether a PC mod closed the game and if so keeps saved settings from going in.
int64 check_third_party_mod_crash_7f670(void) {
    int value_1, value_4, local_port_socket, value_6, value_7;
    int64 value_2, value_8, current_vipatch_applying_since_v1003, current_risky_option_started_at_v1003;
    uint64 value_3;
    uint32 value_5;
    void *malloc_thunk_2;
    uint32 *pointer_1;
    uint32 *pointer_2;
    char *i;
    char *text_1;
    char *text_2;
    int *pointer_3;
    void *pointer_4;
    void *pointer_5;
    uint8 tp[56];
    uint64 buf[19];

    value_1 = 0;
    current_risky_option_started_at_v1003 = risky_option_started_at_v1003;
    current_vipatch_applying_since_v1003 = vipatch_applying_since_v1003;
    while (1) {
        malloc_thunk_2 = (void *)malloc_thunk(262145);
        value_2 = time(0) - 30;
        value_8 = value_2;
        if (!malloc_thunk_2 || stat("/data/leonida/mods/thirdparty/state.txt", buf) || buf[5] < value_2)
            goto LABEL_21;
        pointer_1 = fopen("/data/leonida/mods/thirdparty/state.txt", "rb");
        if (pointer_1) {
            pointer_2 = pointer_1;
            value_3 = fread(malloc_thunk_2, 1u, 0x40000u, pointer_1);
            if (__isthreaded)
                value_4 = ferror(pointer_2);
            else
                value_4 = (pointer_2[4] >> 6) & 1;
            fclose(pointer_2);
            if (value_3 == 0x40000)
                LOW32(value_3) = -27;
            if (value_4)
                goto LABEL_21;
        } else {
            LOW32(value_3) = -*__error();
        }
        if ((int)value_3 <= 0)
            goto LABEL_21;
        *((uint8 *)malloc_thunk_2 + (uint32)value_3) = 0;
        localtime_s(&value_8, tp);
        strftime((char *)&buf[15], 0x18u, "%Y-%m-%d %H:%M", tp);
        if (strstr((char *)malloc_thunk_2, " | suspected: "))
            break;
        for (i = (char *)malloc_thunk_2;; i = text_2) {
            text_1 = strstr(i, " | crashed | ");
            if (!text_1)
                break;
            text_2 = text_1 + 13;
            if (text_1[13] == 50 && strncmp(text_1 + 13, (char *)&buf[15], 0x10u) >= 0)
                goto LABEL_26;
        }
    LABEL_21:
        free_thunk(malloc_thunk_2);
        value_5 = 0;
        if (value_1 == 4)
            return value_5;
        local_port_socket = open_local_port_socket_92fb0(7441, 1);
        pointer_3 = __error();
        if (local_port_socket >= 0) {
            close(local_port_socket);
            return value_5;
        }
        if (*pointer_3 != 48)
            return value_5;
        sleep(1u);
        ++value_1;
    }
LABEL_26:
    free_thunk(malloc_thunk_2);
    if (current_risky_option_started_at_v1003)
        remove("/data/leonida/config/config.applying");
    if (current_vipatch_applying_since_v1003) {
        pointer_4 = fopen("/data/leonida/config/vipatch.applying", "r");
        LOW32(buf[0]) = 0;
        if (!pointer_4)
            goto LABEL_34;
        pointer_5 = pointer_4;
        if (fscanf(pointer_4, "%d", buf) != 1 || LOW_INT32(buf[0]) <= 0)
            LOW32(buf[0]) = 1;
        fclose(pointer_5);
        if (LOW_INT32(buf[0]) > 1) {
            value_6 = 99;
            if (LOW32(buf[0]) < 0x63)
                value_6 = buf[0];
            value_7 = snprintf((char *)buf, 8u, "%d\n", (uint32)(value_6 - 1));
            write_file_atomically_93410("/data/leonida/config/vipatch.applying", buf, value_7);
        } else {
        LABEL_34:
            remove("/data/leonida/config/vipatch.applying");
        }
    }
    log_printf_7eef0("PC mods: the game was closed by a mod or GoodLoader suspects one (/data/leonida/mods/thirdparty/state.txt): the "
                     "saved settings and VI-Patches stay as they are");
    value_5 = 1;
    vipatch_applying_since_v1003 = 0;
    risky_option_started_at_v1003 = 0;
    return value_5;
}

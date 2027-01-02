// ============================================================================
//  Messages
//  The log, the notices on the screen and the state file.
//
//  In this file:
//    Messages                                     12
// ============================================================================

#include "functions.h"

// ============================================================================
//  Messages
// ============================================================================

int64 notice(const char *format, ...) {
    gcc_va_list arg;
    char *i;
    char s[3120];

    memset(s, 0, sizeof(s));
    strcpy(&s[45], "GoodLoader: ");
    va_start(arg, format);
    vsnprintf(&s[57], 0xBF7u, format, arg);
    sceKernelSendNotificationRequest(0, s, 3120, 0);
    for (i = strchr(&s[45], 10); i; i = strchr(i, 10))
        *i = 32;
    return say("notice: %s\n", &s[45]);
}

int say(char *format, ...) {
    gcc_va_list arg;
    char *text_1;
    char *text_2;
    uint64 tv[7];

    pthread_mutex_lock(&g_say_lock);
    va_start(arg, format);
    vsnprintf(&say_part[say_used], 1400 - say_used, format, arg);
    say_used = strlen(say_part);
    if (say_used == 1399)
        byte_672e26 = 10;
    text_1 = strchr(say_part, 10);
    if (text_1) {
        text_2 = text_1;
        do {
            *text_2 = 0;
            gettimeofday(tv, 0);
            say_line((void *)(1000LL * tv[0] + tv[1] / 1000LL), &data_d2228, 0, say_part);
            say_used += say_part - (text_2 + 1);
            memmove(say_part, text_2 + 1, say_used + 1);
            text_2 = strchr(say_part, 10);
        } while (text_2);
        pthread_mutex_unlock(&g_say_lock);
        pthread_mutex_lock(&g_say_lock);
        ((void (*)())say_write)(g_say_all);
        ((void (*)())say_write)(data_672e38);
    }
    return pthread_mutex_unlock(&g_say_lock);
}

int print_log(int64 arg_1) {
    uint32 value_1, current_ucred_authid, value_13;
    uint64 ucred_authid, current_g_log_seen, value_4, value_5, value_6, value_7, value_11;
    int64 value_2, value_3, value_8, value_9, current_say_ring_used, current_say_ring_used_2;
    int value_10;
    int64 value_12;
    int128 wide_1;
    char *text_1;
    char *text_2;
    void *pointer_1;
    char *say_owner_2;
    char buffer_1[528];
    char s[32];
    char *endptr[6];

    // Never set in the original either: leftovers of the registers.
    value_2 = 0;
    value_3 = 0;
    value_1 = arg_1;
    wide_1 = 0u;
    if (!(uint32)mdbg_copyout(arg_1, base_glob + 144, &wide_1, 16)) {
        ucred_authid = *((uint64 *)&wide_1 + 1);
        current_g_log_seen = g_log_seen;
        value_4 = *((uint64 *)&wide_1 + 1) - g_log_seen;
        if (*((uint64 *)&wide_1 + 1) <= (uint64)g_log_seen)
            return ucred_authid;
        if (value_4 >= 0x8001) {
            say_for(0, "%llu letters of the log are lost, they came too fast", value_4 - 0x8000);
            ucred_authid = *((uint64 *)&wide_1 + 1);
            current_g_log_seen = *((uint64 *)&wide_1 + 1) - 0x8000LL;
            g_log_seen = *((uint64 *)&wide_1 + 1) - 0x8000LL;
        }
        if (current_g_log_seen >= ucred_authid) {
        LABEL_31:
            pthread_mutex_lock(&g_say_lock);
            ((void (*)())say_write)(g_say_all);
            ((void (*)())say_write)(data_672e38);
            LOW32(ucred_authid) = pthread_mutex_unlock(&g_say_lock);
            return ucred_authid;
        }
        value_13 = arg_1;
    LABEL_11:
        value_5 = ucred_authid - current_g_log_seen;
        value_6 = current_g_log_seen & 0x7FFF;
        value_7 = 0x8000 - value_6;
        if (value_5 < 0x8000 - value_6)
            value_7 = value_5;
        if (value_7 >= 0x200)
            value_7 = 512;
        if ((uint32)mem_read((void *)value_1, wide_1 + value_6, buffer_1, value_7))
            goto LABEL_31;
        pthread_mutex_lock(&g_say_lock);
        value_8 = 0;
        while (1) {
            value_10 = (uint8)buffer_1[value_8];
            if (value_10 == 1)
                break;
            if (value_10 == 10) {
                current_say_ring_used = say_ring_used;
                say_ring_used = 0;
                endptr[0] = nptr;
                *(&say_ring_line + current_say_ring_used) = 0;
                text_1 = strchr(&say_ring_line, 2);
                if (say_ring_line == 1) {
                    text_2 = text_1;
                    if (text_1) {
                        *text_1 = 0;
                        pointer_1 = (void *)strtoll(nptr, endptr, 16);
                        value_11 = strtoul(endptr[0], endptr, 16);
                        snprintf(s, 0x18u, "#%lu ", value_11);
                        value_12 = *endptr[0] == 32;
                        if (endptr[0][value_12])
                            say_owner_2 = say_owner(&endptr[0][value_12]);
                        else
                            say_owner_2 = 0;
                        say_line(pointer_1, s, say_owner_2, (int64)(text_2 + 1));
                    }
                }
                goto LABEL_19;
            }
            current_say_ring_used_2 = say_ring_used;
            if ((uint64)say_ring_used <= 0x576)
                goto LABEL_28;
            value_9 = 0;
        LABEL_18:
            say_ring_used = value_9 + current_say_ring_used_2;
        LABEL_19:
            if (value_7 == ++value_8) {
                pthread_mutex_unlock(&g_say_lock);
                current_g_log_seen = g_log_seen + value_7;
                ucred_authid = *((uint64 *)&wide_1 + 1);
                value_1 = value_13;
                g_log_seen = current_g_log_seen;
                if (current_g_log_seen >= *((uint64 *)&wide_1 + 1))
                    goto LABEL_31;
                goto LABEL_11;
            }
        }
        current_say_ring_used_2 = 0;
    LABEL_28:
        *(&say_ring_line + current_say_ring_used_2) = value_10;
        value_9 = 1;
        goto LABEL_18;
    }
    LOW32(ucred_authid) = getpid();
    if (g_own_known) {
        current_ucred_authid = ucred_authid;
        ucred_authid = kernel_get_ucred_authid((uint32)ucred_authid);
        if (ucred_authid != g_own_authid) {
            kernel_set_ucred_authid(current_ucred_authid, g_own_authid, value_2);
            LOW32(ucred_authid) = kernel_set_ucred_caps(current_ucred_authid, &g_own_caps, value_3);
        }
    }
    return ucred_authid;
}

void *say_line(void *pointer_1, int64 arg_1, int64 arg_2, int64 arg_3) {
    int value_1;
    uint64 value_2;
    int64 value_3, value_4, value_5, value_6;
    Vec256 vector_1;
    int128 wide_1;
    char *text;
    void *pointer_2;
    char *text_2;
    void *result;
    char s[1568];
    char s1[256];

    value_5 = 0;
    wide_1 = 0u;
    memset(&vector_1, 0, sizeof(vector_1));
    value_6 = (int64)pointer_1 / 1000;
    localtime_r(&value_6, &vector_1);
    text = "[";
    pointer_2 = (void *)arg_2;
    text_2 = "] ";
    if (!arg_2) {
        text = (char *)&data_d2228;
        pointer_2 = &data_d2228;
        text_2 = (char *)&data_d2228;
    }
    value_1 = snprintf(s, 0x618u, "%02d:%02d:%02d.%03d %s%s%s%s%s\n", LOW32(vector_1.m256_f32[2]), LOW32(vector_1.m256_f32[1]),
                       LOW32(vector_1.m256_f32[0]), 0.0, (uint32)((int64)pointer_1 % 1000), arg_1, text, pointer_2, text_2, arg_3);
    if (value_1 >= 1560) {
        value_1 = 1559;
        s[1558] = 10;
    }
    value_2 = value_1;
    fwrite(s, 1u, value_1, __stdoutp);
    value_3 = long_66c260;
    if (long_66c260 + value_2 >= 0x4001) {
        say_write(g_say_all, 0);
        value_3 = long_66c260;
    }
    result = memcpy(&((char *)&g_say_all)[value_3 + 264], s, value_2);
    long_66c260 += value_2;
    if (arg_2) {
        snprintf(s1, 0x100u, "/data/leonida/logs/goodloader/%s.log", (char *)arg_2);
        if (strcmp(s1, data_672e38)) {
            say_write(data_672e38, 0);
            strcpy(data_672e38, s1);
        }
        value_4 = long_672f38;
        if (long_672f38 + value_2 >= 0x4001) {
            say_write(data_672e38, 0);
            value_4 = long_672f38;
        }
        result = memcpy(&((char *)&data_672e38)[value_4 + 264], s, value_2);
        long_672f38 += value_2;
    }
    return result;
}

void say_write(char *file, int arg_1) {
    int value_1, value_9;
    uint64 value_2, value_3, value_5;
    bool value_4;
    int64 value_6, value_7, value_8;
    char *text_1;
    char *text_2;
    char buffer_1[260];

    if (*((uint64 *)file + 32)) {
        value_9 = arg_1;
        value_1 = open(file, 521, 438);
        if (value_1 >= 0)
            goto LABEL_20;
        strcpy(buffer_1, "/data/leonida/logs/goodloader");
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
        value_1 = open(file, 521, 438);
        if (value_1 >= 0) {
        LABEL_20:
            if (fstat(value_1, &value_7) || !value_8 || *((uint64 *)file + 32) + value_8 < 1048577 ||
                (close(value_1), snprintf(buffer_1, 0x102u, "%s.1", file), rename(file, buffer_1), value_1 = open(file, 521, 438),
                 value_1 >= 0)) {
                value_2 = 0;
                do {
                    value_3 = *((uint64 *)file + 32);
                    value_4 = value_3 <= value_2;
                    value_5 = value_3 - value_2;
                    if (value_4)
                        break;
                    value_6 = write(value_1, &file[value_2 + 264], value_5);
                    value_2 += value_6;
                } while (value_6 > 0);
                if (value_9)
                    fsync(value_1);
                close(value_1);
            }
        }
        *((uint64 *)file + 32) = 0;
    }
}

int prepare_say(char *s2, const char *text_1) {
    int64 value_1;
    char *current_g_mods;

    value_1 = (uint32)int_6a0748;
    if (int_6a0748 <= 0) {
    LABEL_5:
        current_g_mods = 0;
    } else {
        current_g_mods = g_mods;
        while (!(uint32)cfg_same(current_g_mods, s2)) {
            current_g_mods += 664;
            if (!--value_1)
                goto LABEL_5;
        }
    }
    return say_for(current_g_mods, "%s", text_1);
}

int64 prepare_notice(int64 arg_1) {
    return notice("%s", (char *)arg_1);
}

int say_for(void *mod, int64 text, ...) {
    gcc_va_list arg;
    char s[1408];
    uint64 tv[6];

    va_start(arg, text);
    vsnprintf(s, 0x578u, (char *)text, arg);
    pthread_mutex_lock(&g_say_lock);
    gettimeofday(tv, 0);
    say_line((void *)(1000LL * tv[0] + tv[1] / 1000LL), &data_d2228, mod, s);
    pthread_mutex_unlock(&g_say_lock);
    pthread_mutex_lock(&g_say_lock);
    ((void (*)())say_write)(g_say_all);
    ((void (*)())say_write)(data_672e38);
    return pthread_mutex_unlock(&g_say_lock);
}

void state_write(void) {
    uint64 value_1, value_3, value_5, value_8, value_9, value_10;
    int value_2, value_6, strcasecmp_2;
    int64 value_4, value_11, value_12;
    bool value_7;
    Vec256 vector_1;
    int128 wide_1;
    char *text_1;
    char *text_2;
    char *text;
    char *text_3;
    char *i;
    char *text_4;
    char *j;
    char *text_5;
    int *pointer_1;
    char *text_6;
    uint32 dest[166];
    char *text_7;

    text_1 = (char *)malloc(728LL * int_6a0748 + 1456);
    if (text_1) {
        text_2 = text_1;
        value_12 = time(0);
        value_11 = 0;
        wide_1 = 0u;
        memset(&vector_1, 0, sizeof(vector_1));
        localtime_r(&value_12, &vector_1);
        value_1 = strftime(text_2, 0x2D8u,
                           "# GoodLoader 0.1 wrote this on %Y-%m-%d at %H:%M:%S. One line per mod: name | file | on, off, loaded, failed "
                           "or crashed | why | milliseconds of a fra"
                           "me, while the game runs\n",
                           &vector_1);
        value_2 = int_6a0748;
        value_3 = value_1;
        if (int_6a0748 > 0) {
            value_4 = 0;
            text_7 = text_2;
            do {
                memcpy(dest, &((char *)&g_mods)[664 * value_4], sizeof(dest));
                if (dest[164]) {
                    value_7 = 0;
                    if (g_code_count && !dest[165]) {
                        value_8 = strlen((char *)&dest[24]);
                        value_9 = value_8;
                        if (value_8 < 5) {
                            value_10 = value_8;
                        } else if (!strcasecmp((char *)&dest[23] + value_8, ".asi") ||
                                   (strcasecmp_2 = strcasecmp((char *)&dest[23] + value_9, ".dll"), value_10 = value_9, !strcasecmp_2)) {
                            value_10 = value_9 - 4;
                        }
                        text_2 = text_7;
                        value_7 = value_10 == value_9;
                    }
                    if (!LOW8(dest[88]) && !dest[162]) {
                        text_3 = "starts with the game";
                        if (value_7)
                            text_3 = "scripts, another mod runs them";
                        strcpy((char *)&dest[88], text_3);
                    }
                    for (i = (char *)&dest[24];; i = text_4) {
                        text_4 = strchr(i, 124);
                        if (!text_4)
                            break;
                        *text_4 = 95;
                    }
                    for (j = (char *)&dest[88];; j = text_5) {
                        text_5 = strchr(j, 124);
                        if (!text_5)
                            break;
                        *text_5 = 95;
                    }
                    value_5 = value_3 + snprintf(&text_2[value_3], 0x2D8u, "%s | %s | %s | %s", (char *)dest, (char *)&dest[24],
                                                 (char *)&data_dcbe4 + *((int *)&data_dcbe4 + dest[162]), (char *)&dest[88]);
                    text = "\n";
                    if (dest[162] == 2)
                        text = " | %u.%u\n";
                    if (!int_6a0768)
                        text = "\n";
                    value_6 = snprintf(&text_7[value_5], 0x2D8u, text, dest[163] / 0x3E8uLL,
                                       (uint32)(dest[163] / 0x64u - 10 * ((429496730 * (dest[163] / 0x64uLL)) >> 32)));
                    text_2 = text_7;
                    value_3 = value_5 + value_6;
                    value_2 = int_6a0748;
                }
                ++value_4;
            } while (value_4 < value_2);
        }
        if ((uint32)replace_file("/data/leonida/mods/thirdparty/state.txt", text_2, value_3)) {
            pointer_1 = __error();
            text_6 = strerror(*pointer_1);
            say_for(0, "state: could not write /data/leonida/mods/thirdparty/state.txt: %s", text_6);
        }
        free(text_2);
    }
}

char *say_owner(const char *text_1) {
    int64 value_1;
    int value_2;
    char value_3, value_4, value_6, value_9, value_10, value_11;
    bool value_5;
    uint8 value_7, value_8, value_12, value_13, value_14;
    char *text_2;
    char *text_3;
    char *text_4;
    char *text_5;
    char *result;

    if (g_code_count <= 0) {
    LABEL_23:
        text_5 = strrchr(text_1, 47);
        result = text_5 + 1;
        if (!text_5)
            return (char *)text_1;
    } else {
        text_2 = (char *)&data_6b2f31;
        value_1 = 0;
        while (1) {
            text_3 = text_1;
            value_2 = 0;
            value_3 = *((uint8 *)&g_code + 100 * value_1);
            if (value_3) {
                text_4 = text_2;
                text_3 = text_1;
                while (1) {
                    value_4 = value_3;
                    if (value_3 == 92)
                        value_4 = 47;
                    value_5 = (uint8)(value_3 - 65) < 0x1Au;
                    value_6 = *text_3;
                    value_7 = value_3 | 0x20;
                    if (!value_5)
                        value_7 = value_4;
                    value_8 = value_6 - 65;
                    value_9 = value_6 | 0x20;
                    if (value_6 == 92)
                        value_6 = 47;
                    value_5 = value_8 < 0x1Au;
                    value_10 = value_9;
                    if (!value_5)
                        value_10 = value_6;
                    if (value_7 != value_10)
                        break;
                    value_3 = *text_4;
                    ++text_3;
                    ++text_4;
                    if (!value_3) {
                        value_2 = 0;
                        goto LABEL_17;
                    }
                }
                value_2 = value_7;
            }
        LABEL_17:
            value_11 = *text_3;
            value_12 = value_11 - 65;
            value_13 = value_11 | 0x20;
            if (value_11 == 92)
                value_11 = 47;
            value_5 = value_12 < 0x1Au;
            value_14 = value_13;
            if (!value_5)
                value_14 = value_11;
            if (value_2 == value_14)
                return &((char *)&g_mods)[664 * *((int *)&g_code + 25 * value_1 + 24)];
            ++value_1;
            text_2 += 100;
            if (value_1 == g_code_count)
                goto LABEL_23;
        }
    }
    return result;
}

// Careful: this C does not know where the original gets ymm1, ymm2, ymm3, ymm4 from; the ELF uses the exact
// code.
int64 store_read(int64 arg_1, int arg_2, uint64 arg_3) {
    Vec256 vector_1, vector_2, vector_3, vector_4, vector_13, vector_16, vector_18, vector_22, vector_24, vector_25, vector_26, vector_27,
        vector_28, vector_31;
    Vec256 vector_32, vector_35, vector_37, vector_39;
    uint64 value_1, value_2, value_4, value_5, value_6, value_8, value_10, value_12, value_13, value_14, value_19, value_20, value_30,
        value_31;
    uint64 value_35, value_36, value_37;
    int64 value_3, value_7, value_11, value_15, value_16, value_18, value_21, value_28, value_34;
    int value_9, value_22, value_24, value_26, value_27;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11, wide_12, wide_13, wide_14;
    int128 wide_15, wide_16, wide_17, wide_18, wide_19, wide_20, wide_21, wide_22, wide_23, wide_24, wide_25, wide_26, wide_27, wide_28;
    int128 wide_29, wide_30, wide_31, wide_32, wide_33, wide_34, wide_35, wide_36, wide_37, wide_38, wide_39, wide_40, wide_41, wide_42;
    int128 wide_43, wide_44, wide_45, wide_46, wide_47, wide_48, wide_49, wide_50, wide_51;
    Vec256 vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_12, vector_19, vector_21, vector_23, vector_29,
        vector_30, vector_36;
    Vec256 vector_38, vector_40;
    Vec128 vector_14, vector_15, vector_17, vector_20;
    bool value_17;
    Vec128 vector_33;
    Vec128 vector_34, vector_41;
    char value_23, value_29;
    uint32 value_25, value_32, value_33;
    char *text;
    char *text_1;
    char *text_2;
    uint32 *pointer_1;
    char *text_3;
    char *text_4;
    char *text_5;
    uint8 buf[8];
    void *ptr;

    // Never set in the original either: leftovers of the registers.
    memset_zero(vector_1);
    memset_zero(vector_2);
    memset_zero(vector_3);
    memset_zero(vector_4);
    value_1 = 0;
    value_35 = arg_3;
    value_2 = arg_3 & 0xFFFFFFFFFFFFF000LL;
    while (value_1 <= 0xF) {
        value_3 = pread(arg_2, &buf[value_1], 16 - value_1, value_1);
        value_1 += value_3;
        if (value_3 <= 0) {
            AT(uint64, arg_1, 16) = 0;
            text = "cannot be read";
            *(uint128 *)arg_1 = 0u;
        LABEL_14:
            text_1 = 0;
            goto LABEL_15;
        }
    }
    value_4 = value_33 + 24LL * value_32 + 16;
    if (value_32 - 1 > 0x1FFFFF || value_4 >= value_2) {
        text = "its table does not fit";
        *(uint32 *)arg_1 = value_32;
        AT(uint32, arg_1, 4) = 0;
        AT(uint64, arg_1, 8) = value_4;
        AT(uint64, arg_1, 16) = 0;
        goto LABEL_14;
    }
    value_36 = value_2;
    value_37 = value_33 + 24LL * value_32 + 16;
    value_34 = value_32;
    value_5 = 16LL * value_32;
    ptr = malloc(value_5);
    if (!ptr) {
    LABEL_11:
        free(ptr);
        value_8 = value_37;
        *(uint32 *)arg_1 = value_34;
        text = "its table cannot be read";
        AT(uint32, arg_1, 4) = 0;
        AT(uint64, arg_1, 8) = value_8;
        AT(uint64, arg_1, 16) = 0;
    LABEL_12:
        value_2 = value_36;
        goto LABEL_14;
    }
    value_6 = 0;
    while (value_5 > value_6) {
        value_7 = pread(arg_2, (char *)ptr + value_6, value_5 - value_6, value_6 + 16);
        value_6 += value_7;
        if (value_7 <= 0)
            goto LABEL_11;
    }
    value_9 = value_34;
    if ((uint32)value_34) {
        if ((uint32)value_34 >= 0x11) {
            LOW32(wide_1) = 0x1FFFFF;
            DWORD1(wide_1) = 0x1FFFFF;
            DWORD2(wide_1) = 0x1FFFFF;
            HIGH32(wide_1) = 0x1FFFFF;
            *(uint64 *)&wide_2 = 0x8000000000000000LL;
            *((uint64 *)&wide_2 + 1) = 0x8000000000000000LL;
            value_15 = 16;
            vector_5 = (Vec256)v256_pcmpeqd(vector_1, vector_1);
            *(uint128 *)vector_6.m256d_f64 = 0u;
            vector_6.m256d_f64[2] = 0.0;
            vector_6.m256d_f64[3] = 0.0;
            *(uint128 *)vector_7.m256d_f64 = 0u;
            vector_7.m256d_f64[2] = 0.0;
            vector_7.m256d_f64[3] = 0.0;
            *(uint128 *)vector_8.m256d_f64 = 0u;
            vector_8.m256d_f64[2] = 0.0;
            vector_8.m256d_f64[3] = 0.0;
            *(uint128 *)vector_9.m256d_f64 = 0u;
            vector_9.m256d_f64[2] = 0.0;
            vector_9.m256d_f64[3] = 0.0;
            vector_10 = (Vec256)v256_pcmpeqd(vector_4, vector_4);
            vector_11 = (Vec256)v256_pcmpeqd(vector_3, vector_3);
            vector_12 = (Vec256)v256_pcmpeqd(vector_2, vector_2);
            if ((value_34 & 0xF) != 0)
                value_15 = value_34 & 0xF;
            value_11 = value_34 - value_15;
            text_2 = (char *)ptr + 200;
            value_16 = value_11;
            do {
                *(uint64 *)&wide_3 = 0x400000000LL;
                *((uint64 *)&wide_3 + 1) = 0x400000000LL;
                *(uint128 *)vector_13.m256i_i8 = wide_3;
                vector_13.m256i_i64[2] = 0;
                vector_13.m256i_i64[3] = 0;
                vector_14 = v_punpckldq(*(Vec128 *)text_2, *((Vec128 *)text_2 + 1));
                vector_15 = (Vec128)(*(uint128 *)&PUT_DOWN(v_pblendd(v_punpckldq(*((Vec128 *)text_2 - 12), *((Vec128 *)text_2 - 11)),
                                                                     AS(Vec128, v256_permd(vector_13, *((Vec256 *)text_2 - 5))), 12)) &
                                     wide_1);
                vector_16 = v256_psllq(v256_pmovzxdq((Vec128)(*(uint128 *)&PUT_DOWN(v_pblendd(
                                                                  v_punpckldq(*((Vec128 *)text_2 - 8), *((Vec128 *)text_2 - 7)),
                                                                  AS(Vec128, v256_permd(vector_13, *((Vec256 *)text_2 - 3))), 12)) &
                                                              wide_1)),
                                       12);
                vector_17 = v_pblendd(v_punpckldq(*((Vec128 *)text_2 - 4), *((Vec128 *)text_2 - 3)),
                                      AS(Vec128, v256_permd(vector_13, *((Vec256 *)text_2 - 1))), 12);
                vector_18 = AT(Vec256, text_2, 1);
                text_2 += 256;
                value_17 = value_16 == 16;
                value_16 -= 16;
                vector_19 = (Vec256)v256_psllq(v256_pmovzxdq((Vec128)(*(uint128 *)&vector_17 & wide_1)), 12);
                vector_20 =
                    (Vec128)(*(uint128 *)&PUT_DOWN(v_pblendd(vector_14, AS(Vec128, v256_permd(vector_13, vector_18)), 12)) & wide_1);
                vector_21 = (Vec256)v256_psllq(v256_pmovzxdq(vector_15), 12);
                *(uint64 *)&wide_4 = *(uint64 *)&vector_5.m256d_f64[0] ^ 0x8000000000000000LL;
                *((uint64 *)&wide_4 + 1) = *(uint64 *)&vector_5.m256d_f64[1] ^ 0x8000000000000000LL;
                *(uint64 *)&wide_5 = *(uint64 *)&vector_5.m256d_f64[2] ^ 0x8000000000000000LL;
                *((uint64 *)&wide_5 + 1) = *(uint64 *)&vector_5.m256d_f64[3] ^ 0x8000000000000000LL;
                *(uint128 *)vector_22.m256i_i8 = wide_4;
                *(uint128 *)&vector_22.m256i_u64[2] = wide_5;
                *(uint64 *)&wide_6 = *(uint64 *)&vector_21.m256d_f64[0] | 0x8000000000000000LL;
                *((uint64 *)&wide_6 + 1) = *(uint64 *)&vector_21.m256d_f64[1] | 0x8000000000000000LL;
                *(uint64 *)&wide_7 = *(uint64 *)&vector_21.m256d_f64[2] | 0x8000000000000000LL;
                *((uint64 *)&wide_7 + 1) = *(uint64 *)&vector_21.m256d_f64[3] | 0x8000000000000000LL;
                *(uint128 *)vector_13.m256i_i8 = wide_6;
                *(uint128 *)&vector_13.m256i_u64[2] = wide_7;
                vector_23 = (Vec256)v256_psllq(v256_pmovzxdq(vector_20), 12);
                vector_5 = v256_blendvpd(vector_5, vector_21, (Vec256)v256_pcmpgtq(vector_22, vector_13));
                *(uint64 *)&wide_8 = *(uint64 *)&vector_6.m256d_f64[0] ^ 0x8000000000000000LL;
                *((uint64 *)&wide_8 + 1) = *(uint64 *)&vector_6.m256d_f64[1] ^ 0x8000000000000000LL;
                *(uint64 *)&wide_9 = *(uint64 *)&vector_6.m256d_f64[2] ^ 0x8000000000000000LL;
                *((uint64 *)&wide_9 + 1) = *(uint64 *)&vector_6.m256d_f64[3] ^ 0x8000000000000000LL;
                *(uint128 *)vector_22.m256i_i8 = wide_8;
                *(uint128 *)&vector_22.m256i_u64[2] = wide_9;
                vector_24 = v256_pcmpgtq(vector_13, vector_22);
                *(uint64 *)&wide_10 = vector_16.m256i_i64[0] | 0x8000000000000000LL;
                *((uint64 *)&wide_10 + 1) = vector_16.m256i_i64[1] | 0x8000000000000000LL;
                *(uint64 *)&wide_11 = vector_16.m256i_i64[2] | 0x8000000000000000LL;
                *((uint64 *)&wide_11 + 1) = vector_16.m256i_i64[3] | 0x8000000000000000LL;
                *(uint128 *)vector_22.m256i_i8 = wide_10;
                *(uint128 *)&vector_22.m256i_u64[2] = wide_11;
                vector_6 = v256_blendvpd(vector_6, vector_21, (Vec256)vector_24);
                *(uint64 *)&wide_12 = *(uint64 *)&vector_10.m256d_f64[0] ^ 0x8000000000000000LL;
                *((uint64 *)&wide_12 + 1) = *(uint64 *)&vector_10.m256d_f64[1] ^ 0x8000000000000000LL;
                *(uint64 *)&wide_13 = *(uint64 *)&vector_10.m256d_f64[2] ^ 0x8000000000000000LL;
                *((uint64 *)&wide_13 + 1) = *(uint64 *)&vector_10.m256d_f64[3] ^ 0x8000000000000000LL;
                *(uint128 *)vector_24.m256i_i8 = wide_12;
                *(uint128 *)&vector_24.m256i_u64[2] = wide_13;
                vector_10 = v256_blendvpd(vector_10, (Vec256)vector_16, (Vec256)v256_pcmpgtq(vector_24, vector_22));
                *(uint64 *)&wide_14 = *(uint64 *)&vector_7.m256d_f64[0] ^ 0x8000000000000000LL;
                *((uint64 *)&wide_14 + 1) = *(uint64 *)&vector_7.m256d_f64[1] ^ 0x8000000000000000LL;
                *(uint64 *)&wide_15 = *(uint64 *)&vector_7.m256d_f64[2] ^ 0x8000000000000000LL;
                *((uint64 *)&wide_15 + 1) = *(uint64 *)&vector_7.m256d_f64[3] ^ 0x8000000000000000LL;
                *(uint128 *)vector_24.m256i_i8 = wide_14;
                *(uint128 *)&vector_24.m256i_u64[2] = wide_15;
                vector_7 = v256_blendvpd(vector_7, (Vec256)vector_16, (Vec256)v256_pcmpgtq(vector_22, vector_24));
                *(uint64 *)&wide_16 = *(uint64 *)&vector_11.m256d_f64[0] ^ 0x8000000000000000LL;
                *((uint64 *)&wide_16 + 1) = *(uint64 *)&vector_11.m256d_f64[1] ^ 0x8000000000000000LL;
                *(uint64 *)&wide_17 = *(uint64 *)&vector_11.m256d_f64[2] ^ 0x8000000000000000LL;
                *((uint64 *)&wide_17 + 1) = *(uint64 *)&vector_11.m256d_f64[3] ^ 0x8000000000000000LL;
                *(uint128 *)vector_24.m256i_i8 = wide_16;
                *(uint128 *)&vector_24.m256i_u64[2] = wide_17;
                *(uint64 *)&wide_18 = *(uint64 *)&vector_19.m256d_f64[0] | 0x8000000000000000LL;
                *((uint64 *)&wide_18 + 1) = *(uint64 *)&vector_19.m256d_f64[1] | 0x8000000000000000LL;
                *(uint64 *)&wide_19 = *(uint64 *)&vector_19.m256d_f64[2] | 0x8000000000000000LL;
                *((uint64 *)&wide_19 + 1) = *(uint64 *)&vector_19.m256d_f64[3] | 0x8000000000000000LL;
                *(uint128 *)vector_16.m256i_i8 = wide_18;
                *(uint128 *)&vector_16.m256i_u64[2] = wide_19;
                vector_11 = v256_blendvpd(vector_11, vector_19, (Vec256)v256_pcmpgtq(vector_24, vector_16));
                *(uint64 *)&wide_20 = *(uint64 *)&vector_8.m256d_f64[0] ^ 0x8000000000000000LL;
                *((uint64 *)&wide_20 + 1) = *(uint64 *)&vector_8.m256d_f64[1] ^ 0x8000000000000000LL;
                *(uint64 *)&wide_21 = *(uint64 *)&vector_8.m256d_f64[2] ^ 0x8000000000000000LL;
                *((uint64 *)&wide_21 + 1) = *(uint64 *)&vector_8.m256d_f64[3] ^ 0x8000000000000000LL;
                *(uint128 *)vector_24.m256i_i8 = wide_20;
                *(uint128 *)&vector_24.m256i_u64[2] = wide_21;
                vector_25 = v256_pcmpgtq(vector_16, vector_24);
                *(uint64 *)&wide_22 = *(uint64 *)&vector_23.m256d_f64[0] | 0x8000000000000000LL;
                *((uint64 *)&wide_22 + 1) = *(uint64 *)&vector_23.m256d_f64[1] | 0x8000000000000000LL;
                *(uint64 *)&wide_23 = *(uint64 *)&vector_23.m256d_f64[2] | 0x8000000000000000LL;
                *((uint64 *)&wide_23 + 1) = *(uint64 *)&vector_23.m256d_f64[3] | 0x8000000000000000LL;
                *(uint128 *)vector_16.m256i_i8 = wide_22;
                *(uint128 *)&vector_16.m256i_u64[2] = wide_23;
                vector_8 = v256_blendvpd(vector_8, vector_19, (Vec256)vector_25);
                *(uint64 *)&wide_24 = *(uint64 *)&vector_12.m256d_f64[0] ^ 0x8000000000000000LL;
                *((uint64 *)&wide_24 + 1) = *(uint64 *)&vector_12.m256d_f64[1] ^ 0x8000000000000000LL;
                *(uint64 *)&wide_25 = *(uint64 *)&vector_12.m256d_f64[2] ^ 0x8000000000000000LL;
                *((uint64 *)&wide_25 + 1) = *(uint64 *)&vector_12.m256d_f64[3] ^ 0x8000000000000000LL;
                *(uint128 *)vector_25.m256i_i8 = wide_24;
                *(uint128 *)&vector_25.m256i_u64[2] = wide_25;
                vector_12 = v256_blendvpd(vector_12, vector_23, (Vec256)v256_pcmpgtq(vector_25, vector_16));
                *(uint64 *)&wide_26 = *(uint64 *)&vector_9.m256d_f64[0] ^ 0x8000000000000000LL;
                *((uint64 *)&wide_26 + 1) = *(uint64 *)&vector_9.m256d_f64[1] ^ 0x8000000000000000LL;
                *(uint64 *)&wide_27 = *(uint64 *)&vector_9.m256d_f64[2] ^ 0x8000000000000000LL;
                *((uint64 *)&wide_27 + 1) = *(uint64 *)&vector_9.m256d_f64[3] ^ 0x8000000000000000LL;
                *(uint128 *)vector_25.m256i_i8 = wide_26;
                *(uint128 *)&vector_25.m256i_u64[2] = wide_27;
                vector_9 = v256_blendvpd(vector_9, vector_23, (Vec256)v256_pcmpgtq(vector_16, vector_25));
            } while (!value_17);
            *(uint64 *)&wide_28 = *(uint64 *)&vector_7.m256d_f64[0] ^ 0x8000000000000000LL;
            *((uint64 *)&wide_28 + 1) = *(uint64 *)&vector_7.m256d_f64[1] ^ 0x8000000000000000LL;
            *(uint64 *)&wide_29 = *(uint64 *)&vector_7.m256d_f64[2] ^ 0x8000000000000000LL;
            *((uint64 *)&wide_29 + 1) = *(uint64 *)&vector_7.m256d_f64[3] ^ 0x8000000000000000LL;
            *(uint128 *)vector_26.m256i_i8 = wide_28;
            *(uint128 *)&vector_26.m256i_u64[2] = wide_29;
            *(uint64 *)&wide_30 = *(uint64 *)&vector_6.m256d_f64[0] ^ 0x8000000000000000LL;
            *((uint64 *)&wide_30 + 1) = *(uint64 *)&vector_6.m256d_f64[1] ^ 0x8000000000000000LL;
            *(uint64 *)&wide_31 = *(uint64 *)&vector_6.m256d_f64[2] ^ 0x8000000000000000LL;
            *((uint64 *)&wide_31 + 1) = *(uint64 *)&vector_6.m256d_f64[3] ^ 0x8000000000000000LL;
            *(uint128 *)vector_27.m256i_i8 = wide_30;
            *(uint128 *)&vector_27.m256i_u64[2] = wide_31;
            vector_28 = v256_pcmpgtq(vector_27, vector_26);
            *(uint64 *)&wide_32 = *(uint64 *)&vector_8.m256d_f64[0] ^ 0x8000000000000000LL;
            *((uint64 *)&wide_32 + 1) = *(uint64 *)&vector_8.m256d_f64[1] ^ 0x8000000000000000LL;
            *(uint64 *)&wide_33 = *(uint64 *)&vector_8.m256d_f64[2] ^ 0x8000000000000000LL;
            *((uint64 *)&wide_33 + 1) = *(uint64 *)&vector_8.m256d_f64[3] ^ 0x8000000000000000LL;
            *(uint128 *)vector_27.m256i_i8 = wide_32;
            *(uint128 *)&vector_27.m256i_u64[2] = wide_33;
            vector_29 = v256_blendvpd(vector_7, vector_6, (Vec256)vector_28);
            *(uint64 *)&wide_34 = *(uint64 *)&vector_29.m256d_f64[0] ^ 0x8000000000000000LL;
            *((uint64 *)&wide_34 + 1) = *(uint64 *)&vector_29.m256d_f64[1] ^ 0x8000000000000000LL;
            *(uint64 *)&wide_35 = *(uint64 *)&vector_29.m256d_f64[2] ^ 0x8000000000000000LL;
            *((uint64 *)&wide_35 + 1) = *(uint64 *)&vector_29.m256d_f64[3] ^ 0x8000000000000000LL;
            *(uint128 *)vector_28.m256i_i8 = wide_34;
            *(uint128 *)&vector_28.m256i_u64[2] = wide_35;
            vector_30 = v256_blendvpd(vector_8, vector_29, (Vec256)v256_pcmpgtq(vector_28, vector_27));
            *(uint64 *)&wide_36 = *(uint64 *)&vector_9.m256d_f64[0] ^ 0x8000000000000000LL;
            *((uint64 *)&wide_36 + 1) = *(uint64 *)&vector_9.m256d_f64[1] ^ 0x8000000000000000LL;
            *(uint64 *)&wide_37 = *(uint64 *)&vector_9.m256d_f64[2] ^ 0x8000000000000000LL;
            *((uint64 *)&wide_37 + 1) = *(uint64 *)&vector_9.m256d_f64[3] ^ 0x8000000000000000LL;
            *(uint128 *)vector_28.m256i_i8 = wide_36;
            *(uint128 *)&vector_28.m256i_u64[2] = wide_37;
            *(uint64 *)&wide_38 = *(uint64 *)&vector_30.m256d_f64[0] ^ 0x8000000000000000LL;
            *((uint64 *)&wide_38 + 1) = *(uint64 *)&vector_30.m256d_f64[1] ^ 0x8000000000000000LL;
            *(uint64 *)&wide_39 = *(uint64 *)&vector_30.m256d_f64[2] ^ 0x8000000000000000LL;
            *((uint64 *)&wide_39 + 1) = *(uint64 *)&vector_30.m256d_f64[3] ^ 0x8000000000000000LL;
            *(uint128 *)vector_31.m256i_i8 = wide_38;
            *(uint128 *)&vector_31.m256i_u64[2] = wide_39;
            vector_32 = (Vec256)v256_blendvpd(vector_9, vector_30, (Vec256)v256_pcmpgtq(vector_31, vector_28));
            vector_33 = (Vec128)v_blendvpd(*(Vec128 *)&vector_32.m256i_u64[2], *(Vec128 *)vector_32.m256i_i8,
                                           (Vec128)v_pcmpgtq((Vec128)(*(uint128 *)vector_32.m256i_i8 ^ wide_2),
                                                             (Vec128)(*(uint128 *)&vector_32.m256i_u64[2] ^ wide_2)));
            vector_34 = (Vec128)v_shufps(vector_33, vector_33, 238);
            *(uint64 *)&wide_40 = *(uint64 *)&vector_10.m256d_f64[0] ^ 0x8000000000000000LL;
            *((uint64 *)&wide_40 + 1) = *(uint64 *)&vector_10.m256d_f64[1] ^ 0x8000000000000000LL;
            *(uint64 *)&wide_41 = *(uint64 *)&vector_10.m256d_f64[2] ^ 0x8000000000000000LL;
            *((uint64 *)&wide_41 + 1) = *(uint64 *)&vector_10.m256d_f64[3] ^ 0x8000000000000000LL;
            *(uint128 *)vector_35.m256i_i8 = wide_40;
            *(uint128 *)&vector_35.m256i_u64[2] = wide_41;
            value_12 = *(uint128 *)&PUT_DOWN(
                v_blendvpd(vector_34, (Vec128)vector_33,
                           (Vec128)v_pcmpgtq((Vec128)(*(uint128 *)&vector_33 ^ wide_2), (Vec128)(*(uint128 *)&vector_34 ^ wide_2))));
            *(uint64 *)&wide_42 = *(uint64 *)&vector_5.m256d_f64[0] ^ 0x8000000000000000LL;
            *((uint64 *)&wide_42 + 1) = *(uint64 *)&vector_5.m256d_f64[1] ^ 0x8000000000000000LL;
            *(uint64 *)&wide_43 = *(uint64 *)&vector_5.m256d_f64[2] ^ 0x8000000000000000LL;
            *((uint64 *)&wide_43 + 1) = *(uint64 *)&vector_5.m256d_f64[3] ^ 0x8000000000000000LL;
            *(uint128 *)vector_32.m256i_i8 = wide_42;
            *(uint128 *)&vector_32.m256i_u64[2] = wide_43;
            vector_36 = v256_blendvpd(vector_10, vector_5, (Vec256)v256_pcmpgtq(vector_35, vector_32));
            *(uint64 *)&wide_44 = *(uint64 *)&vector_11.m256d_f64[0] ^ 0x8000000000000000LL;
            *((uint64 *)&wide_44 + 1) = *(uint64 *)&vector_11.m256d_f64[1] ^ 0x8000000000000000LL;
            *(uint64 *)&wide_45 = *(uint64 *)&vector_11.m256d_f64[2] ^ 0x8000000000000000LL;
            *((uint64 *)&wide_45 + 1) = *(uint64 *)&vector_11.m256d_f64[3] ^ 0x8000000000000000LL;
            *(uint128 *)vector_32.m256i_i8 = wide_44;
            *(uint128 *)&vector_32.m256i_u64[2] = wide_45;
            *(uint64 *)&wide_46 = *(uint64 *)&vector_36.m256d_f64[0] ^ 0x8000000000000000LL;
            *((uint64 *)&wide_46 + 1) = *(uint64 *)&vector_36.m256d_f64[1] ^ 0x8000000000000000LL;
            *(uint64 *)&wide_47 = *(uint64 *)&vector_36.m256d_f64[2] ^ 0x8000000000000000LL;
            *((uint64 *)&wide_47 + 1) = *(uint64 *)&vector_36.m256d_f64[3] ^ 0x8000000000000000LL;
            *(uint128 *)vector_37.m256i_i8 = wide_46;
            *(uint128 *)&vector_37.m256i_u64[2] = wide_47;
            vector_38 = v256_blendvpd(vector_11, vector_36, (Vec256)v256_pcmpgtq(vector_32, vector_37));
            *(uint64 *)&wide_48 = *(uint64 *)&vector_12.m256d_f64[0] ^ 0x8000000000000000LL;
            *((uint64 *)&wide_48 + 1) = *(uint64 *)&vector_12.m256d_f64[1] ^ 0x8000000000000000LL;
            *(uint64 *)&wide_49 = *(uint64 *)&vector_12.m256d_f64[2] ^ 0x8000000000000000LL;
            *((uint64 *)&wide_49 + 1) = *(uint64 *)&vector_12.m256d_f64[3] ^ 0x8000000000000000LL;
            *(uint128 *)vector_37.m256i_i8 = wide_48;
            *(uint128 *)&vector_37.m256i_u64[2] = wide_49;
            *(uint64 *)&wide_50 = *(uint64 *)&vector_38.m256d_f64[0] ^ 0x8000000000000000LL;
            *((uint64 *)&wide_50 + 1) = *(uint64 *)&vector_38.m256d_f64[1] ^ 0x8000000000000000LL;
            *(uint64 *)&wide_51 = *(uint64 *)&vector_38.m256d_f64[2] ^ 0x8000000000000000LL;
            *((uint64 *)&wide_51 + 1) = *(uint64 *)&vector_38.m256d_f64[3] ^ 0x8000000000000000LL;
            *(uint128 *)vector_39.m256i_i8 = wide_50;
            *(uint128 *)&vector_39.m256i_u64[2] = wide_51;
            vector_40 = v256_blendvpd(vector_12, vector_38, (Vec256)v256_pcmpgtq(vector_37, vector_39));
            *(Vec128 *)vector_40.m256d_f64 = v_blendvpd(*(Vec128 *)&vector_40.m256d_f64[2], *(Vec128 *)vector_40.m256d_f64,
                                                        (Vec128)v_pcmpgtq((Vec128)(*(uint128 *)&vector_40.m256d_f64[2] ^ wide_2),
                                                                          (Vec128)(*(uint128 *)vector_40.m256d_f64 ^ wide_2)));
            vector_41 = (Vec128)v_shufps(*(Vec128 *)vector_40.m256d_f64, *(Vec128 *)vector_40.m256d_f64, 238);
            value_10 = *(uint128 *)&PUT_DOWN(v_blendvpd(
                vector_41, *(Vec128 *)vector_40.m256d_f64,
                (Vec128)v_pcmpgtq((Vec128)(*(uint128 *)&vector_41 ^ wide_2), (Vec128)(*(uint128 *)vector_40.m256d_f64 ^ wide_2))));
        } else {
            value_10 = -1;
            value_11 = 0;
            value_12 = 0;
        }
        value_13 = value_37;
        value_18 = value_34 - value_11;
        pointer_1 = (char *)ptr + 16 * value_11 + 8;
        do {
            value_14 = (uint64)(*pointer_1 & 0x1FFFFF) << 12;
            if (value_14 < value_10)
                value_10 = (uint64)(*pointer_1 & 0x1FFFFF) << 12;
            if (value_14 <= value_12)
                value_14 = value_12;
            pointer_1 += 4;
            --value_18;
            value_12 = value_14;
        } while (value_18);
    } else {
        value_13 = value_37;
        value_10 = -1;
        value_14 = 0;
    }
    value_19 = 0;
    if (!value_10)
        value_19 = (value_13 + 4095) & 0xFFFFFFFFFFFFF000LL;
    if (value_10 != 0 && value_10 < value_13 || value_19 + value_14 >= value_36) {
        free(ptr);
        *(uint32 *)arg_1 = value_9;
        AT(uint32, arg_1, 4) = 0;
        AT(uint64, arg_1, 8) = value_13;
        AT(uint64, arg_1, 16) = value_19;
        text = "its offsets do not add up";
        goto LABEL_12;
    }
    value_37 = value_19;
    value_20 = (uint32)(value_35 >> 12);
    value_35 >>= 12;
    text_3 = (char *)calloc(1u, value_20);
    if (!text_3) {
        free(ptr);
        value_31 = value_37;
        *(uint32 *)arg_1 = value_9;
        AT(uint32, arg_1, 4) = 0;
        AT(uint64, arg_1, 8) = value_13;
        AT(uint64, arg_1, 16) = value_31;
        text = "out of memory";
        goto LABEL_12;
    }
    text_4 = (char *)ptr;
    text_1 = text_3;
    if (value_9) {
        value_21 = 0;
        value_22 = 3591;
        text_5 = &text_3[value_37 >> 12];
        do {
            value_25 = *(uint32 *)&text_4[value_21 + 4];
            if ((value_25 & 0xF000000) != 0) {
                value_23 = 0;
            } else {
                value_26 = (value_25 >> 3) & 0x7F;
                if ((uint32)(value_26 - 70) >= 0xC || (value_23 = 2, !_bittest(&value_22, value_26 - 70)))
                    value_23 = (uint32)(value_26 - 73) < 6 || (uint32)(value_26 - 82) < 3 || (uint32)(value_26 - 94) < 6;
            }
            value_24 = *(uint32 *)&text_4[value_21 + 8];
            value_21 += 16;
            text_5[value_24 & 0x1FFFFF] = value_23 | 0x80;
        } while (value_5 != value_21);
    }
    value_2 = value_36;
    if ((uint32)value_35) {
        value_27 = value_35;
        value_28 = 0;
        value_29 = 0;
        do {
            if (text_1[value_28] < 0)
                value_29 = text_1[value_28] & 0x7F;
            text_1[value_28++] = value_29;
        } while (value_27 != value_28);
    }
    free(text_4);
    value_30 = value_37;
    *(uint32 *)arg_1 = value_9;
    AT(uint32, arg_1, 4) = 0;
    AT(uint64, arg_1, 8) = value_13;
    AT(uint64, arg_1, 16) = value_30;
    text = 0;
LABEL_15:
    AT(uint64, arg_1, 24) = value_2;
    AT(uint64, arg_1, 32) = text_1;
    AT(uint64, arg_1, 40) = text;
    return arg_1;
}

// Careful: this C does not know where the original gets ymm4 from; the ELF uses the exact code.
uint32 *store_front(void *pointer_1, int64 arg_1) {
    Vec256 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_8, vector_9, vector_10, vector_14, vector_15, vector_16,
        vector_17, vector_18;
    Vec256 vector_19, vector_21, vector_22, vector_23;
    int64 value_1, value_2, value_6, value_7, value_8, value_9, value_11, value_13, value_14, value_19, value_20;
    uint64 value_3, value_4, value_15, value_16, value_17;
    uint32 value_5;
    Vec256 vector_7, vector_11, vector_12, vector_13;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11;
    int value_10, value_18;
    bool value_12;
    Vec256 vector_20;
    uint32 *result;

    // Never set in the original either: leftovers of the registers.
    memset_zero(vector_1);
    value_1 = *((uint64 *)pointer_1 + 2);
    value_2 = *((uint64 *)pointer_1 + 3) - value_1;
    value_3 = (uint64)(value_2 + 0xFFFF) >> 16;
    value_4 = (8 * (uint32)value_3 + 4127) & 0xFFFFF000;
    *(uint32 *)arg_1 = value_4;
    result = calloc(1u, value_4);
    if (result) {
        value_5 = value_3 + 1;
        *result = 894649426;
        result[1] = value_5;
        *((uint64 *)result + 1) = value_2;
        result[4] = (uint32)value_4 >> 8;
        if (value_5) {
            value_6 = value_4 + value_1;
            value_7 = 0;
            if (value_5 < 8)
                goto LABEL_8;
            if ((uint64)value_5 - 536870913 < 0xFFFFFFFFE0000000LL)
                goto LABEL_8;
            vector_2 = (Vec256)block_dc2e0;
            vector_3 = (Vec256)block_dc100;
            vector_4.m256i_i64[0] = 8;
            vector_4.m256i_i64[1] = 8;
            vector_4.m256i_i64[2] = 8;
            vector_4.m256i_i64[3] = 8;
            value_8 = 0;
            vector_5 = v256_pcmpeqd(vector_1, vector_1);
            value_7 = value_5 & 0x3FFFFFF8;
            value_9 = value_7;
            vector_6.m256i_i64[0] = value_6;
            vector_6.m256i_i64[1] = value_6;
            vector_6.m256i_i64[2] = value_6;
            vector_6.m256i_i64[3] = value_6;
            *(uint64 *)&vector_7.m256d_f64[0] = value_2;
            *(uint64 *)&vector_7.m256d_f64[1] = value_2;
            *(uint64 *)&vector_7.m256d_f64[2] = value_2;
            *(uint64 *)&vector_7.m256d_f64[3] = value_2;
            *(uint64 *)&wide_1 = value_5 | 0x8000000000000000LL;
            *((uint64 *)&wide_1 + 1) = wide_1;
            *(uint64 *)&wide_2 = wide_1;
            *((uint64 *)&wide_2 + 1) = wide_1;
            *(uint128 *)vector_8.m256i_i8 = wide_1;
            *(uint128 *)&vector_8.m256i_u64[2] = wide_2;
            do {
                vector_9 = v256_psubq(vector_2, vector_5);
                vector_10 = v256_psubq(vector_3, vector_5);
                vector_11 = (Vec256)v256_psllq(vector_3, 16);
                vector_12 = (Vec256)v256_psllq(vector_2, 16);
                value_10 = value_8;
                vector_3 = v256_paddq(vector_3, vector_4);
                vector_2 = v256_paddq(vector_2, vector_4);
                value_8 += 64;
                *(uint64 *)&wide_3 = vector_10.m256i_i64[0] ^ 0x8000000000000000LL;
                *((uint64 *)&wide_3 + 1) = vector_10.m256i_i64[1] ^ 0x8000000000000000LL;
                *(uint64 *)&wide_4 = vector_10.m256i_i64[2] ^ 0x8000000000000000LL;
                *((uint64 *)&wide_4 + 1) = vector_10.m256i_i64[3] ^ 0x8000000000000000LL;
                *(uint128 *)vector_10.m256i_i8 = wide_3;
                *(uint128 *)&vector_10.m256i_u64[2] = wide_4;
                *(uint64 *)&wide_5 = vector_9.m256i_i64[0] ^ 0x8000000000000000LL;
                *((uint64 *)&wide_5 + 1) = vector_9.m256i_i64[1] ^ 0x8000000000000000LL;
                *(uint64 *)&wide_6 = vector_9.m256i_i64[2] ^ 0x8000000000000000LL;
                *((uint64 *)&wide_6 + 1) = vector_9.m256i_i64[3] ^ 0x8000000000000000LL;
                *(uint128 *)vector_9.m256i_i8 = wide_5;
                *(uint128 *)&vector_9.m256i_u64[2] = wide_6;
                value_11 = value_10 & 0xFFFFFFC0;
                value_12 = value_9 == 8;
                value_9 -= 8;
                vector_13 = v256_blendvpd(vector_7, vector_12, (Vec256)v256_pcmpgtq(vector_8, vector_9));
                vector_14 = (Vec256)v256_blendvpd(vector_7, vector_11, (Vec256)v256_pcmpgtq(vector_8, vector_10));
                vector_15 = v256_paddq(vector_14, vector_6);
                vector_16 = v256_paddq((Vec256)vector_13, vector_6);
                vector_17 = v256_perm2i128(vector_15, vector_16, 49);
                *(uint128 *)&vector_15.m256i_u64[2] = *(uint128 *)vector_16.m256i_i8;
                vector_18 = v256_perm2f128(vector_14, (Vec256)vector_13, 49);
                wide_7 = *(uint128 *)vector_13.m256d_f64;
                *(uint128 *)vector_13.m256d_f64 = *(uint128 *)vector_14.m256i_i8;
                *(uint128 *)&vector_13.m256d_f64[2] = wide_7;
                vector_19 = v256_pslld((Vec256)v256_shufps((Vec256)vector_13, (Vec256)vector_18, 136), 18);
                vector_20 = v256_shufps((Vec256)v256_psrlq(vector_15, 8), (Vec256)v256_psrlq(vector_17, 8), 136);
                vector_21 = (Vec256)v256_shufps((Vec256)v256_psrlq((Vec256)vector_13, 14), (Vec256)v256_psrlq(vector_18, 14), 136);
                *(uint64 *)&wide_8 = vector_19.m256i_i64[0] & 0xC0000000C0000000LL;
                *((uint64 *)&wide_8 + 1) = vector_19.m256i_i64[1] & 0xC0000000C0000000LL;
                *(uint64 *)&wide_9 = vector_19.m256i_i64[2] & 0xC0000000C0000000LL;
                *((uint64 *)&wide_9 + 1) = vector_19.m256i_i64[3] & 0xC0000000C0000000LL;
                *(uint128 *)vector_19.m256i_i8 = wide_8;
                *(uint128 *)&vector_19.m256i_u64[2] = wide_9;
                *(uint64 *)&wide_10 = wide_8 | *(uint64 *)vector_20.m256_f32;
                *((uint64 *)&wide_10 + 1) = vector_19.m256i_i64[1] | *(uint64 *)&vector_20.m256_f32[2];
                *(uint64 *)&wide_11 = wide_9 | *(uint64 *)&vector_20.m256_f32[4];
                *((uint64 *)&wide_11 + 1) = vector_19.m256i_i64[3] | *(uint64 *)&vector_20.m256_f32[6];
                *(uint128 *)vector_19.m256i_i8 = wide_10;
                *(uint128 *)&vector_19.m256i_u64[2] = wide_11;
                vector_22 = v256_punpckhdq(vector_19, vector_21);
                vector_23 = v256_punpckldq(vector_19, vector_21);
                *(Vec256 *)((char *)result + value_11 + 56) = v256_perm2i128(vector_23, vector_22, 49);
                *(Vec256 *)((char *)result + value_11 + 24) = v256_perm2i128(vector_23, vector_22, 32);
            } while (!value_12);
            if (value_7 != value_5) {
            LABEL_8:
                value_13 = value_7;
                value_14 = 8 * value_7;
                value_15 = value_7 + 1;
                value_16 = value_13 << 16;
                do {
                    value_17 = value_2;
                    if (value_15 < value_5)
                        value_17 = value_16;
                    value_16 += 0x10000LL;
                    value_18 = value_14;
                    value_14 += 8;
                    value_19 = value_18 & 0xFFFFFFF8;
                    *(uint32 *)((char *)result + value_19 + 24) = ((value_6 + value_17) >> 8) | ((uint32)value_17 << 18) & 0xC0000000;
                    *(uint32 *)((char *)result + value_19 + 28) = value_17 >> 14;
                    value_20 = value_15 - value_5 + 1;
                    ++value_15;
                } while (value_20 != 1);
            }
        }
    }
    return result;
}

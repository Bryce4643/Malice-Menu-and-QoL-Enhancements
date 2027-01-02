// ============================================================================
//  Game Files
//  Hands the files of mods to the game when it asks for its own.
//
//  In this file:
//    Game Files                                   14
// ============================================================================

#include "functions.h"

// ============================================================================
//  Game Files
// ============================================================================

extern Vec256 ymmword_6702D8;
extern Vec256 ymmword_6702B8;

int watch(uint32 arg_1, int arg_2) {
    int64 value_1, value_4, value_5, value_7;
    uint32 value_2, value_3;
    bool value_6;
    int result, value_8;
    float amount_1, amount_2, amount_3, amount_4;
    Vec256 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6;
    uint8 src[6316];

    // Never set in the original either: leftovers of the registers.
    value_4 = 0;
    value_5 = 0;
    clock_gettime(4, &vector_1);
    if (g_run[0] != arg_1)
        goto LABEL_10;
    value_1 = 1000LL * *(uint64 *)vector_1.m256_f32 + *(uint64 *)&vector_1.m256_f32[2] / 0xF4240uLL;
    if (!long_670270) {
        run_lives(value_1);
        value_6 = 0;
        goto LABEL_11;
    }
    memset(&vector_6, 0, sizeof(vector_6));
    memset(&vector_5, 0, sizeof(vector_5));
    memset(&vector_4, 0, sizeof(vector_4));
    memset(&vector_3, 0, sizeof(vector_3));
    memset(&vector_2, 0, sizeof(vector_2));
    memset(&vector_1, 0, sizeof(vector_1));
    if ((uint32)mdbg_copyout(arg_1, long_670270, &vector_1, 192)) {
        value_2 = getpid();
        if (g_own_known) {
            value_3 = value_2;
            if (kernel_get_ucred_authid(value_2) != g_own_authid) {
                kernel_set_ucred_authid(value_3, g_own_authid, value_4);
                kernel_set_ucred_caps(value_3, &g_own_caps, value_5);
                value_6 = 0;
                goto LABEL_11;
            }
        }
    LABEL_10:
        value_6 = 0;
        goto LABEL_11;
    }
    if (LOW32(vector_1.m256_f32[6]) < LOW32(ymmword_6702B8.m256_f32[6]) || LOW32(vector_1.m256_f32[5]) < LOW32(ymmword_6702B8.m256_f32[5]))
        goto LABEL_10;
    if (LOW32(vector_1.m256_f32[6]) != LOW32(ymmword_6702B8.m256_f32[6]))
        long_670280 = value_1;
    if (LOW32(vector_2.m256_f32[0]) != LOW32(ymmword_6702D8.m256_f32[0]))
        int_6702b0 = LOW32(vector_2.m256_f32[1]) != LOW32(ymmword_6702D8.m256_f32[1]);
    if (LOW32(vector_2.m256_f32[1]) != LOW32(ymmword_6702D8.m256_f32[1])) {
        if (!long_670298 || (uint64)(value_1 - long_670298) >= 0x1389)
            long_670290 = value_1;
        long_670298 = value_1;
    }
    run_lives(value_1);
    if (int_6702a4 && (uint32)(LOW32(vector_1.m256_f32[6]) - int_6702a0) >= 0x79 && (uint64)(value_1 - long_670288) >= 0x2711) {
        value_8 = 0;
        int_6702a4 = 0;
        say_for(0, "the game goes on after that note: nobody is switched off", 0.0);
        mem_write(arg_1, long_670270 + 8, &value_8, 4u);
    }
    amount_1 = ymmword_6702B8.m256_f32[5];
    amount_2 = vector_1.m256_f32[5];
    amount_3 = vector_1.m256_f32[7];
    value_6 = (uint32)(LOW32(vector_1.m256_f32[2]) - 1) < 2;
    block_6702d8 = vector_2;
    block_6702f8 = vector_3;
    amount_4 = ymmword_6702B8.m256_f32[7];
    block_6702b8 = vector_1;
    block_670318 = vector_4;
    block_670338 = vector_5;
    block_670358 = vector_6;
    if ((LOW32(vector_1.m256_f32[5]) != LOW32(amount_1) || (uint32)(LOW32(vector_1.m256_f32[2]) - 1) <= 1) &&
        !(uint32)mem_read((void *)arg_1, long_670270 + 192, src, 6304)) {
        memcpy(&data_670378, src, 0x18A0u);
    }
    if (LOW32(amount_2) != LOW32(amount_1)) {
        mods_take();
        int_6702ac = 1;
    }
    if (LOW32(amount_3) != LOW32(amount_4))
        watch_costs();
LABEL_11:
    result = arg_2 | value_6;
    if (result) {
        result = print_log(arg_1);
        if (int_6702ac) {
            int_6702ac = 0;
            state_write();
        }
    }
    if (value_6) {
        clock_gettime(4, &vector_1);
        value_7 = 1000LL * *(uint64 *)vector_1.m256_f32;
        LOW32(vector_1.m256_f32[0]) = 3;
        int_6702a4 = LOW32(ymmword_6702B8.m256_f32[2]);
        int_6702a0 = LOW32(ymmword_6702B8.m256_f32[6]);
        long_670288 = value_7 + *(uint64 *)&vector_1.m256_f32[2] / 0xF4240uLL;
        byte_670417 = 0;
        return mem_write(arg_1, long_670270 + 8, &vector_1, 4u);
    }
    return result;
}

extern Vec256 ymmword_6702B8;
extern Vec256 ymmword_670358;

uint32 watch_costs(void) {
    uint32 value_1, value_23, result, value_33;
    uint64 value_2, value_20, value_22, value_32;
    int64 value_3, value_4, current_g_code_count, value_5, value_6, value_7, value_8, value_24, value_27, value_30, value_31;
    int value_9, value_21, value_25, value_26, value_28, value_29;
    char value_10, value_11, value_13, value_16, value_17, value_18;
    bool value_12;
    uint8 value_14, value_15, value_19;
    char *text_1;
    char *text_2;
    int *pointer_1;
    char *current_g_mods;
    char *text;
    uint32 *pointer_2;
    char buffer_1[1408];
    uint64 s[66];

    memset(s, 0, sizeof(s));
    value_1 = LOW32(ymmword_670358.m256_f32[4]);
    s[0] = "GoodLoader";
    value_2 = (uint32)int_6a0748;
    *(float *)&s[1] = ymmword_670358.m256_f32[4];
    if (int_6a0748 > 0) {
        value_3 = 664LL * (uint32)int_6a0748;
        value_4 = 0;
        do {
            *(uint32 *)&g_mods[value_4 + 652] = 0;
            value_4 += 664;
        } while (value_3 != value_4);
    }
    value_32 = value_2;
    if (LOW32(ymmword_6702B8.m256_f32[4])) {
        current_g_code_count = (uint32)g_code_count;
        value_5 = 32;
        if (LOW32(ymmword_6702B8.m256_f32[4]) < 0x20)
            value_5 = LOW32(ymmword_6702B8.m256_f32[4]);
        value_6 = 0;
        value_31 = value_5;
        do {
            value_33 = value_1;
            if ((int)current_g_code_count > 0) {
                text_1 = (char *)&data_6b2f31;
                value_8 = 0;
                while (1) {
                    value_9 = 0;
                    value_10 = *((uint8 *)&g_code + 100 * value_8);
                    if (value_10) {
                        text_2 = text_1;
                        pointer_1 = &g_run[48 * value_6 + 108];
                        while (1) {
                            value_11 = value_10;
                            if (value_10 == 92)
                                value_11 = 47;
                            value_12 = (uint8)(value_10 - 65) < 0x1Au;
                            value_13 = *(uint8 *)pointer_1;
                            value_14 = value_10 | 0x20;
                            if (!value_12)
                                value_14 = value_11;
                            value_15 = value_13 - 65;
                            value_16 = value_13 | 0x20;
                            if (value_13 == 92)
                                value_13 = 47;
                            value_12 = value_15 < 0x1Au;
                            value_17 = value_16;
                            if (!value_12)
                                value_17 = value_13;
                            if (value_14 != value_17)
                                break;
                            value_10 = *text_2;
                            pointer_1 = (int *)((char *)pointer_1 + 1);
                            ++text_2;
                            if (!value_10)
                                goto LABEL_27;
                        }
                        value_9 = value_14;
                    } else {
                        pointer_1 = &g_run[48 * value_6 + 108];
                    }
                LABEL_27:
                    value_18 = *(uint8 *)pointer_1;
                    if (*(uint8 *)pointer_1 == 92)
                        value_18 = 47;
                    value_19 = *(uint8 *)pointer_1 | 0x20;
                    if ((uint8)(*(uint8 *)pointer_1 - 65) >= 0x1Au)
                        value_19 = value_18;
                    if (value_9 == value_19)
                        break;
                    ++value_8;
                    text_1 += 100;
                    if (value_8 == current_g_code_count)
                        goto LABEL_9;
                }
                value_7 = 664LL * *((int *)&g_code + 25 * value_8 + 24);
                *(uint32 *)&g_mods[value_7 + 652] += g_run[value_6 + 32];
            }
        LABEL_9:
            value_1 = g_run[value_6++ + 32] + value_33;
        } while (value_6 != value_31);
    }
    value_20 = value_32;
    value_21 = 1;
    if ((int)value_32 > 0) {
        value_22 = 1;
        current_g_mods = g_mods;
        do {
            value_23 = *((uint32 *)current_g_mods + 163);
            if (value_23 >= 0x32) {
                value_24 = value_21++;
                value_24 *= 16;
                *(uint64 *)((char *)s + value_24) = current_g_mods;
                *(uint32 *)((char *)&s[1] + value_24) = value_23;
            }
            if (value_22 >= value_20)
                break;
            current_g_mods += 664;
            ++value_22;
        } while (value_21 < 33);
    }
    int_6702ac = 1;
    int_6a0768 = 1;
    if (value_1 >= 0x1388)
        goto LABEL_44;
    result = watch_costs_told - value_1;
    if (watch_costs_told < value_1)
        result = value_1 - watch_costs_told;
    if (result >= 0x7D0) {
    LABEL_44:
        watch_costs_told = value_1;
        value_25 = snprintf(buffer_1, 0x578u, "mods: %u.%u ms a frame:", value_1 / 0x3E8,
                            value_1 / 0x64 - 10 * ((429496730 * (value_1 / 0x64uLL)) >> 32));
        if (value_21) {
            value_26 = value_21;
            do {
                value_28 = 0;
                if (value_21 >= 2) {
                    value_29 = 0;
                    value_30 = 1;
                    pointer_2 = &s[3];
                    do {
                        value_28 = value_30;
                        if (*pointer_2 <= LOW32(s[2 * value_29 + 1]))
                            value_28 = value_29;
                        ++value_30;
                        pointer_2 += 4;
                        value_29 = value_28;
                    } while (value_21 != value_30);
                }
                if (value_25 < 1400) {
                    value_27 = value_28;
                    text = ",";
                    if (value_26 == value_21)
                        text = (char *)&data_d2228;
                    value_25 +=
                        snprintf(&buffer_1[value_25], 1400LL - value_25, "%s %s %u.%u", text, (char *)s[2 * value_28],
                                 LOW32(s[2 * value_28 + 1]) / 0x3E8,
                                 LOW32(s[2 * value_28 + 1]) / 0x64 - 10 * ((429496730 * (LOW32(s[2 * value_28 + 1]) / 0x64uLL)) >> 32));
                } else {
                    value_27 = value_28;
                }
                --value_26;
                LOW32(s[2 * value_27 + 1]) = 0;
            } while (value_26);
        }
        if (LOW32(ymmword_670358.m256_f32[5]) >= 0x64 && value_25 < 1400)
            value_25 += snprintf(
                &buffer_1[value_25], 1400LL - value_25, "; %s %u.%u of it", "texts", LOW32(ymmword_670358.m256_f32[5]) / 0x3E8,
                LOW32(ymmword_670358.m256_f32[5]) / 0x64 - 10 * ((429496730 * (LOW32(ymmword_670358.m256_f32[5]) / 0x64uLL)) >> 32));
        if (LOW32(ymmword_670358.m256_f32[6]) >= 0x64 && value_25 <= 1399)
            value_25 += snprintf(
                &buffer_1[value_25], 1400LL - value_25, "; %s %u.%u of it", "memory queries", LOW32(ymmword_670358.m256_f32[6]) / 0x3E8,
                LOW32(ymmword_670358.m256_f32[6]) / 0x64 - 10 * ((429496730 * (LOW32(ymmword_670358.m256_f32[6]) / 0x64uLL)) >> 32));
        if (LOW32(ymmword_670358.m256_f32[7]) >= 0x64 && value_25 <= 1399)
            snprintf(&buffer_1[value_25], 1400LL - value_25, "; %s %u.%u of it", "faults", LOW32(ymmword_670358.m256_f32[7]) / 0x3E8,
                     LOW32(ymmword_670358.m256_f32[7]) / 0x64 - 10 * ((429496730 * (LOW32(ymmword_670358.m256_f32[7]) / 0x64uLL)) >> 32));
        return say_for(0, "%s", buffer_1);
    }
    return result;
}

extern Vec256 ymmword_6702D8;
extern long kqueue();
extern long kevent();

int watch_begin(uint32 arg_1, int64 arg_2, int64 arg_3) {
    uint32 value_1, value_2, value_5, value_6;
    int64 value_3, value_4, value_7, value_8;
    int result;
    int128 wide_1;
    uint64 buffer_1[2];

    // Never set in the original either: leftovers of the registers.
    value_3 = 0;
    value_4 = 0;
    value_7 = 0;
    value_8 = 0;
    if (fd >= 0)
        close(fd);
    memset(&g_run, 0, 0x19B0u);
    if (!arg_2)
        goto LABEL_8;
    if ((uint32)mdbg_copyout(arg_1, arg_2 + 440, &long_670270, 8)) {
        value_1 = getpid();
        if (g_own_known) {
            value_2 = value_1;
            if (kernel_get_ucred_authid(value_1) != g_own_authid) {
                kernel_set_ucred_authid(value_2, g_own_authid, value_3);
                kernel_set_ucred_caps(value_2, &g_own_caps, value_4);
            }
        }
    LABEL_8:
        long_670270 = 0;
        goto LABEL_9;
    }
    if (long_670270) {
        ymmword_6702D8.m256_f32[1] = 0.0;
        if ((uint32)mdbg_copyout(arg_1, long_670270 + 36, (int64)&ymmword_6702D8.m256_f32[1], 4)) {
            value_5 = getpid();
            if (g_own_known) {
                value_6 = value_5;
                if (kernel_get_ucred_authid(value_5) != g_own_authid) {
                    kernel_set_ucred_authid(value_6, g_own_authid, value_7);
                    kernel_set_ucred_caps(value_6, &g_own_caps, value_8);
                }
            }
            ymmword_6702D8.m256_f32[1] = 0.0;
        }
    }
LABEL_9:
    g_run[0] = arg_1;
    long_670280 = arg_3;
    long_670278 = arg_3;
    buffer_1[0] = arg_1;
    buffer_1[1] = 0x800000000001FFFBLL;
    wide_1 = 0u;
    result = kqueue();
    fd = result;
    if (result >= 0) {
        result = kevent((uint32)result, buffer_1, 1, 0, 0, 0);
        if (result) {
            result = close(fd);
            fd = -1;
        }
    }
    return result;
}

int64 patch(int64 arg_1, int64 text, int64 arg_2) {
    int64 value_1;
    char value_2;
    int value_3;

    value_1 = arg_2 - text;
    if ((uint64)(value_1 + 2147483643) >> 32) {
        say("target out of reach\n");
        return 4294967294LL;
    } else {
        value_2 = -23;
        value_3 = value_1 - 5;
        if ((uint32)mem_write(arg_1, text, &value_2, 5u)) {
            say("patch failed\n");
            return 0xFFFFFFFFLL;
        } else {
            return 0;
        }
    }
}

extern Vec256 ymmword_671C80;
extern Vec256 ymmword_671C58;
extern Vec256 ymmword_671C38;

void disk_clear(void) {
    uint64 value_1, value_2;
    void *pointer_1;
    void **pointer_2;

    pointer_1 = *(&g_disk + 2);
    if (*(&g_disk + 2)) {
        value_1 = *((uint32 *)&g_disk + 3);
        if (*((uint32 *)&g_disk + 3)) {
            pointer_2 = (void **)((char *)*(&g_disk + 2) + 24);
            value_2 = 0;
            do {
                free(*(pointer_2 - 3));
                free(*(pointer_2 - 1));
                free(*pointer_2);
                pointer_2[1] = 0;
                ++value_2;
                *(uint128 *)(pointer_2 - 1) = 0u;
                pointer_2 += 5;
            } while (value_2 < value_1);
        }
    }
    free(g_disk);
    free(pointer_1);
    if (*((int *)&g_disk + 6) >= 0)
        close(*((int *)&g_disk + 6));
    if (*((int *)&g_disk + 7) >= 0)
        close(*((int *)&g_disk + 7));
    *(uint128 *)&g_disk = 0u;
    *((uint128 *)&g_disk + 1) = 0u;
    *(uint128 *)&ymmword_671C80.m256_f32[6] = 0u;
    data_671ca8 = 0u;
    data_671c78 = 0u;
    *(uint128 *)&ymmword_671C80.m256_f32[2] = 0u;
    *(uint128 *)ymmword_671C58.m256_f32 = 0u;
    *(uint128 *)&ymmword_671C58.m256_f32[4] = 0u;
    *(uint128 *)ymmword_671C38.m256_f32 = 0u;
    *(uint128 *)&ymmword_671C38.m256_f32[4] = 0u;
    *(&g_disk + 3) = (void *)-1LL;
}

int64 disk_place(uint32 arg_1, int64 arg_2) {
    int64 value_1, value_3, value_8, value_13, value_14, value_15, value_16, value_17;
    bool value_2, value_6, value_19;
    uint32 value_4, value_5, value_7, value_11, value_20;
    int mem_write_2, value_9, disk_layout_2;
    uint64 value_10, value_12, value_18;
    char *text_1;
    int *pointer_1;
    char *text_2;
    char *text_3;
    char *say_owner_2;
    char *text_4;
    char *say_owner_3;
    char *text_5;

    if (*((uint32 *)&g_disk + 3)) {
        value_1 = 0;
        value_20 = 0;
        while (1) {
            if ((*((uint8 *)g_disk + 40 * value_1 + 48) & 1) == 0)
                goto LABEL_4;
            text_1 = (char *)g_disk + 16;
            value_15 = 5 * value_1;
            *((uint64 *)g_disk + 5 * value_1 + 4) = 0;
            if (arg_2) {
                disk_layout_2 = disk_layout((uint32)value_1, disk_place_l);
                value_2 = disk_layout_2 == 0;
                value_19 = disk_layout_2 == 0;
                if (disk_layout_2) {
                    value_18 = 0;
                } else {
                    value_18 = 0;
                    if (int_766634 > 0) {
                        value_3 = 0;
                        text_5 = text_1;
                        value_14 = value_1;
                        value_18 = 0;
                        do {
                            value_16 = value_3;
                            pointer_1 = &disk_place_l[8 * value_3 + 2];
                            value_17 = 8 * value_3;
                            value_4 = 0;
                            value_12 = (arg_2 + (uint32)*pointer_1) & 0xFFFFFFFFFFFFC000LL;
                            while (1) {
                                value_5 = pointer_1[1];
                                value_6 = value_5 <= value_4;
                                value_7 = value_5 - value_4;
                                if (value_6)
                                    break;
                                if (value_7 >= 0x10000)
                                    value_7 = 0x10000;
                                if ((uint32)disk_get(value_1, value_4 + *((uint64 *)pointer_1 + 2), value_7, &data_767260)) {
                                    value_1 = value_14;
                                    value_2 = 0;
                                    goto LABEL_24;
                                }
                                mem_write_2 = mem_write(arg_1, (uint32)*pointer_1 + arg_2 + value_4, &data_767260, value_7);
                                value_1 = value_14;
                                value_3 = value_16;
                                value_4 += value_7;
                                if (mem_write_2) {
                                    value_2 = 0;
                                    goto LABEL_25;
                                }
                            }
                            if (!disk_place_l[value_17 + 8]) {
                                value_2 = 1;
                                goto LABEL_10;
                            }
                            value_8 = (uint32)disk_place_l[value_17 + 4];
                            value_13 = (uint32)*pointer_1;
                            value_9 = -1;
                            if (physical_page(arg_1, value_12)) {
                                value_10 = (value_8 + value_13 + arg_2 + 0x3FFF - value_12) & 0xFFFFFFFFFFFFC000LL;
                                if (!(uint32)mem_make_executable(arg_1, value_12, value_10))
                                    value_9 = -((uint32)page_set_execute(arg_1, value_12, value_10) != 0);
                            }
                            value_2 = value_9 == 0;
                        LABEL_24:
                            value_3 = value_16;
                        LABEL_25:
                            if (disk_place_l[value_17 + 8])
                                value_18 += (uint32)disk_place_l[value_17 + 4];
                        LABEL_10:
                            text_1 = text_5;
                            ++value_3;
                        } while (value_3 < int_766634 && value_2);
                    }
                }
                if (value_2) {
                    text_2 = text_1;
                    *(uint64 *)&text_1[8 * value_15 + 16] = arg_2;
                    value_11 = disk_place_l[0];
                    *(uint32 *)&text_2[40 * value_1 + 24] = disk_place_l[0];
                    text_3 = (char *)g_disk + 40 * *((uint32 *)&g_disk + 3) + *((uint32 *)g_disk + 10 * value_1 + 11) + 16;
                    say_owner_2 = say_owner(text_3);
                    say_for(say_owner_2, "large DLL: %s, %u KB at 0x%llx, %llu KB of it code", text_3, value_11 >> 10, arg_2,
                            value_18 >> 10);
                    if (disk_layout_2)
                        goto LABEL_4;
                    goto LABEL_3;
                }
            } else {
                value_19 = 0;
            }
            text_4 = (char *)g_disk + 40 * *((uint32 *)&g_disk + 3) + *((uint32 *)g_disk + 2 * value_15 + 11) + 16;
            say_owner_3 = say_owner(text_4);
            say_for(say_owner_3, "error: could not put %s into memory", text_4);
            ++value_20;
            if (!value_19)
                goto LABEL_4;
        LABEL_3:
            arg_2 += ((uint32)disk_place_l[0] + 0x3FFFLL) & 0xFFFFFFFFFFFFC000LL;
        LABEL_4:
            if (++value_1 >= (uint64) * ((uint32 *)&g_disk + 3))
                return value_20;
        }
    }
    return 0;
}

int64 disk_layout(int64 arg_1, int64 arg_2) {
    int64 value_1, result, value_12, value_16, value_17, value_18, value_22;
    uint64 value_2, value_7, value_11, value_15;
    int disk_get_2, value_3, value_5, value_14;
    uint32 value_4, value_6, value_8, value_10, value_19, value_20, value_21;
    bool value_9, value_13;
    uint32 *pointer_1;

    LOW32(value_1) = 0x10000;
    value_2 = *((uint64 *)g_disk + 5 * (uint32)arg_1 + 2);
    if (value_2 < 0x10000)
        value_1 = *((uint64 *)g_disk + 5 * (uint32)arg_1 + 2);
    disk_get_2 = disk_get(arg_1, 0, value_1, disk_layout_head);
    result = 0xFFFFFFFFLL;
    if (!disk_get_2 && (uint32)value_1 >= 0x40 && disk_layout_head[0] == 23117) {
        value_3 = int_6d666c;
        if ((uint32)value_1 >= int_6d666c && (uint32)(value_1 - int_6d666c) >= 0x88 &&
            *(uint32 *)((char *)disk_layout_head + (uint32)int_6d666c) == 17744 &&
            *(uint16 *)((char *)&disk_layout_head[2] + (uint32)int_6d666c) == 34404 &&
            *(int16 *)((char *)&disk_layout_head[12] + (uint32)int_6d666c) == 523) {
            value_4 = *(uint16 *)((char *)&disk_layout_head[3] + (uint32)int_6d666c);
            value_5 = *(uint16 *)((char *)&disk_layout_head[10] + (uint32)int_6d666c);
            value_6 = *(uint32 *)((char *)&disk_layout_head[40] + (uint32)int_6d666c);
            value_7 = *(uint32 *)((char *)&disk_layout_head[42] + (uint32)int_6d666c);
            *(uint32 *)arg_2 = value_6;
            if (value_4 <= 0x60) {
                value_8 = value_3 + value_5 + 24;
                value_9 = (uint32)value_1 < value_8;
                value_10 = value_1 - value_8;
                if (!value_9 && value_10 / 0x28 >= value_4 && value_2 >= value_7 && (uint32)value_7 <= value_6) {
                    AT(uint32, arg_2, 16) = value_7;
                    AT(uint32, arg_2, 12) = value_7;
                    AT(uint64, arg_2, 24) = 0;
                    AT(uint32, arg_2, 32) = 0;
                    AT(uint64, arg_2, 4) = 1;
                    if (value_4) {
                        value_11 = value_4;
                        value_12 = value_8;
                        value_13 = 1;
                        value_14 = 1;
                        value_15 = 1;
                        pointer_1 = (uint32 *)((char *)&disk_layout_head[4] + value_12);
                        value_16 = -(int64)value_4;
                        while (1) {
                            value_19 = *pointer_1;
                            value_20 = pointer_1[2];
                            if (*pointer_1 < value_20)
                                value_20 = *pointer_1;
                            if (!value_19)
                                value_20 = pointer_1[2];
                            if (value_19 <= value_20)
                                value_19 = value_20;
                            if (value_19) {
                                value_21 = pointer_1[1];
                                if (value_6 < value_21)
                                    return (uint32)-value_13;
                                if (value_19 > value_6 - value_21)
                                    return (uint32)-value_13;
                                value_22 = pointer_1[3];
                                if (value_20) {
                                    if (value_22 + (uint64)value_20 > value_2)
                                        return (uint32)-value_13;
                                }
                                value_17 = value_14++;
                                value_17 *= 32;
                                AT(uint32, arg_2, 4) = value_14;
                                *(uint32 *)(arg_2 + value_17 + 8) = value_21;
                                *(uint32 *)(arg_2 + value_17 + 12) = value_20;
                                *(uint32 *)(arg_2 + value_17 + 16) = value_19;
                                *(uint64 *)(arg_2 + value_17 + 24) = value_22;
                                *(uint32 *)(arg_2 + value_17 + 32) = (pointer_1[7] >> 29) & 1;
                            }
                            value_18 = value_16 + value_15 + 1;
                            value_13 = value_15++ < value_11;
                            pointer_1 += 10;
                            if (value_18 == 1)
                                return (uint32)-value_13;
                        }
                    }
                    return 0;
                }
            }
        }
    }
    return result;
}

extern Vec256 ymmword_671C38;
extern Vec256 ymmword_671C80;
extern Vec256 ymmword_671C58;

int64 disk_get(uint32 arg_1, uint64 arg_2, int arg_3, int64 arg_4) {
    int64 result, value_1, value_6, value_10, value_11, value_15, value_16, value_19, value_22;
    uint64 value_2, value_4, value_5, value_9, value_12, value_20, value_21, value_23;
    bool value_3;
    uint32 value_7, value_14, value_17, value_18;
    int value_8, value_13, fd;
    char *text_1;
    char **pointer_1;
    int64 *pointer_2;
    uint64 buf[18];

    result = 0xFFFFFFFFLL;
    value_1 = arg_1;
    if (*((uint32 *)&g_disk + 3) <= arg_1)
        goto LABEL_22;
    value_2 = *((uint64 *)g_disk + 5 * arg_1 + 2);
    value_3 = value_2 < arg_2;
    value_4 = value_2 - arg_2;
    if (value_3)
        goto LABEL_22;
    value_5 = (uint32)arg_3;
    if (value_4 < (uint32)arg_3)
        goto LABEL_22;
    value_6 = (int64) * (&g_disk + 2);
    value_7 = arg_1;
    value_23 = arg_2;
    buf[17] = arg_4;
    text_1 = (char *)*((uint64 *)*(&g_disk + 2) + 5 * arg_1);
    if (text_1) {
        value_8 = *((uint32 *)&g_disk + 7);
        fd = arg_3;
        if (*((int *)&g_disk + 7) >= 0 && LOW32(ymmword_671C38.m256_f32[0]) == arg_1)
            goto LABEL_37;
        if (*((int *)&g_disk + 7) >= 0) {
            pointer_1 = (char **)((char *)*(&g_disk + 2) + 40 * arg_1);
            close(*((int *)&g_disk + 7));
            text_1 = *pointer_1;
        }
        *((uint32 *)&g_disk + 7) = -1;
        value_8 = open(text_1, 0);
        *((uint32 *)&g_disk + 7) = value_8;
        LOW32(ymmword_671C38.m256_f32[0]) = arg_1;
        if (value_8 >= 0) {
        LABEL_37:
            if (!fstat(value_8, buf)) {
                value_9 = value_23;
                value_10 = buf[17];
                value_11 = 40LL * arg_1;
                value_12 = *(uint32 *)(value_6 + value_11 + 32);
                result = 0xFFFFFFFFLL;
                if (value_12 + buf[9] == *(uint64 *)((char *)g_disk + value_11 + 16)) {
                    value_13 = fd;
                    pointer_2 = (int64 *)(value_6 + value_11 + 16);
                    value_14 = value_12 - value_23;
                    if (value_12 - value_23 > value_5)
                        value_14 = fd;
                    result = 0;
                    if (value_12 <= value_23)
                        value_14 = 0;
                    value_15 = value_14;
                    if (value_14) {
                        value_16 = *pointer_2;
                        buf[15] = value_6 + value_11 + 16;
                        buf[16] = value_14;
                        memcpy((void *)buf[17], (void *)(value_23 + value_16), value_14);
                        value_15 = buf[16];
                        pointer_2 = (int64 *)buf[15];
                        value_13 = fd;
                        value_10 = buf[17];
                        value_9 = value_23;
                        value_11 = 40LL * arg_1;
                        result = 0;
                    }
                    value_17 = value_13 - value_14;
                    if (value_17)
                        result = view_read(*((int *)&g_disk + 7), pointer_2, value_15 + value_10, value_17,
                                           value_15 + value_9 - *(uint32 *)(value_6 + value_11 + 32));
                }
                goto LABEL_22;
            }
        }
    LABEL_21:
        result = 0xFFFFFFFFLL;
        goto LABEL_22;
    }
    if (fstat(*((int *)&g_disk + 6), buf))
        goto LABEL_21;
    value_19 = buf[17];
    result = 0xFFFFFFFFLL;
    if (buf[9] == *(uint64 *)&ymmword_671C80.m256_f32[2] && buf[5] == *(uint64 *)&ymmword_671C58.m256_f32[4]) {
        value_20 = *(uint64 *)(value_6 + 40LL * arg_1 + 8) + value_23;
        value_21 = 0;
        fd = *((uint32 *)&g_disk + 6);
        value_23 = value_20;
        while (value_5 > value_21) {
            value_22 = pread(fd, (void *)(value_19 + value_21), value_5 - value_21, value_23 + value_21);
            value_19 = buf[17];
            arg_1 = value_7;
            value_21 += value_22;
            if (value_22 <= 0)
                goto LABEL_21;
        }
        result = 0;
    }
LABEL_22:
    if (*((uint32 *)&g_disk + 3) > arg_1 && (*((uint8 *)g_disk + 40 * value_1 + 48) & 4) != 0) {
        if (*((int *)&g_disk + 7) >= 0) {
            value_18 = result;
            close(*((int *)&g_disk + 7));
            result = value_18;
        }
        *((uint32 *)&g_disk + 7) = -1;
    }
    return result;
}

int64 view_read(int arg_1, int64 arg_2, int64 arg_3, uint32 arg_4, int64 arg_5) {
    uint32 value_1, value_6, value_10, value_15, value_25, value_38;
    uint64 value_2, value_3, value_9, value_16, value_22, value_26, value_34;
    int64 value_4, result, value_5, value_7, value_8, value_12, value_13, value_23, value_33, value_35, value_36, n, value_37;
    bool value_11;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11, wide_12;
    int64 value_14, value_24;
    char value_17, value_27, value_39;
    int value_18, value_19, value_20, value_21, value_28, value_29, value_30, value_31, value_32, fd;
    Vec256 buf, src, vector_1, vector_2, vector_3, vector_4, vector_5;
    Vec256 vector_6, vector_7;

    value_1 = arg_4;
    value_2 = arg_4;
    value_3 = 0;
    value_36 = arg_2;
    fd = arg_1;
    while (value_2 > value_3) {
        value_4 = pread(fd, (void *)(arg_3 + value_3), value_2 - value_3, value_3 + arg_5);
        value_3 += value_4;
        if (value_4 <= 0)
            return 0xFFFFFFFFLL;
    }
    value_5 = value_36;
    result = 0;
    if (AT(uint64, value_36, 8) && value_1) {
        value_6 = 0;
        value_38 = value_1;
        value_33 = arg_5;
        value_35 = arg_3;
        do {
            value_8 = value_6;
            value_9 = value_6 + arg_5;
            value_10 = 256 - (uint8)value_9;
            value_11 = value_10 < value_1 - value_6;
            value_7 = value_1 - value_6;
            if (value_11)
                value_7 = value_10;
            if (value_9 >> 12 < AT(uint32, value_5, 20)) {
                value_39 = *(uint8 *)(AT(uint64, value_5, 8) + (value_9 >> 12));
                if (value_39 && (uint32)value_7 == 256) {
                    value_12 = arg_3;
                    n = value_7;
                    value_13 = arg_3 + value_8;
                    value_37 = value_8;
                    wide_1 = *(uint128 *)(arg_3 + value_8 + 224);
                    wide_2 = *(uint128 *)(arg_3 + value_8 + 240);
                    value_14 = value_39 == 1;
                    value_15 = 0;
                    value_16 = 8 * value_14 + 8;
                    value_17 = value_14 + 3;
                    value_18 = 16 * (value_39 != 1) + 16;
                    *(uint128 *)vector_7.m256_f32 = wide_1;
                    *(uint128 *)&vector_7.m256_f32[4] = wide_2;
                    wide_3 = *(uint128 *)(value_12 + value_8 + 208);
                    *(uint128 *)vector_6.m256_f32 = *(uint128 *)(value_12 + value_8 + 192);
                    *(uint128 *)&vector_6.m256_f32[4] = wide_3;
                    wide_4 = *(uint128 *)(value_12 + value_8 + 176);
                    *(uint128 *)vector_5.m256_f32 = *(uint128 *)(value_12 + value_8 + 160);
                    *(uint128 *)&vector_5.m256_f32[4] = wide_4;
                    wide_5 = *(uint128 *)(value_12 + value_8 + 144);
                    *(uint128 *)vector_4.m256_f32 = *(uint128 *)(value_12 + value_8 + 128);
                    *(uint128 *)&vector_4.m256_f32[4] = wide_5;
                    wide_7 = *(uint128 *)(value_12 + value_8 + 16);
                    wide_6 = AT(uint128, value_12, value_8);
                    wide_9 = *(uint128 *)(value_12 + value_8 + 48);
                    wide_8 = *(uint128 *)(value_12 + value_8 + 32);
                    wide_11 = *(uint128 *)(value_12 + value_8 + 80);
                    wide_10 = *(uint128 *)(value_12 + value_8 + 64);
                    wide_12 = *(uint128 *)(value_12 + value_8 + 112);
                    *(uint128 *)vector_3.m256_f32 = *(uint128 *)(value_12 + value_8 + 96);
                    *(uint128 *)&vector_3.m256_f32[4] = wide_12;
                    *(uint128 *)vector_2.m256_f32 = wide_10;
                    *(uint128 *)&vector_2.m256_f32[4] = wide_11;
                    *(uint128 *)vector_1.m256_f32 = wide_8;
                    *(uint128 *)&vector_1.m256_f32[4] = wide_9;
                    *(uint128 *)src.m256_f32 = wide_6;
                    *(uint128 *)&src.m256_f32[4] = wide_7;
                    do {
                        value_20 = (value_15 >> 1) & 1;
                        value_21 = (value_15 >> 3) & 1;
                        if (value_39 == 1) {
                            value_19 = 4 * (value_15 & 1) + 2 * value_21;
                        } else {
                            value_19 = (((value_15 >> 2) & 4) + 2 * value_20) | (16 * value_21);
                            value_20 = value_15 & 1;
                        }
                        memcpy((void *)(value_13 + (value_15 << value_17)),
                               (char *)&src + ((value_20 + (value_19 | (2 * (uint8)value_15) & 8u)) << value_17), value_16);
                        ++value_15;
                    } while (value_18 != value_15);
                    arg_5 = value_33;
                    value_1 = value_38;
                    arg_3 = value_35;
                    value_5 = value_36;
                    LOW32(value_7) = n;
                    LOW32(value_8) = value_37;
                } else if (value_39) {
                    n = value_7;
                    value_22 = 0;
                    value_37 = value_8;
                    value_34 = value_9;
                    while (value_22 <= 0xFF) {
                        value_23 = pread(fd, (char *)&buf + value_22, 256 - value_22, value_9 & 0xFFFFFFFFFFFFFF00LL | value_22);
                        value_22 += value_23;
                        if (value_23 <= 0)
                            return 0xFFFFFFFFLL;
                    }
                    value_24 = value_39 == 1;
                    value_25 = 0;
                    value_26 = 8 * value_24 + 8;
                    value_27 = value_24 + 3;
                    value_28 = 16 * (value_39 != 1) + 16;
                    src = buf;
                    do {
                        value_30 = (value_25 >> 1) & 1;
                        value_31 = (value_25 >> 3) & 1;
                        if (value_39 == 1) {
                            value_29 = 4 * (value_25 & 1) + 2 * value_31;
                        } else {
                            value_29 = (((value_25 >> 2) & 4) + 2 * value_30) | (16 * value_31);
                            value_30 = value_25 & 1;
                        }
                        memcpy((char *)&buf + (value_25 << value_27),
                               (char *)&src + ((value_30 + (value_29 | (2 * (uint8)value_25) & 8u)) << value_27), value_26);
                        ++value_25;
                    } while (value_28 != value_25);
                    LOW32(value_7) = n;
                    arg_3 = value_35;
                    value_32 = value_37;
                    memcpy((void *)(value_35 + value_37), (char *)&buf + (uint8)value_34, (uint32)n);
                    value_1 = value_38;
                    value_5 = value_36;
                    LOW32(value_8) = value_32;
                }
            }
            value_6 = value_8 + value_7;
        } while (value_6 < value_1);
        return 0;
    }
    return result;
}

int64 map_new(uint32 *pointer_1, int64 arg_1, uint64 arg_2, uint64 arg_3) {
    int64 result, import, value_1, import_2, import_3, value_3, value_5, value_6, value_7, text_2;
    int borrow_ask_2, borrow_ask_3, value_2;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5;
    Vec256 vector_1, vector_2;
    uint64 value_4;
    char *text;
    uint32 buffer_1[11];

    *(uint64 *)&wide_2 = arg_2;
    *((uint64 *)&wide_2 + 1) = arg_3;
    result = 0xFFFFFFFFLL;
    value_7 = 0;
    text_2 = 0;
    buffer_1[0] = 0;
    vector_2 = block_dc000;
    wide_1 = 0u;
    memset(&vector_1, 0, sizeof(vector_1));
    if (arg_2) {
        if (AT(uint32, arg_1, 40))
            return map_from_pool(pointer_1, arg_1, arg_2, arg_3);
        import = *(uint64 *)arg_1;
        value_4 = 0;
        wide_4 = 0u;
        if ((uint32)borrow_ask(pointer_1, import, &wide_2, &wide_4, &value_7))
            return 0xFFFFFFFFLL;
        value_1 = value_7;
        if (value_7 == arg_2) {
            import_2 = AT(uint64, arg_1, 32);
            wide_4 = arg_2;
            value_4 = arg_3;
            value_5 = 0;
            value_6 = 0;
            value_3 = 0;
            wide_5 = 0u;
            wide_3 = 0u;
            borrow_ask_2 = borrow_ask(pointer_1, import_2, &wide_4, &wide_3, &value_6);
            return (uint32) - (borrow_ask_2 != 0 || value_6 != arg_2);
        } else {
            import_3 = AT(uint64, arg_1, 8);
            value_4 = 0;
            wide_4 = 0u;
            borrow_ask_3 = borrow_ask(pointer_1, import_3, &wide_1, &wide_4, &text_2);
            value_2 = 0;
            if (!borrow_ask_3) {
                mem_read((void *)*pointer_1, text_2, buffer_1, 4);
                value_2 = buffer_1[0];
            }
            if (AT(uint64, arg_1, 16)) {
                text = ": asking the system's pool";
                if (!AT(uint64, arg_1, 24))
                    text = ", and this firmware has no other pool to ask";
            } else {
                text = ", and this firmware has no other pool to ask";
            }
            say("memory: the game's own budget refuses %llu KB at 0x%llx (0x%llx, error %u)%s\n", arg_3 >> 10, arg_2, value_1, value_2,
                text);
            if (!AT(uint64, arg_1, 16))
                return 0xFFFFFFFFLL;
            result = 0xFFFFFFFFLL;
            if (AT(uint64, arg_1, 24)) {
                AT(uint32, arg_1, 40) = 1;
                return map_from_pool(pointer_1, arg_1, arg_2, arg_3);
            }
        }
    }
    return result;
}

int64 map_from_pool(void *pointer_1, int64 arg_1, int64 arg_2, int64 arg_3) {
    int64 value_1, result, value_2, import, import_2, value_3, value_4, value_5, value_6, value_7;
    int borrow_ask_2, borrow_ask_3;
    Vec256 vector_1;
    int128 wide_1;
    uint64 buffer_1[6];
    char buffer_2[16];
    uint64 buffer_3[6];

    value_1 = *((uint64 *)pointer_1 + 2);
    value_6 = arg_2;
    value_7 = 0;
    buffer_2[15] = 0;
    buffer_1[0] = value_1 + 72;
    buffer_1[1] = arg_3;
    buffer_1[2] = 3;
    buffer_1[3] = 0;
    buffer_1[4] = value_1 + 80;
    buffer_1[5] = 0;
    strcpy(buffer_2, "GoodLoader");
    *(uint32 *)&buffer_2[11] = 0;
    borrow_ask_2 = borrow_ask(pointer_1, AT(uint64, arg_1, 16), buffer_1, &value_6, &value_7);
    result = 0xFFFFFFFFLL;
    if (!borrow_ask_2) {
        if ((uint32)value_7) {
            say("memory: the system's pool refuses %llu KB (0x%x)\n", (uint64)arg_3 >> 10, value_7);
        } else {
            value_2 = value_6;
            if (value_6 == arg_2) {
                import = AT(uint64, arg_1, 32);
                value_3 = arg_2;
                value_4 = 0;
                *(uint64 *)vector_1.m256_f32 = arg_3;
                buffer_3[0] = 0;
                value_5 = 0;
                memset(&vector_1.m256_f32[2], 0, 24);
                wide_1 = 0u;
                borrow_ask_3 = borrow_ask(pointer_1, import, &value_3, &wide_1, buffer_3);
                return (uint32) - (borrow_ask_3 != 0 || buffer_3[0] != arg_2);
            }
            say("memory: the system's pool gave 0x%llx instead of 0x%llx\n", value_6, arg_2);
            value_3 = value_2;
            value_4 = arg_3;
            memset(&vector_1, 0, sizeof(vector_1));
            import_2 = AT(uint64, arg_1, 24);
            if (import_2) {
                value_5 = 0;
                wide_1 = 0u;
                borrow_ask(pointer_1, import_2, &value_3, &wide_1, buffer_3);
            }
        }
        return 0xFFFFFFFFLL;
    }
    return result;
}

int64 serve_map(uint32 arg_1, int arg_2) {
    uint64 value_1, tp_8;
    uint32 value_2, value_3, value_4, pack_map_2;
    int64 current_g_list, value_5, value_6, value_7, tp, value_9, value_10;
    int mem_write_2, value_8;
    int128 wide_1;
    uint32 *mem_map_2;
    void *mem_map_3;
    char *text;
    uint32 buffer_1[11];

    // Never set in the original either: leftovers of the registers.
    value_5 = 0;
    value_6 = 0;
    value_9 = 0;
    wide_1 = 0u;
    clock_gettime(4, &tp);
    value_1 = 1000 * tp + tp_8 / 0xF4240;
    if (!arg_2) {
        value_2 = 0;
        if (value_1 - *((uint64 *)&g_list + 1) < 0x3E8)
            return value_2;
    }
    current_g_list = g_list;
    if (!(uint64)g_list) {
        *(uint64 *)&g_list = 0;
        if ((uint32)mdbg_copyout(arg_1, base_glob + 464, &g_list, 8)) {
            value_3 = getpid();
            value_2 = 0;
            if (!g_own_known)
                return value_2;
            goto LABEL_10;
        }
        current_g_list = g_list;
        if (!(uint64)g_list)
            return 0;
    }
    value_10 = 0;
    if ((uint32)mdbg_copyout(arg_1, current_g_list + 147472, &value_10, 8) ||
        (buffer_1[0] = 0, (uint32)mdbg_copyout(arg_1, g_list + 131084, buffer_1, 4))) {
        value_3 = getpid();
        value_2 = -1;
        if (!g_own_known)
            return value_2;
    LABEL_10:
        value_4 = value_3;
        if (kernel_get_ucred_authid(value_3) != g_own_authid) {
            kernel_set_ucred_authid(value_4, g_own_authid, value_5);
            kernel_set_ucred_caps(value_4, &g_own_caps, value_6);
        }
        return value_2;
    }
    value_2 = 0;
    if ((uint32)value_10 == buffer_1[0] && HIGH32(value_10) | arg_2) {
        pack_map_2 = 0;
        clock_gettime(0, &tp);
        mem_map_2 = mem_map((void *)arg_1, &value_9);
        mem_map_3 = mem_map_2;
        if (mem_map_2) {
            value_7 = value_9;
            pack_map_2 = pack_map(mem_map_2, value_9, 0);
            DWORD2(wide_1) = pack_map_2;
            if (!pack_map_2) {
                pack_map_2 = pack_map(mem_map_3, value_7, 1);
                DWORD2(wide_1) = pack_map_2;
            }
        }
        free(mem_map_3);
        *((uint64 *)&g_list + 1) = value_1;
        *(uint64 *)&wide_1 = 1000 * tp + tp_8 / 0xF4240;
        if (pack_map_2) {
            ++buffer_1[0];
            mem_write_2 = mem_write(arg_1, g_list, &data_777380, 16LL * pack_map_2);
            value_2 = -1;
            if (!mem_write_2 && !(uint32)mem_write(arg_1, g_list + 0x20000, &wide_1, 0xCu))
                return (uint32) - ((uint32)mem_write(arg_1, g_list + 131084, buffer_1, 4u) != 0);
        } else {
            value_8 = long_6d59e8;
            value_2 = 0;
            LOW32(long_6d59e8) = long_6d59e8 + 1;
            if (!value_8) {
                text = "is too long";
                if (!mem_map_3)
                    text = "cannot be read";
                value_2 = 0;
                say("the list of the game's mappings %s: the in-game part has to ask by itself\n", text, 0x431BDE82D7B634DBLL);
            }
        }
    }
    return value_2;
}

int64 serve_reads(int64 arg_1, int64 arg_2) {
    int64 text, value_5, value_6, value_7, value_9;
    uint32 value_1, value_2, value_3, value_4, value_8, value_10;
    int value_11, value_12;
    Vec256 vector_1, vector_2, vector_3, vector_4;
    char *mod;
    char *text_2;
    uint32 buffer_1[7];
    uint32 buffer_2[11];

    // Never set in the original either: leftovers of the registers.
    value_5 = 0;
    value_6 = 0;
    if (arg_2) {
        text = arg_2;
        value_1 = arg_1;
        memset(&vector_4, 0, sizeof(vector_4));
        memset(&vector_3, 0, sizeof(vector_3));
        memset(&vector_2, 0, sizeof(vector_2));
        memset(&vector_1, 0, sizeof(vector_1));
        if (!(uint32)mdbg_copyout(arg_1, arg_2, &vector_1, 128)) {
            value_7 = 7;
            value_3 = 0;
            while (1) {
                if (buffer_1[value_7] == 1) {
                    value_8 = buffer_1[value_7 + 6];
                    if (value_8 > 0x20000 ||
                        (uint32)disk_get(buffer_1[value_7 + 1], *(uint64 *)&buffer_1[value_7 + 2], value_8, &data_797380) ||
                        (uint32)mem_write(value_1, *(uint64 *)&buffer_1[value_7 + 4], &data_797380, (uint32)buffer_1[value_7 + 6])) {
                        value_9 = (uint32)buffer_1[value_7 + 1];
                        value_10 = *((uint32 *)&g_disk + 3);
                        value_12 = 3;
                        buffer_2[0] = 0;
                        if ((uint32)value_9 >= *((uint32 *)&g_disk + 3)) {
                            mod = 0;
                        } else {
                            mod =
                                mod_of_data((char *)g_disk + 40 * *((uint32 *)&g_disk + 3) + *((uint32 *)g_disk + 10 * value_9 + 11) + 16);
                            LOW32(value_9) = buffer_1[value_7 + 1];
                            value_10 = *((uint32 *)&g_disk + 3);
                        }
                        text_2 = "a file that does not exist";
                        if ((uint32)value_9 < value_10)
                            text_2 = (char *)g_disk + 40 * value_10 + *((uint32 *)g_disk + 10 * (uint32)value_9 + 11) + 16;
                        say_for(mod, "disk: cannot deliver %s", text_2);
                    } else {
                        value_11 = buffer_1[value_7 + 6];
                        value_12 = 2;
                        buffer_2[0] = value_11;
                    }
                    if ((uint32)mem_write(value_1, text + 28, buffer_2, 4u) || (uint32)mem_write(value_1, text, &value_12, 4u))
                        return (uint32)-1;
                    ++value_3;
                }
                value_7 += 8;
                text += 32;
                if (value_7 == 39)
                    return value_3;
            }
        }
        value_2 = getpid();
        value_3 = -1;
        if (g_own_known) {
            value_4 = value_2;
            if (kernel_get_ucred_authid(value_2) != g_own_authid) {
                kernel_set_ucred_authid(value_4, g_own_authid, value_5);
                kernel_set_ucred_caps(value_4, &g_own_caps, value_6);
            }
        }
    } else {
        return 0;
    }
    return value_3;
}

int64 pack_map(int64 mem_map_2, int64 arg_1, int arg_2) {
    int64 result, value_1, value_2, value_5;
    uint64 value_3, value_4, value_6;
    uint32 *pointer_1;

    if (!arg_1)
        return 0;
    pointer_1 = (uint32 *)(mem_map_2 + 16);
    result = 0;
    while (1) {
        value_3 = *((uint64 *)pointer_1 - 2);
        if ((value_3 & 0xFFF) != 0)
            goto LABEL_6;
        value_4 = *((uint64 *)pointer_1 - 1);
        if (value_3 >= value_4)
            goto LABEL_6;
        value_5 = *pointer_1 & 0xFFF;
        if (!(uint32)result)
            goto LABEL_4;
        value_2 = 16LL * (uint32)(result - 1);
        value_6 = *(uint64 *)((char *)&data_777380 + value_2 + 8);
        if (value_3 < value_6)
            goto LABEL_6;
        if (!arg_2 || value_6 != value_3 || (*(uint64 *)((uint8 *)&data_777380 + value_2) & 0xFFFLL) != value_5)
            break;
    LABEL_5:
        *(uint64 *)((char *)&data_777380 + value_2 + 8) = value_4;
    LABEL_6:
        pointer_1 += 6;
        if (!--arg_1)
            return result;
    }
    if ((uint32)result != 0x2000) {
    LABEL_4:
        value_1 = (uint32)result;
        result = (uint32)(result + 1);
        value_2 = 16 * value_1;
        *(uint64 *)((char *)&data_777380 + value_2) = value_5 | value_3;
        goto LABEL_5;
    }
    return 0;
}

// ============================================================================
//  Versions
//  Reads firmware, menu and game versions and checks that the game build is
//  the supported one.
//
//  In this file:
//    Version Numbers                              3
//    Game Checks                                  3
//    Built Again For Game 1.003.001               5
// ============================================================================

#include "functions.h"

// ============================================================================
//  Version Numbers
// ============================================================================

// Reads the system software version with a sysctl.
int64 get_firmware_version() {
    uint32 value_1;
    int64 value_2;

    value_2 = 0;
    value_1 = 0;
    if (!do_syscall(649, 2, 8, &value_2) && value_2)
        return AT(uint32, value_2, 20);
    return value_1;
}

// Finds the version marker in the carried menu image and copies the version text out.
int read_menu_version_text(char *text_1) {
    bool value_1;
    int64 value_2, value_5;
    char value_3, value_6;
    int64 value_4;
    int128 wide_1;
    uint128 *pointer_1;
    uint128 *pointer_2;

    pointer_1 = &data_b4d1c0;
    if (&unk_B4D1D1 >= &data_e1bab8)
        goto LABEL_12;
    pointer_2 = &data_b4d1c0;
    while (!v_ptestz((Vec128)(versions_block_ab8d80 ^ *pointer_2), (Vec128)(versions_block_ab8d80 ^ *pointer_2))) {
        value_1 = pointer_2 == (uint128 *)((char *)&data_e1bab8 - 18);
        pointer_2 = (uint128 *)((char *)pointer_2 + 1);
        if (value_1)
            goto LABEL_12;
    }
    value_2 = 16;
    while ((uint8 *)((char *)pointer_2 + value_2) < &data_e1bab8) {
        value_3 = *((uint8 *)pointer_2 + value_2);
        if ((uint8)value_3 < 0x20u)
            break;
        text_1[value_2++ - 16] = value_3;
        if (value_2 == 40) {
            text_1[24] = 0;
            return (int)pointer_1;
        }
    }
    text_1[value_2 - 16] = 0;
    if (value_2 == 16) {
    LABEL_12:
        if (&unk_B4D1DD >= &data_e1bab8) {
        LABEL_16:
            LOW32(pointer_1) = snprintf(text_1, 0x20u, "(build %s)", "Dec 29 2026");
        } else {
            pointer_1 = &unk_B4D1DC;
            value_4 = (uint8 *)(&data_e1bab8) - (uint8 *)(&data_b4d1c0) - 29;
            while (1) {
                wide_1 = versions_block_ab8000 ^ *(uint128 *)((char *)pointer_1 - 28) | versions_block_ab8870 ^ *(pointer_1 - 1);
                if (v_ptestz((Vec128)wide_1, (Vec128)wide_1))
                    break;
                pointer_1 = (uint128 *)((char *)pointer_1 + 1);
                if (!--value_4)
                    goto LABEL_16;
            }
            value_5 = 0;
            while ((uint8 *)((char *)pointer_1 + value_5) < &data_e1bab8) {
                value_6 = *((uint8 *)pointer_1 + value_5);
                if (value_6 == 126 || (uint8)value_6 < 0x20u)
                    break;
                text_1[value_5++] = value_6;
                if (value_5 == 24) {
                    value_5 = 24;
                    break;
                }
            }
            text_1[value_5] = 0;
        }
    }
    return (int)pointer_1;
}

// Reads the game's param.json and extracts its content version.
char *read_game_content_version(const char *text_1, int64 arg_1) {
    uint64 value_2, value_3;
    char *value_1;
    void *pointer_1;
    void *pointer_2;
    char *text_2;
    char *text_3;
    char *text_4;
    void *pointer_3;
    void *pointer_4;
    char *text_5;
    char *text_6;

    value_1 = s;
    *(uint8 *)arg_1 = 0;
    is_game_title_confirmed = 0;
    snprintf(s, 0x60u, "/system_ex/app/%s/sce_sys/param.json", text_1);
    pointer_1 = fopen(s, "rb");
    if (pointer_1) {
        pointer_2 = pointer_1;
        value_2 = fread(haystack, 1u, 0x3FFFu, pointer_1);
        fclose(pointer_2);
        haystack[value_2] = 0;
        is_game_title_confirmed |= strstr(haystack, "Grand Theft Auto VI") != 0;
        text_2 = strstr(haystack, "\"contentVersion\"");
        if (text_2) {
            text_3 = strchr(text_2 + 16, 34);
            if (text_3) {
                text_4 = text_3;
                if (strlen(text_3) >= 0xC && text_4[3] == 46 && text_4[7] == 46 && text_4[11] == 34)
                    goto LABEL_16;
            }
        }
        log_printf("warn: %s: no contentVersion in NN.NNN.NNN form", s);
    }
    snprintf(s, 0x60u, "/user/appmeta/%s/param.json", text_1);
    pointer_3 = fopen(s, "rb");
    if (!pointer_3)
        return 0;
    pointer_4 = pointer_3;
    value_3 = fread(haystack, 1u, 0x3FFFu, pointer_3);
    fclose(pointer_4);
    haystack[value_3] = 0;
    is_game_title_confirmed |= strstr(haystack, "Grand Theft Auto VI") != 0;
    text_5 = strstr(haystack, "\"contentVersion\"");
    if (!text_5 || (text_6 = strchr(text_5 + 16, 34)) == 0 || (text_4 = text_6, strlen(text_6) < 0xC) || text_4[3] != 46 ||
        text_4[7] != 46 || text_4[11] != 34) {
        value_1 = 0;
        log_printf("warn: %s: no contentVersion in NN.NNN.NNN form", s);
        return value_1;
    }
LABEL_16:
    AT(uint16, arg_1, 8) = AT(uint16, text_4, 9);
    *(uint64 *)arg_1 = AT(uint64, text_4, 1);
    AT(uint8, arg_1, 10) = 0;
    return value_1;
}

// ============================================================================
//  Game Checks
// ============================================================================

// Compares regions of the game's memory against known fingerprints of the supported build.
int64 check_game_fingerprint() {
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8;
    uint64 value_1, value_2, value_8, value_12, value_19, value_20;
    int64 value_3, value_4, value_5, value_7, value_9, value_13, value_14, dest, value_21, value_22;
    BOOL value_6;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8;
    int value_10, value_11, value_15, value_16, value_17, value_23, value_24, value_25, value_26, value_27;
    Vec256 vector_9, vector_10, vector_11, vector_12, vector_13, vector_14, s1, vector_15;
    char value_18;
    char *text_1;
    uint8 s2[56];

    clock_gettime(4, &vector_9);
    value_1 = 0;
    value_21 = *(uint64 *)vector_9.m256_f32;
    value_23 = 0;
    value_25 = 0;
    value_27 = 0;
    value_24 = 0;
    value_26 = 0;
    value_20 = *(uint64 *)&vector_9.m256_f32[2] / 0xF4240uLL;
    do {
        memset(&vector_15, 0, sizeof(vector_15));
        memset(&s1, 0, sizeof(s1));
        if (is_game_image_low) {
            value_2 = *((uint32 *)&versions_data_a34400 + 6 * value_1 + 2);
            value_3 = *((uint64 *)&versions_data_a34400 + 3 * value_1) + game_image_base;
            value_22 = *((uint64 *)&versions_data_a34400 + 3 * value_1);
            if ((uint32)read_game_memory((void *)(uint32)pid, value_3, &s1, value_2))
                return 0xFFFFFFFFLL;
        } else {
            value_22 = *((uint64 *)&versions_data_a34400 + 3 * value_1);
            value_4 = value_22 + game_image_base;
            value_2 = *((uint32 *)&versions_data_a34400 + 6 * value_1 + 2);
            pthread_mutex_lock(&mutex);
            LOW32(value_4) = copy_into_own_process(pid, value_4, &s1, value_2);
            pthread_mutex_unlock(&mutex);
            if ((uint32)value_4)
                return 0xFFFFFFFFLL;
        }
        memcpy(&dest, *((void **)&versions_data_a34400 + 3 * value_1 + 2), value_2);
        if (value_1 >= 2)
            dest += game_image_base;
        vector_1 = v_pcmpeqd(vector_1, vector_1);
        value_5 = ((uint32)value_2 == 0) + (uint32)value_2;
        if ((uint32)value_2 >= 4) {
            if ((uint32)value_2 < 0x20) {
                value_6 = 1;
                value_7 = 0;
            LABEL_18:
                value_9 = value_7;
                LOW8(value_6) = !value_6;
                value_7 = (uint32)value_5 & 0xFFFFFFFC;
                vector_6 = v_pbroadcastb((Vec128)value_6);
                do {
                    vector_7 = (Vec128) * (uint32 *)((char *)s1.m256_f32 + value_9);
                    value_9 += 4;
                    vector_8 = (Vec128)(*(uint128 *)&vector_6 |
                                        *(uint128 *)&PUT_DOWN(v_pmovsxbd(
                                            (Vec128)(*(uint128 *)&vector_1 ^ *(uint128 *)&PUT_DOWN(v_pcmpeqb((Vec128)0LL, vector_7))))));
                    vector_6 = vector_8;
                } while (value_7 != value_9);
                value_6 = v_ptestz(vector_8, (Vec128)versions_block_ab7070) != 0;
                if ((uint32)value_7 == (uint32)value_5)
                    goto LABEL_24;
                goto LABEL_21;
            }
            wide_1 = 0u;
            value_8 = 0;
            wide_2 = 0u;
            wide_3 = 0u;
            wide_4 = 0u;
            value_7 = (uint32)value_5 & 0xFFFFFFE0;
            do {
                vector_2 = (Vec128) * (uint64 *)&s1.m256_f32[value_8 / 4];
                vector_3 = (Vec128) * (uint64 *)&s1.m256_f32[value_8 / 4 + 2];
                vector_4 = (Vec128) * (uint64 *)&s1.m256_f32[value_8 / 4 + 4];
                vector_5 = (Vec128) * (uint64 *)&s1.m256_f32[value_8 / 4 + 6];
                value_8 += 32LL;
                wide_5 = wide_1 | *(uint128 *)&PUT_DOWN(v_pmovsxbw(
                                      (Vec128)(*(uint128 *)&vector_1 ^ *(uint128 *)&PUT_DOWN(v_pcmpeqb((Vec128)0LL, vector_2)))));
                wide_1 = wide_5;
                wide_6 = wide_2 | *(uint128 *)&PUT_DOWN(v_pmovsxbw(
                                      (Vec128)(*(uint128 *)&vector_1 ^ *(uint128 *)&PUT_DOWN(v_pcmpeqb((Vec128)0LL, vector_3)))));
                wide_2 = wide_6;
                wide_7 = wide_3 | *(uint128 *)&PUT_DOWN(v_pmovsxbw(
                                      (Vec128)(*(uint128 *)&vector_1 ^ *(uint128 *)&PUT_DOWN(v_pcmpeqb((Vec128)0LL, vector_4)))));
                wide_3 = wide_7;
                wide_8 = wide_4 | *(uint128 *)&PUT_DOWN(v_pmovsxbw(
                                      (Vec128)(*(uint128 *)&vector_1 ^ *(uint128 *)&PUT_DOWN(v_pcmpeqb((Vec128)0LL, vector_5)))));
                wide_4 = wide_8;
            } while (value_7 != value_8);
            value_6 = (mm_movemask_epi8(v_psllw((Vec128)(wide_8 | wide_7 | wide_6 | wide_5), 15)) & 0xAAAA) == 0;
            if ((uint32)value_7 == (uint32)value_5)
                goto LABEL_24;
            if (((((uint32)value_2 == 0) + (uint8)value_2) & 0x1C) != 0)
                goto LABEL_18;
        } else {
            value_6 = 1;
            value_7 = 0;
        }
        do {
        LABEL_21:
            if (*((uint8 *)s1.m256_f32 + value_7))
                value_6 = 0;
            ++value_7;
        } while (value_5 != value_7);
    LABEL_24:
        if (value_6) {
            value_23 = 1;
            value_24 += value_1 < 2;
        } else {
            value_10 = value_26;
            value_11 = value_27;
            if (value_1 >= 2)
                value_11 = 1;
            else
                value_10 = 1;
            value_26 = value_10;
            value_27 = value_11;
            if (value_1 == 1 && LOW8(s1.m256_f32[0]) == 0xE9 && !memcmp(&s1.m256_f32[2], s2, (uint32)(value_2 - 8)) &&
                (value_12 = game_image_base + *(int *)((char *)s1.m256_f32 + 1) + 117948885, value_12 >= game_image_base + 247234560)) {
                log_printf("PLAYER_PED_ID starts with a jump to 0x%lx: another loader (GoodLoader) is in the game, both work", value_12);
            } else if (memcmp(&s1, &dest, value_2)) {
                value_19 = value_1;
                text_1 = (char *)&vector_9;
                value_18 = 0;
                value_13 = ((uint32)value_2 == 0) + (uint32)value_2;
                memset(&vector_14, 0, sizeof(vector_14));
                memset(&vector_13, 0, sizeof(vector_13));
                memset(&vector_12, 0, sizeof(vector_12));
                memset(&vector_11, 0, sizeof(vector_11));
                memset(&vector_10, 0, sizeof(vector_10));
                memset(&vector_9, 0, sizeof(vector_9));
                if ((uint32)value_13 >= 0x10)
                    value_13 = 16;
                value_14 = 0;
                do {
                    sprintf(text_1, "%02x ", *((uint8 *)s1.m256_f32 + value_14++));
                    text_1 += 3;
                } while (value_13 != value_14);
                log_printf("fingerprint 0x%lx differs: %s", game_image_base + value_22, (char *)&vector_9);
                value_1 = value_19;
                value_25 = 1;
            }
        }
        ++value_1;
    } while (value_1 != 6);
    value_15 = value_25;
    value_16 = 0;
    engine_checksum_mismatch = value_25;
    if (!value_26)
        value_16 = game_version_match_count + 1;
    if (!value_27)
        value_16 = 0;
    game_version_match_count = value_16;
    if (value_26 && !value_24)
        is_game_image_low = 1;
    value_17 = value_23;
    if (!(value_25 | value_23)) {
        clock_gettime(4, &vector_9);
        log_printf("fingerprint ok (%u regions, %d ms)", 6,
                   1000 * (LOW32(vector_9.m256_f32[0]) - value_21) + *(uint64 *)&vector_9.m256_f32[2] / 0xF4240uLL - value_20);
    }
    return value_15 | (uint32) - (value_17 != 0);
}

// Checks hashes of the game's script handlers, function tables and constants.
int64 verify_script_engine_checksums(void) {
    int64 verify_data_checksum_2, value_1;

    verify_data_checksum_2 = verify_data_checksum("the script interpreter's handlers", game_image_base + 170754608, 530, 8u, 139, 1);
    value_1 = verify_data_checksum_2 | verify_data_checksum("class and function tables", game_image_base + 170709960, 650, 0x2000u, -1, 1);
    return (value_1 | verify_data_checksum("constants", game_image_base + 154583296, 62, 0x40000u, -1, 0) |
            (uint32)engine_checksum_mismatch) == 0;
}

// Hashes words of a game table and reports whether they differ from the expected value.
int64 verify_data_checksum(int64 text, int64 arg_1, int arg_2, uint32 arg_3, int arg_4, int arg_5) {
    int64 value_1, value_2, value_6, value_7, value_9;
    int value_3, into_own_process, value_8;
    uint64 value_4;
    int64 value_5;
    uint64 buffer_1[6];

    value_1 = arg_3;
    value_2 = 0xCBF29CE484222325LL;
    value_3 = 0;
    value_8 = arg_2;
    value_7 = value_1;
    while (1) {
        buffer_1[0] = 0;
        if (arg_4 != value_3)
            break;
    LABEL_3:
        ++value_3;
        arg_1 += value_1;
        if (arg_2 == value_3) {
            value_5 = value_2 != value_9;
            log_printf("version by its data: %s, %d words: %016lx %s", value_6);
            return value_5;
        }
    }
    value_6 = value_2;
    pthread_mutex_lock(&mutex);
    into_own_process = copy_into_own_process(pid, arg_1, buffer_1, 8);
    pthread_mutex_unlock(&mutex);
    if (!into_own_process) {
        value_4 = buffer_1[0];
        if (arg_5 && buffer_1[0] >= game_image_base + 0x400000 && buffer_1[0] < game_image_base + 247234560) {
            value_4 = buffer_1[0] - game_image_base;
            buffer_1[0] -= game_image_base;
        }
        arg_2 = value_8;
        value_2 = 0x100000001B3LL *
                  ((0x100000001B3LL *
                    ((0x100000001B3LL *
                      ((0x100000001B3LL *
                        ((0x100000001B3LL *
                          ((0x100000001B3LL *
                            ((0x100000001B3LL * ((0x100000001B3LL * (value_6 ^ (uint8)value_4)) ^ BYTE1(value_4))) ^ BYTE2(value_4))) ^
                           BYTE3(value_4))) ^
                         BYTE4(value_4))) ^
                       BYTE5(value_4))) ^
                     BYTE6(value_4))) ^
                   HIGH8(value_4));
        value_1 = value_7;
        goto LABEL_3;
    }
    return 1;
}

// ============================================================================
//  Built Again For Game 1.003.001
// ============================================================================

// Finds the version marker in the carried menu image and copies the version text out.
int read_menu_version_text_7ecb0(char *text_1) {
    bool value_1;
    int64 value_2, value_5;
    char value_3, value_6;
    int64 value_4;
    int128 wide_1;
    uint128 *pointer_1;
    uint128 *pointer_2;

    pointer_1 = &data_e1bac0;
    if (&unk_E1BAD1 >= &data_10ea3c8)
        goto LABEL_12;
    pointer_2 = &data_e1bac0;
    while (!v_ptestz((Vec128)(versions_block_ab8d80 ^ *pointer_2), (Vec128)(versions_block_ab8d80 ^ *pointer_2))) {
        value_1 = pointer_2 == (uint128 *)((char *)&data_10ea3c8 - 18);
        pointer_2 = (uint128 *)((char *)pointer_2 + 1);
        if (value_1)
            goto LABEL_12;
    }
    value_2 = 16;
    while ((uint8 *)((char *)pointer_2 + value_2) < &data_10ea3c8) {
        value_3 = *((uint8 *)pointer_2 + value_2);
        if ((uint8)value_3 < 0x20u)
            break;
        text_1[value_2++ - 16] = value_3;
        if (value_2 == 40) {
            text_1[24] = 0;
            return (int)pointer_1;
        }
    }
    text_1[value_2 - 16] = 0;
    if (value_2 == 16) {
    LABEL_12:
        if (&unk_E1BADD >= &data_10ea3c8) {
        LABEL_16:
            LOW32(pointer_1) = snprintf(text_1, 0x20u, "(build %s)", "Dec 29 2026");
        } else {
            pointer_1 = &unk_E1BADC;
            value_4 = (uint8 *)(&data_10ea3c8) - (uint8 *)(&data_e1bac0) - 29;
            while (1) {
                wide_1 = versions_block_ab8000 ^ *(uint128 *)((char *)pointer_1 - 28) | versions_block_ab8870 ^ *(pointer_1 - 1);
                if (v_ptestz((Vec128)wide_1, (Vec128)wide_1))
                    break;
                pointer_1 = (uint128 *)((char *)pointer_1 + 1);
                if (!--value_4)
                    goto LABEL_16;
            }
            value_5 = 0;
            while ((uint8 *)((char *)pointer_1 + value_5) < &data_10ea3c8) {
                value_6 = *((uint8 *)pointer_1 + value_5);
                if (value_6 == 126 || (uint8)value_6 < 0x20u)
                    break;
                text_1[value_5++] = value_6;
                if (value_5 == 24) {
                    value_5 = 24;
                    break;
                }
            }
            text_1[value_5] = 0;
        }
    }
    return (int)pointer_1;
}

// Compares regions of the game's memory against known fingerprints of the supported build.
int64 check_game_fingerprint_7fcc0() {
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8;
    uint64 value_1, value_2, value_8, value_12, value_19, value_20;
    int64 value_3, value_4, value_5, value_7, value_9, value_13, value_14, dest, value_21, value_22;
    BOOL value_6;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8;
    int value_10, value_11, value_15, value_16, value_17, value_23, value_24, value_25, value_26, value_27;
    Vec256 vector_9, vector_10, vector_11, vector_12, vector_13, vector_14, s1, vector_15;
    char value_18;
    char *text_1;
    uint8 s2[56];

    clock_gettime(4, &vector_9);
    value_1 = 0;
    value_21 = *(uint64 *)vector_9.m256_f32;
    value_23 = 0;
    value_25 = 0;
    value_27 = 0;
    value_24 = 0;
    value_26 = 0;
    value_20 = *(uint64 *)&vector_9.m256_f32[2] / 0xF4240uLL;
    do {
        memset(&vector_15, 0, sizeof(vector_15));
        memset(&s1, 0, sizeof(s1));
        if (is_game_image_low_v1003) {
            value_2 = *((uint32 *)&versions_data_a37820 + 6 * value_1 + 2);
            value_3 = *((uint64 *)&versions_data_a37820 + 3 * value_1) + game_image_base_v1003;
            value_22 = *((uint64 *)&versions_data_a37820 + 3 * value_1);
            if ((uint32)read_game_memory_81670((void *)(uint32)game_process_pid_v1003, value_3, &s1, value_2))
                return 0xFFFFFFFFLL;
        } else {
            value_22 = *((uint64 *)&versions_data_a37820 + 3 * value_1);
            value_4 = value_22 + game_image_base_v1003;
            value_2 = *((uint32 *)&versions_data_a37820 + 6 * value_1 + 2);
            pthread_mutex_lock(&game_memory_lock_v1003);
            LOW32(value_4) = copy_into_own_process(game_process_pid_v1003, value_4, &s1, value_2);
            pthread_mutex_unlock(&game_memory_lock_v1003);
            if ((uint32)value_4)
                return 0xFFFFFFFFLL;
        }
        memcpy(&dest, *((void **)&versions_data_a37820 + 3 * value_1 + 2), value_2);
        if (value_1 >= 4)
            dest += game_image_base_v1003;
        vector_1 = v_pcmpeqd(vector_1, vector_1);
        value_5 = ((uint32)value_2 == 0) + (uint32)value_2;
        if ((uint32)value_2 >= 4) {
            if ((uint32)value_2 < 0x20) {
                value_6 = 1;
                value_7 = 0;
            LABEL_18:
                value_9 = value_7;
                LOW8(value_6) = !value_6;
                value_7 = (uint32)value_5 & 0xFFFFFFFC;
                vector_6 = v_pbroadcastb((Vec128)value_6);
                do {
                    vector_7 = (Vec128) * (uint32 *)((char *)s1.m256_f32 + value_9);
                    value_9 += 4;
                    vector_8 = (Vec128)(*(uint128 *)&vector_6 |
                                        *(uint128 *)&PUT_DOWN(v_pmovsxbd(
                                            (Vec128)(*(uint128 *)&vector_1 ^ *(uint128 *)&PUT_DOWN(v_pcmpeqb((Vec128)0LL, vector_7))))));
                    vector_6 = vector_8;
                } while (value_7 != value_9);
                value_6 = v_ptestz(vector_8, (Vec128)versions_block_ab7070) != 0;
                if ((uint32)value_7 == (uint32)value_5)
                    goto LABEL_24;
                goto LABEL_21;
            }
            wide_1 = 0u;
            value_8 = 0;
            wide_2 = 0u;
            wide_3 = 0u;
            wide_4 = 0u;
            value_7 = (uint32)value_5 & 0xFFFFFFE0;
            do {
                vector_2 = (Vec128) * (uint64 *)&s1.m256_f32[value_8 / 4];
                vector_3 = (Vec128) * (uint64 *)&s1.m256_f32[value_8 / 4 + 2];
                vector_4 = (Vec128) * (uint64 *)&s1.m256_f32[value_8 / 4 + 4];
                vector_5 = (Vec128) * (uint64 *)&s1.m256_f32[value_8 / 4 + 6];
                value_8 += 32LL;
                wide_5 = wide_1 | *(uint128 *)&PUT_DOWN(v_pmovsxbw(
                                      (Vec128)(*(uint128 *)&vector_1 ^ *(uint128 *)&PUT_DOWN(v_pcmpeqb((Vec128)0LL, vector_2)))));
                wide_1 = wide_5;
                wide_6 = wide_2 | *(uint128 *)&PUT_DOWN(v_pmovsxbw(
                                      (Vec128)(*(uint128 *)&vector_1 ^ *(uint128 *)&PUT_DOWN(v_pcmpeqb((Vec128)0LL, vector_3)))));
                wide_2 = wide_6;
                wide_7 = wide_3 | *(uint128 *)&PUT_DOWN(v_pmovsxbw(
                                      (Vec128)(*(uint128 *)&vector_1 ^ *(uint128 *)&PUT_DOWN(v_pcmpeqb((Vec128)0LL, vector_4)))));
                wide_3 = wide_7;
                wide_8 = wide_4 | *(uint128 *)&PUT_DOWN(v_pmovsxbw(
                                      (Vec128)(*(uint128 *)&vector_1 ^ *(uint128 *)&PUT_DOWN(v_pcmpeqb((Vec128)0LL, vector_5)))));
                wide_4 = wide_8;
            } while (value_7 != value_8);
            value_6 = (mm_movemask_epi8(v_psllw((Vec128)(wide_8 | wide_7 | wide_6 | wide_5), 15)) & 0xAAAA) == 0;
            if ((uint32)value_7 == (uint32)value_5)
                goto LABEL_24;
            if (((((uint32)value_2 == 0) + (uint8)value_2) & 0x1C) != 0)
                goto LABEL_18;
        } else {
            value_6 = 1;
            value_7 = 0;
        }
        do {
        LABEL_21:
            if (*((uint8 *)s1.m256_f32 + value_7))
                value_6 = 0;
            ++value_7;
        } while (value_5 != value_7);
    LABEL_24:
        if (value_6) {
            value_23 = 1;
            value_24 += value_1 < 4;
        } else {
            value_10 = value_26;
            value_11 = value_27;
            if (value_1 >= 4)
                value_11 = 1;
            else
                value_10 = 1;
            value_26 = value_10;
            value_27 = value_11;
            if (value_1 == 1 && LOW8(s1.m256_f32[0]) == 0xE9 && !memcmp(&s1.m256_f32[2], s2, (uint32)(value_2 - 8)) &&
                (value_12 = game_image_base_v1003 + *(int *)((char *)s1.m256_f32 + 1) + 117018293,
                 value_12 >= game_image_base_v1003 + 246300672)) {
                log_printf_7eef0("PLAYER_PED_ID starts with a jump to 0x%lx: another loader (GoodLoader) is in the game, both work",
                                 value_12);
            } else if (memcmp(&s1, &dest, value_2)) {
                value_19 = value_1;
                text_1 = (char *)&vector_9;
                value_18 = 0;
                value_13 = ((uint32)value_2 == 0) + (uint32)value_2;
                memset(&vector_14, 0, sizeof(vector_14));
                memset(&vector_13, 0, sizeof(vector_13));
                memset(&vector_12, 0, sizeof(vector_12));
                memset(&vector_11, 0, sizeof(vector_11));
                memset(&vector_10, 0, sizeof(vector_10));
                memset(&vector_9, 0, sizeof(vector_9));
                if ((uint32)value_13 >= 0x10)
                    value_13 = 16;
                value_14 = 0;
                do {
                    sprintf(text_1, "%02x ", *((uint8 *)s1.m256_f32 + value_14++));
                    text_1 += 3;
                } while (value_13 != value_14);
                log_printf_7eef0("fingerprint 0x%lx differs: %s", game_image_base_v1003 + value_22, (char *)&vector_9);
                value_1 = value_19;
                value_25 = 1;
            }
        }
        ++value_1;
    } while (value_1 != 8);
    value_15 = value_25;
    value_16 = 0;
    engine_checksum_mismatch_v1003 = value_25;
    if (!value_26)
        value_16 = game_version_match_count_v1003 + 1;
    if (!value_27)
        value_16 = 0;
    game_version_match_count_v1003 = value_16;
    if (value_26 && !value_24)
        is_game_image_low_v1003 = 1;
    value_17 = value_23;
    if (!(value_25 | value_23)) {
        clock_gettime(4, &vector_9);
        log_printf_7eef0("fingerprint ok (%u regions, %d ms)", 8,
                         1000 * (LOW32(vector_9.m256_f32[0]) - value_21) + *(uint64 *)&vector_9.m256_f32[2] / 0xF4240uLL - value_20);
    }
    return value_15 | (uint32) - (value_17 != 0);
}

// Checks hashes of the game's script handlers, function tables and constants.
int64 verify_script_engine_checksums_80200(void) {
    int64 verify_data_checksum_2, value_1;

    verify_data_checksum_2 =
        verify_data_checksum_93b30("the script interpreter's handlers", game_image_base_v1003 + 170082368, 530, 8u, 139, 1);
    value_1 = verify_data_checksum_2 |
              verify_data_checksum_93b30("class and function tables", game_image_base_v1003 + 170038216, 652, 0x2000u, -1, 1);
    return (value_1 | verify_data_checksum_93b30("constants", game_image_base_v1003 + 153927936, 62, 0x40000u, -1, 0) |
            (uint32)engine_checksum_mismatch_v1003) == 0;
}

// Reads the game's param.json and extracts its content version.
char *read_game_content_version_806e0(const char *text_1, int64 arg_1) {
    uint64 value_1, value_2;
    char *current_content_param_path_v1003;
    void *pointer_1;
    void *pointer_2;
    char *text_2;
    char *text_3;
    char *text_4;
    void *pointer_3;
    void *pointer_4;
    char *text_5;
    char *text_6;

    current_content_param_path_v1003 = content_param_path_v1003;
    *(uint8 *)arg_1 = 0;
    is_game_title_confirmed_v1003 = 0;
    snprintf(content_param_path_v1003, 0x60u, "/system_ex/app/%s/sce_sys/param.json", text_1);
    pointer_1 = fopen(content_param_path_v1003, "rb");
    if (pointer_1) {
        pointer_2 = pointer_1;
        value_1 = fread(content_param_text_v1003, 1u, 0x3FFFu, pointer_1);
        fclose(pointer_2);
        content_param_text_v1003[value_1] = 0;
        is_game_title_confirmed_v1003 |= strstr(content_param_text_v1003, "Grand Theft Auto VI") != 0;
        text_2 = strstr(content_param_text_v1003, "\"contentVersion\"");
        if (text_2) {
            text_3 = strchr(text_2 + 16, 34);
            if (text_3) {
                text_4 = text_3;
                if (strlen(text_3) >= 0xC && text_4[3] == 46 && text_4[7] == 46 && text_4[11] == 34)
                    goto LABEL_16;
            }
        }
        log_printf_7eef0("warn: %s: no contentVersion in NN.NNN.NNN form", content_param_path_v1003);
    }
    snprintf(content_param_path_v1003, 0x60u, "/user/appmeta/%s/param.json", text_1);
    pointer_3 = fopen(content_param_path_v1003, "rb");
    if (!pointer_3)
        return 0;
    pointer_4 = pointer_3;
    value_2 = fread(content_param_text_v1003, 1u, 0x3FFFu, pointer_3);
    fclose(pointer_4);
    content_param_text_v1003[value_2] = 0;
    is_game_title_confirmed_v1003 |= strstr(content_param_text_v1003, "Grand Theft Auto VI") != 0;
    text_5 = strstr(content_param_text_v1003, "\"contentVersion\"");
    if (!text_5 || (text_6 = strchr(text_5 + 16, 34)) == 0 || (text_4 = text_6, strlen(text_6) < 0xC) || text_4[3] != 46 ||
        text_4[7] != 46 || text_4[11] != 34) {
        current_content_param_path_v1003 = 0;
        log_printf_7eef0("warn: %s: no contentVersion in NN.NNN.NNN form", content_param_path_v1003);
        return current_content_param_path_v1003;
    }
LABEL_16:
    AT(uint16, arg_1, 8) = AT(uint16, text_4, 9);
    *(uint64 *)arg_1 = AT(uint64, text_4, 1);
    AT(uint8, arg_1, 10) = 0;
    return current_content_param_path_v1003;
}

// Hashes words of a game table and reports whether they differ from the expected value.
int64 verify_data_checksum_93b30(int64 text, int64 arg_1, int arg_2, uint32 arg_3, int arg_4, int arg_5) {
    int64 value_1, value_2, value_6, value_7, value_9;
    int value_3, into_own_process, value_8;
    uint64 value_4;
    int64 value_5;
    uint64 buffer_1[6];

    value_1 = arg_3;
    value_2 = 0xCBF29CE484222325LL;
    value_3 = 0;
    value_8 = arg_2;
    value_7 = value_1;
    while (1) {
        buffer_1[0] = 0;
        if (arg_4 != value_3)
            break;
    LABEL_3:
        ++value_3;
        arg_1 += value_1;
        if (arg_2 == value_3) {
            value_5 = value_2 != value_9;
            log_printf_7eef0("version by its data: %s, %d words: %016lx %s");
            return value_5;
        }
    }
    value_6 = value_2;
    pthread_mutex_lock(&game_memory_lock_v1003);
    into_own_process = copy_into_own_process(game_process_pid_v1003, arg_1, buffer_1, 8);
    pthread_mutex_unlock(&game_memory_lock_v1003);
    if (!into_own_process) {
        value_4 = buffer_1[0];
        if (arg_5 && buffer_1[0] >= game_image_base_v1003 + 0x400000 && buffer_1[0] < game_image_base_v1003 + 246300672) {
            value_4 = buffer_1[0] - game_image_base_v1003;
            buffer_1[0] -= game_image_base_v1003;
        }
        arg_2 = value_8;
        value_2 = 0x100000001B3LL *
                  ((0x100000001B3LL *
                    ((0x100000001B3LL *
                      ((0x100000001B3LL *
                        ((0x100000001B3LL *
                          ((0x100000001B3LL *
                            ((0x100000001B3LL * ((0x100000001B3LL * (value_6 ^ (uint8)value_4)) ^ BYTE1(value_4))) ^ BYTE2(value_4))) ^
                           BYTE3(value_4))) ^
                         BYTE4(value_4))) ^
                       BYTE5(value_4))) ^
                     BYTE6(value_4))) ^
                   HIGH8(value_4));
        value_1 = value_7;
        goto LABEL_3;
    }
    return 1;
}

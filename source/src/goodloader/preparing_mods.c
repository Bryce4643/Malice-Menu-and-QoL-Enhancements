// ============================================================================
//  Preparing Mods
//  Prepares mods before the game starts and keeps what was prepared.
//
//  In this file:
//    Preparing Mods                               22
// ============================================================================

#include "functions.h"

// ============================================================================
//  Preparing Mods
// ============================================================================

int by_name(const char **pointer_1, const char **pointer_2) {
    return strcmp(*pointer_1, *pointer_2);
}

int64 box_ours(char *s2) {
    uint32 value_1;
    uint64 value_2;
    char value_3;
    uint8 buffer_1[13];
    uint32 buffer_2[4];
    char s[88];
    char s1[104];

    value_1 = 0;
    if (!(uint32)statfs() && !strcmp(s1, s2) && !(buffer_2[0] ^ 0x6C6C756E | *(uint32 *)((char *)buffer_2 + 3) ^ 0x73666C) &&
        (value_3 & 1) != 0) {
        value_2 = strlen(s);
        if (value_2 >= 0x1D)
            return strcmp(&buffer_1[value_2], "/data/leonida/mods/thirdparty") == 0;
    }
    return value_1;
}

int64 box_title(void *pointer_1, int64 text) {
    int AppInfo;
    int64 result, value_1;
    Vec256 vector_1, vector_2, vector_3, vector_4;
    uint8 *text_2;
    uint8 buffer_1[16];

    text_2 = (uint8 *)text;
    memset(&vector_4, 0, sizeof(vector_4));
    memset(&vector_3, 0, sizeof(vector_3));
    memset(&vector_2, 0, sizeof(vector_2));
    memset(&vector_1, 0, sizeof(vector_1));
    AppInfo = sceKernelGetAppInfo(pointer_1, &vector_1, 0.0);
    result = 0;
    if (!AppInfo) {
        value_1 = -120;
        while ((uint8)(*((uint8 *)&vector_4.m256_f32[6] + value_1) - 91) < 0xE6u ||
               (uint8)(*((uint8 *)&vector_4.m256_f32[6] + value_1 + 1) - 91) < 0xE6u ||
               (uint8)(*((uint8 *)&vector_4.m256_f32[6] + value_1 + 2) - 91) < 0xE6u ||
               (uint8)(*((uint8 *)&vector_4.m256_f32[6] + value_1 + 3) - 91) < 0xE6u ||
               (uint8)(*((uint8 *)&vector_4.m256_f32[7] + value_1) - 58) < 0xF6u ||
               (uint8)(*((uint8 *)&vector_4.m256_f32[7] + value_1 + 1) - 58) < 0xF6u ||
               (uint8)(*((uint8 *)&vector_4.m256_f32[7] + value_1 + 2) - 58) < 0xF6u ||
               (uint8)(*((uint8 *)&vector_4.m256_f32[7] + value_1 + 3) - 58) < 0xF6u || (uint8)(buffer_1[value_1] - 58) < 0xF6u) {
            if ((uint64)++value_1 <= 0xFFFFFFFFFFFFFF7ELL)
                goto LABEL_2;
        }
        AT(uint8, text, 8) = buffer_1[value_1];
        *(uint64 *)text = *(uint64 *)((char *)&vector_4.m256_f32[6] + value_1);
        text_2 = (uint8 *)(text + 9);
        result = 1;
    }
LABEL_2:
    *text_2 = 0;
    return result;
}

int64 borrow_find(int64 arg_1, int64 arg_2) {
    int64 value_1, value_3, value_7, value_15, value_17, page_tables_2, value_20, value_22, value_23, value_26;
    uint64 value_2, value_4, value_5, value_6, value_8, value_9, value_11, value_13, value_14, value_16, value_19, value_21, value_25;
    int value_10, mem_read_2;
    bool value_12, value_18, value_24;
    uint32 value_27;
    uint32 *mem_map_2;
    uint64 *pointer_1;
    uint32 *mem_map_3;
    uint32 *pointer_2;
    uint32 *pointer_3;
    char *text_1;
    uint64 *pointer_4;
    char *text_2;
    char buffer_1[16392];
    void *ptr;
    uint64 *pointer_5;
    uint32 *pointer_6;

    value_1 = arg_2;
    value_25 = 0;
    mem_map_2 = mem_map((void *)arg_1, &value_25);
    *(uint32 *)arg_2 = arg_1;
    value_27 = arg_1;
    AT(uint128, arg_2, 8) = 0u;
    if (!mem_map_2) {
        say("could not read the game's memory map\n");
        return 0xFFFFFFFFLL;
    }
    pointer_1 = (uint64 *)(arg_2 + 8);
    value_26 = arg_2;
    if (!g_only_data) {
        mem_map_3 = mem_map_2;
        value_2 = AT(uint64, g_game, 296);
        value_3 = AT(uint64, g_game, 288);
        if (value_2 - value_3 > 0x4000 || (uint32)mem_read((void *)value_27, AT(uint64, g_game, 288), buffer_1, value_2 - value_3) ||
            (value_4 = (value_3 + 63) & 0xFFFFFFFFFFFFFFC0LL, value_4 + 140 > value_2)) {
            value_5 = 0;
        } else {
            text_2 = &buffer_1[value_4 - value_3];
            value_5 = 0;
            while (2) {
                value_22 = 140;
                value_23 = 140;
                do {
                    if (value_23-- == 0) {
                        value_5 = value_4;
                        goto LABEL_7;
                    }
                    value_18 = text_2[value_22 - 1] == 0;
                    value_22 = value_23;
                } while (value_18);
                text_2 += 64;
                value_24 = value_4 + 204 <= value_2;
                value_4 += 64LL;
                if (value_24)
                    continue;
                break;
            }
        }
    LABEL_7:
        value_1 = value_26;
        *pointer_1 = value_5;
        mem_map_2 = mem_map_3;
    }
    value_6 = value_25;
    pointer_5 = pointer_1;
    value_7 = 0;
    ptr = mem_map_2;
    pointer_2 = mem_map_2 + 4;
    pointer_6 = mem_map_2 + 4;
    do {
        value_8 = *(uint64 *)(g_game + 16 * value_7 + 312);
        if (!value_8 || AT(uint64, value_1, 16))
            break;
        value_9 = *(uint64 *)(g_game + 16 * value_7 + 304);
        value_10 = 7;
        value_11 = value_8 - value_9;
        value_12 = value_8 <= value_9;
        if (value_6 && value_8 > value_9) {
            value_13 = 1;
            pointer_3 = pointer_2;
            value_14 = *(uint64 *)(g_game + 16 * value_7 + 304);
            do {
                if (*((uint64 *)pointer_3 - 1) > value_14) {
                    if (*((uint64 *)pointer_3 - 2) > value_14)
                        goto LABEL_10;
                    value_10 &= *pointer_3;
                    value_14 = *((uint64 *)pointer_3 - 1);
                }
                value_12 = value_14 >= value_8;
                if (value_13 >= value_6)
                    break;
                pointer_3 += 6;
                ++value_13;
            } while (value_14 < value_8);
        }
        if (value_12 && (value_10 & 0xFFFFFFFB) == 3) {
            value_15 = 96;
            if (g_only_data)
                value_15 = 300;
            if (value_11 > 0x4000)
                goto LABEL_9;
            mem_read_2 = mem_read((void *)value_27, value_9, buffer_1, value_11);
            pointer_2 = pointer_6;
            if (mem_read_2)
                goto LABEL_9;
            value_16 = (value_9 + 63) & 0xFFFFFFFFFFFFFFC0LL;
            if (value_15 + value_16 > value_8)
                goto LABEL_9;
            text_1 = &buffer_1[value_15 + value_16 - value_9 - 1];
        LABEL_29:
            value_17 = 0;
            while (-value_15 != value_17) {
                value_18 = text_1[value_17--] == 0;
                if (!value_18) {
                    value_19 = value_16 + value_15 + 64;
                    value_16 += 64LL;
                    text_1 += 64;
                    if (value_19 <= value_8)
                        goto LABEL_29;
                LABEL_9:
                    value_1 = value_26;
                    goto LABEL_10;
                }
            }
            value_1 = value_26;
            if (!value_16)
                goto LABEL_10;
            *(uint64 *)buffer_1 = 0;
            g_page_marks = 0;
            page_tables_2 = page_tables(value_27);
            if (page_tables_2 && !(uint32)kernel_copyout(page_tables_2 + 8 * ((value_16 >> 39) & 0x1FF), buffer_1, 8) &&
                (buffer_1[0] & 1) != 0) {
                g_page_marks |= *(uint64 *)buffer_1 & 0x8400000000000000LL;
                if (buffer_1[0] < 0)
                    goto LABEL_48;
                if (!(uint32)kernel_copyout(KERNEL_ADDRESS_DMAP_BASE + (*(uint64 *)buffer_1 & 0xFFFFFFFFFF000LL) +
                                                8 * ((value_16 >> 30) & 0x1FF),
                                            buffer_1, 8) &&
                    (buffer_1[0] & 1) != 0) {
                    g_page_marks |= *(uint64 *)buffer_1 & 0x8400000000000000LL;
                    if (buffer_1[0] < 0)
                        goto LABEL_48;
                    if (!(uint32)kernel_copyout(KERNEL_ADDRESS_DMAP_BASE + (*(uint64 *)buffer_1 & 0xFFFFFFFFFF000LL) +
                                                    8LL * (((uint32)value_16 >> 21) & 0x1FF),
                                                (int64)buffer_1, 8) &&
                        (buffer_1[0] & 1) != 0) {
                        g_page_marks |= *(uint64 *)buffer_1 & 0x8400000000000000LL;
                        if (buffer_1[0] < 0)
                            goto LABEL_48;
                        if (!(uint32)kernel_copyout(KERNEL_ADDRESS_DMAP_BASE + (*(uint64 *)buffer_1 & 0xFFFFFFFFFF000LL) +
                                                        8LL * (((uint32)value_16 >> 12) & 0x1FF),
                                                    (int64)buffer_1, 8) &&
                            (buffer_1[0] & 1) != 0) {
                            g_page_marks |= *(uint64 *)buffer_1 & 0x8400000000000000LL;
                        LABEL_48:
                            AT(uint64, value_1, 16) = value_16;
                        }
                    }
                }
            }
            pointer_2 = pointer_6;
        }
    LABEL_10:
        ++value_7;
    } while (value_7 != 4);
    free(ptr);
    if (!g_only_data || (value_20 = AT(uint64, value_1, 16)) == 0) {
        pointer_4 = pointer_5;
        if (!*pointer_5)
            goto LABEL_60;
    LABEL_55:
        if (!AT(uint64, value_1, 16))
            goto LABEL_61;
        goto LABEL_56;
    }
    pointer_4 = pointer_5;
    value_21 = (value_20 + 159) & 0xFFFFFFFFFFFFFFC0LL;
    *pointer_5 = value_21;
    if (value_21)
        goto LABEL_55;
LABEL_60:
    say("no free padding left in the game's code\n");
    if (!AT(uint64, value_1, 16)) {
    LABEL_61:
        say("no free padding left in the game's data\n");
        if (*pointer_4)
            return (uint32) - (AT(uint64, value_1, 16) == 0);
        return 0xFFFFFFFFLL;
    }
LABEL_56:
    if (!*pointer_4)
        return 0xFFFFFFFFLL;
    return (uint32) - (AT(uint64, value_1, 16) == 0);
}

int64 box_each(void *pointer_1, const char *text, char *text_2, int64 (*pointer_2)(char *)) {
    uint32 i, value_2;
    uint64 value_1;
    int value_3;
    bool value_4;
    void *pointer_3;
    char *text_1;
    char *text_3;
    char *text_4;
    char s[11];
    char *text_5;

    text_5 = text_2;
    *text_2 = 0;
    if ((uint32)box_title(pointer_1, s)) {
        *(uint16 *)&s[strlen(s)] = 95;
        pointer_3 = opendir("/mnt/sandbox");
        if (pointer_3) {
            for (i = 0;; i = value_2) {
                do {
                    text_1 = (char *)readdir(pointer_3);
                    if (!text_1) {
                        closedir(pointer_3);
                        goto LABEL_12;
                    }
                    text_3 = text_1 + 8;
                    value_1 = strlen(s);
                } while (strncmp(text_3, s, value_1));
                value_2 = i + 1;
                text_4 = text_5;
                snprintf(text_5, 0x400u, "%s/%s%s", "/mnt/sandbox", text_3, text);
                value_3 = pointer_2(text_4);
                value_4 = value_3 == 0;
                if (value_3)
                    break;
            }
            i = value_2;
            closedir(pointer_3);
        } else {
            value_4 = 1;
            i = 0;
        }
        if (value_4)
        LABEL_12:
            *text_5 = 0;
    } else {
        return (uint32)-1;
    }
    return i;
}

int64 box_folder(const char *text_1) {
    int value_1;
    int16 value_2;
    uint8 buffer_1[8];

    value_1 = stat(text_1, buffer_1);
    return (value_1 == 0) & (uint8)((value_2 & 0xF000) == 0x4000);
}

int box_names(const char *text) {
    void *pointer_1;
    char *text_2;
    char *i;

    pointer_1 = opendir(text);
    text_2 = (char *)&data_d2228;
    if (!pointer_1)
        text_2 = " cannot be read";
    say("in %s:%s", text, text_2);
    if (!pointer_1)
        return say("\n");
    for (i = (char *)readdir(pointer_1); i; i = (char *)readdir(pointer_1)) {
        if (i[8] != 46)
            say(" %s", i + 8);
    }
    say("\n");
    return closedir(pointer_1);
}

int64 box_told(int64 text) {
    box_names((char *)text);
    return 0;
}

int64 by_place(int64 arg_1, int64 arg_2) {
    int value_1;
    char value_2, value_3, value_5, value_8, value_9, value_10, value_11;
    bool value_4;
    uint8 value_6, value_7, value_12, value_13;
    int64 result;
    char *text_1;
    char *text_2;

    text_1 = *(char **)arg_2;
    value_1 = 0;
    value_2 = **(uint8 **)arg_1;
    if (value_2) {
        text_2 = (char *)(*(uint64 *)arg_1 + 1LL);
        while (1) {
            value_3 = value_2;
            if (value_2 == 92)
                value_3 = 47;
            value_4 = (uint8)(value_2 - 65) < 0x1Au;
            value_5 = *text_1;
            value_6 = value_2 | 0x20;
            if (!value_4)
                value_6 = value_3;
            value_7 = value_5 - 65;
            value_8 = value_5 | 0x20;
            if (value_5 == 92)
                value_5 = 47;
            value_4 = value_7 < 0x1Au;
            value_9 = value_8;
            if (!value_4)
                value_9 = value_5;
            if (value_6 != value_9)
                break;
            value_2 = *text_2;
            ++text_1;
            ++text_2;
            if (!value_2)
                goto LABEL_15;
        }
        value_1 = value_6;
    }
LABEL_15:
    value_10 = *text_1;
    value_11 = 47;
    value_12 = value_10 - 65;
    if (value_10 != 92)
        value_11 = value_10;
    value_13 = value_10 | 0x20;
    if (value_12 >= 0x1Au)
        value_13 = value_11;
    result = value_1 - (uint32)value_13;
    if (!(uint32)result)
        return (uint32)(AT(uint32, arg_1, 32) - AT(uint32, arg_2, 32));
    return result;
}

int64 by_size(char ***pointer_1, char ***pointer_2) {
    int value_1;
    char value_2, value_3, value_5, value_8, value_9, value_10, value_11;
    bool value_4;
    uint8 value_6, value_7, value_12, value_13;
    char *text_1;
    char *text_2;
    char *text_3;
    char *text_4;

    text_1 = (*pointer_2)[2];
    if ((*pointer_1)[2] != text_1)
        return (*pointer_1)[2] < text_1 ? -1 : 1;
    text_2 = **pointer_1;
    text_3 = **pointer_2;
    value_1 = 0;
    value_2 = *text_2;
    if (*text_2) {
        text_4 = text_2 + 1;
        while (1) {
            value_3 = value_2;
            if (value_2 == 92)
                value_3 = 47;
            value_4 = (uint8)(value_2 - 65) < 0x1Au;
            value_5 = *text_3;
            value_6 = value_2 | 0x20;
            if (!value_4)
                value_6 = value_3;
            value_7 = value_5 - 65;
            value_8 = value_5 | 0x20;
            if (value_5 == 92)
                value_5 = 47;
            value_4 = value_7 < 0x1Au;
            value_9 = value_8;
            if (!value_4)
                value_9 = value_5;
            if (value_6 != value_9)
                break;
            value_2 = *text_4;
            ++text_3;
            ++text_4;
            if (!value_2)
                goto LABEL_17;
        }
        value_1 = value_6;
    }
LABEL_17:
    value_10 = *text_3;
    value_11 = 47;
    value_12 = value_10 - 65;
    if (value_10 != 92)
        value_11 = value_10;
    value_13 = value_10 | 0x20;
    if (value_12 >= 0x1Au)
        value_13 = value_11;
    return value_1 - (uint32)value_13;
}

// Careful: this C does not know where the original gets xmm4_8, xmm5, xmm5_8, ymm1 from; the ELF uses the exact
// code.
int64 img_encode(int128 wide_1, int arg_1, int64 arg_2, double amount_1) {
    int128 wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9;
    Vec128 vector_1, vector_4, vector_9, vector_11, vector_12, vector_13, vector_29, vector_30, vector_31, vector_32, vector_33, vector_56,
        vector_57, vector_58;
    Vec128 vector_59, vector_60, vector_61, vector_62, vector_63, vector_64, vector_65, vector_66, vector_67, vector_68, vector_69,
        vector_70, vector_71, vector_72;
    Vec128 vector_112, vector_113, vector_114, vector_115, vector_116, vector_117, vector_118, vector_120, vector_121, vector_122;
    Vec256 vector_2, vector_5, vector_6, vector_7, vector_8, vector_10, vector_14, vector_15, vector_16, vector_17, vector_18, vector_19,
        vector_20, vector_21;
    Vec256 vector_22, vector_23, vector_24, vector_25, vector_26, vector_27, vector_28, vector_34, vector_35, vector_36, vector_37,
        vector_38, vector_39, vector_40;
    Vec256 vector_41, vector_42, vector_43, vector_44, vector_45, vector_46, vector_47, vector_48, vector_49, vector_50, vector_51,
        vector_52, vector_53, vector_54;
    Vec256 vector_55, vector_73, vector_74, vector_75, vector_76, vector_77, vector_78, vector_79, vector_80, vector_81, vector_82,
        vector_83, vector_84, vector_85;
    Vec256 vector_86, vector_87, vector_88, vector_89, vector_90, vector_91, vector_92, vector_93, vector_94, vector_95, vector_96,
        vector_97, vector_98, vector_99;
    Vec256 vector_100, vector_101, vector_102, vector_103, vector_104, vector_105, vector_106, vector_107, vector_108, vector_109,
        vector_110, vector_111, vector_119;
    int64 result, value_1, value_11, value_15, value_16, value_17, value_23, value_24, value_25, value_26, value_35, value_42, value_44, j;
    int64 value_49, value_50, value_52, value_58, value_59, value_60, value_63, value_66, value_73, value_77, value_78, value_83, value_85,
        value_95;
    int64 value_98, value_103, value_107, value_108, value_111, value_112, value_118, value_119, value_120, jj, value_134, value_137,
        value_139, value_142;
    int64 value_145, value_146, value_147, value_149, value_150, value_154, value_160, value_162, value_164, value_165, value_167,
        value_169, value_170, value_173;
    int64 value_176, value_177, value_179, value_181, value_182, value_183, value_185, value_186, value_187, value_188;
    char value_2, marker, value_5, value_55, value_114, value_143, value_174, value_184;
    int value_3, value_4, value_6, value_8, value_9, value_10, value_12, value_14, value_20, value_22, value_30, value_32, value_34,
        value_37;
    int value_38, value_39, value_40, value_41, value_43, value_45, value_46, value_47, i, value_48, value_51, value_53, k, m;
    int value_56, value_57, value_61, value_62, value_65, value_67, value_68, value_69, value_71, value_74, value_75, value_76, value_79,
        value_81;
    int value_84, value_87, value_88, value_89, value_90, value_91, value_92, value_93, value_96, value_97, value_99, value_100, value_101,
        value_105;
    int value_106, value_109, value_110, value_113, value_116, value_121, value_122, value_123, value_124, value_125, value_126, value_127,
        value_128, value_129;
    int value_130, value_131, value_132, value_133, value_135, value_136, mm, value_138, value_140, value_141, value_144, value_148,
        value_151, value_152;
    int value_155, value_157, value_158, value_159, value_168, value_171, value_172, value_175, value_191, value_192, value_193, value_194,
        value_197;
    uint8 value_7, value_13, value_19, value_21, value_29, value_31, value_33, value_117;
    uint64 value_18, value_28, value_161, value_178, value_180;
    uint32 value_27, value_36, value_72, value_80, value_82, value_102, value_104, value_115, value_153, value_156, value_163, value_166,
        value_189, value_190;
    uint32 value_195, value_196;
    bool value_54, value_64, value_86;
    int16 value_70, value_94;
    Vec128 vector_3;
    char *text_1;
    uint64 *pointer_1;
    char *text_2;
    uint64 *pointer_2;
    void *pointer_3;
    int64 *pointer_4;
    int64 *pointer_5;
    int64 *pointer_6;
    uint8 *pointer_7;
    uint8 *pointer_8;
    uint8 *pointer_9;
    uint8 *pointer_10;
    uint8 *pointer_11;
    uint8 *pointer_12;
    uint8 *pointer_13;
    uint8 *pointer_14;
    uint32 *pointer_15;
    uint8 *pointer_16;
    uint8 *pointer_17;
    uint8 *pointer_18;
    uint8 *pointer_19;
    uint8 *pointer_20;
    uint8 *pointer_21;
    uint8 *pointer_22;
    int64 *pointer_23;
    int *pointer_24;
    int64 *pointer_25;
    int64 *pointer_26;
    char *text_3;
    char *text_4;
    int64 *pointer_27;
    int64 *pointer_28;
    char *text_5;
    char *text_6;
    char *text_7;
    char *text_8;
    char *text_9;
    char *text_10;
    void *pointer_29;
    char *text;
    char *text_11;
    char *text_12;
    char *text_13;
    char *text_14;
    Vec128 *pointer_30;
    int64 value_198; // r13 OVERLAPPED
    int64 value_199;
    int64 value_200;
    Vec128 *pointer_31;
    char *text_15;
    char *text_16;
    char *text_17;
    int value_201;
    int value_202;
    int64 value_203;
    int16 value_204;
    int value_205;
    int64 value_206;
    uint64 value_207;
    Vec256 vector_123;
    Vec256 vector_124;
    Vec256 vector_125;
    int64 value_208;
    char *text_18;
    int64 value_209;
    Vec256 vector_126;
    Vec256 vector_127;
    Vec256 vector_128;
    Vec256 vector_129;
    Vec256 vector_130;
    Vec256 vector_131;
    Vec256 vector_132;
    Vec256 vector_133;
    int64 value_210; // r15 OVERLAPPED
    Vec128 vector_134;
    Vec128 vector_135;
    Vec128 vector_136;
    int64 value_211;
    int64 value_212;
    Vec128 vector_137;
    Vec128 vector_138;
    int64 value_213;
    Vec128 vector_139;
    int64 value_214;
    Vec128 vector_140;
    int64 value_215;
    Vec128 vector_141;
    int64 value_216;
    Vec128 vector_142;
    int64 value_217;
    Vec128 vector_143;
    int64 value_218;
    Vec128 vector_144;
    int64 value_219;
    Vec128 vector_145;
    int64 value_220;
    Vec128 vector_146;
    int64 value_221;
    int16 value_222;
    char *text_19;
    int value_223;
    void *pointer_32;
    uint64 value_224;
    int64 value_225;
    int64 value_226;
    int64 *pointer_33;
    int64 *pointer_34;
    char *text_20;
    int64 value_227;
    Vec256 vector_147;
    Vec256 vector_148;
    Vec256 vector_149;
    Vec256 vector_150;
    Vec128 vector_151;
    int64 value_228;
    int64 value_229;
    Vec128 vector_152;
    Vec128 vector_153;
    int64 value_230;
    int64 value_231;
    int64 value_232;
    Vec128 vector_154;
    Vec128 vector_155;
    Vec128 vector_156;
    Vec128 vector_157;
    int64 value_233;
    uint32 value_234;
    float amount_2;
    int value_235;
    uint64 *img_resize_2;
    int *pointer_35;
    Vec128 vector_158;
    Vec128 vector_159;
    Vec128 vector_160;
    Vec128 vector_161;
    Vec128 vector_162;
    Vec128 vector_163;
    Vec128 vector_164;
    Vec128 vector_165;
    uint64 *pointer_36;
    int value_236;
    int64 value_237;
    int64 value_238;
    int value_239;
    int value_240;
    int value_241;
    int128 wide_10;
    int value_242;
    Vec256 *pointer_37;
    int64 value_243;
    uint32 value_244;
    uint32 value_245;
    int64 value_246;
    float amount_3;
    uint64 value_247;
    Vec128 vector_166;
    int64 value_248;
    float amount_4;
    float *pointer_38;
    int value_249;
    Vec128 vector_167;
    float amount_5;
    Vec128 vector_168;
    Vec128 vector_169;
    int64 value_250;
    float *pointer_39;
    Vec128 vector_170;
    float amount_6;
    float amount_7;
    Vec128 vector_171;
    float amount_8;
    Vec128 vector_172;
    Vec128 vector_173;
    Vec128 vector_174;
    Vec128 vector_175;
    Vec128 vector_176;
    Vec128 vector_177;
    int value_251;
    Vec128 vector_178;
    Vec128 vector_179;
    float amount_9;
    float amount_10;
    Vec128 vector_180;
    int32 value_252;
    Vec128 vector_181;
    Vec128 vector_182;
    float amount_11;
    float *pointer_40;
    int64 value_253;
    float amount_12;
    float amount_13;
    float amount_14;
    float amount_15;
    float amount_16;
    float amount_17;
    float amount_18;
    float amount_19;
    float amount_20;
    float amount_21;
    float amount_22;
    float amount_23;
    float amount_24;
    Vec128 vector_183;
    float amount_25;
    Vec128 vector_184;
    uint32 value_254;
    Vec128 vector_185;
    Vec128 vector_186;
    Vec128 vector_187;
    uint32 value_255;
    uint32 value_256;
    int32 value_257;
    Vec128 vector_188;
    float amount_26;
    Vec128 vector_189;
    float amount_27;
    Vec128 vector_190;
    Vec128 vector_191;
    Vec128 vector_192;
    int64 value_258;
    float amount_28;
    Vec128 vector_193;
    uint64 value_259;
    int64 value_260;
    int value_261;
    int value_262;
    char value_263;
    char value_264;
    float *pointer_41;
    float amount_29;
    int64 i2;
    float amount_30;
    uint32 value_265;
    Vec128 vector_194;
    int value_266;
    int value_267;
    float amount_31;
    int value_268;
    float amount_32;
    float amount_33;
    Vec128 vector_195;
    Vec128 vector_196;
    int32 value_269;
    Vec128 vector_197;
    Vec128 vector_198;
    Vec128 vector_199;
    Vec128 vector_200;
    Vec128 vector_201;
    Vec128 vector_202;
    Vec128 vector_203;
    int32 value_270;
    int32 value_271;
    Vec128 vector_204;
    int value_272;
    uint8 value_273;
    Vec128 vector_205;
    uint8 value_274;
    float amount_34;
    Vec128 vector_206;
    int value_275;
    uint32 value_276;
    float amount_35;
    float amount_36;
    Vec128 vector_207;
    uint32 value_277;
    Vec128 vector_208;
    float amount_37;
    Vec128 vector_209;
    float amount_38;
    Vec128 vector_210;
    Vec128 vector_211;
    uint32 value_278;
    Vec128 vector_212;
    Vec128 vector_213;
    Vec128 vector_214;
    Vec128 vector_215;
    Vec128 vector_216;
    Vec128 vector_217;
    Vec128 vector_218;
    Vec128 vector_219;
    uint64 *img_resize_3;
    uint64 *img_resize_4;
    int64 value_279;
    int value_280;
    int64 value_281;
    int value_282;
    float *pointer_42;
    int64 value_283;
    int value_284;
    char value_285;
    int64 value_286;
    int64 value_287;
    int value_288;
    uint64 value_289;
    uint16 *pointer_43;
    int64 value_290;
    Vec128 vector_220;
    Vec128 vector_221;
    int128 wide_11;
    int128 wide_12;
    int128 wide_13;
    int128 wide_14;
    int128 wide_15;
    int32 value_291;
    int64 value_292;
    int64 value_293;
    uint64 *pointer_44;
    int64 value_294;
    int32 value_295;
    int value_296;
    int value_297;
    int value_298;
    int value_299;
    int value_300;
    int value_301;
    int64 value_302;
    Vec128 vector_222;
    int64 value_303;
    int value_304;
    Vec256 *pointer_45;
    int64 value_305;
    int32 value_306;
    int32 value_307;
    Vec128 vector_223;
    float amount_39;
    int64 value_308;
    float amount_40;
    Vec128 vector_224;
    Vec128 vector_225;
    Vec256 *pointer_46;
    int64 value_309;
    uint64 value_310;
    float amount_41;
    Vec128 vector_226;
    int64 value_311;
    Vec128 vector_227;
    Vec128 vector_228;
    Vec128 vector_229;
    Vec256 vector_230;
    Vec128 vector_231;
    Vec128 vector_232;
    Vec128 vector_233;
    Vec128 vector_234;
    float amount_42;
    int32 value_312;
    double amount_43;
    Vec128 vector_235;
    Vec128 vector_236;
    float amount_44;
    float amount_45;
    int value_313;
    Vec128 vector_237;
    Vec128 vector_238;
    Vec128 vector_239;
    Vec128 vector_240;
    float amount_46;
    float amount_47;
    Vec128 vector_241;
    int32 value_314;
    Vec128 vector_242;
    Vec256 vector_243;
    double amount_48;
    int128 wide_16;
    Vec128 vector_244;
    int64 value_315;
    float amount_49;
    float amount_50;
    Vec128 vector_245;
    Vec256 vector_246;
    int value_316;
    int64 value_317;
    int64 value_318;
    uint32 value_319;
    int value_320;
    int128 wide_17;
    Vec256 vector_247;
    Vec256 vector_248;
    Vec256 vector_249;
    int128 wide_18;
    Vec256 vector_250;
    int128 wide_19;
    int128 wide_20;
    int64 value_321;
    double amount_51;
    double amount_52;
    uint32 value_322;
    uint32 value_323;
    uint32 value_324;
    uint32 value_325;
    int value_326;
    uint32 value_327;
    int value_328;
    int value_329;
    Vec256 vector_251;
    int64 value_330;
    Vec256 vector_252;
    Vec256 vector_253;
    Vec256 vector_254;
    Vec256 vector_255;
    Vec256 vector_256;
    Vec256 vector_257;
    Vec256 vector_258;
    Vec256 vector_259;
    Vec256 vector_260;
    Vec256 vector_261;
    Vec256 vector_262;
    Vec256 vector_263;
    Vec256 vector_264;
    Vec256 vector_265;
    Vec256 vector_266;
    Vec256 vector_267;
    Vec256 vector_268;
    Vec256 vector_269;
    Vec256 vector_270;
    Vec256 vector_271;
    Vec256 vector_272;
    float amount_53;
    float *pointer_47;
    float amount_54;
    float amount_55;
    float amount_56;
    float amount_57;
    float amount_58;
    int64 i3;
    Vec256 vector_273;
    Vec128 vector_274;
    float amount_59;
    Vec256 *pointer_48;
    int64 value_331;
    int64 value_332;
    Vec256 vector_275;
    Vec128 vector_276;
    Vec128 vector_277;
    Vec256 vector_278;
    Vec256 vector_279;
    Vec256 vector_280;
    Vec256 vector_281;
    Vec256 vector_282;
    Vec256 vector_283;
    Vec256 vector_284;
    Vec256 vector_285;
    Vec256 vector_286;
    Vec256 vector_287;
    Vec256 vector_288;
    int128 wide_21;
    int128 wide_22;
    int value_333;
    int64 value_334;
    int64 value_335;
    int64 value_336;
    int64 value_337;
    int value_338;
    int64 *pointer_49;
    int64 nn;
    Vec256 vector_289;
    Vec256 vector_290;
    Vec256 vector_291;
    Vec256 vector_292;
    Vec256 vector_293;
    int64 value_339;
    int64 value_340;
    uint128 *pointer_50;
    uint64 value_341;
    int64 i1;
    uint32 *pointer_51;
    int64 value_342;
    int64 value_343;
    int64 value_344;
    int64 value_345;
    char *text_21;
    void *pointer_52;
    void *pointer_53;
    void *pointer_54;
    double amount_60;
    int64 value_346;
    int64 value_347;
    uint64 value_348;
    int value_349;
    int64 (*value_350)();
    void *pointer_55;
    uint32 value_351;
    int value_352;
    int64 value_353;
    uint64 *pointer_56;
    void *pointer_57;
    void *pointer_58;
    void *pointer_59;
    uint32 value_354;
    int value_355;
    uint32 *pointer_60;
    uint64 *pointer_61;
    void *pointer_62;
    void *pointer_63;
    void *pointer_64;
    int value_356;
    int value_357;
    char *text_22;
    float *pointer_65;
    int64 value_358;
    int value_359;
    int value_360;
    int64 value_361;
    int64 value_362;
    int value_363;
    int64 value_364;
    int value_365;
    char *text_23;
    Vec128 vector_294;
    Vec128 vector_295;
    int value_366;
    int64 value_367;
    int128 wide_23;
    uint64 value_368;
    char *text_24;
    int value_369;
    int128 wide_24;
    uint64 value_370;
    char *text_25;
    uint64 value_371;
    int64 value_372;
    uint64 value_373;
    char *text_26;
    int value_374;
    int value_375;
    int value_376;
    int value_377;
    int64 value_378;
    void *pointer_66;
    void *pointer_67;
    void *pointer_68;
    int64 value_379;
    int64 *pointer_69;
    char *text_27;
    char *text_28;
    char *text_29;
    Vec128 vector_296;
    int value_380;
    int value_381;
    int *pointer_70;
    uint32 value_382;
    int64 value_383;
    uint32 value_384;
    int64 value_385;
    char *text_30;
    char *text_31;
    int value_386;
    int value_387;
    uint64 *pointer_71;
    int value_388;
    int value_389;
    int64 value_390;
    int kk;
    int64 value_391;
    Vec128 vector_297;
    float amount_61;
    int value_392;
    bool value_393;
    int value_394;
    int value_395;
    char value_396;
    int n;
    int64 value_397;
    Vec128 vector_298;
    int value_398;
    int64 value_399;
    uint64 value_400;
    int64 value_401;
    int value_402;
    int64 value_403;
    int value_404;
    int value_405;
    int value_406;
    uint32 value_407;
    int value_408;
    Vec128 vector_299;
    int value_409;
    char *text_32;
    uint64 *ptr;
    int64 value_410;
    int value_411;
    int64 value_412;
    int value_413;
    int value_414;
    int64 value_415;
    int64 value_416;
    int64 value_417;
    Vec128 vector_300;
    int32 value_418;
    int value_419;
    int64 value_420;
    int ii;
    int64 value_421;
    Vec128 vector_301;
    int value_422;
    char *text_33;
    int64 value_423;
    int64 value_424;
    int value_425;
    char *text_34;
    int64 value_426;
    Vec128 vector_302;
    int64 value_427;
    int value_428;
    int value_429;
    int value_430;
    uint64 *pointer_72;
    uint64 *pointer_73;
    int value_431;
    int64 value_432;
    char *text_35;
    uint32 value_433;
    int64 value_434;
    uint32 value_435;
    int64 value_436;
    int32 value_437;
    int64 value_438;
    uint64 value_439;
    uint32 value_440;
    int value_441;
    int64 value_442;
    uint32 value_443;
    int64 value_444;
    uint64 *pointer_74;
    int value_445;
    int value_446;
    int value_447;
    int64 value_448;
    int64 value_449;
    int64 value_450;
    Vec128 vector_303;
    Vec256 vector_304;
    char *text_36;
    int value_451;
    Vec128 vector_305;
    Vec256 vector_306;
    int64 value_452;
    int value_453;
    int64 value_454;
    int64 value_455;
    uint64 *pointer_75;
    uint32 value_456;
    Vec256 vector_307;
    int128 wide_25;
    int64 value_457;
    Vec128 vector_308;
    Vec256 vector_309;
    int value_458;
    int value_459;
    int value_460;
    uint32 value_461;
    uint32 value_462;
    int value_463;
    int value_464;
    uint32 value_465;
    uint32 value_466;
    uint32 value_467;
    Vec256 vector_310;
    Vec256 vector_311;
    Vec256 vector_312;
    Vec256 vector_313;
    Vec256 vector_314;
    Vec256 vector_315;
    Vec256 vector_316;
    Vec256 vector_317;
    Vec128 vector_318;
    int64 value_468;
    uint64 value_469;
    float amount_62;
    Vec128 vector_319;
    Vec128 vector_320;
    Vec128 vector_321;
    Vec256 s[34];

    // Never set in the original either: leftovers of the registers.
    memset_zero(vector_1);
    memset_zero(vector_2);
    memset_zero(vector_117);
    amount_51 = 0;
    amount_52 = 0;
    memset_zero(vector_283);
    result = 0xFFFFFFFFLL;
    if (*((uint64 *)&wide_1 + 1) > 0x7FFFFFFFu)
        return result;
    *((uint64 *)&wide_1 + 1) += wide_1;
    *(uint64 *)&s[0].m256_f32[4] = 0;
    s[1].m256_f32[4] = 0.0;
    s[5].m256_f32[6] = 0.0;
    *(uint128 *)&s[6].m256_f32[4] = wide_1;
    *(uint128 *)s[6].m256_f32 = wide_1;
    value_1 = 0;
    text_1 = (char *)wide_1;
    while (1) {
        if ((uint64)text_1 >= *((uint64 *)&wide_1 + 1)) {
            value_2 = 0;
        } else {
            *(uint64 *)s[6].m256_f32 = text_1 + 1;
            value_2 = *text_1++;
        }
        if (value_2 != data_cfa90[value_1])
            break;
        if (++value_1 == 8) {
            *(uint64 *)s[6].m256_f32 = wide_1;
            *(uint64 *)&s[6].m256_f32[2] = *(uint64 *)&s[6].m256_f32[6];
            *(uint64 *)vector_310.m256_f32 = s;
            if ((uint32)stbi__parse_png_file(&vector_310, 0, 4, amount_1)) {
                if (LOW_INT32(vector_311.m256_f32[0]) < 9) {
                    pointer_1 = *(uint64 **)vector_310.m256_f32;
                    value_3 = 8;
                    value_4 = *(uint32 *)(*(uint64 *)vector_310.m256_f32 + 12LL);
                    if (value_4 == 4) {
                        text_2 = *(char **)&vector_310.m256_f32[6];
                        goto LABEL_324;
                    }
                    text_27 = *(char **)&vector_310.m256_f32[6];
                    if (*(uint64 *)&vector_310.m256_f32[6]) {
                        text = "outofmem";
                        value_380 = **(uint32 **)vector_310.m256_f32;
                        if (**(uint32 **)vector_310.m256_f32 > 0x1FFFFFFFu)
                            goto LABEL_403;
                        value_154 = *(uint32 *)(*(uint64 *)vector_310.m256_f32 + 4LL);
                        if ((int)value_154 < 0)
                            goto LABEL_403;
                        if (!*(uint32 *)(*(uint64 *)vector_310.m256_f32 + 4LL)) {
                            text_2 = *(char **)&vector_310.m256_f32[6];
                            text_31 = (char *)malloc(0);
                            if (text_31) {
                                value_3 = 8;
                                goto LABEL_705;
                            }
                            goto LABEL_720;
                        }
                        value_155 = 4 * value_380;
                        if (0x7FFFFFFF / (uint32)value_154 < 4 * value_380 ||
                            (text_31 = (char *)malloc((uint32)(value_154 * value_155))) == 0) {
                        LABEL_403:
                            text_2 = text_27;
                            goto LABEL_720;
                        }
                        value_156 = 8 * value_4 + 4;
                        if (value_156 <= 0x1C) {
                            value_157 = 269488128;
                            if (_bittest(&value_157, value_156)) {
                                value_158 = -1;
                                vector_4 = v_pbroadcastw((Vec128)0xFFu);
                                vector_5.m256i_i64[0] = 0xE0C0A0806040200LL;
                                vector_5.m256i_i64[1] = 0xE0C0A0806040200LL;
                                vector_5.m256i_i64[2] = 0xE0C0A0806040200LL;
                                vector_5.m256i_i64[3] = 0xE0C0A0806040200LL;
                                vector_6.m256i_i64[0] = 0xE0C0A0806040200LL;
                                vector_6.m256i_i64[1] = 0xE0C0A0806040200LL;
                                vector_6.m256i_i64[2] = 0xE0C0A0806040200LL;
                                vector_6.m256i_i64[3] = 0xE0C0A0806040200LL;
                                vector_7.m256i_i64[0] = 0xF0D0B0907050301LL;
                                vector_7.m256i_i64[1] = 0xF0D0B0907050301LL;
                                vector_7.m256i_i64[2] = 0xF0D0B0907050301LL;
                                vector_7.m256i_i64[3] = 0xF0D0B0907050301LL;
                                vector_8.m256i_i64[0] = 0xF0D0B0907050301LL;
                                vector_8.m256i_i64[1] = 0xF0D0B0907050301LL;
                                vector_8.m256i_i64[2] = 0xF0D0B0907050301LL;
                                vector_8.m256i_i64[3] = 0xF0D0B0907050301LL;
                                vector_9 = (Vec128)block_cfcc0;
                                *(uint128 *)vector_10.m256i_i8 = block_cff10;
                                *(uint128 *)&vector_10.m256i_u64[2] = block_cff10;
                                wide_6 = block_cfcc0;
                                wide_7 = block_cfcc0;
                                vector_11 = v_pbroadcastb((Vec128)0xFFu);
                                vector_12.m128i_i32[0] = 0x1000000;
                                vector_12.m128i_i32[1] = 0x1000000;
                                vector_12.m128i_i32[2] = 0x1000000;
                                vector_12.m128i_i32[3] = 0x1000000;
                                pointer_72 = pointer_1;
                                vector_13 = v_pcmpeqd(vector_1, vector_1);
                                vector_14 = v256_pcmpeqd(vector_2, vector_2);
                                value_426 = value_154;
                                if (value_380 - 2 < -1)
                                    value_158 = value_380 - 2;
                                value_159 = value_380 * value_4;
                                value_160 = (uint32)(value_380 - value_158 - 2);
                                value_407 = value_380 - value_158 - 2;
                                value_421 = (int64)&text_31[4 * value_160 + 4];
                                value_449 = value_160 + 1;
                                value_161 = (value_160 + 1) & 0xFFFFFFFFFFFFFFE0LL;
                                value_400 = value_161;
                                value_445 = value_380 - 1 - value_161;
                                *(uint64 *)vector_309.m256_f32 = &text_27[value_160 + 1];
                                value_162 = (value_160 + 1) & 0x1FFFFFFF0LL;
                                value_423 = (int64)&text_27[3 * value_160 + 3];
                                value_163 = 0;
                                value_436 = 3 * value_161;
                                *(uint64 *)&wide_25 = &text_27[2 * value_160 + 2];
                                value_416 = value_162;
                                value_434 = (value_160 + 1) & 0x1FFFFFF80LL;
                                LOW32(value_457) = value_380 - 1 - value_434;
                                value_164 = 4 * value_161;
                                value_403 = 4 * value_162;
                                value_165 = 2 * value_161;
                                value_166 = 0;
                                value_411 = value_380 - 1 - value_162;
                                value_432 = value_164;
                                value_454 = value_165;
                                value_438 = 3 * value_162;
                                vector_318.m128_u64[0] = 4 * value_434;
                                vector_308.m128i_i64[0] = 2 * value_162;
                                value_167 = 0;
                                while (1) {
                                    value_168 = value_159;
                                    value_169 = (uint32)(value_167 * value_155);
                                    value_170 = (uint32)(value_167 * value_159);
                                    text_11 = &text_27[value_166];
                                    text_12 = &text_31[value_163];
                                    text_13 = &text_31[(uint32)(4 * value_167 * value_380)];
                                    text_14 = &text_27[(uint32)(value_4 * value_167 * value_380)];
                                    if (8 * value_4 == 16) {
                                        if (value_380) {
                                            if (value_407 < 0xF || (uint64)&text_31[value_169] < value_170 + (int64)wide_25 &&
                                                                       (uint64)&text_27[value_170] < value_421 + value_169) {
                                                value_172 = value_380 - 1;
                                                goto LABEL_355;
                                            }
                                            if (value_407 >= 0x1F) {
                                                value_182 = 0;
                                                do {
                                                    vector_15 = *(Vec256 *)&text_11[2 * value_182];
                                                    vector_16 = *(Vec256 *)&text_11[2 * value_182 + 32];
                                                    vector_17 = v256_pshufb(vector_15, vector_6);
                                                    vector_18 = v256_pblendd(v256_pshufb(vector_15, vector_8),
                                                                             v256_pshufb(vector_16, vector_7), 204);
                                                    vector_19 =
                                                        v256_permq(v256_pblendd(vector_17, v256_pshufb(vector_16, vector_5), 204), 216);
                                                    vector_20 = v256_permq(vector_18, 216);
                                                    vector_21 = v256_punpcklbw(vector_19, vector_20);
                                                    vector_22 = v256_punpcklbw(vector_19, vector_19);
                                                    vector_23 = v256_punpckhbw(vector_19, vector_19);
                                                    vector_24 = v256_punpckhbw(vector_19, vector_20);
                                                    vector_25 = v256_punpcklwd(vector_22, vector_21);
                                                    vector_26 = v256_punpckhwd(vector_22, vector_21);
                                                    vector_27 = v256_punpcklwd(vector_23, vector_24);
                                                    vector_28 = v256_punpckhwd(vector_23, vector_24);
                                                    *(uint128 *)&text_12[4 * value_182 + 32] = *(uint128 *)vector_27.m256i_i8;
                                                    *(uint128 *)&text_12[4 * value_182 + 48] = *(uint128 *)vector_28.m256i_i8;
                                                    vector_8.m256i_i64[0] = 0xF0D0B0907050301LL;
                                                    vector_8.m256i_i64[1] = 0xF0D0B0907050301LL;
                                                    vector_8.m256i_i64[2] = 0xF0D0B0907050301LL;
                                                    vector_8.m256i_i64[3] = 0xF0D0B0907050301LL;
                                                    *(uint128 *)&text_12[4 * value_182] = *(uint128 *)vector_25.m256i_i8;
                                                    *(uint128 *)&text_12[4 * value_182 + 16] = *(uint128 *)vector_26.m256i_i8;
                                                    *(Vec256 *)&text_12[4 * value_182 + 96] = v256_perm2i128(vector_27, vector_28, 49);
                                                    *(Vec256 *)&text_12[4 * value_182 + 64] = v256_perm2i128(vector_25, vector_26, 49);
                                                    value_182 += 32;
                                                } while (value_400 != value_182);
                                                vector_9 = (Vec128)block_cfcc0;
                                                wide_6 = block_cfcc0;
                                                wide_7 = block_cfcc0;
                                                if (value_449 == value_400)
                                                    goto LABEL_344;
                                                value_178 = value_400;
                                                value_177 = value_416;
                                                if ((value_449 & 0x10) == 0) {
                                                    vector_9 = (Vec128)block_cfcc0;
                                                    wide_6 = block_cfcc0;
                                                    wide_7 = block_cfcc0;
                                                    text_14 += value_454;
                                                    text_13 += value_432;
                                                    value_172 = value_445;
                                                LABEL_355:
                                                    value_173 = 0;
                                                    do {
                                                        value_174 = text_14[value_173];
                                                        text_13[2 * value_173 + 2] = value_174;
                                                        text_13[2 * value_173 + 1] = value_174;
                                                        text_13[2 * value_173] = value_174;
                                                        text_13[2 * value_173 + 3] = text_14[value_173 + 1];
                                                        value_173 += 2;
                                                        --value_172;
                                                    } while (value_172 >= 0);
                                                    goto LABEL_344;
                                                }
                                            } else {
                                                value_177 = value_416;
                                                value_178 = 0;
                                            }
                                            text_13 += value_403;
                                            text_14 += vector_308.m128i_i64[0];
                                            do {
                                                vector_29 = *(Vec128 *)&text_11[2 * value_178];
                                                vector_30 = *(Vec128 *)&text_11[2 * value_178 + 16];
                                                vector_31 = v_packuswb((Vec128)(*(uint128 *)&vector_29 & *(uint128 *)&vector_4),
                                                                       (Vec128)(*(uint128 *)&vector_30 & *(uint128 *)&vector_4));
                                                vector_32 = v_punpcklbw(vector_31, vector_31);
                                                vector_33 = v_punpckhbw(vector_31, vector_31);
                                                *(Vec128 *)&text_12[4 * value_178 + 32] = v_punpcklwd(vector_33, vector_30);
                                                *(Vec128 *)&text_12[4 * value_178 + 48] = v_punpckhwd(vector_33, vector_30);
                                                *(Vec128 *)&text_12[4 * value_178] = v_punpcklwd(vector_32, vector_29);
                                                *(Vec128 *)&text_12[4 * value_178 + 16] = v_punpckhwd(vector_32, vector_29);
                                                value_178 += 16LL;
                                            } while (value_177 != value_178);
                                            vector_9 = (Vec128)block_cfcc0;
                                            wide_6 = block_cfcc0;
                                            wide_7 = block_cfcc0;
                                            value_172 = value_411;
                                            if (value_449 == value_177)
                                                goto LABEL_344;
                                            goto LABEL_355;
                                        }
                                    } else if (8 * value_4 == 24) {
                                        if (value_380) {
                                            if (value_407 < 0xF) {
                                                value_171 = value_380 - 1;
                                                goto LABEL_392;
                                            }
                                            if ((uint64)&text_31[value_169] < value_170 + value_423 &&
                                                (uint64)&text_27[value_170] < value_421 + value_169) {
                                                value_171 = value_380 - 1;
                                                goto LABEL_392;
                                            }
                                            if (value_407 >= 0x1F) {
                                                value_183 = 0;
                                                *(uint128 *)vector_34.m256i_i8 = wide_6;
                                                *(uint128 *)&vector_34.m256i_u64[2] = wide_7;
                                                do {
                                                    *(uint128 *)vector_35.m256i_i8 = *(uint128 *)text_11;
                                                    *(uint128 *)vector_36.m256i_i8 = *((uint128 *)text_11 + 1);
                                                    *(uint128 *)vector_37.m256i_i8 = *((uint128 *)text_11 + 2);
                                                    *(uint128 *)&vector_35.m256i_u64[2] = *((uint128 *)text_11 + 3);
                                                    *(uint128 *)&vector_36.m256i_u64[2] = *((uint128 *)text_11 + 4);
                                                    *(uint128 *)&vector_37.m256i_u64[2] = *((uint128 *)text_11 + 5);
                                                    text_11 += 96;
                                                    vector_38 = v256_pshufb(vector_35, vector_10);
                                                    vector_39 = v256_pshufb(vector_37, vector_10);
                                                    vector_40 = v256_pshufb(vector_36, vector_10);
                                                    vector_41 = v256_palignr(vector_38, vector_39, 11);
                                                    vector_42 = v256_palignr(vector_40, vector_38, 11);
                                                    vector_43 = v256_palignr(vector_39, vector_40, 11);
                                                    vector_44 = v256_palignr(vector_43, vector_41, 11);
                                                    vector_45 = v256_palignr(vector_41, vector_42, 11);
                                                    vector_46 = v256_pblendvb(vector_43, vector_42, vector_34);
                                                    vector_47 = v256_palignr(vector_45, vector_45, 10);
                                                    vector_48 = v256_punpcklbw(vector_44, vector_14);
                                                    vector_49 = v256_punpckhbw(vector_44, vector_14);
                                                    vector_50 = v256_punpcklbw(vector_47, vector_42);
                                                    vector_51 = v256_punpckhbw(vector_47, vector_46);
                                                    vector_52 = v256_punpcklwd(vector_50, vector_48);
                                                    vector_53 = v256_punpckhwd(vector_50, vector_48);
                                                    vector_54 = v256_punpcklwd(vector_51, vector_49);
                                                    vector_55 = v256_punpckhwd(vector_51, vector_49);
                                                    *(uint128 *)&text_12[4 * value_183 + 32] = *(uint128 *)vector_54.m256i_i8;
                                                    *(uint128 *)&text_12[4 * value_183 + 48] = *(uint128 *)vector_55.m256i_i8;
                                                    *(uint128 *)&text_12[4 * value_183] = *(uint128 *)vector_52.m256i_i8;
                                                    *(uint128 *)&text_12[4 * value_183 + 16] = *(uint128 *)vector_53.m256i_i8;
                                                    *(Vec256 *)&text_12[4 * value_183 + 96] = v256_perm2i128(vector_54, vector_55, 49);
                                                    *(Vec256 *)&text_12[4 * value_183 + 64] = v256_perm2i128(vector_52, vector_53, 49);
                                                    value_183 += 32;
                                                } while (value_400 != value_183);
                                                wide_6 = *(uint128 *)vector_34.m256i_i8;
                                                wide_7 = *(uint128 *)&vector_34.m256i_u64[2];
                                                vector_8.m256i_i64[0] = 0xF0D0B0907050301LL;
                                                vector_8.m256i_i64[1] = 0xF0D0B0907050301LL;
                                                vector_8.m256i_i64[2] = 0xF0D0B0907050301LL;
                                                vector_8.m256i_i64[3] = 0xF0D0B0907050301LL;
                                                vector_9 = (Vec128)block_cfcc0;
                                                vector_4 = v_pbroadcastw((Vec128)0xFFu);
                                                if (value_449 == value_400)
                                                    goto LABEL_344;
                                                value_180 = value_400;
                                                value_179 = value_416;
                                                if ((value_449 & 0x10) == 0) {
                                                    text_14 += value_436;
                                                    text_13 += value_432;
                                                    value_171 = value_445;
                                                    do {
                                                    LABEL_392:
                                                        *text_13 = *text_14;
                                                        text_13[1] = text_14[1];
                                                        value_184 = text_14[2];
                                                        text_14 += 3;
                                                        text_13[2] = value_184;
                                                        text_13[3] = -1;
                                                        text_13 += 4;
                                                        --value_171;
                                                    } while (value_171 >= 0);
                                                    goto LABEL_344;
                                                }
                                            } else {
                                                value_179 = value_416;
                                                value_180 = 0;
                                            }
                                            text_13 += value_403;
                                            text_14 += value_438;
                                            pointer_30 = (Vec128 *)&text_27[3 * value_180 + value_166];
                                            do {
                                                vector_56 = *pointer_30;
                                                vector_57 = pointer_30[1];
                                                vector_58 = pointer_30[2];
                                                pointer_30 += 3;
                                                vector_59 = v_pshufb(vector_56, (Vec128)block_cff10);
                                                vector_60 = v_pshufb(vector_58, (Vec128)block_cff10);
                                                vector_61 = v_pshufb(vector_57, (Vec128)block_cff10);
                                                vector_62 = v_palignr(vector_59, vector_60, 11);
                                                vector_63 = v_palignr(vector_61, vector_59, 11);
                                                vector_64 = v_palignr(vector_60, vector_61, 11);
                                                vector_65 = v_palignr(vector_64, vector_62, 11);
                                                vector_66 = v_palignr(vector_62, vector_63, 11);
                                                vector_67 = v_pblendvb(vector_64, vector_63, vector_9);
                                                vector_68 = v_palignr(vector_66, vector_66, 10);
                                                vector_69 = v_punpcklbw(vector_68, vector_63);
                                                vector_70 = v_punpckhbw(vector_68, vector_67);
                                                vector_71 = v_punpcklbw(vector_65, vector_13);
                                                vector_72 = v_punpckhbw(vector_65, vector_13);
                                                *(Vec128 *)&text_12[4 * value_180] = v_punpcklwd(vector_69, vector_71);
                                                vector_9 = (Vec128)block_cfcc0;
                                                *(Vec128 *)&text_12[4 * value_180 + 48] = v_punpckhwd(vector_70, vector_72);
                                                *(Vec128 *)&text_12[4 * value_180 + 32] = v_punpcklwd(vector_70, vector_72);
                                                *(Vec128 *)&text_12[4 * value_180 + 16] = v_punpckhwd(vector_69, vector_71);
                                                value_180 += 16LL;
                                            } while (value_179 != value_180);
                                            wide_6 = block_cfcc0;
                                            wide_7 = block_cfcc0;
                                            value_171 = value_411;
                                            if (value_449 == value_179)
                                                goto LABEL_344;
                                            goto LABEL_392;
                                        }
                                    } else if (value_380) {
                                        if (value_407 < 0xF || (uint64)&text_31[value_169] < value_170 + *(uint64 *)vector_309.m256_f32 &&
                                                                   (uint64)&text_27[value_170] < value_421 + value_169) {
                                            value_175 = value_380 - 1;
                                            goto LABEL_363;
                                        }
                                        if (value_407 >= 0x7F) {
                                            value_185 = (int64)&text_31[value_163 + 384];
                                            value_186 = 0;
                                            value_187 = (int64)&text_27[value_166 + 96];
                                            do {
                                                vector_73 = *(Vec256 *)&text_27[value_166 + value_186];
                                                vector_74 = *(Vec256 *)(value_187 + value_186 - 64);
                                                vector_75 = *(Vec256 *)(value_187 + value_186 - 32);
                                                vector_76 = AT(Vec256, value_187, value_186);
                                                vector_77 = v256_punpcklbw(vector_73, vector_73);
                                                vector_78 = v256_punpcklbw(vector_73, vector_14);
                                                vector_79 = v256_punpckhbw(vector_73, vector_73);
                                                vector_80 = v256_punpckhbw(vector_73, vector_14);
                                                vector_81 = v256_punpcklwd(vector_77, vector_78);
                                                vector_82 = v256_punpckhwd(vector_77, vector_78);
                                                vector_83 = v256_punpcklwd(vector_79, vector_80);
                                                vector_84 = v256_punpckhwd(vector_79, vector_80);
                                                wide_8 = *(uint128 *)vector_83.m256i_i8;
                                                wide_9 = *(uint128 *)vector_84.m256i_i8;
                                                vector_85 = v256_perm2i128(vector_83, vector_84, 49);
                                                vector_86 = v256_punpcklbw(vector_74, vector_14);
                                                *(uint128 *)(value_185 + 4 * value_186 - 352) = wide_8;
                                                *(uint128 *)(value_185 + 4 * value_186 - 352 + 16) = wide_9;
                                                *(uint128 *)&text_31[4 * value_186 + value_163] = *(uint128 *)vector_81.m256i_i8;
                                                *(uint128 *)&text_31[4 * value_186 + 16 + value_163] = *(uint128 *)vector_82.m256i_i8;
                                                *(Vec256 *)(value_185 + 4 * value_186 - 288) = vector_85;
                                                *(Vec256 *)(value_185 + 4 * value_186 - 320) = v256_perm2i128(vector_81, vector_82, 49);
                                                vector_87 = v256_punpcklbw(vector_74, vector_74);
                                                vector_88 = v256_punpckhbw(vector_74, vector_74);
                                                vector_89 = v256_punpckhbw(vector_74, vector_14);
                                                vector_90 = v256_punpcklwd(vector_87, vector_86);
                                                vector_91 = v256_punpckhwd(vector_87, vector_86);
                                                vector_92 = v256_punpcklwd(vector_88, vector_89);
                                                vector_93 = v256_punpckhwd(vector_88, vector_89);
                                                *(uint128 *)vector_81.m256i_i8 = *(uint128 *)vector_92.m256i_i8;
                                                *(uint128 *)&vector_81.m256i_u64[2] = *(uint128 *)vector_93.m256i_i8;
                                                vector_94 = v256_perm2i128(vector_92, vector_93, 49);
                                                vector_95 = v256_punpckhbw(vector_75, vector_14);
                                                *(uint128 *)(value_185 + 4 * value_186 - 256) = *(uint128 *)vector_90.m256i_i8;
                                                *(uint128 *)(value_185 + 4 * value_186 - 256 + 16) = *(uint128 *)vector_91.m256i_i8;
                                                vector_96 = v256_punpcklbw(vector_75, vector_14);
                                                *(Vec256 *)(value_185 + 4 * value_186 - 224) = vector_81;
                                                *(Vec256 *)(value_185 + 4 * value_186 - 160) = vector_94;
                                                *(Vec256 *)(value_185 + 4 * value_186 - 192) = v256_perm2i128(vector_90, vector_91, 49);
                                                vector_97 = v256_punpcklbw(vector_75, vector_75);
                                                vector_98 = v256_punpckhbw(vector_75, vector_75);
                                                vector_99 = v256_punpcklwd(vector_97, vector_96);
                                                vector_100 = v256_punpckhwd(vector_97, vector_96);
                                                vector_101 = v256_punpcklwd(vector_98, vector_95);
                                                vector_102 = v256_punpckhwd(vector_98, vector_95);
                                                *(uint128 *)vector_81.m256i_i8 = *(uint128 *)vector_101.m256i_i8;
                                                *(uint128 *)&vector_81.m256i_u64[2] = *(uint128 *)vector_102.m256i_i8;
                                                vector_103 = v256_perm2i128(vector_101, vector_102, 49);
                                                vector_104 = v256_punpcklbw(vector_76, vector_14);
                                                *(uint128 *)(value_185 + 4 * value_186 - 128) = *(uint128 *)vector_99.m256i_i8;
                                                *(uint128 *)(value_185 + 4 * value_186 - 128 + 16) = *(uint128 *)vector_100.m256i_i8;
                                                vector_105 = v256_punpckhbw(vector_76, vector_14);
                                                *(Vec256 *)(value_185 + 4 * value_186 - 96) = vector_81;
                                                *(Vec256 *)(value_185 + 4 * value_186 - 32) = vector_103;
                                                *(Vec256 *)(value_185 + 4 * value_186 - 64) = v256_perm2i128(vector_99, vector_100, 49);
                                                vector_106 = v256_punpcklbw(vector_76, vector_76);
                                                vector_107 = v256_punpckhbw(vector_76, vector_76);
                                                vector_108 = v256_punpcklwd(vector_106, vector_104);
                                                vector_109 = v256_punpcklwd(vector_107, vector_105);
                                                vector_110 = v256_punpckhwd(vector_107, vector_105);
                                                vector_111 = v256_punpckhwd(vector_106, vector_104);
                                                *(uint128 *)(value_185 + 4 * value_186 + 32) = *(uint128 *)vector_109.m256i_i8;
                                                *(uint128 *)(value_185 + 4 * value_186 + 48) = *(uint128 *)vector_110.m256i_i8;
                                                *(uint128 *)(value_185 + 4 * value_186) = *(uint128 *)vector_108.m256i_i8;
                                                *(uint128 *)(value_185 + 4 * value_186 + 16) = *(uint128 *)vector_111.m256i_i8;
                                                *(Vec256 *)(value_185 + 4 * value_186 + 96) = v256_perm2i128(vector_109, vector_110, 49);
                                                *(Vec256 *)(value_185 + 4 * value_186 + 64) = v256_perm2i128(vector_108, vector_111, 49);
                                                value_186 += 128;
                                            } while (value_434 != value_186);
                                            vector_5.m256i_i64[0] = 0xE0C0A0806040200LL;
                                            vector_5.m256i_i64[1] = 0xE0C0A0806040200LL;
                                            vector_5.m256i_i64[2] = 0xE0C0A0806040200LL;
                                            vector_5.m256i_i64[3] = 0xE0C0A0806040200LL;
                                            vector_6.m256i_i64[0] = 0xE0C0A0806040200LL;
                                            vector_6.m256i_i64[1] = 0xE0C0A0806040200LL;
                                            vector_6.m256i_i64[2] = 0xE0C0A0806040200LL;
                                            vector_6.m256i_i64[3] = 0xE0C0A0806040200LL;
                                            vector_7.m256i_i64[0] = 0xF0D0B0907050301LL;
                                            vector_7.m256i_i64[1] = 0xF0D0B0907050301LL;
                                            vector_7.m256i_i64[2] = 0xF0D0B0907050301LL;
                                            vector_7.m256i_i64[3] = 0xF0D0B0907050301LL;
                                            vector_8.m256i_i64[0] = 0xF0D0B0907050301LL;
                                            vector_8.m256i_i64[1] = 0xF0D0B0907050301LL;
                                            vector_8.m256i_i64[2] = 0xF0D0B0907050301LL;
                                            vector_8.m256i_i64[3] = 0xF0D0B0907050301LL;
                                            vector_9 = (Vec128)block_cfcc0;
                                            wide_6 = block_cfcc0;
                                            wide_7 = block_cfcc0;
                                            if (value_449 == value_434)
                                                goto LABEL_344;
                                            value_181 = value_434;
                                            if ((value_449 & 0x70) == 0) {
                                                vector_9 = (Vec128)block_cfcc0;
                                                wide_6 = block_cfcc0;
                                                wide_7 = block_cfcc0;
                                                text_13 += vector_318.m128_u64[0];
                                                value_175 = value_457;
                                                text_14 += value_434;
                                            LABEL_363:
                                                value_176 = 0;
                                                do {
                                                    *(uint32 *)&text_13[4 * value_176] =
                                                        v_pshufb(v_pinsrb(vector_11, (Vec128)(uint8)text_14[value_176], 0), vector_12)
                                                            .m128i_u32[0];
                                                    ++value_176;
                                                    --value_175;
                                                } while (value_175 >= 0);
                                                goto LABEL_344;
                                            }
                                        } else {
                                            value_181 = 0;
                                        }
                                        text_13 += value_403;
                                        text_14 += value_416;
                                        do {
                                            vector_112 = *(Vec128 *)&text_11[value_181];
                                            vector_113 = v_punpcklbw(vector_112, vector_112);
                                            vector_114 = v_punpcklbw(vector_112, vector_13);
                                            vector_115 = v_punpckhbw(vector_112, vector_112);
                                            vector_116 = v_punpckhbw(vector_112, vector_13);
                                            *(Vec128 *)&text_12[4 * value_181 + 48] = v_punpckhwd(vector_115, vector_116);
                                            *(Vec128 *)&text_12[4 * value_181 + 32] = v_punpcklwd(vector_115, vector_116);
                                            *(Vec128 *)&text_12[4 * value_181 + 16] = v_punpckhwd(vector_113, vector_114);
                                            *(Vec128 *)&text_12[4 * value_181] = v_punpcklwd(vector_113, vector_114);
                                            value_181 += 16;
                                        } while (value_416 != value_181);
                                        vector_9 = (Vec128)block_cfcc0;
                                        wide_6 = block_cfcc0;
                                        wide_7 = block_cfcc0;
                                        value_175 = value_411;
                                        if (value_449 == value_416)
                                            goto LABEL_344;
                                        goto LABEL_363;
                                    }
                                LABEL_344:
                                    value_155 = 4 * value_380;
                                    ++value_167;
                                    value_159 = value_168;
                                    value_166 += value_168;
                                    value_163 += 4 * value_380;
                                    if (value_167 == value_426) {
                                        text_2 = text_27;
                                        pointer_1 = pointer_72;
                                        value_3 = 8;
                                        goto LABEL_705;
                                    }
                                }
                            }
                        }
                        text_2 = text_27;
                    LABEL_719:
                        free(text_2);
                        text_2 = text_31;
                        text = "unsupported";
                    LABEL_720:
                        free(text_2);
                        stbi__g_failure_reason = (int64)text;
                    }
                LABEL_721:
                    *((uint32 *)pointer_1 + 3) = 4;
                    return 0xFFFFFFFFLL;
                }
                if (LOW32(vector_311.m256_f32[0]) != 16)
                    return 0xFFFFFFFFLL;
                pointer_1 = *(uint64 **)vector_310.m256_f32;
                text_2 = *(char **)&vector_310.m256_f32[6];
                value_3 = 16;
                value_151 = *(uint32 *)(*(uint64 *)vector_310.m256_f32 + 12LL);
                if (value_151 == 4) {
                LABEL_324:
                    vector_3 = (Vec128)*pointer_1;
                    pointer_29 = 0;
                    goto LABEL_325;
                }
                if (!*(uint64 *)&vector_310.m256_f32[6])
                    goto LABEL_721;
                text = "outofmem";
                value_381 = **(uint32 **)vector_310.m256_f32;
                if (**(uint32 **)vector_310.m256_f32 > 0x1FFFFFFFu)
                    goto LABEL_720;
                value_188 = *(uint32 *)(*(uint64 *)vector_310.m256_f32 + 4LL);
                if ((int)value_188 < 0)
                    goto LABEL_720;
                value_189 = 4 * value_381;
                if (*(uint32 *)(*(uint64 *)vector_310.m256_f32 + 4LL)) {
                    if (0x7FFFFFFF / (uint32)value_188 < value_189 || (uint32)value_188 * value_189 > 0x3FFFFFFF)
                        goto LABEL_720;
                }
                text_31 = (char *)malloc((uint32)(8 * value_188 * value_381));
                if (!text_31)
                    goto LABEL_720;
                if (!value_188) {
                LABEL_704:
                    value_3 = 16;
                LABEL_705:
                    free(text_2);
                    text_2 = text_31;
                    *((uint32 *)pointer_1 + 3) = 4;
                    goto LABEL_324;
                }
                value_190 = 8 * value_151 + 4;
                if (value_190 > 0x1C)
                    goto LABEL_719;
                value_191 = 269488128;
                if (!_bittest(&value_191, value_190))
                    goto LABEL_719;
                value_192 = -1;
                value_451 = value_151;
                vector_118.m128i_i64[0] = 0xD0C090805040100LL;
                vector_118.m128i_i64[1] = 0xD0C090805040100LL;
                vector_119.m256i_i64[0] = 0x1D1C191815141110LL;
                vector_119.m256i_i64[1] = 0x1D1C191815141110LL;
                vector_119.m256i_i64[2] = 0x1D1C191815141110LL;
                vector_119.m256i_i64[3] = 0x1D1C191815141110LL;
                vector_120 = v_pbroadcastb((Vec128)0xFFu);
                pointer_73 = pointer_1;
                vector_121 = v_pcmpeqd(vector_117, vector_117);
                text_28 = text_2;
                value_391 = value_188;
                value_193 = value_381 - 1;
                if (value_381 - 2 < -1)
                    value_192 = value_381 - 2;
                value_194 = value_381 * value_151;
                value_195 = 0;
                value_196 = 0;
                value_397 = (uint32)(value_381 - value_192 - 2);
                value_408 = value_194;
                *(uint64 *)vector_309.m256_f32 = &text_2[2 * value_397 + 2];
                value_417 = value_397 + 1;
                value_450 = (int64)&text_31[8 * value_397 + 8];
                value_424 = (int64)&text_2[4 * value_397 + 4];
                *(uint64 *)&wide_25 = &text_2[6 * value_397 + 6];
                value_412 = (value_397 + 1) & 0x1FFFFFFF8LL;
                value_439 = (value_397 + 1) & 0xFFFFFFFFFFFFFFE0LL;
                value_404 = value_193 - ((value_397 + 1) & 0xFFFFFFF8);
                value_197 = 4 * value_381;
                vector_308.m128i_i32[0] = value_193 - ((value_397 + 1) & 0xFFFFFFE0);
                vector_122.m128i_i64[1] = 0;
                value_401 = 8 * value_412;
                text_35 = text_2 + 48;
                while (2) {
                    value_198 = value_196;
                    value_199 = (uint32)(vector_122.m128i_i32[2] * value_194);
                    value_200 = (uint32)(vector_122.m128i_i32[2] * value_197);
                    pointer_31 = (Vec128 *)&text_28[2 * value_196];
                    text_15 = &text_31[2 * value_195];
                    text_16 = &text_31[8 * vector_122.m128i_i32[2] * value_381];
                    text_17 = &text_28[2 * value_451 * vector_122.m128i_i32[2] * value_381];
                    if (value_190 != 20) {
                        if (value_190 != 28) {
                            if (!value_381)
                                goto LABEL_417;
                            if ((uint32)value_397 >= 0x1F &&
                                ((uint64)&text_31[2 * value_200] >= *(uint64 *)vector_309.m256_f32 + 2 * value_199 ||
                                 (uint64)&text_28[2 * value_199] >= value_450 + 2 * value_200)) {
                                text_16 += 8 * ((value_397 + 1) & 0xFFFFFFFFFFFFFFE0LL);
                                text_17 += 2 * ((value_397 + 1) & 0xFFFFFFFFFFFFFFE0LL);
                                value_208 = 0;
                                text_18 = &text_35[2 * value_196];
                                value_209 = (int64)&text_31[2 * value_195 + 192];
                                do {
                                    *(uint128 *)vector_126.m256i_i8 = *(uint128 *)&text_18[2 * value_208 - 48];
                                    *(uint128 *)&vector_126.m256i_u64[2] = *(uint128 *)vector_126.m256i_i8;
                                    *(uint128 *)vector_127.m256i_i8 = *(uint128 *)&text_18[2 * value_208 - 16];
                                    *(uint128 *)&vector_127.m256i_u64[2] = *(uint128 *)vector_127.m256i_i8;
                                    *(uint128 *)vector_128.m256i_i8 = *(uint128 *)vector_126.m256i_i8;
                                    *(Vec128 *)&vector_128.m256i_u64[2] = vector_121;
                                    vector_129 = v256_pblendd(v256_pshufb(v256_permq(vector_126, 136), (Vec256)block_dbec0),
                                                              v256_pshufb(v256_permq(vector_128, 136), (Vec256)block_dbea0), 170);
                                    *(uint128 *)vector_130.m256i_i8 = *(uint128 *)&text_18[2 * value_208 - 32];
                                    *(uint128 *)&vector_130.m256i_u64[2] = *(uint128 *)vector_130.m256i_i8;
                                    vector_131 = v256_pblendd(v256_pshufb(v256_permq(vector_126, 221), (Vec256)block_dbec0),
                                                              v256_pshufb(v256_permq(vector_128, 221), (Vec256)block_dbea0), 170);
                                    *(uint128 *)vector_126.m256i_i8 = *(uint128 *)&text_18[2 * value_208];
                                    *(uint128 *)&vector_126.m256i_u64[2] = *(uint128 *)vector_126.m256i_i8;
                                    *(Vec256 *)(value_209 + 8 * value_208 - 160) = vector_131;
                                    *(Vec256 *)&text_31[8 * value_208 + 2 * value_195] = vector_129;
                                    *(uint128 *)vector_131.m256i_i8 = *(uint128 *)vector_130.m256i_i8;
                                    *(Vec128 *)&vector_131.m256i_u64[2] = vector_121;
                                    vector_132 = v256_permq(vector_131, 136);
                                    *(Vec256 *)(value_209 + 8 * value_208 - 96) =
                                        v256_pblendd(v256_pshufb(v256_permq(vector_130, 221), (Vec256)block_dbec0),
                                                     v256_pshufb(v256_permq(vector_131, 221), (Vec256)block_dbea0), 170);
                                    *(uint128 *)vector_131.m256i_i8 = *(uint128 *)vector_127.m256i_i8;
                                    *(Vec128 *)&vector_131.m256i_u64[2] = vector_121;
                                    *(Vec256 *)(value_209 + 8 * value_208 - 128) =
                                        v256_pblendd(v256_pshufb(v256_permq(vector_130, 136), (Vec256)block_dbec0),
                                                     v256_pshufb(vector_132, (Vec256)block_dbea0), 170);
                                    vector_133 = v256_pshufb(v256_permq(vector_131, 136), (Vec256)block_dbea0);
                                    *(Vec256 *)(value_209 + 8 * value_208 - 32) =
                                        v256_pblendd(v256_pshufb(v256_permq(vector_127, 221), (Vec256)block_dbec0),
                                                     v256_pshufb(v256_permq(vector_131, 221), (Vec256)block_dbea0), 170);
                                    *(uint128 *)vector_131.m256i_i8 = *(uint128 *)vector_126.m256i_i8;
                                    *(Vec128 *)&vector_131.m256i_u64[2] = vector_121;
                                    *(Vec256 *)(value_209 + 8 * value_208 - 64) =
                                        v256_pblendd(v256_pshufb(v256_permq(vector_127, 136), (Vec256)block_dbec0), vector_133, 170);
                                    *(Vec256 *)(value_209 + 8 * value_208 + 32) =
                                        v256_pblendd(v256_pshufb(v256_permq(vector_126, 221), (Vec256)block_dbec0),
                                                     v256_pshufb(v256_permq(vector_131, 221), (Vec256)block_dbea0), 170);
                                    *(Vec256 *)(value_209 + 8 * value_208) =
                                        v256_pblendd(v256_pshufb(v256_permq(vector_126, 136), (Vec256)block_dbec0),
                                                     v256_pshufb(v256_permq(vector_131, 136), (Vec256)block_dbea0), 170);
                                    value_208 += 32;
                                } while (value_439 != value_208);
                                value_205 = vector_308.m128i_i32[0];
                                if (value_417 == value_439)
                                    goto LABEL_417;
                            } else {
                                value_205 = value_381 - 1;
                            }
                            value_206 = 0;
                            do {
                                *(uint64 *)&text_16[4 * value_206] =
                                    v_pshuflw(v_pinsrw(vector_120, (Vec128) * (uint16 *)&text_17[value_206], 0), 64).m128i_u64[0];
                                value_206 += 2;
                                --value_205;
                            } while (value_205 >= 0);
                            goto LABEL_417;
                        }
                        if (value_381) {
                            if ((uint32)value_397 < 7) {
                                value_201 = value_381 - 1;
                                goto LABEL_453;
                            }
                            if ((uint64)&text_31[2 * value_200] < (int64)wide_25 + 2 * value_199 &&
                                (uint64)&text_28[2 * value_199] < value_450 + 2 * value_200) {
                                value_201 = value_381 - 1;
                                goto LABEL_453;
                            }
                            text_16 += value_401;
                            text_17 += 6 * ((value_397 + 1) & 0x1FFFFFFF8LL);
                            value_210 = 0;
                            do {
                                vector_134 = pointer_31[1];
                                vector_135 = *pointer_31;
                                vector_136 = pointer_31[2];
                                pointer_31 += 3;
                                vector_122.m128i_i64[0] = vector_134.m128i_u32[0];
                                value_211 = vector_134.m128i_u16[2];
                                value_212 = vector_134.m128i_u16[3];
                                vector_137 = v_pinsrw(v_pshufd(vector_135, 255), vector_122, 2);
                                vector_122.m128i_i64[0] = vector_134.m128i_u16[1];
                                vector_138 =
                                    v_pinsrw(v_pinsrw(v_pblendw(vector_137, vector_121, 8), vector_122, 4), *(Vec128 *)(&value_210 - 1), 5);
                                value_213 = vector_136.m128i_u16[5];
                                vector_139 = v_pinsrw(vector_138, *(Vec128 *)(&value_198 - 1), 6);
                                value_214 = vector_136.m128i_u16[6];
                                vector_140 = v_pinsrw(v_pblendw(v_pshufd(vector_136, 89), vector_121, 8), *(Vec128 *)(&value_210 - 1), 4);
                                value_215 = vector_136.m128i_u16[7];
                                vector_141 = v_pinsrw(vector_140, *(Vec128 *)(&value_198 - 1), 5);
                                value_216 = vector_134.m128i_u16[7];
                                vector_142 = v_pinsrw(vector_141, *(Vec128 *)(&value_210 - 1), 6);
                                value_217 = vector_136.m128i_u32[0];
                                vector_143 = v_pinsrw(v_pblendw(v_pshufd(vector_134, 238), vector_121, 8), *(Vec128 *)(&value_198 - 1), 4);
                                value_218 = vector_136.m128i_u16[1];
                                vector_144 = v_pinsrw(vector_143, *(Vec128 *)(&value_210 - 1), 5);
                                value_219 = vector_135.m128i_u16[3];
                                vector_145 = v_pinsrw(vector_144, *(Vec128 *)(&value_198 - 1), 6);
                                value_220 = vector_135.m128i_u16[4];
                                vector_146 = v_pinsrw(v_pblendw(vector_135, vector_121, 8), *(Vec128 *)(&value_210 - 1), 4);
                                value_221 = vector_135.m128i_u16[5];
                                *(Vec128 *)&text_15[8 * value_210 + 32] = v_pblendw(vector_145, vector_121, 128);
                                *(Vec128 *)&text_15[8 * value_210 + 48] = v_pblendw(vector_142, vector_121, 128);
                                *(Vec128 *)&text_15[8 * value_210 + 16] = v_pblendw(vector_139, vector_121, 128);
                                *(Vec128 *)&text_15[8 * value_210] = v_pblendw(
                                    v_pinsrw(v_pinsrw(vector_146, *(Vec128 *)(&value_198 - 1), 5), *(Vec128 *)(&value_210 - 1), 6),
                                    vector_121, 128);
                                value_210 += 8;
                            } while (value_412 != value_210);
                            value_201 = value_404;
                            if (value_417 != value_412) {
                                do {
                                LABEL_453:
                                    *(uint16 *)text_16 = *(uint16 *)text_17;
                                    *((uint16 *)text_16 + 1) = *((uint16 *)text_17 + 1);
                                    value_222 = *((uint16 *)text_17 + 2);
                                    text_17 += 6;
                                    *((uint16 *)text_16 + 2) = value_222;
                                    *((uint16 *)text_16 + 3) = -1;
                                    text_16 += 8;
                                    --value_201;
                                } while (value_201 >= 0);
                            }
                        }
                    LABEL_417:
                        value_194 = value_408;
                        value_197 = 4 * value_381;
                        ++vector_122.m128i_i64[1];
                        value_196 += value_408;
                        value_195 += 4 * value_381;
                        if (vector_122.m128i_i64[1] == value_391) {
                            text_2 = text_28;
                            pointer_1 = pointer_73;
                            goto LABEL_704;
                        }
                        continue;
                    }
                    break;
                }
                if (!value_381)
                    goto LABEL_417;
                if ((uint32)value_397 >= 7 && ((uint64)&text_31[2 * value_200] >= value_424 + 2 * value_199 ||
                                               (uint64)&text_28[2 * value_199] >= value_450 + 2 * value_200)) {
                    text_16 += value_401;
                    text_17 += 4 * ((value_397 + 1) & 0x1FFFFFFF8LL);
                    value_207 = 0;
                    do {
                        vector_123 = *(Vec256 *)pointer_31[value_207 / 4].m128i_i8;
                        vector_124 = v256_pshufb(vector_123, (Vec256)block_dc060);
                        vector_125.m256i_i64[0] = v_pshufb(*(Vec128 *)vector_123.m256i_i8, vector_118).m128i_u64[0];
                        vector_125.m256i_i64[1] = vector_125.m256i_i64[0];
                        vector_125.m256i_i64[2] = vector_125.m256i_i64[0];
                        vector_125.m256i_i64[3] = vector_125.m256i_i64[0];
                        *(Vec256 *)&text_15[8 * value_207 + 32] =
                            v256_pblendd(v256_pshufb(v256_permq(v256_pshufb(vector_123, vector_119), 170), (Vec256)block_dbec0),
                                         v256_pshufb(v256_permq(vector_124, 238), (Vec256)block_dbea0), 170);
                        *(Vec256 *)&text_15[8 * value_207] =
                            v256_pblendd(v256_pshufb(vector_125, (Vec256)block_dbec0),
                                         v256_pshufb(v256_permq(vector_124, 68), (Vec256)block_dbea0), 170);
                        value_207 += 8LL;
                    } while (value_412 != value_207);
                    value_202 = value_404;
                    if (value_417 == value_412)
                        goto LABEL_417;
                } else {
                    value_202 = value_381 - 1;
                }
                value_203 = 0;
                do {
                    value_204 = *(uint16 *)&text_17[value_203];
                    *(uint16 *)&text_16[2 * value_203 + 4] = value_204;
                    *(uint16 *)&text_16[2 * value_203 + 2] = value_204;
                    *(uint16 *)&text_16[2 * value_203] = value_204;
                    *(uint16 *)&text_16[2 * value_203 + 6] = *(uint16 *)&text_17[value_203 + 2];
                    value_203 += 4;
                    --value_202;
                } while (value_202 >= 0);
                goto LABEL_417;
            }
            pointer_29 = *(void **)&vector_310.m256_f32[6];
            vector_3 = AS(Vec128, 0u);
            value_3 = 8;
            text_2 = 0;
        LABEL_325:
            vector_296 = vector_3;
            free(pointer_29);
            free(*(void **)&vector_310.m256_f32[4]);
            free(*(void **)&vector_310.m256_f32[2]);
            if (!text_2)
                return 0xFFFFFFFFLL;
            if (value_3 == 8) {
                value_152 = arg_1;
                goto LABEL_483;
            }
            if ((vector_3.m128_i32[0] | vector_3.m128_i32[1]) < 0)
                return 0xFFFFFFFFLL;
            if (vector_3.m128_i32[1]) {
                if ((int)(0x7FFFFFFFu / vector_3.m128_i32[1]) < vector_3.m128_i32[0])
                    return 0xFFFFFFFFLL;
                value_153 = vector_3.m128_i32[0] * vector_3.m128_i32[1];
                if ((uint32)(vector_3.m128_i32[0] * vector_3.m128_i32[1]) > 0x1FFFFFFF)
                    return 0xFFFFFFFFLL;
            } else {
                value_153 = 0;
            }
            text_19 = text_2;
            value_223 = 4 * value_153;
            pointer_32 = malloc(4 * value_153);
            if (pointer_32) {
                value_224 = (uint64)pointer_32;
                if (!value_153) {
                    value_152 = arg_1;
                    pointer_33 = (int64 *)text_19;
                    goto LABEL_482;
                }
                value_152 = arg_1;
                value_225 = 1;
                if (value_223 >= 2)
                    value_225 = (uint32)value_223;
                if (value_153 == 1) {
                    value_226 = 0;
                    pointer_33 = (int64 *)text_19;
                    goto LABEL_481;
                }
                pointer_33 = (int64 *)text_19;
                if (value_224 < (uint64)&text_19[2 * value_225] && (uint64)text_19 < value_225 + value_224) {
                    value_226 = 0;
                    goto LABEL_481;
                }
                if (value_153 < 0x10) {
                    value_226 = 0;
                    goto LABEL_478;
                }
                value_227 = 0;
                value_226 = value_225 & 0x7FFFFFC0;
                do {
                    vector_147 = v256_psrlw(*(Vec256 *)&text_19[2 * value_227 + 32], 8);
                    vector_148 = v256_psrlw(*(Vec256 *)&text_19[2 * value_227], 8);
                    vector_149 = v256_psrlw(*(Vec256 *)&text_19[2 * value_227 + 64], 8);
                    vector_150 = v256_psrlw(*(Vec256 *)&text_19[2 * value_227 + 96], 8);
                    AT(Vec128, value_224, value_227) = v_packuswb(*(Vec128 *)vector_148.m256i_i8, *(Vec128 *)&vector_148.m256i_u64[2]);
                    *(Vec128 *)(value_224 + value_227 + 16) =
                        v_packuswb(*(Vec128 *)vector_147.m256i_i8, *(Vec128 *)&vector_147.m256i_u64[2]);
                    *(Vec128 *)(value_224 + value_227 + 32) =
                        v_packuswb(*(Vec128 *)vector_149.m256i_i8, *(Vec128 *)&vector_149.m256i_u64[2]);
                    *(Vec128 *)(value_224 + value_227 + 48) =
                        v_packuswb(*(Vec128 *)vector_150.m256i_i8, *(Vec128 *)&vector_150.m256i_u64[2]);
                    value_227 += 64;
                } while (value_226 != value_227);
                if (value_226 == value_225)
                    goto LABEL_482;
                if ((value_225 & 0x38) != 0) {
                LABEL_478:
                    vector_151.m128i_i64[0] = 0xF0D0B0907050301LL;
                    vector_151.m128i_i64[1] = 0xF0D0B0907050301LL;
                    value_228 = value_226;
                    value_226 = value_225 & 0x7FFFFFF8;
                    do {
                        AT(uint64, value_224, value_228) = v_pshufb(*(Vec128 *)&text_19[2 * value_228], vector_151).m128i_u64[0];
                        value_228 += 8;
                    } while (value_226 != value_228);
                    if (value_226 == value_225)
                        goto LABEL_482;
                }
                do {
                LABEL_481:
                    AT(uint8, value_224, value_226) = *((uint8 *)pointer_33 + 2 * value_226 + 1);
                    ++value_226;
                } while (value_225 != value_226);
                goto LABEL_482;
            }
            pointer_34 = (int64 *)text_19;
        LABEL_762:
            free(pointer_34);
            return 0xFFFFFFFFLL;
        }
    }
    *(uint64 *)s[6].m256_f32 = wide_1;
    *(uint64 *)&s[6].m256_f32[2] = *(uint64 *)&s[6].m256_f32[6];
    pointer_2 = calloc(1u, 0x4888u);
    if (!pointer_2)
        return 0xFFFFFFFFLL;
    pointer_3 = pointer_2;
    *pointer_2 = s;
    pointer_2[2318] = stbi__idct_simd;
    pointer_2[2319] = stbi__YCbCr_to_RGB_simd;
    pointer_2[2320] = stbi__resample_row_hv_2_simd;
    *((uint32 *)pointer_2 + 4627) = -1;
    *((uint8 *)pointer_2 + 18472) = -1;
    marker = stbi__get_marker(pointer_2);
    *(uint64 *)&wide_5 = *(uint64 *)&s[6].m256_f32[4];
    value_5 = marker;
    *(uint128 *)s[6].m256_f32 = *(uint128 *)&s[6].m256_f32[4];
    free(pointer_3);
    if (value_5 != -40)
        return 0xFFFFFFFFLL;
    pointer_4 = (int64 *)calloc(1u, 0x4888u);
    if (!pointer_4)
        return 0xFFFFFFFFLL;
    s[0].m256_f32[2] = 0.0;
    pointer_69 = pointer_4;
    *pointer_4 = (int64)s;
    pointer_4[2318] = (int64)stbi__idct_simd;
    pointer_4[2319] = (int64)stbi__YCbCr_to_RGB_simd;
    pointer_4[2320] = (int64)stbi__resample_row_hv_2_simd;
    value_6 = 0;
    if (!(uint32)stbi__decode_jpeg_header(pointer_4, 0))
        goto LABEL_709;
    value_7 = stbi__get_marker(pointer_69);
    text_34 = (char *)(pointer_69 + 841);
    text_30 = (char *)(pointer_69 + 1);
    text_36 = (char *)(pointer_69 + 1047);
LABEL_17:
    if (value_7 == 0xDA) {
        pointer_6 = pointer_69;
        value_10 = stbi__get16be(*pointer_69);
        value_11 = *pointer_69;
        value_12 = value_10;
        pointer_7 = *(uint8 **)(*pointer_69 + 192);
        if ((uint64)pointer_7 >= *(uint64 *)(*pointer_69 + 200)) {
            if (!AT(uint32, value_11, 48)) {
                *((uint32 *)pointer_69 + 4629) = 0;
            LABEL_707:
                text_20 = "bad SOS component count";
                goto LABEL_708;
            }
            pointer_8 = (uint8 *)(value_11 + 56);
            value_14 =
                (*(int64(**)(uint64, int64, uint64))(value_11 + 16))(AT(uint64, value_11, 40), value_11 + 56, AT(uint32, value_11, 52));
            AT(uint32, value_11, 184) += AT(uint32, value_11, 192) - AT(uint32, value_11, 208);
            if (value_14) {
                value_15 = value_14;
                value_13 = *pointer_8;
                pointer_9 = &pointer_8[value_15];
            } else {
                AT(uint32, value_11, 48) = 0;
                pointer_9 = (uint8 *)(value_11 + 57);
                AT(uint8, value_11, 56) = 0;
                value_13 = 0;
            }
            pointer_6 = pointer_69;
            AT(uint64, value_11, 200) = pointer_9;
            AT(uint64, value_11, 192) = value_11 + 57;
        } else {
            AT(uint64, value_11, 192) = pointer_7 + 1;
            value_13 = *pointer_7;
        }
        *((uint32 *)pointer_6 + 4629) = value_13;
        if ((uint8)(value_13 - 5) < 0xFCu)
            goto LABEL_707;
        value_16 = *pointer_6;
        if (AT(uint32, value_16, 8) < (int)value_13)
            goto LABEL_707;
        if (value_12 != 2 * value_13 + 6) {
            text_20 = "bad SOS len";
            goto LABEL_708;
        }
        value_17 = 0;
        do {
            pointer_10 = *(uint8 **)(value_16 + 192);
            value_18 = AT(uint64, value_16, 200);
            if ((uint64)pointer_10 >= value_18) {
                if (AT(uint32, value_16, 48)) {
                    pointer_11 = (uint8 *)(value_16 + 56);
                    value_20 = (*(int64(**)(uint64, int64, uint64))(value_16 + 16))(AT(uint64, value_16, 40), value_16 + 56,
                                                                                    AT(uint32, value_16, 52));
                    AT(uint32, value_16, 184) += AT(uint32, value_16, 192) - AT(uint32, value_16, 208);
                    if (value_20) {
                        value_19 = *pointer_11;
                        pointer_12 = &pointer_11[value_20];
                    } else {
                        AT(uint32, value_16, 48) = 0;
                        pointer_12 = (uint8 *)(value_16 + 57);
                        AT(uint8, value_16, 56) = 0;
                        value_19 = 0;
                    }
                    AT(uint64, value_16, 200) = pointer_12;
                    AT(uint64, value_16, 192) = value_16 + 57;
                    value_16 = *pointer_69;
                    pointer_10 = *(uint8 **)(*pointer_69 + 192);
                    value_18 = *(uint64 *)(*pointer_69 + 200);
                } else {
                    value_19 = 0;
                }
            } else {
                AT(uint64, value_16, 192) = pointer_10 + 1;
                value_19 = *pointer_10++;
            }
            if ((uint64)pointer_10 >= value_18) {
                if (AT(uint32, value_16, 48)) {
                    pointer_13 = (uint8 *)(value_16 + 56);
                    value_22 = (*(int64(**)(uint64, int64, uint64))(value_16 + 16))(AT(uint64, value_16, 40), value_16 + 56,
                                                                                    AT(uint32, value_16, 52));
                    AT(uint32, value_16, 184) += AT(uint32, value_16, 192) - AT(uint32, value_16, 208);
                    if (value_22) {
                        value_23 = value_22;
                        value_21 = *pointer_13;
                        pointer_14 = &pointer_13[value_23];
                    } else {
                        AT(uint32, value_16, 48) = 0;
                        pointer_14 = (uint8 *)(value_16 + 57);
                        AT(uint8, value_16, 56) = 0;
                        value_21 = 0;
                    }
                    AT(uint64, value_16, 200) = pointer_14;
                    AT(uint64, value_16, 192) = value_16 + 57;
                    value_16 = *pointer_69;
                } else {
                    value_21 = 0;
                }
            } else {
                AT(uint64, value_16, 192) = pointer_10 + 1;
                value_21 = *pointer_10;
            }
            value_24 = AT(uint32, value_16, 8);
            if ((int)value_24 <= 0) {
                LOW32(value_25) = 0;
            } else {
                pointer_15 = pointer_69 + 2260;
                value_25 = 0;
                while (*pointer_15 != value_19) {
                    ++value_25;
                    pointer_15 += 24;
                    if (value_24 == value_25)
                        goto LABEL_709;
                }
            }
            if ((uint32)value_25 == (uint32)value_24)
                goto LABEL_709;
            value_26 = 12LL * (uint32)value_25;
            LOW32(pointer_69[value_26 + 2262]) = value_21 >> 4;
            if (value_21 > 0x3Fu) {
                text_20 = "bad DC huff";
                goto LABEL_708;
            }
            value_27 = value_21 & 0xF;
            HIGH32(pointer_69[value_26 + 2262]) = value_27;
            if (value_27 > 3) {
                text_20 = "bad AC huff";
                goto LABEL_708;
            }
            *((uint32 *)pointer_69 + value_17++ + 4630) = value_25;
        } while (value_17 < *((int *)pointer_69 + 4629));
        pointer_16 = *(uint8 **)(value_16 + 192);
        value_28 = AT(uint64, value_16, 200);
        if ((uint64)pointer_16 >= value_28) {
            if (AT(uint32, value_16, 48)) {
                pointer_17 = (uint8 *)(value_16 + 56);
                value_30 =
                    (*(int64(**)(uint64, int64, uint64))(value_16 + 16))(AT(uint64, value_16, 40), value_16 + 56, AT(uint32, value_16, 52));
                AT(uint32, value_16, 184) += AT(uint32, value_16, 192) - AT(uint32, value_16, 208);
                if (value_30) {
                    value_29 = *pointer_17;
                    pointer_18 = &pointer_17[value_30];
                } else {
                    AT(uint32, value_16, 48) = 0;
                    pointer_18 = (uint8 *)(value_16 + 57);
                    AT(uint8, value_16, 56) = 0;
                    value_29 = 0;
                }
                AT(uint64, value_16, 200) = pointer_18;
                AT(uint64, value_16, 192) = value_16 + 57;
                value_16 = *pointer_69;
                pointer_16 = *(uint8 **)(*pointer_69 + 192);
                value_28 = *(uint64 *)(*pointer_69 + 200);
            } else {
                value_29 = 0;
            }
        } else {
            AT(uint64, value_16, 192) = pointer_16 + 1;
            value_29 = *pointer_16++;
        }
        *((uint32 *)pointer_69 + 4621) = value_29;
        if ((uint64)pointer_16 >= value_28) {
            if (AT(uint32, value_16, 48)) {
                pointer_19 = (uint8 *)(value_16 + 56);
                value_32 =
                    (*(int64(**)(uint64, int64, uint64))(value_16 + 16))(AT(uint64, value_16, 40), value_16 + 56, AT(uint32, value_16, 52));
                AT(uint32, value_16, 184) += AT(uint32, value_16, 192) - AT(uint32, value_16, 208);
                if (value_32) {
                    value_31 = *pointer_19;
                    pointer_20 = &pointer_19[value_32];
                } else {
                    AT(uint32, value_16, 48) = 0;
                    pointer_20 = (uint8 *)(value_16 + 57);
                    AT(uint8, value_16, 56) = 0;
                    value_31 = 0;
                }
                AT(uint64, value_16, 200) = pointer_20;
                AT(uint64, value_16, 192) = value_16 + 57;
                value_16 = *pointer_69;
                pointer_16 = *(uint8 **)(*pointer_69 + 192);
                value_28 = *(uint64 *)(*pointer_69 + 200);
            } else {
                value_31 = 0;
            }
        } else {
            AT(uint64, value_16, 192) = pointer_16 + 1;
            value_31 = *pointer_16++;
        }
        *((uint32 *)pointer_69 + 4622) = value_31;
        if ((uint64)pointer_16 >= value_28) {
            if (AT(uint32, value_16, 48)) {
                pointer_21 = (uint8 *)(value_16 + 56);
                value_34 =
                    (*(int64(**)(uint64, int64, uint64))(value_16 + 16))(AT(uint64, value_16, 40), value_16 + 56, AT(uint32, value_16, 52));
                AT(uint32, value_16, 184) += AT(uint32, value_16, 192) - AT(uint32, value_16, 208);
                if (value_34) {
                    value_35 = value_34;
                    value_33 = *pointer_21;
                    pointer_22 = &pointer_21[value_35];
                } else {
                    AT(uint32, value_16, 48) = 0;
                    pointer_22 = (uint8 *)(value_16 + 57);
                    AT(uint8, value_16, 56) = 0;
                    value_33 = 0;
                }
                AT(uint64, value_16, 200) = pointer_22;
                AT(uint64, value_16, 192) = value_16 + 57;
            } else {
                value_33 = 0;
            }
        } else {
            AT(uint64, value_16, 192) = pointer_16 + 1;
            value_33 = *pointer_16;
        }
        pointer_23 = pointer_69;
        value_36 = value_33 & 0xF;
        *((uint32 *)pointer_69 + 4623) = value_33 >> 4;
        *((uint32 *)pointer_69 + 4624) = value_36;
        value_37 = *((uint32 *)pointer_69 + 4620);
        value_38 = *((uint32 *)pointer_69 + 4621);
        if (value_37) {
            if (value_38 > 63)
                goto LABEL_796;
            value_39 = *((uint32 *)pointer_69 + 4622);
            if (value_39 > 63 || value_38 > value_39 || value_33 > 0xDFu || value_36 > 0xD)
                goto LABEL_796;
        } else {
            if (value_38 || value_33 > 0xFu || (value_33 & 0xF) != 0) {
            LABEL_796:
                text_20 = "bad SOS";
            LABEL_708:
                stbi__g_failure_reason = (int64)text_20;
            LABEL_709:
                value_343 = *(uint32 *)(*pointer_69 + 8);
                if ((int)value_343 > 0) {
                    value_344 = 0;
                    value_345 = 96 * value_343;
                    text_21 = (char *)(pointer_69 + 2270);
                    do {
                        pointer_52 = *(void **)&text_21[value_344 - 24];
                        if (pointer_52) {
                            free(pointer_52);
                            *(uint128 *)&text_21[value_344 - 32] = 0u;
                        }
                        pointer_53 = *(void **)&text_21[value_344 - 16];
                        if (pointer_53) {
                            free(pointer_53);
                            *(uint64 *)&text_21[value_344 - 16] = 0;
                            *(uint64 *)&text_21[value_344] = 0;
                        }
                        pointer_54 = *(void **)&text_21[value_344 - 8];
                        if (pointer_54) {
                            free(pointer_54);
                            *(uint64 *)&text_21[value_344 - 8] = 0;
                        }
                        value_344 += 96;
                    } while (value_345 != value_344);
                }
                goto LABEL_761;
            }
            *((uint32 *)pointer_69 + 4622) = 63;
        }
        value_40 = *((uint32 *)pointer_69 + 4634);
        value_41 = *((uint32 *)pointer_69 + 4629);
        pointer_69[2308] = 0;
        *((uint32 *)pointer_69 + 4619) = 0;
        *((uint32 *)pointer_69 + 4598) = 0;
        *((uint32 *)pointer_69 + 4574) = 0;
        *((uint32 *)pointer_69 + 4550) = 0;
        *((uint32 *)pointer_69 + 4526) = 0;
        *((uint8 *)pointer_69 + 18472) = -1;
        if (!value_40)
            value_40 = 0x7FFFFFFF;
        *((uint32 *)pointer_69 + 4635) = value_40;
        *((uint32 *)pointer_69 + 4625) = 0;
        if (value_37) {
            if (value_41 != 1) {
                value_46 = *((uint32 *)pointer_69 + 4517);
                if (value_46 > 0) {
                    value_389 = 0;
                    value_47 = *((uint32 *)pointer_69 + 4516);
                    do {
                        if (value_47 > 0) {
                            pointer_25 = pointer_69;
                            for (i = 0; i < value_47; ++i) {
                                value_48 = *((uint32 *)pointer_25 + 4629);
                                if (value_48 > 0) {
                                    for (j = 0; j < value_48; ++j) {
                                        value_49 = *((int *)pointer_25 + j + 4630);
                                        value_50 = 12 * value_49;
                                        value_51 = pointer_25[12 * value_49 + 2261];
                                        if (value_51 > 0) {
                                            value_52 = (int64)&pointer_25[value_50 + 2261];
                                            value_53 = HIGH32(pointer_25[value_50 + 2260]);
                                            for (k = 0; k < value_51; ++k) {
                                                if (value_53 > 0) {
                                                    for (m = 0; m < value_53; ++m) {
                                                        if (!(uint32)stbi__jpeg_decode_block_prog_dc(
                                                                pointer_69,
                                                                AT(uint64, value_52, 72) +
                                                                    2LL *
                                                                        ((AT(uint32, value_52, 80) * (k + value_389 * *(uint32 *)value_52) +
                                                                          m + i * value_53)
                                                                         << 6),
                                                                (int)pointer_69 + 1680 * AT(uint32, value_52, 8) + 8, (uint32)value_49))
                                                            goto LABEL_709;
                                                        value_53 = *(uint32 *)(value_52 - 4);
                                                    }
                                                    value_51 = *(uint32 *)value_52;
                                                    pointer_25 = pointer_69;
                                                }
                                            }
                                            value_48 = *((uint32 *)pointer_25 + 4629);
                                        }
                                    }
                                    value_40 = *((uint32 *)pointer_25 + 4635);
                                }
                                *((uint32 *)pointer_25 + 4635) = value_40 - 1;
                                value_54 = value_40-- <= 1;
                                if (value_54) {
                                    if (*((int *)pointer_25 + 4617) <= 23)
                                        stbi__grow_buffer_unsafe(pointer_25);
                                    value_55 = *((uint8 *)pointer_25 + 18472);
                                    if ((value_55 & 0xF8) != 0xD0)
                                        goto LABEL_288;
                                    pointer_25[2308] = 0;
                                    *((uint32 *)pointer_25 + 4619) = 0;
                                    *((uint32 *)pointer_25 + 4598) = 0;
                                    *((uint32 *)pointer_25 + 4574) = 0;
                                    *((uint32 *)pointer_25 + 4550) = 0;
                                    *((uint32 *)pointer_25 + 4526) = 0;
                                    *((uint8 *)pointer_25 + 18472) = -1;
                                    value_40 = *((uint32 *)pointer_25 + 4634);
                                    if (!value_40)
                                        value_40 = 0x7FFFFFFF;
                                    *((uint32 *)pointer_25 + 4635) = value_40;
                                    *((uint32 *)pointer_25 + 4625) = 0;
                                }
                                value_47 = *((uint32 *)pointer_25 + 4516);
                            }
                            value_46 = *((uint32 *)pointer_25 + 4517);
                        }
                        ++value_389;
                    } while (value_389 < value_46);
                }
                goto LABEL_287;
            }
            value_399 = *((int *)pointer_69 + 4630);
            value_42 = 12 * value_399;
            value_430 = (LOW32(pointer_69[12 * value_399 + 2264]) + 7) >> 3;
            if (value_430 <= 0)
                goto LABEL_287;
            vector_309.m256_f32[0] = 0.0;
            value_410 = (int64)&pointer_69[value_42 + 2270];
            value_419 = (HIGH32(pointer_69[value_42 + 2263]) + 7) >> 3;
            while (1) {
                pointer_25 = pointer_69;
                if (value_419 > 0)
                    break;
            LABEL_134:
                if (++LOW32(vector_309.m256_f32[0]) == value_430)
                    goto LABEL_287;
            }
            value_406 = 0;
        LABEL_138:
            if (*((uint32 *)pointer_25 + 4619))
                goto LABEL_139;
            pointer_26 = pointer_69;
            value_58 = *((int *)pointer_69 + 4621);
            value_59 = *(uint64 *)value_410 + 2LL * ((value_406 + LOW32(vector_309.m256_f32[0]) * AT(uint32, value_410, 8)) << 6);
            if (!*((uint32 *)pointer_69 + 4621)) {
                if (!(uint32)stbi__jpeg_decode_block_prog_dc(pointer_69, value_59, (int)pointer_69 + 1680 * *(uint32 *)(value_410 - 64) + 8,
                                                             value_399))
                    goto LABEL_709;
                goto LABEL_139;
            }
            value_60 = *(int *)(value_410 - 60);
            value_61 = *((uint32 *)pointer_69 + 4624);
            value_62 = *((uint32 *)pointer_69 + 4625);
            value_390 = *(uint64 *)value_410 + 2LL * ((value_406 + LOW32(vector_309.m256_f32[0]) * AT(uint32, value_410, 8)) << 6);
            value_63 = 1680 * value_60;
            value_64 = *((uint32 *)pointer_69 + 4623) == 0;
            *(uint64 *)&wide_25 = 1680 * value_60;
            value_448 = (int64)&pointer_69[210 * value_60 + 841];
            if (!value_64) {
                if (value_62) {
                    *((uint32 *)pointer_69 + 4625) = value_62 - 1;
                    if ((int)value_58 <= *((uint32 *)pointer_69 + 4622)) {
                        value_65 = 0x10000 << value_61 >> 16;
                        do {
                            value_66 = stbi__jpeg_dezigzag[value_58];
                            if (*(uint16 *)(value_59 + 2 * value_66)) {
                                value_67 = *((uint32 *)pointer_69 + 4617);
                                if (value_67 > 0 || (stbi__grow_buffer_unsafe(pointer_69), value_59 = value_390,
                                                     value_67 = *((uint32 *)pointer_69 + 4617), value_67 > 0)) {
                                    value_68 = *((uint32 *)pointer_69 + 4616);
                                    *((uint32 *)pointer_69 + 4616) = 2 * value_68;
                                    *((uint32 *)pointer_69 + 4617) = value_67 - 1;
                                    if (value_68 < 0) {
                                        value_69 = *(int16 *)(value_59 + 2 * value_66);
                                        if ((value_69 & value_65) == 0) {
                                            value_70 = -(int16)value_65;
                                            if ((int16)value_69 > 0)
                                                value_70 = value_65;
                                            *(uint16 *)(value_59 + 2 * value_66) = value_69 + value_70;
                                        }
                                    }
                                }
                            }
                            value_54 = value_58++ < *((int *)pointer_69 + 4622);
                        } while (value_54);
                    }
                    goto LABEL_139;
                }
                value_395 = 0x10000 << value_61 >> 16;
                value_71 = *((uint32 *)pointer_69 + 4617);
                text_3 = &text_36[value_63];
                text_33 = &text_36[value_63];
            LABEL_168:
                if (value_71 <= 15) {
                    stbi__grow_buffer_unsafe(pointer_69);
                    value_59 = value_390;
                }
                value_72 = *((uint32 *)pointer_69 + 4616);
                value_73 = *(uint8 *)(value_448 + (value_72 >> 23));
                if (value_73 == 255) {
                    value_77 = 0;
                    do
                        value_78 = value_77++;
                    while (HIGH16(value_72) >= *(uint32 *)&text_3[4 * value_78 - 68]);
                    value_79 = *((uint32 *)pointer_69 + 4617);
                    if ((uint32)value_77 == 8) {
                        *((uint32 *)pointer_69 + 4617) = value_79 - 16;
                        stbi__g_failure_reason = "bad huffman code";
                        goto LABEL_709;
                    }
                    if (value_79 < (int)value_77 + 9)
                        goto LABEL_765;
                    value_80 = *(uint32 *)&text_3[4 * value_77] + (stbi__bmask[value_77 + 9] & (value_72 >> (23 - value_77)));
                    if (value_80 > 0xFF)
                        goto LABEL_765;
                    value_81 = value_79 - value_77;
                    value_76 = value_72 << (value_77 + 9);
                    value_73 = value_80;
                    value_71 = value_81 - 9;
                    *((uint32 *)pointer_69 + 4617) = value_71;
                    *((uint32 *)pointer_69 + 4616) = value_76;
                } else {
                    value_74 = *((uint8 *)pointer_69 + value_63 + value_73 + 8008);
                    value_75 = *((uint32 *)pointer_69 + 4617);
                    value_54 = value_75 < value_74;
                    value_71 = value_75 - value_74;
                    if (value_54)
                        goto LABEL_765;
                    value_76 = value_72 << value_74;
                    *((uint32 *)pointer_69 + 4616) = value_76;
                    *((uint32 *)pointer_69 + 4617) = value_71;
                }
                value_82 = *((uint8 *)pointer_69 + value_63 + value_73 + 7752);
                value_83 = value_82 >> 4;
                if ((value_82 & 0xF) != 1) {
                    if ((value_82 & 0xF) != 0)
                        goto LABEL_765;
                    value_84 = 15;
                    LOW16(value_414) = 0;
                    if ((uint8)value_82 <= 0xEFu &&
                        (value_84 = 64, *((uint32 *)pointer_69 + 4625) = ~(-1 << value_83), (uint8)value_82 >= 0x10u)) {
                        if (value_71 < (int)value_83) {
                            stbi__grow_buffer_unsafe(pointer_69);
                            value_59 = value_390;
                            value_71 = *((uint32 *)pointer_69 + 4617);
                        }
                        value_89 = 0;
                        LOW16(value_414) = 0;
                        value_90 = value_71 - value_83;
                        if (value_71 >= (int)value_83) {
                            value_91 = stbi__bmask[value_83];
                            value_92 = __ROL4__(*((uint32 *)pointer_69 + 4616), value_83);
                            value_93 = value_92 & ~value_91;
                            value_89 = value_91 & value_92;
                            value_71 = value_90;
                            *((uint32 *)pointer_69 + 4616) = value_93;
                            *((uint32 *)pointer_69 + 4617) = value_90;
                        }
                        value_85 = (int64)pointer_69;
                        *((uint32 *)pointer_69 + 4625) += value_89;
                    } else {
                        value_85 = (int64)pointer_69;
                    }
                    goto LABEL_196;
                }
                if (value_71 > 0) {
                LABEL_187:
                    --value_71;
                    value_86 = value_76 < 0;
                    value_87 = 2 * value_76;
                    value_88 = -value_395;
                    if (value_86)
                        LOW16(value_88) = value_395;
                    *((uint32 *)pointer_69 + 4616) = value_87;
                    *((uint32 *)pointer_69 + 4617) = value_71;
                    LOW16(value_414) = value_88;
                    value_85 = (int64)pointer_69;
                    value_84 = value_83;
                } else {
                    stbi__grow_buffer_unsafe(pointer_69);
                    value_71 = *((uint32 *)pointer_69 + 4617);
                    if (value_71 > 0) {
                        value_76 = *((uint32 *)pointer_69 + 4616);
                        value_59 = value_390;
                        goto LABEL_187;
                    }
                    value_59 = value_390;
                    value_85 = (int64)pointer_69;
                    value_84 = value_83;
                    value_414 = -value_395;
                }
            LABEL_196:
                LOW32(value_85) = AT(uint32, value_85, 18488);
                if ((int)value_58 > (int)value_85)
                    goto LABEL_167;
                value_58 = (int)value_58;
                while (1) {
                    value_95 = stbi__jpeg_dezigzag[value_58];
                    if (*(uint16 *)(value_59 + 2 * value_95)) {
                        if (value_71 > 0 || (stbi__grow_buffer_unsafe(pointer_69), value_59 = value_390,
                                             value_71 = *((uint32 *)pointer_69 + 4617), value_71 > 0)) {
                            --value_71;
                            value_96 = *((uint32 *)pointer_69 + 4616);
                            *((uint32 *)pointer_69 + 4616) = 2 * value_96;
                            *((uint32 *)pointer_69 + 4617) = value_71;
                            if (value_96 < 0) {
                                value_97 = *(int16 *)(value_59 + 2 * value_95);
                                if ((value_97 & value_395) == 0) {
                                    if ((int16)value_97 > 0)
                                        value_94 = value_395 + value_97;
                                    else
                                        value_94 = value_97 - value_395;
                                    *(uint16 *)(value_59 + 2 * value_95) = value_94;
                                }
                            }
                        }
                    } else {
                        if (!value_84) {
                            LOW32(value_58) = value_58 + 1;
                            *(uint16 *)(value_59 + 2 * value_95) = value_414;
                        LABEL_166:
                            value_63 = wide_25;
                        LABEL_167:
                            text_3 = text_33;
                            if ((int)value_58 > (int)value_85)
                                goto LABEL_139;
                            goto LABEL_168;
                        }
                        --value_84;
                    }
                    ++value_58;
                    value_85 = *((int *)pointer_69 + 4622);
                    if (value_58 - 1 >= value_85)
                        goto LABEL_166;
                }
            }
            if (value_62)
                goto LABEL_163;
            value_396 = value_61;
            value_98 = (int64)&pointer_69[128 * value_60 + 1745];
            value_99 = *((uint32 *)pointer_69 + 4617);
            value_415 = value_98;
            text_4 = &text_36[value_63];
            while (1) {
                while (1) {
                    if (value_99 <= 15) {
                        stbi__grow_buffer_unsafe(pointer_69);
                        value_59 = value_390;
                    }
                    value_102 = *((uint32 *)pointer_69 + 4616);
                    value_103 = value_102 >> 23;
                    value_104 = *(int16 *)(value_98 + 2 * value_103);
                    if (!*(uint16 *)(value_98 + 2 * value_103))
                        break;
                    value_105 = *((uint32 *)pointer_69 + 4617);
                    value_106 = value_104 & 0xF;
                    value_54 = value_105 < value_106;
                    value_99 = value_105 - value_106;
                    if (value_54)
                        goto LABEL_765;
                    *((uint32 *)pointer_69 + 4616) = value_102 << value_106;
                    *((uint32 *)pointer_69 + 4617) = value_99;
                    value_107 = ((uint8)value_104 >> 4) + (int64)(int)value_58;
                    LOW32(value_58) = value_107 + 1;
                    *(uint16 *)(value_59 + 2LL * stbi__jpeg_dezigzag[value_107]) = value_104 >> 8 << value_61;
                    if ((int)value_107 + 1 > *((uint32 *)pointer_69 + 4622))
                        goto LABEL_139;
                }
                if (*((int *)pointer_69 + 4617) <= 15) {
                    stbi__grow_buffer_unsafe(pointer_69);
                    value_102 = *((uint32 *)pointer_69 + 4616);
                    value_59 = value_390;
                    value_103 = value_102 >> 23;
                }
                value_108 = AT(uint8, value_448, value_103);
                if (value_108 == 255) {
                    value_111 = 0;
                    do
                        value_112 = value_111++;
                    while (HIGH16(value_102) >= *(uint32 *)&text_4[4 * value_112 - 68]);
                    value_113 = *((uint32 *)pointer_69 + 4617);
                    if ((uint32)value_111 == 8) {
                        *((uint32 *)pointer_69 + 4617) = value_113 - 16;
                        stbi__g_failure_reason = "bad huffman code";
                        goto LABEL_709;
                    }
                    value_114 = value_111 + 9;
                    if (value_113 < (int)value_111 + 9 ||
                        (value_115 = *(uint32 *)&text_4[4 * value_111] + (stbi__bmask[value_111 + 9] & (value_102 >> (23 - value_111))),
                         value_115 > 0xFF)) {
                    LABEL_765:
                        text_20 = "bad huffman code";
                        goto LABEL_708;
                    }
                    pointer_28 = pointer_69;
                    value_116 = value_113 - value_111;
                    value_108 = value_115;
                    value_99 = value_116 - 9;
                    *((uint32 *)pointer_69 + 4617) = value_99;
                    *((uint32 *)pointer_69 + 4616) = value_102 << value_114;
                } else {
                    pointer_28 = pointer_69;
                    value_109 = *((uint8 *)pointer_69 + value_63 + value_108 + 8008);
                    value_110 = *((uint32 *)pointer_69 + 4617);
                    value_54 = value_110 < value_109;
                    value_99 = value_110 - value_109;
                    if (value_54)
                        goto LABEL_765;
                    *((uint32 *)pointer_69 + 4616) = value_102 << value_109;
                    *((uint32 *)pointer_69 + 4617) = value_99;
                }
                value_117 = *((uint8 *)pointer_28 + value_63 + value_108 + 7752);
                value_118 = value_117 & 0xF;
                value_119 = value_117 >> 4;
                if ((value_117 & 0xF) != 0) {
                    value_58 = (uint32)value_119 + (int64)(int)value_58;
                    value_120 = stbi__jpeg_dezigzag[value_58];
                    if (value_99 < (int)value_118) {
                        stbi__grow_buffer_unsafe(pointer_69);
                        value_99 = *((uint32 *)pointer_69 + 4617);
                        value_59 = value_390;
                        value_63 = wide_25;
                    }
                    value_101 = 0;
                    value_121 = value_99 - value_118;
                    if (value_99 >= (int)value_118) {
                        value_122 = stbi__bmask[value_118];
                        value_123 = *((uint32 *)pointer_69 + 4616);
                        value_124 = __ROL4__(value_123, value_118);
                        *((uint32 *)pointer_69 + 4616) = value_124 & ~value_122;
                        value_125 = 0;
                        *((uint32 *)pointer_69 + 4617) = value_121;
                        if (value_123 >= 0)
                            value_125 = stbi__jbias[value_118];
                        value_100 = value_122 & value_124;
                        value_99 = value_121;
                        value_101 = value_125 + value_100;
                    }
                    LOW8(value_61) = value_396;
                    pointer_27 = pointer_69;
                    LOW32(value_58) = value_58 + 1;
                    *(uint16 *)(value_59 + 2 * value_120) = value_101 << value_396;
                } else {
                    if (value_117 <= 0xEFu) {
                        pointer_26 = pointer_69;
                        value_62 = 1 << (value_117 >> 4);
                        *((uint32 *)pointer_69 + 4625) = value_62;
                        if (value_117 >= 0x10u) {
                            if (value_99 < (int)value_119) {
                                stbi__grow_buffer_unsafe(pointer_69);
                                value_99 = *((uint32 *)pointer_69 + 4617);
                            }
                            value_126 = 0;
                            value_54 = value_99 < (int)value_119;
                            value_127 = value_99 - value_119;
                            if (!value_54) {
                                value_128 = __ROL4__(*((uint32 *)pointer_69 + 4616), value_119);
                                value_129 = stbi__bmask[value_119];
                                value_130 = value_128 & ~value_129;
                                value_126 = value_129 & value_128;
                                *((uint32 *)pointer_69 + 4616) = value_130;
                                *((uint32 *)pointer_69 + 4617) = value_127;
                            }
                            pointer_26 = pointer_69;
                            value_62 = *((uint32 *)pointer_69 + 4625) + value_126;
                        }
                    LABEL_163:
                        *((uint32 *)pointer_26 + 4625) = value_62 - 1;
                    LABEL_139:
                        pointer_25 = pointer_69;
                        value_56 = *((uint32 *)pointer_69 + 4635);
                        *((uint32 *)pointer_69 + 4635) = value_56 - 1;
                        if (value_56 > 1) {
                        LABEL_137:
                            if (++value_406 == value_419)
                                goto LABEL_134;
                            goto LABEL_138;
                        }
                        if (*((int *)pointer_69 + 4617) <= 23)
                            stbi__grow_buffer_unsafe(pointer_69);
                        value_55 = *((uint8 *)pointer_69 + 18472);
                        if ((value_55 & 0xF8) == 0xD0) {
                            pointer_69[2308] = 0;
                            *((uint32 *)pointer_69 + 4619) = 0;
                            *((uint32 *)pointer_69 + 4598) = 0;
                            *((uint32 *)pointer_69 + 4574) = 0;
                            *((uint32 *)pointer_69 + 4550) = 0;
                            *((uint32 *)pointer_69 + 4526) = 0;
                            *((uint8 *)pointer_69 + 18472) = -1;
                            value_57 = *((uint32 *)pointer_69 + 4634);
                            if (!value_57)
                                value_57 = 0x7FFFFFFF;
                            *((uint32 *)pointer_69 + 4635) = value_57;
                            *((uint32 *)pointer_69 + 4625) = 0;
                            goto LABEL_137;
                        }
                    LABEL_288:
                        if (value_55 == -1) {
                            while (2) {
                                value_150 = *pointer_25;
                                if (!*(uint64 *)(*pointer_25 + 16))
                                    goto LABEL_316;
                                if (!(*(uint32(**)(uint64))(value_150 + 32))(AT(uint64, value_150, 40)))
                                    goto LABEL_290;
                                if (AT(uint32, value_150, 48)) {
                                LABEL_316:
                                    if (AT(uint64, value_150, 192) >= AT(uint64, value_150, 200))
                                        break;
                                LABEL_290:
                                    value_142 = *pointer_25;
                                    text_5 = *(char **)(value_142 + 192);
                                    if ((uint64)text_5 >= AT(uint64, value_142, 200)) {
                                        if (AT(uint32, value_142, 48)) {
                                            text_6 = (char *)(value_142 + 56);
                                            value_144 = (*(int64(**)(uint64, int64, uint64))(value_142 + 16))(
                                                AT(uint64, value_142, 40), value_142 + 56, AT(uint32, value_142, 52));
                                            AT(uint32, value_142, 184) += AT(uint32, value_142, 192) - AT(uint32, value_142, 208);
                                            if (value_144) {
                                                value_145 = value_144;
                                                value_143 = *text_6;
                                                text_7 = &text_6[value_145];
                                            } else {
                                                AT(uint32, value_142, 48) = 0;
                                                text_7 = (char *)(value_142 + 57);
                                                AT(uint8, value_142, 56) = 0;
                                                value_143 = 0;
                                            }
                                            AT(uint64, value_142, 200) = text_7;
                                            AT(uint64, value_142, 192) = value_142 + 57;
                                        } else {
                                            value_143 = 0;
                                        }
                                    } else {
                                        AT(uint64, value_142, 192) = text_5 + 1;
                                        value_143 = *text_5;
                                    }
                                    pointer_25 = pointer_69;
                                LABEL_301:
                                    if (value_143 != -1)
                                        continue;
                                    value_146 = *pointer_25;
                                    if (*(uint64 *)(*pointer_25 + 16)) {
                                        if ((*(uint32(**)(uint64))(value_146 + 32))(AT(uint64, value_146, 40))) {
                                            if (!AT(uint32, value_146, 48))
                                                break;
                                            goto LABEL_305;
                                        }
                                    } else {
                                    LABEL_305:
                                        if (AT(uint64, value_146, 192) >= AT(uint64, value_146, 200))
                                            break;
                                    }
                                    value_147 = *pointer_25;
                                    text_8 = *(char **)(value_147 + 192);
                                    if ((uint64)text_8 < AT(uint64, value_147, 200)) {
                                        AT(uint64, value_147, 192) = text_8 + 1;
                                        value_143 = *text_8;
                                    } else if (AT(uint32, value_147, 48)) {
                                        text_9 = (char *)(value_147 + 56);
                                        value_148 = (*(int64(**)(uint64, int64, uint64))(value_147 + 16))(
                                            AT(uint64, value_147, 40), value_147 + 56, AT(uint32, value_147, 52));
                                        AT(uint32, value_147, 184) += AT(uint32, value_147, 192) - AT(uint32, value_147, 208);
                                        if (value_148) {
                                            value_149 = value_148;
                                            value_143 = *text_9;
                                            text_10 = &text_9[value_149];
                                        } else {
                                            AT(uint32, value_147, 48) = 0;
                                            text_10 = (char *)(value_147 + 57);
                                            AT(uint8, value_147, 56) = 0;
                                            value_143 = 0;
                                        }
                                        AT(uint64, value_147, 200) = text_10;
                                        AT(uint64, value_147, 192) = value_147 + 57;
                                    } else {
                                        value_143 = 0;
                                    }
                                    pointer_25 = pointer_69;
                                    if ((uint8)(value_143 - 1) <= 0xFDu)
                                        goto LABEL_318;
                                    goto LABEL_301;
                                }
                                break;
                            }
                            value_143 = -1;
                        LABEL_318:
                            *((uint8 *)pointer_25 + 18472) = value_143;
                        }
                        value_7 = stbi__get_marker(pointer_25);
                        value_6 = 1;
                        if ((value_7 & 0xF8) == 0xD0)
                        LABEL_24:
                            value_7 = stbi__get_marker(pointer_69);
                        goto LABEL_17;
                    }
                    pointer_27 = pointer_69;
                    LOW8(value_61) = value_396;
                    LOW32(value_58) = value_58 + 16;
                }
                value_98 = value_415;
                if ((int)value_58 > *((uint32 *)pointer_27 + 4622))
                    goto LABEL_139;
            }
        }
        if (value_41 == 1) {
            value_43 = 1;
            value_44 = 12LL * *((int *)pointer_69 + 4630);
            value_447 = (LOW32(pointer_69[value_44 + 2264]) + 7) >> 3;
            if (value_447 > 0) {
                pointer_24 = (int *)&pointer_69[value_44 + 2262] + 1;
                value_45 = 0;
                value_394 = 0;
                value_420 = (uint32)((HIGH32(pointer_69[value_44 + 2263]) + 7) >> 3);
                while ((int)value_420 <= 0) {
                LABEL_273:
                    value_45 += 8;
                    if (++value_394 == value_447)
                        goto LABEL_272;
                }
                value_139 = 0;
                while (1) {
                    value_379 = (int64)&pointer_69[16 * (int64) * (pointer_24 - 2) + 1681];
                    if (!(uint32)stbi__jpeg_decode_block(pointer_69, (int64)&vector_310, (int64)&text_30[1680 * *(pointer_24 - 1)],
                                                         (int64)&text_34[1680 * *pointer_24],
                                                         (int)pointer_69 + (*pointer_24 << 10) + 13960))
                        break;
                    ((void (*)(int64, uint64, Vec256 *))pointer_69[2318])(value_139 + AT(uint64, pointer_24, 7) + pointer_24[4] * value_45,
                                                                          (uint32)pointer_24[4], &vector_310);
                    value_140 = *((uint32 *)pointer_69 + 4635);
                    *((uint32 *)pointer_69 + 4635) = value_140 - 1;
                    if (value_140 <= 1) {
                        if (*((int *)pointer_69 + 4617) <= 23)
                            stbi__grow_buffer_unsafe(pointer_69);
                        if ((pointer_69[2309] & 0xF8) != 0xD0)
                            goto LABEL_272;
                        pointer_69[2308] = 0;
                        *((uint32 *)pointer_69 + 4619) = 0;
                        *((uint32 *)pointer_69 + 4598) = 0;
                        *((uint32 *)pointer_69 + 4574) = 0;
                        *((uint32 *)pointer_69 + 4550) = 0;
                        *((uint32 *)pointer_69 + 4526) = 0;
                        *((uint8 *)pointer_69 + 18472) = -1;
                        value_141 = *((uint32 *)pointer_69 + 4634);
                        if (!value_141)
                            value_141 = 0x7FFFFFFF;
                        *((uint32 *)pointer_69 + 4635) = value_141;
                        *((uint32 *)pointer_69 + 4625) = 0;
                    }
                    value_139 += 8;
                    if (8 * value_420 == value_139)
                        goto LABEL_273;
                }
            LABEL_285:
                value_43 = 0;
            }
        } else {
            value_131 = *((uint32 *)pointer_69 + 4517);
            value_43 = 1;
            if (value_131 > 0) {
                value_132 = *((uint32 *)pointer_69 + 4516);
                for (n = 0; n < value_131; ++n) {
                    if (value_132 > 0) {
                        for (ii = 0; ii < value_132; ++ii) {
                            value_133 = *((uint32 *)pointer_23 + 4629);
                            if (value_133 > 0) {
                                for (jj = 0; jj < value_133; ++jj) {
                                    value_134 = 12LL * *((int *)pointer_23 + jj + 4630);
                                    value_135 = pointer_23[value_134 + 2261];
                                    if (value_135 > 0) {
                                        value_136 = HIGH32(pointer_23[value_134 + 2260]);
                                        value_137 = (int64)&pointer_23[value_134 + 2261];
                                        for (kk = 0; kk < value_135; ++kk) {
                                            if (value_136 > 0) {
                                                for (mm = 0; mm < value_136; ++mm) {
                                                    value_138 = *(uint32 *)value_137;
                                                    value_379 = (int64)&pointer_69[16 * (int64)AT(int, value_137, 4) + 1681];
                                                    if (!(uint32)stbi__jpeg_decode_block(
                                                            pointer_69, (int64)&vector_310, (int64)&text_30[1680 * AT(int, value_137, 8)],
                                                            (int64)&text_34[1680 * AT(int, value_137, 12)],
                                                            (int)pointer_69 + (AT(uint32, value_137, 12) << 10) + 13960))
                                                        goto LABEL_285;
                                                    ((void (*)(uint64, uint64, Vec256 *))pointer_69[2318])(
                                                        AT(uint64, value_137, 40) + 8 * AT(uint32, value_137, 28) * (kk + n * value_138) +
                                                            8 * (mm + ii * value_136),
                                                        AT(uint32, value_137, 28), &vector_310);
                                                    value_136 = *(uint32 *)(value_137 - 4);
                                                }
                                                value_135 = *(uint32 *)value_137;
                                                pointer_23 = pointer_69;
                                            }
                                        }
                                        value_133 = *((uint32 *)pointer_23 + 4629);
                                    }
                                }
                                value_40 = *((uint32 *)pointer_23 + 4635);
                            }
                            *((uint32 *)pointer_23 + 4635) = value_40 - 1;
                            value_54 = value_40-- <= 1;
                            if (value_54) {
                                if (*((int *)pointer_23 + 4617) <= 23)
                                    stbi__grow_buffer_unsafe(pointer_23);
                                if ((pointer_23[2309] & 0xF8) != 0xD0)
                                    goto LABEL_272;
                                pointer_23 = pointer_69;
                                pointer_69[2308] = 0;
                                *((uint32 *)pointer_69 + 4619) = 0;
                                *((uint32 *)pointer_69 + 4598) = 0;
                                *((uint32 *)pointer_69 + 4574) = 0;
                                *((uint32 *)pointer_69 + 4550) = 0;
                                *((uint32 *)pointer_69 + 4526) = 0;
                                *((uint8 *)pointer_69 + 18472) = -1;
                                value_40 = *((uint32 *)pointer_69 + 4634);
                                if (!value_40)
                                    value_40 = 0x7FFFFFFF;
                                *((uint32 *)pointer_69 + 4635) = value_40;
                                *((uint32 *)pointer_69 + 4625) = 0;
                            }
                            value_132 = *((uint32 *)pointer_23 + 4516);
                        }
                        value_131 = *((uint32 *)pointer_23 + 4517);
                    }
                }
            LABEL_272:
                value_43 = 1;
            }
        }
        if (value_43) {
        LABEL_287:
            pointer_25 = pointer_69;
            value_55 = *((uint8 *)pointer_69 + 18472);
            goto LABEL_288;
        }
        goto LABEL_709;
    }
    pointer_5 = pointer_69;
    if (value_7 == 220) {
        value_8 = stbi__get16be(*pointer_69);
        value_9 = stbi__get16be(*pointer_69);
        if (value_8 != 4) {
            text_20 = "bad DNL len";
            goto LABEL_708;
        }
        if (value_9 != *(uint32 *)(*pointer_69 + 4)) {
            text_20 = "bad DNL height";
            goto LABEL_708;
        }
        goto LABEL_24;
    }
    if (value_7 != 217) {
        if (!(uint32)stbi__process_marker(pointer_69, value_7))
            goto LABEL_709;
        goto LABEL_24;
    }
    if (*((uint32 *)pointer_69 + 4620)) {
        value_334 = *pointer_69;
        if (*(int *)(*pointer_69 + 8) > 0) {
            value_335 = 0;
            value_392 = value_6;
            do {
                value_336 = 12 * value_335;
                value_428 = (LOW32(pointer_5[12 * value_335 + 2264]) + 7) >> 3;
                if (value_428 > 0) {
                    value_337 = (int64)&pointer_5[value_336 + 2270];
                    value_338 = 0;
                    value_452 = value_335;
                    value_383 = (uint32)((HIGH32(pointer_5[value_336 + 2263]) + 7) >> 3);
                    do {
                        pointer_49 = pointer_69;
                        if ((int)value_383 > 0) {
                            for (nn = 0; nn != value_383; ++nn) {
                                value_339 = (int64) * (int *)(value_337 - 68) << 7;
                                value_340 = ((int)nn + value_338 * AT(uint32, value_337, 8)) << 6;
                                pointer_50 = (uint128 *)((char *)pointer_49 + value_339 + 13448);
                                value_341 = *(uint64 *)value_337 + 2 * value_340;
                                if (value_341 >= (uint64)pointer_69 + value_339 + 13576 ||
                                    (uint64)pointer_50 >= *(uint64 *)value_337 + 2 * value_340 + 128) {
                                    vector_289 = AT(Vec256, value_341, 32);
                                    wide_2 = *(uint128 *)vector_289.m256i_i8;
                                    vector_290 = AT(Vec256, value_341, 64);
                                    wide_3 = *(uint128 *)vector_290.m256i_i8;
                                    vector_291 = AT(Vec256, value_341, 96);
                                    wide_4 = *(uint128 *)vector_291.m256i_i8;
                                    *(uint128 *)vector_292.m256i_i8 = *pointer_50;
                                    *(uint128 *)&vector_292.m256i_u64[2] = *(uint128 *)((char *)pointer_49 + value_339 + 13464);
                                    *(Vec256 *)value_341 = v256_pmullw(*(Vec256 *)value_341, vector_292);
                                    AT(Vec256, value_341, 32) =
                                        v256_pmullw(vector_289, *(Vec256 *)((char *)pointer_49 + value_339 + 13480));
                                    AT(Vec256, value_341, 64) =
                                        v256_pmullw(vector_290, *(Vec256 *)((char *)pointer_49 + value_339 + 13512));
                                    vector_293 = v256_pmullw(vector_291, *(Vec256 *)((char *)pointer_49 + value_339 + 13544));
                                    wide_5 = *(uint128 *)vector_293.m256i_i8;
                                    AT(Vec256, value_341, 96) = vector_293;
                                } else {
                                    for (i1 = 0; i1 != 64; ++i1)
                                        *(uint16 *)(value_341 + 2 * i1) *= *((uint16 *)pointer_50 + i1);
                                }
                                pointer_49 = pointer_69;
                                ((void (*)(int64, double, double, double, double))pointer_69[2318])(
                                    *(uint64 *)(value_337 - 32) + *(uint32 *)(value_337 - 44) * 8 * value_338 + 8 * nn, *(double *)&wide_5,
                                    *(double *)&wide_2, *(double *)&wide_3, *(double *)&wide_4);
                            }
                        }
                        ++value_338;
                    } while (value_338 != value_428);
                    pointer_5 = pointer_69;
                    value_6 = value_392;
                    value_335 = value_452;
                    value_334 = *pointer_69;
                }
                ++value_335;
            } while (value_335 < AT(int, value_334, 8));
        }
    }
    if (!value_6)
        goto LABEL_709;
    pointer_51 = (uint32 *)*pointer_69;
    value_342 = *(uint32 *)(*pointer_69 + 8);
    if (value_342 != 3) {
        if ((int)value_342 > 0)
            goto LABEL_723;
    LABEL_761:
        pointer_34 = pointer_69;
        goto LABEL_762;
    }
    value_393 = 1;
    if (*((uint32 *)pointer_69 + 4628) != 3) {
        if (!*((uint32 *)pointer_69 + 4627)) {
            value_393 = *((uint32 *)pointer_69 + 4626) == 0;
            goto LABEL_724;
        }
    LABEL_723:
        value_393 = 0;
    }
LABEL_724:
    amount_60 = 0.0;
    value_346 = 0;
    value_347 = *(uint32 *)(*pointer_69 + 8);
    pointer_71 = (uint64 *)*pointer_69;
    memset(&vector_307, 0, sizeof(vector_307));
    value_348 = *pointer_51 + 3;
    value_349 = *pointer_51 - 1;
    value_384 = *pointer_51;
    do {
        pointer_55 = malloc(value_348);
        pointer_69[value_346 + 2269] = (int64)pointer_55;
        if (!pointer_55) {
            pointer_56 = pointer_69 + 2270;
            do {
                pointer_57 = (void *)*(pointer_56 - 3);
                if (pointer_57) {
                    free(pointer_57);
                    *((uint128 *)pointer_56 - 2) = 0u;
                }
                pointer_58 = (void *)*(pointer_56 - 2);
                if (pointer_58) {
                    free(pointer_58);
                    *(pointer_56 - 2) = 0;
                    *pointer_56 = 0;
                }
                pointer_59 = (void *)*(pointer_56 - 1);
                if (pointer_59) {
                    free(pointer_59);
                    *(pointer_56 - 1) = 0;
                }
                pointer_56 += 12;
                --value_342;
            } while (value_342);
            goto LABEL_761;
        }
        value_351 = *((uint32 *)pointer_69 + 4514) / HIGH_INT32(pointer_69[value_346 + 2260]);
        LOW32(vector_310.m256_f32[value_346 + 6]) = value_351;
        value_352 = *((uint32 *)pointer_69 + 4515) / LOW_INT32(pointer_69[value_346 + 2261]);
        LOW32(vector_310.m256_f32[value_346 + 7]) = value_352;
        LOW32(vector_311.m256_f32[value_346 + 1]) = value_352 >> 1;
        value_353 = pointer_69[value_346 + 2266];
        LOW32(vector_311.m256_f32[value_346]) = (value_349 + value_351) / value_351;
        vector_311.m256_f32[value_346 + 2] = 0.0;
        *(uint64 *)&vector_310.m256_f32[value_346 + 4] = value_353;
        *(uint64 *)&vector_310.m256_f32[value_346 + 2] = value_353;
        if (value_351 == 2) {
            value_350 = stbi__resample_row_h_2;
            if (value_352 != 1) {
                if (value_352 != 2) {
                LABEL_725:
                    value_350 = (int64 (*)())stbi__resample_row_generic;
                    goto LABEL_726;
                }
                value_350 = (int64 (*)())pointer_69[2320];
            }
        } else {
            if (value_351 != 1)
                goto LABEL_725;
            value_350 = (int64 (*)())stbi__resample_row_generic;
            if (value_352 == 2)
                value_350 = (int64 (*)())stbi__resample_row_v_2;
            if (value_352 == 1)
                value_350 = (int64 (*)())resample_row_1;
        }
    LABEL_726:
        *(uint64 *)&vector_310.m256_f32[value_346] = value_350;
        value_346 += 12;
        --value_347;
    } while (value_347);
    if (value_384 >= 0x20000000 || (value_354 = 4 * value_384, value_355 = *((uint32 *)pointer_71 + 1), value_355 < 0) ||
        value_355 && 0x7FFFFFFFu / value_355 < value_354 || (text_32 = (char *)malloc((value_355 * value_354) | 1)) == 0) {
        pointer_61 = pointer_69 + 2270;
        do {
            pointer_62 = (void *)*(pointer_61 - 3);
            if (pointer_62) {
                free(pointer_62);
                *((uint128 *)pointer_61 - 2) = 0u;
            }
            pointer_63 = (void *)*(pointer_61 - 2);
            if (pointer_63) {
                free(pointer_63);
                *(pointer_61 - 2) = 0;
                *pointer_61 = 0;
            }
            pointer_64 = (void *)*(pointer_61 - 1);
            if (pointer_64) {
                free(pointer_64);
                *(pointer_61 - 1) = 0;
            }
            pointer_61 += 12;
            --value_342;
        } while (value_342);
        goto LABEL_761;
    }
    value_385 = value_342;
    if (!value_355)
        goto LABEL_799;
    pointer_60 = (uint32 *)pointer_71;
    value_429 = 0;
    value_453 = 0;
    while (2) {
        text_22 = (char *)(pointer_69 + 2264);
        pointer_65 = &vector_311.m256_f32[2];
        value_358 = 0;
        value_388 = *pointer_60;
        do {
            value_359 = *((uint32 *)pointer_65 - 3);
            value_360 = *((uint32 *)pointer_65 - 1);
            value_361 = (*((int64(**)(uint64, uint64, uint64, uint64, uint64, double))pointer_65 - 5))(
                *((uint64 *)text_22 + 5), *(uint64 *)((char *)pointer_65 + ((8 * (value_360 >= value_359 >> 1)) | 0xFFFFFFFFFFFFFFE0LL)),
                *(uint64 *)((char *)pointer_65 + ((8 * (value_360 < value_359 >> 1)) | 0xFFFFFFFFFFFFFFE0LL)), *((uint32 *)pointer_65 - 2),
                *((uint32 *)pointer_65 - 4), amount_60);
            ++value_360;
            *(uint64 *)&vector_307.m256_f32[2 * value_358] = value_361;
            *((uint32 *)pointer_65 - 1) = value_360;
            if (value_360 >= value_359) {
                *(pointer_65 - 1) = 0.0;
                value_362 = *((uint64 *)pointer_65 - 3);
                *((uint64 *)pointer_65 - 4) = value_362;
                value_363 = *(uint32 *)pointer_65 + 1;
                *(uint32 *)pointer_65 = value_363;
                if (value_363 < *(uint32 *)text_22)
                    *((uint64 *)pointer_65 - 3) = *((int *)text_22 + 1) + value_362;
            }
            ++value_358;
            text_22 += 96;
            pointer_65 += 12;
        } while (value_385 != value_358);
        value_357 = value_429;
        value_364 = *(uint64 *)vector_307.m256_f32;
        pointer_60 = (uint32 *)*pointer_69;
        value_365 = *(uint32 *)(*pointer_69 + 8);
        text_23 = &text_32[4 * value_388 * value_429];
        if (value_365 == 3) {
            if (!value_393)
                goto LABEL_790;
            if (*pointer_60) {
                value_356 = value_453;
                wide_24 = *(uint128 *)&vector_307.m256_f32[2];
                value_370 = 0;
                text_25 = &text_32[value_453 * value_388];
                do {
                    text_25[4 * value_370] = AT(uint8, value_364, value_370);
                    text_25[4 * value_370 + 1] = AT(uint8, wide_24, value_370);
                    text_25[4 * value_370 + 2] = *(uint8 *)(*((uint64 *)&wide_24 + 1) + value_370);
                    text_25[4 * value_370++ + 3] = -1;
                } while (value_370 < *pointer_60);
            } else {
            LABEL_791:
                value_356 = value_453;
            }
        } else {
            vector_294 = v_pbroadcastb((Vec128)0xFFu);
            vector_295.m128i_i32[0] = 0x1000000;
            vector_295.m128i_i32[1] = 0x1000000;
            vector_295.m128i_i32[2] = 0x1000000;
            vector_295.m128i_i32[3] = 0x1000000;
            if (value_365 == 4) {
                value_366 = *((uint32 *)pointer_69 + 4627);
                if (value_366 != 2) {
                    if (!value_366) {
                        if (*pointer_60) {
                            value_367 = *(uint64 *)&vector_307.m256_f32[6];
                            wide_23 = *(uint128 *)&vector_307.m256_f32[2];
                            value_368 = 0;
                            text_24 = &text_32[value_453 * value_388];
                            do {
                                value_369 = AT(uint8, value_367, value_368);
                                text_24[4 * value_368] = (uint16)(((value_369 * (uint32)AT(uint8, value_364, value_368) + 128) >> 8) +
                                                                  value_369 * AT(uint8, value_364, value_368) + 128) >>
                                                         8;
                                text_24[4 * value_368 + 1] = (uint16)(((value_369 * (uint32)AT(uint8, wide_23, value_368) + 128) >> 8) +
                                                                      value_369 * AT(uint8, wide_23, value_368) + 128) >>
                                                             8;
                                text_24[4 * value_368 + 2] =
                                    (uint16)(((value_369 * (uint32) * (uint8 *)(*((uint64 *)&wide_23 + 1) + value_368) + 128) >> 8) +
                                             value_369 * *(uint8 *)(*((uint64 *)&wide_23 + 1) + value_368) + 128) >>
                                    8;
                                text_24[4 * value_368++ + 3] = -1;
                            } while (value_368 < *pointer_60);
                        }
                        goto LABEL_766;
                    }
                LABEL_790:
                    ((void (*)(char *, uint64, uint64, uint64, uint64, int64))pointer_69[2319])(
                        text_23, *(uint64 *)vector_307.m256_f32, *(uint64 *)&vector_307.m256_f32[2], *(uint64 *)&vector_307.m256_f32[4],
                        *pointer_60, 4);
                    pointer_60 = (uint32 *)*pointer_69;
                    goto LABEL_791;
                }
                ((void (*)(char *, uint64, uint64, uint64, uint64, int64, int64))pointer_69[2319])(
                    text_23, *(uint64 *)vector_307.m256_f32, *(uint64 *)&vector_307.m256_f32[2], *(uint64 *)&vector_307.m256_f32[4],
                    *pointer_60, 4, value_379);
                pointer_60 = (uint32 *)*pointer_69;
                if (*(uint32 *)*pointer_69) {
                    value_372 = *(uint64 *)&vector_307.m256_f32[6];
                    value_373 = 0;
                    text_26 = &text_32[value_453 * value_388];
                    do {
                        value_374 = AT(uint8, value_372, value_373);
                        value_375 = value_374 * ((uint8)text_26[4 * value_373] ^ 0xFF);
                        text_26[4 * value_373] = (uint16)(((uint32)(value_375 + 128) >> 8) + value_375 + 128) >> 8;
                        value_376 = value_374 * ((uint8)text_26[4 * value_373 + 1] ^ 0xFF);
                        text_26[4 * value_373 + 1] = (uint16)(((uint32)(value_376 + 128) >> 8) + value_376 + 128) >> 8;
                        value_377 = value_374 * ((uint8)text_26[4 * value_373 + 2] ^ 0xFF);
                        text_26[4 * value_373++ + 2] = (uint16)(((uint32)(value_377 + 128) >> 8) + value_377 + 128) >> 8;
                    } while (value_373 < *pointer_60);
                }
            LABEL_766:
                value_356 = value_453;
                value_357 = value_429;
            } else {
                value_356 = value_453;
                if (*pointer_60) {
                    value_371 = 0;
                    do {
                        *(uint64 *)&amount_60 =
                            v_pshufb(v_pinsrb(vector_294, (Vec128)AT(uint8, value_364, value_371), 0), vector_295).m128i_u64[0];
                        *(uint32 *)&text_32[4 * value_371++ + (uint32)(value_453 * value_388)] = LOW32(amount_60);
                    } while (value_371 < *pointer_60);
                }
            }
        }
        value_453 = value_356 + 4;
        value_429 = value_357 + 1;
        if (value_357 + 1 < pointer_60[1])
            continue;
        break;
    }
    pointer_71 = (uint64 *)pointer_60;
    LOW32(value_385) = pointer_60[2];
LABEL_799:
    if ((int)value_385 > 0) {
        value_378 = 0;
        do {
            pointer_66 = (void *)pointer_69[value_378 + 2267];
            if (pointer_66) {
                free(pointer_66);
                *(uint128 *)&pointer_69[value_378 + 2266] = 0u;
            }
            pointer_67 = (void *)pointer_69[value_378 + 2268];
            if (pointer_67) {
                free(pointer_67);
                pointer_69[value_378 + 2268] = 0;
                pointer_69[value_378 + 2270] = 0;
            }
            pointer_68 = (void *)pointer_69[value_378 + 2269];
            if (pointer_68) {
                free(pointer_68);
                pointer_69[value_378 + 2269] = 0;
            }
            value_378 += 12;
        } while (12LL * (uint32)value_385 != value_378);
        pointer_71 = (uint64 *)*pointer_69;
    }
    pointer_33 = pointer_69;
    value_152 = arg_1;
    value_224 = (uint64)text_32;
    vector_296 = (Vec128)*pointer_71;
LABEL_482:
    free(pointer_33);
    text_2 = (char *)value_224;
LABEL_483:
    value_229 = 0;
    do {
        if (vector_296.m128_i32[0] * (int64)vector_296.m128_i32[1] == value_229) {
            vector_156 = v_cvtdq2ps(vector_296);
            vector_157.m128_u64[0] = 0x42B8000043200000LL;
            vector_157.m128_u64[1] = 0x42B8000043200000LL;
            value_233 = (int64)text_2;
            value_234 = 1;
            text_29 = (char *)value_233;
            vector_157.m128_u64[0] = v_divps(vector_157, vector_156).m128_u64[0];
            amount_2 = minf(minf(vector_157.m128_f32[0], vector_157.m128_f32[1]), 1.0);
            value_235 = (int)(float)((float)(amount_2 * vector_156.m128_f32[0]) + 0.5);
            if (value_235 < 2)
                value_235 = 1;
            if ((int)(float)((float)(amount_2 * vector_156.m128_f32[1]) + 0.5) >= 2)
                value_234 = (int)(float)((float)(amount_2 * vector_156.m128_f32[1]) + 0.5);
            img_resize_2 = img_resize(value_233, vector_296.m128_i32[0], vector_296.m128_i32[1], value_235, value_234);
            if (!img_resize_2) {
                text_2 = (char *)value_233;
                value_265 = -1;
                goto LABEL_677;
            }
            ptr = img_resize_2;
            *(uint16 *)arg_2 = value_235;
            AT(uint16, arg_2, 2) = value_234;
            AT(uint64, arg_2, 4) = 0x1CC000000001LL;
            pointer_35 = (int *)malloc(0x1CC0u);
            AT(uint64, arg_2, 16) = pointer_35;
            if (!pointer_35)
                goto LABEL_675;
            vector_158.m128_i32[0] = 1325400064;
            vector_158.m128_i32[1] = 1325400064;
            vector_158.m128_i32[2] = 1325400064;
            vector_158.m128_i32[3] = 1325400064;
            vector_159.m128i_i64[0] = 0x50000000BLL;
            vector_159.m128i_i64[1] = 0x50000000BLL;
            vector_160.m128_i32[0] = 1132396544;
            vector_160.m128_i32[1] = 1132396544;
            vector_160.m128_i32[2] = 1132396544;
            vector_160.m128_i32[3] = 1132396544;
            vector_161.m128_i32[0] = 1056964608;
            vector_161.m128_i32[1] = 1056964608;
            vector_161.m128_i32[2] = 1056964608;
            vector_161.m128_i32[3] = 1056964608;
            vector_162.m128_i32[0] = 0x40000000;
            vector_162.m128_i32[1] = 0x40000000;
            vector_162.m128_i32[2] = 0x40000000;
            vector_162.m128_i32[3] = 0x40000000;
            vector_163.m128_i32[0] = 1077936128;
            vector_163.m128_i32[1] = 1077936128;
            vector_163.m128_i32[2] = 1077936128;
            vector_163.m128_i32[3] = 1077936128;
            vector_164.m128_i32[0] = 814313567;
            vector_164.m128_i32[1] = 814313567;
            vector_164.m128_i32[2] = 814313567;
            vector_164.m128_i32[3] = 814313567;
            vector_165.m128_i32[0] = 1058256454;
            vector_165.m128_i32[1] = 1058256454;
            vector_165.m128_i32[2] = 1058256454;
            vector_165.m128_i32[3] = 1058256454;
            pointer_36 = ptr;
            value_236 = value_235 - 1;
            value_237 = (uint32)value_235;
            value_238 = 0;
            value_441 = value_235;
            pointer_74 = (uint64 *)(arg_2 + 16);
            vector_297 = vector_158;
            vector_299 = vector_159;
            vector_158.m128_u64[0] = 0x3F0000001FLL;
            vector_158.m128_u64[1] = 0x3F0000001FLL;
            vector_159.m128i_i64[0] = 0x427C000041F80000LL;
            vector_159.m128i_i64[1] = 0x427C000041F80000LL;
            vector_302 = vector_160;
            vector_305 = vector_161;
            vector_303 = vector_162;
            vector_300 = vector_163;
            vector_298 = vector_158;
            vector_301 = (Vec128)vector_159;
            do {
                *(uint64 *)vector_309.m256_f32 = value_238;
                value_239 = 4 * value_238;
                value_240 = 0;
                do {
                    LOW32(wide_10) = 16843009;
                    DWORD1(wide_10) = 16843009;
                    DWORD2(wide_10) = 16843009;
                    HIGH32(wide_10) = 16843009;
                    pointer_70 = pointer_35;
                    value_386 = value_240;
                    value_242 = 4 * value_240;
                    pointer_37 = s;
                    value_243 = 0;
                    memset(s, 0, 192);
                    *(uint128 *)vector_307.m256_f32 = wide_10;
                    do {
                        value_244 = value_242 | value_243 & 3;
                        value_245 = value_239 + ((uint32)value_243 >> 2);
                        if (value_244 >= value_235)
                            value_244 = value_236;
                        if (value_245 >= value_234)
                            value_245 = value_234 - 1;
                        ++value_243;
                        value_246 = 2 * (value_237 * (int)value_245 + (int)value_244);
                        amount_3 = *(float *)&pointer_36[value_246 + 1];
                        value_247 = pointer_36[value_246];
                        pointer_37->m256_f32[2] = amount_3;
                        *(uint64 *)pointer_37->m256_f32 = value_247;
                        pointer_37 = (Vec256 *)((char *)pointer_37 + 12);
                    } while (value_243 != 16);
                    vector_166 = AS(Vec128, 0u);
                    value_248 = 0;
                    amount_4 = 0.0;
                    pointer_38 = &s[0].m256_f32[2];
                    value_249 = 0;
                    do {
                        if (*((uint8 *)vector_307.m256_f32 + value_248)) {
                            amount_4 = amount_4 + *pointer_38;
                            ++value_249;
                            vector_166 = v_addps(vector_166, (Vec128) * ((uint64 *)pointer_38 - 1));
                        }
                        ++value_248;
                        pointer_38 += 3;
                    } while (value_248 != 16);
                    vector_167 = AS(Vec128, 0u);
                    amount_5 = 0.0;
                    vector_168 = AS(Vec128, 0u);
                    vector_169 = AS(Vec128, 0u);
                    value_250 = 0;
                    pointer_39 = &s[0].m256_f32[2];
                    vector_170.m128_f32[0] = (float)((value_249 == 0) + value_249);
                    vector_170.m128_f32[1] = vector_170.m128_f32[0];
                    vector_170.m128_f32[2] = vector_170.m128_f32[0];
                    vector_170.m128_f32[3] = vector_170.m128_f32[0];
                    amount_6 = amount_4 / vector_170.m128_f32[0];
                    amount_7 = 0.0;
                    vector_171 = v_divps(vector_166, vector_170);
                    amount_8 = 0.0;
                    do {
                        if (*((uint8 *)vector_307.m256_f32 + value_250)) {
                            vector_172 = v_subps((Vec128) * ((uint64 *)pointer_39 - 1), vector_171);
                            vector_173.m128_i32[0] = vector_172.m128_i32[0];
                            vector_173.m128_i32[1] = vector_172.m128_i32[0];
                            vector_173.m128_i32[2] = vector_172.m128_i32[0];
                            vector_173.m128_i32[3] = vector_172.m128_i32[0];
                            vector_174.m128_f32[0] = *pointer_39 - amount_6;
                            vector_174.m128_i32[1] = vector_174.m128_i32[0];
                            vector_174.m128_f32[2] = vector_174.m128_f32[0];
                            vector_174.m128_f32[3] = vector_174.m128_f32[0];
                            amount_5 = (float)(vector_174.m128_f32[0] * vector_172.m128_f32[0]) + amount_5;
                            amount_8 = (float)(vector_174.m128_f32[0] * vector_174.m128_f32[0]) + amount_8;
                            vector_168 = v_fmadd231ps(vector_168, vector_172, vector_173);
                            vector_175.m128_i32[0] = vector_172.m128_i32[1];
                            *(uint64 *)((char *)vector_175.m128_u64 + 4) = JOIN64(vector_172.m128_u32[3], vector_172.m128_u32[1]);
                            vector_175.m128_i32[3] = vector_172.m128_i32[3];
                            vector_167 = v_fmadd231ps(vector_167, vector_172, vector_174);
                            vector_169 = v_fmadd231ps(vector_169, vector_172, vector_175);
                            amount_7 = (float)(vector_174.m128_f32[0] * vector_172.m128_f32[1]) + amount_7;
                        }
                        ++value_250;
                        pointer_39 += 3;
                    } while (value_250 != 16);
                    vector_176.m128_i32[0] = 1065353216;
                    vector_176.m128_i32[1] = 1065353216;
                    vector_176.m128_i32[3] = 1065353216;
                    vector_177.m128_i32[0] = 1065353216;
                    value_251 = 8;
                    do {
                        vector_179.m128_i32[0] = vector_176.m128_i32[1];
                        *(uint64 *)((char *)vector_179.m128_u64 + 4) = JOIN64(vector_176.m128_u32[3], vector_176.m128_u32[1]);
                        vector_179.m128_i32[3] = vector_176.m128_i32[3];
                        amount_9 = (float)(amount_5 * vector_176.m128_f32[0]) + (float)(vector_176.m128_f32[1] * amount_7);
                        vector_176.m128_i32[1] = vector_176.m128_i32[0];
                        vector_176.m128_i32[2] = vector_176.m128_i32[0];
                        vector_176.m128_i32[3] = vector_176.m128_i32[0];
                        vector_177.m128_i32[1] = vector_177.m128_i32[0];
                        vector_177.m128_i32[2] = vector_177.m128_i32[0];
                        vector_177.m128_i32[3] = vector_177.m128_i32[0];
                        amount_10 = (float)((float)(amount_8 * vector_177.m128_f32[0]) + amount_9) + 9.9999997e-10;
                        vector_180 = v_addps(
                            v_fmadd213ps(vector_177, vector_167, v_fmadd213ps(vector_176, vector_168, v_mulps(vector_169, vector_179))),
                            vector_164);
                        *(float *)&value_252 = sqrtf((float)(amount_10 * amount_10) +
                                                     (float)((float)(vector_180.m128_f32[1] * vector_180.m128_f32[1]) +
                                                             (float)((float)(vector_180.m128_f32[0] * vector_180.m128_f32[0]) + 0.0)));
                        if (*(float *)&value_252 <= 0.0)
                            vector_177.m128_i32[0] = 1058256454;
                        else
                            vector_177.m128_f32[0] = amount_10 / *(float *)&value_252;
                        vector_178.m128_i32[0] = value_252;
                        vector_178.m128_i32[1] = value_252;
                        vector_178.m128_i32[2] = value_252;
                        vector_178.m128_i32[3] = value_252;
                        --value_251;
                        LOW8(value_250) = *(float *)&value_252 > 0.0;
                        vector_176 = v_blendvps(vector_165, v_divps(vector_180, vector_178),
                                                (Vec128)v_pslld(v_pbroadcastb((Vec128)(uint32)value_250), 31));
                    } while (value_251);
                    vector_182.m128_i32[0] = vector_176.m128_i32[1];
                    *(uint64 *)((char *)vector_182.m128_u64 + 4) = JOIN64(vector_176.m128_u32[3], vector_176.m128_u32[1]);
                    vector_182.m128_i32[3] = vector_176.m128_i32[3];
                    vector_181 = vector_182;
                    amount_11 = 0.0;
                    pointer_40 = &s[0].m256_f32[2];
                    value_253 = 0;
                    amount_12 = 0.0;
                    do {
                        amount_15 = 0.0;
                        if (*((uint8 *)vector_307.m256_f32 + value_253))
                            amount_15 =
                                (float)(vector_177.m128_f32[0] * (float)(*pointer_40 - amount_6)) +
                                (float)((float)(vector_176.m128_f32[1] * (float)(*(pointer_40 - 1) - vector_171.m128_f32[1])) +
                                        (float)((float)(vector_176.m128_f32[0] * (float)(*(pointer_40 - 2) - vector_171.m128_f32[0])) +
                                                0.0));
                        amount_13 = minf(amount_15, amount_11);
                        amount_11 = amount_13;
                        amount_14 = maxf(amount_15, amount_12);
                        amount_12 = amount_14;
                        ++value_253;
                        pointer_40 += 3;
                    } while (value_253 != 16);
                    amount_16 = 0.0;
                    amount_17 = 0.0;
                    amount_18 = (float)(amount_14 * vector_176.m128_f32[0]) + vector_171.m128_f32[0];
                    if (amount_18 >= 0.0) {
                        amount_17 = 7905.0;
                        if (amount_18 <= 255.0)
                            amount_17 = amount_18 * 31.0;
                    }
                    amount_19 = (float)(amount_14 * vector_176.m128_f32[1]) + vector_171.m128_f32[1];
                    if (amount_19 >= 0.0) {
                        amount_16 = 16065.0;
                        if (amount_19 <= 255.0)
                            amount_16 = amount_19 * 63.0;
                    }
                    amount_20 = (float)(vector_177.m128_f32[0] * amount_14) + amount_6;
                    amount_21 = 0.0;
                    amount_22 = 0.0;
                    if (amount_20 >= 0.0) {
                        amount_22 = 7905.0;
                        if (amount_20 <= 255.0)
                            amount_22 = amount_20 * 31.0;
                    }
                    amount_23 = (float)(amount_13 * vector_176.m128_f32[0]) + vector_171.m128_f32[0];
                    if (amount_23 >= 0.0) {
                        amount_21 = 7905.0;
                        if (amount_23 <= 255.0)
                            amount_21 = amount_23 * 31.0;
                    }
                    vector_181.m128_f32[0] = (float)(amount_13 * vector_176.m128_f32[1]) + vector_171.m128_f32[1];
                    amount_24 = 0.0;
                    vector_183 = AS(Vec128, 0u);
                    if (vector_181.m128_f32[0] >= 0.0) {
                        vector_183 = (Vec128)0x467B0400u;
                        if (vector_181.m128_f32[0] <= 255.0) {
                            vector_183 = vector_181;
                            vector_183.m128_f32[0] = vector_181.m128_f32[0] * 63.0;
                        }
                    }
                    amount_25 = (float)(amount_13 * vector_177.m128_f32[0]) + amount_6;
                    if (amount_25 >= 0.0) {
                        amount_24 = 7905.0;
                        if (amount_25 <= 255.0)
                            amount_24 = amount_25 * 31.0;
                    }
                    vector_184 = vector_183;
                    vector_184.m128_f32[1] = amount_21;
                    value_254 = (int64)(float)((float)(amount_22 / 255.0) + 0.5) |
                                ((int64)(float)((float)(amount_17 / 255.0) + 0.5) << 11) |
                                (32 * (int64)(float)((float)(amount_16 / 255.0) + 0.5));
                    vector_185 = v_addps(vector_305, v_divps(vector_184, vector_302));
                    vector_186 = (Vec128)v_cvttps2dq(vector_185);
                    vector_187 =
                        v_psllvd((Vec128)(*(uint128 *)&vector_186 | *(uint128 *)&PUT_DOWN(v_cvttps2dq(v_subps(vector_185, vector_297))) &
                                                                        *(uint128 *)&PUT_DOWN(v_psrad(vector_186, 31))),
                                 (Vec128)block_cfd40);
                    value_255 =
                        (int64)(float)((float)(amount_24 / 255.0) + 0.5) | vector_187.m128i_i32[0] | v_pshufd(vector_187, 85).m128i_u32[0];
                    value_256 = value_255;
                    if (value_254 > value_255)
                        value_256 = (int64)(float)((float)(amount_22 / 255.0) + 0.5) |
                                    ((int64)(float)((float)(amount_17 / 255.0) + 0.5) << 11) |
                                    (32 * (int64)(float)((float)(amount_16 / 255.0) + 0.5));
                    if (value_254 < value_255)
                        value_255 = (int64)(float)((float)(amount_22 / 255.0) + 0.5) |
                                    ((int64)(float)((float)(amount_17 / 255.0) + 0.5) << 11) |
                                    (32 * (int64)(float)((float)(amount_16 / 255.0) + 0.5));
                    value_257 = value_256;
                    if (value_249 < 16) {
                        value_257 = value_255;
                        value_255 = value_256;
                    }
                    vector_188.m128i_i32[0] = value_255;
                    vector_188.m128i_i32[1] = value_255;
                    vector_188.m128i_i32[2] = value_255;
                    vector_188.m128i_i32[3] = value_255;
                    amount_26 = (float)(255.0 * (float)(value_257 & 0x1F)) / 31.0;
                    vector_189 = v_divps(v_mulps(vector_302, v_cvtdq2ps((Vec128)(*(uint128 *)&vector_298 &
                                                                                 *(uint128 *)&PUT_DOWN(v_psrlvd(vector_188, vector_299))))),
                                         vector_301);
                    vector_310.m256_f32[2] = amount_26;
                    amount_27 = (float)(255.0 * (float)(value_255 & 0x1F)) / 31.0;
                    vector_190.m128i_i32[0] = value_257;
                    vector_190.m128i_i32[1] = value_257;
                    vector_190.m128i_i32[2] = value_257;
                    vector_190.m128i_i32[3] = value_257;
                    vector_310.m256_f32[5] = amount_27;
                    vector_191 = v_divps(v_mulps(vector_302, v_cvtdq2ps((Vec128)(*(uint128 *)&vector_298 &
                                                                                 *(uint128 *)&PUT_DOWN(v_psrlvd(vector_190, vector_299))))),
                                         vector_301);
                    *(uint64 *)vector_310.m256_f32 = vector_191.m128_u64[0];
                    *(uint64 *)&vector_310.m256_f32[3] = vector_189.m128_u64[0];
                    if (value_249 >= 16) {
                        vector_193 = vector_303;
                        vector_192 = vector_300;
                        value_258 = 4;
                        amount_28 = (float)((float)(amount_26 * 2.0) + amount_27) / 3.0;
                        value_259 = v_divps(v_fmadd213ps(vector_303, vector_191, vector_189), vector_300).m128_u64[0];
                    } else {
                        vector_192 = vector_300;
                        value_258 = 3;
                        amount_28 = (float)(amount_26 + amount_27) * 0.5;
                        vector_193 = vector_303;
                        value_259 = v_mulps(v_addps(vector_191, vector_189), vector_305).m128_u64[0];
                    }
                    value_260 = 0;
                    value_261 = 0;
                    *(uint64 *)&vector_310.m256_f32[6] = value_259;
                    *(uint64 *)&vector_311.m256_f32[1] = v_divps(v_fmadd213ps(vector_189, vector_193, vector_191), vector_192).m128_u64[0];
                    vector_311.m256_f32[0] = amount_28;
                    vector_311.m256_f32[3] = (float)((float)(amount_27 * 2.0) + amount_26) / 3.0;
                    do {
                        value_264 = *((uint8 *)vector_307.m256_f32 + value_260);
                        value_262 = 0;
                        if (value_264 && value_257 != value_255) {
                            pointer_41 = &vector_310.m256_f32[2];
                            amount_29 = 1.0e30;
                            value_262 = 0;
                            for (i2 = 0; i2 != value_258; ++i2) {
                                amount_30 = (float)((float)(s[0].m256_f32[3 * value_260 + 2] - *pointer_41) *
                                                    (float)(s[0].m256_f32[3 * value_260 + 2] - *pointer_41)) +
                                            (float)((float)((float)(s[0].m256_f32[3 * value_260 + 1] - *(pointer_41 - 1)) *
                                                            (float)(s[0].m256_f32[3 * value_260 + 1] - *(pointer_41 - 1))) +
                                                    (float)((float)((float)(s[0].m256_f32[3 * value_260] - *(pointer_41 - 2)) *
                                                                    (float)(s[0].m256_f32[3 * value_260] - *(pointer_41 - 2))) +
                                                            0.0));
                                value_54 = amount_29 <= amount_30;
                                amount_29 = minf(amount_30, amount_29);
                                if (!value_54)
                                    value_262 = i2;
                                pointer_41 += 3;
                            }
                        }
                        if (!value_264)
                            value_262 = 3;
                        value_263 = 2 * value_260++;
                        value_261 |= value_262 << value_263;
                    } while (value_260 != 16);
                    value_235 = value_441;
                    value_241 = value_257 | (value_255 << 16);
                    pointer_36 = ptr;
                    *pointer_70 = value_241;
                    pointer_70[1] = value_261;
                    value_240 = value_386 + 1;
                    pointer_35 = pointer_70 + 2;
                } while (value_386 != 39);
                value_238 = (uint32)(LOW32(vector_309.m256_f32[0]) + 1);
            } while (LOW32(vector_309.m256_f32[0]) != 22);
        LABEL_674:
            text_2 = text_29;
            value_265 = -(*pointer_74 == 0);
        LABEL_676:
            free(pointer_36);
            goto LABEL_677;
        }
        value_54 = (uint8)text_2[4 * value_229++ + 3] <= 0xEFu;
    } while (!value_54);
    if (vector_296.m128_i32[1] <= 0) {
        vector_152 = vector_296;
        vector_153 = AS(Vec128, 0u);
    } else {
        vector_152 = vector_296;
        vector_153 = AS(Vec128, 0u);
        value_230 = 0;
        do {
            while (vector_296.m128_i32[0] <= 0) {
                if (++value_230 == vector_296.m128_u32[1])
                    goto LABEL_569;
            }
            value_231 = value_230 + 1;
            value_232 = 0;
            do {
                while ((uint8)text_2[4 * value_232 + 3 + 4 * vector_296.m128_i32[0] * value_230] > 3u) {
                    vector_154 = (Vec128)(uint32)value_232++;
                    vector_154.m128i_i32[1] = value_230;
                    vector_152 = (Vec128)v_pminsd((Vec128)vector_152, vector_154);
                    vector_155 = (Vec128)(uint32)value_232;
                    vector_155.m128i_i32[1] = value_230 + 1;
                    vector_153 = (Vec128)v_pmaxsd((Vec128)vector_153, vector_155);
                    if (value_232 == vector_296.m128_u32[0])
                        goto LABEL_494;
                }
                ++value_232;
            } while (value_232 != vector_296.m128_u32[0]);
        LABEL_494:
            ++value_230;
        } while (value_231 != vector_296.m128_u32[1]);
    }
LABEL_569:
    value_265 = -1;
    if ((v_pcmpgtd((Vec128)vector_153, (Vec128)vector_152).m128i_u8[0] & 1) != 0) {
        vector_194 = (Vec128)v_psubd((Vec128)vector_153, (Vec128)vector_152);
        value_266 = vector_194.m128_i32[1];
        value_267 = vector_194.m128_i32[1];
        if (vector_194.m128_i32[0] > vector_194.m128_i32[1])
            value_267 = vector_194.m128_i32[0];
        if (value_152 == 256) {
            value_152 = 480;
            if (vector_194.m128_i32[0] < vector_194.m128_i32[1])
                value_266 = vector_194.m128_i32[0];
            amount_31 = (float)value_266;
            value_268 = 480;
            if (value_267 < 480)
                value_268 = value_267;
            amount_32 = amount_31 * (float)value_268;
            amount_33 = (float)value_267;
            if ((float)((float)value_267 * 30.0) < amount_32)
                value_152 = 256;
        } else {
            amount_33 = (float)value_267;
        }
        vector_195.m128i_i32[0] = -2;
        vector_195.m128i_i32[1] = -2;
        vector_195.m128i_i32[2] = -2;
        vector_195.m128i_i32[3] = -2;
        vector_196 = (Vec128)0x3F800000u;
        *(float *)&value_269 = minf((float)value_152 / amount_33, 1.0);
        vector_197.m128_i32[0] = value_269;
        vector_197.m128_i32[1] = value_269;
        vector_197.m128_i32[2] = value_269;
        vector_197.m128_i32[3] = value_269;
        vector_198 = v_cvttps2dq(v_roundps(v_mulps(vector_197, v_cvtdq2ps(vector_194)), 10));
        vector_199.m128i_i32[0] = 31;
        vector_199.m128i_i32[1] = 31;
        vector_199.m128i_i32[2] = 31;
        vector_199.m128i_i32[3] = 31;
        vector_200 = v_cvtdq2ps(vector_198);
        vector_201 = v_paddd((Vec128)vector_198, vector_199);
        vector_202 = v_psrld(v_psrad(vector_201, 31), 27);
        vector_203 = v_psrad(v_paddd(vector_201, vector_202), 5);
        value_270 = vector_203.m128i_i32[1];
        value_271 = vector_203.m128i_i32[0];
        vector_204 = v_paddd(vector_203, v_pcmpeqd(vector_202, vector_202));
        value_272 = value_271 * value_270;
        value_273 = mm_movemask_pd((Vec128)v_pmovsxdq(v_pcmpeqd((Vec128)0, vector_204)));
        vector_205 = v_divps(v_cvtdq2ps((Vec128)v_paddd(vector_195, v_pslld(vector_204, 5))), vector_200);
        value_274 = value_273 >> 1;
        amount_34 = vector_205.m128_f32[1];
        if ((value_273 & 1) != 0 || value_274 ||
            (vector_206 = vector_205, vector_206.m128_i32[0] = minf(minf(vector_205.m128_f32[0], vector_205.m128_f32[1]), 1.0),
             vector_206.m128_f32[0] < 0.77999997)) {
            value_275 = value_271 * value_270;
        } else {
            value_275 = value_271 * value_270;
            if (vector_204.m128i_i32[0] * vector_204.m128i_i32[1] < value_272) {
                vector_196 = vector_206;
                value_275 = vector_204.m128i_i32[0] * vector_204.m128i_i32[1];
            }
        }
        value_276 = vector_198.m128_i32[1] + 62;
        amount_35 = (float)(32 * value_270 - 2) / vector_200.m128_f32[1];
        if (!(value_273 & 1 | ((uint32)(vector_198.m128_i32[1] + 62) < 0x3F))) {
            amount_36 = minf(minf(vector_205.m128_f32[0], amount_35), 1.0);
            vector_205.m128_f32[0] = amount_36;
            if (amount_36 >= 0.77999997 && value_270 * vector_204.m128i_i32[0] <= value_275 &&
                (value_270 * vector_204.m128i_i32[0] != value_275 || value_275 != value_272 && vector_196.m128_f32[0] < amount_36)) {
                vector_196 = vector_205;
                value_275 = value_270 * vector_204.m128i_i32[0];
            }
        }
        vector_207 = AS(Vec128, 0u);
        vector_207.m128_f32[0] = (float)(32 * value_271 - 2);
        value_277 = vector_198.m128_i32[0] + 62;
        amount_37 = vector_207.m128_f32[0] / vector_200.m128_f32[0];
        vector_208 = vector_207;
        vector_208.m128_f32[0] = amount_37;
        if (!(value_274 | ((uint32)(vector_198.m128_i32[0] + 62) < 0x3F))) {
            vector_209 = vector_208;
            amount_38 = minf(minf(amount_37, amount_34), 1.0);
            vector_209.m128_f32[0] = amount_38;
            if (amount_38 >= 0.77999997 && value_271 * vector_204.m128i_i32[1] <= value_275 &&
                (value_271 * vector_204.m128i_i32[1] != value_275 || value_275 != value_272 && vector_196.m128_f32[0] < amount_38)) {
                vector_196 = vector_209;
                value_275 = value_271 * vector_204.m128i_i32[1];
            }
        }
        vector_210 = vector_208;
        vector_210.m128_i32[0] = minf(minf(amount_37, amount_35), 1.0);
        vector_211 = vector_196;
        if (value_272 < value_275)
            vector_211 = vector_210;
        value_278 = vector_196.m128_i32[0];
        if (value_276 >= 0x3F)
            value_278 = v_blendvps(vector_211, vector_196, v_cmpltss(vector_210, (Vec128)0x3F47AE14u)).m128_u32[0];
        if (value_277 >= 0x3F)
            vector_196.m128_i32[0] = value_278;
        *(float *)vector_212.m128i_i32 = *(float *)&value_269 * vector_196.m128_f32[0];
        vector_213.m128_i32[0] = 1056964608;
        vector_213.m128_i32[1] = 1056964608;
        vector_213.m128_i32[2] = 1056964608;
        vector_213.m128_i32[3] = 1056964608;
        vector_214.m128i_i32[0] = 1;
        vector_214.m128i_i32[1] = 1;
        vector_214.m128i_i32[2] = 1;
        vector_214.m128i_i32[3] = 1;
        *(float *)&vector_212.m128i_i32[1] = *(float *)&value_269 * vector_196.m128_f32[0];
        *(float *)&vector_212.m128i_i32[2] = *(float *)&value_269 * vector_196.m128_f32[0];
        *(float *)&vector_212.m128i_i32[3] = *(float *)&value_269 * vector_196.m128_f32[0];
        vector_215 = v_pcmpeqd(vector_212, vector_212);
        vector_216 = v_pmaxsd((Vec128)v_cvttps2dq(v_addps(v_mulps((Vec128)vector_212, v_cvtdq2ps(vector_296)), vector_213)), vector_214);
        vector_217 = (Vec128)v_cvttps2dq(v_mulps((Vec128)vector_212, v_cvtdq2ps(vector_152)));
        vector_218.m128i_i32[0] = value_152;
        vector_218.m128i_i32[1] = value_152;
        vector_218.m128i_i32[2] = value_152;
        vector_218.m128i_i32[3] = value_152;
        vector_219 = v_psubd(
            v_pminsd(v_pminsd(v_paddd(vector_218, vector_217), vector_216),
                     v_psubd((Vec128)v_cvttps2dq(v_addps(v_mulps((Vec128)vector_212, v_cvtdq2ps(vector_153)), vector_213)), vector_215)),
            vector_217);
        if (v_testpdc((Vec128)v_pmovsxdq(v_pcmpgtd(vector_219, (Vec128)0)), (Vec128)vector_215)) {
            value_442 = vector_217.m128i_i64[0];
            vector_318 = vector_213;
            img_resize_3 =
                img_resize(text_2, vector_296.m128_i32[0], vector_296.m128_i32[1], vector_216.m128i_i32[0], vector_216.m128i_i32[1]);
            if (img_resize_3) {
                img_resize_4 = img_resize_3;
                text_29 = text_2;
                value_279 = 0;
                memset(s, 0, 0x400u);
                value_457 = (int)value_442;
                value_425 = HIGH32(value_442);
                value_280 = 0;
                value_281 = (int64)&img_resize_4[2 * (int)value_442 + 1 + 2 * vector_216.m128i_u32[0] * (int64)HIGH_INT32(value_442)] + 4;
                value_282 = 0;
                do {
                    pointer_42 = (float *)value_281;
                    value_283 = vector_219.m128i_u32[0];
                    do {
                        value_284 = (int)*pointer_42;
                        if (value_284 >= 32) {
                            ++value_282;
                            ++LOW32(s[0].m256_f32[value_284]);
                            value_280 -= ((uint32)value_284 < 0xF0) - 1;
                        }
                        pointer_42 += 4;
                        --value_283;
                    } while (value_283);
                    ++value_279;
                    value_281 += 16LL * vector_216.m128i_u32[0];
                } while (value_279 != vector_219.m128i_u32[1]);
                value_433 = (uint32)(vector_219.m128i_i32[0] + 3) >> 2;
                value_455 = vector_216.m128i_u32[0];
                value_285 = -1;
                value_437 = vector_219.m128i_i32[0];
                ptr = img_resize_4;
                value_418 = vector_219.m128i_i32[1];
                value_456 = (uint32)(vector_219.m128i_i32[1] + 3) >> 2;
                if (value_282) {
                    value_286 = arg_2;
                    if (10 * value_280 < value_282) {
                        value_287 = 0;
                        value_288 = 0;
                        while (1) {
                            value_288 += LOW32(s[0].m256_f32[value_287]);
                            if (2 * value_288 > value_282)
                                break;
                            if (++value_287 == 255)
                                goto LABEL_622;
                        }
                        value_285 = value_287;
                    }
                } else {
                    value_286 = arg_2;
                }
            LABEL_622:
                *(uint32 *)value_286 = v_pshuflw(vector_216, 232).m128i_u32[0];
                AT(uint32, value_286, 4) =
                    ((vector_219.m128i_i32[0] << 11) + 63488) & 0xFFFF0000 | ((vector_219.m128i_i32[1] << 19) + 16252928) & 0xFF000000 | 3;
                value_289 = 16 * value_433 * value_456 + 16;
                AT(uint32, value_286, 8) = value_289;
                pointer_43 = calloc(1u, value_289);
                AT(uint64, value_286, 16) = pointer_43;
                if (pointer_43) {
                    value_290 = value_457;
                    vector_220.m128_i32[0] = 1031798784;
                    vector_220.m128_i32[1] = 1031798784;
                    vector_220.m128_i32[2] = 1031798784;
                    vector_220.m128_i32[3] = 1031798784;
                    vector_221.m128_i32[0] = 814313567;
                    vector_221.m128_i32[1] = 814313567;
                    vector_221.m128_i32[2] = 814313567;
                    vector_221.m128_i32[3] = 814313567;
                    LOW32(wide_11) = 1132396544;
                    DWORD1(wide_11) = 1132396544;
                    DWORD2(wide_11) = 1132396544;
                    HIGH32(wide_11) = 1132396544;
                    LOW32(wide_12) = 1132396544;
                    DWORD1(wide_12) = 1132396544;
                    DWORD2(wide_12) = 1132396544;
                    HIGH32(wide_12) = 1132396544;
                    LOW32(wide_13) = 32;
                    DWORD1(wide_13) = 32;
                    DWORD2(wide_13) = 32;
                    HIGH32(wide_13) = 32;
                    LOW32(wide_14) = 32;
                    DWORD1(wide_14) = 32;
                    DWORD2(wide_14) = 32;
                    HIGH32(wide_14) = 32;
                    LOW32(wide_15) = 0x80000000;
                    DWORD1(wide_15) = 0x80000000;
                    DWORD2(wide_15) = 0x80000000;
                    HIGH32(wide_15) = 0x80000000;
                    pointer_36 = img_resize_4;
                    value_291 = value_437;
                    pointer_74 = (uint64 *)(value_286 + 16);
                    *pointer_43 = value_457;
                    pointer_43[1] = WORD2(value_442);
                    pointer_43[2] = value_437;
                    pointer_43[3] = value_418;
                    *((uint8 *)pointer_43 + 8) = -1;
                    *((uint8 *)pointer_43 + 9) = value_285;
                    value_292 = vector_216.m128i_u32[0];
                    value_293 = value_290;
                    pointer_44 = (uint64 *)(pointer_43 + 8);
                    value_294 = 0;
                    value_295 = value_418;
                    vector_321 = vector_220;
                    *(uint128 *)vector_304.m256_f32 = wide_11;
                    *(uint128 *)&vector_304.m256_f32[4] = wide_12;
                    *(uint128 *)vector_309.m256_f32 = wide_13;
                    *(uint128 *)&vector_309.m256_f32[4] = wide_14;
                    wide_25 = wide_15;
                    vector_319 = vector_221;
                    do {
                        value_468 = value_294;
                        value_422 = 4 * value_294;
                        value_296 = 0;
                        do {
                            pointer_75 = pointer_44;
                            value_446 = value_296;
                            value_304 = 4 * value_296;
                            pointer_45 = &vector_310;
                            value_305 = 0;
                            memset(&vector_317, 0, sizeof(vector_317));
                            memset(&vector_316, 0, sizeof(vector_316));
                            memset(&vector_315, 0, sizeof(vector_315));
                            memset(&vector_314, 0, sizeof(vector_314));
                            memset(&vector_313, 0, sizeof(vector_313));
                            memset(&vector_312, 0, sizeof(vector_312));
                            memset(&vector_311, 0, sizeof(vector_311));
                            memset(&vector_310, 0, sizeof(vector_310));
                            do {
                                value_306 = value_304 | value_305 & 3;
                                if (value_306 < value_291) {
                                    value_307 = value_422 + ((uint32)value_305 >> 2);
                                    if (value_307 < value_295)
                                        *(uint128 *)pointer_45->m256_f32 = *(uint128 *)&pointer_36[2 * value_292 * (value_425 + value_307) +
                                                                                                   2 * value_293 + 2 * (uint32)value_306];
                                }
                                ++value_305;
                                pointer_45 = (Vec256 *)((char *)pointer_45 + 16);
                            } while (value_305 != 16);
                            vector_223 = AS(Vec128, 0u);
                            amount_39 = 0.0;
                            value_308 = 3;
                            amount_40 = 0.0;
                            do {
                                vector_224.m128_i32[0] = LOW32(vector_310.m256_f32[value_308]);
                                vector_224.m128_i32[1] = vector_224.m128_i32[0];
                                vector_224.m128_i32[2] = vector_224.m128_i32[0];
                                vector_224.m128_i32[3] = vector_224.m128_i32[0];
                                vector_225 = (Vec128) * (uint64 *)((char *)&value_465 + value_308 * 4);
                                amount_39 = (float)(vector_224.m128_f32[0] * *(float *)((char *)&value_467 + value_308 * 4)) + amount_39;
                                value_308 += 4;
                                vector_223 = v_fmadd231ps(vector_223, vector_224, vector_225);
                                amount_40 = amount_40 + vector_224.m128_f32[0];
                            } while (value_308 != 67);
                            pointer_46 = &vector_310;
                            value_309 = 0;
                            value_469 = vector_223.m128_u64[0];
                            amount_62 = amount_39;
                            do {
                                if (vector_310.m256_f32[4 * value_309 + 3] <= 0.5) {
                                    value_310 = 0;
                                    do {
                                        amount_41 = 0.0;
                                        if (amount_40 > 0.0)
                                            amount_41 = *((float *)&value_469 + value_310) / amount_40;
                                        pointer_46->m256_f32[value_310] = amount_41;
                                        if (vector_310.m256_f32[4 * value_309 + 3] > 0.5)
                                            break;
                                    } while (value_310++ < 2);
                                }
                                ++value_309;
                                pointer_46 = (Vec256 *)((char *)pointer_46 + 16);
                            } while (value_309 != 16);
                            vector_226 = AS(Vec128, 0u);
                            value_311 = 0;
                            vector_227 = AS(Vec128, 0u);
                            vector_228 = AS(Vec128, 0u);
                            vector_229 = v_addps(
                                v_addps(
                                    v_addps(
                                        v_addps(
                                            v_addps(
                                                v_addps(
                                                    v_addps(
                                                        v_addps(
                                                            v_addps(
                                                                v_addps(
                                                                    v_addps(
                                                                        v_addps(
                                                                            v_addps(
                                                                                v_addps(
                                                                                    v_addps(v_addps(v_mulps(vector_321,
                                                                                                            *(Vec128 *)vector_310.m256_f32),
                                                                                                    (Vec128)0),
                                                                                            v_mulps(vector_321,
                                                                                                    *(Vec128 *)&vector_310.m256_f32[4])),
                                                                                    v_mulps(vector_321, *(Vec128 *)vector_311.m256_f32)),
                                                                                v_mulps(vector_321, *(Vec128 *)&vector_311.m256_f32[4])),
                                                                            v_mulps(vector_321, *(Vec128 *)vector_312.m256_f32)),
                                                                        v_mulps(vector_321, *(Vec128 *)&vector_312.m256_f32[4])),
                                                                    v_mulps(vector_321, *(Vec128 *)vector_313.m256_f32)),
                                                                v_mulps(vector_321, *(Vec128 *)&vector_313.m256_f32[4])),
                                                            v_mulps(vector_321, *(Vec128 *)vector_314.m256_f32)),
                                                        v_mulps(vector_321, *(Vec128 *)&vector_314.m256_f32[4])),
                                                    v_mulps(vector_321, *(Vec128 *)vector_315.m256_f32)),
                                                v_mulps(vector_321, *(Vec128 *)&vector_315.m256_f32[4])),
                                            v_mulps(vector_321, *(Vec128 *)vector_316.m256_f32)),
                                        v_mulps(vector_321, *(Vec128 *)&vector_316.m256_f32[4])),
                                    v_mulps(vector_321, *(Vec128 *)vector_317.m256_f32)),
                                v_mulps(vector_321, *(Vec128 *)&vector_317.m256_f32[4]));
                            *(Vec128 *)vector_230.m256_f32 = vector_229;
                            vector_231 = AS(Vec128, 0u);
                            do {
                                vector_232 = *(Vec128 *)&vector_310.m256_f32[value_311];
                                value_311 += 4;
                                vector_233 = v_subps(vector_232, vector_229);
                                vector_234.m128_i32[0] = vector_233.m128_i32[0];
                                vector_234.m128_i32[1] = vector_233.m128_i32[0];
                                vector_234.m128_i32[2] = vector_233.m128_i32[0];
                                vector_234.m128_i32[3] = vector_233.m128_i32[0];
                                vector_228 = v_fmadd231ps(vector_228, vector_233, v_shufps(vector_233, vector_233, 85));
                                vector_227 = v_fmadd231ps(vector_227, vector_233, vector_234);
                                vector_231 = v_fmadd231ps(vector_231, vector_233, v_shufps(vector_233, vector_233, 170));
                                vector_226 = v_fmadd231ps(vector_226, vector_233, v_shufps(vector_233, vector_233, 255));
                            } while (value_311 != 64);
                            amount_42 = vector_228.m128_f32[1];
                            if (vector_228.m128_f32[1] <= vector_227.m128_f32[0]) {
                                amount_42 = vector_227.m128_f32[0];
                                LOW32(amount_43) = 1065353216;
                                vector_236.m128_i32[0] = 1065353216;
                                vector_235.m128_i32[0] = 1065353216;
                                *(float *)&value_312 = 1.0;
                            } else {
                                value_312 = vector_226.m128_i32[1];
                                LOW32(amount_43) = vector_231.m128_i32[1];
                                vector_235.m128_i32[0] = vector_227.m128_i32[1];
                                vector_236.m128_i32[0] = vector_228.m128_i32[1];
                            }
                            amount_44 = *(float *)v_shufpd((Vec128)vector_231, (Vec128)vector_231, 1).m128d_f64;
                            if (amount_44 > amount_42) {
                                value_312 = *(uint128 *)&PUT_DOWN(v_shufpd((Vec128)vector_226, (Vec128)vector_226, 1));
                                vector_236.m128_i32[0] = *(uint128 *)&PUT_DOWN(v_shufpd((Vec128)vector_228, (Vec128)vector_228, 1));
                                vector_235.m128_i32[0] = *(uint128 *)&PUT_DOWN(v_shufpd((Vec128)vector_227, (Vec128)vector_227, 1));
                                amount_42 = amount_44;
                                *(float *)&amount_43 = amount_44;
                            }
                            amount_45 = v_shufps(vector_226, vector_226, 255).m128_f32[0];
                            if (amount_45 > amount_42) {
                                LOW32(amount_43) = v_shufps(vector_231, vector_231, 255).m128_u32[0];
                                vector_236.m128_i32[0] = v_shufps(vector_228, vector_228, 255).m128_u32[0];
                                vector_235.m128_i32[0] = v_shufps(vector_227, vector_227, 255).m128_u32[0];
                                *(float *)&value_312 = amount_45;
                            }
                            value_313 = 8;
                            do {
                                vector_235.m128_i32[1] = vector_235.m128_i32[0];
                                vector_235.m128_i32[2] = vector_235.m128_i32[0];
                                vector_235.m128_i32[3] = vector_235.m128_i32[0];
                                vector_236.m128_i32[1] = vector_236.m128_i32[0];
                                vector_236.m128_i32[2] = vector_236.m128_i32[0];
                                vector_236.m128_i32[3] = vector_236.m128_i32[0];
                                vector_237 = v_fmadd213ps(vector_236, vector_228, v_fmadd213ps(vector_235, vector_227, vector_221));
                                vector_238.m128_i32[0] = LOW32(amount_43);
                                vector_238.m128_i32[1] = LOW32(amount_43);
                                vector_238.m128_i32[2] = LOW32(amount_43);
                                vector_238.m128_i32[3] = LOW32(amount_43);
                                vector_239.m128_i32[0] = value_312;
                                vector_239.m128_i32[1] = value_312;
                                vector_239.m128_i32[2] = value_312;
                                vector_239.m128_i32[3] = value_312;
                                vector_240 = v_fmadd213ps(vector_239, vector_226, v_fmadd213ps(vector_238, vector_231, vector_237));
                                vector_238.m128_f32[0] = *(float *)v_shufpd((Vec128)vector_240, (Vec128)vector_240, 1).m128d_f64;
                                amount_46 = v_shufps(vector_240, vector_240, 255).m128_f32[0];
                                amount_47 = (float)(amount_46 * amount_46) +
                                            (float)((float)(vector_238.m128_f32[0] * vector_238.m128_f32[0]) +
                                                    (float)((float)(vector_240.m128_f32[1] * vector_240.m128_f32[1]) +
                                                            (float)((float)(vector_240.m128_f32[0] * vector_240.m128_f32[0]) + 0.0)));
                                vector_235 = vector_318;
                                vector_241 = vector_318;
                                *(float *)&value_314 = sqrtf(amount_47);
                                if (*(float *)&value_314 > 0.0) {
                                    vector_242.m128_i32[0] = value_314;
                                    vector_242.m128_i32[1] = value_314;
                                    vector_242.m128_i32[2] = value_314;
                                    vector_242.m128_i32[3] = value_314;
                                    vector_235 = v_divps(vector_240, vector_242);
                                    vector_241 = vector_235;
                                }
                                vector_236.m128_i32[0] = vector_235.m128_i32[1];
                                *(uint64 *)&amount_43 = *(uint128 *)&PUT_DOWN(v_shufpd((Vec128)vector_235, (Vec128)vector_235, 1));
                                value_312 = v_shufps(vector_235, vector_235, 255).m128_u32[0];
                                --value_313;
                            } while (value_313);
                            *(Vec128 *)vector_243.m256_f32 = vector_241;
                            *(Vec128 *)&vector_243.m256_f32[4] = vector_235;
                            *(uint64 *)&amount_48 = *(uint128 *)&PUT_DOWN(v_shufpd((Vec128)vector_229, (Vec128)vector_229, 1));
                            *(uint64 *)&wide_16 = v_shufps(vector_229, vector_229, 255).m128_u64[0];
                            vector_244 = AS(Vec128, 0u);
                            value_315 = 3;
                            do {
                                amount_49 =
                                    (float)(*(float *)&amount_43 *
                                            (float)(*(float *)((char *)&value_467 + value_315 * 4) - *(float *)&amount_48)) +
                                    (float)((float)(vector_235.m128_f32[1] *
                                                    (float)(*(float *)((char *)&value_466 + value_315 * 4) - vector_229.m128_f32[1])) +
                                            (float)((float)(vector_235.m128_f32[0] *
                                                            (float)(*(float *)((char *)&value_465 + value_315 * 4) -
                                                                    vector_229.m128_f32[0])) +
                                                    0.0));
                                amount_50 = vector_310.m256_f32[value_315];
                                value_315 += 4;
                                vector_245.m128_f32[0] =
                                    (float)(*(float *)&value_312 * (float)(amount_50 - *(float *)&wide_16)) + amount_49;
                                vector_245.m128_i32[1] = vector_245.m128_i32[0];
                                vector_245.m128_i32[2] = vector_245.m128_i32[0];
                                vector_245.m128_i32[3] = vector_245.m128_i32[0];
                                vector_244 =
                                    v_blendvps(vector_244, vector_245,
                                               v_cmpltps(v_blendps(vector_244, vector_245, 1), v_blendps(vector_244, vector_245, 2)));
                            } while (value_315 != 67);
                            *(Vec128 *)vector_246.m256i_i8 = v_shufps(vector_244, vector_244, 80);
                            vector_246.m256i_i64[2] = 0;
                            vector_246.m256i_i64[3] = 0;
                            *(Vec128 *)&vector_230.m256_f32[4] = vector_229;
                            value_316 = 0;
                            value_317 = 0;
                            value_318 = 0;
                            value_319 = 0;
                            value_320 = 0;
                            vector_247 = (Vec256)v256_permpd(vector_246, 80);
                            wide_17 = *(uint128 *)vector_247.m256_f32;
                            vector_248 = v256_fmadd213ps(vector_243, vector_247, vector_230);
                            vector_249 = v256_minps(vector_304, vector_248);
                            vector_250 = v256_cmpnltps(vector_248, block_dc0e0);
                            wide_18 = *(uint128 *)vector_250.m256_f32;
                            value_413 = 0;
                            value_405 = 0;
                            value_402 = 0;
                            value_431 = 0;
                            value_435 = 0;
                            value_440 = 0;
                            amount_61 = 1.0e30;
                            *(uint64 *)&wide_19 = *(uint64 *)vector_250.m256_f32 & *(uint64 *)vector_249.m256_f32;
                            *((uint64 *)&wide_19 + 1) = *(uint64 *)&vector_250.m256_f32[2] & *(uint64 *)&vector_249.m256_f32[2];
                            *(uint64 *)&wide_20 = *(uint64 *)&vector_250.m256_f32[4] & *(uint64 *)&vector_249.m256_f32[4];
                            *((uint64 *)&wide_20 + 1) = *(uint64 *)&vector_250.m256_f32[6] & *(uint64 *)&vector_249.m256_f32[6];
                            *(uint128 *)vector_307.m256_f32 = wide_19;
                            *(uint128 *)&vector_307.m256_f32[4] = wide_20;
                            value_321 = 0;
                            vector_308 = AS(Vec128, 0u);
                            do {
                                value_382 = value_319;
                                value_427 = value_317;
                                value_387 = value_316;
                                value_444 = value_318;
                                img_end(&value_463, &vector_307, *(double *)&value_321, *(double *)&wide_18, *(double *)&wide_17, amount_48,
                                        *(double *)&wide_16, amount_43, *(double *)vector_235.m128_u64);
                                img_end(&value_458, (int64)&vector_307.m256_f32[4], *(double *)&value_321, *(double *)&wide_18,
                                        *(double *)&wide_17, amount_48, amount_51, amount_52, *(double *)vector_235.m128_u64);
                                value_322 = value_462;
                                value_323 = value_461;
                                value_324 = value_467;
                                value_325 = value_466;
                                value_326 = value_460;
                                value_327 = value_465;
                                value_328 = value_464;
                                value_329 = value_463;
                                value_398 = value_458;
                                value_409 = value_459;
                                vector_251.m256i_i32[0] = value_462 + 2 * value_461;
                                vector_251.m256i_i32[1] = vector_251.m256i_i32[0];
                                vector_251.m256i_i32[2] = vector_251.m256i_i32[0];
                                vector_251.m256i_i32[3] = vector_251.m256i_i32[0];
                                vector_251.m256i_i32[4] = vector_251.m256i_i32[0];
                                vector_251.m256i_i32[5] = vector_251.m256i_i32[0];
                                vector_251.m256i_i32[6] = vector_251.m256i_i32[0];
                                vector_251.m256i_i32[7] = vector_251.m256i_i32[0];
                                value_330 = 0;
                                LOW32(vector_252.m256_f32[0]) = value_467 + 2 * value_466;
                                vector_252.m256_f32[1] = vector_252.m256_f32[0];
                                vector_252.m256_f32[2] = vector_252.m256_f32[0];
                                vector_252.m256_f32[3] = vector_252.m256_f32[0];
                                vector_252.m256_f32[4] = vector_252.m256_f32[0];
                                vector_252.m256_f32[5] = vector_252.m256_f32[0];
                                vector_252.m256_f32[6] = vector_252.m256_f32[0];
                                vector_252.m256_f32[7] = vector_252.m256_f32[0];
                                vector_253.m256i_i32[0] = value_462 + 2 * value_460;
                                vector_253.m256i_i32[1] = vector_253.m256i_i32[0];
                                vector_253.m256i_i32[2] = vector_253.m256i_i32[0];
                                vector_253.m256i_i32[3] = vector_253.m256i_i32[0];
                                vector_253.m256i_i32[4] = vector_253.m256i_i32[0];
                                vector_253.m256i_i32[5] = vector_253.m256i_i32[0];
                                vector_253.m256i_i32[6] = vector_253.m256i_i32[0];
                                vector_253.m256i_i32[7] = vector_253.m256i_i32[0];
                                vector_254.m256i_i32[0] = value_467 + 2 * value_465;
                                vector_254.m256i_i32[1] = vector_254.m256i_i32[0];
                                vector_254.m256i_i32[2] = vector_254.m256i_i32[0];
                                vector_254.m256i_i32[3] = vector_254.m256i_i32[0];
                                vector_254.m256i_i32[4] = vector_254.m256i_i32[0];
                                vector_254.m256i_i32[5] = vector_254.m256i_i32[0];
                                vector_254.m256i_i32[6] = vector_254.m256i_i32[0];
                                vector_254.m256i_i32[7] = vector_254.m256i_i32[0];
                                vector_306 = vector_252;
                                vector_255.m256i_i32[0] = value_462 + 2 * value_459;
                                vector_255.m256i_i32[1] = vector_255.m256i_i32[0];
                                vector_255.m256i_i32[2] = vector_255.m256i_i32[0];
                                vector_255.m256i_i32[3] = vector_255.m256i_i32[0];
                                vector_255.m256i_i32[4] = vector_255.m256i_i32[0];
                                vector_255.m256i_i32[5] = vector_255.m256i_i32[0];
                                vector_255.m256i_i32[6] = vector_255.m256i_i32[0];
                                vector_255.m256i_i32[7] = vector_255.m256i_i32[0];
                                vector_256.m256i_i32[0] = value_467 + 2 * value_464;
                                vector_256.m256i_i32[1] = vector_256.m256i_i32[0];
                                vector_256.m256i_i32[2] = vector_256.m256i_i32[0];
                                vector_256.m256i_i32[3] = vector_256.m256i_i32[0];
                                vector_256.m256i_i32[4] = vector_256.m256i_i32[0];
                                vector_256.m256i_i32[5] = vector_256.m256i_i32[0];
                                vector_256.m256i_i32[6] = vector_256.m256i_i32[0];
                                vector_256.m256i_i32[7] = vector_256.m256i_i32[0];
                                vector_257.m256i_i32[0] = value_462 + 2 * value_458;
                                vector_257.m256i_i32[1] = vector_257.m256i_i32[0];
                                vector_257.m256i_i32[2] = vector_257.m256i_i32[0];
                                vector_257.m256i_i32[3] = vector_257.m256i_i32[0];
                                vector_257.m256i_i32[4] = vector_257.m256i_i32[0];
                                vector_257.m256i_i32[5] = vector_257.m256i_i32[0];
                                vector_257.m256i_i32[6] = vector_257.m256i_i32[0];
                                vector_257.m256i_i32[7] = vector_257.m256i_i32[0];
                                vector_258.m256i_i32[0] = value_467 + 2 * value_463;
                                vector_258.m256i_i32[1] = vector_258.m256i_i32[0];
                                vector_258.m256i_i32[2] = vector_258.m256i_i32[0];
                                vector_258.m256i_i32[3] = vector_258.m256i_i32[0];
                                vector_258.m256i_i32[4] = vector_258.m256i_i32[0];
                                vector_258.m256i_i32[5] = vector_258.m256i_i32[0];
                                vector_258.m256i_i32[6] = vector_258.m256i_i32[0];
                                vector_258.m256i_i32[7] = vector_258.m256i_i32[0];
                                vector_259 = v256_cvtdq2ps(v256_psrad(v256_paddd(v256_paddd(v256_pmulld(vector_257, (Vec256)block_dbf20),
                                                                                            v256_pmulld(vector_258, (Vec256)block_dbee0)),
                                                                                 (Vec256)vector_309),
                                                                      6));
                                vector_260 = v256_cvtdq2ps(v256_psrad(v256_paddd(v256_paddd(v256_pmulld(vector_255, (Vec256)block_dbf20),
                                                                                            v256_pmulld(vector_256, (Vec256)block_dbee0)),
                                                                                 (Vec256)vector_309),
                                                                      6));
                                vector_261 = v256_pmulld((Vec256)vector_252, (Vec256)block_dbee0);
                                *(Vec128 *)vector_262.m256i_i8 = v_unpcklps(*(Vec128 *)vector_259.m256_f32, *(Vec128 *)vector_260.m256_f32);
                                vector_262.m256i_i64[2] = 0;
                                vector_262.m256i_i64[3] = 0;
                                *(Vec128 *)vector_252.m256_f32 = v_unpckhps(*(Vec128 *)vector_259.m256_f32, *(Vec128 *)vector_260.m256_f32);
                                *(uint64 *)&vector_252.m256_f32[4] = 0;
                                *(uint64 *)&vector_252.m256_f32[6] = 0;
                                vector_263 = v256_cvtdq2ps(v256_psrad(v256_paddd(v256_paddd(v256_pmulld(vector_253, (Vec256)block_dbf20),
                                                                                            v256_pmulld(vector_254, (Vec256)block_dbee0)),
                                                                                 (Vec256)vector_309),
                                                                      6));
                                vector_264 = v256_cvtdq2ps(v256_psrad(
                                    v256_paddd(v256_paddd(v256_pmulld(vector_251, (Vec256)block_dbf20), vector_261), (Vec256)vector_309),
                                    6));
                                *(Vec128 *)vector_265.m256i_i8 = v_unpcklps(*(Vec128 *)vector_263.m256_f32, *(Vec128 *)vector_264.m256_f32);
                                vector_265.m256i_i64[2] = 0;
                                vector_265.m256i_i64[3] = 0;
                                vector_266 = v256_blendps((Vec256)v256_permpd(vector_262, 212), (Vec256)v256_permpd(vector_265, 96), 204);
                                *(Vec128 *)vector_262.m256i_i8 = v_unpckhps(*(Vec128 *)vector_263.m256_f32, *(Vec128 *)vector_264.m256_f32);
                                vector_262.m256i_i64[2] = 0;
                                vector_262.m256i_i64[3] = 0;
                                s[0] = vector_266;
                                s[1] = v256_blendps((Vec256)v256_permpd((Vec256)vector_252, 212), (Vec256)v256_permpd(vector_262, 96), 204);
                                s[2] = v256_blendps((Vec256)v256_permpd((Vec256)v256_unpcklps(vector_259, vector_260), 246),
                                                    (Vec256)v256_permpd((Vec256)v256_unpcklps(vector_263, vector_264), 232), 204);
                                s[3] = v256_blendps((Vec256)v256_permpd((Vec256)v256_unpckhps(vector_259, vector_260), 246),
                                                    (Vec256)v256_permpd((Vec256)v256_unpckhps(vector_263, vector_264), 232), 204);
                                vector_267 = v256_cvtdq2ps(v256_psrad(v256_paddd(v256_paddd(v256_pmulld(vector_257, (Vec256)block_dc040),
                                                                                            v256_pmulld(vector_258, (Vec256)block_dbfa0)),
                                                                                 (Vec256)vector_309),
                                                                      6));
                                vector_268 = v256_cvtdq2ps(v256_psrad(v256_paddd(v256_paddd(v256_pmulld(vector_255, (Vec256)block_dc040),
                                                                                            v256_pmulld(vector_256, (Vec256)block_dbfa0)),
                                                                                 (Vec256)vector_309),
                                                                      6));
                                vector_269 = v256_cvtdq2ps(v256_psrad(v256_paddd(v256_paddd(v256_pmulld(vector_253, (Vec256)block_dc040),
                                                                                            v256_pmulld(vector_254, (Vec256)block_dbfa0)),
                                                                                 (Vec256)vector_309),
                                                                      6));
                                *(Vec128 *)vector_256.m256i_i8 = v_unpckhps(*(Vec128 *)vector_267.m256_f32, *(Vec128 *)vector_268.m256_f32);
                                vector_256.m256i_i64[2] = 0;
                                vector_256.m256i_i64[3] = 0;
                                *(Vec128 *)vector_254.m256i_i8 = v_unpcklps(*(Vec128 *)vector_267.m256_f32, *(Vec128 *)vector_268.m256_f32);
                                vector_254.m256i_i64[2] = 0;
                                vector_254.m256i_i64[3] = 0;
                                vector_270 =
                                    v256_cvtdq2ps(v256_psrad(v256_paddd(v256_paddd(v256_pmulld(vector_251, (Vec256)block_dc040),
                                                                                   v256_pmulld((Vec256)block_dbfa0, (Vec256)vector_306)),
                                                                        (Vec256)vector_309),
                                                             6));
                                *(Vec128 *)vector_271.m256i_i8 = v_unpcklps(*(Vec128 *)vector_269.m256_f32, *(Vec128 *)vector_270.m256_f32);
                                vector_271.m256i_i64[2] = 0;
                                vector_271.m256i_i64[3] = 0;
                                vector_272 = v256_blendps((Vec256)v256_permpd(vector_254, 212), (Vec256)v256_permpd(vector_271, 96), 204);
                                *(Vec128 *)vector_254.m256i_i8 = v_unpckhps(*(Vec128 *)vector_269.m256_f32, *(Vec128 *)vector_270.m256_f32);
                                vector_254.m256i_i64[2] = 0;
                                vector_254.m256i_i64[3] = 0;
                                s[4] = vector_272;
                                s[5] = v256_blendps((Vec256)v256_permpd(vector_256, 212), (Vec256)v256_permpd(vector_254, 96), 204);
                                s[7] = v256_blendps((Vec256)v256_permpd((Vec256)v256_unpckhps(vector_267, vector_268), 246),
                                                    (Vec256)v256_permpd((Vec256)v256_unpckhps(vector_269, vector_270), 232), 204);
                                amount_53 = 0.0;
                                s[6] = v256_blendps((Vec256)v256_permpd((Vec256)v256_unpcklps(vector_267, vector_268), 246),
                                                    (Vec256)v256_permpd((Vec256)v256_unpcklps(vector_269, vector_270), 232), 204);
                                do {
                                    pointer_47 = &s[0].m256_f32[3];
                                    amount_54 = 1.0e30;
                                    amount_55 = vector_310.m256_f32[4 * value_330];
                                    amount_56 = vector_310.m256_f32[4 * value_330 + 1];
                                    amount_57 = vector_310.m256_f32[4 * value_330 + 2];
                                    amount_58 = vector_310.m256_f32[4 * value_330 + 3];
                                    for (i3 = 0; i3 != 16; ++i3) {
                                        if (amount_54 >
                                            (float)((float)((float)(amount_58 - *pointer_47) * (float)(amount_58 - *pointer_47)) +
                                                    (float)((float)((float)(amount_57 - *(pointer_47 - 1)) *
                                                                    (float)(amount_57 - *(pointer_47 - 1))) +
                                                            (float)((float)((float)(amount_56 - *(pointer_47 - 2)) *
                                                                            (float)(amount_56 - *(pointer_47 - 2))) +
                                                                    (float)((float)((float)(amount_55 - *(pointer_47 - 3)) *
                                                                                    (float)(amount_55 - *(pointer_47 - 3))) +
                                                                            0.0))))) {
                                            amount_54 = (float)((float)(amount_58 - *pointer_47) * (float)(amount_58 - *pointer_47)) +
                                                        (float)((float)((float)(amount_57 - *(pointer_47 - 1)) *
                                                                        (float)(amount_57 - *(pointer_47 - 1))) +
                                                                (float)((float)((float)(amount_56 - *(pointer_47 - 2)) *
                                                                                (float)(amount_56 - *(pointer_47 - 2))) +
                                                                        (float)((float)((float)(amount_55 - *(pointer_47 - 3)) *
                                                                                        (float)(amount_55 - *(pointer_47 - 3))) +
                                                                                0.0)));
                                            vector_320.m128i_i8[value_330] = i3;
                                        }
                                        pointer_47 += 4;
                                    }
                                    amount_53 = amount_53 + amount_54;
                                    ++value_330;
                                } while (value_330 != 16);
                                value_318 = value_444;
                                value_317 = value_427;
                                if (amount_61 > amount_53) {
                                    value_317 = value_327;
                                    value_318 = value_325;
                                    value_382 = value_324;
                                    value_405 = value_398;
                                    value_402 = value_409;
                                    value_413 = value_329;
                                    value_387 = value_328;
                                    value_431 = value_326;
                                    value_435 = value_323;
                                    value_440 = value_322;
                                    amount_61 = amount_53;
                                    vector_308 = vector_320;
                                }
                                value_295 = value_418;
                                *(uint128 *)vector_273.m256_f32 = 0u;
                                *(uint64 *)&vector_273.m256_f32[4] = 0;
                                *(uint64 *)&vector_273.m256_f32[6] = 0;
                                vector_274 = AS(Vec128, 0u);
                                amount_59 = 0.0;
                                pointer_48 = &vector_310;
                                value_331 = 0;
                                do {
                                    value_332 = vector_320.m128i_u8[value_331];
                                    *(uint128 *)vector_275.m256_f32 = *(uint128 *)pointer_48->m256_f32;
                                    *(uint128 *)&vector_275.m256_f32[4] = *(uint128 *)pointer_48->m256_f32;
                                    ++value_331;
                                    pointer_48 = (Vec256 *)((char *)pointer_48 + 16);
                                    vector_276 = (Vec128)0x3C800000u;
                                    vector_276.m128_f32[0] = 0.015625 * (float)kImgWeight[value_332];
                                    vector_277 = (Vec128)0x3F800000u;
                                    vector_277.m128_f32[0] = 1.0 - vector_276.m128_f32[0];
                                    *(Vec128 *)vector_278.m256i_i8 = v_shufps(vector_277, vector_276, 0);
                                    vector_278.m256i_i64[2] = 0;
                                    vector_278.m256i_i64[3] = 0;
                                    amount_59 = (float)(vector_276.m128_f32[0] * (float)(1.0 - vector_276.m128_f32[0])) + amount_59;
                                    vector_276.m128_f32[1] = 1.0 - vector_276.m128_f32[0];
                                    vector_279 = (Vec256)v256_permpd(vector_278, 80);
                                    vector_235 = *(Vec128 *)vector_279.m256_f32;
                                    vector_274 = v_fmadd231ps(vector_274, vector_276, vector_276);
                                    vector_273 = v256_fmadd231ps(vector_273, vector_275, vector_279);
                                } while (value_331 != 16);
                                HIGH32(amount_48) = 0;
                                *(uint64 *)&amount_43 = 953267991;
                                value_319 = value_382;
                                value_316 = value_387;
                                *(float *)&amount_48 =
                                    (float)(vector_274.m128_f32[0] * vector_274.m128_f32[1]) - (float)(amount_59 * amount_59);
                                if (*(float *)&amount_48 < 0.000099999997)
                                    break;
                                vector_280 = (Vec256)v256_permpd((Vec256)vector_273, 78);
                                wide_16 = *(uint128 *)vector_280.m256_f32;
                                *(Vec128 *)vector_281.m256i_i8 = v_shufps(vector_274, vector_274, 80);
                                vector_281.m256i_i64[2] = 0;
                                vector_281.m256i_i64[3] = 0;
                                ++value_320;
                                vector_282 = (Vec256)v256_permpd(vector_281, 80);
                                wide_17 = *(uint128 *)vector_282.m256_f32;
                                LOW32(vector_283.m256_f32[0]) = LOW32(amount_59) ^ wide_25;
                                LOW32(vector_283.m256_f32[1]) = LOW32(amount_59) ^ wide_25;
                                LOW32(vector_283.m256_f32[2]) = LOW32(amount_59) ^ wide_25;
                                LOW32(vector_283.m256_f32[3]) = LOW32(amount_59) ^ wide_25;
                                LOW32(vector_283.m256_f32[4]) = LOW32(amount_59) ^ wide_25;
                                LOW32(vector_283.m256_f32[5]) = LOW32(amount_59) ^ wide_25;
                                LOW32(vector_283.m256_f32[6]) = LOW32(amount_59) ^ wide_25;
                                LOW32(vector_283.m256_f32[7]) = LOW32(amount_59) ^ wide_25;
                                vector_284 = v256_fmadd231ps(v256_mulps(vector_280, vector_283), vector_273, vector_282);
                                vector_285.m256_f32[0] = *(float *)&amount_48;
                                vector_285.m256_f32[1] = *(float *)&amount_48;
                                vector_285.m256_f32[2] = *(float *)&amount_48;
                                vector_285.m256_f32[3] = *(float *)&amount_48;
                                vector_285.m256_f32[4] = *(float *)&amount_48;
                                vector_285.m256_f32[5] = *(float *)&amount_48;
                                vector_285.m256_f32[6] = *(float *)&amount_48;
                                vector_285.m256_f32[7] = *(float *)&amount_48;
                                vector_286 = v256_divps(vector_284, vector_285);
                                vector_287 = v256_minps(vector_304, vector_286);
                                wide_18 = *(uint128 *)vector_287.m256_f32;
                                vector_288 = v256_cmpnltps(vector_286, block_dc0e0);
                                *(uint64 *)&wide_21 = *(uint64 *)vector_288.m256_f32 & *(uint64 *)vector_287.m256_f32;
                                *((uint64 *)&wide_21 + 1) = *(uint64 *)&vector_288.m256_f32[2] & *(uint64 *)&vector_287.m256_f32[2];
                                *(uint64 *)&wide_22 = *(uint64 *)&vector_288.m256_f32[4] & *(uint64 *)&vector_287.m256_f32[4];
                                *((uint64 *)&wide_22 + 1) = *(uint64 *)&vector_288.m256_f32[6] & *(uint64 *)&vector_287.m256_f32[6];
                                value_321 = *(uint64 *)vector_288.m256_f32 & *(uint64 *)vector_287.m256_f32;
                                *(uint128 *)vector_307.m256_f32 = wide_21;
                                *(uint128 *)&vector_307.m256_f32[4] = wide_22;
                            } while (value_320 != 3);
                            vector_222 = vector_308;
                            value_333 = value_317;
                            vector_221 = vector_319;
                            if (vector_308.m128i_i8[0] >= 8u) {
                                value_297 = value_405;
                                value_298 = value_402;
                                value_299 = value_431;
                                pointer_36 = ptr;
                                value_291 = value_437;
                                value_292 = value_455;
                                value_443 = value_435;
                                value_300 = value_333;
                                value_301 = value_413;
                                value_302 = value_440;
                                vector_222 = v_psubb(v_pbroadcastb((Vec128)0xFu), vector_308);
                            } else {
                                value_298 = value_387;
                                value_299 = value_317;
                                value_443 = value_318;
                                value_302 = value_382;
                                value_297 = value_413;
                                value_301 = value_405;
                                value_316 = value_402;
                                pointer_36 = ptr;
                                value_300 = value_431;
                                LOW32(value_318) = value_435;
                                value_382 = value_440;
                                value_291 = value_437;
                                value_292 = value_455;
                            }
                            value_303 = (value_302 << 63) | ((int64)(value_297 | (value_301 << 7)) << 7);
                            value_293 = value_457;
                            *pointer_75 = value_303 | ((int64)(value_298 | (value_316 << 7)) << 21) |
                                          ((uint64)(value_299 | (uint32)(value_300 << 7)) << 35) |
                                          ((uint64)(value_443 | ((uint32)value_318 << 7)) << 49) | 0x40;
                            pointer_75[1] = (2 * (uint32)vector_222.m128i_u8[0]) | (uint64)(int)value_382 |
                                            (16 * (uint32)vector_222.m128i_u8[1]) | (uint64)(vector_222.m128i_u8[2] << 8) |
                                            (vector_222.m128i_u8[3] << 12) | (uint64)(vector_222.m128i_u8[4] << 16) |
                                            (vector_222.m128i_u8[5] << 20) | (vector_222.m128i_u8[6] << 24) |
                                            ((uint64)vector_222.m128i_u8[7] << 28) | ((uint64)vector_222.m128i_u8[8] << 32) |
                                            ((uint64)vector_222.m128i_u8[9] << 36) | ((uint64)vector_222.m128i_u8[10] << 40) |
                                            ((uint64)vector_222.m128i_u8[11] << 44) | ((uint64)vector_222.m128i_u8[12] << 48) |
                                            ((uint64)vector_222.m128i_u8[13] << 52) | ((uint64)vector_222.m128i_u8[14] << 56) |
                                            ((uint64)vector_222.m128i_u8[15] << 60);
                            pointer_44 = pointer_75 + 2;
                            value_296 = value_446 + 1;
                        } while (value_446 + 1 != value_433);
                        value_294 = (uint32)(value_468 + 1);
                    } while ((uint32)value_294 != value_456);
                    goto LABEL_674;
                }
            LABEL_675:
                text_2 = text_29;
                pointer_36 = ptr;
                value_265 = -1;
                goto LABEL_676;
            }
        }
    }
LABEL_677:
    free(text_2);
    return value_265;
}

int64 by_hash(int64 arg_1, int64 arg_2) {
    if (*(uint64 *)arg_1 == *(uint64 *)arg_2)
        return (uint32)(AT(uint32, arg_1, 32) - AT(uint32, arg_2, 32));
    else
        return *(uint64 *)arg_1 < *(uint64 *)arg_2 ? -1 : 1;
}

uint64 *img_resize(int64 arg_1, int arg_2, int arg_3, int arg_4, int arg_5) {
    int64 value_1, value_3, value_7, value_8, value_12;
    uint64 value_2, value_6, value_10;
    bool value_5;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_6, vector_7;
    Vec256 vector_5, vector_8, vector_9, vector_10, vector_11;
    Vec256 vector_12, vector_13, vector_14, vector_15;
    float amount_1, amount_2;
    Vec128 vector_16, vector_17, vector_18, vector_19, vector_20, vector_21;
    int value_9, img_squeeze_2, value_13;
    int32 value_11;
    void *pointer_1;
    uint64 *value_4;
    Vec256 *pointer_2;
    float *pointer_3;
    float *pointer_4;
    char *ptr;

    value_1 = arg_3;
    value_2 = arg_3 * (int64)arg_2;
    ptr = (char *)malloc(16 * value_2);
    value_3 = 16LL * arg_4;
    pointer_1 = malloc(value_3 * value_1);
    value_13 = arg_5;
    value_12 = arg_5;
    value_4 = (uint64 *)malloc(arg_5 * value_3);
    value_5 = ptr != 0 && pointer_1 != 0 && value_4 != 0;
    if (value_5 && value_2) {
        if (value_2 < 0x10) {
            value_6 = 0;
        LABEL_13:
            pointer_3 = (float *)&ptr[16 * value_6 + 12];
            do {
                amount_1 = (float)*(uint8 *)(arg_1 + 4 * value_6 + 3) / 255.0;
                vector_16.m128_f32[0] = amount_1;
                vector_16.m128_f32[1] = amount_1;
                vector_16.m128_f32[2] = amount_1;
                vector_16.m128_f32[3] = amount_1;
                *(uint64 *)(pointer_3 - 3) =
                    v_mulps(vector_16, v_cvtdq2ps((Vec128)v_pmovzxbd((Vec128) * (uint16 *)(arg_1 + 4 * value_6)))).m128_u64[0];
                value_9 = *(uint8 *)(arg_1 + 4 * value_6++ + 2);
                *(pointer_3 - 1) = amount_1 * (float)value_9;
                *pointer_3 = amount_1;
                pointer_3 += 4;
            } while (value_6 < value_2);
            goto LABEL_15;
        }
        value_6 = 0;
        value_7 = 16 * (value_2 - 1);
        if (&ptr[value_7] < ptr)
            goto LABEL_13;
        if (&ptr[value_7 + 4] < ptr + 4)
            goto LABEL_13;
        if (&ptr[value_7 + 8] < ptr + 8)
            goto LABEL_13;
        if (&ptr[value_7 + 12] < ptr + 12)
            goto LABEL_13;
        if ((value_2 - 1) >> 60)
            goto LABEL_13;
        vector_1.m128i_i32[0] = 201851904;
        vector_1.m128i_i32[1] = 201851904;
        vector_1.m128i_i32[2] = 201851904;
        vector_1.m128i_i32[3] = 201851904;
        vector_2.m128i_i32[0] = 218694913;
        vector_2.m128i_i32[1] = 218694913;
        vector_2.m128i_i32[2] = 218694913;
        vector_2.m128i_i32[3] = 218694913;
        vector_3.m128i_i32[0] = 235537922;
        vector_3.m128i_i32[1] = 235537922;
        vector_3.m128i_i32[2] = 235537922;
        vector_3.m128i_i32[3] = 235537922;
        vector_4.m128i_i32[0] = 252380931;
        vector_4.m128i_i32[1] = 252380931;
        vector_4.m128i_i32[2] = 252380931;
        vector_4.m128i_i32[3] = 252380931;
        vector_5.m256_f32[0] = 255.0;
        vector_5.m256_f32[1] = 255.0;
        vector_5.m256_f32[2] = 255.0;
        vector_5.m256_f32[3] = 255.0;
        vector_5.m256_f32[4] = 255.0;
        vector_5.m256_f32[5] = 255.0;
        vector_5.m256_f32[6] = 255.0;
        vector_5.m256_f32[7] = 255.0;
        value_8 = 0;
        pointer_2 = (Vec256 *)ptr;
        value_6 = value_2 & 0xFFFFFFFFFFFFFFF8LL;
        do {
            vector_6 = *(Vec128 *)(arg_1 + 4 * value_8);
            vector_7 = *(Vec128 *)(arg_1 + 4 * value_8 + 16);
            value_8 += 8;
            vector_8 =
                v256_divps(v256_cvtdq2ps(v256_pmovzxbd(v_punpckldq(v_pshufb(vector_6, vector_4), v_pshufb(vector_7, vector_4)))), vector_5);
            vector_9 =
                v256_mulps(v256_cvtdq2ps(v256_pmovzxbd(v_punpckldq(v_pshufb(vector_6, vector_3), v_pshufb(vector_7, vector_3)))), vector_8);
            vector_10 =
                v256_mulps(vector_8, v256_cvtdq2ps(v256_pmovzxbd(v_punpckldq(v_pshufb(vector_6, vector_1), v_pshufb(vector_7, vector_1)))));
            vector_11 =
                v256_mulps(vector_8, v256_cvtdq2ps(v256_pmovzxbd(v_punpckldq(v_pshufb(vector_6, vector_2), v_pshufb(vector_7, vector_2)))));
            *(Vec128 *)vector_12.m256i_i8 = v_unpcklps(*(Vec128 *)vector_10.m256_f32, *(Vec128 *)vector_11.m256_f32);
            vector_12.m256i_i64[2] = 0;
            vector_12.m256i_i64[3] = 0;
            *(Vec128 *)vector_13.m256i_i8 = v_unpcklps(*(Vec128 *)vector_9.m256_f32, *(Vec128 *)vector_8.m256_f32);
            vector_13.m256i_i64[2] = 0;
            vector_13.m256i_i64[3] = 0;
            *(Vec128 *)vector_14.m256i_i8 = v_unpckhps(*(Vec128 *)vector_9.m256_f32, *(Vec128 *)vector_8.m256_f32);
            vector_14.m256i_i64[2] = 0;
            vector_14.m256i_i64[3] = 0;
            vector_15 = (Vec256)v256_blendps((Vec256)v256_permpd(vector_12, 212), (Vec256)v256_permpd(vector_13, 96), 204);
            *(Vec128 *)vector_13.m256i_i8 = v_unpckhps(*(Vec128 *)vector_10.m256_f32, *(Vec128 *)vector_11.m256_f32);
            vector_13.m256i_i64[2] = 0;
            vector_13.m256i_i64[3] = 0;
            *(Vec256 *)pointer_2 = vector_15;
            pointer_2[1] = v256_blendps((Vec256)v256_permpd(vector_13, 212), (Vec256)v256_permpd(vector_14, 96), 204);
            pointer_2[3] = v256_blendps((Vec256)v256_permpd((Vec256)v256_unpckhps(vector_10, vector_11), 246),
                                        (Vec256)v256_permpd((Vec256)v256_unpckhps(vector_9, vector_8), 232), 204);
            pointer_2[2] = v256_blendps((Vec256)v256_permpd((Vec256)v256_unpcklps(vector_10, vector_11), 246),
                                        (Vec256)v256_permpd((Vec256)v256_unpcklps(vector_9, vector_8), 232), 204);
            pointer_2 += 4;
        } while (value_6 != value_8);
        if (value_2 != value_6)
            goto LABEL_13;
    }
LABEL_15:
    if (!value_5 || (uint32)img_squeeze(ptr, arg_2, 1, arg_2, pointer_1, arg_4)) {
        free(ptr);
        free(pointer_1);
    LABEL_18:
        free(value_4);
        return 0;
    }
    img_squeeze_2 = img_squeeze(pointer_1, arg_3, arg_4, 1, value_4, value_13);
    if (!img_squeeze_2 && arg_4 * value_12) {
        vector_17.m128_i32[0] = 1132396544;
        vector_17.m128_i32[1] = 1132396544;
        vector_17.m128_i32[2] = 1132396544;
        vector_17.m128_i32[3] = 1132396544;
        value_10 = 0;
        pointer_4 = (float *)value_4;
        do {
            amount_2 = pointer_4[3];
            *(float *)&value_11 = 0.0;
            if (amount_2 < 0.0 || (*(float *)&value_11 = 1.0, amount_2 <= 1.0) && (value_11 = *((int32 *)pointer_4 + 3), amount_2 <= 0.0)) {
                *(uint64 *)pointer_4 = 0;
                vector_18 = AS(Vec128, 0u);
            } else {
                vector_20.m128_i32[0] = value_11;
                vector_20.m128_i32[1] = value_11;
                vector_20.m128_i32[2] = value_11;
                vector_20.m128_i32[3] = value_11;
                vector_21 = v_divps((Vec128) * (uint64 *)pointer_4, vector_20);
                *(uint64 *)pointer_4 = v_cmpnltps(vector_21, (Vec128)0LL).m128_u64[0] & v_minps(vector_17, vector_21).m128_u64[0];
                vector_18 = (Vec128) * ((uint32 *)pointer_4 + 2);
                vector_18.m128_f32[0] = vector_18.m128_f32[0] / *(float *)&value_11;
            }
            vector_19 = (Vec128)0x437F0000u;
            vector_19.m128_i32[0] = minf(255.0, vector_18.m128_f32[0]);
            ++value_10;
            *((uint32 *)pointer_4 + 2) = v_andnps(v_cmpltss(vector_18, (Vec128)0LL), vector_19).m128_u32[0];
            pointer_4[3] = *(float *)&value_11 * 255.0;
            pointer_4 += 4;
        } while (value_10 < arg_4 * value_12);
    }
    free(ptr);
    free(pointer_1);
    if (img_squeeze_2)
        goto LABEL_18;
    return value_4;
}

int64 img_squeeze(int64 arg_1, int arg_2, int arg_3, int arg_4, int64 arg_5, int arg_6) {
    float amount_1, amount_2, amount_3, amount_4, amount_5, amount_6, amount_7, amount_8, amount_9, amount_10;
    int64 value_1, value_2, value_3, value_6, value_7, value_8, value_9, value_10, value_11, value_12, value_13, value_14, value_15,
        value_16;
    int64 value_17;
    uint32 value_4;
    int value_5, value_19, value_20, value_21, value_22;
    Vec128 vector_1, vector_2, vector_3;
    int value_18;
    float *pointer_1;
    float *pointer_2;
    float *pointer_3;
    Vec128 *pointer_4;

    amount_8 = (float)arg_2 / (float)arg_6;
    amount_10 = maxf(amount_8, 1.0);
    amount_9 = amount_10 * 3.0;
    pointer_1 = (float *)malloc(4 * ((int64)(float)(amount_9 + amount_9) | ((int64)(float)(amount_9 + amount_9) >> 63) &
                                                                               (int64)(float)((float)(amount_9 + amount_9) - 9.223372e18)) +
                                12);
    if (!pointer_1)
        return 0xFFFFFFFFLL;
    amount_1 = amount_10;
    pointer_2 = pointer_1;
    if (arg_6 > 0) {
        value_1 = arg_4;
        value_2 = 0;
        value_14 = arg_5;
        value_3 = 16LL * arg_3;
        value_15 = 16 * value_1;
        value_16 = (uint32)arg_6;
        do {
            amount_2 = 0.0;
            value_13 = value_2;
            amount_3 = (float)((float)(int)value_2 + 0.5) * amount_8;
            value_4 = (int)(float)((float)(amount_3 - amount_9) + 0.5) & ~((int)(float)((float)(amount_3 - amount_9) + 0.5) >> 31);
            value_5 = (int)(float)((float)(amount_9 + amount_3) + 0.5);
            value_18 = value_4;
            value_17 = value_4;
            if (value_5 >= arg_2)
                value_5 = arg_2;
            value_6 = (uint32)value_5;
            value_19 = value_5;
            if ((int)value_4 < value_5) {
                value_7 = value_4;
                pointer_3 = pointer_2;
                amount_7 = (float)((float)(int)value_2 + 0.5) * amount_8;
                do {
                    amount_4 = (float)((float)((float)(int)value_7 + 0.5) - amount_3) / amount_1;
                    amount_5 = 1.0;
                    if (amount_4 != 0.0) {
                        amount_5 = 0.0;
                        if (amount_4 > -3.0 && amount_4 < 3.0) {
                            amount_6 = sinf(amount_4 * 3.1415927) * 3.0;
                            amount_3 = amount_7;
                            amount_1 = amount_10;
                            amount_5 = (float)(sinf((float)(amount_4 * 3.1415927) / 3.0) * amount_6) /
                                       (float)((float)(amount_4 * 3.1415927) * (float)(amount_4 * 3.1415927));
                        }
                    }
                    amount_2 = amount_2 + amount_5;
                    *pointer_3 = amount_5;
                    ++value_7;
                    ++pointer_3;
                } while (value_6 != value_7);
            }
            if (value_22 > 0) {
                vector_1.m128_f32[0] = amount_2;
                vector_1.m128_f32[1] = amount_2;
                vector_1.m128_f32[2] = amount_2;
                vector_1.m128_f32[3] = amount_2;
                value_8 = arg_1 + value_17 * value_3;
                value_9 = value_6 - value_17;
                value_10 = 0;
                do {
                    vector_2 = AS(Vec128, 0u);
                    if (value_18 < value_19) {
                        pointer_4 = (Vec128 *)value_8;
                        value_12 = 0;
                        do {
                            vector_3.m128_f32[0] = pointer_2[value_12];
                            vector_3.m128_i32[1] = vector_3.m128_i32[0];
                            vector_3.m128_i32[2] = vector_3.m128_i32[0];
                            vector_3.m128_i32[3] = vector_3.m128_i32[0];
                            ++value_12;
                            vector_2 = v_fmadd231ps(vector_2, vector_3, *pointer_4);
                            pointer_4 = (Vec128 *)((char *)pointer_4 + value_3);
                        } while (value_9 != value_12);
                    }
                    value_11 = value_10++;
                    value_8 += value_15;
                    *(Vec128 *)(value_14 + 16 * (value_20 * value_13 + value_21 * value_11)) = v_divps(vector_2, vector_1);
                } while (value_10 != value_22);
            }
            value_2 = value_13 + 1;
        } while (value_13 + 1 != value_16);
    }
    free(pointer_2);
    return 0;
}

int64 img_end(void *pointer_1, int64 arg_1, double amount_1, double amount_2, double amount_3, double amount_4, double amount_5,
              double amount_6, double amount_7) {
    int64 result;
    float amount_8, amount_9, amount_10, amount_11, amount_12;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_12;
    int128 wide_1, wide_2;

    *((uint32 *)pointer_1 + 4) = 0;
    result = (int64)pointer_1;
    *(uint128 *)pointer_1 = 0u;
    amount_8 = AT(float, arg_1, 12);
    if (amount_8 >= 254.5) {
        vector_4.m128_i32[0] = 1900671690;
    } else {
        vector_1.m128_i32[0] = 1056964608;
        vector_1.m128_i32[1] = 1056964608;
        vector_1.m128_i32[2] = 1056964608;
        vector_1.m128_i32[3] = 1056964608;
        vector_2 = v_addps(v_mulps(*(Vec128 *)arg_1, vector_1), vector_1);
        vector_1.m128_i32[0] = 1123942400;
        vector_1.m128_i32[1] = 1123942400;
        vector_1.m128_i32[2] = 1123942400;
        vector_1.m128_i32[3] = 1123942400;
        vector_4 = v_cmpnltps(vector_2, (Vec128)0LL);
        vector_3 = v_cvttps2dq(v_minps(vector_1, vector_2));
        *(uint64 *)&wide_1 = vector_4.m128_u64[0] & vector_3.m128_u64[0];
        vector_4.m128_f32[0] = (float)(2 * (vector_4.m128_i32[0] & vector_3.m128_i32[0])) - AS_FLOAT(*(uint64 *)arg_1);
        vector_3.m128_f32[0] = (float)(vector_4.m128_f32[0] * vector_4.m128_f32[0]) + 0.0;
        vector_4.m128_f32[0] = (float)(2 * DWORD1(wide_1)) - AS_FLOAT(HIGH32(*(uint64 *)arg_1));
        amount_9 = (float)((float)((float)(2 * (vector_4.m128_i32[2] & vector_3.m128_i32[2])) - AT(float, arg_1, 8)) *
                           (float)((float)(2 * (vector_4.m128_i32[2] & vector_3.m128_i32[2])) - AT(float, arg_1, 8))) +
                   (float)((float)(vector_4.m128_f32[0] * vector_4.m128_f32[0]) + vector_3.m128_f32[0]);
        amount_10 = (float)(int)(2 * ((vector_4.m128_u64[1] & vector_3.m128_u64[1]) >> 32));
        vector_4.m128_i32[0] = 1900671690;
        if ((float)((float)((float)(amount_10 - amount_8) * (float)(amount_10 - amount_8)) + amount_9) < 1.0e30) {
            vector_4.m128_f32[0] = (float)((float)(amount_10 - amount_8) * (float)(amount_10 - amount_8)) + amount_9;
            *((uint64 *)&wide_1 + 1) = vector_4.m128_u64[1] & vector_3.m128_u64[1];
            *(uint128 *)pointer_1 = wide_1;
        }
    }
    if (amount_8 > 0.5) {
        vector_5.m128_u64[0] = *(uint64 *)arg_1;
        vector_6.m128_i32[0] = -1082130432;
        vector_6.m128_i32[1] = -1082130432;
        vector_6.m128_i32[2] = -1082130432;
        vector_6.m128_i32[3] = -1082130432;
        vector_7.m128_i32[0] = 1123942400;
        vector_7.m128_i32[1] = 1123942400;
        vector_7.m128_i32[2] = 1123942400;
        vector_7.m128_i32[3] = 1123942400;
        vector_5.m128_i32[2] = AT(uint32, arg_1, 8);
        vector_5.m128_f32[3] = amount_8;
        vector_8 = v_addps(vector_5, vector_6);
        vector_6.m128_i32[0] = 1056964608;
        vector_6.m128_i32[1] = 1056964608;
        vector_6.m128_i32[2] = 1056964608;
        vector_6.m128_i32[3] = 1056964608;
        vector_9 = v_addps(v_mulps(vector_8, vector_6), vector_6);
        vector_10 = v_minps(vector_7, vector_9);
        vector_11 = v_cmpnltps(vector_9, (Vec128)0);
        vector_12 = v_cvttps2dq(vector_10);
        *(uint64 *)&wide_2 = vector_11.m128_u64[0] & vector_12.m128_u64[0];
        vector_6.m128_f32[0] = (float)(2 * (vector_11.m128_i32[0] & vector_12.m128_i32[0]) + 1) - *(float *)arg_1;
        vector_12.m128_f32[0] = (float)(vector_6.m128_f32[0] * vector_6.m128_f32[0]) + 0.0;
        vector_6.m128_f32[0] = (float)(2 * DWORD1(wide_2) + 1) - AT(float, arg_1, 4);
        amount_11 = (float)(2 * (vector_11.m128_i32[2] & vector_12.m128_i32[2]) + 1) - AT(float, arg_1, 8);
        amount_12 = (float)(int)(2 * ((vector_11.m128_u64[1] & vector_12.m128_u64[1]) >> 32) + 1) - amount_8;
        if (vector_4.m128_f32[0] >
            (float)((float)(amount_12 * amount_12) +
                    (float)((float)(amount_11 * amount_11) +
                            (float)((float)(vector_6.m128_f32[0] * vector_6.m128_f32[0]) + vector_12.m128_f32[0])))) {
            *((uint64 *)&wide_2 + 1) = vector_11.m128_u64[1] & vector_12.m128_u64[1];
            *(uint128 *)pointer_1 = wide_2;
            *((uint32 *)pointer_1 + 4) = 1;
        }
    }
    return result;
}

int by_saved_size(int64 arg_1, int64 arg_2) {
    int64 value_1;

    value_1 = AT(uint64, arg_2, 288);
    if (AT(uint64, arg_1, 288) == value_1)
        return strcmp((char *)arg_1, (char *)arg_2);
    else
        return 2 * (AT(uint64, arg_1, 288) >= value_1) - 1;
}

void borrow_end(uint32 *pointer_1, double amount_1) {
    int64 value_1, value_5, value_6, value_8, value_11, value_12;
    uint32 value_2, value_3, value_4, value_7, value_9, value_10;
    uint64 buffer_1[4];

    // Never set in the original either: leftovers of the registers.
    value_5 = 0;
    value_6 = 0;
    value_11 = 0;
    value_12 = 0;
    if (*((uint64 *)pointer_1 + 1)) {
        value_1 = *((uint64 *)pointer_1 + 3);
        if (value_1)
            goto LABEL_3;
        if ((uint32)mem_write(*pointer_1, AT(uint64, g_game, 264), g_game + 272, 6u)) {
            say("could not take the draw hook out\n", amount_1);
            goto LABEL_22;
        }
        value_1 = *((uint64 *)pointer_1 + 3);
        if (value_1) {
        LABEL_3:
            value_2 = *pointer_1;
            buffer_1[0] = 0;
            if ((uint32)mdbg_copyout(value_2, value_1, buffer_1, 8)) {
                value_3 = getpid();
                if (g_own_known) {
                    value_4 = value_3;
                    if (kernel_get_ucred_authid(value_3) != g_own_authid) {
                        kernel_set_ucred_authid(value_4, g_own_authid, value_5);
                        kernel_set_ucred_caps(value_4, &g_own_caps, value_6);
                    }
                }
                goto LABEL_22;
            }
            if (buffer_1[0] != *((uint64 *)pointer_1 + 1))
                goto LABEL_22;
            if ((uint32)mem_write(*pointer_1, *((uint64 *)pointer_1 + 3), (int64)(pointer_1 + 8), 8u)) {
                say("could not give the game its import slot back\n", amount_1);
                goto LABEL_22;
            }
        }
        kernel_rest();
        usleep(0x186A0u);
        value_7 = *pointer_1;
        value_8 = *((uint64 *)pointer_1 + 2);
        buffer_1[0] = 0;
        if ((uint32)mdbg_copyout(value_7, value_8, buffer_1, 8)) {
            value_9 = getpid();
            if (g_own_known) {
                value_10 = value_9;
                if (kernel_get_ucred_authid(value_9) != g_own_authid) {
                    kernel_set_ucred_authid(value_10, g_own_authid, value_11);
                    kernel_set_ucred_caps(value_10, &g_own_caps, value_12);
                }
            }
        } else if (buffer_1[0] != 2 && !(uint32)mem_write(*pointer_1, *((uint64 *)pointer_1 + 1), &data_dd2b0, 0x8Cu) &&
                   !(uint32)mem_write(*pointer_1, *((uint64 *)pointer_1 + 2), &data_dd2b0, 0x60u)) {
            goto LABEL_22;
        }
        say("the borrowed call's code stays in the game (0x%llx, state %llu)\n", *((uint64 *)pointer_1 + 1), buffer_1[0]);
    LABEL_22:
        *((uint64 *)pointer_1 + 1) = 0;
    }
}

int64 borrow_ask(int64 arg_1, int64 import, int128 *pointer_1, int64 arg_2, uint64 *pointer_2) {
    int128 wide_1, wide_2;
    int mem_write_2, value_1, value_3;
    int64 result, value_4, value_7, value_8, text;
    uint32 value_2, value_5, value_6;
    Vec256 vector_1, vector_2, vector_3;
    uint64 *pointer_3;

    // Never set in the original either: leftovers of the registers.
    value_7 = 0;
    value_8 = 0;
    *(uint64 *)vector_3.m256_f32 = 0;
    text = 1;
    *(uint64 *)vector_1.m256_f32 = 0;
    *(uint128 *)&vector_1.m256_f32[4] = 0u;
    memset(&vector_2, 0, sizeof(vector_2));
    *(uint64 *)&vector_1.m256_f32[2] = import;
    wide_1 = *pointer_1;
    wide_2 = pointer_1[1];
    *(uint128 *)&vector_2.m256_f32[4] = pointer_1[2];
    *(uint128 *)&vector_1.m256_f32[4] = wide_1;
    *(uint128 *)vector_2.m256_f32 = wide_2;
    *(uint128 *)&vector_3.m256_f32[2] = *(uint128 *)arg_2;
    *(uint64 *)&vector_3.m256_f32[6] = AT(uint64, arg_2, 16);
    mem_write_2 = mem_write(*(uint32 *)arg_1, AT(uint64, arg_1, 16), &vector_1, 0x60u);
    result = 0xFFFFFFFFLL;
    if (!mem_write_2) {
        if (!(uint32)mem_write(*(uint32 *)arg_1, AT(uint64, arg_1, 16), &text, 8u)) {
            pointer_3 = pointer_2;
            value_1 = 0;
            value_2 = 0;
            while (1) {
                kernel_rest();
                usleep(0x2710u);
                value_3 = *(uint32 *)arg_1;
                value_4 = AT(uint64, arg_1, 16);
                memset(&vector_3, 0, sizeof(vector_3));
                memset(&vector_2, 0, sizeof(vector_2));
                memset(&vector_1, 0, sizeof(vector_1));
                if ((uint32)mdbg_copyout(value_3, value_4, &vector_1, 96))
                    break;
                value_1 += 10;
                if (*(uint64 *)vector_1.m256_f32 != 2)
                    value_1 = 0;
                if (*(uint64 *)vector_1.m256_f32 == 1)
                    value_2 += 10;
                if (AT(uint64, arg_1, 24) && value_2 > 0xBB8)
                    return 0xFFFFFFFFLL;
                if (value_1 >= 5001) {
                    say("the borrowed call does not come back\n");
                    return 0xFFFFFFFFLL;
                }
                if (*(uint64 *)vector_1.m256_f32 == 3) {
                    *pointer_3 = *(uint64 *)vector_3.m256_f32;
                    AT(uint64, arg_2, 16) = *(uint64 *)&vector_3.m256_f32[6];
                    result = 0;
                    *(uint128 *)arg_2 = *(uint128 *)&vector_3.m256_f32[2];
                    return result;
                }
            }
            value_5 = getpid();
            if (g_own_known) {
                value_6 = value_5;
                if (kernel_get_ucred_authid(value_5) != g_own_authid) {
                    kernel_set_ucred_authid(value_6, g_own_authid, value_7);
                    kernel_set_ucred_caps(value_6, &g_own_caps, value_8);
                }
            }
        }
        return 0xFFFFFFFFLL;
    }
    return result;
}

#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/goodloader/preparing_mods.s.
int64 prepare_begin(int64 arg_1, int64 arg_2) {
    int64 value_1, value_2, value_3;
    int128 wide_1, wide_2, wide_3;
    void **pointer_1;
    void **pointer_2;
    void *pointer_3;
    uint64 buffer_1[3];
    int128 *pointer_4;
    int128 *pointer_5;

    data_7c73c8 = 0;
    value_1 = arg_2;
    data_7c73b8 = 0u;
    wide_2 = 0u;
    wide_1 = 0u;
    memset(buffer_1, 0, sizeof(buffer_1));
    HIGH8(wide_1) = 0;
    pointer_4 = &wide_2;
    wide_3 = 0u;
    pointer_5 = &wide_3;
    if ((data_7c73d0 & 1) != 0)
        cxx_delete(long_7c73e0);
    long_7c73e0 = 0;
    data_7c73d0 = *(uint128 *)&buffer_1[1];
    block_7c73e8 = wide_1;
    *(uint32 *)((char *)&block_7c73e8 + 15) = 0;
    pointer_1 = (void **)block_7c7400;
    if (block_7c7400) {
        pointer_2 = (void **)*(&block_7c7400 + 1);
        pointer_3 = block_7c7400;
        if (*(&block_7c7400 + 1) != block_7c7400) {
            value_3 = arg_1;
            do {
                if ((*(uint8 *)(pointer_2 - 4) & 1) != 0)
                    cxx_delete(*(pointer_2 - 2));
                pointer_2 -= 4;
            } while (pointer_2 != pointer_1);
            pointer_3 = block_7c7400;
            arg_1 = value_3;
        }
        *(&block_7c7400 + 1) = pointer_1;
        cxx_delete(pointer_3);
        value_1 = arg_2;
    }
    *(uint128 *)&block_7c7400 = 0u;
    long_7c7410 = 0;
    _ZNSt3__16__treeINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS_4l_7b950(&long_7c7418, block_7c7420);
    long_7c7418 = (int64)pointer_4;
    block_7c7420 = wide_2;
    if (*((uint64 *)&wide_2 + 1)) {
        AT(uint64, wide_2, 16) = &block_7c7420;
        pointer_4 = &wide_2;
        wide_2 = 0u;
    } else {
        long_7c7418 = (int64)&block_7c7420;
    }
    _ZNSt3__16__treeINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS_4l_7b950(&long_7c7430, block_7c7438);
    value_2 = wide_3;
    long_7c7430 = (int64)pointer_5;
    block_7c7438 = wide_3;
    if (*((uint64 *)&wide_3 + 1)) {
        AT(uint64, wide_3, 16) = &block_7c7438;
        value_2 = 0;
        pointer_5 = &wide_3;
        wide_3 = 0u;
    } else {
        long_7c7430 = (int64)&block_7c7438;
    }
    _ZNSt3__16__treeINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS_4l_7b950(&pointer_5, value_2);
    _ZNSt3__16__treeINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS_4l_7b950(&pointer_4, wide_2);
    data_7c73b8 = *(uint128 *)arg_1;
    data_7c73c8 = AT(uint64, arg_1, 16);
    return uint8(&data_7c73d0, value_1);
}
#endif

#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/goodloader/preparing_mods.s.
int64 prepare_look(int64 arg_1, int mod_roots_2, int arg_2) {
    int64 value_1, value_2, value_5;
    uint32 value_3;
    char value_4;
    void *pointer_1;
    void **pointer_2;
    void **pointer_3;
    void **pointer_4;
    void *value_6;
    int64 print;
    char *text_1;
    void *pointer_5;
    char *text_2;
    int64 value_7;
    int64 value_8;
    uint64 value_9;
    int64 value_10;
    int64 *print_2;
    uint64 value_11;
    char *text_3;
    int64 value_12;
    uint8 value_13;
    uint32 value_14;
    int64 value_15;
    int64 value_16;
    int64 value_17;
    void *pointer_6;
    int64 value_18;
    int64 value_19;
    uint64 value_20;
    int64 value_21;
    int128 wide_1;
    int128 wide_2;
    int128 wide_3;
    int128 wide_4;
    int128 wide_5;
    int128 wide_6;
    int128 wide_7;
    int64 value_22;
    int64 value_23;
    void *pointer_7;
    int64 value_24;
    int64 value_25;
    int128 wide_8;
    int64 value_26;
    int64 value_27;
    void *value_28;
    int64 value_29;
    int64 value_30;
    int128 wide_9;
    int64 value_31;
    int64 value_32;
    int64 value_33;
    bool value_34;
    uint128 *pointer_8;
    int64 value_35;
    uint128 *pointer_9;
    int64 value_36;
    uint64 *pointer_10;
    uint64 *pointer_11;
    void *pointer_12;
    int64 value_37;
    void **pointer_13;
    void **pointer_14;
    void *pointer_15;
    char *text_4;
    uint64 value_38;
    char *text_5;
    int64 value_39;
    char *text_6;
    uint64 value_40;
    uint64 value_41;
    int64 value_42;
    char *text_7;
    int64 value_43;
    int64 value_44;
    int64 value_45;
    void *value_46;
    uint64 value_47;
    uint64 value_48;
    uint64 *pointer_16;
    Vec256 vector_1;
    Vec256 vector_2;
    Vec256 vector_3;
    Vec256 vector_4;
    Vec256 vector_5;
    uint64 value_49;
    uint64 value_50;
    Vec128 vector_6;
    Vec256 vector_7;
    Vec256 vector_8;
    Vec256 vector_9;
    Vec128 vector_10;
    Vec128 vector_11;
    Vec256 vector_12;
    Vec256 vector_13;
    Vec128 vector_14;
    int64 value_51;
    int64 value_52;
    void *pointer_17;
    int64 value_53;
    int64 value_54;
    void *pointer_18;
    void *value_55;
    void **pointer_19;
    void *value_56;
    void *value_57;
    uint64 *pointer_20;
    void **pointer_21;
    int64 *pointer_22;
    int64 value_58;
    int64 *pointer_23;
    int64 value_59;
    int64 i;
    uint64 value_60;
    int64 value_61;
    uint32 value_62;
    int64 value_63;
    void *value_64;
    uint32 value_65;
    int64 value_66;
    int64 value_67;
    int64 value_68;
    int64 value_69;
    int64 value_70;
    int64 value_71;
    char *text_8;
    int64 value_72;
    int64 value_73;
    uint32 value_74;
    uint64 value_75;
    int64 value_76;
    int64 value_77;
    void **pointer_24;
    void *pointer_25;
    void *pointer_26;
    uint64 value_78;
    char *text_9;
    uint64 value_79;
    void *pointer_27;
    char *text_10;
    int64 value_80;
    int64 value_81;
    void *pointer_28;
    int64 value_82;
    int64 value_83;
    int64 value_84;
    int64 value_85;
    uint32 value_86;
    uint64 value_87;
    uint64 value_88;
    char *text_11;
    uint64 value_89;
    void *pointer_29;
    char *text_12;
    int64 value_90;
    int64 value_91;
    int64 value_92;
    double amount_1;
    int64 value_93;
    Vec128 vector_15;
    Vec128 vector_16;
    char value_94;
    char *text_13;
    int64 value_95;
    int64 value_96;
    int64 *pointer_30;
    int64 value_97;
    int64 value_98;
    void (*value_99)(char *);
    char *text_14;
    uint64 value_100;
    double amount_2;
    uint64 value_101;
    Vec128 vector_17;
    Vec128 vector_18;
    int64 *pointer_31;
    int64 value_102;
    int64 value_103;
    int64 *pointer_32;
    uint64 *pointer_33;
    int64 value_104;
    int64 *pointer_34;
    int64 *pointer_35;
    uint32 value_105;
    char value_106;
    uint32 value_107;
    char *text;
    int value_108;
    int64 value_109;
    char *text_15;
    int64 value_110;
    int64 value_111;
    int64 value_112;
    int64 value_113;
    int64 value_114;
    char *text_16;
    int value_115;
    int64 value_116;
    int64 value_117;
    int64 value_118;
    int64 value_119;
    int64 value_120;
    int64 value_121;
    char value_122;
    uint32 value_123;
    char *text_17;
    int64 value_124;
    int64 value_125;
    int64 value_126;
    int64 value_127;
    char value_128;
    int64 value_129;
    char *text_18;
    char *text_19;
    int64 *pointer_36;
    uint64 *pointer_37;
    int64 value_130;
    int64 *pointer_38;
    void **pointer_39;
    void *pointer_40;
    uint64 buffer_1[2];
    uint64 buffer_2[3];
    void *pointer_41;
    void **pointer_42;
    int value_131;
    Vec256 vector_19;
    Vec256 vector_20;
    int128 wide_10;
    uint64 *pointer_43;
    void **pointer_44;
    int128 wide_11;
    double amount_3;
    char value_132;
    int64 value_133;
    int128 wide_12;
    void *pointer_45;
    void *ptr[2];
    void *pointer_46;
    void *value_134;
    char **pointer_47;
    int128 wide_13;
    void *pointer_48;
    Vec256 dest;
    Vec256 vector_21;
    int64 value_135;
    void *value_136[2];
    void *pointer_49;
    int128 wide_14;
    void *pointer_50;
    int128 wide_15;
    void *pointer_51;
    void *buffer_3[2];
    void *pointer_52;
    int64 value_137;
    void *pointer_53;
    int64 value_138;
    void *value_139;

    *(uint64 *)dest.m256_f32 = &vector_19;
    memset(&vector_19, 0, 24);
    LOW8(dest.m256_f32[2]) = 0;
    if (mod_roots_2) {
        if (mod_roots_2 < 0)
            _ZNKSt3__16vectorINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS4_();
        *(uint64 *)vector_19.m256_f32 = cxx_new(24LL * mod_roots_2);
        *(uint64 *)&vector_19.m256_f32[2] = *(uint64 *)vector_19.m256_f32;
        *(uint64 *)&vector_19.m256_f32[4] = *(uint64 *)vector_19.m256_f32 + 24LL * mod_roots_2;
        *(uint64 *)&vector_19.m256_f32[2] = _ZNSt3__135__uninitialized_allocator_copy_implB8ne180100INS_9allocatorINS_12basi(
            (int64)&vector_19.m256_f32[4], (char **)arg_1, (char **)(arg_1 + 8LL * mod_roots_2), *(int64 *)vector_19.m256_f32);
    }
    uint8(&pointer_41, &vector_19, data_7c73c8);
    value_1 = *(uint64 *)vector_19.m256_f32;
    if (*(uint64 *)vector_19.m256_f32) {
        value_2 = *(uint64 *)&vector_19.m256_f32[2];
        pointer_1 = *(void **)vector_19.m256_f32;
        if (*(uint64 *)&vector_19.m256_f32[2] != *(uint64 *)vector_19.m256_f32) {
            do {
                if ((*(uint8 *)(value_2 - 24) & 1) != 0)
                    cxx_delete(*(void **)(value_2 - 8));
                value_2 -= 24;
            } while (value_2 != value_1);
            pointer_1 = *(void **)vector_19.m256_f32;
        }
        *(uint64 *)&vector_19.m256_f32[2] = value_1;
        cxx_delete(pointer_1);
    }
    value_133 = uint8(&pointer_41);
    if (byte_7c73f9) {
        value_3 = 0;
        if (value_133 == *((uint64 *)&block_7c73e8 + 1))
            goto LABEL_418;
    }
    value_4 = byte_7c73f8;
    value_5 = block_7c73e8;
    byte_7c73f8 = 1;
    *(uint64 *)&block_7c73e8 = value_133;
    if (!arg_2 || value_4 && value_133 == value_5 || (pointer_2 = (void **)pointer_41, value_3 = 1, pointer_41 == pointer_42)) {
        pointer_3 = (void **)*(&block_7c7400 + 1);
        pointer_4 = (void **)block_7c7400;
        value_131 = arg_2;
        pointer_46 = 0;
        value_137 = (int64)&value_137;
        pointer_53 = &value_137;
        *(uint128 *)ptr = 0u;
        value_138 = 0;
        if (*(&block_7c7400 + 1) != block_7c7400) {
            do {
                if ((*(uint8 *)(pointer_3 - 4) & 1) != 0)
                    cxx_delete(*(pointer_3 - 2));
                pointer_3 -= 4;
            } while (pointer_3 != pointer_4);
        }
        *(&block_7c7400 + 1) = pointer_4;
        _ZNSt3__16__treeINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS_4l_7b950(&long_7c7418, block_7c7420);
        long_7c7418 = (int64)&block_7c7420;
        block_7c7420 = 0u;
        _ZNSt3__16__treeINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS_4l_7b950(&long_7c7430, block_7c7438);
        long_7c7430 = (int64)&block_7c7438;
        block_7c7438 = 0u;
        uint8((void **)value_136, &pointer_41);
        value_6 = value_136[0];
        value_134 = value_136[1];
        if (value_136[0] == value_136[1]) {
        LABEL_174:
            if (value_6) {
                value_55 = value_6;
                pointer_19 = (void **)value_136[1];
                value_56 = value_55;
                value_57 = value_55;
                if (value_136[1] != value_55) {
                    do {
                        pointer_19 -= 21;
                        convert__Source___Source(pointer_19);
                    } while (pointer_19 != (void **)value_57);
                    value_56 = value_136[0];
                }
                value_136[1] = value_57;
                cxx_delete(value_56);
            }
            if (!value_131) {
                pointer_30 = (int64 *)pointer_53;
                if (pointer_53 != &value_137) {
                    do {
                        accept(pointer_30 + 2, pointer_30 + 23, pointer_30 + 35);
                        value_97 = pointer_30[14];
                        value_98 = pointer_30[15];
                        while (value_97 != value_98) {
                            if (!_ZNKSt3__16__treeINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS_4(&long_7c7430, value_97))
                                _ZNSt3__16__treeINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS_4l_8f440(
                                    (void **)&vector_19, &long_7c7418, value_97, value_97);
                            value_97 += 64;
                        }
                        pointer_30 = (int64 *)pointer_30[1];
                    } while (pointer_30 != &value_137);
                }
                byte_7c73fa = value_138 != 0;
                value_3 = (value_138 != 0) | 2;
                if (!value_138)
                    goto LABEL_415;
                goto LABEL_413;
            }
            pointer_20 = ptr[0];
            if (ptr[0] != ptr[1]) {
                while (*pointer_20) {
                    if (++pointer_20 == ptr[1])
                        goto LABEL_185;
                }
            }
            if (pointer_20 == ptr[1])
            LABEL_185:
                uint8(data_7c73d0, (int64 **)ptr);
            if (!value_138) {
                value_3 = 2;
                goto LABEL_415;
            }
            if (!(uint8)uint8(data_7c73d0)) {
                value_99 = (void (*)(char *))data_7c73c0;
                uint8 + <char>((int64 *)&vector_19, "Could not write to ", data_7c73d0);
                if ((LOW8(vector_19.m256_f32[0]) & 1) != 0)
                    text_14 = *(char **)&vector_19.m256_f32[4];
                else
                    text_14 = (char *)vector_19.m256_f32 + 1;
                value_99(text_14);
                if ((LOW8(vector_19.m256_f32[0]) & 1) != 0)
                    cxx_delete(*(void **)&vector_19.m256_f32[4]);
                value_3 = 4;
            LABEL_412:
                if (value_138) {
                LABEL_413:
                    pointer_36 = (int64 *)pointer_53;
                    pointer_37 = *(uint64 **)(value_137 + 8);
                    value_130 = *(uint64 *)pointer_53;
                    AT(uint64, value_130, 8) = pointer_37;
                    *pointer_37 = value_130;
                    value_138 = 0;
                    if (pointer_36 != &value_137) {
                        do {
                            pointer_38 = (int64 *)pointer_36[1];
                            _ZNSt3__110__list_impIN12_GLOBAL__N_14TaskENS_9allocatorIS2_EEE13__delete_nodeB8((char *)pointer_36);
                            pointer_36 = pointer_38;
                        } while (pointer_38 != &value_137);
                    }
                }
            LABEL_415:
                if (ptr[0]) {
                    ptr[1] = ptr[0];
                    cxx_delete(ptr[0]);
                }
                byte_7c73f9 = value_3 != 3;
                *((uint64 *)&block_7c73e8 + 1) = value_133;
            LABEL_418:
                pointer_2 = (void **)pointer_41;
                goto LABEL_419;
            }
            pointer_21 = (void **)uint8();
            pointer_22 = (int64 *)pointer_53;
            pointer_44 = pointer_21;
            *(uint64 *)&wide_11 = 0;
            DWORD2(wide_11) = 0;
            amount_3 = 0.0;
            value_132 = 0;
            pointer_45 = 0;
            wide_12 = 0u;
            while (pointer_22 != &value_137) {
                value_59 = pointer_22[14];
                for (i = pointer_22[15]; value_59 != i; value_59 += 64) {
                    *(uint128 *)vector_19.m256_f32 = 0u;
                    if ((*(uint8 *)value_59 & 1) != 0) {
                        _ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE25__init_copy_cto(
                            (uint64 *)&vector_19.m256_f32[4], *(void **)(value_59 + 16), AT(uint64, value_59, 8));
                    } else {
                        *(uint64 *)vector_20.m256_f32 = AT(uint64, value_59, 16);
                        *(uint128 *)&vector_19.m256_f32[4] = *(uint128 *)value_59;
                    }
                    *(uint64 *)&vector_20.m256_f32[2] = AT(uint64, value_59, 48);
                    value_60 = pointer_22[33];
                    if (value_60 < pointer_22[34]) {
                        *(uint128 *)value_60 = *(uint128 *)vector_19.m256_f32;
                        AT(uint64, value_60, 32) = *(uint64 *)vector_20.m256_f32;
                        AT(uint128, value_60, 16) = *(uint128 *)&vector_19.m256_f32[4];
                        *(uint64 *)vector_20.m256_f32 = 0;
                        *(uint128 *)&vector_19.m256_f32[4] = 0u;
                        AT(uint64, value_60, 40) = *(uint64 *)&vector_20.m256_f32[2];
                        pointer_22[33] = value_60 + 48;
                    } else {
                        value_61 = _ZNSt3__16vectorIN7convert4ItemENS_9allocatorIS2_EEE21__push_back_slow_pathIS2_E(
                            (void **)pointer_22 + 32, &vector_19);
                        value_34 = (LOW8(vector_19.m256_f32[4]) & 1) == 0;
                        pointer_22[33] = value_61;
                        if (!value_34)
                            cxx_delete(*(void **)vector_20.m256_f32);
                    }
                }
                value_62 = *((uint8 *)pointer_22 + 40);
                if ((value_62 & 1) != 0)
                    value_63 = pointer_22[6];
                else
                    value_63 = value_62 >> 1;
                value_64 = (void *)(pointer_22 + 2);
                if (value_63) {
                    value_65 = *((uint8 *)pointer_22 + 136);
                    if ((value_65 & 1) != 0) {
                        if (pointer_22[18]) {
                        LABEL_208:
                            uint8 + <char>((int64 *)&dest, "Extract ", (uint8 *)pointer_22 + 136);
                            value_66 = uint8(&dest, " in that folder.");
                            *(uint64 *)&vector_19.m256_f32[4] = AT(uint64, value_66, 16);
                            *(uint128 *)vector_19.m256_f32 = *(uint128 *)value_66;
                            AT(uint64, value_66, 16) = 0;
                            *(uint128 *)value_66 = 0u;
                            if ((LOW8(dest.m256_f32[0]) & 1) != 0)
                                cxx_delete(*(void **)&dest.m256_f32[4]);
                        LABEL_213:
                            value_67 = pointer_22[8];
                            value_139 = (void *)(pointer_22 + 2);
                            if (value_67 != pointer_22[9]) {
                                value_68 = uint8(pointer_22 + 5, pointer_22 + 8, pointer_22 + 26);
                                if (value_68) {
                                    uint8 + <char>((int64 *)&wide_14, "Could not read the mod ", (uint8 *)value_139);
                                    value_69 = uint8(&wide_14, ": ");
                                    pointer_49 = *(void **)(value_69 + 16);
                                    *(uint128 *)value_136 = *(uint128 *)value_69;
                                    AT(uint64, value_69, 16) = 0;
                                    *(uint128 *)value_69 = 0u;
                                    value_70 = uint8(value_136, value_68);
                                    pointer_52 = *(void **)(value_70 + 16);
                                    *(uint128 *)buffer_3 = *(uint128 *)value_70;
                                    AT(uint64, value_70, 16) = 0;
                                    *(uint128 *)value_70 = 0u;
                                    value_71 = uint8(buffer_3, ". ");
                                    value_64 = value_139;
                                    *(uint64 *)&dest.m256_f32[4] = AT(uint64, value_71, 16);
                                    *(uint128 *)dest.m256_f32 = *(uint128 *)value_71;
                                    AT(uint64, value_71, 16) = 0;
                                    *(uint128 *)value_71 = 0u;
                                    text_8 = *(char **)&vector_19.m256_f32[4];
                                    value_72 = LOW8(vector_19.m256_f32[0]) >> 1;
                                    if ((LOW8(vector_19.m256_f32[0]) & 1) != 0)
                                        value_72 = *(uint64 *)&vector_19.m256_f32[2];
                                    else
                                        text_8 = (char *)vector_19.m256_f32 + 1;
                                    value_73 = uint8(&dest, text_8, value_72);
                                    pointer_51 = *(void **)(value_73 + 16);
                                    wide_15 = *(uint128 *)value_73;
                                    AT(uint64, value_73, 16) = 0;
                                    *(uint128 *)value_73 = 0u;
                                    if ((LOW8(dest.m256_f32[0]) & 1) != 0) {
                                        cxx_delete(*(void **)&dest.m256_f32[4]);
                                        if (((int64)buffer_3[0] & 1) != 0)
                                            goto LABEL_232;
                                    LABEL_220:
                                        if (((int64)value_136[0] & 1) == 0)
                                            goto LABEL_221;
                                    LABEL_233:
                                        cxx_delete(pointer_49);
                                        if ((wide_14 & 1) == 0) {
                                        LABEL_278:
                                            if ((LOW8(vector_19.m256_f32[0]) & 1) != 0)
                                                cxx_delete(*(void **)&vector_19.m256_f32[4]);
                                            goto LABEL_280;
                                        }
                                    } else {
                                        if (((int64)buffer_3[0] & 1) == 0)
                                            goto LABEL_220;
                                    LABEL_232:
                                        cxx_delete(pointer_52);
                                        if (((int64)value_136[0] & 1) != 0)
                                            goto LABEL_233;
                                    LABEL_221:
                                        if ((wide_14 & 1) == 0)
                                            goto LABEL_278;
                                    }
                                    pointer_26 = pointer_50;
                                LABEL_277:
                                    cxx_delete(pointer_26);
                                    goto LABEL_278;
                                }
                                convert__models_of(&dest, (int64)(pointer_22 + 26));
                                value_76 = pointer_22[32];
                                if (value_76) {
                                    value_77 = pointer_22[33];
                                    pointer_24 = (void **)(pointer_22 + 32);
                                    pointer_25 = (void *)pointer_22[32];
                                    if (value_77 != value_76) {
                                        do {
                                            if ((*(uint8 *)(value_77 - 32) & 1) != 0)
                                                cxx_delete(*(void **)(value_77 - 16));
                                            value_77 -= 48;
                                        } while (value_77 != value_76);
                                        pointer_25 = *pointer_24;
                                    }
                                    pointer_22[33] = value_76;
                                    cxx_delete(pointer_25);
                                    pointer_22[34] = 0;
                                    *(uint128 *)pointer_24 = 0u;
                                }
                                value_82 = *(uint64 *)dest.m256_f32;
                                value_64 = value_139;
                                pointer_22[32] = *(uint64 *)dest.m256_f32;
                                value_83 = *(uint64 *)&dest.m256_f32[2];
                                AT(uint128, pointer_22, 33) = *(uint128 *)&dest.m256_f32[2];
                                value_84 = pointer_22[26];
                                value_85 = pointer_22[27];
                                if (value_84 == value_85) {
                                LABEL_253:
                                    if (value_82 != value_83) {
                                        value_86 = *((uint8 *)pointer_22 + 16);
                                        if ((value_86 & 1) != 0)
                                            value_87 = pointer_22[3];
                                        else
                                            value_87 = value_86 >> 1;
                                        value_88 = value_87 + 24;
                                        if (value_87 + 24 >= 0xFFFFFFFFFFFFFFF8LL)
                                            _ZNKSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE20__throw_length();
                                        if (value_88 <= 0x16) {
                                            text_11 = (char *)dest.m256_f32 + 1;
                                            memset(&dest, 0, 24);
                                            LOW8(dest.m256_f32[0]) = 2 * value_88;
                                            goto LABEL_267;
                                        }
                                        LOW32(value_134) = *((uint8 *)pointer_22 + 16);
                                        value_89 = (value_88 | 7) + 1;
                                        if ((value_88 | 7) == 0x17)
                                            value_89 = 26;
                                        text_11 = (char *)cxx_new(value_89);
                                        *(uint64 *)dest.m256_f32 = value_89 | 1;
                                        *(uint64 *)&dest.m256_f32[4] = text_11;
                                        value_64 = value_139;
                                        LOW8(value_86) = (uint8)value_134;
                                        *(uint64 *)&dest.m256_f32[2] = value_87 + 24;
                                        if (value_87) {
                                        LABEL_267:
                                            if ((value_86 & 1) != 0)
                                                pointer_29 = (void *)pointer_22[4];
                                            else
                                                pointer_29 = (char *)pointer_22 + 17;
                                            memmove(text_11, pointer_29, value_87);
                                        }
                                        text_12 = *(char **)&vector_19.m256_f32[4];
                                        *(uint64 *)&text_11[value_87 + 16] = 0x202E736C65646F6DLL;
                                        value_90 = LOW8(vector_19.m256_f32[0]) >> 1;
                                        if ((LOW8(vector_19.m256_f32[0]) & 1) != 0)
                                            value_90 = *(uint64 *)&vector_19.m256_f32[2];
                                        else
                                            text_12 = (char *)vector_19.m256_f32 + 1;
                                        *(uint128 *)&text_11[value_87] = block_d5d01;
                                        text_11[value_87 + 24] = 0;
                                        value_81 = uint8(&dest, text_12, value_90);
                                        pointer_28 = *(void **)(value_81 + 16);
                                    LABEL_275:
                                        pointer_51 = pointer_28;
                                        wide_15 = *(uint128 *)value_81;
                                        AT(uint64, value_81, 16) = 0;
                                        *(uint128 *)value_81 = 0u;
                                        if ((LOW8(dest.m256_f32[0]) & 1) == 0)
                                            goto LABEL_278;
                                        pointer_26 = *(void **)&dest.m256_f32[4];
                                        goto LABEL_277;
                                    }
                                } else {
                                    while (AT(uint32, value_84, 40) != 3 || AT(int, value_84, 72) < 0) {
                                        value_84 += 88;
                                        if (value_84 == value_85)
                                            goto LABEL_253;
                                    }
                                }
                                pointer_51 = 0;
                                wide_15 = 0u;
                                goto LABEL_278;
                            }
                            value_74 = *((uint8 *)pointer_22 + 16);
                            if ((value_74 & 1) != 0)
                                value_75 = pointer_22[3];
                            else
                                value_75 = value_74 >> 1;
                            value_78 = value_75 + 48;
                            if (value_75 + 48 >= 0xFFFFFFFFFFFFFFF8LL)
                                _ZNKSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE20__throw_length();
                            if (value_78 <= 0x16) {
                                text_9 = (char *)dest.m256_f32 + 1;
                                memset(&dest, 0, 24);
                                LOW8(dest.m256_f32[0]) = 2 * value_78;
                                goto LABEL_242;
                            }
                            LOW32(value_134) = *((uint8 *)pointer_22 + 16);
                            value_79 = (value_78 | 7) + 1;
                            if ((value_78 | 7) == 0x17)
                                value_79 = 26;
                            text_9 = (char *)cxx_new(value_79);
                            *(uint64 *)dest.m256_f32 = value_79 | 1;
                            *(uint64 *)&dest.m256_f32[4] = text_9;
                            LOW8(value_74) = (uint8)value_134;
                            *(uint64 *)&dest.m256_f32[2] = value_75 + 48;
                            if (value_75) {
                            LABEL_242:
                                if ((value_74 & 1) != 0)
                                    pointer_27 = (void *)pointer_22[4];
                                else
                                    pointer_27 = (char *)pointer_22 + 17;
                                memmove(text_9, pointer_27, value_75);
                            }
                            text_10 = *(char **)&vector_19.m256_f32[4];
                            value_80 = LOW8(vector_19.m256_f32[0]) >> 1;
                            if ((LOW8(vector_19.m256_f32[0]) & 1) != 0)
                                value_80 = *(uint64 *)&vector_19.m256_f32[2];
                            else
                                text_10 = (char *)vector_19.m256_f32 + 1;
                            strcpy(&text_9[value_75], " is missing the file with the models (.o6tail). ");
                            value_81 = uint8(&dest, text_10, value_80);
                            pointer_28 = *(void **)(value_81 + 16);
                            value_64 = value_139;
                            goto LABEL_275;
                        }
                    } else if (value_65 >> 1) {
                        goto LABEL_208;
                    }
                    *(uint64 *)&vector_19.m256_f32[4] = cxx_new(0x28u);
                    *(uint64 *)vector_19.m256_f32 = 41;
                    *(uint64 *)&vector_19.m256_f32[2] = 36;
                    strcpy(*(char **)&vector_19.m256_f32[4], "Check that it was copied completely.");
                    goto LABEL_213;
                }
                pointer_51 = 0;
                wide_15 = 0u;
            LABEL_280:
                value_91 = pointer_22[32];
                value_92 = pointer_22[33];
                if (value_91 != value_92) {
                    amount_1 = amount_3;
                    value_93 = pointer_22[32];
                    do {
                        vector_15 = (Vec128)AT(uint64, value_93, 40);
                        value_93 += 48;
                        vector_16 = v_subpd((Vec128)v_unpcklps(vector_15, (Vec128)block_cfbe0), (Vec128)block_cfb40);
                        amount_1 = amount_1 + v_shufpd(vector_16, vector_16, 1).m128d_f64[0] + vector_16.m128d_f64[0];
                    } while (value_93 != value_92);
                    amount_3 = amount_1;
                }
                value_94 = wide_15 & 1;
                if ((wide_15 & 1) != 0) {
                    if (!*((uint64 *)&wide_15 + 1))
                        goto LABEL_294;
                LABEL_286:
                    text_13 = (char *)&wide_15 + 1;
                    if (value_94)
                        text_13 = (char *)pointer_51;
                    say(value_64, "models: %s", text_13);
                    uint8 = (&wide_12, &wide_15);
                    value_95 = pointer_22[14];
                    value_96 = pointer_22[15];
                    while (value_95 != value_96) {
                        if (!_ZNKSt3__16__treeINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS_4(&long_7c7430, value_95))
                            _ZNSt3__16__treeINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS_4l_8f440(
                                (void **)&vector_19, &long_7c7418, value_95, value_95);
                        value_95 += 64;
                    }
                    value_58 = *pointer_22;
                    pointer_23 = (int64 *)pointer_22[1];
                    AT(uint64, value_58, 8) = pointer_23;
                    *pointer_23 = value_58;
                    --value_138;
                    _ZNSt3__110__list_impIN12_GLOBAL__N_14TaskENS_9allocatorIS2_EEE13__delete_nodeB8((char *)pointer_22);
                    pointer_22 = pointer_23;
                    if ((wide_15 & 1) != 0)
                    LABEL_190:
                        cxx_delete(pointer_51);
                } else {
                    if ((uint8)wide_15 >> 1)
                        goto LABEL_286;
                LABEL_294:
                    DWORD1(wide_11) += -1431655765 * ((uint64)(value_92 - value_91) >> 4);
                    pointer_22 = (int64 *)pointer_22[1];
                    if (value_94)
                        goto LABEL_190;
                }
            }
            value_100 = uint8(data_7c73d0);
            amount_2 = amount_3;
            if (value_138) {
                value_101 = ((int64)amount_3 | ((int64)amount_3 >> 63) & (int64)(amount_3 - 9.223372036854776e18)) + 0x40000000;
                if (value_100 < value_101) {
                    vector_17 = v_subpd((Vec128)v_punpckldq((Vec128)value_101, (Vec128)block_cfbe0), (Vec128)block_cfb40);
                    vector_18 = v_subpd((Vec128)v_punpckldq((Vec128)value_100, (Vec128)block_cfbe0), (Vec128)block_cfb40);
                    snprintf((char *)&vector_19, 0xC8u,
                             "Not enough space on the console: %.0f GB free are needed and there are %.0f. Free up some space and start "
                             "GoodLoader again.",
                             (v_shufpd(vector_17, vector_17, 1).m128d_f64[0] + vector_17.m128d_f64[0]) / 1000000000.0,
                             (v_shufpd(vector_18, vector_18, 1).m128d_f64[0] + vector_18.m128d_f64[0]) / 1000000000.0);
                    uint8(&wide_12, &vector_19);
                    pointer_31 = (int64 *)pointer_53;
                    if (pointer_53 != &value_137) {
                        do {
                            accept(pointer_31 + 2, pointer_31 + 23, pointer_31 + 35);
                            value_102 = pointer_31[14];
                            value_103 = pointer_31[15];
                            while (value_102 != value_103) {
                                if (!_ZNKSt3__16__treeINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS_4(&long_7c7430,
                                                                                                                      value_102))
                                    _ZNSt3__16__treeINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS_4l_8f440(
                                        (void **)&dest, &long_7c7418, value_102, value_102);
                                value_102 += 64;
                            }
                            pointer_31 = (int64 *)pointer_31[1];
                        } while (pointer_31 != &value_137);
                    }
                    if (value_138) {
                        pointer_32 = (int64 *)pointer_53;
                        pointer_33 = *(uint64 **)(value_137 + 8);
                        value_104 = *(uint64 *)pointer_53;
                        AT(uint64, value_104, 8) = pointer_33;
                        *pointer_33 = value_104;
                        value_138 = 0;
                        if (pointer_32 != &value_137) {
                            do {
                                pointer_34 = (int64 *)pointer_32[1];
                                _ZNSt3__110__list_impIN12_GLOBAL__N_14TaskENS_9allocatorIS2_EEE13__delete_nodeB8((char *)pointer_32);
                                pointer_32 = pointer_34;
                            } while (pointer_34 != &value_137);
                        }
                    }
                    amount_2 = amount_3;
                }
            }
            if ((byte_7c73fa != 0 || amount_2 > 250000000.0) && !value_132) {
                value_132 = 1;
                data_7c73c0("Preparing mods. Do not open the game yet.");
            }
            pointer_35 = (int64 *)pointer_53;
            if (pointer_53 != &value_137) {
                do {
                    buffer_1[0] = pointer_35 + 2;
                    buffer_1[1] = &pointer_44;
                    *(uint128 *)vector_20.m256_f32 = 0u;
                    memset(&vector_19, 0, sizeof(vector_19));
                    LOW32(vector_20.m256_f32[4]) = 4;
                    *(uint64 *)&vector_20.m256_f32[6] = 0x10000000;
                    wide_10 = 0u;
                    pointer_43 = 0;
                    uint8 = (&vector_19, (int64)(pointer_35 + 23));
                    uint8((int64)&vector_19.m256_f32[6], "/data/");
                    LOW32(vector_20.m256_f32[4]) = 4;
                    *((uint64 *)&wide_10 + 1) = &told;
                    pointer_43 = buffer_1;
                    value_105 = *((uint8 *)pointer_35 + 160);
                    if ((value_105 & 1) != 0) {
                        if (pointer_35[21])
                            goto LABEL_335;
                    } else if (value_105 >> 1) {
                    LABEL_335:
                        value_106 = uint8((int64)(pointer_35 + 23));
                        goto LABEL_338;
                    }
                    value_106 = uint8((int64)(pointer_35 + 23));
                LABEL_338:
                    if (!value_106)
                        goto LABEL_374;
                    value_107 = *((uint8 *)pointer_35 + 160);
                    if ((value_107 & 1) != 0) {
                        if (pointer_35[21])
                            goto LABEL_341;
                    } else if (value_107 >> 1) {
                    LABEL_341:
                        *(uint64 *)&wide_10 = 0x4082C00000000000LL;
                        uint8(&dest, (int64)(pointer_35 + 32), &vector_19);
                        text = "s";
                        if (*(uint64 *)dest.m256_f32 - *(uint64 *)&dest.m256_f32[2] == 1)
                            text = (char *)&data_d2228;
                        say(pointer_35 + 2, "models: %zu file%s of the PC made fit for the PS5 in %.1f s (%.1f MB), %d left out",
                            *(uint64 *)dest.m256_f32 - *(uint64 *)&dest.m256_f32[2], text, *(double *)&dest.m256_f32[6],
                            *(double *)&dest.m256_f32[4] / 1000000.0, *((uint32 *)pointer_35 + 89));
                        if (!(uint8)uint8(pointer_35 + 23, pointer_35 + 35))
                            goto LABEL_374;
                        value_108 = *((uint32 *)pointer_35 + 88);
                        if (!value_108)
                            goto LABEL_365;
                        uint8((uint8 *)buffer_2, value_108);
                        value_109 = uint8(buffer_2, " models of ");
                        text_15 = (char *)pointer_35 + 17;
                        pointer_51 = *(void **)(value_109 + 16);
                        wide_15 = *(uint128 *)value_109;
                        AT(uint64, value_109, 16) = 0;
                        *(uint128 *)value_109 = 0u;
                        value_110 = *((uint8 *)pointer_35 + 16) >> 1;
                        if ((pointer_35[2] & 1) != 0) {
                            value_110 = pointer_35[3];
                            text_15 = (char *)pointer_35[4];
                        }
                        value_111 = uint8(&wide_15, text_15, value_110);
                        pointer_50 = *(void **)(value_111 + 16);
                        wide_14 = *(uint128 *)value_111;
                        AT(uint64, value_111, 16) = 0;
                        *(uint128 *)value_111 = 0u;
                        value_112 = uint8(&wide_14, " could not be prepared: ");
                        pointer_49 = *(void **)(value_112 + 16);
                        *(uint128 *)value_136 = *(uint128 *)value_112;
                        AT(uint64, value_112, 16) = 0;
                        *(uint128 *)value_112 = 0u;
                        value_113 = uint8(value_136, pointer_35[45]);
                        pointer_52 = *(void **)(value_113 + 16);
                        *(uint128 *)buffer_3 = *(uint128 *)value_113;
                        AT(uint64, value_113, 16) = 0;
                        *(uint128 *)value_113 = 0u;
                        value_114 = uint8(buffer_3, ". Start GoodLoader again.");
                        pointer_48 = *(void **)(value_114 + 16);
                        wide_13 = *(uint128 *)value_114;
                        AT(uint64, value_114, 16) = 0;
                        *(uint128 *)value_114 = 0u;
                        if (((int64)buffer_3[0] & 1) != 0) {
                            cxx_delete(pointer_52);
                            if (((int64)value_136[0] & 1) != 0)
                                goto LABEL_370;
                        LABEL_349:
                            if ((wide_14 & 1) == 0)
                                goto LABEL_350;
                        LABEL_371:
                            cxx_delete(pointer_50);
                            if ((wide_15 & 1) != 0) {
                            LABEL_372:
                                cxx_delete(pointer_51);
                                if ((buffer_2[0] & 1) == 0)
                                    goto LABEL_375;
                            LABEL_373:
                                cxx_delete((void *)buffer_2[2]);
                                goto LABEL_375;
                            }
                        } else {
                            if (((int64)value_136[0] & 1) == 0)
                                goto LABEL_349;
                        LABEL_370:
                            cxx_delete(pointer_49);
                            if ((wide_14 & 1) != 0)
                                goto LABEL_371;
                        LABEL_350:
                            if ((wide_15 & 1) != 0)
                                goto LABEL_372;
                        }
                        if ((buffer_2[0] & 1) != 0)
                            goto LABEL_373;
                        goto LABEL_375;
                    }
                    uint8(&dest, (int64)(pointer_35 + 32), &vector_19);
                    if ((pointer_35[2] & 1) != 0)
                        text_16 = (char *)pointer_35[4];
                    else
                        text_16 = (char *)pointer_35 + 17;
                    say(pointer_35 + 2, "models: %s, %zu models in %.1f s, %zu left out, %.2f GB", text_16, *(size_t *)dest.m256_f32,
                        *(double *)&dest.m256_f32[6], *(size_t *)&dest.m256_f32[2], *(double *)&dest.m256_f32[4] / 1000000000.0);
                    value_115 = *((uint32 *)pointer_35 + 88);
                    if (!value_115) {
                        if ((uint8)uint8(pointer_35 + 23, pointer_35 + 35)) {
                        LABEL_365:
                            pointer_48 = 0;
                            wide_13 = 0u;
                            goto LABEL_375;
                        }
                    LABEL_374:
                        uint8 + <char>((int64 *)&wide_13, "Could not write to ", (uint8 *)pointer_35 + 184);
                        goto LABEL_375;
                    }
                    uint8((uint8 *)&wide_14, value_115);
                    value_116 = uint8(&wide_14, " models could not be prepared: ");
                    pointer_49 = *(void **)(value_116 + 16);
                    *(uint128 *)value_136 = *(uint128 *)value_116;
                    AT(uint64, value_116, 16) = 0;
                    *(uint128 *)value_116 = 0u;
                    value_117 = uint8(value_136, pointer_35[45]);
                    pointer_52 = *(void **)(value_117 + 16);
                    *(uint128 *)buffer_3 = *(uint128 *)value_117;
                    AT(uint64, value_117, 16) = 0;
                    *(uint128 *)value_117 = 0u;
                    value_118 = uint8(buffer_3, ". Start GoodLoader again.");
                    pointer_48 = *(void **)(value_118 + 16);
                    wide_13 = *(uint128 *)value_118;
                    AT(uint64, value_118, 16) = 0;
                    *(uint128 *)value_118 = 0u;
                    if (((int64)buffer_3[0] & 1) != 0) {
                        cxx_delete(pointer_52);
                        if (((int64)value_136[0] & 1) != 0) {
                        LABEL_367:
                            cxx_delete(pointer_49);
                            if ((wide_14 & 1) == 0)
                                goto LABEL_375;
                        LABEL_368:
                            cxx_delete(pointer_50);
                            goto LABEL_375;
                        }
                    } else if (((int64)value_136[0] & 1) != 0) {
                        goto LABEL_367;
                    }
                    if ((wide_14 & 1) != 0)
                        goto LABEL_368;
                LABEL_375:
                    if ((LOW8(vector_19.m256_f32[6]) & 1) != 0)
                        cxx_delete(*(void **)&vector_20.m256_f32[2]);
                    if ((LOW8(vector_19.m256_f32[0]) & 1) != 0)
                        cxx_delete(*(void **)&vector_19.m256_f32[4]);
                    value_119 = *((uint64 *)&wide_13 + 1);
                    value_120 = *((uint64 *)&wide_13 + 1);
                    value_121 = (uint8)wide_13 >> 1;
                    value_122 = wide_13 & 1;
                    if ((wide_13 & 1) == 0)
                        value_120 = (uint8)wide_13 >> 1;
                    if (!value_120)
                        goto LABEL_386;
                    value_123 = *((uint8 *)pointer_35 + 160);
                    if ((value_123 & 1) != 0) {
                        if (!pointer_35[21])
                            goto LABEL_387;
                    LABEL_386:
                        accept(pointer_35 + 2, pointer_35 + 23, pointer_35 + 35);
                        value_119 = *((uint64 *)&wide_13 + 1);
                        value_121 = (uint8)wide_13 >> 1;
                        value_122 = wide_13 & 1;
                        goto LABEL_387;
                    }
                    if (value_123 >> 1)
                        goto LABEL_386;
                LABEL_387:
                    if (value_122)
                        value_121 = value_119;
                    if (value_121) {
                        text_17 = (char *)&wide_13 + 1;
                        if (value_122)
                            text_17 = (char *)pointer_48;
                        say(pointer_35 + 2, "models: %s", text_17);
                        uint8 = (&wide_12, &wide_13);
                        value_124 = pointer_35[14];
                        value_125 = pointer_35[15];
                        while (value_124 != value_125) {
                            if (!_ZNKSt3__16__treeINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS_4(&long_7c7430, value_124))
                                _ZNSt3__16__treeINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS_4l_8f440(
                                    (void **)&vector_19, &long_7c7418, value_124, value_124);
                            value_124 += 64;
                        }
                    }
                    if ((wide_13 & 1) != 0)
                        cxx_delete(pointer_48);
                    pointer_35 = (int64 *)pointer_35[1];
                } while (pointer_35 != &value_137);
            }
            if (value_132) {
                value_126 = *((uint64 *)&wide_12 + 1);
                value_127 = (uint8)wide_12 >> 1;
                value_128 = wide_12 & 1;
            } else {
                value_126 = *((uint64 *)&wide_12 + 1);
                value_128 = wide_12 & 1;
                value_127 = (uint8)wide_12 >> 1;
                value_129 = *((uint64 *)&wide_12 + 1);
                if ((wide_12 & 1) == 0)
                    value_129 = (uint8)wide_12 >> 1;
                if (!value_129)
                    goto LABEL_409;
            }
            value_34 = value_128 == 0;
            text_18 = (char *)&wide_12 + 1;
            text_19 = "Mods ready. You can open the game now.";
            if (!value_34) {
                text_18 = (char *)pointer_45;
                value_127 = value_126;
            }
            if (value_127)
                text_19 = text_18;
            data_7c73c0(text_19);
            value_127 = (uint8)wide_12 >> 1;
            value_128 = wide_12 & 1;
        LABEL_409:
            byte_7c73fa = 0;
            if (value_128) {
                value_127 = *((uint64 *)&wide_12 + 1);
                cxx_delete(pointer_45);
            }
            value_3 = 2 * (value_127 != 0) + 2;
            goto LABEL_412;
        }
        while (1) {
            print = convert__print_of(value_6, 0x823D4F0B);
            uint8(&wide_14, data_7c73d0, print);
            text_1 = (char *)ptr[1];
            *(uint64 *)&wide_10 = 0;
            value_139 = value_6;
            memset(&vector_20, 0, sizeof(vector_20));
            memset(&vector_19, 0, sizeof(vector_19));
            if (ptr[1] < pointer_46) {
                *(uint64 *)ptr[1] = print;
                pointer_5 = text_1 + 8;
                goto LABEL_46;
            }
            text_2 = (char *)ptr[0];
            value_7 = (char *)ptr[1] - (char *)ptr[0];
            value_8 = ((char *)ptr[1] - (char *)ptr[0]) >> 3;
            if ((uint64)(value_8 + 1) > 0x1FFFFFFFFFFFFFFFLL)
                uint8[abi:ne180100]();
            value_9 = (int64)((int64)pointer_46 - (uint64)ptr[0]) >> 2;
            if (value_9 <= value_8 + 1)
                value_9 = value_8 + 1;
            if ((uint64)pointer_46 - (uint64)ptr[0] >= 0x7FFFFFFFFFFFFFF8LL)
                value_9 = 0x1FFFFFFFFFFFFFFFLL;
            if (value_9) {
                if (value_9 > 0x1FFFFFFFFFFFFFFFLL)
                    uint8[abi:ne180100]();
                pointer_47 = (char **)value_9;
                value_10 = cxx_new(8 * value_9);
                value_9 = (uint64)pointer_47;
            } else {
                value_10 = 0;
            }
            print_2 = (int64 *)(value_10 + 8 * value_8);
            *print_2 = print;
            if (text_1 == text_2) {
                value_6 = value_139;
                goto LABEL_44;
            }
            value_11 = text_1 - text_2 - 8;
            if (value_11 < 0x78 || (uint64)&text_1[-value_10 - value_7] < 0x80)
                break;
            value_6 = value_139;
            value_18 = 0;
            value_19 = (value_11 >> 3) + 1;
            value_20 = 8 * (value_19 & 0xFFFFFFFFFFFFFFF0LL);
            print_2 = (int64 *)((char *)print_2 - value_20);
            text_3 = &text_1[-value_20];
            value_21 = value_10 + 8 * value_8 - 32;
            do {
                wide_2 = *(uint128 *)&text_1[8 * value_18 - 112];
                wide_1 = *(uint128 *)&text_1[8 * value_18 - 128];
                wide_4 = *(uint128 *)&text_1[8 * value_18 - 80];
                wide_3 = *(uint128 *)&text_1[8 * value_18 - 96];
                wide_6 = *(uint128 *)&text_1[8 * value_18 - 48];
                wide_5 = *(uint128 *)&text_1[8 * value_18 - 64];
                wide_7 = *(uint128 *)&text_1[8 * value_18 - 16];
                *(uint128 *)(value_21 + 8 * value_18) = *(uint128 *)&text_1[8 * value_18 - 32];
                *(uint128 *)(value_21 + 8 * value_18 + 16) = wide_7;
                *(uint128 *)(value_21 + 8 * value_18 - 32) = wide_5;
                *(uint128 *)(value_21 + 8 * value_18 - 32 + 16) = wide_6;
                *(uint128 *)(value_21 + 8 * value_18 - 64) = wide_3;
                *(uint128 *)(value_21 + 8 * value_18 - 64 + 16) = wide_4;
                *(uint128 *)(value_21 + 8 * value_18 - 96) = wide_1;
                *(uint128 *)(value_21 + 8 * value_18 - 96 + 16) = wide_2;
                value_18 -= 16;
            } while (-(int64)(value_19 & 0xFFFFFFFFFFFFFFF0LL) != value_18);
            if (value_19 != (value_19 & 0xFFFFFFFFFFFFFFF0LL))
                goto LABEL_41;
        LABEL_44:
            pointer_5 = (void *)(value_10 + 8 * value_8 + 8);
            ptr[0] = print_2;
            ptr[1] = pointer_5;
            pointer_46 = (void *)(value_10 + 8 * value_9);
            if (text_2)
                cxx_delete(text_2);
        LABEL_46:
            ptr[1] = pointer_5;
            value_13 = uint8((uint8 *)&wide_14, &vector_19);
            value_14 = *((uint8 *)value_6 + 144);
            if ((value_14 & 1) != 0)
                value_15 = *((uint64 *)value_6 + 19);
            else
                value_15 = value_14 >> 1;
            if ((value_15 != 0) | value_13 ^ 1) {
                if (!value_15) {
                LABEL_141:
                    value_43 = cxx_new(0x170u);
                    value_44 = (int64)value_139;
                    value_45 = value_137;
                    AT(uint128, value_43, 336) = 0u;
                    AT(uint128, value_43, 352) = 0u;
                    AT(uint128, value_43, 304) = 0u;
                    AT(uint128, value_43, 320) = 0u;
                    AT(uint128, value_43, 272) = 0u;
                    AT(uint128, value_43, 288) = 0u;
                    AT(uint128, value_43, 240) = 0u;
                    AT(uint128, value_43, 256) = 0u;
                    AT(uint128, value_43, 208) = 0u;
                    AT(uint128, value_43, 224) = 0u;
                    AT(uint128, value_43, 176) = 0u;
                    AT(uint128, value_43, 192) = 0u;
                    AT(uint128, value_43, 144) = 0u;
                    AT(uint128, value_43, 160) = 0u;
                    AT(uint128, value_43, 112) = 0u;
                    AT(uint128, value_43, 128) = 0u;
                    AT(uint128, value_43, 80) = 0u;
                    AT(uint128, value_43, 96) = 0u;
                    AT(uint128, value_43, 48) = 0u;
                    AT(uint128, value_43, 64) = 0u;
                    AT(uint128, value_43, 16) = 0u;
                    AT(uint128, value_43, 32) = 0u;
                    AT(uint64, value_43, 8) = &value_137;
                    *(uint64 *)value_43 = value_45;
                    AT(uint64, value_45, 8) = value_43;
                    value_137 = value_43;
                    ++value_138;
                    uint8 = (value_43 + 16, value_44);
                    uint8 = ((void *)(value_137 + 184), &wide_14);
                    uint8 = (value_137 + 280, &vector_19);
                    goto LABEL_153;
                }
                if (!value_13) {
                    value_135 = 0;
                    memset(&vector_21, 0, sizeof(vector_21));
                    memset(&dest, 0, sizeof(dest));
                    uint8 = (&vector_19, &dest);
                    pointer_44 = (void **)&vector_21.m256_f32[4];
                    _ZNSt3__16vectorIN7convert4MadeENS_9allocatorIS2_EEE16__destroy_vectorclB8ne1801(&pointer_44);
                    value_16 = *(uint64 *)&dest.m256_f32[6];
                    if (*(uint64 *)&dest.m256_f32[6]) {
                        value_17 = *(uint64 *)vector_21.m256_f32;
                        pointer_6 = *(void **)&dest.m256_f32[6];
                        if (*(uint64 *)vector_21.m256_f32 != *(uint64 *)&dest.m256_f32[6]) {
                            do {
                                if ((*(uint8 *)(value_17 - 24) & 1) != 0)
                                    cxx_delete(*(void **)(value_17 - 8));
                                if ((*(uint8 *)(value_17 - 48) & 1) != 0)
                                    cxx_delete(*(void **)(value_17 - 32));
                                value_17 -= 48;
                            } while (value_17 != value_16);
                            pointer_6 = *(void **)&dest.m256_f32[6];
                        }
                        *(uint64 *)vector_21.m256_f32 = value_16;
                        cxx_delete(pointer_6);
                    }
                    value_22 = *(uint64 *)dest.m256_f32;
                    if (*(uint64 *)dest.m256_f32) {
                        value_23 = *(uint64 *)&dest.m256_f32[2];
                        pointer_7 = *(void **)dest.m256_f32;
                        if (*(uint64 *)&dest.m256_f32[2] != *(uint64 *)dest.m256_f32) {
                            do {
                                if ((*(uint8 *)(value_23 - 32) & 1) != 0)
                                    cxx_delete(*(void **)(value_23 - 16));
                                value_23 -= 32;
                            } while (value_23 != value_22);
                            pointer_7 = *(void **)dest.m256_f32;
                        }
                        *(uint64 *)&dest.m256_f32[2] = value_22;
                        cxx_delete(pointer_7);
                    }
                }
                value_24 = *(uint64 *)&vector_20.m256_f32[6];
                value_25 = *(uint64 *)&vector_20.m256_f32[4];
                pointer_52 = 0;
                *(uint128 *)&dest.m256_f32[2] = 0u;
                *(uint64 *)dest.m256_f32 = &dest.m256_f32[2];
                *(uint128 *)buffer_3 = 0u;
                wide_11 = 0u;
                pointer_44 = (void **)&wide_11;
                if (*(uint64 *)&vector_20.m256_f32[4] == *(uint64 *)&vector_20.m256_f32[6])
                    goto LABEL_95;
                do {
                    buffer_2[0] = value_25;
                    _ZNSt3__16__treeINS_12__value_typeINS_12basic_stringIcNS_11char_traitsIcEENS_9al_8e940(
                        &wide_15, &dest, value_25, &data_663e89, buffer_2, &wide_12);
                    value_26 = wide_15;
                    if ((AT(uint8, wide_15, 56) & 1) != 0)
                        cxx_delete(*(void **)(wide_15 + 72));
                    AT(uint64, value_26, 72) = AT(uint64, value_25, 16);
                    AT(uint128, value_26, 56) = *(uint128 *)value_25;
                    *(uint16 *)value_25 = 0;
                    if ((AT(uint8, value_26, 80) & 1) != 0)
                        cxx_delete(*(void **)(value_26 + 96));
                    AT(uint64, value_26, 96) = AT(uint64, value_25, 40);
                    AT(uint128, value_26, 80) = AT(uint128, value_25, 24);
                    AT(uint16, value_25, 24) = 0;
                    if ((AT(uint8, value_26, 104) & 1) != 0)
                        cxx_delete(*(void **)(value_26 + 120));
                    AT(uint64, value_26, 120) = AT(uint64, value_25, 64);
                    AT(uint128, value_26, 104) = AT(uint128, value_25, 48);
                    AT(uint16, value_25, 48) = 0;
                    wide_8 = AT(uint128, value_25, 72);
                    value_25 += 88;
                    AT(uint128, value_26, 128) = wide_8;
                } while (value_25 != value_24);
                value_25 = *(uint64 *)&vector_20.m256_f32[6];
                value_27 = *(uint64 *)&vector_20.m256_f32[4];
                if (*(uint64 *)&vector_20.m256_f32[6] == *(uint64 *)&vector_20.m256_f32[4]) {
                LABEL_95:
                    value_28 = value_139;
                    *(uint64 *)&vector_20.m256_f32[6] = value_25;
                    value_29 = *((uint64 *)value_139 + 12);
                    value_30 = *((uint64 *)value_139 + 13);
                    pointer_47 = (char **)((char *)value_139 + 96);
                    if (value_29 == value_30) {
                        *(uint64 *)&wide_9 = value_29;
                        *((uint64 *)&wide_9 + 1) = value_29;
                    } else {
                        do {
                            value_31 =
                                _ZNSt3__16__treeINS_12__value_typeINS_12basic_stringIcNS_11char_traitsIcEENS_9al_8ec00(&dest, value_29);
                            value_32 = value_31;
                            if ((Vec256 *)value_31 == (Vec256 *)&dest.m256_f32[2] ||
                                (value_33 = AT(uint64, value_31, 128), value_34 = value_33 == convert__sign_of((uint64 *)value_29),
                                 value_28 = value_139, !value_34)) {
                                pointer_10 = buffer_3[1];
                                if (buffer_3[1] >= pointer_52) {
                                    buffer_3[1] = (void *)_ZNSt3__16vectorIN7convert4FileENS_9allocatorIS2_EEE21__push_back_slow_pathIRKS2(
                                        buffer_3, value_29);
                                } else {
                                    if ((*(uint8 *)value_29 & 1) != 0) {
                                        _ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE25__init_copy_cto(
                                            (uint64 *)buffer_3[1], *(void **)(value_29 + 16), AT(uint64, value_29, 8));
                                    } else {
                                        *((uint64 *)buffer_3[1] + 2) = AT(uint64, value_29, 16);
                                        *(uint128 *)pointer_10 = *(uint128 *)value_29;
                                    }
                                    pointer_11 = pointer_10 + 3;
                                    if ((AT(uint8, value_29, 24) & 1) != 0) {
                                        _ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE25__init_copy_cto(
                                            pointer_11, *(void **)(value_29 + 40), AT(uint64, value_29, 32));
                                    } else {
                                        pointer_10[5] = AT(uint64, value_29, 40);
                                        *(uint128 *)pointer_11 = AT(uint128, value_29, 24);
                                    }
                                    *((uint128 *)pointer_10 + 3) = AT(uint128, value_29, 48);
                                    buffer_3[1] = pointer_10 + 8;
                                }
                            } else {
                                pointer_8 = (uint128 *)(value_32 + 80);
                                _ZNSt3__16__treeINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS_4l_8f440(
                                    (void **)&wide_15, &pointer_44, value_32 + 80, value_32 + 80);
                                value_35 = *(uint64 *)&vector_20.m256_f32[6];
                                pointer_9 = (uint128 *)(value_32 + 56);
                                if (*(uint64 *)&vector_20.m256_f32[6] >= (uint64)wide_10) {
                                    value_36 = _ZNSt3__16vectorIN7convert4MadeENS_9allocatorIS2_EEE21__push_back_slow_pathIS2_E(
                                        (int64 *)&vector_20.m256_f32[4], pointer_9);
                                    value_28 = value_139;
                                } else {
                                    *(uint64 *)(*(uint64 *)&vector_20.m256_f32[6] + 16LL) = AT(uint64, value_32, 72);
                                    *(uint128 *)value_35 = *pointer_9;
                                    *pointer_9 = 0u;
                                    AT(uint64, value_32, 72) = 0;
                                    AT(uint64, value_35, 40) = AT(uint64, value_32, 96);
                                    AT(uint128, value_35, 24) = *pointer_8;
                                    *pointer_8 = 0u;
                                    AT(uint64, value_32, 96) = 0;
                                    value_28 = value_139;
                                    AT(uint64, value_35, 64) = AT(uint64, value_32, 120);
                                    AT(uint128, value_35, 48) = AT(uint128, value_32, 104);
                                    AT(uint128, value_32, 104) = 0u;
                                    AT(uint64, value_32, 120) = 0;
                                    AT(uint128, value_35, 72) = AT(uint128, value_32, 128);
                                    value_36 = value_35 + 88;
                                }
                                *(uint64 *)&vector_20.m256_f32[6] = value_36;
                                _ZNSt3__16__treeINS_12__value_typeINS_12basic_stringIcNS_11char_traitsIcEENS_9al_8efa0(&dest, value_32);
                            }
                            value_29 += 64;
                        } while (value_29 != value_30);
                        wide_9 = *(uint128 *)pointer_47;
                    }
                    *((uint128 *)value_28 + 6) = *(uint128 *)buffer_3;
                    *(uint128 *)buffer_3 = wide_9;
                    pointer_12 = (void *)*((uint64 *)value_28 + 14);
                    *((uint64 *)value_28 + 14) = pointer_52;
                    pointer_52 = pointer_12;
                    uint8((uint8 *)&wide_14, &pointer_44);
                    value_37 = *(uint64 *)&dest.m256_f32[4];
                    pointer_13 = (void **)buffer_3[0];
                    if (buffer_3[0]) {
                        pointer_14 = (void **)buffer_3[1];
                        pointer_15 = buffer_3[0];
                        if (buffer_3[1] != buffer_3[0]) {
                            do {
                                if ((*(uint8 *)(pointer_14 - 5) & 1) != 0)
                                    cxx_delete(*(pointer_14 - 3));
                                if ((*(uint8 *)(pointer_14 - 8) & 1) != 0)
                                    cxx_delete(*(pointer_14 - 6));
                                pointer_14 -= 8;
                            } while (pointer_14 != pointer_13);
                            pointer_15 = buffer_3[0];
                        }
                        buffer_3[1] = pointer_13;
                        cxx_delete(pointer_15);
                    }
                    _ZNSt3__16__treeINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS_4l_7b950(&pointer_44, wide_11);
                    _ZNSt3__16__treeINS_12__value_typeINS_12basic_stringIcNS_11char_traitsIcEENS_9al_8f3b0(&dest,
                                                                                                           *(int64 *)&dest.m256_f32[2]);
                    text_4 = (char *)*((uint64 *)value_139 + 13);
                    value_38 = (int64)&text_4[-*((uint64 *)value_139 + 12)] >> 6;
                    if (value_38 >= 0x1001) {
                        say(value_139, "models: %zu files of the PC, %zu are left out: the game takes %zu", value_38, value_38 - 4096,
                            0x1000u);
                        text_5 = (char *)*((uint64 *)value_139 + 13);
                        value_39 = *((uint64 *)value_139 + 12);
                        text_6 = &text_5[-value_39];
                        value_40 = (int64)&text_5[-value_39] >> 6;
                        if (value_40 >= 0x1001) {
                            value_41 = 4096;
                            value_42 = 0x40000;
                            do {
                                _ZNSt3__16__treeINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS_4l_8f440(
                                    (void **)&dest, (int64)&long_7c7418, value_42 + value_39, value_42 + value_39);
                                ++value_41;
                                value_42 += 64;
                                text_5 = (char *)*((uint64 *)value_139 + 13);
                                value_39 = *((uint64 *)value_139 + 12);
                                text_6 = &text_5[-value_39];
                                value_40 = (int64)&text_5[-value_39] >> 6;
                            } while (value_41 < value_40);
                        }
                        if (value_40 > 0xFFF) {
                            if (text_6 == (uint8 *)0x3FFFFLL + 1) {
                                text_4 = text_5;
                            } else {
                                text_4 = (char *)(value_39 + 0x40000);
                                if (text_5 != text_4) {
                                    text_7 = text_4;
                                    do {
                                        if ((*(text_5 - 40) & 1) != 0) {
                                            cxx_delete(*((void **)text_5 - 3));
                                            text_4 = text_7;
                                        }
                                        if ((*(text_5 - 64) & 1) != 0) {
                                            cxx_delete(*((void **)text_5 - 6));
                                            text_4 = text_7;
                                        }
                                        text_5 -= 64;
                                    } while (text_5 != text_4);
                                }
                                *((uint64 *)value_139 + 13) = text_4;
                            }
                        } else {
                            uint8(pointer_47, 4096 - value_40);
                            text_4 = (char *)*((uint64 *)value_139 + 13);
                        }
                    }
                    if (*pointer_47 != text_4)
                        goto LABEL_141;
                    if (value_37)
                        uint8(&wide_14, &vector_19);
                    if (*(uint64 *)&vector_20.m256_f32[4] == *(uint64 *)&vector_20.m256_f32[6]) {
                        value_46 = value_139;
                        value_47 = 0;
                    } else {
                        value_46 = value_139;
                        if ((uint64)(*(uint64 *)&vector_20.m256_f32[6] - *(uint64 *)&vector_20.m256_f32[4] - 88LL) < 0x528) {
                            value_47 = 0;
                            value_48 = *(uint64 *)&vector_20.m256_f32[4];
                            goto LABEL_151;
                        }
                        pointer_16 = (uint64 *)(*(uint64 *)&vector_20.m256_f32[4] + 1400LL);
                        *(uint128 *)vector_1.m256i_i8 = 0u;
                        vector_1.m256i_i64[2] = 0;
                        vector_1.m256i_i64[3] = 0;
                        *(uint128 *)vector_2.m256i_i8 = 0u;
                        vector_2.m256i_i64[2] = 0;
                        vector_2.m256i_i64[3] = 0;
                        *(uint128 *)vector_3.m256i_i8 = 0u;
                        vector_3.m256i_i64[2] = 0;
                        vector_3.m256i_i64[3] = 0;
                        *(uint128 *)vector_4.m256i_i8 = 0u;
                        vector_4.m256i_i64[2] = 0;
                        vector_4.m256i_i64[3] = 0;
                        *(uint128 *)vector_5.m256i_i8 = 0u;
                        vector_5.m256i_i64[2] = 0;
                        vector_5.m256i_i64[3] = 0;
                        value_49 = ((uint64)(((uint64)(*(uint64 *)&vector_20.m256_f32[6] - *(uint64 *)&vector_20.m256_f32[4] - 88LL) *
                                              (uint128)0LL) >>
                                             64) >>
                                    4) +
                                   1;
                        value_50 = value_49 & 0xFFFFFFFFFFFFFFF0LL;
                        value_48 = *(uint64 *)&vector_20.m256_f32[4] + 88 * (value_49 & 0xFFFFFFFFFFFFFFF0LL);
                        do {
                            vector_6 = (Vec128) * (pointer_16 - 33);
                            *(Vec128 *)vector_7.m256i_i8 = v_punpcklqdq((Vec128) * (pointer_16 - 165), (Vec128) * (pointer_16 - 154));
                            *(Vec128 *)&vector_7.m256i_u64[2] = v_punpcklqdq((Vec128) * (pointer_16 - 143), (Vec128) * (pointer_16 - 132));
                            vector_1 = v256_psubq(vector_1, v256_pcmpeqq(vector_7, vector_5));
                            *(Vec128 *)vector_8.m256i_i8 = v_punpcklqdq((Vec128) * (pointer_16 - 121), (Vec128) * (pointer_16 - 110));
                            *(Vec128 *)&vector_8.m256i_u64[2] = v_punpcklqdq((Vec128) * (pointer_16 - 99), (Vec128) * (pointer_16 - 88));
                            vector_2 = v256_psubq(vector_2, v256_pcmpeqq(vector_8, vector_5));
                            *(Vec128 *)vector_9.m256i_i8 = v_punpcklqdq((Vec128) * (pointer_16 - 77), (Vec128) * (pointer_16 - 66));
                            *(Vec128 *)&vector_9.m256i_u64[2] = v_punpcklqdq((Vec128) * (pointer_16 - 55), (Vec128) * (pointer_16 - 44));
                            vector_3 = v256_psubq(vector_3, v256_pcmpeqq(vector_9, vector_5));
                            vector_10 = v_punpcklqdq((Vec128) * (pointer_16 - 11), (Vec128)*pointer_16);
                            vector_11 = (Vec128) * (pointer_16 - 22);
                            pointer_16 += 176;
                            value_34 = value_50 == 16;
                            value_50 -= 16LL;
                            *(Vec128 *)vector_12.m256i_i8 = v_punpcklqdq(vector_6, vector_11);
                            *(Vec128 *)&vector_12.m256i_u64[2] = vector_10;
                            vector_4 = v256_psubq(vector_4, v256_pcmpeqq(vector_12, vector_5));
                        } while (!value_34);
                        vector_13 = v256_paddq(v256_paddq(vector_4, vector_3), v256_paddq(vector_2, vector_1));
                        vector_14 = v_paddq(*(Vec128 *)vector_13.m256i_i8, *(Vec128 *)&vector_13.m256i_u64[2]);
                        value_47 = v_paddq(vector_14, v_pshufd(vector_14, 238)).m128i_u64[0];
                        if (value_49 != (value_49 & 0xFFFFFFFFFFFFFFF0LL)) {
                            do {
                            LABEL_151:
                                value_47 += AT(uint64, value_48, 80) == 0;
                                value_48 += 88LL;
                            } while (value_48 != *(uint64 *)&vector_20.m256_f32[6]);
                        }
                    }
                    say(value_46, "models: %zu files of the PC are ready for the PS5, %d left out",
                        0x2E8BA2E8BA2E8BA3LL * ((int64)(*(uint64 *)&vector_20.m256_f32[6] - *(uint64 *)&vector_20.m256_f32[4]) >> 3) -
                            value_47,
                        value_47);
                    accept(value_46, &wide_14, &vector_19);
                    goto LABEL_153;
                }
                while (2) {
                    if ((*(uint8 *)(value_25 - 40) & 1) != 0) {
                        cxx_delete(*(void **)(value_25 - 24));
                        if ((*(uint8 *)(value_25 - 64) & 1) != 0)
                            goto LABEL_92;
                    LABEL_89:
                        if ((*(uint8 *)(value_25 - 88) & 1) != 0)
                        LABEL_93:
                            cxx_delete(*(void **)(value_25 - 72));
                    } else {
                        if ((*(uint8 *)(value_25 - 64) & 1) == 0)
                            goto LABEL_89;
                    LABEL_92:
                        cxx_delete(*(void **)(value_25 - 48));
                        if ((*(uint8 *)(value_25 - 88) & 1) != 0)
                            goto LABEL_93;
                    }
                    value_25 -= 88;
                    if (value_25 == value_27) {
                        value_25 = value_27;
                        goto LABEL_95;
                    }
                    continue;
                }
            }
            accept(value_6, &wide_14, &vector_19);
        LABEL_153:
            *(uint64 *)dest.m256_f32 = &vector_20.m256_f32[4];
            _ZNSt3__16vectorIN7convert4MadeENS_9allocatorIS2_EEE16__destroy_vectorclB8ne1801((void ***)&dest);
            value_51 = *(uint64 *)&vector_19.m256_f32[6];
            if (*(uint64 *)&vector_19.m256_f32[6]) {
                value_52 = *(uint64 *)vector_20.m256_f32;
                pointer_17 = *(void **)&vector_19.m256_f32[6];
                if (*(uint64 *)vector_20.m256_f32 != *(uint64 *)&vector_19.m256_f32[6]) {
                    do {
                        if ((*(uint8 *)(value_52 - 24) & 1) != 0)
                            cxx_delete(*(void **)(value_52 - 8));
                        if ((*(uint8 *)(value_52 - 48) & 1) != 0)
                            cxx_delete(*(void **)(value_52 - 32));
                        value_52 -= 48;
                    } while (value_52 != value_51);
                    pointer_17 = *(void **)&vector_19.m256_f32[6];
                }
                *(uint64 *)vector_20.m256_f32 = value_51;
                cxx_delete(pointer_17);
            }
            value_53 = *(uint64 *)vector_19.m256_f32;
            if (*(uint64 *)vector_19.m256_f32) {
                value_54 = *(uint64 *)&vector_19.m256_f32[2];
                pointer_18 = *(void **)vector_19.m256_f32;
                if (*(uint64 *)&vector_19.m256_f32[2] != *(uint64 *)vector_19.m256_f32) {
                    do {
                        if ((*(uint8 *)(value_54 - 32) & 1) != 0)
                            cxx_delete(*(void **)(value_54 - 16));
                        value_54 -= 32;
                    } while (value_54 != value_53);
                    pointer_18 = *(void **)vector_19.m256_f32;
                }
                *(uint64 *)&vector_19.m256_f32[2] = value_53;
                cxx_delete(pointer_18);
            }
            if ((wide_14 & 1) != 0)
                cxx_delete(pointer_50);
            value_6 = (void *)((char *)value_139 + 168);
            if ((void *)((char *)value_139 + 168) == value_134) {
                value_6 = value_136[0];
                goto LABEL_174;
            }
        }
        value_6 = value_139;
        text_3 = text_1;
        do {
        LABEL_41:
            value_12 = *((uint64 *)text_3 - 1);
            text_3 -= 8;
            *--print_2 = value_12;
        } while (text_3 != text_2);
        goto LABEL_44;
    }
LABEL_419:
    if (pointer_2) {
        pointer_39 = pointer_42;
        pointer_40 = pointer_2;
        if (pointer_42 != pointer_2) {
            do {
                if ((*(uint8 *)(pointer_39 - 5) & 1) != 0)
                    cxx_delete(*(pointer_39 - 3));
                if ((*(uint8 *)(pointer_39 - 8) & 1) != 0)
                    cxx_delete(*(pointer_39 - 6));
                pointer_39 -= 8;
            } while (pointer_39 != pointer_2);
            pointer_40 = pointer_41;
        }
        pointer_42 = pointer_2;
        cxx_delete(pointer_40);
    }
    return value_3;
}
#endif

int64 prepare_folder(void *pointer_1, int64 text) {
    int64 value_1;
    uint8 *pointer_2;

    if ((int)pointer_1 < 0)
        return 0;
    pointer_2 = block_7c7400;
    if (((uint8 *)*(&block_7c7400 + 1) - (uint8 *)block_7c7400) >> 5 <= (uint64)(uint32)pointer_1)
        return 0;
    value_1 = 32LL * (uint32)pointer_1;
    *(uint32 *)text = *((uint8 *)block_7c7400 + value_1 + 24);
    if ((pointer_2[value_1] & 1) != 0)
        return *(uint64 *)&pointer_2[value_1 + 16];
    else
        return (int64)&pointer_2[value_1 + 1];
}

int64 prepare_refused(const char *src) {
    uint64 value_1, value_2, value_3, value_5, value_6, value_7;
    uint32 value_4;
    BOOL value_8;
    char *text_1;
    char *text_2;
    uint64 buffer_1[2];
    void *pointer_1;
    uint64 dest[2];
    void *ptr;

    value_1 = strlen(src);
    if (value_1 >= 0xFFFFFFFFFFFFFFF8LL)
        _ZNKSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE20__throw_length();
    value_2 = value_1;
    if (value_1 >= 0x17) {
        value_3 = 26;
        if ((value_1 | 7) != 0x17)
            value_3 = (value_1 | 7) + 1;
        ptr = (void *)cxx_new(value_3);
        text_1 = (char *)ptr;
        dest[0] = value_3 | 1;
        dest[1] = value_2;
        goto LABEL_8;
    }
    text_1 = (char *)dest + 1;
    LOW8(dest[0]) = 2 * value_1;
    if (value_1)
    LABEL_8:
        memcpy(text_1, src, value_2);
    text_1[value_2] = 0;
    value_4 = 1;
    if (!_ZNKSt3__16__treeINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS_4(&long_7c7418, dest)) {
        value_5 = strlen(src);
        if (value_5 >= 0xFFFFFFFFFFFFFFF8LL)
            _ZNKSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE20__throw_length();
        value_6 = value_5;
        if (value_5 >= 0x17) {
            value_7 = 26;
            if ((value_5 | 7) != 0x17)
                value_7 = (value_5 | 7) + 1;
            pointer_1 = (void *)cxx_new(value_7);
            text_2 = (char *)pointer_1;
            buffer_1[0] = value_7 | 1;
            buffer_1[1] = value_6;
        } else {
            text_2 = (char *)buffer_1 + 1;
            LOW8(buffer_1[0]) = 2 * value_5;
            if (!value_5) {
            LABEL_21:
                text_2[value_6] = 0;
                value_8 = _ZNKSt3__16__treeINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS_4(&long_7c7430, buffer_1) != 0;
                if ((buffer_1[0] & 1) != 0)
                    cxx_delete(pointer_1);
                value_4 = 2 * value_8;
                if ((dest[0] & 1) != 0)
                    goto LABEL_11;
                return value_4;
            }
        }
        memcpy(text_2, src, value_6);
        goto LABEL_21;
    }
    if ((dest[0] & 1) != 0)
    LABEL_11:
        cxx_delete(ptr);
    return value_4;
}

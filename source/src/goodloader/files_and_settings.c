// ============================================================================
//  Files And Settings
//  Reads and writes files, folders and the settings.
//
//  In this file:
//    Files And Settings                           13
// ============================================================================

#include "functions.h"

// ============================================================================
//  Files And Settings
// ============================================================================

int make_folders(const char *text_1) {
    char s;
    char *text_2;
    char *text_3;
    char buffer_1[287];

    snprintf(&s, 0x100u, "%s", text_1);
    text_2 = strchr(buffer_1, 47);
    if (text_2) {
        text_3 = text_2;
        do {
            *text_3 = 0;
            mkdir(&s, 0x1FFu);
            *text_3 = 47;
            text_3 = strchr(text_3 + 1, 47);
        } while (text_3);
    }
    return mkdir(&s, 0x1FFu);
}

int64 cfg_same(char *s1, char *s2) {
    uint64 value_1, value_2, value_3, value_4;
    int64 result;

    value_1 = strlen(s1);
    value_2 = value_1;
    if (value_1 < 5) {
        if (!value_1)
            return 0;
    } else if (!strcasecmp(&s1[value_1 - 4], ".asi") || !strcasecmp(&s1[value_2 - 4], ".dll")) {
        value_2 -= 4LL;
    }
    value_3 = strlen(s2);
    value_4 = value_3;
    if (value_3 >= 5 && (!strcasecmp(&s2[value_3 - 4], ".asi") || !strcasecmp(&s2[value_4 - 4], ".dll")))
        value_4 -= 4LL;
    result = 0;
    if (value_2 == value_4)
        return strncasecmp(s1, s2, value_2) == 0;
    return result;
}

int64 cfg_line(int64 *pointer_1, uint64 arg_1, int64 arg_2) {
    uint64 value_1, value_6, value_7, value_9, value_10, value_11, value_12, value_13, value_15, value_16, value_17;
    uint32 value_2, value_5;
    int64 value_3, value_4, value_14;
    bool value_8;
    uint8 *pointer_2;
    uint8 *pointer_3;
    uint8 *pointer_4;
    uint8 *i;
    uint8 *pointer_5;
    uint8 *pointer_6;
    uint8 *pointer_7;
    char *text_1;
    uint8 *pointer_8;
    uint8 *pointer_9;
    uint8 *pointer_10;
    void *pointer_11;
    uint8 *pointer_12;
    void *pointer_13;
    uint8 *pointer_14;

    value_1 = pointer_1[1];
    value_2 = 0;
    if (value_1 <= arg_1)
        return value_2;
    value_3 = *pointer_1;
    pointer_2 = (uint8 *)(*pointer_1 + arg_1);
    pointer_3 = (uint8 *)memchr(pointer_2, 10, *pointer_1 + value_1 - (uint64)pointer_2);
    value_4 = (int64)&pointer_3[-value_3 + 1];
    if (!pointer_3) {
        pointer_3 = (uint8 *)(value_3 + value_1);
        value_4 = value_1;
    }
    *(uint64 *)arg_2 = arg_1;
    AT(uint64, arg_2, 8) = value_4;
    AT(uint128, arg_2, 240) = 0u;
    AT(uint128, arg_2, 256) = 0u;
    AT(uint128, arg_2, 16) = 0u;
    AT(uint128, arg_2, 32) = 0u;
    AT(uint128, arg_2, 48) = 0u;
    AT(uint128, arg_2, 64) = 0u;
    AT(uint128, arg_2, 80) = 0u;
    AT(uint128, arg_2, 96) = 0u;
    AT(uint128, arg_2, 112) = 0u;
    AT(uint128, arg_2, 128) = 0u;
    AT(uint128, arg_2, 144) = 0u;
    AT(uint128, arg_2, 160) = 0u;
    AT(uint128, arg_2, 176) = 0u;
    AT(uint128, arg_2, 192) = 0u;
    AT(uint128, arg_2, 208) = 0u;
    AT(uint128, arg_2, 224) = 0u;
    AT(uint128, arg_2, 264) = 0u;
    AT(uint128, arg_2, 280) = 0u;
    if (!arg_1 && (uint64)pointer_1[1] >= 3)
        pointer_2 += 3 * ((*(uint16 *)pointer_2 ^ 0xBBEF | pointer_2[2] ^ 0xBF) == 0);
    pointer_4 = pointer_2;
    value_2 = 1;
    if (pointer_2 >= pointer_3)
        return value_2;
    for (i = pointer_2;; ++i) {
        value_5 = *pointer_4;
        if (value_5 > 0x1F)
            break;
        if (value_5 != 9)
            goto LABEL_15;
    LABEL_10:
        ++pointer_4;
        if (pointer_3 == ++pointer_2)
            return value_2;
    }
    if (value_5 == 32)
        goto LABEL_10;
    if (value_5 == 35 || value_5 == 59)
        return value_2;
LABEL_15:
    pointer_14 = pointer_3;
    pointer_5 = (uint8 *)memchr(pointer_4, 61, pointer_3 - i);
    if (pointer_5) {
        pointer_6 = pointer_5;
        pointer_7 = pointer_5;
        text_1 = (char *)memchr(pointer_5, 35, pointer_14 - pointer_5);
        if (pointer_4 < pointer_6) {
            pointer_8 = &pointer_4[pointer_6 - i];
            while (*pointer_4 <= 0x20u) {
                if (++pointer_4 == pointer_6) {
                    pointer_4 = pointer_8;
                    break;
                }
            }
        }
        value_6 = pointer_6 - pointer_4;
        do {
            value_7 = value_6;
            if (pointer_7 <= pointer_4)
                break;
            value_8 = *--pointer_7 < 0x21u;
            --value_6;
        } while (value_8);
        value_9 = 95;
        if (value_7 < 0x5F)
            value_9 = value_7;
        memcpy((void *)(arg_2 + 16), pointer_4, value_9);
        pointer_9 = pointer_6 + 1;
        pointer_10 = (uint8 *)text_1;
        if (!text_1)
            pointer_10 = pointer_14;
        *(uint8 *)(arg_2 + value_9 + 16) = 0;
        if (pointer_9 < pointer_10) {
            while (*pointer_9 <= 0x20u) {
                if (++pointer_9 == pointer_10) {
                    pointer_9 = pointer_10;
                    break;
                }
            }
        }
        pointer_11 = (void *)(arg_2 + 112);
        value_10 = pointer_10 - pointer_9;
        do {
            value_11 = value_10;
            if (pointer_10 <= pointer_9)
                break;
            value_8 = *--pointer_10 < 0x21u;
            --value_10;
        } while (value_8);
        value_12 = 23;
        if (value_11 < 0x17)
            value_12 = value_11;
        memcpy(pointer_11, pointer_9, value_12);
        *((uint8 *)pointer_11 + value_12) = 0;
        if (text_1) {
            value_13 = (uint64)pointer_14;
            pointer_12 = (uint8 *)(text_1 + 1);
            if (pointer_12 >= pointer_14) {
                value_14 = arg_2;
            } else {
                value_14 = arg_2;
                while (*pointer_12 <= 0x20u) {
                    if (++pointer_12 == pointer_14) {
                        pointer_12 = pointer_14;
                        break;
                    }
                }
            }
            pointer_13 = (void *)(value_14 + 136);
            value_15 = pointer_14 - pointer_12;
            do {
                value_16 = value_15;
                if (value_13 <= (uint64)pointer_12)
                    break;
                value_8 = *(uint8 *)--value_13 < 0x21u;
                --value_15;
            } while (value_8);
            value_17 = 159;
            if (value_16 < 0x9F)
                value_17 = value_16;
            memcpy(pointer_13, pointer_12, value_17);
            *((uint8 *)pointer_13 + value_17) = 0;
        }
    }
    return 1;
}

int64 cfg_load(void *pointer_1, int64 text) {
    int value_1;
    uint64 value_2;
    int64 result;
    char *slurp_2;
    void *pointer_2;
    uint64 buf[20];

    buf[15] = 0;
    free(*(void **)pointer_1);
    *((uint64 *)pointer_1 + 2) = 0;
    *(uint128 *)pointer_1 = 0u;
    value_1 = stat((char *)text, buf);
    value_2 = 0;
    slurp_2 = 0;
    if (!value_1) {
        value_2 = 0;
        if ((buf[1] & 0xF000) == 0x8000) {
            slurp_2 = 0;
            if (buf[9] <= 0x40000LL) {
                slurp_2 = slurp((char *)text, &buf[15]);
                value_1 = 0;
                value_2 = buf[15];
            }
        } else {
            slurp_2 = 0;
        }
    }
    *((uint32 *)pointer_1 + 4) = value_1 == 0 && slurp_2 == 0 && buf[9] != 0;
    pointer_2 = calloc(1u, value_2 + 1);
    *(uint64 *)pointer_1 = pointer_2;
    if (slurp_2 && pointer_2) {
        memcpy(pointer_2, slurp_2, value_2);
        *((uint64 *)pointer_1 + 1) = value_2;
    } else if (!pointer_2) {
        *((uint32 *)pointer_1 + 4) = 1;
    }
    free(slurp_2);
    return result;
}

int64 cfg_set(int64 *pointer_1, char *mod, const char *text, const char *text_1) {
    int value_1, cfg_line_2;
    uint64 value_2, value_4, value_5, value_7, value_11, value_13, value_15, value_16, value_17, n;
    int64 value_3, value_9, value_10, value_12, value_14, value_18;
    bool value_6;
    uint32 value_8;
    BOOL cfg_same_2;
    char *text_2;
    char *text_3;
    int64 *pointer_2;
    uint8 *pointer_3;
    int64 *pointer_4;
    uint8 *pointer_5;
    char *text_4;
    char *text_5;
    char s[328];
    char buffer_1[8];
    char s1[280];
    uint8 *pointer_6;
    char *s2;
    int64 *pointer_7;

    if (text_1) {
        text_2 = "   # ";
        if (!*text_1)
            text_2 = (char *)&data_d2228;
    } else {
        text_1 = (char *)&data_d2228;
        text_2 = (char *)&data_d2228;
    }
    s2 = mod;
    value_1 = snprintf(s, 0x140u, "%s = %s%s%s\n", mod, text, text_2, text_1);
    value_2 = value_1;
    LOW32(value_18) = value_1;
    value_3 = pointer_1[1];
    pointer_7 = pointer_1;
    n = value_2;
    value_4 = value_2 + value_3 + 2;
    if ((uint32)cfg_line(pointer_1, 0, buffer_1)) {
        value_5 = n;
        text_3 = s2;
        pointer_2 = pointer_7;
        do {
            value_6 = !cfg_same(s1, text_3);
            value_7 = value_5;
            if (value_6)
                value_7 = 0;
            value_4 += value_7;
        } while ((uint32)cfg_line(pointer_2, value_17, buffer_1));
    }
    value_8 = -1;
    if ((uint32)value_18 < 0x140) {
        pointer_3 = malloc(value_4);
        if (pointer_3) {
            pointer_4 = pointer_7;
            pointer_5 = pointer_3;
            value_9 = 0;
            value_10 = 0;
            if ((uint32)cfg_line(pointer_7, 0, buffer_1)) {
                value_11 = 0;
                value_12 = 0;
                pointer_6 = pointer_5;
                do {
                    value_18 = value_9;
                    cfg_same_2 = cfg_same(s1, s2);
                    text_5 = s;
                    if (!cfg_same_2)
                        text_5 = (char *)(value_11 + *pointer_7);
                    text_4 = &pointer_5[value_12];
                    value_13 = value_17;
                    value_14 = value_12;
                    value_15 = value_17 - value_11;
                    if (cfg_same_2)
                        value_15 = n;
                    memcpy(text_4, text_5, value_15);
                    value_12 = value_15 + value_14;
                    value_9 = cfg_same_2 | (uint32)value_18;
                    cfg_line_2 = cfg_line(pointer_7, value_13, buffer_1);
                    value_11 = value_13;
                    pointer_5 = pointer_6;
                } while (cfg_line_2);
                value_10 = value_12;
                if ((uint32)value_9 || !value_12) {
                    pointer_4 = pointer_7;
                    if ((uint32)value_9) {
                    LABEL_26:
                        pointer_5[value_10] = 0;
                        free((void *)*pointer_4);
                        value_8 = 0;
                        *pointer_4 = (int64)pointer_5;
                        pointer_4[1] = value_10;
                        return value_8;
                    }
                } else {
                    pointer_4 = pointer_7;
                    if (pointer_6[value_12 - 1] != 10) {
                        pointer_6[value_12] = 10;
                        value_10 = value_12 + 1;
                    }
                }
            }
            value_16 = n;
            memcpy(&pointer_5[value_10], s, n);
            value_10 += value_16;
            goto LABEL_26;
        }
    }
    return value_8;
}

char *slurp(const char *text_1, uint64 *pointer_1) {
    int value_2, value_3;
    uint64 value_4, value_5, value_6;
    int64 value_7;
    char *value_1;
    char *text_2;

    value_1 = 0;
    value_2 = open(text_1, 0);
    if (value_2 >= 0) {
        value_3 = value_2;
        value_4 = lseek(value_2, 0, 2);
        lseek(value_3, 0, 0);
        text_2 = (char *)malloc(value_4);
        if (text_2) {
            value_1 = text_2;
            value_5 = 0;
            do {
                value_6 = value_5;
                if (value_4 <= value_5)
                    break;
                value_7 = read(value_3, &value_1[value_5], value_4 - value_5);
                value_5 = value_7 + value_6;
            } while (value_7 > 0);
            close(value_3);
            if (value_4 == value_6) {
                *pointer_1 = value_4;
                return value_1;
            }
            free(value_1);
        } else {
            close(value_3);
        }
        return 0;
    }
    return value_1;
}

int64 replace_file(const char *text, const void *pointer_1, uint64 arg_1) {
    int value_1, value_2, value_3, value_4;
    char s[560];

    snprintf(s, 0x208u, "%s.new", text);
    value_1 = open(s, 1537, 438);
    if (value_1 < 0) {
        value_4 = *__error();
    } else {
        value_2 = value_1;
        if (write(value_1, pointer_1, arg_1) == arg_1) {
            value_3 = fsync(value_2);
            close(value_2);
            if (!value_3 && !rename(s, text))
                return 0;
        } else {
            close(value_2);
        }
        value_4 = *__error();
        unlink(s);
    }
    *__error() = value_4;
    return 0xFFFFFFFFLL;
}

void *folder_names(const char *text_1, uint32 *pointer_1) {
    int64 value_1;
    int value_3;
    uint32 *pointer_2;
    void *pointer_3;
    void *pointer_4;
    void *value_2;
    char *text_2;
    void *pointer_5;
    char *text_3;
    char *text_4;

    pointer_2 = pointer_1;
    pointer_3 = opendir(text_1);
    if (pointer_3) {
        pointer_4 = pointer_3;
        value_1 = 0;
        value_2 = 0;
        value_3 = 0;
        while (1) {
            text_2 = (char *)readdir(pointer_4);
            if (!text_2)
                break;
            if (text_2[8] != 46) {
                if (value_1 == value_3) {
                    text_4 = text_2;
                    pointer_5 = realloc(value_2, 16LL * value_3 + 256);
                    if (!pointer_5)
                        break;
                    value_2 = pointer_5;
                    text_2 = text_4;
                    value_3 = 2 * value_3 + 32;
                }
                text_3 = strdup(text_2 + 8);
                *((uint64 *)value_2 + value_1) = text_3;
                if (!text_3)
                    break;
                ++value_1;
            }
        }
        closedir(pointer_4);
        if ((uint32)value_1)
            qsort(value_2, (int)value_1, 8u, by_name);
        else
            LOW32(value_1) = 0;
        pointer_2 = pointer_1;
    } else {
        value_2 = 0;
        LOW32(value_1) = 0;
    }
    *pointer_2 = value_1;
    return value_2;
}

int64 file_says(char *file, char *s) {
    uint64 value_1, value_6;
    uint32 value_2;
    int value_3, value_4, value_7, fd;
    int64 value_5;
    char *text_1;
    void *pointer_1;
    char *text_2;
    char *text_3;

    value_1 = strlen(s);
    value_2 = 0;
    value_3 = open(file, 0);
    if (value_3 >= 0) {
        value_4 = value_3;
        value_5 = read(value_3, &data_6a2a60, 0x10000u);
        if (value_5 <= 0) {
        LABEL_13:
            value_2 = 0;
        } else {
            value_6 = 0;
            fd = value_4;
            while (1) {
                value_6 += value_5;
                text_1 = (char *)&data_6a2a60 + value_6;
                if (value_6 >= value_1)
                    break;
            LABEL_5:
                memmove(&data_6a2a60, &text_1[-value_6], value_6);
                value_5 = read(value_4, (char *)&data_6a2a60 + value_6, 0x10000 - value_6);
                if (value_5 <= 0)
                    goto LABEL_13;
            }
            pointer_1 = &data_6a2a60;
            value_7 = *s;
            while (1) {
                text_2 = (char *)memchr(pointer_1, value_7, value_6 - value_1 + 1);
                if (!text_2) {
                LABEL_4:
                    value_6 = value_1 - 1;
                    value_4 = fd;
                    goto LABEL_5;
                }
                text_3 = text_2;
                if (!memcmp(text_2, s, value_1))
                    break;
                pointer_1 = text_3 + 1;
                value_6 = (uint8 *)(text_1) - (uint8 *)((uint8 *)pointer_1);
                if ((uint8 *)(text_1) - (uint8 *)((uint8 *)pointer_1) < value_1)
                    goto LABEL_4;
            }
            memmove(&data_6a2a60, &text_1[-value_1 + 1], value_1 - 1);
            value_4 = fd;
            value_2 = 1;
        }
        close(value_4);
    }
    return value_2;
}

char *read_whole(const char *text_1, uint64 *pointer_1) {
    int value_1, value_2;
    bool value_3;
    uint64 value_4, value_6;
    int64 value_7;
    uint64 *pointer_2;
    char *text_2;
    char *value_5;
    uint64 buf[21];

    pointer_2 = pointer_1;
    value_1 = open(text_1, 0);
    value_2 = value_1;
    if (value_1 < 0 || fstat(value_1, buf) || (int64)buf[9] <= 0 || (int64)buf[9] >= 201326593) {
        value_3 = 0;
        value_5 = 0;
    LABEL_13:
        value_6 = 0;
        if (value_2 < 0)
            goto LABEL_16;
    LABEL_14:
        close(value_2);
        if (!value_3)
            goto LABEL_19;
        goto LABEL_17;
    }
    text_2 = (char *)malloc(buf[9]);
    value_3 = text_2 != 0;
    if (!text_2) {
        value_6 = 0;
        value_5 = 0;
        value_3 = 0;
        goto LABEL_14;
    }
    value_4 = buf[9];
    value_5 = text_2;
    if (!buf[9])
        goto LABEL_13;
    buf[15] = (uint64)pointer_1;
    value_6 = 0;
    do {
        value_7 = read(value_2, &value_5[value_6], value_4 - value_6);
        if (value_7 <= 0)
            break;
        value_4 = buf[9];
        value_6 += value_7;
    } while (value_6 < buf[9]);
    pointer_2 = (uint64 *)buf[15];
    if (value_2 >= 0)
        goto LABEL_14;
LABEL_16:
    if (!value_3) {
    LABEL_19:
        free(value_5);
        return 0;
    }
LABEL_17:
    if (value_6 != buf[9])
        goto LABEL_19;
    *pointer_2 = value_6;
    return value_5;
}

int64 saved_path(const char *text_1, char *text) {
    uint32 value_1;
    char value_2, value_3, value_8, value_10;
    uint64 value_4, value_5, value_6;
    int64 value_7;
    int16 value_9;
    char *text_2;
    char *text_3;
    char *text_4;
    char *text_5;
    char *text_6;
    char buffer_1[288];
    char s[96];
    char *text_7;

    text_2 = s;
    value_1 = 0;
    snprintf(s, 0x60u, "%s", text_1);
    value_2 = s[0];
    if (s[0]) {
        text_7 = text;
        value_3 = s[0];
        do {
            value_5 = strcspn(text_2, "/\\");
            if (value_3 == 46 && value_5 == 2 && text_2[1] == 46)
                return 0;
            value_4 = value_5 - ((text_2[value_5] == 0) - 1LL);
            value_3 = text_2[value_4];
            text_2 += value_4;
        } while (value_3);
        value_6 = strlen(s);
        text_3 = text_7;
        value_1 = 0;
        if (value_6 < 4 || (text_6 = &buffer_1[value_6 + 284], strcasecmp(&buffer_1[value_6 + 284], ".tmp")) &&
                               strcasecmp(text_6, ".asi") && strcasecmp(text_6, ".dll")) {
            text_4 = buffer_1;
            value_7 = 0;
            while (value_2 != 37) {
                value_10 = value_2;
                text_5 = "%2B";
                if (value_2 == 43)
                    goto LABEL_11;
                if (!value_2) {
                    *text_4 = 0;
                    return snprintf(text_3, 0x200u, "/data/leonida/mods/thirdparty/.goodloader/saves/%s", buffer_1) < 512;
                }
                if (!value_7) {
                    text_5 = "%2E";
                    if (value_2 == 46)
                        goto LABEL_11;
                }
                if (value_2 == 47)
                    value_10 = 43;
                *text_4++ = value_10;
            LABEL_12:
                value_2 = s[++value_7];
            }
            text_5 = "%25";
        LABEL_11:
            value_8 = text_5[2];
            value_9 = *(uint16 *)text_5;
            text_4[2] = value_8;
            *(uint16 *)text_4 = value_9;
            text_4 += 3;
            goto LABEL_12;
        }
    }
    return value_1;
}

int64 home_of(char *s, char *text_1) {
    int64 value_1, value_2, value_3, value_5, value_11, value_12;
    uint64 value_4, value_6, value_7, value_8, value_13, value_14, value_15, value_16, value_17, value_19, value_20, n;
    int value_9, strcasecmp_2, value_18, current_g_homes_1;
    bool value_10;
    char *text_2;
    char *current_g_homes_0;
    char *text_3;
    char *text_4;
    char *current_g_homes_2;
    char *text_5;
    char *current_g_homes_3;
    char *text_6;
    char *text_7;
    char *text_8;
    char *text_9;
    char *text_10;
    char *text_11;
    char *text_12;
    char *text_13;
    char *text_14;
    char *text_15;
    char *text_16;
    char *current_g_homes_4;
    char *na;

    text_2 = s;
    current_g_homes_1 = g_homes_1;
    if (g_homes_1 > 0) {
        current_g_homes_0 = (char *)g_homes_0;
        value_1 = 0;
        value_2 = 16LL * (uint32)g_homes_1;
        do {
            if (!strcasecmp(*(char **)&current_g_homes_0[value_1], s))
                return snprintf(text_1, 0x200u, "%s", *(char **)&current_g_homes_0[value_1 + 8]) < 512;
            value_1 += 16;
        } while (value_2 != value_1);
    }
    if (!strncasecmp(s, "mods/scripts/", 0xDu)) {
        text_3 = s + 12;
    } else {
        text_3 = strchr(s, 47);
        if (!text_3)
            return 0;
    }
    text_4 = strrchr(s, 47);
    if (text_4 <= text_3) {
    LABEL_26:
        if (current_g_homes_1 > 0) {
            value_11 = 8;
            value_12 = 0;
            text_13 = text_3 + 1;
            value_13 = text_3 + 1 - text_2;
            value_20 = value_13;
            text_15 = text_3 + 1;
            na = (char *)g_homes_0;
            while (1) {
                text_9 = *(char **)&na[value_11 - 8];
                if ((uint32)is_mod_file(text_9)) {
                    if (!strncasecmp(text_9, s, value_13)) {
                        text_10 = &text_9[value_13];
                        value_14 = strlen(&text_9[value_13]);
                        value_15 = value_14 - 4;
                        if (value_14 != 4 && !strncasecmp(text_10, text_13, value_14 - 4) && (text_13[value_15] & 0xFE) == 0x2E) {
                            value_16 = strlen(text_9) - value_20;
                            text_11 = *(char **)&na[value_11];
                            value_17 = strlen(text_11);
                            if (value_17 > value_16) {
                                value_18 = value_17;
                                if (!strcasecmp(&text_11[value_17 - value_16], text_10)) {
                                    if (snprintf(text_1, 0x200u, "%.*s%s", value_18 - value_16, text_11, text_15) < 512)
                                        return 1;
                                    na = (char *)g_homes_0;
                                    current_g_homes_1 = g_homes_1;
                                }
                            }
                        }
                    }
                }
                value_13 = value_20;
                ++value_12;
                value_11 += 16;
                if (value_12 >= current_g_homes_1)
                    return 0;
            }
        }
        return 0;
    }
    text_12 = text_3;
LABEL_12:
    text_14 = text_4;
    if (current_g_homes_1 <= 0) {
    LABEL_22:
        text_2 = s;
        text_3 = text_12;
        text_7 = text_14 - 1;
        while (text_7 > text_12) {
            value_10 = *text_7 == 47;
            text_8 = --text_7;
            if (value_10) {
                text_4 = text_8 + 1;
                goto LABEL_12;
            }
        }
        goto LABEL_26;
    }
    current_g_homes_2 = (char *)g_homes_0;
    value_3 = 8;
    value_4 = text_4 - text_2 + 1;
    value_5 = 0;
    n = value_4;
    text_16 = text_4 + 1;
    while (1) {
        text_5 = *(char **)&current_g_homes_2[value_3 - 8];
        value_6 = value_4;
        current_g_homes_3 = current_g_homes_2;
        if (strncasecmp(text_5, s, value_4)) {
            current_g_homes_2 = current_g_homes_3;
            goto LABEL_15;
        }
        current_g_homes_4 = current_g_homes_3;
        text_6 = *(char **)&current_g_homes_3[value_3];
        value_7 = strlen(text_5) - value_6;
        value_8 = strlen(text_6);
        value_19 = value_7;
        if (value_8 <= value_7) {
            current_g_homes_2 = current_g_homes_4;
            goto LABEL_15;
        }
        value_9 = value_8;
        strcasecmp_2 = strcasecmp(&text_6[value_8 - value_19], &text_5[n]);
        current_g_homes_2 = current_g_homes_4;
        if (!strcasecmp_2)
            break;
    LABEL_15:
        value_4 = n;
        ++value_5;
        value_3 += 16;
        if (value_5 >= current_g_homes_1)
            goto LABEL_22;
    }
    if (snprintf(text_1, 0x200u, "%.*s%s", value_9 - value_19, text_6, text_16) >= 512) {
        current_g_homes_2 = (char *)g_homes_0;
        current_g_homes_1 = g_homes_1;
        goto LABEL_15;
    }
    return 1;
}

int64 read_mode(void) {
    uint32 value_1;
    int value_2, value_3, value_9;
    int64 value_4, value_5, value_6, value_8;
    uint64 value_7;
    uint128 buf[3];

    value_1 = 0;
    buf[0] = 0u;
    value_2 = open("/data/leonida/mods/thirdparty/.goodloader/mode.txt", 0);
    if (value_2 >= 0) {
        value_3 = value_2;
        value_4 = read(value_2, buf, 0xFu);
        close(value_3);
        value_1 = -1;
        if (value_4 > 0) {
            value_5 = 0;
            value_6 = 0x100002401LL;
            while (1) {
                value_7 = *((uint8 *)buf + value_5);
                if (value_7 <= 0x20) {
                    if (_bittest64(&value_6, value_7))
                        break;
                }
                ++value_5;
            }
            switch (value_5) {
            case 3LL:
                if (!(LOW16(buf[0]) ^ 0x657A | BYTE2(buf[0]) ^ 0x6E)) {
                    value_8 = 4;
                    goto LABEL_29;
                }
                if (!(LOW16(buf[0]) ^ 0x6172 | BYTE2(buf[0]) ^ 0x77)) {
                    value_8 = 7;
                    goto LABEL_29;
                }
                if (!(LOW16(buf[0]) ^ 0x7361 | BYTE2(buf[0]) ^ 0x6D)) {
                    value_8 = 8;
                    goto LABEL_29;
                }
                break;
            case 4LL:
                if (LOW32(buf[0]) == 1819047270) {
                    value_8 = 0;
                    goto LABEL_29;
                }
                value_8 = 2;
                if (LOW32(buf[0]) == 1801677172)
                    goto LABEL_29;
                value_8 = 6;
                if (LOW32(buf[0]) == 1953066601)
                    goto LABEL_29;
                value_8 = 9;
                if (LOW32(buf[0]) == 1802465132)
                    goto LABEL_29;
                value_8 = 11;
                if (LOW32(buf[0]) == 1701080931)
                    goto LABEL_29;
                break;
            case 5LL:
                if (!(LOW32(buf[0]) ^ 0x756E6973 | BYTE4(buf[0]) ^ 0x69)) {
                    value_8 = 3;
                    goto LABEL_29;
                }
                if (!(LOW32(buf[0]) ^ 0x69636176 | BYTE4(buf[0]) ^ 0x6F)) {
                    value_8 = 5;
                    goto LABEL_29;
                }
                break;
            case 6LL:
                if (!(LOW32(buf[0]) ^ 0x6F626F6E | WORD2(buf[0]) ^ 0x7964)) {
                    value_8 = 1;
                    goto LABEL_29;
                }
                break;
            case 7LL:
                if (!(LOW32(buf[0]) ^ 0x65736572 | *(uint32 *)((char *)buf + 3) ^ 0x65767265)) {
                    value_8 = 10;
                LABEL_29:
                    value_1 = *(uint32 *)&vp_mode_from_text_kModes[12 * value_8 + 8];
                }
                break;
            default:
                break;
            }
        }
        if (value_1 != read_mode_told) {
            value_9 = strcspn((char *)buf, "\r\n");
            read_mode_told = value_1;
            say("mode '%.*s' -> %d\n", value_9, (char *)buf, value_1);
        }
    }
    return value_1;
}

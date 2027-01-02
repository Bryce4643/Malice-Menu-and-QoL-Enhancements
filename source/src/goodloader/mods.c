// ============================================================================
//  Mods
//  Finds the mods, knows their names, switches them on and off.
//
//  In this file:
//    Mods                                         34
// ============================================================================

#include "functions.h"

// ============================================================================
//  Mods
// ============================================================================

int64 list_mods(void) {
    int mod_roots_2, value_1, value_3, suspected_2, value_4, suspected_3;
    int64 value_2, value_5, result;
    char *text_1;
    char *text_2;
    uint64 buffer_1[24];

    g_code_count = 0;
    int_6a0748 = 0;
    switches_read();
    mod_roots_2 = mod_roots(buffer_1);
    tell_needs(buffer_1, mod_roots_2);
    value_1 = int_6a0748;
    if (int_6a0748 > 0) {
        text_1 = s1;
        value_2 = 0;
        do {
            value_3 = *((uint32 *)text_1 + 74);
            if (value_3 != 1 && value_3 != 4 && !*((uint32 *)text_1 + 76) && text_1[200]) {
                *((uint32 *)text_1 + 76) = 1;
                mod_set(text_1 - 352, 3, "%s lies one folder too deep: move it and its folder out of here, up into asi or dll",
                        text_1 + 200);
                say_for(text_1 - 352, "%s", text_1);
                value_1 = int_6a0748;
            }
            ++value_2;
            text_1 += 664;
        } while (value_2 < value_1);
    }
    switches_complete();
    suspected_2 = suspected("/nobody");
    value_4 = int_6a0748;
    if (int_6a0748 > 0) {
        suspected_3 = suspected_2;
        text_2 = s1;
        value_5 = 0;
        do {
            if (!*((uint32 *)text_2 + 74) && *((uint32 *)text_2 + 76)) {
                if (suspected_3 >= 2) {
                    mod_set(text_2 - 352, 0, "%s",
                            "waits: the game closed twice within a minute and nothing names a mod. Back at the next start after a minute "
                            "of play without mods");
                    value_4 = int_6a0748;
                } else if (!strcmp(text_2, "waits: the game closed twice within a minute and nothing names a mod. Back at the next start "
                                           "after a minute of play without mods")) {
                    *text_2 = 0;
                }
            }
            ++value_5;
            text_2 += 664;
        } while (value_5 < value_4);
    }
    state_write();
    return result;
}

int64 mod_is_off(void *src) {
    int value_1;
    uint8 dest[296];
    uint64 srca[37];
    char s2[144];

    mod_name(s2, src);
    value_1 = 0;
    if (!(uint32)cfg_line((int64 *)&buf, 0, srca))
        return 0;
    do {
        if ((uint32)cfg_same((char *)&srca[2], s2)) {
            memcpy(dest, srca, sizeof(dest));
            value_1 = 1;
        }
    } while ((uint32)cfg_line((int64 *)&buf, srca[1], srca));
    return value_1 && (uint32)switch_from(&dest[112]) - 1 < 2;
}

uint64 mod_name(char *dest, const char *src) {
    uint64 value_1, value_3, value_4, value_6, result;
    int64 value_2;
    bool value_5;
    int value_7;
    char *text_1;
    char *text_2;
    char *text_3;

    text_1 = src;
    value_1 = strlen(src);
    value_2 = value_1;
    if (value_1 >= 5 && (!strcasecmp(&src[value_1 - 4], ".asi") || !strcasecmp(&src[value_2 - 4], ".dll")))
        value_2 -= 4;
    text_2 = &src[value_2];
    if (value_2 > 0) {
        while (*text_1 <= 0x20u) {
            ++text_1;
            if (!--value_2) {
                text_1 = text_2;
                break;
            }
        }
    }
    value_3 = text_2 - text_1;
    do {
        value_4 = value_3;
        if (text_2 <= text_1)
            break;
        value_5 = *--text_2 < 0x21u;
        --value_3;
    } while (value_5);
    value_6 = 95;
    if (value_4 < 0x5F)
        value_6 = value_4;
    result = (uint64)memcpy(dest, text_1, value_6);
    dest[value_6] = 0;
    value_7 = *dest;
    if (*dest) {
        if ((uint8)value_7 < 0x20u || memchr("=|/\\", value_7, 5u) ||
            (uint8)value_7 <= 0x3Fu && ((1LL << value_7) & 0x800000800000001LL) != 0)
            *dest = 95;
        result = (uint8)dest[1];
        if ((uint8)result) {
            text_3 = dest + 2;
            do {
                if ((uint8)result < 0x20u || memchr("=|/\\", (char)result, 5u))
                    *(text_3 - 1) = 95;
                result = (uint8)*text_3++;
            } while ((uint8)result);
        }
    }
    return result;
}

int64 switch_from(uint8 *pointer_1) {
    int strcasecmp_2, value_1;
    int64 result;

    if (!strcasecmp(pointer_1, "on")) {
        value_1 = 0;
    } else if (!strcasecmp(pointer_1, "off")) {
        value_1 = 1;
    } else if (!strcasecmp(pointer_1, "crashed")) {
        value_1 = 2;
    } else if (!strcasecmp(pointer_1, "1")) {
        value_1 = 3;
    } else if (!strcasecmp(pointer_1, "0")) {
        value_1 = 4;
    } else if (!strcasecmp(pointer_1, "true")) {
        value_1 = 5;
    } else if (!strcasecmp(pointer_1, "false")) {
        value_1 = 6;
    } else if (!strcasecmp(pointer_1, "yes")) {
        value_1 = 7;
    } else {
        strcasecmp_2 = strcasecmp(pointer_1, "no");
        result = 3;
        if (strcasecmp_2)
            return result;
        value_1 = 8;
    }
    return *(uint32 *)((char *)&switch_from_kWords + (uint32)(16 * value_1) + 8);
}

int tell_needs(int64 arg_1, int mod_roots_2) {
    int64 i, value_1, value_2, value_3, value_5, value_6, value_7, value_8, whole, value_14, value_17, value_23, value_26, value_29;
    int64 value_34, value_37, value_38, value_40, value_41, value_42, value_46, value_48, value_49;
    int value_4, need_machine_2, strcasecmp_2, is_mod_file_2, strcasecmp_3, file_says_2, value_35, file_says_3, result, need_machine_3,
        value_54, value_55;
    uint64 value_9, value_10, value_12, value_16, value_20, value_24, value_28, value_30, value_31, value_32, value_33, value_39, value_43,
        value_44;
    uint64 value_45, value_47, value_51, value_52;
    uint32 value_11, value_21, value_22, value_36, value_50, value_53;
    int16 value_13, value_15, value_25, value_27;
    bool value_18, value_19, value_56;
    float amount_1;
    Vec256 vector_1, vector_2, vector_3;
    int128 wide_1;
    char *text_1;
    uint32 *whole_2;
    void *pointer_1;
    char *text_2;
    char *text_3;
    char *text_4;
    char *text_5;
    char **pointer_2;
    uint32 s[193];
    char *text_6;
    uint32 *whole_3;
    char *s2;
    char *s1;

    text_1 = (char *)s;
    wide_1 = 0u;
    memset(&vector_3, 0, sizeof(vector_3));
    memset(&vector_2, 0, sizeof(vector_2));
    memset(&vector_1, 0, sizeof(vector_1));
    memset(s, 0, sizeof(s));
    if (mod_roots_2 <= 0) {
        g_needing = (int64)&vector_1;
        goto LABEL_68;
    }
    for (i = 0; i != mod_roots_2; ((void (*)())mods_add_in)(&vector_1, *(uint64 *)(arg_1 + 8 * i++), &data_d2228, 0.0))
        ;
    text_1 = (char *)s;
    g_needing = (int64)&vector_1;
    value_51 = 0;
    if (LOW_INT32(vector_1.m256_f32[2]) > 0) {
        value_1 = *(uint64 *)vector_1.m256_f32;
        value_2 = 88LL * LOW32(vector_1.m256_f32[2]);
        value_3 = 0;
        value_4 = 0;
        do {
            need_machine_2 = need_machine(*(char **)(value_1 + value_3));
            value_3 += 88;
            value_4 |= need_machine_2 >= 0;
        } while (value_2 != value_3);
        value_5 = 0;
        value_55 = 0;
        value_53 = 0;
        value_54 = 0;
        value_49 = 0;
        value_48 = 0;
        while (1) {
            value_6 = *(uint64 *)vector_1.m256_f32;
            value_7 = 88 * value_5;
            if (!(uint32)is_mod_file(*(char **)(*(uint64 *)vector_1.m256_f32 + 88 * value_5)))
                goto LABEL_65;
            value_8 = *(uint64 *)(value_6 + value_7 + 8);
            value_47 = 0;
            value_42 = value_8;
            whole = read_whole(value_8, &value_47);
            whole_2 = (uint32 *)whole;
            if (whole) {
                value_9 = value_47;
                if (value_47 >= 0x40 && *(uint16 *)whole == 23117) {
                    value_10 = AT(uint32, whole, 60);
                    if (value_47 >= value_10 && value_47 - value_10 >= 0x54 && AT(uint32, whole, value_10) == 17744 &&
                        (uint32)(*(uint32 *)(whole + value_10 + 80) + 4096) >= 0x1001 && value_10 + 148 <= value_47) {
                        value_11 = *(uint32 *)(whole + value_10 + 144);
                        value_12 = value_47;
                        if (value_11) {
                            value_13 = *(uint16 *)((char *)whole_2 + value_10 + 6);
                            value_12 = value_47;
                            if (value_13) {
                                value_14 = *(uint16 *)((char *)whole_2 + value_10 + 20);
                                value_12 = value_47;
                                if (value_10 + value_14 + 48 <= value_47) {
                                    value_15 = value_13 - 1;
                                    value_16 = value_10 + value_14 + 88;
                                    while (1) {
                                        value_17 = value_11 - *(uint32 *)((char *)whole_2 + value_16 - 52);
                                        if (value_11 >= *(uint32 *)((char *)whole_2 + value_16 - 52) &&
                                            (uint32)value_17 < *(uint32 *)((char *)whole_2 + value_16 - 48)) {
                                            value_12 = *(uint32 *)((char *)whole_2 + value_16 - 44) + value_17;
                                            if (value_12 < value_47)
                                                break;
                                        }
                                        value_18 = value_15-- == 0;
                                        if (!value_18) {
                                            value_19 = value_16 <= value_47;
                                            value_16 += 40LL;
                                            if (value_19)
                                                continue;
                                        }
                                        value_12 = value_47;
                                        break;
                                    }
                                }
                            }
                        }
                        value_20 = value_12 + 20;
                        if (value_12 + 20 <= value_47) {
                            value_21 = 0;
                            do {
                                value_22 = *(uint32 *)((char *)whole_2 + value_12 + 12);
                                if (!value_22)
                                    break;
                                value_23 = whole_2[15];
                                value_24 = value_20;
                                value_25 = *(uint16 *)((char *)whole_2 + value_23 + 6);
                                if (!value_25)
                                    break;
                                value_26 = *(uint16 *)((char *)whole_2 + value_23 + 20);
                                if (value_23 + value_26 + 48 > value_9)
                                    break;
                                value_27 = value_25 - 1;
                                value_28 = value_23 + value_26 + 88;
                                while (1) {
                                    value_29 = value_22 - *(uint32 *)((char *)whole_2 + value_28 - 52);
                                    if (value_22 >= *(uint32 *)((char *)whole_2 + value_28 - 52) &&
                                        (uint32)value_29 < *(uint32 *)((char *)whole_2 + value_28 - 48)) {
                                        value_30 = *(uint32 *)((char *)whole_2 + value_28 - 44) + value_29;
                                        if (value_9 > value_30)
                                            break;
                                    }
                                    value_18 = value_27-- == 0;
                                    if (!value_18) {
                                        value_19 = value_28 <= value_9;
                                        value_28 += 40LL;
                                        if (value_19)
                                            continue;
                                    }
                                    goto LABEL_12;
                                }
                                whole_3 = whole_2;
                                value_43 = value_9;
                                value_44 = value_24;
                                value_50 = value_21;
                                s1 = (char *)whole_2 + value_30;
                                pointer_1 = memchr((char *)whole_2 + value_30, 0, value_9 - value_30);
                                whole_2 = whole_3;
                                if (!pointer_1)
                                    break;
                                if (*s1) {
                                    value_31 = 0;
                                    while (1) {
                                        value_52 = value_31;
                                        s2 = *(char **)((char *)need_given_kStarts + value_31);
                                        value_32 = strlen(s2);
                                        if (!strncasecmp(s1, s2, value_32))
                                            break;
                                        value_31 = value_52 + 8;
                                        if (value_52 == 144) {
                                            if (strcasecmp(s1, "vicehook.dll")) {
                                                value_33 = -1;
                                                while (value_33 != 46) {
                                                    s2 = (char *)value_33;
                                                    strcasecmp_2 =
                                                        strcasecmp(s1, (char *)&data_dc958 + *((int *)&data_dc958 + value_33 + 2));
                                                    value_33 = (uint64)(s2 + 1);
                                                    if (!strcasecmp_2) {
                                                        if (value_33 < 0x2F)
                                                            goto LABEL_59;
                                                        break;
                                                    }
                                                }
                                                if (LOW_INT32(vector_1.m256_f32[2]) <= 0)
                                                    goto LABEL_58;
                                                text_2 = *(char **)vector_1.m256_f32;
                                                value_45 = LOW32(vector_1.m256_f32[2]);
                                                value_56 = 1;
                                                value_46 = -(int64)LOW32(vector_1.m256_f32[2]);
                                                value_52 = 1;
                                                do {
                                                    text_3 = *(char **)text_2;
                                                    s2 = text_2;
                                                    text_6 = text_3;
                                                    is_mod_file_2 = is_mod_file(text_3);
                                                    text_4 = s2;
                                                    if (is_mod_file_2) {
                                                        text_5 = strrchr(text_6, 47);
                                                        strcasecmp_3 = strcasecmp(text_5 + 1, s1);
                                                        text_4 = s2;
                                                        if (!strcasecmp_3)
                                                            break;
                                                    }
                                                    value_34 = value_46 + value_52 + 1;
                                                    value_56 = value_52 < value_45;
                                                    text_2 = text_4 + 88;
                                                    ++value_52;
                                                } while (value_34 != 1);
                                                if (!value_56)
                                                LABEL_58:
                                                    ((int (*)())need_told)((char *)s);
                                            }
                                            break;
                                        }
                                    }
                                }
                            LABEL_59:
                                whole_2 = whole_3;
                                value_9 = value_43;
                                value_12 = value_44;
                                if (value_50 > 0xFE)
                                    break;
                                value_21 = value_50 + 1;
                                value_20 = value_44 + 20;
                            } while (value_44 + 20 <= value_43);
                        }
                    }
                }
            }
        LABEL_12:
            free(whole_2);
            if (value_4) {
                pointer_2 = (char **)(value_6 + value_7 + 8);
                if ((uint32)file_says(*pointer_2, "attempt to compare")) {
                    file_says_2 = file_says(*pointer_2, ".luau");
                    value_35 = value_54 | file_says_2;
                    file_says_3 = file_says(*pointer_2, "main.lua");
                    value_36 = value_53 | file_says_3;
                    value_55 = value_35;
                    value_54 = value_35;
                    value_49 = value_36;
                    value_53 = value_36;
                }
                value_5 = value_48;
                text_1 = (char *)s;
            LABEL_65:
                amount_1 = vector_1.m256_f32[2];
                if (++value_5 >= LOW_INT32(vector_1.m256_f32[2])) {
                    value_51 = JOIN64(value_49, value_55);
                    if (value_4 && LOW_INT32(vector_1.m256_f32[2]) > 0) {
                        value_40 = 8;
                        value_41 = 0;
                        do {
                            need_machine_3 = need_machine(*(char **)(*(uint64 *)vector_1.m256_f32 + value_40 - 8));
                            if (need_machine_3 >= 0 && !*((uint32 *)&value_51 + (uint32)need_machine_3)) {
                                ((int (*)())need_told)((char *)s);
                                amount_1 = vector_1.m256_f32[2];
                            }
                            ++value_41;
                            value_40 += 88;
                            text_1 = (char *)s;
                        } while (value_41 < LOW_INT32(amount_1));
                    }
                    break;
                }
                value_48 = value_5;
            } else if (++value_5 >= LOW_INT32(vector_1.m256_f32[2])) {
                break;
            }
        }
    }
LABEL_68:
    result = mods_free((int *)&vector_1);
    tell_needs_text[0] = 0;
    if (s[192] > 0) {
        value_37 = 1;
        value_38 = 0;
        do {
            result = snprintf(&tell_needs_text[value_38], 600 - value_38, "\nMissing: %s, needed by %s", text_1, text_1 + 64);
            if (value_37 >= s[192])
                break;
            text_1 += 192;
            ++value_37;
            value_39 = value_38 + result + 220;
            value_38 += result;
        } while (value_39 < 0x258);
    }
    return result;
}

int64 mod_roots(uint64 *pointer_1) {
    int value_1, i;
    uint64 buf[21];

    snprintf(mod_roots_path, 0x40u, "/data/leonida/mods/thirdparty/%s", "asi");
    *pointer_1 = mod_roots_path;
    snprintf(s, 0x40u, "/data/leonida/mods/thirdparty/%s", "dll");
    pointer_1[1] = s;
    buf[15] = pointer_1;
    value_1 = 2;
    for (i = 0; i != 8; ++i) {
        snprintf(&mod_roots_path[64 * (int64)value_1], 0x40u, "/mnt/usb%d/leonida/mods/thirdparty/%s", i, "asi");
        if (!stat(&mod_roots_path[64 * (int64)value_1], buf) && (buf[1] & 0xF000) == 0x4000) {
            *(uint64 *)(buf[15] + 8LL * value_1) = &mod_roots_path[64 * (int64)value_1];
            ++value_1;
        }
        snprintf(&mod_roots_path[64 * (int64)value_1], 0x40u, "/mnt/usb%d/leonida/mods/thirdparty/%s", i, "dll");
        if (!stat(&mod_roots_path[64 * (int64)value_1], buf) && (buf[1] & 0xF000) == 0x4000) {
            *(uint64 *)(buf[15] + 8LL * value_1) = &mod_roots_path[64 * (int64)value_1];
            ++value_1;
        }
    }
    return (uint32)value_1;
}

void switches_complete(void) {
    int64 value_1, value_2, value_4, value_5, value_7, value_9;
    int cfg_set_2, value_3, value_6, value_10;
    uint64 value_8;
    char *text_1;
    char *text_2;
    char *mod_2;
    char *text;
    int *pointer_1;
    uint64 s1[35];

    // Never set in the original either: leftovers of the registers.
    value_4 = 0;
    value_5 = 0;
    if (!n && !int_6a0760) {
        text_1 = strdup("# GoodLoader: which mods are on. One line per mod: name = on | off | crashed\n"
                        "# It is read at every start of the game. The name is that of the file without .asi / .dll, or of the folder. A "
                        "mod without a line is on.\n"
                        "# crashed: GoodLoader switched the mod off because it closed the game. Write on to try it again.\n");
        if (text_1) {
            text_2 = text_1;
            free(buf);
            buf = text_2;
            n = strlen(text_2);
        }
    }
    if (int_6a0748 > 0) {
        value_1 = 0;
        value_10 = 0;
        do {
            value_2 = 664 * value_1;
            if (*(uint32 *)&((char *)&g_mods)[664 * value_1 + 656]) {
                value_3 = *(uint32 *)&((char *)&g_mods)[value_2 + 648];
                if (value_3 != 1 && value_3 != 4) {
                    mod_2 = &((char *)&g_mods)[value_2];
                    if (!(uint32)cfg_line((int64 *)&buf, 0, &value_7))
                        goto LABEL_7;
                    value_9 = value_1;
                    value_6 = 0;
                    do {
                        if (cfg_same((char *)s1, mod_2))
                            value_6 = 1;
                    } while ((uint32)cfg_line((int64 *)&buf, value_8, &value_7));
                    value_1 = value_9;
                    if (!value_6) {
                    LABEL_7:
                        cfg_set_2 = ((int64 (*)())cfg_set)(&buf, mod_2, "on", 0, value_4, value_5, value_7, value_8, s1[0], s1[1], s1[2],
                                                           s1[3], s1[4], s1[5], s1[6]);
                        value_10 += cfg_set_2 == 0;
                    }
                }
            }
            ++value_1;
        } while (value_1 < int_6a0748);
        if (value_10) {
            text = "what is there cannot be read";
            if (int_6a0760) {
            LABEL_21:
                say_for(0, "switches: could not write /data/leonida/mods/thirdparty/switches.cfg: %s", text);
                return;
            }
            if ((uint32)replace_file("/data/leonida/mods/thirdparty/switches.cfg", buf, n)) {
                text = "what is there cannot be read";
                if (!int_6a0760) {
                    pointer_1 = __error();
                    text = strerror(*pointer_1);
                }
                goto LABEL_21;
            }
            int_6a2778 = 0;
        }
    }
}

// Careful: this C does not know where the original gets xmm0_8 from; the ELF uses the exact code.
int64 switches_read(void) {
    double amount_1;
    int64 result;
    uint64 value_1;
    char *text;
    int *pointer_1;
    uint8 buffer_1[8];
    char buffer_2[96];
    char buffer_3[224];

    // Never set in the original either: leftovers of the registers.
    amount_1 = 0;
    switches_load(amount_1);
    if (!int_6a2778) {
    LABEL_4:
        if (!int_6a0760)
            goto LABEL_6;
        goto LABEL_5;
    }
    text = "what is there cannot be read";
    if (int_6a0760) {
    LABEL_3:
        say_for(0, "switches: could not write /data/leonida/mods/thirdparty/switches.cfg: %s", text);
        goto LABEL_4;
    }
    if ((uint32)replace_file("/data/leonida/mods/thirdparty/switches.cfg", buf, n)) {
        text = "what is there cannot be read";
        if (!int_6a0760) {
            pointer_1 = __error();
            text = strerror(*pointer_1);
        }
        goto LABEL_3;
    }
    int_6a2778 = 0;
    if (int_6a0760)
    LABEL_5:
        say_for(0, "switches: /data/leonida/mods/thirdparty/switches.cfg cannot be read: every mod is on, and the file stays as it is");
LABEL_6:
    for (result = cfg_line((int64 *)&buf, 0, buffer_1); (uint32)result; result = cfg_line((int64 *)&buf, value_1, buffer_1)) {
        if (buffer_2[0]) {
            if ((uint32)switch_from(buffer_3) == 3)
                say_for(0, "switches: \"%s = %s\" says neither on, off nor crashed: that mod is on", buffer_2, buffer_3);
        }
    }
    return result;
}

// Careful: this C does not know where the original gets r8, r9 from; the ELF uses the exact code.
int64 switches_load(double amount_1) {
    int64 result, value_1, value_2, value_3, value_4;
    Vec256 vector_1, vector_2;
    int128 wide_1, wide_2, wide_3;
    char *current_g_unwritten;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    if (stat("/data/leonida/mods/thirdparty/switches.cfg", &vector_1)) {
        amount_1 = 0.0;
        value_4 = 0;
        wide_3 = 0u;
        wide_1 = 0u;
        wide_2 = 0u;
        memset(&vector_2, 0, sizeof(vector_2));
        memset(&vector_1, 0, sizeof(vector_1));
        if (long_6a27a8)
            goto LABEL_7;
    } else if (*(uint64 *)&vector_2.m256_f32[2] != long_6a27a8) {
    LABEL_7:
        int_6a2778 = 0;
        goto LABEL_8;
    }
    if (*((uint64 *)&wide_1 + 1) != long_6a27c8 || LOW32(vector_1.m256_f32[1]) != int_6a2784)
        goto LABEL_7;
LABEL_8:
    result = cfg_load(&buf, "/data/leonida/mods/thirdparty/switches.cfg");
    if (int_6a2778 > 0) {
        current_g_unwritten = (char *)&g_unwritten;
        value_3 = 0;
        do {
            ((int64 (*)())cfg_set)(&buf, current_g_unwritten, "crashed", current_g_unwritten + 96, value_1, value_2, amount_1,
                                   *(uint64 *)vector_1.m256_f32, *(uint64 *)&vector_1.m256_f32[2], *(uint64 *)&vector_1.m256_f32[4],
                                   *(uint64 *)&vector_1.m256_f32[6], *(uint64 *)vector_2.m256_f32, *(uint64 *)&vector_2.m256_f32[2],
                                   *(uint64 *)&vector_2.m256_f32[4], *(uint64 *)&vector_2.m256_f32[6], wide_1);
            result = int_6a2778;
            ++value_3;
            current_g_unwritten += 256;
        } while (value_3 < int_6a2778);
    }
    return result;
}

#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/goodloader/mods.s.
int need_told(char *s1, int64 arg_1, const char *text_1) {
    int64 value_1, value_2, current_g_needing, value_3, i, value_4, value_5, value_6;
    char *text_2;
    char *mod;
    uint32 *mod_2;
    char s[352];
    char *text_3;
    char *text_4;

    value_1 = *((uint32 *)s1 + 192);
    value_6 = arg_1;
    text_3 = text_1;
    text_4 = s1;
    if ((int)value_1 <= 0)
        goto LABEL_7;
    value_2 = 0;
    text_2 = s1;
    while (strncasecmp(text_2, text_1, 0x3Fu)) {
        ++value_2;
        text_2 += 192;
        if (value_1 == value_2) {
            LOW32(value_2) = value_1;
            break;
        }
    }
    if ((uint32)value_2 != 4)
    LABEL_7:
        JUMPOUT(0x40F3D);
    current_g_needing = g_needing;
    if (AT(int, g_needing, 8) > 0) {
        value_3 = 80;
        for (i = 0; i < AT(int, current_g_needing, 8); ++i) {
            value_5 = *(uint64 *)current_g_needing;
            if (*(uint64 *)(*(uint64 *)current_g_needing + value_3 - 72) == value_6 && AT(uint64, value_5, value_3)) {
                snprintf(s, 0xC8u, "needs %s, which is not here", text_3);
                mod = *(char **)(value_5 + value_3);
                LOW32(current_g_needing) = strcmp(s, mod + 352);
                if (!(uint32)current_g_needing)
                    return current_g_needing;
                say_for(mod, "%s", s);
                mod_2 = *(uint32 **)(value_5 + value_3);
                if ((uint32)is_mod_file(*(char **)(value_5 + value_3 - 80)))
                    value_4 = mod_2[162];
                else
                    value_4 = 3;
                mod_set(mod_2, value_4, "%s", s);
                current_g_needing = g_needing;
            }
            value_3 += 88;
        }
    }
    return current_g_needing;
}
#endif

int64 mods_free(int *pointer_1) {
    int64 value_1, value_2, result;
    char *text_1;

    if (pointer_1[2] > 0) {
        value_1 = 56;
        value_2 = 0;
        do {
            text_1 = *(char **)pointer_1;
            free(*(void **)(*(uint64 *)pointer_1 + value_1 - 56));
            free(*(void **)&text_1[value_1 - 48]);
            free(*(void **)&text_1[value_1 - 8]);
            free(*(void **)&text_1[value_1]);
            *(uint64 *)&text_1[value_1 + 8] = 0;
            ++value_2;
            *(uint128 *)&text_1[value_1 - 8] = 0u;
            value_1 += 88;
        } while (value_2 < pointer_1[2]);
    }
    free(*(void **)pointer_1);
    free(*((void **)pointer_1 + 2));
    free(*((void **)pointer_1 + 9));
    *((uint128 *)pointer_1 + 5) = 0u;
    *((uint128 *)pointer_1 + 6) = 0u;
    *((uint128 *)pointer_1 + 4) = 0u;
    *((uint128 *)pointer_1 + 5) = 0u;
    *((uint128 *)pointer_1 + 2) = 0u;
    *((uint128 *)pointer_1 + 3) = 0u;
    *(uint128 *)pointer_1 = 0u;
    *((uint128 *)pointer_1 + 1) = 0u;
    return result;
}

void mods_add_in(int64 arg_1, const char *prepare_folder_2, const char *text_1) {
    int strcasecmp_2, value_1, strcasecmp_3, value_4, value_7, has_program_2, value_8, has_program_3, value_16, value_26, value_28,
        value_29, value_33, value_35;
    int has_lua_mods_2, value_38, value_39, strcasecmp_7, value_41, value_42, value_43, value_46;
    uint32 value_2;
    int64 value_3, value_6, value_13, value_14, value_15, value_17, value_20, value_21, value_23, value_24, value_25, value_27, value_30,
        value_31;
    int64 value_32, value_36, i, value_37, value_40, value_44, value_45;
    uint64 value_5, value_9, value_10, value_11, value_12, value_19, value_22;
    bool strcasecmp_4, value_18, strcasecmp_5, value_34;
    uint8 strcasecmp_6;
    Vec256 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6;
    char **folder_names_2;
    char **folder_names_3;
    uint16 *pointer_1;
    char *text;
    char *text_2;
    char *text_3;
    char *text_4;
    uint64 *folder_names_4;
    char *text_5;
    char *text_6;
    char *text_7;
    uint64 *folder_names_5;
    void *pointer_2;
    char *text_8;
    uint32 *mod;
    char *text_9;
    char *text_10;
    Vec256 *pointer_3;
    char *text_11;
    char *text_12;
    void *folder_names_6;
    char *text_13;
    char *current_g_mods;
    char *text_14;
    char *text_15;
    char *text_16;
    char s[600];
    uint16 buf[316];
    char src[96];
    uint32 dest[74];
    char *prepare_folder_3;
    char *text_17;
    void *folder_names_7;
    void *ptr;

    prepare_folder_3 = prepare_folder_2;
    strcasecmp_7 = strcasecmp(text_1, "mods/");
    strcasecmp_2 = strcasecmp(text_1, "scripts/");
    LOW8(value_1) = 1;
    value_45 = arg_1;
    value_42 = value_1;
    if (!strcasecmp_2 || !strcasecmp(text_1, "mods/scripts/")) {
        value_43 = 0;
    } else {
        strcasecmp_3 = strcasecmp(text_1, "packages/");
        value_42 = 0;
        LOW8(strcasecmp_3) = strcasecmp_3 != 0;
        value_43 = strcasecmp_3;
    }
    value_41 = 0;
    folder_names_2 = (char **)folder_names(prepare_folder_3, &value_41);
    value_2 = value_41;
    folder_names_3 = folder_names_2;
    if (value_41 <= 0) {
        AT(uint64, value_45, 96) = 0;
        goto LABEL_147;
    }
    pointer_1 = &buf[60];
    value_3 = 0;
    text_17 = text_1;
    folder_names_7 = folder_names_2;
    do {
        memset(&vector_6, 0, sizeof(vector_6));
        memset(&vector_5, 0, sizeof(vector_5));
        memset(&vector_4, 0, sizeof(vector_4));
        memset(&vector_3, 0, sizeof(vector_3));
        memset(&vector_2, 0, sizeof(vector_2));
        memset(&vector_1, 0, sizeof(vector_1));
        snprintf((char *)&buf[60], 0x200u, "%s/%s", prepare_folder_3, folder_names_3[value_3]);
        text = (char *)buf;
        if (stat((char *)&buf[60], buf)) {
            ++AT(uint32, value_45, 60);
            goto LABEL_8;
        }
        value_4 = buf[4] & 0xF000;
        if (value_4 == 0x4000) {
            if (strcasecmp_7) {
                if (!*text_17) {
                    text_2 = (char *)*((uint64 *)folder_names_7 + value_3);
                    if (!strcasecmp(text_2, "mods") || !strcasecmp(text_2, "plugins") || !strcasecmp(text_2, "scripts") ||
                        (text = "packages", pointer_1 = &buf[60], !strcasecmp(text_2, "packages"))) {
                    LABEL_57:
                        snprintf((char *)&vector_1, 0xC0u, "%s%s/", text_17, text_2);
                        mods_add_in(value_45, (char *)&buf[60], (char *)&vector_1);
                        goto LABEL_8;
                    }
                }
            } else {
                text_2 = folder_names_3[value_3];
                text = "scripts";
                if (!strcasecmp(text_2, "scripts"))
                    goto LABEL_57;
            }
            if (!(uint8)value_42 && *text_17 && strcasecmp_7) {
                folder_names_4 = folder_names_7;
                LOW32(pointer_1) = 0;
            } else {
                snprintf(s, 0x258u, "%s/main.lua", (char *)&buf[60]);
                text = (char *)dest;
                value_7 = stat(s, dest);
                folder_names_4 = folder_names_7;
                if ((value_7 != 0 || (dest[2] & 0xF000) != 0x8000) | (uint8)value_42) {
                    LOW8(pointer_1) = value_7 == 0 && (dest[2] & 0xF000) == 0x8000;
                } else {
                    text = (char *)*((uint64 *)folder_names_7 + value_3);
                    LOW8(pointer_1) = (uint32)has_program(&buf[60], text, (uint32)folder_names_7, value_2) == 0;
                }
            }
            has_program_2 = 0;
            if (*text_17) {
                value_8 = 0;
            LABEL_59:
                LOW8(has_program_3) = has_program_2;
                value_13 = value_45;
                LOW8(text) = (uint16)value_4 != 0x4000;
                if (AT(uint32, value_45, 88))
                    goto LABEL_60;
            LABEL_102:
                pointer_3 = (Vec256 *)folder_names_4[value_3];
                has_program_3 = has_program_2;
                goto LABEL_103;
            }
            value_8 = 0;
            if ((uint8)pointer_1)
                goto LABEL_59;
            value_44 = value_3;
            snprintf(s, 0x258u, "%s/mods", (char *)&buf[60]);
            text = (char *)dest;
            if ((stat(s, dest) || (has_program_2 = dest[2] & 0xF000, has_program_2 != 0x4000)) &&
                ((snprintf(s, 0x258u, "%s/packages", (char *)&buf[60]), text = (char *)dest, stat(s, dest)) ||
                 (has_program_2 = dest[2] & 0xF000, has_program_2 != 0x4000))) {
                value_46 = 0x4000;
                dest[0] = 0;
                value_16 = 0;
                snprintf(s, 0x258u, "%s/%s", (char *)&buf[60], "plugins");
                ptr = (void *)folder_names(s, dest);
                value_40 = dest[0];
                if (dest[0] > 0) {
                    value_17 = 0;
                    value_16 = 0;
                    do {
                        text_11 = (char *)*((uint64 *)ptr + value_17);
                        value_19 = strlen(text_11);
                        if (value_19 < 4) {
                            value_18 = 0;
                        } else {
                            text_12 = &text_11[value_19 - 4];
                            value_18 = !strcasecmp(text_12, ".asi") || strcasecmp(text_12, ".dll") == 0;
                        }
                        value_16 |= value_18;
                        free(text_11);
                        ++value_17;
                    } while (value_40 != value_17);
                }
                free(ptr);
                dest[0] = 0;
                snprintf(s, 0x258u, "%s/%s", (char *)&buf[60], "scripts");
                text = (char *)dest;
                folder_names_6 = (void *)folder_names(s, dest);
                value_20 = dest[0];
                ptr = folder_names_6;
                if (dest[0] > 0) {
                    value_21 = 0;
                    do {
                        text_13 = (char *)*((uint64 *)ptr + value_21);
                        value_22 = strlen(text_13);
                        if (value_22 >= 5) {
                            text = ".luau";
                            strcasecmp_5 = strcasecmp(&text_13[value_22 - 5], ".luau") == 0;
                        } else {
                            strcasecmp_5 = 0;
                        }
                        value_16 |= strcasecmp_5;
                        free(text_13);
                        ++value_21;
                    } while (value_20 != value_21);
                }
                free(ptr);
                if (!value_16) {
                    has_lua_mods_2 = has_lua_mods((char *)&buf[60]);
                    folder_names_4 = folder_names_7;
                    value_3 = value_44;
                    value_4 = value_46;
                    if (has_lua_mods_2) {
                        text = (char *)*((uint64 *)folder_names_7 + value_44);
                        has_program_2 = has_program(&buf[60], text, (uint32)folder_names_7, value_2);
                        LOW8(has_program_2) = has_program_2 == 0;
                    } else {
                        has_program_2 = 0;
                    }
                    value_8 = 0;
                    goto LABEL_51;
                }
                folder_names_4 = folder_names_7;
                value_3 = value_44;
                value_4 = value_46;
            } else {
                value_3 = value_44;
            }
            value_8 = 0;
            LOW8(has_program_2) = 1;
        LABEL_51:
            LOW32(pointer_1) = 0;
            goto LABEL_59;
        }
        text_3 = (char *)folder_names_3[value_3];
        value_5 = strlen(text_3);
        value_46 = buf[4] & 0xF000;
        if (value_5 >= 4) {
            text_4 = &text_3[value_5 - 4];
            text = ".asi";
            value_6 = value_3;
            if (!strcasecmp(text_4, ".asi")) {
                strcasecmp_4 = 1;
            } else {
                text = ".dll";
                strcasecmp_4 = strcasecmp(text_4, ".dll") == 0;
            }
        } else {
            value_6 = value_3;
            strcasecmp_4 = 0;
        }
        if (!*text_17 && (value_9 = strlen(text_3), value_9 >= 4) &&
                ((value_12 = value_9, text_5 = &text_3[value_9], text_6 = text_5 - 4, ptr = text_5, !strcasecmp(text_5 - 4, ".png")) ||
                 (text = ".jpg", !strcasecmp(text_6, ".jpg")) ||
                 value_12 != 4 && (text = ".jpeg", !strcasecmp((char *)ptr - 5, ".jpeg"))) ||
            (uint32)is_useless(text_3)) {
            value_10 = strlen(text_3);
            value_11 = value_10;
            if (value_10 < 4) {
                value_3 = value_6;
                if (value_10 != 3)
                    goto LABEL_8;
                goto LABEL_47;
            }
            value_3 = value_6;
            if (strcasecmp(&text_3[value_10 - 4], ".zip") && strcasecmp(&text_3[value_11 - 4], ".rar")) {
            LABEL_47:
                if (strcasecmp(&text_3[value_11 - 3], ".7z"))
                    goto LABEL_8;
            }
            say("mods: %s has to be unpacked first\n", text_3);
            goto LABEL_8;
        }
        if (strcasecmp_4) {
            value_3 = value_6;
            folder_names_4 = folder_names_7;
            value_4 = value_46;
            value_8 = 1;
            has_program_2 = 0;
            goto LABEL_51;
        }
        text_10 = strrchr(text_3, 46);
        folder_names_4 = folder_names_7;
        value_3 = value_6;
        if (!text_10) {
            value_13 = value_45;
            LOW32(pointer_1) = 0;
            value_4 = value_46;
            LOW32(text) = 0;
            value_8 = 0;
            has_program_2 = 0;
            LOW8(has_program_3) = 0;
            if (AT(uint32, value_45, 88)) {
            LABEL_60:
                AT(uint64, value_13, 96) = 0;
            LABEL_61:
                value_14 = value_45;
                text_7 = "mods/scripts/";
                AT(uint32, value_45, 104) = 0;
                if ((uint8)has_program_3) {
                    text_7 = (char *)&data_d2228;
                    folder_names_5 = folder_names_7;
                } else {
                    folder_names_5 = folder_names_7;
                    if (!(uint8)pointer_1) {
                        text_7 = text_17;
                        if (!*text_17)
                            text_7 = "mods/";
                    }
                }
                pointer_2 = &data_d2228;
                if (!(uint8)has_program_3)
                    pointer_2 = (void *)folder_names_5[value_3];
                text_8 = "/";
                if ((uint8)has_program_3)
                    text_8 = (char *)&data_d2228;
                if ((uint16)value_4 != 0x4000)
                    text_8 = (char *)&data_d2228;
                snprintf((char *)&vector_1, 0xC0u, "%s%s%s", text_7, pointer_2, text_8, 0.0);
                if ((uint16)value_4 == 0x4000)
                    mods_walk(value_14, &buf[60], &vector_1, 1);
                else
                    mods_note(value_14, &buf[60], &vector_1, buf);
                mod = *(uint32 **)(value_14 + 96);
                if (mod) {
                    if ((uint16)value_4 == 0x4000) {
                        value_15 = AT(uint32, value_45, 104);
                        if ((uint32)value_15) {
                            if (!mod[164]) {
                                text_9 = "s";
                                mod[164] = 1;
                                if ((uint32)value_15 == 1)
                                    text_9 = (char *)&data_d2228;
                                mod_set(mod, 0, "%d model file%s", value_15, text_9);
                            }
                        }
                    }
                }
                goto LABEL_8;
            }
            goto LABEL_102;
        }
        LOW32(pointer_1) = 0;
        snprintf((char *)&vector_1, 0xC0u, "%.*s", (uint32)text_10 - (uint32)text_3, text_3);
        value_13 = value_45;
        value_4 = value_46;
        LOW32(text) = 0;
        value_8 = 0;
        has_program_3 = 0;
        pointer_3 = &vector_1;
        if (AT(uint32, value_45, 88))
            goto LABEL_60;
    LABEL_103:
        value_38 = value_8;
        value_46 = value_4;
        LOW32(value_40) = has_program_3;
        LOW32(ptr) = (uint32)pointer_1;
        value_39 = (int)text;
        strcasecmp_6 = (uint8)text | (uint8)pointer_1 | has_program_3;
        if (!((uint8)value_43 | strcasecmp_6))
            strcasecmp_6 = strcasecmp(*((char **)folder_names_7 + value_3), "lib") != 0;
        mod_name(src, (char *)pointer_3);
        value_23 = int_6a0748;
        if (int_6a0748 <= 0) {
        LABEL_110:
            value_26 = value_23 + 1;
            value_27 = 664 * value_23;
            int_6a0748 = value_26;
            current_g_mods = &g_mods[value_27];
            memset(&g_mods[value_27], 0, 0x298u);
            strcpy(&g_mods[value_27], src);
            snprintf(&g_mods[value_27 + 96], 0x100u, "%s", (char *)&buf[60]);
            if ((uint32)cfg_line((int64 *)&buf, 0, s)) {
                value_37 = value_27;
                value_44 = value_3;
                value_28 = 0;
                do {
                    if ((uint32)cfg_same(&s[16], src)) {
                        memcpy(dest, s, sizeof(dest));
                        value_28 = 1;
                    }
                } while ((uint32)cfg_line((int64 *)&buf, *(uint64 *)&s[8], s));
                if (value_28) {
                    value_29 = switch_from(&dest[28]);
                    value_3 = value_44;
                    LOW16(value_4) = value_46;
                    LOW8(pointer_1) = (uint8)ptr;
                    if ((uint32)(value_29 - 1) <= 1) {
                        value_30 = value_37;
                        *((uint32 *)current_g_mods + 162) = 3 * (value_29 != 1) + 1;
                        *(uint32 *)&g_mods[value_30 + 656] = 1;
                        text_14 = &g_mods[value_30 + 352];
                        text_15 = "it closed the game";
                        if (value_29 == 1)
                            text_15 = "switched off in switches.cfg";
                        if (LOW8(dest[34]))
                            text_15 = (char *)&dest[34];
                        snprintf(text_14, 0xC8u, "%s", text_15, 0.0);
                    }
                LABEL_129:
                    if (value_38)
                        snprintf(current_g_mods + 96, 0x100u, "%s", (char *)&buf[60]);
                    *((uint32 *)current_g_mods + 164) |= strcasecmp_6;
                    value_34 = (uint8)value_39 == 0;
                    AT(uint64, value_45, 96) = current_g_mods;
                    if (value_34 || (text_16 = (char *)*((uint64 *)folder_names_7 + value_3), !(uint32)is_pc_only(text_16)) ||
                        (mod_set(current_g_mods, 1, "not needed: GoodLoader does the work of %s itself", text_16),
                         (current_g_mods = *(char **)(value_45 + 96)) != 0)) {
                        value_35 = *((uint32 *)current_g_mods + 162);
                        LOW8(has_program_3) = value_40;
                        if (value_35 == 1 || value_35 == 4)
                            goto LABEL_8;
                    } else {
                        LOW8(has_program_3) = value_40;
                    }
                    goto LABEL_61;
                }
                value_3 = value_44;
            }
        LABEL_128:
            LOW16(value_4) = value_46;
            LOW8(pointer_1) = (uint8)ptr;
            goto LABEL_129;
        }
        value_24 = value_3;
        value_25 = (uint32)int_6a0748;
        current_g_mods = g_mods;
        value_44 = (uint32)int_6a0748;
        do {
            if ((uint32)cfg_same(current_g_mods, src)) {
                value_3 = value_24;
                goto LABEL_128;
            }
            current_g_mods += 664;
            --value_25;
        } while (value_25);
        value_3 = value_24;
        if ((int)value_44 <= 255)
            goto LABEL_110;
        value_31 = value_45;
        LOW16(value_4) = value_46;
        LOW8(pointer_1) = (uint8)ptr;
        LOW8(has_program_3) = value_40;
        AT(uint64, value_45, 96) = 0;
        if (AT(uint32, value_31, 88))
            goto LABEL_61;
        value_32 = value_45;
        value_33 = AT(uint32, value_45, 64);
        AT(uint32, value_45, 64) = value_33 + 1;
        if (!value_33)
            say("mods: only the first %d entries of asi and dll have a place, without the files that go with one: %s and all that follow "
                "are left out\n",
                256, *((char **)folder_names_7 + value_3));
        ++AT(uint32, value_32, 60);
    LABEL_8:
        value_2 = value_41;
        folder_names_3 = (char **)folder_names_7;
        ++value_3;
        pointer_1 = &buf[60];
    } while (value_3 < value_41);
    AT(uint64, value_45, 96) = 0;
    if ((int)value_2 > 0) {
        value_36 = value_2;
        for (i = 0; i != value_36; ++i)
            free((void *)folder_names_3[i]);
    }
LABEL_147:
    free(folder_names_3);
}

int64 is_useless(char *haystack) {
    uint64 value_1, value_3;
    uint32 value_2;
    char *text_1;
    char *text_2;
    char *text;

    value_1 = strlen(haystack);
    text_1 = &haystack[value_1];
    if (value_1 >= 4) {
        value_3 = value_1;
        value_2 = 1;
        if (!strcasecmp(text_1 - 4, ".exe") || !strcasecmp(text_1 - 4, ".zip") || !strcasecmp(text_1 - 4, ".rar") ||
            !strcasecmp(text_1 - 3, ".7z") || !strcasecmp(text_1 - 4, ".pdb") || !strcasecmp(text_1 - 4, ".lib") ||
            !strcasecmp(text_1 - 4, ".log") || !strcasecmp(text_1 - 3, ".md")) {
            return value_2;
        }
        if (value_3 >= 0xA) {
            if (!strcasecmp(text_1 - 10, "readme.txt"))
                return value_2;
        } else if (value_3 < 7) {
            return strstr(haystack, ".o6tail.part") != 0;
        }
        if (!strcasecmp(text_1 - 7, ".o6tail") || !strcasecmp(text_1 - 7, ".o6meta"))
            return value_2;
        if (value_3 < 0x10)
            return strstr(haystack, ".o6tail.part") != 0;
        text_2 = text_1 - 16;
        text = "opensix-lite.txt";
        goto LABEL_5;
    }
    if (value_1 != 3)
        return strstr(haystack, ".o6tail.part") != 0;
    text_2 = text_1 - 3;
    value_2 = 1;
    if (strcasecmp(text_2, ".7z")) {
        text = ".md";
    LABEL_5:
        if (strcasecmp(text_2, text))
            return strstr(haystack, ".o6tail.part") != 0;
    }
    return value_2;
}

int64 has_program(void *pointer_1, int64 text, uint32 folder_names_2, int64 arg_1) {
    int value_1, strcasecmp_2;
    int64 value_2, value_4, value_5, value_10, value_11, value_15, value_16, value_17;
    uint64 value_3, value_8, value_9, value_13, value_14;
    uint32 value_6;
    bool value_7;
    BOOL value_12;
    size_t n;
    char *text_1;
    uint64 *folder_names_3;
    uint64 *folder_names_4;
    char *text_2;
    uint64 *folder_names_5;
    char *text_3;
    char *text_4;
    int buffer_1[11];

    value_1 = arg_1;
    value_2 = *(uint64 *)&folder_names_2;
    value_3 = strlen((char *)text);
    buffer_1[0] = 0;
    if (value_1 > 0) {
        n = value_3;
        value_4 = 0;
        value_15 = value_2;
        value_14 = value_3 + 4;
        value_5 = (uint32)value_1;
        value_6 = 0;
        value_16 = value_5;
        while (1) {
            text_1 = *(char **)(value_2 + 8 * value_4);
            value_8 = strlen(text_1);
            if (value_8 >= 4) {
                value_9 = value_8;
                text_4 = &text_1[value_8 - 4];
                if (strcasecmp(text_4, ".asi")) {
                    strcasecmp_2 = strcasecmp(text_4, ".dll");
                    value_7 = 0;
                    if (strcasecmp_2) {
                        value_2 = value_15;
                        goto LABEL_4;
                    }
                    value_2 = value_15;
                    if (value_9 != value_14)
                        goto LABEL_4;
                LABEL_11:
                    value_7 = strncasecmp(text_1, (char *)text, n) == 0;
                    goto LABEL_4;
                }
                value_2 = value_15;
                if (value_9 == value_14)
                    goto LABEL_11;
            }
            value_7 = 0;
        LABEL_4:
            ++value_4;
            value_6 |= value_7;
            if (value_16 == value_4)
                goto LABEL_14;
        }
    }
    value_6 = 0;
LABEL_14:
    folder_names_3 = folder_names((char *)pointer_1, buffer_1);
    value_10 = (uint32)buffer_1[0];
    folder_names_4 = folder_names_3;
    if (buffer_1[0] > 0) {
        value_11 = 0;
        value_17 = (uint32)buffer_1[0];
        do {
            text_2 = (char *)folder_names_4[value_11];
            value_13 = strlen(text_2);
            value_12 = 0;
            if (value_13 >= 4) {
                folder_names_5 = folder_names_4;
                text_3 = &text_2[value_13 - 4];
                value_12 = !strcasecmp(text_3, ".asi") || strcasecmp(text_3, ".dll") == 0;
                folder_names_4 = folder_names_5;
                value_10 = value_17;
            }
            value_6 |= value_12;
            free(text_2);
            ++value_11;
        } while (value_10 != value_11);
    }
    free(folder_names_4);
    return value_6;
}

int64 has_lua_mods(const char *text_1) {
    uint32 value_1;
    int64 value_2;
    int value_3;
    char **folder_names_2;
    char buffer_1[912];
    char file[608];
    char s[608];
    uint64 buf[22];

    HIGH32(buf[16]) = 0;
    value_1 = 0;
    snprintf(s, 0x258u, "%s/scripts", text_1);
    folder_names_2 = (char **)folder_names(s, (uint32 *)&buf[16] + 1);
    if (HIGH_INT32(buf[16]) > 0) {
        value_2 = 0;
        value_1 = 0;
        buf[15] = HIGH32(buf[16]);
        do {
            snprintf(buffer_1, 0x384u, "%s/%s", s, folder_names_2[value_2]);
            snprintf(file, 0x258u, "%s/main.lua", buffer_1);
            value_3 = stat(file, buf);
            value_1 |= value_3 == 0 && (buf[1] & 0xF000) == 0x8000;
            free((void *)folder_names_2[value_2++]);
        } while (buf[15] != value_2);
    }
    free(folder_names_2);
    return value_1;
}

int64 is_pc_only(int64 arg_1) {
    uint32 value_1;

    value_1 = 1;
    if (strcasecmp((char *)arg_1, "ViceHook.dll") && strcasecmp((char *)arg_1, "vise_core.dll") &&
        strcasecmp((char *)arg_1, "xinput1_4.dll") && strcasecmp((char *)arg_1, "xinput1_3.dll") &&
        strcasecmp((char *)arg_1, "xinput9_1_0.dll") && strcasecmp((char *)arg_1, "dinput8.dll") && strcasecmp((char *)arg_1, "dxgi.dll") &&
        strcasecmp((char *)arg_1, "d3d11.dll") && strcasecmp((char *)arg_1, "d3d12.dll") && strcasecmp((char *)arg_1, "version.dll") &&
        strcasecmp((char *)arg_1, "winmm.dll")) {
        return strcasecmp((char *)arg_1, "dsound.dll") == 0;
    }
    return value_1;
}

int mod_set(void *mod, int64 arg_1, int64 text, ...) {
    uint8 value_1;
    gcc_va_list arg;
    char *text_1;

    va_start(arg, text);
    LOW32(text_1) = vsnprintf((char *)mod + 352, 0xC8u, (char *)text, arg);
    value_1 = *((uint8 *)mod + 352);
    if (value_1) {
        text_1 = (char *)mod + 353;
        do {
            if (value_1 <= 0x1Fu)
                *(text_1 - 1) = 32;
            value_1 = *text_1++;
        } while (value_1);
    }
    *((uint32 *)mod + 162) = arg_1;
    return (int)text_1;
}

void mods_note(char **pointer_1, const char *text, const char *text_2, int64 text_3) {
    int value_1, value_3, value_5;
    int64 value_2, value_4, text_7, value_6, value_7, text_11;
    char *text_1;
    char *text_4;
    char *text_5;
    char *text_6;
    char *text_8;
    char *text_9;
    void **pointer_2;
    char *text_10;
    char *text_12;

    value_1 = *((uint32 *)pointer_1 + 2);
    text_1 = *pointer_1;
    if (value_1 == *((uint32 *)pointer_1 + 3)) {
        value_2 = 2LL * value_1 + 256;
        text_4 = (char *)realloc(text_1, 88 * value_2);
        if (!text_4) {
            ++*((uint32 *)pointer_1 + 15);
            return;
        }
        *pointer_1 = text_4;
        *((uint32 *)pointer_1 + 3) = value_2;
        text_1 = text_4;
        text_10 = text;
        text_11 = text_3;
        value_1 = *((uint32 *)pointer_1 + 2);
    } else {
        text_10 = text;
        text_11 = text_3;
    }
    value_3 = value_1;
    value_4 = 88LL * value_1;
    text_5 = strdup(text_2);
    text_6 = strdup(text_10);
    text_7 = text_11;
    text_12 = text_5;
    value_5 = *((uint32 *)pointer_1 + 22);
    text_8 = pointer_1[12];
    value_6 = AT(uint64, text_7, 72);
    value_7 = 10000000LL * AT(uint64, text_7, 40);
    *(uint64 *)&text_1[value_4] = text_5;
    *(uint64 *)&text_1[value_4 + 8] = text_6;
    text_9 = text_6;
    *(uint64 *)&text_1[value_4 + 16] = value_6;
    *(uint64 *)&text_1[value_4 + 24] = value_7 + 116444736000000000LL;
    *(uint32 *)&text_1[value_4 + 32] = value_3;
    *(uint128 *)&text_1[value_4 + 36] = 0u;
    *(uint128 *)&text_1[value_4 + 52] = 0u;
    *(uint64 *)&text_1[value_4 + 68] = 0;
    *(uint32 *)&text_1[value_4 + 76] = value_5;
    *(uint64 *)&text_1[value_4 + 80] = text_8;
    if (strlen(text_2) <= 0x5F && text_12 && text_9) {
        ++*((uint32 *)pointer_1 + 2);
    } else {
        pointer_2 = (void **)&text_1[value_4];
        say_for(pointer_1[12], "%s is left out: its name is too long", text_2);
        ++*((uint32 *)pointer_1 + 15);
        free(*pointer_2);
        free(pointer_2[1]);
    }
}

void mods_walk(char **pointer_1, const char *text_1, char *text_2, uint32 arg_1) {
    int64 value_1, value_4, value_5, value_15, value_19, value_20, value_22;
    uint32 value_2, value_21;
    int value_7, value_8, value_9, value_10, value_13, value_16, value_18, is_useless_2, value_23;
    uint64 value_11, value_12, value_14, value_17;
    void **folder_names_2;
    int (*value_3)(char *, char *);
    void **folder_names_3;
    int (*value_6)(char *, char *);
    char *text;
    char *text_3;
    char *text_4;
    char *text_5;
    char *text_6;
    char *text_7;
    char file[608];
    char s[512];
    uint16 buf[120];
    char haystack[192];
    char *text_8;
    char *text_9;
    void **folder_names_4;
    char *s1;
    char **pointer_2;

    pointer_2 = pointer_1;
    value_1 = arg_1;
    s1 = text_2;
    value_23 = 0;
    text_8 = text_1;
    folder_names_2 = (void **)folder_names(text_1, &value_23);
    if (value_23 <= 0)
        goto LABEL_46;
    value_2 = value_1 + 1;
    value_20 = value_1;
    value_3 = strcasecmp;
    value_4 = 0;
    folder_names_4 = folder_names_2;
    value_22 = (uint32)value_23;
    value_21 = value_2;
    do {
        folder_names_3 = folder_names_4;
        value_6 = value_3;
        value_7 = snprintf(s, 0x200u, "%s/%s", text_8, (char *)folder_names_4[value_4]);
        value_8 = snprintf(haystack, 0xC0u, "%s%s", s1, (char *)folder_names_3[value_4]);
        if (value_7 > 511 || value_8 > 191 || stat(s, &buf[60])) {
            value_3 = value_6;
            value_5 = value_22;
            ++*((uint32 *)pointer_2 + 15);
            goto LABEL_4;
        }
        if ((buf[64] & 0xF000) == 0x4000) {
            value_3 = value_6;
            value_9 = value_6(s1, "scripts/");
            value_5 = value_22;
            text = (char *)&data_d2228;
            if (!value_9) {
                snprintf(file, 0x258u, "%s/main.lua", s);
                value_10 = stat(file, buf);
                text = (char *)&data_d2228;
                if (value_10 == 0 && (buf[4] & 0xF000) == 0x8000)
                    text = "mods/";
            }
            snprintf(file, 0xC1u, "%s%s/", text, haystack);
            if ((int)value_20 <= 7)
                mods_walk(pointer_2, s, file, value_21);
            goto LABEL_4;
        }
        value_11 = strlen(haystack);
        value_12 = value_11;
        text_3 = &haystack[value_11];
        if (value_11 < 7) {
        LABEL_15:
            value_13 = 1;
            if (!strstr(haystack, ".o6tail.part")) {
                if (value_12 < 4 || (text_7 = text_3 - 4, value_6(text_7, ".pft")) && value_6(text_7, ".zft") && value_6(text_7, ".zdr") &&
                                        value_6(text_7, ".zdd") && value_6(text_7, ".ztd"))
                    value_13 = 0;
            }
            goto LABEL_24;
        }
        text_9 = &haystack[value_11];
        if (value_6(text_3 - 7, ".o6tail") && value_6(text_3 - 7, ".o6meta")) {
            text_3 = text_9;
            value_13 = 1;
            if (value_12 < 0x10 || value_6(text_9 - 16, "opensix-lite.txt"))
                goto LABEL_15;
        } else {
            value_13 = 1;
        }
    LABEL_24:
        *((uint32 *)pointer_2 + 26) += value_13;
        if ((uint32)value_20 == 1) {
            text_4 = pointer_2[12];
            if (text_4) {
                if (!strncmp(s1, "mods/", 5u)) {
                    text_5 = (char *)folder_names_4[value_4];
                    value_14 = strlen(text_5);
                    if (value_14 >= 4) {
                        value_15 = (int64)&text_5[value_14 - 4];
                        if (!value_6((char *)value_15, ".asi") || !value_6((char *)value_15, ".dll"))
                            snprintf(text_4 + 552, 0x60u, "%s", text_5);
                    }
                }
            }
        }
        value_16 = strncasecmp(s1, "scripts/lib/", 0xCu);
        text_6 = (char *)&data_d2228;
        if (!value_16) {
            value_17 = strlen(haystack);
            text_6 = (char *)&data_d2228;
            if (value_17 >= 4) {
                value_18 = value_6((char *)&buf[118] + value_17, ".lua");
                text_6 = (char *)&data_d2228;
                if (!value_18)
                    text_6 = "mods/";
            }
        }
        snprintf(file, 0xC1u, "%s%s", text_6, haystack);
        is_useless_2 = is_useless(haystack);
        value_3 = value_6;
        value_5 = value_22;
        if (!is_useless_2)
            mods_note(pointer_2, s, file, (int64)&buf[60]);
    LABEL_4:
        ++value_4;
    } while (value_5 != value_4);
    folder_names_2 = folder_names_4;
    if ((int)value_5 > 0) {
        value_19 = 0;
        do
            free(folder_names_2[value_19++]);
        while (value_5 != value_19);
    }
LABEL_46:
    free(folder_names_2);
}

int64 need_machine(const char *text_1) {
    int value_1;
    uint64 value_2;
    int64 result;
    char *text_2;
    char *text_3;
    char *text_4;

    text_2 = &text_1[5 * (strncasecmp(text_1, "mods/", 5u) == 0)];
    value_1 = strncasecmp(text_2, "scripts/", 8u);
    text_3 = text_2 + 8;
    if (!value_1 && !strncasecmp(text_3, "lib/", 4u))
        return 0xFFFFFFFFLL;
    value_2 = strlen(text_2);
    if (value_2 >= 5 && !strcasecmp(&text_2[value_2 - 5], ".luau")) {
        if (value_1)
            return (uint32) - (strncasecmp(text_2, "packages/", 9u) != 0);
        else
            return 0;
    } else {
        result = 0xFFFFFFFFLL;
        if (!value_1) {
            text_4 = strchr(text_3, 47);
            result = 0xFFFFFFFFLL;
            if (text_4)
                return strcasecmp(text_4, "/main.lua") != 0 ? -1 : 1;
        }
    }
    return result;
}

int64 is_mod_file(char *s1) {
    uint32 value_1;
    uint64 value_2;
    char *text_1;
    char *text_2;
    char *text_3;
    char *text_4;

    if (!strncasecmp(s1, "mods/", 5u)) {
        text_3 = s1 + 5;
    } else if (!strncasecmp(s1, "plugins/", 8u)) {
        text_3 = s1 + 8;
    } else {
        value_1 = 0;
        if (strncasecmp(s1, "packages/", 9u))
            return value_1;
        text_1 = strchr(s1 + 9, 47);
        if (!text_1)
            return value_1;
        text_2 = text_1;
        if (strncasecmp(text_1, "/plugins/", 9u))
            return value_1;
        text_3 = text_2 + 9;
    }
    value_1 = 0;
    if (!strchr(text_3, 47)) {
        value_2 = strlen(text_3);
        if (value_2 >= 4) {
            text_4 = &text_3[value_2 - 4];
            return !strcasecmp(text_4, ".asi") || strcasecmp(text_4, ".dll") == 0;
        }
    }
    return value_1;
}

int suspected(char *s2) {
    int value_1;
    char dest[296];
    uint64 src[42];

    if (!suspected_known) {
        suspected_known = 1;
        cfg_load(&g_suspects, "/data/leonida/mods/thirdparty/.goodloader/suspects.txt");
    }
    value_1 = 0;
    if (!(uint32)cfg_line((int64 *)&g_suspects, 0, src))
        return 0;
    do {
        if (cfg_same((char *)&src[2], s2)) {
            memcpy(dest, src, sizeof(dest));
            value_1 = 1;
        }
    } while ((uint32)cfg_line((int64 *)&g_suspects, src[1], src));
    if (value_1)
        return atoi(&dest[112]);
    else
        return 0;
}

int64 mod_crashed(void *mod_2, const char *text, const char *text_1) {
    Vec256 vector_1, vector_2, vector_3;
    int64 value_1, value_2, value_3;
    int128 wide_1, wide_2;
    char *text_2;
    char *text_3;
    char *text_4;
    int *pointer_1;
    char buffer_1[160];
    uint128 buffer_2[3];
    char s[16];
    char *text_5;
    char *text_6;

    text_2 = text;
    value_2 = 0;
    *(uint128 *)s = 0u;
    value_3 = time(0);
    value_1 = 0;
    wide_1 = 0u;
    memset(&vector_1, 0, sizeof(vector_1));
    localtime_r(&value_3, &vector_1);
    strftime(s, 0x18u, "%Y-%m-%d %H:%M", &vector_1);
    snprintf(buffer_1, 0xA0u, "%s, %s", s, text_1);
    mod_set(mod_2, 4, "%s", buffer_1);
    switches_read();
    if (!(uint32)((int64 (*)())cfg_set)(&buf, mod_2, "crashed", buffer_1, 0.0)) {
        if (int_6a0760) {
        LABEL_4:
            text_3 = "what is there cannot be read";
            say_for(0, "switches: could not write /data/leonida/mods/thirdparty/switches.cfg: %s", "what is there cannot be read");
            goto LABEL_5;
        }
        if ((uint32)replace_file("/data/leonida/mods/thirdparty/switches.cfg", buf, n)) {
            if (int_6a0760)
                goto LABEL_4;
            pointer_1 = __error();
            text_3 = strerror(*pointer_1);
            say_for(0, "switches: could not write /data/leonida/mods/thirdparty/switches.cfg: %s", text_3);
            if (text_3)
                goto LABEL_5;
        } else {
            int_6a2778 = 0;
        }
        say_for(mod_2, "%s: %s. %s", text, text_1, "It is switched off (crashed) in switches.cfg; to try it again write on there");
        return notice("%s %s and is switched off now.\nTo try it again, switch it on in /data/leonida/mods/thirdparty/switches.cfg",
                      (char *)mod_2, text);
    }
    text_3 = "no memory";
LABEL_5:
    if (int_6a2778 != 32) {
        text_6 = text_1;
        text_5 = text;
        snprintf(&g_unwritten[256 * (int64)int_6a2778], 0x60u, "%s", (char *)mod_2);
        text_4 = &g_unwritten[256 * (int64)int_6a2778++ + 96];
        snprintf(text_4, 0xA0u, "%s", buffer_1);
        if (stat("/data/leonida/mods/thirdparty/switches.cfg", &vector_2)) {
            wide_2 = 0u;
            memset(buffer_2, 0, 40);
            memset(&vector_3, 0, sizeof(vector_3));
            memset(&vector_2, 0, sizeof(vector_2));
        }
        text_2 = text_5;
        text_1 = text_6;
        block_6a27d8 = *(Vec256 *)((char *)buffer_2 + 8);
        data_6a27c0 = wide_2;
        data_6a27d0 = buffer_2[0];
        data_6a27a0 = vector_3;
        data_6a2780 = vector_2;
    }
    say_for(mod_2, "%s: %s. %s", text_2, text_1,
            "It stays off as long as GoodLoader runs, and no longer: switches.cfg could not be written");
    return notice(
        "%s %s. It is off only until GoodLoader is started again: /data/leonida/mods/thirdparty/switches.cfg could not be written (%s).\n"
        "Take the mod out of its folder, or make room and write \"%s = off\" there",
        (char *)mod_2, text_2, text_3, (char *)mod_2);
}

extern Vec256 ymmword_6702B8;

int64 mods_take(void) {
    int64 result, value_2, current_g_code_count_2, value_17;
    int current_g_code_count, value_3, value_16, current_g_code_count_3;
    uint64 value_1;
    char value_4, value_5, value_7, value_10, value_11, value_12;
    bool value_6;
    uint8 value_8, value_9, value_13, value_14, value_15;
    float amount_1;
    char *text_1;
    char *text_2;
    int *pointer_1;
    char *mod;
    char *text_3;
    char *text_4;

    result = LOW32(ymmword_6702B8.m256_f32[4]);
    amount_1 = ymmword_6702B8.m256_f32[4];
    if (LOW32(ymmword_6702B8.m256_f32[4])) {
        current_g_code_count = g_code_count;
        value_1 = 0;
        do {
            if (current_g_code_count > 0) {
                current_g_code_count_3 = current_g_code_count;
                text_1 = (char *)&data_6b2f31;
                value_2 = 0;
                value_17 = 48 * value_1;
                current_g_code_count_2 = (uint32)current_g_code_count;
                while (1) {
                    value_3 = 0;
                    value_4 = *((uint8 *)&g_code + 100 * value_2);
                    if (value_4) {
                        text_2 = text_1;
                        pointer_1 = &g_run[48 * value_1 + 108];
                        while (1) {
                            value_5 = value_4;
                            if (value_4 == 92)
                                value_5 = 47;
                            value_6 = (uint8)(value_4 - 65) < 0x1Au;
                            value_7 = *(uint8 *)pointer_1;
                            value_8 = value_4 | 0x20;
                            if (!value_6)
                                value_8 = value_5;
                            value_9 = value_7 - 65;
                            value_10 = value_7 | 0x20;
                            if (value_7 == 92)
                                value_7 = 47;
                            value_6 = value_9 < 0x1Au;
                            value_11 = value_10;
                            if (!value_6)
                                value_11 = value_7;
                            if (value_8 != value_11)
                                break;
                            value_4 = *text_2;
                            pointer_1 = (int *)((char *)pointer_1 + 1);
                            ++text_2;
                            if (!value_4)
                                goto LABEL_20;
                        }
                        value_3 = value_8;
                    } else {
                        pointer_1 = &g_run[48 * value_1 + 108];
                    }
                LABEL_20:
                    value_12 = *(uint8 *)pointer_1;
                    value_13 = *(uint8 *)pointer_1 - 65;
                    value_14 = *(uint8 *)pointer_1 | 0x20;
                    if (value_12 == 92)
                        value_12 = 47;
                    value_6 = value_13 < 0x1Au;
                    value_15 = value_14;
                    if (!value_6)
                        value_15 = value_12;
                    result = value_15;
                    if (value_3 == value_15)
                        break;
                    ++value_2;
                    text_1 += 100;
                    if (value_2 == current_g_code_count_2)
                        goto LABEL_26;
                }
                result = *((int *)&g_code + 25 * value_2 + 24);
                value_16 = g_run[value_17 + 132];
                if (value_16 == 1) {
                    result *= 664;
                    if (!*(uint32 *)&((char *)&g_mods)[result + 648]) {
                        result += (int64) & ((char *)&g_mods)[648];
                        *(uint32 *)result = 2;
                    }
                LABEL_26:
                    current_g_code_count = current_g_code_count_3;
                    goto LABEL_32;
                }
                current_g_code_count = current_g_code_count_3;
                if (value_16 == 2) {
                    mod = &((char *)&g_mods)[664 * result];
                    text_3 = strrchr((char *)&g_run[48 * value_1 + 108], 47);
                    text_4 = text_3 + 1;
                    if (!text_3)
                        text_4 = (char *)&g_run[48 * value_1 + 108];
                    mod_set(mod, 3, "%s: %s", text_4, (char *)&g_run[value_17 + 133]);
                    result = LOW32(ymmword_6702B8.m256_f32[4]);
                    current_g_code_count = g_code_count;
                    amount_1 = ymmword_6702B8.m256_f32[4];
                }
            }
        LABEL_32:
            if (value_1 > 0x1E)
                break;
            result = LOW32(amount_1);
            ++value_1;
        } while (value_1 < LOW32(amount_1));
    }
    return result;
}

char *mod_of_data(char *s) {
    int value_1;
    int64 value_2, value_3;
    char *text_1;
    char *text_2;
    char *i;
    char *text_3;
    char *result;
    char sa[128];

    if (!strncasecmp(s, "mods/scripts/", 0xDu)) {
        text_1 = s + 12;
    } else {
        text_1 = strchr(s, 47);
        if (!text_1)
            return 0;
    }
    text_2 = text_1 + 1;
    value_1 = strcspn(text_2, "/");
    i = 0;
    snprintf(sa, 0x60u, "%.*s", value_1, text_2);
    value_2 = (uint32)int_6a0748;
    if (int_6a0748 > 0) {
        i = g_mods;
        while (!(uint32)cfg_same(i, sa)) {
            i += 664;
            if (!--value_2) {
                i = 0;
                break;
            }
        }
    }
    text_3 = strrchr(sa, 46);
    if (!i && text_3) {
        *text_3 = 0;
        value_3 = (uint32)int_6a0748;
        if (int_6a0748 > 0) {
            for (i = g_mods; !(uint32)cfg_same(i, sa); i += 664) {
                if (!--value_3)
                    return 0;
            }
            goto LABEL_18;
        }
        return 0;
    }
    if (!i)
        return 0;
LABEL_18:
    result = 0;
    if (*((uint32 *)i + 164))
        return i;
    return result;
}

char *left_out(int64 arg_1) {
    int64 current_g_left_out_1;
    char *i;

    current_g_left_out_1 = (uint32)g_left_out_1;
    if (g_left_out_1 <= 0)
        return 0;
    for (i = (char *)g_left_out_0; strcasecmp(i, (char *)arg_1); i += 296) {
        if (!--current_g_left_out_1)
            return 0;
    }
    return (char *)i;
}

int64 only_runs(int64 arg_1, uint64 arg_2) {
    int64 page_tables_2, value_1;
    bool value_2;
    char buffer_1[40];

    *(uint64 *)buffer_1 = 0;
    g_page_marks = 0;
    page_tables_2 = page_tables(arg_1);
    if (!page_tables_2) {
        value_2 = 0;
        return value_2 & (uint8)((uint8)(HIGH8(g_page_marks) & 4) >> 2);
    }
    if ((uint32)kernel_copyout(page_tables_2 + 8 * ((arg_2 >> 39) & 0x1FF), buffer_1, 8))
        goto LABEL_13;
    value_1 = *(uint64 *)buffer_1;
    if ((buffer_1[0] & 1) == 0)
        goto LABEL_13;
    g_page_marks |= *(uint64 *)buffer_1 & 0x8400000000000000LL;
    if (buffer_1[0] < 0)
        goto LABEL_14;
    if ((uint32)kernel_copyout(KERNEL_ADDRESS_DMAP_BASE + (*(uint64 *)buffer_1 & 0xFFFFFFFFFF000LL) + 8 * ((arg_2 >> 30) & 0x1FF), buffer_1,
                               8))
        goto LABEL_13;
    value_1 = *(uint64 *)buffer_1;
    if ((buffer_1[0] & 1) == 0)
        goto LABEL_13;
    g_page_marks |= *(uint64 *)buffer_1 & 0x8400000000000000LL;
    if (buffer_1[0] < 0)
        goto LABEL_14;
    if ((uint32)kernel_copyout(KERNEL_ADDRESS_DMAP_BASE + (*(uint64 *)buffer_1 & 0xFFFFFFFFFF000LL) + 8LL * (((uint32)arg_2 >> 21) & 0x1FF),
                               buffer_1, 8) ||
        (value_1 = *(uint64 *)buffer_1, (buffer_1[0] & 1) == 0)) {
    LABEL_13:
        value_1 = 0;
        goto LABEL_14;
    }
    g_page_marks |= *(uint64 *)buffer_1 & 0x8400000000000000LL;
    if (buffer_1[0] >= 0) {
        if (!(uint32)kernel_copyout(KERNEL_ADDRESS_DMAP_BASE + (*(uint64 *)buffer_1 & 0xFFFFFFFFFF000LL) +
                                        8LL * (((uint32)arg_2 >> 12) & 0x1FF),
                                    (int64)buffer_1, 8)) {
            value_1 = *(uint64 *)buffer_1;
            if ((buffer_1[0] & 1) != 0) {
                g_page_marks |= *(uint64 *)buffer_1 & 0x8400000000000000LL;
                goto LABEL_14;
            }
        }
        goto LABEL_13;
    }
LABEL_14:
    value_2 = value_1 != 0;
    return value_2 & (uint8)((uint8)(HIGH8(g_page_marks) & 4) >> 2);
}

int64 has_prologue(int64 arg_1, int64 arg_2, int64 arg_3) {
    uint32 value_1, value_2, value_3;
    int64 value_4, value_5;
    int value_6;
    int16 value_7;

    // Never set in the original either: leftovers of the registers.
    value_4 = 0;
    value_5 = 0;
    value_7 = 0;
    value_6 = 0;
    if ((uint32)mdbg_copyout(arg_1, arg_2, &value_6, 6)) {
        value_1 = getpid();
        value_2 = 0;
        if (g_own_known) {
            value_3 = value_1;
            if (kernel_get_ucred_authid(value_1) != g_own_authid) {
                kernel_set_ucred_authid(value_3, g_own_authid, value_4);
                kernel_set_ucred_caps(value_3, &g_own_caps, value_5);
            }
        }
    } else {
        return (*(uint32 *)arg_3 ^ value_6 | (uint16)(AT(uint16, arg_3, 4) ^ value_7)) == 0;
    }
    return value_2;
}

int64 tell_time(int64 text) {
    uint8 tp[24];

    clock_gettime(4, tp);
    return say("time: %s, %llu ms after the game was opened\n");
}

int64 turn_on(int64 arg_1, int64 arg_2, int64 arg_3) {
    uint32 value_1, value_4, value_5;
    int64 value_2, value_3, value_6, value_7, text;
    uint64 buffer_1[6];

    // Never set in the original either: leftovers of the registers.
    value_6 = 0;
    value_7 = 0;
    value_1 = -1;
    value_2 = AT(uint64, g_game, 680);
    text = value_2;
    if (AT(uint64, arg_3, 408)) {
        value_3 = AT(uint64, g_game, 672);
        buffer_1[0] = 0;
        if ((uint32)mdbg_copyout(arg_1, value_3, buffer_1, 8)) {
            value_4 = getpid();
            if (g_own_known) {
                value_5 = value_4;
                if (kernel_get_ucred_authid(value_4) != g_own_authid) {
                    kernel_set_ucred_authid(value_5, g_own_authid, value_6);
                    kernel_set_ucred_caps(value_5, &g_own_caps, value_7);
                }
            }
        } else if (buffer_1[0] == value_2 && !(uint32)mem_write(arg_1, arg_2 + 416, &text, 8u)) {
            return (uint32) - ((uint32)slot_put((uint32)arg_1, AT(uint64, g_game, 672), AT(uint64, arg_3, 408) + arg_2) != 0);
        }
    }
    return value_1;
}

#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/goodloader/mods.s.
int64 modnext(uint32 arg_1, uint32 arg_2, int64 arg_3, int64 arg_4) {
    return sys_fanotify_init(arg_1, arg_2);
}
#endif

// clang-format off
int64 modstat(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4)
{
  int64 result;

  result = 301;
  __asm__ volatile("syscall");
  return result;
}
// clang-format on

// clang-format off
int64 modfnext(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4)
{
  int64 result;

  result = 302;
  __asm__ volatile("syscall");
  return result;
}
// clang-format on

#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/goodloader/mods.s.
int64 sys_modfind(int arg_1, const char *text_1, void *pointer_1, int *pointer_2, int arg_2) {
    return sys_name_to_handle_at(arg_1, text_1, pointer_1, pointer_2, arg_2);
}
#endif

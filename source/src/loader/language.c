// ============================================================================
//  Language
//  Loads language.json and hands the translations to the menu.
//
//  In this file:
//    Translations                                 1
//    Built Again For Game 1.003.001               1
// ============================================================================

#include "functions.h"

// ============================================================================
//  Translations
// ============================================================================

// Reads and parses language.json and writes the translations for the menu.
int64 load_language_file(uint32 arg_1, uint64 *pointer_1, uint32 *pointer_2) {
    uint64 malloc_thunk_3, value_3, value_5, value_6, value_8, value_11, value_14, value_15, value_16, value_30, value_38, value_41,
        value_47, value_48;
    uint64 value_56, value_60;
    int value_1, value_4, json_parse_string_2, json_parse_string_3, value_17, value_19, value_21, value_24, value_26, value_31, value_33,
        value_35, value_39, value_40;
    int value_49, value_51, value_57, value_59;
    uint32 value_2, value_12, value_28, value_29, value_42, value_44, value_45, value_58, value_63;
    int64 value_7, value_10, value_13, json_parse_string_4, j, value_25, value_27, value_32, value_43, value_46, value_50, value_52,
        value_53, value_54;
    int64 value_55, value_61, value_62, json_parse_string_5;
    bool value_9;
    uint8 value_18, value_20, value_22, value_23, value_64;
    char value_34, value_37;
    BOOL value_36;
    uint64 *current_language_text_buffer;
    uint32 *pointer_3;
    uint32 *pointer_4;
    void *malloc_thunk_2;
    uint32 *malloc_thunk_4;
    uint8 *malloc_thunk_5;
    uint8 *current_json_parse_cursor;
    uint8 *pointer_5;
    uint8 *pointer_6;
    uint8 *pointer_7;
    char *text_1;
    char *i;
    uint8 *pointer_8;
    char *text_2;
    uint8 *pointer_9;
    char *text_3;
    char *text_4;
    char *text_5;
    char *text_6;
    char *text_7;
    char *text_8;
    char *text_9;
    char *text_10;
    char *text_11;
    char *text_12;
    uint8 *pointer_10;
    uint32 *pointer_11;
    char *text_13;
    char buffer_1[704];
    uint32 *pointer_12;
    uint8 *pointer_13;
    uint64 *pointer_14;
    char *text_14;
    char *s;
    char *text_15;
    char *haystack;
    void *ptr_;

    current_language_text_buffer = pointer_1;
    create_data_folders();
    move_file_to_folder("/data/leonida/language.json", "/data/leonida/lang/language.json", buffer_1);
    if (buffer_1[0])
        log_line(buffer_1);
    pointer_3 = fopen("/data/leonida/lang/language.json", "rb");
    if (!pointer_3)
        return (uint32) - *__error();
    pointer_4 = pointer_3;
    malloc_thunk_2 = (void *)malloc_thunk(2097153);
    malloc_thunk_3 = (uint64)malloc_thunk_2;
    if (!malloc_thunk_2) {
        fclose(pointer_4);
        value_2 = -12;
    LABEL_11:
        free_thunk(malloc_thunk_3);
        return value_2;
    }
    pointer_12 = pointer_2;
    value_60 = fread(malloc_thunk_2, 1u, 0x200001u, pointer_4);
    if (__isthreaded)
        value_1 = ferror(pointer_4);
    else
        value_1 = (pointer_4[4] >> 6) & 1;
    fclose(pointer_4);
    value_2 = -5;
    if (value_1)
        goto LABEL_11;
    value_3 = value_60;
    if (value_60 >= 0x200001) {
        free_thunk(malloc_thunk_3);
        log_printf("helper: /data/leonida/lang/language.json over %u bytes: not read");
        return (uint32)-27;
    }
    value_4 = 0x100000;
    if (arg_1 < 0x100000)
        value_4 = arg_1;
    malloc_thunk_4 = (uint32 *)malloc_thunk(2 * value_60 + 196610);
    if (malloc_thunk_4) {
        value_5 = value_3;
        value_6 = malloc_thunk_3 + value_3;
        malloc_thunk_5 = (uint8 *)malloc_thunk_3;
        json_parse_cursor = malloc_thunk_3;
        language_text_count = 0;
        json_parse_end = value_6;
        if (value_5 >= 3) {
            malloc_thunk_5 = (uint8 *)malloc_thunk_3;
            if (!(*(uint16 *)malloc_thunk_3 ^ 0xBBEF | AT(uint8, malloc_thunk_3, 2) ^ 0xBF)) {
                malloc_thunk_5 = (uint8 *)(malloc_thunk_3 + 3);
                json_parse_cursor = malloc_thunk_3 + 3;
            }
        }
        pointer_14 = pointer_1;
        if ((uint64)malloc_thunk_5 < value_6) {
            value_7 = 0x100002600LL;
            while (1) {
                value_8 = (uint8)*malloc_thunk_5;
                if (value_8 > 0x20 || !_bittest64(&value_7, value_8))
                    break;
                json_parse_cursor = (int64)++malloc_thunk_5;
                if (malloc_thunk_5 == (uint8 *)value_6) {
                    malloc_thunk_5 = (uint8 *)value_6;
                    goto LABEL_132;
                }
            }
        }
        if ((uint64)malloc_thunk_5 >= value_6)
            goto LABEL_132;
        value_9 = *malloc_thunk_5 == 123;
        current_json_parse_cursor = malloc_thunk_5 + 1;
        json_parse_cursor = (int64)(malloc_thunk_5 + 1);
        if (!value_9)
            goto LABEL_131;
        value_63 = value_4;
        value_10 = 0x100002600LL;
        ptr_ = malloc_thunk_4;
        value_55 = (int64)malloc_thunk_4 + value_60 + 196609;
        if ((uint64)current_json_parse_cursor < value_6) {
            while (1) {
                value_11 = (uint8)*current_json_parse_cursor;
                if (value_11 > 0x20 || !_bittest64(&value_10, value_11))
                    break;
                json_parse_cursor = (int64)++current_json_parse_cursor;
                if (current_json_parse_cursor == (uint8 *)value_6) {
                    current_json_parse_cursor = (uint8 *)value_6;
                    goto LABEL_38;
                }
            }
        }
        if ((uint64)current_json_parse_cursor >= value_6 || (value_12 = 0, *current_json_parse_cursor != 125)) {
        LABEL_38:
            pointer_5 = (uint8 *)0x30000LL + (uint64)malloc_thunk_4;
            value_13 = 0;
            value_62 = 0;
            value_57 = 0;
            value_58 = 0;
            pointer_13 = (uint8 *)malloc_thunk_4 + 196609;
            haystack = (char *)0x30000LL + (uint64)malloc_thunk_4;
            if ((uint64)current_json_parse_cursor >= value_6)
                goto LABEL_42;
            do {
            LABEL_39:
                value_14 = (uint8)*current_json_parse_cursor;
                if (value_14 > 0x20)
                    break;
                if (!_bittest64(&value_10, value_14))
                    break;
                json_parse_cursor = (int64)++current_json_parse_cursor;
            } while (current_json_parse_cursor != (uint8 *)value_6);
        LABEL_42:
            json_parse_string_2 = json_parse_string(pointer_5);
            malloc_thunk_5 = (uint8 *)json_parse_cursor;
            if (json_parse_string_2 < 0) {
                malloc_thunk_4 = (uint32 *)ptr_;
                goto LABEL_132;
            }
            malloc_thunk_4 = (uint32 *)ptr_;
            if (json_parse_cursor < value_6) {
                do {
                    value_15 = (uint8)*malloc_thunk_5;
                    if (value_15 > 0x20)
                        break;
                    if (!_bittest64(&value_10, value_15))
                        break;
                    json_parse_cursor = (int64)++malloc_thunk_5;
                } while (malloc_thunk_5 != (uint8 *)value_6);
            }
            if ((uint64)malloc_thunk_5 < value_6 && *malloc_thunk_5 == 58) {
                pointer_6 = malloc_thunk_5 + 1;
                json_parse_cursor = (int64)pointer_6;
                if ((uint64)pointer_6 < value_6) {
                    do {
                        value_16 = *pointer_6;
                        if (value_16 > 0x20)
                            break;
                        if (!_bittest64(&value_10, value_16))
                            break;
                        json_parse_cursor = (int64)++pointer_6;
                    } while (pointer_6 != (uint8 *)value_6);
                }
                text_15 = (char *)(value_55 + (uint32)value_13);
                json_parse_string_3 = json_parse_string((uint8 *)text_15);
                if (json_parse_string_3 < 0) {
                    malloc_thunk_5 = (uint8 *)json_parse_cursor;
                    malloc_thunk_4 = (uint32 *)ptr_;
                    goto LABEL_132;
                }
                pointer_5 = (uint8 *)haystack;
                json_parse_string_4 = (uint32)json_parse_string_3;
                malloc_thunk_4 = (uint32 *)ptr_;
                value_61 = value_13;
                value_17 = -2128831035;
                value_18 = *haystack;
                if (*haystack) {
                    pointer_7 = pointer_13;
                    text_1 = text_15;
                    do {
                        value_17 = 16777619 * (value_17 ^ value_18);
                        value_18 = *pointer_7++;
                    } while (value_18);
                } else {
                    text_1 = text_15;
                }
                for (i = text_1;; ++i) {
                    value_19 = (uint8)*i;
                    if (value_19 == 60) {
                        LOW8(value_19) = 40;
                    } else if (value_19 == 62) {
                        LOW8(value_19) = 41;
                    } else if (!*i) {
                        value_20 = *pointer_5;
                        if (*text_1) {
                            value_21 = -2128831035;
                            value_64 = *pointer_5;
                            if (value_20) {
                                pointer_8 = pointer_13;
                                value_22 = value_20;
                                do {
                                    value_21 = 16777619 * (value_21 ^ value_22);
                                    value_22 = *pointer_8++;
                                } while (value_22);
                            }
                            for (j = 0; j != 32; ++j) {
                                text_2 = language_pointer_a35d10[j];
                                value_23 = *text_2;
                                if (*text_2) {
                                    pointer_9 = (uint8 *)(text_2 + 1);
                                    value_24 = -2128831035;
                                    do {
                                        value_24 = 16777619 * (value_24 ^ value_23);
                                        value_23 = *pointer_9++;
                                    } while (value_23);
                                    if (value_21 == value_24)
                                        goto LABEL_86;
                                } else if (value_21 == -2128831035) {
                                    goto LABEL_86;
                                }
                            }
                            json_parse_string_5 = json_parse_string_4;
                            text_3 = strstr((char *)pointer_5, "Gamers"); // LEOSTRIP: the built text is aGamers in exact/loader/data.s
                            LOW32(json_parse_string_4) = json_parse_string_5;
                            pointer_5 = (uint8 *)haystack;
                            malloc_thunk_4 = (uint32 *)ptr_;
                            if (!text_3) {
                                text_4 = strstr(haystack, "GoodFeelings");
                                LOW32(json_parse_string_4) = json_parse_string_5;
                                pointer_5 = (uint8 *)haystack;
                                malloc_thunk_4 = (uint32 *)ptr_;
                                if (!text_4) {
                                    text_5 = strstr(haystack, "goodfeelings");
                                    LOW32(json_parse_string_4) = json_parse_string_5;
                                    pointer_5 = (uint8 *)haystack;
                                    malloc_thunk_4 = (uint32 *)ptr_;
                                    if (!text_5) {
                                        text_6 = strstr(haystack, "http://");
                                        LOW32(json_parse_string_4) = json_parse_string_5;
                                        pointer_5 = (uint8 *)haystack;
                                        malloc_thunk_4 = (uint32 *)ptr_;
                                        if (!text_6) {
                                            text_7 = strstr(haystack, "https://");
                                            LOW32(json_parse_string_4) = json_parse_string_5;
                                            pointer_5 = (uint8 *)haystack;
                                            malloc_thunk_4 = (uint32 *)ptr_;
                                            if (!text_7) {
                                                text_8 = strstr(haystack, "discord.gg/");
                                                LOW32(json_parse_string_4) = json_parse_string_5;
                                                pointer_5 = (uint8 *)haystack;
                                                malloc_thunk_4 = (uint32 *)ptr_;
                                                if (!text_8) {
                                                    text_9 = strstr(haystack, "www.");
                                                    LOW32(json_parse_string_4) = json_parse_string_5;
                                                    pointer_5 = (uint8 *)haystack;
                                                    malloc_thunk_4 = (uint32 *)ptr_;
                                                    if (!text_9) {
                                                        value_32 = 0;
                                                        while (1) {
                                                            value_54 = value_32;
                                                            s = language_pointer_a35e10[value_32];
                                                            text_10 = strstr((char *)pointer_5, s);
                                                            pointer_5 = (uint8 *)haystack;
                                                            text_14 = text_10;
                                                            if (text_10) {
                                                                text_11 = text_14;
                                                                value_56 = strlen(s);
                                                                value_59 = 0;
                                                                do {
                                                                    if (text_11 == haystack ||
                                                                        (value_34 = *(text_11 - 1), value_33 = 0, value_34 != 95) &&
                                                                            (uint8)(value_34 - 58) <= 0xF5u &&
                                                                            (uint8)((value_34 & 0xDF) - 91) <= 0xE5u) {
                                                                        value_33 = (uint8)((text_11[value_56] & 0xDF) - 91) < 0xE6u &&
                                                                                   (uint8)(text_11[value_56] - 58) < 0xF6u &&
                                                                                   text_11[value_56] != 95;
                                                                    }
                                                                    value_59 += value_33;
                                                                    text_11 = strstr(&text_11[value_56], s);
                                                                } while (text_11);
                                                                text_12 = strstr(text_15, s);
                                                                value_35 = 0;
                                                                while (text_12) {
                                                                    if (text_12 == text_15 ||
                                                                        (value_37 = *(text_12 - 1), value_36 = 0, value_37 != 95) &&
                                                                            (uint8)(value_37 - 58) <= 0xF5u &&
                                                                            (uint8)((value_37 & 0xDF) - 91) <= 0xE5u) {
                                                                        value_36 = (uint8)((text_12[value_56] & 0xDF) - 91) < 0xE6u &&
                                                                                   (uint8)(text_12[value_56] - 58) < 0xF6u &&
                                                                                   text_12[value_56] != 95;
                                                                    }
                                                                    LOW32(text_14) = value_36 + value_35;
                                                                    text_12 = strstr(&text_12[value_56], s);
                                                                    value_35 = (int)text_14;
                                                                }
                                                                malloc_thunk_4 = (uint32 *)ptr_;
                                                                pointer_5 = (uint8 *)haystack;
                                                                LOW32(json_parse_string_4) = json_parse_string_5;
                                                                if (value_59 != value_35)
                                                                    break;
                                                            }
                                                            value_32 = value_54 + 1;
                                                            if (value_54 == 14) {
                                                                malloc_thunk_4 = (uint32 *)ptr_;
                                                                value_25 = value_62;
                                                                LOW32(json_parse_string_4) = json_parse_string_5;
                                                                text_1 = text_15;
                                                                goto LABEL_87;
                                                            }
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        LABEL_86:
                            text_1 = text_15;
                            value_25 = value_62;
                            value_26 = value_57 + 1;
                            *text_15 = 0;
                            value_57 = value_26;
                            language_text_count = value_26;
                        LABEL_87:
                            value_20 = value_64;
                        } else {
                            value_25 = value_62;
                        }
                        if (value_20 == 95)
                            *text_1 = 0;
                        if ((uint32)value_25 > 0x3FFF) {
                            value_29 = value_61;
                        } else {
                            value_27 = (uint32)value_25;
                            value_28 = value_58;
                            value_25 = (uint32)(value_25 + 1);
                            value_27 *= 3;
                            malloc_thunk_4[value_27] = value_17;
                            value_29 = value_61;
                            malloc_thunk_4[value_27 + 1] = value_28;
                            value_58 = value_28 + 1;
                            malloc_thunk_4[value_27 + 2] = value_29;
                        }
                        current_json_parse_cursor = (uint8 *)json_parse_cursor;
                        value_62 = value_25;
                        if (json_parse_cursor < value_6) {
                            do {
                                value_30 = (uint8)*current_json_parse_cursor;
                                if (value_30 > 0x20)
                                    break;
                                if (!_bittest64(&value_10, value_30))
                                    break;
                                json_parse_cursor = (int64)++current_json_parse_cursor;
                            } while (current_json_parse_cursor != (uint8 *)value_6);
                        }
                        if ((uint64)current_json_parse_cursor < value_6) {
                            value_31 = (uint8)*current_json_parse_cursor;
                            if (value_31 == 44) {
                                ++current_json_parse_cursor;
                                value_13 = value_29 + (uint32)json_parse_string_4 + 1;
                                json_parse_cursor = (int64)current_json_parse_cursor;
                                if ((uint64)current_json_parse_cursor >= value_6)
                                    goto LABEL_42;
                                goto LABEL_39;
                            }
                            if (value_31 == 125) {
                                value_12 = value_62;
                                goto LABEL_126;
                            }
                        }
                    LABEL_131:
                        malloc_thunk_5 = current_json_parse_cursor;
                        break;
                    }
                    *i = value_19;
                }
            }
        LABEL_132:
            value_39 = 1;
            if (value_60) {
                value_40 = 1;
                if (malloc_thunk_3 < (uint64)malloc_thunk_5) {
                    value_41 = malloc_thunk_3 + 1;
                    do {
                        ++value_40;
                        if (*(uint8 *)(value_41 - 1) == 10)
                            value_40 = 1;
                        value_39 += *(uint8 *)(value_41 - 1) == 10;
                        if (value_41 >= (uint64)malloc_thunk_5)
                            break;
                    } while (value_41++ < value_6);
                }
            }
            free_thunk(malloc_thunk_4);
            free_thunk(malloc_thunk_3);
            log_printf("helper: /data/leonida/lang/language.json: not valid JSON at line %d, column %d (menu stays English)");
            value_2 = -86;
            goto LABEL_140;
        }
    LABEL_126:
        pointer_10 = current_json_parse_cursor + 1;
        json_parse_cursor = (int64)pointer_10;
        if ((uint64)pointer_10 < value_6) {
            while (1) {
                value_38 = *pointer_10;
                if (value_38 > 0x20 || !_bittest64(&value_10, value_38))
                    break;
                json_parse_cursor = (int64)++pointer_10;
                if (pointer_10 == (uint8 *)value_6)
                    goto LABEL_145;
            }
        }
        malloc_thunk_5 = pointer_10;
        if ((uint64)pointer_10 < value_6)
            goto LABEL_132;
    LABEL_145:
        value_42 = value_12;
        qsort(malloc_thunk_4, value_12, 0xCu, compare_int_pairs);
        if (value_42) {
            value_43 = *(uint8 *)(value_55 + malloc_thunk_4[2]) != 0;
            if (value_42 == 1) {
                value_44 = value_63;
            } else {
                value_44 = value_63;
                value_52 = 3;
                do {
                    if (malloc_thunk_4[value_52] != malloc_thunk_4[value_52 - 3] && *(uint8 *)(value_55 + malloc_thunk_4[value_52 + 2])) {
                        value_53 = (uint32)value_43;
                        value_43 = (uint32)(value_43 + 1);
                        value_53 *= 3;
                        malloc_thunk_4[value_53 + 2] = malloc_thunk_4[value_52 + 2];
                        *(uint64 *)&malloc_thunk_4[value_53] = *(uint64 *)&malloc_thunk_4[value_52];
                    }
                    value_52 += 3;
                } while (3LL * value_42 != value_52);
            }
            value_45 = 8 * value_43 + 8;
            value_61 = value_43;
            if (value_45 <= value_44) {
                if ((uint32)value_61) {
                    value_46 = 0;
                    value_62 = 8LL * (uint32)value_61;
                    text_15 = (char *)value_63;
                    pointer_11 = (uint32 *)((char *)ptr_ + 8);
                    while (1) {
                        text_13 = (char *)(value_55 + *pointer_11);
                        value_60 = (uint64)pointer_11;
                        value_47 = strlen(text_13);
                        if (value_47 + value_45 + 1 > (uint64)text_15)
                            goto LABEL_157;
                        value_48 = value_47 + 1;
                        memcpy((char *)&language_text_buffer + value_45, text_13, value_48);
                        value_49 = value_46;
                        value_46 += 8;
                        value_50 = value_49 & 0xFFFFFFF8;
                        pointer_11 = (uint32 *)(value_60 + 12);
                        *(int *)((char *)&language_text_buffer + value_50 + 8) = *(uint32 *)(value_60 - 8);
                        *(int *)((char *)&language_text_buffer + value_50 + 12) = value_45;
                        value_45 += value_48;
                        if (value_62 == value_46) {
                            malloc_thunk_4 = (uint32 *)ptr_;
                            value_51 = value_61;
                            goto LABEL_165;
                        }
                    }
                }
                goto LABEL_164;
            }
        } else if (arg_1 >= 8) {
            value_45 = 8;
        LABEL_164:
            malloc_thunk_4 = (uint32 *)ptr_;
            value_51 = 0;
        LABEL_165:
            current_language_text_buffer = pointer_14;
            value_2 = 0;
            language_text_buffer = value_51;
            language_int_37121f4 = value_45;
            *pointer_12 = value_45;
            goto LABEL_35;
        }
    LABEL_157:
        free_thunk(ptr_);
        free_thunk(malloc_thunk_3);
        log_printf("helper: /data/leonida/lang/language.json: translations need more than %u bytes (the limit): menu stays English");
        value_2 = -27;
    LABEL_140:
        current_language_text_buffer = pointer_14;
        goto LABEL_141;
    }
    value_2 = -12;
LABEL_35:
    free_thunk(malloc_thunk_4);
    free_thunk(malloc_thunk_3);
LABEL_141:
    if (language_text_count)
        log_printf(
            "helper: /data/leonida/lang/language.json: %u translation(s) without the menu's name (Leonida, Gamers...) left in English");
    *current_language_text_buffer = &language_text_buffer;
    return value_2;
}

// ============================================================================
//  Built Again For Game 1.003.001
// ============================================================================

// Reads and parses language.json and writes the translations for the menu.
int64 load_language_file_a1ac0(uint32 arg_1, uint64 *pointer_1, uint32 *pointer_2) {
    uint64 malloc_thunk_3, value_3, value_5, value_6, value_8, value_11, value_14, value_15, value_16, value_30, value_38, value_41,
        value_47, value_48;
    uint64 value_56, value_60;
    int value_1, value_4, json_parse_string_2, json_parse_string_3, value_17, value_19, value_21, value_24, value_26, value_31, value_33,
        value_35, value_39, value_40;
    int value_49, value_51, value_57, value_59;
    uint32 value_2, value_12, value_28, value_29, value_42, value_44, value_45, value_58, value_63;
    int64 value_7, value_10, value_13, json_parse_string_4, j, value_25, value_27, value_32, value_43, value_46, value_50, value_52,
        value_53, value_54;
    int64 value_55, value_61, value_62, json_parse_string_5;
    bool value_9;
    uint8 value_18, value_20, value_22, value_23, value_64;
    char value_34, value_37;
    BOOL value_36;
    uint64 *current_language_text_buffer_v1003;
    uint32 *pointer_3;
    uint32 *pointer_4;
    void *malloc_thunk_2;
    uint32 *malloc_thunk_4;
    uint8 *malloc_thunk_5;
    uint8 *current_json_parse_cursor_v1003;
    uint8 *pointer_5;
    uint8 *pointer_6;
    uint8 *pointer_7;
    char *text_1;
    char *i;
    uint8 *pointer_8;
    char *text_2;
    uint8 *pointer_9;
    char *text_3;
    char *text_4;
    char *text_5;
    char *text_6;
    char *text_7;
    char *text_8;
    char *text_9;
    char *text_10;
    char *text_11;
    char *text_12;
    uint8 *pointer_10;
    uint32 *pointer_11;
    char *text_13;
    char buffer_1[704];
    uint32 *pointer_12;
    uint8 *pointer_13;
    uint64 *pointer_14;
    char *text_14;
    char *s;
    char *text_15;
    char *haystack;
    void *ptr_;

    current_language_text_buffer_v1003 = pointer_1;
    create_data_folders_92cf0();
    move_file_to_folder_92a00("/data/leonida/language.json", "/data/leonida/lang/language.json", buffer_1);
    if (buffer_1[0])
        log_line_7ede0(buffer_1);
    pointer_3 = fopen("/data/leonida/lang/language.json", "rb");
    if (!pointer_3)
        return (uint32) - *__error();
    pointer_4 = pointer_3;
    malloc_thunk_2 = malloc_thunk(0x200001u);
    malloc_thunk_3 = (uint64)malloc_thunk_2;
    if (!malloc_thunk_2) {
        fclose(pointer_4);
        value_2 = -12;
    LABEL_11:
        free_thunk(malloc_thunk_3);
        return value_2;
    }
    pointer_12 = pointer_2;
    value_60 = fread(malloc_thunk_2, 1u, 0x200001u, pointer_4);
    if (__isthreaded)
        value_1 = ferror(pointer_4);
    else
        value_1 = (pointer_4[4] >> 6) & 1;
    fclose(pointer_4);
    value_2 = -5;
    if (value_1)
        goto LABEL_11;
    value_3 = value_60;
    if (value_60 >= 0x200001) {
        free_thunk(malloc_thunk_3);
        log_printf_7eef0("helper: /data/leonida/lang/language.json over %u bytes: not read");
        return (uint32)-27;
    }
    value_4 = 0x100000;
    if (arg_1 < 0x100000)
        value_4 = arg_1;
    malloc_thunk_4 = (uint32 *)malloc_thunk(2 * value_60 + 196610);
    if (malloc_thunk_4) {
        value_5 = value_3;
        value_6 = malloc_thunk_3 + value_3;
        malloc_thunk_5 = (uint8 *)malloc_thunk_3;
        json_parse_cursor_v1003 = malloc_thunk_3;
        language_text_count_v1003 = 0;
        json_parse_end_v1003 = value_6;
        if (value_5 >= 3) {
            malloc_thunk_5 = (uint8 *)malloc_thunk_3;
            if (!(*(uint16 *)malloc_thunk_3 ^ 0xBBEF | AT(uint8, malloc_thunk_3, 2) ^ 0xBF)) {
                malloc_thunk_5 = (uint8 *)(malloc_thunk_3 + 3);
                json_parse_cursor_v1003 = malloc_thunk_3 + 3;
            }
        }
        pointer_14 = pointer_1;
        if ((uint64)malloc_thunk_5 < value_6) {
            value_7 = 0x100002600LL;
            while (1) {
                value_8 = (uint8)*malloc_thunk_5;
                if (value_8 > 0x20 || !_bittest64(&value_7, value_8))
                    break;
                json_parse_cursor_v1003 = (int64)++malloc_thunk_5;
                if (malloc_thunk_5 == (uint8 *)value_6) {
                    malloc_thunk_5 = (uint8 *)value_6;
                    goto LABEL_132;
                }
            }
        }
        if ((uint64)malloc_thunk_5 >= value_6)
            goto LABEL_132;
        value_9 = *malloc_thunk_5 == 123;
        current_json_parse_cursor_v1003 = malloc_thunk_5 + 1;
        json_parse_cursor_v1003 = (int64)(malloc_thunk_5 + 1);
        if (!value_9)
            goto LABEL_131;
        value_63 = value_4;
        value_10 = 0x100002600LL;
        ptr_ = malloc_thunk_4;
        value_55 = (int64)malloc_thunk_4 + value_60 + 196609;
        if ((uint64)current_json_parse_cursor_v1003 < value_6) {
            while (1) {
                value_11 = (uint8)*current_json_parse_cursor_v1003;
                if (value_11 > 0x20 || !_bittest64(&value_10, value_11))
                    break;
                json_parse_cursor_v1003 = (int64)++current_json_parse_cursor_v1003;
                if (current_json_parse_cursor_v1003 == (uint8 *)value_6) {
                    current_json_parse_cursor_v1003 = (uint8 *)value_6;
                    goto LABEL_38;
                }
            }
        }
        if ((uint64)current_json_parse_cursor_v1003 >= value_6 || (value_12 = 0, *current_json_parse_cursor_v1003 != 125)) {
        LABEL_38:
            pointer_5 = (uint8 *)0x30000LL + (uint64)malloc_thunk_4;
            value_13 = 0;
            value_62 = 0;
            value_57 = 0;
            value_58 = 0;
            pointer_13 = (uint8 *)malloc_thunk_4 + 196609;
            haystack = (char *)0x30000LL + (uint64)malloc_thunk_4;
            if ((uint64)current_json_parse_cursor_v1003 >= value_6)
                goto LABEL_42;
            do {
            LABEL_39:
                value_14 = (uint8)*current_json_parse_cursor_v1003;
                if (value_14 > 0x20)
                    break;
                if (!_bittest64(&value_10, value_14))
                    break;
                json_parse_cursor_v1003 = (int64)++current_json_parse_cursor_v1003;
            } while (current_json_parse_cursor_v1003 != (uint8 *)value_6);
        LABEL_42:
            json_parse_string_2 = json_parse_string_a5950(pointer_5);
            malloc_thunk_5 = (uint8 *)json_parse_cursor_v1003;
            if (json_parse_string_2 < 0) {
                malloc_thunk_4 = (uint32 *)ptr_;
                goto LABEL_132;
            }
            malloc_thunk_4 = (uint32 *)ptr_;
            if (json_parse_cursor_v1003 < value_6) {
                do {
                    value_15 = (uint8)*malloc_thunk_5;
                    if (value_15 > 0x20)
                        break;
                    if (!_bittest64(&value_10, value_15))
                        break;
                    json_parse_cursor_v1003 = (int64)++malloc_thunk_5;
                } while (malloc_thunk_5 != (uint8 *)value_6);
            }
            if ((uint64)malloc_thunk_5 < value_6 && *malloc_thunk_5 == 58) {
                pointer_6 = malloc_thunk_5 + 1;
                json_parse_cursor_v1003 = (int64)pointer_6;
                if ((uint64)pointer_6 < value_6) {
                    do {
                        value_16 = *pointer_6;
                        if (value_16 > 0x20)
                            break;
                        if (!_bittest64(&value_10, value_16))
                            break;
                        json_parse_cursor_v1003 = (int64)++pointer_6;
                    } while (pointer_6 != (uint8 *)value_6);
                }
                text_15 = (char *)(value_55 + (uint32)value_13);
                json_parse_string_3 = json_parse_string_a5950((uint8 *)text_15);
                if (json_parse_string_3 < 0) {
                    malloc_thunk_5 = (uint8 *)json_parse_cursor_v1003;
                    malloc_thunk_4 = (uint32 *)ptr_;
                    goto LABEL_132;
                }
                pointer_5 = (uint8 *)haystack;
                json_parse_string_4 = (uint32)json_parse_string_3;
                malloc_thunk_4 = (uint32 *)ptr_;
                value_61 = value_13;
                value_17 = -2128831035;
                value_18 = *haystack;
                if (*haystack) {
                    pointer_7 = pointer_13;
                    text_1 = text_15;
                    do {
                        value_17 = 16777619 * (value_17 ^ value_18);
                        value_18 = *pointer_7++;
                    } while (value_18);
                } else {
                    text_1 = text_15;
                }
                for (i = text_1;; ++i) {
                    value_19 = (uint8)*i;
                    if (value_19 == 60) {
                        LOW8(value_19) = 40;
                    } else if (value_19 == 62) {
                        LOW8(value_19) = 41;
                    } else if (!*i) {
                        value_20 = *pointer_5;
                        if (*text_1) {
                            value_21 = -2128831035;
                            value_64 = *pointer_5;
                            if (value_20) {
                                pointer_8 = pointer_13;
                                value_22 = value_20;
                                do {
                                    value_21 = 16777619 * (value_21 ^ value_22);
                                    value_22 = *pointer_8++;
                                } while (value_22);
                            }
                            for (j = 0; j != 32; ++j) {
                                text_2 = language_pointer_a391e0[j];
                                value_23 = *text_2;
                                if (*text_2) {
                                    pointer_9 = (uint8 *)(text_2 + 1);
                                    value_24 = -2128831035;
                                    do {
                                        value_24 = 16777619 * (value_24 ^ value_23);
                                        value_23 = *pointer_9++;
                                    } while (value_23);
                                    if (value_21 == value_24)
                                        goto LABEL_86;
                                } else if (value_21 == -2128831035) {
                                    goto LABEL_86;
                                }
                            }
                            json_parse_string_5 = json_parse_string_4;
                            text_3 = strstr((char *)pointer_5, "Gamers"); // LEOSTRIP: the built text is aGamers in exact/loader/data.s
                            LOW32(json_parse_string_4) = json_parse_string_5;
                            pointer_5 = (uint8 *)haystack;
                            malloc_thunk_4 = (uint32 *)ptr_;
                            if (!text_3) {
                                text_4 = strstr(haystack, "GoodFeelings");
                                LOW32(json_parse_string_4) = json_parse_string_5;
                                pointer_5 = (uint8 *)haystack;
                                malloc_thunk_4 = (uint32 *)ptr_;
                                if (!text_4) {
                                    text_5 = strstr(haystack, "goodfeelings");
                                    LOW32(json_parse_string_4) = json_parse_string_5;
                                    pointer_5 = (uint8 *)haystack;
                                    malloc_thunk_4 = (uint32 *)ptr_;
                                    if (!text_5) {
                                        text_6 = strstr(haystack, "http://");
                                        LOW32(json_parse_string_4) = json_parse_string_5;
                                        pointer_5 = (uint8 *)haystack;
                                        malloc_thunk_4 = (uint32 *)ptr_;
                                        if (!text_6) {
                                            text_7 = strstr(haystack, "https://");
                                            LOW32(json_parse_string_4) = json_parse_string_5;
                                            pointer_5 = (uint8 *)haystack;
                                            malloc_thunk_4 = (uint32 *)ptr_;
                                            if (!text_7) {
                                                text_8 = strstr(haystack, "discord.gg/");
                                                LOW32(json_parse_string_4) = json_parse_string_5;
                                                pointer_5 = (uint8 *)haystack;
                                                malloc_thunk_4 = (uint32 *)ptr_;
                                                if (!text_8) {
                                                    text_9 = strstr(haystack, "www.");
                                                    LOW32(json_parse_string_4) = json_parse_string_5;
                                                    pointer_5 = (uint8 *)haystack;
                                                    malloc_thunk_4 = (uint32 *)ptr_;
                                                    if (!text_9) {
                                                        value_32 = 0;
                                                        while (1) {
                                                            value_54 = value_32;
                                                            s = language_pointer_a392e0[value_32];
                                                            text_10 = strstr((char *)pointer_5, s);
                                                            pointer_5 = (uint8 *)haystack;
                                                            text_14 = text_10;
                                                            if (text_10) {
                                                                text_11 = text_14;
                                                                value_56 = strlen(s);
                                                                value_59 = 0;
                                                                do {
                                                                    if (text_11 == haystack ||
                                                                        (value_34 = *(text_11 - 1), value_33 = 0, value_34 != 95) &&
                                                                            (uint8)(value_34 - 58) <= 0xF5u &&
                                                                            (uint8)((value_34 & 0xDF) - 91) <= 0xE5u) {
                                                                        value_33 = (uint8)((text_11[value_56] & 0xDF) - 91) < 0xE6u &&
                                                                                   (uint8)(text_11[value_56] - 58) < 0xF6u &&
                                                                                   text_11[value_56] != 95;
                                                                    }
                                                                    value_59 += value_33;
                                                                    text_11 = strstr(&text_11[value_56], s);
                                                                } while (text_11);
                                                                text_12 = strstr(text_15, s);
                                                                value_35 = 0;
                                                                while (text_12) {
                                                                    if (text_12 == text_15 ||
                                                                        (value_37 = *(text_12 - 1), value_36 = 0, value_37 != 95) &&
                                                                            (uint8)(value_37 - 58) <= 0xF5u &&
                                                                            (uint8)((value_37 & 0xDF) - 91) <= 0xE5u) {
                                                                        value_36 = (uint8)((text_12[value_56] & 0xDF) - 91) < 0xE6u &&
                                                                                   (uint8)(text_12[value_56] - 58) < 0xF6u &&
                                                                                   text_12[value_56] != 95;
                                                                    }
                                                                    LOW32(text_14) = value_36 + value_35;
                                                                    text_12 = strstr(&text_12[value_56], s);
                                                                    value_35 = (int)text_14;
                                                                }
                                                                malloc_thunk_4 = (uint32 *)ptr_;
                                                                pointer_5 = (uint8 *)haystack;
                                                                LOW32(json_parse_string_4) = json_parse_string_5;
                                                                if (value_59 != value_35)
                                                                    break;
                                                            }
                                                            value_32 = value_54 + 1;
                                                            if (value_54 == 14) {
                                                                malloc_thunk_4 = (uint32 *)ptr_;
                                                                value_25 = value_62;
                                                                LOW32(json_parse_string_4) = json_parse_string_5;
                                                                text_1 = text_15;
                                                                goto LABEL_87;
                                                            }
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        LABEL_86:
                            text_1 = text_15;
                            value_25 = value_62;
                            value_26 = value_57 + 1;
                            *text_15 = 0;
                            value_57 = value_26;
                            language_text_count_v1003 = value_26;
                        LABEL_87:
                            value_20 = value_64;
                        } else {
                            value_25 = value_62;
                        }
                        if (value_20 == 95)
                            *text_1 = 0;
                        if ((uint32)value_25 > 0x3FFF) {
                            value_29 = value_61;
                        } else {
                            value_27 = (uint32)value_25;
                            value_28 = value_58;
                            value_25 = (uint32)(value_25 + 1);
                            value_27 *= 3;
                            malloc_thunk_4[value_27] = value_17;
                            value_29 = value_61;
                            malloc_thunk_4[value_27 + 1] = value_28;
                            value_58 = value_28 + 1;
                            malloc_thunk_4[value_27 + 2] = value_29;
                        }
                        current_json_parse_cursor_v1003 = (uint8 *)json_parse_cursor_v1003;
                        value_62 = value_25;
                        if (json_parse_cursor_v1003 < value_6) {
                            do {
                                value_30 = (uint8)*current_json_parse_cursor_v1003;
                                if (value_30 > 0x20)
                                    break;
                                if (!_bittest64(&value_10, value_30))
                                    break;
                                json_parse_cursor_v1003 = (int64)++current_json_parse_cursor_v1003;
                            } while (current_json_parse_cursor_v1003 != (uint8 *)value_6);
                        }
                        if ((uint64)current_json_parse_cursor_v1003 < value_6) {
                            value_31 = (uint8)*current_json_parse_cursor_v1003;
                            if (value_31 == 44) {
                                ++current_json_parse_cursor_v1003;
                                value_13 = value_29 + (uint32)json_parse_string_4 + 1;
                                json_parse_cursor_v1003 = (int64)current_json_parse_cursor_v1003;
                                if ((uint64)current_json_parse_cursor_v1003 >= value_6)
                                    goto LABEL_42;
                                goto LABEL_39;
                            }
                            if (value_31 == 125) {
                                value_12 = value_62;
                                goto LABEL_126;
                            }
                        }
                    LABEL_131:
                        malloc_thunk_5 = current_json_parse_cursor_v1003;
                        break;
                    }
                    *i = value_19;
                }
            }
        LABEL_132:
            value_39 = 1;
            if (value_60) {
                value_40 = 1;
                if (malloc_thunk_3 < (uint64)malloc_thunk_5) {
                    value_41 = malloc_thunk_3 + 1;
                    do {
                        ++value_40;
                        if (*(uint8 *)(value_41 - 1) == 10)
                            value_40 = 1;
                        value_39 += *(uint8 *)(value_41 - 1) == 10;
                        if (value_41 >= (uint64)malloc_thunk_5)
                            break;
                    } while (value_41++ < value_6);
                }
            }
            free_thunk(malloc_thunk_4);
            free_thunk(malloc_thunk_3);
            log_printf_7eef0("helper: /data/leonida/lang/language.json: not valid JSON at line %d, column %d (menu stays English)");
            value_2 = -86;
            goto LABEL_140;
        }
    LABEL_126:
        pointer_10 = current_json_parse_cursor_v1003 + 1;
        json_parse_cursor_v1003 = (int64)pointer_10;
        if ((uint64)pointer_10 < value_6) {
            while (1) {
                value_38 = *pointer_10;
                if (value_38 > 0x20 || !_bittest64(&value_10, value_38))
                    break;
                json_parse_cursor_v1003 = (int64)++pointer_10;
                if (pointer_10 == (uint8 *)value_6)
                    goto LABEL_145;
            }
        }
        malloc_thunk_5 = pointer_10;
        if ((uint64)pointer_10 < value_6)
            goto LABEL_132;
    LABEL_145:
        value_42 = value_12;
        qsort(malloc_thunk_4, value_12, 0xCu, compare_int_pairs_a5bc0);
        if (value_42) {
            value_43 = *(uint8 *)(value_55 + malloc_thunk_4[2]) != 0;
            if (value_42 == 1) {
                value_44 = value_63;
            } else {
                value_44 = value_63;
                value_52 = 3;
                do {
                    if (malloc_thunk_4[value_52] != malloc_thunk_4[value_52 - 3] && *(uint8 *)(value_55 + malloc_thunk_4[value_52 + 2])) {
                        value_53 = (uint32)value_43;
                        value_43 = (uint32)(value_43 + 1);
                        value_53 *= 3;
                        malloc_thunk_4[value_53 + 2] = malloc_thunk_4[value_52 + 2];
                        *(uint64 *)&malloc_thunk_4[value_53] = *(uint64 *)&malloc_thunk_4[value_52];
                    }
                    value_52 += 3;
                } while (3LL * value_42 != value_52);
            }
            value_45 = 8 * value_43 + 8;
            value_61 = value_43;
            if (value_45 <= value_44) {
                if ((uint32)value_61) {
                    value_46 = 0;
                    value_62 = 8LL * (uint32)value_61;
                    text_15 = (char *)value_63;
                    pointer_11 = (uint32 *)((char *)ptr_ + 8);
                    while (1) {
                        text_13 = (char *)(value_55 + *pointer_11);
                        value_60 = (uint64)pointer_11;
                        value_47 = strlen(text_13);
                        if (value_47 + value_45 + 1 > (uint64)text_15)
                            goto LABEL_157;
                        value_48 = value_47 + 1;
                        memcpy((char *)&language_text_buffer_v1003 + value_45, text_13, value_48);
                        value_49 = value_46;
                        value_46 += 8;
                        value_50 = value_49 & 0xFFFFFFF8;
                        pointer_11 = (uint32 *)(value_60 + 12);
                        *(int *)((char *)&language_text_buffer_v1003 + value_50 + 8) = *(uint32 *)(value_60 - 8);
                        *(int *)((char *)&language_text_buffer_v1003 + value_50 + 12) = value_45;
                        value_45 += value_48;
                        if (value_62 == value_46) {
                            malloc_thunk_4 = (uint32 *)ptr_;
                            value_51 = value_61;
                            goto LABEL_165;
                        }
                    }
                }
                goto LABEL_164;
            }
        } else if (arg_1 >= 8) {
            value_45 = 8;
        LABEL_164:
            malloc_thunk_4 = (uint32 *)ptr_;
            value_51 = 0;
        LABEL_165:
            current_language_text_buffer_v1003 = pointer_14;
            value_2 = 0;
            language_text_buffer_v1003 = value_51;
            language_int_44e8714 = value_45;
            *pointer_12 = value_45;
            goto LABEL_35;
        }
    LABEL_157:
        free_thunk(ptr_);
        free_thunk(malloc_thunk_3);
        log_printf_7eef0("helper: /data/leonida/lang/language.json: translations need more than %u bytes (the limit): menu stays English");
        value_2 = -27;
    LABEL_140:
        current_language_text_buffer_v1003 = pointer_14;
        goto LABEL_141;
    }
    value_2 = -12;
LABEL_35:
    free_thunk(malloc_thunk_4);
    free_thunk(malloc_thunk_3);
LABEL_141:
    if (language_text_count_v1003)
        log_printf_7eef0(
            "helper: /data/leonida/lang/language.json: %u translation(s) without the menu's name (Leonida, Gamers...) left in English");
    *current_language_text_buffer_v1003 = &language_text_buffer_v1003;
    return value_2;
}

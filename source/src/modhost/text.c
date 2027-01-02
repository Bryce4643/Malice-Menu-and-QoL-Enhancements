// ============================================================================
//  Text
//  Text of the host itself.
//
//  In this file:
//    Text                                         50
// ============================================================================

#include "functions.h"

// ============================================================================
//  Text
// ============================================================================

// Splits a text into lines that fit a width and returns their count.
int64 wrap_text_line(uint8 *pointer_1, float *pointer_2, float amount_1) {
    int64 result, value_2, value_4, value_5, value_8, value_9, value_12, value_13, value_16, value_17;
    uint64 value_1, value_3, value_7, value_11, value_14, value_15;
    float amount_2, amount_3, amount_4, amount_5, amount_6, amount_7, amount_8, amount_9, amount_10, amount_11, amount_12, amount_13,
        amount_14;
    bool value_6;
    char value_10;
    float *pointer_3;
    uint8 *pointer_4;
    float *pointer_5;
    uint8 buffer_1[1032];
    float *pointer_6;
    uint8 *pointer_7;

    amount_14 = amount_1;
    pointer_3 = pointer_2;
    result = 0;
    pointer_6 = pointer_2;
LABEL_2:
    while (2) {
        if ((int)result <= 63) {
            pointer_4 = pointer_1++;
            value_1 = 0;
            while (*(pointer_1 - 1) && *(pointer_1 - 1) != 10) {
                ++value_1;
                ++pointer_1;
            }
            value_2 = (int)result;
            result = 64;
            while (1) {
                value_3 = value_1;
                if (amount_14 > *(float *)&int_16c598) {
                    value_17 = value_2;
                    pointer_7 = pointer_1;
                    value_16 = result;
                    pointer_5 = pointer_3;
                    value_4 = 1024;
                    if (value_1 < 0x400)
                        value_4 = value_1;
                    memcpy_import();
                    buffer_1[value_4] = 0;
                    amount_2 = pointer_5[2];
                    measure_overlay_text(buffer_1, *((uint32 *)pointer_5 + 4), amount_2);
                    if (!value_1 || (amount_3 = *(float *)(*(uint64 *)pointer_5 + 44LL), amount_3 == *(float *)&int_16c598)) {
                        pointer_3 = pointer_5;
                        result = value_16;
                        pointer_1 = pointer_7;
                        value_2 = value_17;
                    } else {
                        amount_4 = (float)(amount_3 * pointer_5[2]) / pointer_5[3];
                        if (value_1 == 1) {
                            value_5 = 0;
                            result = value_16;
                            pointer_1 = pointer_7;
                            value_2 = value_17;
                        } else {
                            value_5 = 0;
                            result = value_16;
                            pointer_1 = pointer_7;
                            value_2 = value_17;
                            do {
                                amount_12 = 0.0;
                                amount_13 = 0.0;
                                if ((pointer_4[value_5] & 0xC0) != 0x80)
                                    amount_13 = amount_4;
                                if ((pointer_4[value_5 + 1] & 0xC0) != 0x80)
                                    amount_12 = amount_4;
                                amount_2 = (float)(amount_2 + amount_13) + amount_12;
                                value_5 += 2;
                            } while ((value_4 & 0x7FE) != value_5);
                        }
                        value_6 = (value_4 & 1) == 0;
                        pointer_3 = pointer_6;
                        if (!value_6) {
                            amount_5 = 0.0;
                            if ((pointer_4[value_5] & 0xC0) != 0x80)
                                amount_5 = amount_4;
                            amount_2 = amount_2 + amount_5;
                        }
                    }
                    value_3 = value_1;
                    if (amount_2 > amount_14) {
                        if (!value_1) {
                            value_3 = 0;
                            goto LABEL_61;
                        }
                        value_7 = 1;
                        value_15 = 0;
                        value_14 = 0;
                        while (1) {
                            value_8 = 1024;
                            if (value_7 < 0x400)
                                value_8 = value_7;
                            if (value_7 < value_1 && (pointer_4[value_7] & 0xC0) == 0x80) {
                                pointer_3 = pointer_6;
                            } else {
                                value_13 = (value_8 == 0) + value_8;
                                memcpy_import();
                                buffer_1[value_8] = 0;
                                pointer_3 = pointer_6;
                                amount_6 = pointer_6[2];
                                measure_overlay_text(buffer_1, *((uint32 *)pointer_6 + 4), amount_6);
                                if (value_7) {
                                    amount_7 = *(float *)(*(uint64 *)pointer_3 + 44LL);
                                    if (amount_7 != *(float *)&int_16c598) {
                                        amount_8 = (float)(amount_7 * pointer_3[2]) / pointer_3[3];
                                        if (value_7 >= 2) {
                                            value_10 = value_13;
                                            value_9 = 0;
                                            do {
                                                amount_10 = 0.0;
                                                amount_11 = 0.0;
                                                if ((pointer_4[value_9] & 0xC0) != 0x80)
                                                    amount_11 = amount_8;
                                                if ((pointer_4[value_9 + 1] & 0xC0) != 0x80)
                                                    amount_10 = amount_8;
                                                amount_6 = (float)(amount_6 + amount_11) + amount_10;
                                                value_9 += 2;
                                            } while ((value_13 & 0x7FE) != value_9);
                                        } else {
                                            value_9 = 0;
                                            value_10 = value_13;
                                        }
                                        if ((value_10 & 1) != 0) {
                                            amount_9 = 0.0;
                                            if ((pointer_4[value_9] & 0xC0) != 0x80)
                                                amount_9 = amount_8;
                                            amount_6 = amount_6 + amount_9;
                                        }
                                    }
                                }
                                if (amount_6 > amount_14) {
                                LABEL_49:
                                    value_3 = value_14;
                                    if (!value_14)
                                        value_3 = value_1;
                                    if (value_15)
                                        value_3 = value_15;
                                    result = value_16;
                                    pointer_1 = pointer_7;
                                    value_2 = value_17;
                                    break;
                                }
                                if (value_7 < value_1) {
                                    value_11 = value_15;
                                    if (pointer_4[value_7] == 32)
                                        value_11 = value_7;
                                    value_15 = value_11;
                                }
                                value_14 = value_7;
                            }
                            if (++value_7 > value_1)
                                goto LABEL_49;
                        }
                    }
                }
            LABEL_61:
                value_12 = 16 * value_2;
                *(uint64 *)((char *)&data_20c520 + value_12) = pointer_4;
                *(uint64 *)((char *)&data_20c520 + value_12 + 8) = value_3;
                value_1 -= value_3;
                if (!value_1)
                    break;
                pointer_4 += value_3;
                while (*pointer_4 == 32) {
                    ++pointer_4;
                    if (!--value_1)
                        goto LABEL_69;
                }
                if (value_2++ >= 63) {
                    if (*(pointer_1 - 1) == 10)
                        goto LABEL_2;
                    return result;
                }
            }
        LABEL_69:
            result = (uint32)(value_2 + 1);
            if (*(pointer_1 - 1) == 10)
                continue;
        }
        return result;
    }
}

// Decodes the next printable code point from UTF-8, skipping control and joiner marks.
int64 next_utf8_codepoint(uint8 **pointer_1) {
    uint32 value_1;
    int64 value_2;
    uint8 *pointer_2;
    uint8 *pointer_3;

    pointer_2 = *pointer_1;
    LOW8(value_1) = **pointer_1;
    if ((uint8)value_1) {
        do {
            value_1 = (uint8)value_1;
            pointer_3 = pointer_2 + 1;
            if ((uint8)value_1 < 0xC0u) {
                ++pointer_2;
            LABEL_12:
                if (value_1 == 9) {
                LABEL_22:
                    *pointer_1 = pointer_2;
                    return map_codepoint_to_glyph(value_1);
                }
            } else {
                value_2 = 1 - ((uint32)((uint8)value_1 < 0xE0u) - 1);
                if ((uint8)value_1 >= 0xF0u)
                    value_2 = 3;
                pointer_2 += value_2 + 1;
                value_1 = (uint8)value_1 & (0x3Fu >> value_2);
                while ((*pointer_3 & 0xC0) == 0x80) {
                    value_1 = (value_1 << 6) | *pointer_3++ & 0x3F;
                    LOW32(value_2) = value_2 - 1;
                    if (!(uint32)value_2)
                        goto LABEL_12;
                }
                pointer_2 = pointer_3;
                if (value_1 == 9)
                    goto LABEL_22;
            }
            if ((value_1 & 0xFFFFFFF0) != 0xFE00 && value_1 - 8203 >= 5 && value_1 - 768 >= 0x70 && value_1 >= 0x20 &&
                value_1 - 127 >= 0x21 && value_1 != 65279 && value_1 != 8288)
                goto LABEL_22;
            LOW8(value_1) = *pointer_2;
        } while (*pointer_2);
    }
    *pointer_1 = pointer_2;
    return 0xFFFFFFFFLL;
}

// Checks that text before a position is one of the known words followed by a space.
char is_button_word_at_end(int64 arg_1, uint64 arg_2) {
    int64 value_1, strlen_2, value_2, strlen_3, value_6, savedregs;
    char value_3, result;
    int value_4;
    uint64 value_5;

    if (!arg_2)
        return 0;
    savedregs = (int64)&savedregs;
    if (*(uint8 *)(arg_1 + arg_2 - 1) != 32)
        return 0;
    value_1 = 0;
    while (1) {
        strlen_2 = strlen();
        value_2 = strlen_2 + 2;
        if (strlen_2 + 2 <= arg_2) {
            strlen_3 = strlen_2;
            if (!(uint32)memcmp()) {
                value_3 = *(uint8 *)(arg_1 + arg_2 - 2 - strlen_3);
                if (value_3 < 0 || (uint8)((value_3 & 0xDF) - 65) <= 0x19u) {
                    result = 1;
                    if (value_2 == arg_2)
                        break;
                    value_4 = *(uint8 *)(arg_1 + arg_2 - 3 - strlen_3);
                    if ((value_4 & 0x80u) == 0 && (uint8)((value_4 & 0xDF) - 65) >= 0x1Au && (uint8)(value_4 - 48) >= 0xAu) {
                        value_5 = (uint32)(value_4 - 39);
                        if ((uint32)value_5 > 0x38)
                            break;
                        value_6 = 0x100000000000041LL;
                        if (!_bittest64(&value_6, value_5))
                            break;
                    }
                }
            }
        }
        value_1 += 8;
        if (value_1 == 136)
            return 0;
    }
    return result;
}

// Recognizes a PC key name in a text and returns the matching console button.
char **translate_pc_key_word(int64 arg_1, int64 arg_2, char arg_3) {
    int value_1, value_9, value_31;
    uint64 value_2, value_10, value_21, value_24, strlen_4, value_32, value_34, value_39, value_40, value_41;
    int64 value_3, value_4, value_5, value_6, strlen_2, value_8, strlen_3, value_11, value_12, value_13, value_14, value_16, value_17,
        value_19;
    int64 value_20, value_25, value_26, value_27, value_28, value_29, value_33, value_35, value_37, value_42, value_43, value_44;
    char value_7, is_text_before_key_prompt_2, value_15, value_18, value_22, value_30, value_36, value_38;
    bool value_23;
    char **result;
    char *text_1;
    char **pointer_1;
    char *text_2;
    char *text_3;
    char **pointer_2;

    if (arg_2) {
        value_1 = *(uint8 *)(arg_1 + arg_2 - 1);
        result = 0;
        if ((value_1 & 0x80u) != 0)
            return result;
        if ((uint8)((value_1 & 0xDF) - 65) < 0x1Au)
            return result;
        if ((uint8)(value_1 - 48) < 0xAu)
            return result;
        result = 0;
        value_2 = (uint32)(value_1 - 39);
        if ((uint32)value_2 <= 0x38) {
            value_3 = 0x100000000000041LL;
            if (_bittest64(&value_3, value_2))
                return result;
        }
        if (value_1 == 126)
            return result;
    }
    value_44 = arg_1;
    value_4 = arg_1 + arg_2;
    value_42 = arg_1 + arg_2;
    value_5 = 0;
    while (1) {
        text_1 = text_pointer_1be1c0[3 * value_5];
        strlen_2 = strlen();
        value_7 = *text_1;
        if (*text_1) {
            value_8 = 0;
            while (AT(uint8, value_4, value_8) == value_7) {
                value_7 = text_1[++value_8];
                if (!value_7)
                    goto LABEL_16;
            }
            goto LABEL_11;
        }
    LABEL_16:
        value_9 = AT(uint8, value_42, strlen_2);
        if ((value_9 & 0x80u) == 0 && (uint8)((value_9 & 0xDF) - 65) >= 0x1Au && (uint8)(value_9 - 48) >= 0xAu) {
            value_10 = (uint32)(value_9 - 39);
            if ((uint32)value_10 > 0x38 || (value_6 = 0x100000000000041LL, !_bittest64(&value_6, value_10))) {
                if (value_9 != 126)
                    break;
            }
        }
    LABEL_11:
        if (++value_5 == 12)
            return 0;
    }
    pointer_1 = &text_pointer_1be1c0[3 * value_5];
    if ((uint32)value_5 >= 0xA) {
        strlen_3 = strlen_2;
        if (!is_preceded_by_key_verb(arg_1, arg_2, strlen_2) && !(uint8)((int64 (*)(int64, int64))inside_2b620)(arg_1, arg_2) &&
            !is_text_before_key_prompt((char *)arg_1, arg_2, strlen_3))
            return 0;
        return pointer_1;
    }
    if ((uint32)value_5 < 6) {
        if (arg_2) {
            value_14 = 0;
            while (1) {
                value_15 = *(uint8 *)(arg_2 + arg_1 - 1 + value_14);
                if (value_15 != 32)
                    break;
                if (-arg_2 == --value_14)
                    goto LABEL_53;
            }
            value_21 = -value_14;
            if (value_21 && value_21 < arg_2 && (uint8)(value_15 - 48) < 0xAu)
                return 0;
        } else {
            value_21 = 0;
        }
        if (value_21 == arg_2) {
        LABEL_53:
            text_2 = (char *)(strlen_2 + value_42);
            do
                value_22 = *text_2++;
            while (value_22 == 32);
            value_23 = value_22 == 0;
        } else {
            value_23 = 0;
        }
        if ((uint32)value_5 < 4 || value_23 || is_text_after_key_prompt(arg_1, arg_2, strlen_2) ||
            (uint8)((int64 (*)(int64, int64))inside_2b620)(arg_1, arg_2))
            return pointer_1;
        return 0;
    } else {
        if (arg_2) {
            value_11 = arg_1 - 1;
            value_12 = 0;
            is_text_before_key_prompt_2 = arg_3;
            value_13 = value_42;
            while (AT(uint8, value_11, arg_2) == 32) {
                ++value_12;
                --value_11;
                if (arg_2 == value_12) {
                    value_12 = arg_2;
                    break;
                }
            }
        } else {
            value_12 = 0;
            is_text_before_key_prompt_2 = arg_3;
            value_13 = value_42;
        }
        value_16 = value_13 + 1;
        value_17 = 0;
        do
            value_18 = *(uint8 *)(value_16 + value_17++);
        while (value_18 == 32);
        if (value_12 == arg_2 && !value_18)
            goto LABEL_42;
        value_43 = value_16;
        if ((uint8)((int64 (*)(void))inside_2b620)() || is_text_after_key_prompt(arg_1, arg_2, 1))
            return pointer_1;
        value_40 = value_12;
        value_19 = arg_2;
        pointer_2 = pointer_1;
        if (arg_2) {
            value_20 = 0;
            while (*(uint8 *)(arg_1 + arg_2 - 1 + value_20) == 32) {
                if (!(--value_20 + arg_2))
                    goto LABEL_94;
            }
            if (value_20 && value_20 + arg_2 && *(uint8 *)(value_20 + arg_1 + arg_2 - 1) == 58) {
                if (1 - arg_2 == value_20) {
                    value_24 = 0;
                } else {
                    value_25 = arg_2 + value_20 - 1;
                    value_26 = -1;
                    while (*(uint8 *)(arg_1 + value_25 - 1) == 32) {
                        --value_26;
                        if (!--value_25) {
                            value_27 = -(value_20 + arg_2);
                            goto LABEL_76;
                        }
                    }
                    value_27 = value_26;
                LABEL_76:
                    value_24 = value_20 + arg_2 + value_27;
                }
                value_39 = value_24;
                value_41 = arg_1 + value_24;
                value_28 = 0;
                do {
                    text_3 = text_pointer_1be370[value_28];
                    strlen_4 = strlen();
                    if (value_39 >= strlen_4) {
                        if (*text_3) {
                            value_29 = 0;
                            value_30 = *text_3;
                            while (*(uint8 *)(value_41 - strlen_4 + value_29) == value_30) {
                                value_30 = text_3[++value_29];
                                if (!value_30)
                                    goto LABEL_84;
                            }
                        } else {
                        LABEL_84:
                            if (value_39 == strlen_4)
                                return pointer_2;
                            value_31 = *(uint8 *)(value_41 + ~strlen_4);
                            if ((value_31 & 0x80u) == 0 && (uint8)((value_31 & 0xDF) - 65) >= 0x1Au && (uint8)(value_31 - 48) >= 0xAu) {
                                value_32 = (uint32)(value_31 - 39);
                                if ((uint32)value_32 > 0x38)
                                    return pointer_2;
                                value_33 = 0x100000000000041LL;
                                if (!_bittest64(&value_33, value_32))
                                    return pointer_2;
                            }
                            if (*text_3 == 112 && text_3[1] == 97 && text_3[2] == 100)
                                return pointer_2;
                        }
                    }
                    ++value_28;
                    value_19 = arg_2;
                    arg_1 = value_44;
                    pointer_1 = pointer_2;
                } while (value_28 != 10);
            }
        }
    LABEL_94:
        is_text_before_key_prompt_2 = is_text_before_key_prompt((char *)arg_1, value_19, 1);
        if (!value_18 || (value_34 = arg_2, value_35 = value_44, is_text_before_key_prompt_2)) {
        LABEL_42:
            if (!is_text_before_key_prompt_2)
                return 0;
            return pointer_1;
        }
        value_36 = *(uint8 *)(value_43 + value_17 - 1);
        if ((uint64)(value_17 - 1) >= 2) {
            if ((value_40 == arg_2 || value_40 >= 2) && ((uint8)((value_36 & 0xDF) - 65) < 0x1Au || value_36 < 0))
                return pointer_1;
            return 0;
        }
        if (value_17 == 2) {
            if (value_40 >= 3) {
                if (value_36 < 0)
                    return pointer_1;
                value_34 = arg_2;
                value_35 = value_44;
                if ((uint8)((value_36 & 0xDF) - 65) < 0x1Au)
                    return pointer_1;
            }
            if (is_preceded_by_key_verb(value_35, value_34, 1))
                return pointer_1;
            return 0;
        }
        if (value_36 != 58)
            return 0;
        value_37 = 0;
        do
            value_38 = *(uint8 *)(value_4 + value_37++ + 2);
        while (value_38 == 32);
        result = 0;
        if ((value_40 != 0 || value_40 == arg_2) && value_37 != 1) {
            pointer_1 = pointer_2;
            if ((uint8)((value_38 & 0xDF) - 65) >= 0x1Au && value_38 >= 0)
                return 0;
            return pointer_1;
        }
    }
    return result;
}

// Checks whether a press-like word stands before the key name.
char is_preceded_by_key_verb(int64 arg_1, uint64 arg_2, int64 arg_3) {
    int64 value_1, value_4, value_7, value_10;
    uint64 value_2, value_3, value_6, value_9, value_11, value_14;
    char value_5, result;
    int value_8, value_13;
    uint32 value_12;
    char *text_1;

    if (arg_2) {
        value_1 = arg_1 - 1;
        value_2 = 0;
        while (AT(uint8, value_1, arg_2) == 32) {
            ++value_2;
            --value_1;
            if (arg_2 == value_2) {
                value_2 = arg_2;
                break;
            }
        }
    } else {
        value_2 = 0;
    }
    value_3 = arg_3 + arg_1 + arg_2;
    value_4 = 0;
    do
        value_5 = *(uint8 *)(value_3 + value_4++);
    while (value_5 == 32);
    result = 0;
    if ((value_2 >= 3 || value_2 == arg_2) && value_4 != 1) {
        if (value_5 >= 0 && (uint8)((value_5 & 0xDF) - 65) > 0x19u)
            return 0;
        value_6 = 0;
        value_7 = 0x100000000000041LL;
        text_1 = (char *)0x60000LL + 1;
        while (1) {
            value_8 = AT(uint8, arg_1, value_6);
            if (value_8 != 32) {
                if (!AT(uint8, arg_1, value_6))
                    return 0;
                if (!value_6)
                    goto LABEL_29;
                value_9 = value_6;
                while (*(uint8 *)(arg_1 - 1 + value_9) == 32) {
                    if (!--value_9)
                        goto LABEL_29;
                }
                value_10 = arg_1 - 1;
                value_11 = 0;
                while (AT(uint8, value_10, value_6) == 32) {
                    ++value_11;
                    --value_10;
                    if (value_6 == value_11) {
                        value_11 = value_6;
                        break;
                    }
                }
                if (value_11 >= 3) {
                LABEL_29:
                    if (value_8 == 68) {
                        if (*(uint8 *)(arg_1 + value_6 + 1) != 45)
                            goto LABEL_16;
                        if (*(uint8 *)(arg_1 + value_6 + 2) != 112)
                            goto LABEL_16;
                        if (*(uint8 *)(arg_1 + value_6 + 3) != 97)
                            goto LABEL_16;
                        if (*(uint8 *)(arg_1 + value_6 + 4) != 100)
                            goto LABEL_16;
                        value_13 = *(uint8 *)(arg_1 + value_6 + 5);
                        if ((value_13 & 0x80u) != 0)
                            goto LABEL_16;
                    } else {
                        if (value_8 != 82 && value_8 != 76)
                            goto LABEL_16;
                        value_12 = *(uint8 *)(arg_1 + value_6 + 1) - 66;
                        if (value_12 > 0x12)
                            goto LABEL_16;
                        if (!_bittest((const int *)&text_1, value_12))
                            goto LABEL_16;
                        value_13 = *(uint8 *)(arg_1 + value_6 + 2);
                        if ((value_13 & 0x80u) != 0)
                            goto LABEL_16;
                    }
                    if ((uint8)((value_13 & 0xDF) - 65) >= 0x1Au && (uint8)(value_13 - 48) >= 0xAu) {
                        result = 1;
                        value_14 = (uint32)(value_13 - 39);
                        if ((uint32)value_14 > 0x38 || !_bittest64(&value_7, value_14))
                            return result;
                    }
                }
            }
        LABEL_16:
            ++value_6;
        }
    }
    return result;
}

// Examines the characters before a key name to see if it is a key prompt.
char is_text_before_key_prompt(char *text_1, int64 arg_1, int64 arg_2) {
    int64 value_1;
    char value_2, result;
    int value_3;
    char *text_2;
    char *text_3;

    text_2 = &text_1[arg_1];
    if (arg_1) {
        value_1 = 0;
        while (text_1[arg_1 - 1 + value_1] == 32) {
            if (-arg_1 == --value_1)
                goto LABEL_7;
        }
        if (value_1 + arg_1) {
            if (value_1 != -1)
                return 0;
            value_3 = (uint8) * (text_2 - 2);
            if (value_3 != 44 && (value_3 != 46 || *text_2 == 65))
                return 0;
        }
    }
LABEL_7:
    if (text_2[arg_2] != 32)
        return 0;
    if ((uint8)(text_2[arg_2 + 1] - 123) < 0xE6u)
        return 0;
    value_2 = *text_1;
    if (!*text_1)
        return 0;
    text_3 = text_1 + 1;
    while (2) {
        switch (value_2) {
        case 'D':
        case 'd':
            if (*text_3 != 45 || text_3[1] != 112 || text_3[2] != 97 || text_3[3] != 100)
                goto LABEL_12;
            return 1;
        case 'E':
        case 'F':
        case 'G':
        case 'H':
        case 'I':
        case 'J':
        case 'K':
        case 'M':
        case 'N':
        case 'O':
        case 'P':
        case 'Q':
        case 'S':
        case 'T':
        case 'U':
        case 'V':
        case 'W':
        case 'X':
        case 'Y':
        case 'Z':
        case '[':
        case '\\':
        case ']':
        case '^':
        case '_':
        case '`':
        case 'a':
        case 'b':
        case 'c':
        case 'e':
        case 'f':
        case 'g':
        case 'h':
        case 'i':
        case 'j':
        case 'k':
        case 'm':
        case 'n':
        case 'o':
        case 'p':
        case 'q':
            goto LABEL_12;
        case 'L':
        case 'R':
            if (*text_3 != 66)
                goto LABEL_12;
            return 1;
        case 'l':
            if (*text_3 == 101 && text_3[1] == 102 && text_3[2] == 116 && text_3[3] == 32 && text_3[4] == 115 && text_3[5] == 116 &&
                text_3[6] == 105 && text_3[7] == 99 && text_3[8] == 107)
                return 1;
            goto LABEL_12;
        case 'r':
            if (*text_3 == 105 && text_3[1] == 103 && text_3[2] == 104 && text_3[3] == 116 && text_3[4] == 32 && text_3[5] == 115 &&
                text_3[6] == 116 && text_3[7] == 105 && text_3[8] == 99 && text_3[9] == 107) {
                return 1;
            }
            goto LABEL_12;
        default:
            if (value_2 == 44 && *text_3 == 32 && text_3[1] == 86 && text_3[2] == 105 && text_3[3] == 101 && text_3[4] == 119 &&
                text_3[5] == 32)
                return 1;
        LABEL_12:
            value_2 = *text_3++;
            if (value_2)
                continue;
            result = 0;
            break;
        }
        return result;
    }
}

// Examines the characters after a key name to see if it is a key prompt.
uint8 is_text_after_key_prompt(int64 arg_1, int64 arg_2, int64 arg_3) {
    int64 value_1, value_2, value_4, value_10, value_11, value_12, value_18, value_22;
    int value_3, value_6, value_8, value_14, value_16;
    bool value_5;
    uint32 value_7, value_15;
    uint8 result, value_20;
    uint64 value_9, value_13, value_17, value_21;
    char value_19;
    uint8 *pointer_1;
    char *text_1;
    uint8 *pointer_2;
    char *text_2;

    if (arg_2) {
        value_1 = arg_1 - 1;
        value_2 = 0;
        while (AT(uint8, value_1, arg_2) == 32) {
            ++value_2;
            --value_1;
            if (arg_2 == value_2) {
                value_2 = arg_2;
                break;
            }
        }
    } else {
        value_2 = 0;
    }
    pointer_1 = (uint8 *)(arg_3 + arg_1 + arg_2);
    do
        value_3 = *pointer_1++;
    while (value_3 == 32);
    value_4 = arg_2 - value_2;
    if (value_4)
        value_5 = (*(uint8 *)(arg_1 + value_4 - 1) & 0xFB) == 43;
    else
        value_5 = 0;
    if ((value_3 | 4) != 0x2F)
        goto LABEL_37;
    do
        value_6 = *pointer_1++;
    while (value_6 == 32);
    if (value_6 != 82 && value_6 != 76 || (value_7 = *pointer_1 - 66, value_7 > 0x12) ||
        (text_1 = (char *)0x60000LL + 1, !_bittest((const int *)&text_1, value_7)) || (value_8 = pointer_1[1], (value_8 & 0x80u) != 0) ||
        (uint8)((value_8 & 0xDF) - 65) < 0x1Au || (uint8)(value_8 - 48) < 0xAu ||
        (result = 1, value_9 = (uint32)(value_8 - 39), (uint32)value_9 <= 0x38) &&
            (value_10 = 0x100000000000041LL, _bittest64(&value_10, value_9))) {
    LABEL_37:
        if (!value_5)
            return 0;
        value_11 = value_4 - 1;
        if (value_4 == 1) {
            value_12 = 0;
        } else {
            pointer_2 = (uint8 *)(value_4 + arg_1 - 2);
            value_12 = 0;
            while (*pointer_2 == 32) {
                ++value_12;
                --pointer_2;
                if (value_11 == value_12) {
                    value_12 = value_4 - 1;
                    break;
                }
            }
        }
        value_13 = value_11 - value_12;
        if (value_13 < 2)
            return 0;
        value_14 = *(uint8 *)(arg_1 + value_13 - 2);
        if (value_14 != 82 && value_14 != 76)
            return 0;
        result = 0;
        value_15 = *(uint8 *)(arg_1 + value_13 - 1) - 66;
        if (value_15 <= 0x12) {
            text_2 = (char *)0x60000LL + 1;
            if (_bittest((const int *)&text_2, value_15)) {
                value_16 = AT(uint8, arg_1, value_13);
                result = 0;
                if ((value_16 & 0x80u) == 0 && (uint8)((value_16 & 0xDF) - 65) >= 0x1Au && (uint8)(value_16 - 48) >= 0xAu) {
                    value_17 = (uint32)(value_16 - 39);
                    if ((uint32)value_17 <= 0x38) {
                        value_18 = 0x100000000000041LL;
                        if (_bittest64(&value_18, value_17))
                            return 0;
                    }
                    result = 1;
                    if (value_13 != 2) {
                        value_19 = *(uint8 *)(arg_1 + value_13 - 3);
                        result = 0;
                        if (value_19 >= 0 && (uint8)((value_19 & 0xDF) - 65) >= 0x1Au && (uint8)(value_19 - 48) >= 0xAu) {
                            value_20 = value_19 - 39;
                            result = 1;
                            if (value_20 <= 0x38u) {
                                value_21 = value_20;
                                value_22 = 0xFFFFFFFFFFFFBELL;
                                return _bittest64(&value_22, value_21);
                            }
                        }
                    }
                }
            }
        }
    }
    return result;
}

// Copies a text and replaces PC key names with controller button names. Careful: this C does not know where the
// original gets rdx from; the ELF uses the exact code.
uint8 *rewrite_key_prompts_in_text(uint8 *pointer_1, uint8 *pointer_2, uint64 arg_1, uint8 arg_2) {
    uint8 value_2;
    uint64 value_3, value_22, value_24;
    char value_4, value_10, value_11, value_12, is_key_name_standalone_2, value_23;
    int64 value_5, value_8, strlen_2, value_15, strlen_3, value_17, strlen_4, value_21, strlen_5, strlen_6;
    bool value_6;
    int value_7, value_9, value_13, value_14, value_16, value_20;
    uint32 value_18, value_19;
    uint8 *value_1;
    uint8 *pointer_3;
    char *text_1;
    char *match_key_name;

    if (!pointer_1)
        return 0;
    value_1 = pointer_1;
    value_2 = *pointer_1;
    value_3 = 0;
    if (!*pointer_1)
        goto LABEL_82;
    pointer_3 = pointer_1;
    value_4 = 0;
    value_5 = 0;
    do {
        value_23 = value_4;
        value_22 = value_3;
        value_24 = value_5;
        if (value_2 == 70) {
            if (!value_5 || (value_7 = *(pointer_3 - 1),
                             (uint8)((*(pointer_3 - 1) & 0xDF) - 91) < 0xE6u && (uint8)(value_7 - 58) < 0xF6u && (value_7 & 0x80u) == 0) &&
                                value_7 != 45 && value_7 != 95) {
                value_8 = 0;
                do
                    value_9 = (uint8)value_1[value_5 + 1 + value_8++];
                while ((uint8)(value_9 - 48) < 0xAu);
                if (value_8 != 1 && (uint8)((value_9 & 0xDF) - 65) >= 0x1Au && (value_9 & 0x80u) == 0 && value_9 != 45 && value_9 != 95) {
                    value_17 = 0;
                    while (strlen() != value_8 || (uint32)memcmp()) {
                        value_17 += 24;
                        value_5 = value_24;
                        if (value_17 == 288)
                            goto LABEL_17;
                    }
                    value_5 = value_24;
                    if (value_17 || !value_24 && !value_1[value_8]) {
                        mark_key_read_by_mods(*(uint32 *)((char *)&data_1be3c0 + value_17 + 4));
                        strlen_2 = strlen();
                        strlen_4 = strlen();
                        goto LABEL_67;
                    }
                }
            }
        LABEL_17:
            value_2 = *pointer_3;
        }
        if ((uint8)(value_2 - 91) >= 0xE6u) {
            value_13 = pointer_3[1];
            if (value_13 != 95 && (value_13 & 0x80u) == 0 && (uint8)(value_13 - 58) <= 0xF5u && (uint8)((value_13 & 0xDF) - 91) <= 0xE5u &&
                value_13 != 39 && value_13 != 45 && value_13 != 126) {
                if (!value_5)
                    goto LABEL_58;
                value_14 = *(pointer_3 - 1);
                if (value_14 != 95 && (value_14 & 0x80u) == 0 && (uint8)(value_14 - 58) <= 0xF5u &&
                    (uint8)((value_14 & 0xDF) - 91) <= 0xE5u && value_14 != 39 && value_14 != 45 && value_14 != 126) {
                    value_15 = value_5;
                    if (value_5 == 1 || (value_15 = value_5, (uint8)value_14 != 32) ||
                        (value_15 = value_5, (uint8)(*(pointer_3 - 2) - 48) >= 0xAu)) {
                        while (1) {
                            value_16 = (uint8)value_1[value_15 - 1];
                            if (value_16 != 32)
                                break;
                            if (!--value_15)
                                goto LABEL_58;
                        }
                        if (value_16 != 43) {
                        LABEL_58:
                            value_18 = value_2;
                            value_19 = value_2 - 65;
                            if (value_19 <= 0x18) {
                                value_20 = 25165827;
                                if (_bittest(&value_20, value_19))
                                    goto LABEL_19;
                                if (value_19 == 7) {
                                    mark_key_read_by_mods(0x48u);
                                LABEL_66:
                                    strlen_2 = strlen();
                                    strlen_4 = 1;
                                LABEL_67:
                                    strlen_5 = strlen_4;
                                    value_11 = 1;
                                    text_1 = 0;
                                    value_10 = 0;
                                    value_12 = 0;
                                    goto LABEL_45;
                                }
                            }
                            is_key_name_standalone_2 = is_key_name_standalone(value_1, value_5);
                            value_5 = value_24;
                            if (is_key_name_standalone_2) {
                                if (is_button_word_at_end(value_1, value_24))
                                    mark_key_read_by_mods(value_18);
                                value_5 = value_24;
                                if ((int)find_slot_of_key(value_18) >= 0)
                                    goto LABEL_66;
                            }
                        }
                    }
                }
            }
        }
    LABEL_19:
        if (translate_pc_key_word(value_1, value_5, arg_2)) {
            strlen_2 = strlen();
            strlen_5 = strlen();
            value_10 = 1;
            text_1 = 0;
            value_11 = 0;
            value_12 = 0;
        } else {
            match_key_name = match_key_name_at_position(value_1, value_5, arg_2);
            if (match_key_name) {
                text_1 = match_key_name;
                strlen_2 = strlen();
                value_12 = 1;
                value_11 = 0;
                value_10 = 0;
            } else {
                strlen_2 = 1;
                text_1 = 0;
                value_11 = 0;
                value_10 = 0;
                value_12 = 0;
                strlen_5 = 1;
            }
        }
    LABEL_45:
        strlen_3 = strlen_2;
        value_3 = value_22 + strlen_2;
        if (value_3 >= arg_1)
            return pointer_1;
        strlen_6 = strlen_3;
        memcpy_import();
        if (value_12)
            value_6 = *text_1 == 0;
        else
            value_6 = 0;
        value_5 = strlen_5 + value_24;
        value_4 = value_11 | value_23 | value_12 | value_10;
        value_1 = pointer_1;
        pointer_3 = &pointer_1[strlen_5 + value_24];
        value_2 = *pointer_3;
    } while (*pointer_3);
    if ((value_4 & 1) != 0)
        value_1 = pointer_2;
    if (value_6) {
        if (value_3) {
            value_21 = strlen_6 + value_22 - 3;
            value_3 = 0;
            while (pointer_2[value_21 + 2] == 32) {
                if (--value_21 == -3)
                    goto LABEL_82;
            }
            value_3 = 1;
            if ((uint64)(value_21 + 3) >= 2) {
                if ((uint32)memcmp()) {
                    value_3 = value_21 + 3;
                } else {
                    value_3 = 0;
                    if (value_21 != -1) {
                        while (pointer_2[value_21] == 32) {
                            if (value_21-- == 0)
                                goto LABEL_82;
                        }
                        value_3 = value_21 + 1;
                    }
                }
            }
        } else {
            value_3 = 0;
        }
    }
LABEL_82:
    pointer_2[value_3] = 0;
    return value_1;
}

// Looks at the characters around a single letter to judge if it names a key.
int64 is_key_name_standalone(int64 arg_1, int64 arg_2) {
    uint32 value_1;
    uint8 value_2, value_3;
    char value_4;

    if (arg_2)
        value_2 = *(uint8 *)(arg_1 + arg_2 - 1);
    else
        value_2 = 0;
    value_3 = *(uint8 *)(arg_1 + arg_2 + 1);
    LOW8(value_1) = 1;
    if (value_3 | value_2 && (value_2 != 91 || value_3 != 93) && (value_2 != 40 || value_3 != 41) && !is_button_word_at_end(arg_1, arg_2)) {
        if (value_3 == 58 && *(uint8 *)(arg_1 + arg_2 + 2) == 32) {
            value_4 = *(uint8 *)(arg_1 + arg_2 + 3);
            value_1 = 0;
            if ((uint8)(value_4 - 48) >= 0xAu && ((uint8)((*(uint8 *)(arg_1 + arg_2 + 3) & 0xDF) - 91) >= 0xE6u ||
                                                  (uint8)(value_4 - 58) >= 0xF6u || value_4 < 0 || value_4 == 95)) {
                LOW8(value_1) = (value_2 & 0xDF) == 0;
            }
        } else {
            return 0;
        }
    }
    return value_1;
}

// Recognizes arrows and key names at a position and returns the button text.
char *match_key_name_at_position(uint8 *pointer_1, int64 arg_1, uint8 arg_2) {
    uint64 value_1, value_12, value_15, value_17, i, j, value_21, value_22, value_24, value_26, value_27, value_36, value_39, value_41;
    uint64 value_42, value_45, value_48, value_50, value_51, value_52, value_57;
    char value_2, value_10, value_19, value_20, is_button_word_at_end_2, value_23, value_33, value_53;
    uint32 value_3, value_29;
    int64 value_4, value_5, value_8, strlen_2, value_9, value_13, value_16, value_28, value_30, value_31, k, strlen_3, value_34, value_37;
    int64 value_40, value_49, value_54, value_55, value_56;
    int value_6, value_11, value_14, value_18, value_32, value_35, value_38, value_47, slot_2;
    bool value_7, value_25, value_43, value_44, value_46, slot;
    uint8 *pointer_2;
    char *result;
    char **pointer_3;
    uint8 *pointer_4;
    uint8 *pointer_5;
    uint8 *pointer_6;
    uint8 *pointer_7;
    uint8 *pointer_8;
    uint8 *pointer_9;
    uint8 *pointer_10;
    uint8 *pointer_11;
    uint8 *pointer_12;
    char *text_1;
    uint8 *pointer_13;
    uint8 *pointer_14;
    uint8 *pointer_15;
    uint8 *pointer_16;
    char **pointer_17;
    uint8 *pointer_18;

    value_1 = arg_1;
    pointer_2 = &pointer_1[arg_1];
    value_2 = pointer_1[arg_1];
    if (value_2 == -30) {
        result = 0;
        if (pointer_2[1] == 0x86) {
            value_3 = 0;
            if ((pointer_1[arg_1 + 2] & 0xFC) == 0x90) {
                value_4 = arg_1;
                do {
                    value_5 = value_4 + 3;
                    for (value_4 += 3;; ++value_4) {
                        value_6 = (uint8)pointer_1[value_4];
                        if (value_6 != 47 && value_6 != 32)
                            break;
                    }
                    ++value_3;
                } while ((uint8)value_6 == 0xE2 && pointer_1[value_4 + 1] == 0x86 && (pointer_1[value_4 + 2] & 0xFC) == 0x90);
                value_7 = value_3 < 2;
            } else {
                value_7 = 1;
                value_5 = 0;
            }
            result = 0;
            if (!value_7 && value_5 != arg_1) {
                slot = (int)find_slot_of_key(38) < 0;
                result = aTouchDPad;
                if (slot)
                    return aDPad;
            }
        }
        return result;
    }
    result = 0;
    if ((uint8)(value_2 - 91) < 0xE6u)
        return result;
    value_54 = -arg_1;
    pointer_16 = &pointer_1[arg_1 - 1];
    pointer_3 = &text_pointer_1be530;
    value_8 = 0;
    value_53 = pointer_1[arg_1];
    while (1) {
        pointer_17 = pointer_3;
        pointer_4 = *(char **)((char *)&text_pointer_1be530 + value_8);
        strlen_2 = strlen();
        if (value_53 != *pointer_4)
            goto LABEL_15;
        if (!value_53)
            break;
        value_9 = 0;
        value_10 = value_53;
        while (pointer_2[value_9] == value_10) {
            value_10 = pointer_4[++value_9];
            if (!value_10)
                goto LABEL_21;
        }
    LABEL_15:
        pointer_3 = (char **)((char *)&text_pointer_1be530 + value_8 + 32);
        value_8 += 32;
        if (value_8 == 1120)
            return 0;
    }
LABEL_21:
    if (value_1) {
        value_11 = (uint8) * (pointer_2 - 1);
        if ((value_11 & 0x80u) != 0)
            goto LABEL_15;
        if ((uint8)((value_11 & 0xDF) - 65) < 0x1Au)
            goto LABEL_15;
        if ((uint8)(value_11 - 48) < 0xAu)
            goto LABEL_15;
        value_12 = (uint32)(value_11 - 39);
        if ((uint32)value_12 <= 0x38) {
            value_13 = 0x100000000000041LL;
            if (_bittest64(&value_13, value_12))
                goto LABEL_15;
        }
    }
    value_14 = (uint8)pointer_2[strlen_2];
    if ((value_14 & 0x80u) != 0)
        goto LABEL_15;
    if ((uint8)((value_14 & 0xDF) - 65) < 0x1Au)
        goto LABEL_15;
    if ((uint8)(value_14 - 48) < 0xAu)
        goto LABEL_15;
    value_15 = (uint32)(value_14 - 39);
    if ((uint32)value_15 <= 0x38) {
        value_16 = 0x100000000000041LL;
        if (_bittest64(&value_16, value_15))
            goto LABEL_15;
    }
    pointer_5 = &pointer_2[strlen()];
    value_17 = -1;
    do
        value_18 = (uint8)pointer_5[++value_17];
    while (value_18 == 32);
    value_19 = *((uint8 *)pointer_17 + 8);
    switch (value_19) {
    case 0:
        goto LABEL_149;
    case 1:
        value_20 = *((uint8 *)pointer_17 + 8);
        is_button_word_at_end_2 = is_button_word_at_end(pointer_1, value_1);
        value_19 = value_20;
        if (is_button_word_at_end_2)
            goto LABEL_149;
        if (value_1) {
            pointer_6 = pointer_1 - 1;
            for (i = 0; i != value_1; ++i) {
                if (pointer_6[value_1] != 32)
                    goto LABEL_68;
                --pointer_6;
            }
            i = value_1;
        } else {
            i = 0;
        }
    LABEL_68:
        pointer_10 = pointer_1;
        if (!*pointer_1)
            goto LABEL_15;
        while (1) {
            value_26 = -1;
            do
                value_25 = pointer_10[++value_26] == 32;
            while (value_25);
            if (value_26 >= 3)
                break;
            value_25 = *++pointer_10 == 0;
            if (value_25)
                goto LABEL_15;
        }
        if (i == value_1 || i >= 3) {
            if (value_17 > 2)
                goto LABEL_149;
            if (value_17) {
                if (value_1) {
                    pointer_15 = pointer_1 - 1;
                    value_42 = 0;
                    while (pointer_15[value_1] == 32) {
                        ++value_42;
                        --pointer_15;
                        if (value_1 == value_42) {
                            value_42 = value_1;
                            break;
                        }
                    }
                } else {
                    value_42 = 0;
                }
                value_45 = value_1 - value_42;
                if (value_1 - value_42 >= 2 && pointer_1[value_45 - 2] == 0xC2 && pointer_1[value_45 - 1] == 0xB7)
                    goto LABEL_149;
            }
        }
        goto LABEL_15;
    case 2:
        if (value_18 == 43) {
            if (*pointer_2 != 0xC2 || pointer_2[1] != 0xB7)
                goto LABEL_149;
        } else if (value_18 == 58) {
            goto LABEL_149;
        }
        if (value_1) {
            pointer_8 = pointer_1 - 1;
            value_22 = 0;
            while (pointer_8[value_1] == 32) {
                ++value_22;
                --pointer_8;
                if (value_1 == value_22) {
                    value_22 = value_1;
                    break;
                }
            }
        } else {
            value_22 = 0;
        }
        pointer_11 = pointer_1;
        if (*pointer_1) {
            while (1) {
                value_27 = -1;
                do
                    value_25 = pointer_11[++value_27] == 32;
                while (value_25);
                if (value_27 >= 3)
                    break;
                value_25 = *++pointer_11 == 0;
                if (value_25)
                    goto LABEL_15;
            }
            value_43 = value_22 == value_1;
            value_44 = value_22 >= 3;
            if (value_17) {
                if ((value_44 || value_43) && ((value_18 & 0x80u) != 0 || (uint8)((value_18 & 0xDF) - 65) < 0x1Au)) {
                LABEL_149:
                    value_46 = value_19 == 4;
                    goto LABEL_158;
                }
            }
        }
        goto LABEL_15;
    case 3:
        if (value_1) {
            pointer_7 = pointer_1 - 1;
            for (j = 0; j != value_1; ++j) {
                if (pointer_7[value_1] != 32)
                    goto LABEL_61;
                --pointer_7;
            }
            j = value_1;
        } else {
            j = 0;
        }
    LABEL_61:
        value_23 = *pointer_1;
        pointer_9 = pointer_1;
        if (!*pointer_1)
            goto LABEL_15;
        while (1) {
            value_24 = -1;
            do
                value_25 = pointer_9[++value_24] == 32;
            while (value_25);
            if (value_24 >= 3)
                break;
            value_25 = *++pointer_9 == 0;
            if (value_25)
                goto LABEL_15;
        }
        if (j != value_1 && j < 3)
            goto LABEL_15;
        pointer_12 = pointer_1;
        value_28 = 0;
        value_57 = value_1;
        value_55 = value_8;
        while (2) {
            if (value_23 != -30) {
                if (!value_23)
                    goto LABEL_15;
                goto LABEL_100;
            }
            if (pointer_1[value_28 + 1] != 0x86 || (pointer_1[value_28 + 2] & 0xFC) != 0x90)
                goto LABEL_100;
            value_29 = 0;
            value_30 = value_28;
            do {
                value_31 = value_30 + 3;
                for (value_30 += 3;; ++value_30) {
                    value_32 = (uint8)pointer_1[value_30];
                    if (value_32 != 47 && value_32 != 32)
                        break;
                }
                ++value_29;
            } while ((uint8)value_32 == 0xE2 && pointer_1[value_30 + 1] == 0x86 && (pointer_1[value_30 + 2] & 0xFC) == 0x90);
            if (value_31 == value_28 || value_29 < 2) {
            LABEL_100:
                pointer_18 = &pointer_1[value_28];
                value_56 = value_28;
                for (k = 0; k != 140; k += 4) {
                    text_1 = (&text_pointer_1be530)[k];
                    pointer_13 = pointer_12;
                    strlen_3 = strlen();
                    pointer_12 = pointer_13;
                    if ((LOW8((&text_pointer_1be530)[k + 1]) | 2) != 3) {
                        value_33 = *text_1;
                        if (*text_1) {
                            value_34 = 0;
                            while (pointer_13[value_34] == value_33) {
                                value_33 = text_1[++value_34];
                                if (!value_33)
                                    goto LABEL_107;
                            }
                        } else {
                        LABEL_107:
                            if (!value_56 || (value_35 = (uint8) * (pointer_18 - 1), (value_35 & 0x80u) == 0) &&
                                                 (uint8)((value_35 & 0xDF) - 65) >= 0x1Au && (uint8)(value_35 - 48) >= 0xAu &&
                                                 ((value_36 = (uint32)(value_35 - 39), (uint32)value_36 > 0x38) ||
                                                  (value_37 = 0x100000000000041LL, !_bittest64(&value_37, value_36)))) {
                                value_38 = (uint8)pointer_18[strlen_3];
                                if ((value_38 & 0x80u) == 0 && (uint8)((value_38 & 0xDF) - 65) >= 0x1Au && (uint8)(value_38 - 48) >= 0xAu) {
                                    value_39 = (uint32)(value_38 - 39);
                                    if ((uint32)value_39 > 0x38 || (value_40 = 0x100000000000041LL, !_bittest64(&value_40, value_39))) {
                                        value_46 = 0;
                                        value_1 = value_57;
                                        goto LABEL_158;
                                    }
                                }
                            }
                        }
                    }
                }
                value_23 = pointer_1[value_56 + 1];
                value_28 = value_56 + 1;
                pointer_12 = pointer_13 + 1;
                value_1 = value_57;
                value_8 = value_55;
                continue;
            }
            break;
        }
        value_46 = 0;
    LABEL_158:
        value_47 = *((uint32 *)pointer_17 + 3);
        slot_2 = find_slot_of_key(value_47);
        if (slot_2 >= 0) {
            if (value_47 == 38)
                return aTouchDPad;
            else
                return (char *)*((uint64 *)get_button_map_entry(slot_2) + 2);
        }
        if (!value_46)
            return pointer_17[arg_2 + 2];
        value_48 = value_1;
        while (2) {
            if (pointer_1[value_48] != 32) {
                if (!pointer_1[value_48])
                    goto LABEL_180;
                goto LABEL_165;
            }
            value_49 = -2;
            do {
                ++value_49;
                value_25 = pointer_1[value_48++] == 32;
            } while (value_25);
            value_50 = value_49 + 1;
            if (value_50 < 3)
                goto LABEL_164;
            if (pointer_1[value_48 - 1] != 0xC2 || pointer_1[value_48] != 0xB7) {
                if (value_50 >= 5) {
                    --value_48;
                LABEL_180:
                    value_51 = value_48;
                    goto LABEL_181;
                }
            LABEL_164:
                value_48 -= 2LL;
            LABEL_165:
                ++value_48;
                continue;
            }
            break;
        }
        do {
            value_51 = value_48 + 1;
            value_25 = pointer_1[++value_48] == 32;
        } while (value_25);
    LABEL_181:
        value_52 = value_51 - value_1;
        if (value_1 || pointer_1[value_52])
            return (char *)&data_15b0c2;
        else
            return 0;
    case 4:
        value_21 = 0;
        if (!value_1)
            goto LABEL_120;
        while (pointer_16[value_21] == 32) {
            if (value_54 == --value_21) {
                value_21 = value_1;
                goto LABEL_120;
            }
        }
        value_21 = -(int64)value_21;
    LABEL_120:
        pointer_14 = pointer_1;
        if (*pointer_1) {
            while (1) {
                value_41 = -1;
                do
                    value_25 = pointer_14[++value_41] == 32;
                while (value_25);
                if (value_41 >= 3)
                    break;
                value_25 = *++pointer_14 == 0;
                if (value_25)
                    goto LABEL_15;
            }
            if ((value_21 == value_1 || value_21 >= 3) && (value_17 > 2 || (uint8)value_18 == 43))
                goto LABEL_149;
        }
        goto LABEL_15;
    default:
        goto LABEL_15;
    }
}

// Tells whether a name ends with the given extension, ignoring case.
bool has_file_extension(int64 arg_1, int64 arg_2) {
    uint64 strlen_2;

    strlen_2 = strlen();
    return strlen_2 >= strlen() && (uint32)strstr() == 0;
}

// Compares two module names ignoring folders, case and the .dll ending.
bool is_same_dll_name(int64 arg_1, char *text_1) {
    int64 i;
    int value_1, value_2;
    bool result;
    char *j;

    for (i = arg_1 + 1;; ++i) {
        value_1 = *(uint8 *)(i - 1);
        if (value_1 != 47 && value_1 != 92 && !*(uint8 *)(i - 1))
            break;
    }
    for (j = text_1 + 1;; ++j) {
        value_2 = (uint8) * (j - 1);
        if (value_2 != 47 && value_2 != 92 && !*(j - 1))
            break;
    }
    result = (strchr() || (strlen(), !(uint32)strcasecmp())) && (uint32)strstr() == 0;
    return result;
}

// Computes the one-at-a-time hash of a name ignoring case.
int64 hash_name_lowercase(uint8 *pointer_1) {
    uint8 value_1, value_3;
    uint32 value_2, value_4;
    int64 savedregs;
    uint8 *pointer_2;

    value_1 = *pointer_1;
    if (*pointer_1) {
        savedregs = (int64)&savedregs;
        pointer_2 = pointer_1 + 1;
        value_2 = 0;
        do {
            value_3 = value_1 + 32;
            if ((uint8)(value_1 - 65) >= 0x1Au)
                value_3 = value_1;
            value_2 = (1025 * (value_2 + value_3)) ^ ((1025 * (value_2 + value_3)) >> 6);
            value_1 = *pointer_2++;
        } while (value_1);
        value_4 = 9 * value_2;
    } else {
        value_4 = 0;
    }
    return 32769 * (value_4 ^ (value_4 >> 11));
}

// Probably: scans up to 16 characters of a name and counts odd ones.
bool is_likely_hex_or_code_name(uint8 *pointer_1) {
    uint8 value_1;
    int64 value_2;
    int value_3, value_4, value_5, value_6;

    value_1 = *pointer_1;
    if (*pointer_1) {
        value_5 = 0;
        value_2 = 1;
        value_6 = 0;
        value_3 = 0;
        value_4 = 0;
        while (1) {
            if (value_2 == 16 || !snprintf())
                return 0;
            if (value_1 <= 0x55u) {
                if (value_1 == 48)
                    goto LABEL_15;
                if (value_1 == 72) {
                    if (value_4 > 4)
                        value_6 += 2;
                    else
                        value_4 += 2;
                    goto LABEL_22;
                }
            } else {
                switch (value_1) {
                case 'V':
                    if (value_3 > 7)
                        return 0;
                LABEL_17:
                    ++value_3;
                    goto LABEL_22;
                case 'X':
                LABEL_15:
                    ++value_5;
                    goto LABEL_22;
                case 'f':
                    if (value_3 > 7)
                        goto LABEL_20;
                    goto LABEL_17;
                }
            }
            if (value_4 > 5) {
            LABEL_20:
                ++value_6;
                goto LABEL_22;
            }
            ++value_4;
        LABEL_22:
            value_1 = pointer_1[value_2++];
            if (!value_1)
                return value_6 < 16 && value_5 < 2;
        }
    }
    return 1;
}

// Removes font and bold tags from a text the game returns, using ring buffers.
uint8 *strip_markup_from_game_text(uint64 *pointer_1, int64 arg_1, int64 arg_2) {
    int64 value_1, import_thunk_libc_1b8_2, value_3, import_thunk_libc_1b8_3, value_6, import_thunk_libc_1b8_9;
    uint64 import_thunk_libc_1b8_4;
    int64 value_4, value_5;
    int strncmp_2, value_8, value_10;
    uint32 value_7, value_9;
    uint8 *value_2;
    uint8 *import_thunk_libc_1b8_5;
    uint8 *import_thunk_libc_1b8_6;
    uint8 *import_thunk_libc_1b8_7;
    uint8 *import_thunk_libc_1b8_8;
    uint8 *forward_four_argument_search_2;
    char *text_1;
    uint8 *import_thunk_libc_1b8_10;
    uint8 *import_thunk_libc_1b8_11;

    value_1 = (*(int64(**)(uint64 *, int64, int64, uint64 *))(*(uint64 *)(*pointer_1 - 8LL) + 24LL))(pointer_1, arg_1, arg_2, pointer_1);
    if (!value_1)
        return 0;
    value_2 = (uint8 *)value_1;
    import_thunk_libc_1b8_2 = import_thunk_libc_1b8();
    value_3 = (int64)value_2;
    if (import_thunk_libc_1b8_2) {
        import_thunk_libc_1b8_3 = import_thunk_libc_1b8_2;
        import_thunk_libc_1b8_4 = import_thunk_libc_1b8();
        value_3 = (int64)value_2;
        if (import_thunk_libc_1b8_4) {
            import_thunk_libc_1b8_5 = (uint8 *)import_thunk_libc_1b8_4;
            value_10 = 0;
            import_thunk_libc_1b8_9 = import_thunk_libc_1b8_3;
            import_thunk_libc_1b8_6 = (uint8 *)(import_thunk_libc_1b8_3 + 3);
            if (import_thunk_libc_1b8_3 + 3 >= import_thunk_libc_1b8_4)
                goto LABEL_40;
            value_8 = 0;
            value_9 = 0;
            while (1) {
                if (*import_thunk_libc_1b8_6 == 60) {
                    do {
                        if (import_thunk_libc_1b8_6 < import_thunk_libc_1b8_5) {
                            value_4 = import_thunk_libc_1b8_5 - import_thunk_libc_1b8_6;
                            do {
                                if (*import_thunk_libc_1b8_6 == 62)
                                    goto LABEL_12;
                                ++import_thunk_libc_1b8_6;
                                --value_4;
                            } while (value_4);
                            import_thunk_libc_1b8_6 = import_thunk_libc_1b8_5;
                        }
                    LABEL_12:
                        if (++import_thunk_libc_1b8_6 >= import_thunk_libc_1b8_5)
                            goto LABEL_40;
                    } while (*import_thunk_libc_1b8_6 == 60);
                    strncmp_2 = strncmp();
                    LOW8(strncmp_2) = strncmp_2 == 0;
                    value_8 = strncmp_2;
                }
                import_thunk_libc_1b8_7 = import_thunk_libc_1b8_6;
                import_thunk_libc_1b8_8 = import_thunk_libc_1b8_6;
                if (import_thunk_libc_1b8_6 < import_thunk_libc_1b8_5) {
                    value_5 = import_thunk_libc_1b8_5 - import_thunk_libc_1b8_6;
                    do {
                        if (*import_thunk_libc_1b8_6 == 60)
                            goto LABEL_20;
                        ++import_thunk_libc_1b8_6;
                        --value_5;
                    } while (value_5);
                    import_thunk_libc_1b8_6 =
                        (uint8 *)(&import_thunk_libc_1b8_5[(uint64)import_thunk_libc_1b8_7] - import_thunk_libc_1b8_8);
                }
            LABEL_20:
                if (import_thunk_libc_1b8_7 >= import_thunk_libc_1b8_6)
                    goto LABEL_33;
                import_thunk_libc_1b8_10 = import_thunk_libc_1b8_8;
                import_thunk_libc_1b8_11 = import_thunk_libc_1b8_7;
                while (1) {
                    value_6 = 6;
                    if (!(uint32)strncmp())
                        goto LABEL_32;
                    value_7 = *import_thunk_libc_1b8_7;
                    value_6 = 1;
                    if (value_7 <= 0x1F)
                        break;
                    if (value_7 == 124 || value_7 == 73) {
                        LOW8(value_7) = 1;
                        value_9 = value_7;
                    } else if (value_7 != 32) {
                        goto LABEL_35;
                    }
                LABEL_32:
                    import_thunk_libc_1b8_7 += value_6;
                    if (import_thunk_libc_1b8_7 >= import_thunk_libc_1b8_6)
                        goto LABEL_33;
                }
                if (value_7 == 10 || value_7 == 13)
                    goto LABEL_32;
            LABEL_35:
                if ((uint8)value_8 && (uint64)(import_thunk_libc_1b8_6 - import_thunk_libc_1b8_10) <= 3 && !(uint32)strncmp()) {
                    memcpy_import();
                LABEL_33:
                    if (import_thunk_libc_1b8_6 < import_thunk_libc_1b8_5)
                        continue;
                }
            LABEL_40:
                value_3 = (int64)value_2;
                break;
            }
        }
    }
    forward_four_argument_search_2 =
        (uint8 *)forward_four_argument_search(value_3, (int64)&text_data_2d2f30 + 768 * (uint32)text_int_2d4730, 768, 0);
    if (forward_four_argument_search_2 == (uint8 *)&text_data_2d4740) {
        text_1 = (char *)&text_data_2d2f30 + 768 * (uint32)text_int_2d4730;
        strlen();
        memcpy_import();
        forward_four_argument_search_2 = text_1;
    }
    if (forward_four_argument_search_2 != value_2) {
        text_int_2d4730 = ((uint8)text_int_2d4730 + 1) & 7;
        return forward_four_argument_search_2;
    }
    return value_2;
}

// Computes a 64-bit hash of a string.
uint64 hash_text_key(int128 *pointer_1) {
    uint64 value_1, value_3, value_8, value_10, value_11, value_12, value_13, value_14, value_15;
    char value_2, value_5;
    int64 value_4, i, value_6, value_7, value_9;
    int128 wide_1;
    char *text_1;
    char *text_2;
    char *text_3;
    uint64 *pointer_2;
    char *text_4;

    if ((*(uint8 *)pointer_1 & 1) != 0) {
        basic_string_init((uint64 *)&wide_1, *((uint64 *)pointer_1 + 2), *((uint64 *)pointer_1 + 1));
    } else {
        text_4 = (char *)*((uint64 *)pointer_1 + 2);
        wide_1 = *pointer_1;
    }
    text_1 = (char *)&wide_1 + 1;
    value_1 = (uint8)wide_1 >> 1;
    value_2 = wide_1 & 1;
    value_3 = *((uint64 *)&wide_1 + 1);
    text_2 = text_4;
    text_3 = text_4;
    if ((wide_1 & 1) == 0)
        text_3 = (char *)&wide_1 + 1;
    value_4 = *((uint64 *)&wide_1 + 1);
    if ((wide_1 & 1) == 0)
        value_4 = (uint8)wide_1 >> 1;
    if (value_4) {
        for (i = 0; i != value_4; ++i) {
            value_5 = text_3[i];
            if ((uint8)(value_5 - 65) <= 0x19u)
                text_3[i] = value_5 | 0x20;
        }
        value_3 = *((uint64 *)&wide_1 + 1);
        text_2 = text_4;
        value_2 = wide_1 & 1;
        value_1 = (uint8)wide_1 >> 1;
    }
    if (value_2) {
        text_1 = text_2;
        value_1 = value_3;
    }
    if (value_1 >= 0x10) {
        value_8 = value_1 >> 4;
        pointer_2 = text_1 + 8;
        value_7 = 0;
        value_6 = 0;
        do {
            value_9 = 5 * (value_6 + __ROL8__(value_7 ^ (0x4CF5AD432745937FLL * ((0x88A129EA80000000LL * *(pointer_2 - 1)) |
                                                                                 ((0x87C37B91114253D5LL * *(pointer_2 - 1)) >> 33))),
                                              27));
            value_7 = value_9 + 1390208809;
            value_6 = 5 * (__ROL8__(value_6 ^ (0x87C37B91114253D5LL *
                                               ((0x4E8B26FE00000000LL * *pointer_2) | ((uint64)(0x4CF5AD432745937FLL * *pointer_2) >> 31))),
                                    31) +
                           value_9 + 1390208809) +
                      944331445;
            pointer_2 += 2;
            --value_8;
        } while (value_8);
    } else {
        value_6 = 0;
        value_7 = 0;
    }
    value_10 = value_1 & 0xFFFFFFFFFFFFFFF0LL;
    value_11 = 0;
    switch (value_1 & 0xF) {
    case 1uLL:
        goto LABEL_35;
    case 2uLL:
        goto LABEL_34;
    case 3uLL:
        goto LABEL_33;
    case 4uLL:
        goto LABEL_32;
    case 5uLL:
        goto LABEL_31;
    case 6uLL:
        goto LABEL_30;
    case 7uLL:
        goto LABEL_29;
    case 8uLL:
        goto LABEL_28;
    case 9uLL:
        goto LABEL_27;
    case 0xAuLL:
        goto LABEL_26;
    case 0xBuLL:
        goto LABEL_25;
    case 0xCuLL:
        goto LABEL_24;
    case 0xDuLL:
        goto LABEL_23;
    case 0xEuLL:
        goto LABEL_22;
    case 0xFuLL:
        value_11 = (uint64)(uint8)text_1[value_10 + 14] << 48;
    LABEL_22:
        value_11 |= (uint64)(uint8)text_1[value_10 + 13] << 40;
    LABEL_23:
        value_11 ^= (uint64)(uint8)text_1[value_10 + 12] << 32;
    LABEL_24:
        value_11 ^= (uint8)text_1[value_10 + 11] << 24;
    LABEL_25:
        value_11 ^= (uint8)text_1[value_10 + 10] << 16;
    LABEL_26:
        value_11 ^= (uint8)text_1[value_10 + 9] << 8;
    LABEL_27:
        value_12 = value_11 ^ (uint8)text_1[value_10 + 8];
        value_6 ^= 0x87C37B91114253D5LL * ((0x4E8B26FE00000000LL * value_12) | ((0x4CF5AD432745937FLL * value_12) >> 31));
    LABEL_28:
        value_11 = (uint64)(uint8)text_1[value_10 + 7] << 56;
    LABEL_29:
        value_11 |= (uint64)(uint8)text_1[value_10 + 6] << 48;
    LABEL_30:
        value_11 ^= (uint64)(uint8)text_1[value_10 + 5] << 40;
    LABEL_31:
        value_11 ^= (uint64)(uint8)text_1[value_10 + 4] << 32;
    LABEL_32:
        value_11 ^= (uint8)text_1[value_10 + 3] << 24;
    LABEL_33:
        value_11 ^= (uint8)text_1[value_10 + 2] << 16;
    LABEL_34:
        value_11 ^= (uint8)text_1[value_10 + 1] << 8;
    LABEL_35:
        value_7 ^= 0x4CF5AD432745937FLL * ((0x88A129EA80000000LL * (value_11 ^ (uint8)text_1[value_10])) |
                                           ((0x87C37B91114253D5LL * (value_11 ^ (uint8)text_1[value_10])) >> 33));
        break;
    default:
        break;
    }
    if (value_2)
        operator_delete();
    value_13 = value_1 ^ value_6;
    value_14 = value_13 + (value_1 ^ value_7);
    value_15 = 0xFF51AFD7ED558CCDLL * ((value_13 + value_14) ^ ((value_13 + value_14) >> 33));
    return ((0xC4CEB9FE1A85EC53LL *
             ((0xFF51AFD7ED558CCDLL * (value_14 ^ (value_14 >> 33))) ^ ((0xFF51AFD7ED558CCDLL * (value_14 ^ (value_14 >> 33))) >> 33))) ^
            ((0xC4CEB9FE1A85EC53LL *
              ((0xFF51AFD7ED558CCDLL * (value_14 ^ (value_14 >> 33))) ^ ((0xFF51AFD7ED558CCDLL * (value_14 ^ (value_14 >> 33))) >> 33))) >>
             33)) +
           ((0xC4CEB9FE1A85EC53LL * (value_15 ^ (value_15 >> 33))) ^ ((0xC4CEB9FE1A85EC53LL * (value_15 ^ (value_15 >> 33))) >> 33));
}

// Makes a string from a C text and hashes it.
int64 hash_picture_name(int64 arg_1) {
    uint64 hash_text_key_2;
    int128 wide_1;

    string_assign_from_cstring((int64 *)&wide_1, arg_1);
    hash_text_key_2 = hash_text_key(&wide_1);
    if ((wide_1 & 1) != 0)
        operator_delete();
    return hash_text_key_2;
}

// Returns the length of a text up to a limit.
uint64 measure_text_length_limited(int64 arg_1, uint64 arg_2) {
    uint64 result;

    result = 0;
    if (arg_1) {
        do {
            if (!AT(uint8, arg_1, result))
                break;
            ++result;
        } while (result <= arg_2);
    }
    return result;
}

// Copies text into a buffer without cutting a UTF-8 character.
int64 copy_text_to_buffer(int64 arg_1, int64 arg_2, uint32 arg_3) {
    uint64 strlen_2, strlen_3, strlen_4;

    strlen_2 = strlen();
    if (arg_2 && (int)arg_3 > 0) {
        strlen_3 = arg_3 - 1LL;
        if (strlen_2 < arg_3)
            strlen_3 = strlen_2;
        if (strlen_3 < strlen_2 && strlen_3) {
            while ((AT(uint8, arg_1, strlen_3) & 0xC0) == 0x80) {
                strlen_4 = strlen_3 - 1;
                if (strlen_3 - 1 < strlen_2) {
                    if (--strlen_3)
                        continue;
                }
                goto LABEL_12;
            }
        }
        strlen_4 = strlen_3;
    LABEL_12:
        memcpy_import();
        AT(uint8, arg_2, strlen_4) = 0;
    }
    return (uint32)strlen_2;
}

// Allocates a copy of a text.
int64 duplicate_text(int64 arg_1) {
    int64 strlen_2;
    uint64 malloc_2;

    strlen_2 = strlen();
    malloc_2 = malloc(strlen_2 + 1);
    if (malloc_2)
        memcpy_import();
    return malloc_2;
}

// Appends a text to a growing string.
int64 *append_text_to_builder(int64 *pointer_1, int64 story_error_text) {
    int64 strlen_2, value_2, malloc_3;
    uint64 value_1, malloc_2;

    strlen_2 = strlen();
    value_1 = strlen_2 + pointer_1[1] + 1;
    if (value_1 <= pointer_1[2]) {
    LABEL_6:
        memcpy_import();
        pointer_1[1] += strlen_2;
        return pointer_1;
    }
    value_2 = 2 * value_1;
    malloc_2 = malloc(value_2);
    if (malloc_2) {
        malloc_3 = malloc_2;
        if (*pointer_1)
            memcpy_import();
        free();
        *pointer_1 = malloc_3;
        pointer_1[2] = value_2;
        goto LABEL_6;
    }
    return pointer_1;
}

// Formats a number and appends it.
int64 append_number_to_builder(int64 arg_1, int64 story_node_state) {
    uint8 story_error_text[48];

    measure_text_length_import();
    append_text_to_builder((int64 *)arg_1, story_error_text);
    return arg_1;
}

extern _UNKNOWN inside_6ed00;

// Returns zero for an empty name, else hashes it. Careful: it goes on inside of another function, and this C
// does not show what it hands over; the ELF uses the exact code.
int64 hash_name_if_present(uint8 *pointer_1) {
    int64 value_1, value_2;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    if (!*pointer_1)
        continue_at(inside_6ed00);
    return hash_name_lowercase_6ecc3(pointer_1, value_2, value_1, *pointer_1);
}

// Computes the game's one-at-a-time hash of a lower-cased name.
int64 hash_name_lowercase_6ecc3(int64 arg_1, int64 arg_2, int64 arg_3, uint8 arg_4) {
    uint32 value_1;
    uint8 value_2, value_3, value_4;
    uint8 *pointer_1;

    pointer_1 = (uint8 *)(arg_1 + 1);
    value_1 = 0;
    do {
        value_2 = arg_4 - 65;
        value_3 = arg_4;
        value_4 = arg_4 | 0x20;
        if (value_2 >= 0x1Au)
            value_4 = value_3;
        value_1 = (1025 * (value_1 + value_4)) ^ ((1025 * (value_1 + value_4)) >> 6);
        arg_4 = *pointer_1++;
    } while (arg_4);
    return 32769 * ((9 * value_1) ^ ((9 * value_1) >> 11));
}

// Handles sign and hex prefix before reading a number.
int64 parse_integer_prefix(uint8 *pointer_1) {
    char value_1;
    int64 value_2;
    int64 result;
    uint32 *pointer_2;
    char *text_1;

    // Never set in the original either: leftovers of the registers.
    pointer_2 = 0;
    text_1 = &pointer_1[((*pointer_1 - 43) & 0xFD) == 0];
    value_1 = *text_1;
    if (*text_1 == 48) {
        value_2 = (text_1[1] & 0xDF) == 88;
        text_1 += 2 * value_2;
        value_1 = *text_1;
    } else {
        LOW8(value_2) = 0;
    }
    if (!value_1)
        return 0;
    LOW8(result) = parse_integer_digits(text_1, pointer_2, value_1, value_2);
    return result;
}

// Converts decimal or hex digits and checks the range. Careful: this C does not know where the original gets al
// from; the ELF uses the exact code.
char parse_integer_digits(int64 arg_1, uint32 *pointer_1, char arg_2, uint8 arg_3) {
    char value_1;
    int64 value_2, value_3, value_6;
    uint32 value_4;
    uint8 value_5;
    char *text_1;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 10;
    if (arg_3)
        value_2 = 16;
    text_1 = (char *)(arg_1 + 1);
    value_3 = 0;
    do {
        if ((uint8)(arg_2 - 48) > 9u) {
            if (!arg_3)
                return 0;
            value_5 = arg_2 | 0x20;
            if ((uint8)(value_5 - 97) > 5u)
                return 0;
            value_4 = value_5 - 87;
        } else {
            value_4 = (uint8)(arg_2 - 48);
        }
        value_3 = value_2 * value_3 + value_4;
        if (value_3 >= 0x100000000LL)
            return 0;
        arg_2 = *text_1++;
    } while (arg_2);
    value_6 = -value_3;
    if (value_1 != 45)
        value_6 = value_3;
    if ((((int)value_6 == value_6) | arg_3) == 1) {
        *pointer_1 = value_6;
        return 1;
    }
    return 0;
}

// Narrows a text range to skip blanks at both ends.
uint8 *trim_white_space(uint8 *pointer_1, uint8 *snprintf_2) {
    int64 value_1;
    uint64 value_2, value_3;
    uint8 *snprintf_3;
    uint8 *result;

    snprintf_3 = snprintf_2;
    result = pointer_1;
    value_1 = 0x100002200LL;
    if (pointer_1 < snprintf_2) {
        while (1) {
            value_2 = *result;
            if (value_2 > 0x20 || !_bittest64(&value_1, value_2))
                break;
            if (++result == snprintf_3) {
                result = snprintf_3;
                break;
            }
        }
    }
    while (snprintf_3 > result) {
        value_3 = *(snprintf_3 - 1);
        if (value_3 > 0x20)
            break;
        if (!_bittest64(&value_1, value_3))
            break;
        --snprintf_3;
    }
    return result;
}

// Compares a text range with a name.
bool equals_text_ignoring_case(int64 trim_white_space_2, int64 arg_1, int64 arg_2) {
    return arg_1 - trim_white_space_2 == strlen() && (uint32)strcasecmp() == 0;
}

// Tells whether bytes form valid UTF-8.
char check_utf8_text(int64 arg_1, uint64 arg_2) {
    uint64 value_1;
    char value_2, result;
    int64 value_3, value_4;

    if (!arg_2)
        return 1;
    value_1 = 0;
    while (1) {
        value_2 = AT(uint8, arg_1, value_1);
        if (value_2 < 0) {
            value_3 = 1;
            if ((uint8)(value_2 + 62) >= 0x1Eu) {
                value_3 = 2;
                if ((value_2 & 0xF0) != 0xE0) {
                    value_3 = 9;
                    if ((uint8)(value_2 + 16) < 5u)
                        value_3 = 3;
                }
            }
        } else {
            value_3 = 0;
        }
        result = 0;
        if (!value_2 || (uint32)value_3 == 9)
            return result;
        if (JOIN128(value_3 + value_1, value_3) >= JOIN128(arg_2, 1))
            return 0;
        if (value_3) {
            value_4 = 0;
            while ((*(uint8 *)(arg_1 + 1 + value_1 + value_4) & 0xC0) == 0x80) {
                if (value_3 == ++value_4)
                    goto LABEL_16;
            }
            return 0;
        }
    LABEL_16:
        value_1 += value_3 + 1;
        if (value_1 >= arg_2)
            return 1;
    }
}

// Accepts text without control characters and within a length.
char check_display_text(uint8 *pointer_1, uint64 arg_1, char arg_2) {
    uint8 value_1;
    char result;
    uint8 *pointer_2;

    if (measure_text_length_limited(pointer_1, arg_1) - 1 >= arg_1)
        return 0;
    value_1 = *pointer_1;
    if (*pointer_1) {
        pointer_2 = pointer_1 + 1;
        result = 0;
        do {
            if (value_1 > 0x1Fu) {
                if (value_1 == 127)
                    return 0;
            } else if (value_1 != 10 || !arg_2) {
                return result;
            }
            value_1 = *pointer_2++;
        } while (value_1);
    }
    return 1;
}

// Cuts a text into numbered fixed-size lines.
char split_text_into_lines(int64 arg_1, int64 arg_2, int arg_3) {
    int64 value_1, value_2, value_3, value_5;
    uint8 value_4;
    char result;

    AT(uint32, arg_2, 4) = 0;
LABEL_2:
    value_1 = arg_1 + 1;
    value_2 = 0;
    while (*(uint8 *)(value_1 - 1) && *(uint8 *)(value_1 - 1) != 10) {
        ++value_2;
        ++value_1;
    }
    if ((uint64)(value_2 - 64) < 0xFFFFFFFFFFFFFFC1LL || AT(uint32, arg_2, 4) == arg_3)
        return 0;
    value_3 = 0;
    while (1) {
        value_4 = AT(uint8, arg_1, value_3);
        result = 0;
        if (value_4 < 0x20u || value_4 == 127)
            return result;
        if (value_2 == ++value_3) {
            memcpy_import();
            value_5 = AT(int, arg_2, 4);
            AT(uint32, arg_2, 4) = value_5 + 1;
            *(uint8 *)(value_2 + arg_2 + 40 + (value_5 << 6)) = 0;
            arg_1 = value_1;
            if (*(uint8 *)(value_1 - 1))
                goto LABEL_2;
            return 1;
        }
    }
}

// Checks a string's length and that it has no control characters.
bool is_valid_row_text(uint8 *pointer_1, uint64 arg_1, int arg_2) {
    bool result;
    uint8 value_1;
    uint8 *pointer_2;

    if (!arg_2 || (result = 1, pointer_1) && *pointer_1) {
        if (measure_text_length_limited(pointer_1, arg_1) - 1 >= arg_1) {
            return 0;
        } else {
            value_1 = *pointer_1;
            if (*pointer_1) {
                pointer_2 = pointer_1 + 1;
                do {
                    result = value_1 >= 0x20u && value_1 != 127;
                    if (!result)
                        break;
                    value_1 = *pointer_2++;
                } while (value_1);
            } else {
                return 1;
            }
        }
    }
    return result;
}

// Sets a game text label and returns success.
int64 set_text_label(int64 hash_name_lowercase_2, int64 arg_1) {
    return (uint8)request_game_texture(hash_name_lowercase_2, arg_1, 0);
}

// Tests whether a file name ends with a given suffix.
bool has_file_suffix(int64 arg_1, int64 arg_2) {
    uint64 strlen_2;

    strlen_2 = strlen();
    return strlen_2 > strlen() && (uint32)strstr() == 0;
}

// Probably: compares a name with seven listed strings.
bool is_name_not_listed_89edb(int64 arg_1) {
    int64 value_1;
    int strcmp_2;
    bool value_2;

    value_1 = 0;
    do {
        strcmp_2 = strcmp();
        if (!strcmp_2)
            break;
        value_2 = value_1 == 56;
        value_1 += 8;
    } while (!value_2);
    return strcmp_2 != 0;
}

// Checks a string's length and that it has no control characters.
bool is_printable_card_text(uint8 *pointer_1) {
    uint8 value_1;
    bool result;
    uint8 *pointer_2;

    if (measure_text_length_limited(pointer_1, 0xFFu) - 1 > 0xFE)
        return 0;
    value_1 = *pointer_1;
    if (!*pointer_1)
        return 1;
    pointer_2 = pointer_1 + 1;
    do {
        result = value_1 >= 0x20u && value_1 != 127;
        if (!result)
            break;
        value_1 = *pointer_2++;
    } while (value_1);
    return result;
}

extern _UNKNOWN inside_9bb24;

// Returns false for a null string, else checks it. Careful: it goes on inside of another function, and this C
// does not show what it hands over; the ELF uses the exact code.
int64 is_valid_optional_text(int64 arg_1, int64 arg_2) {
    int64 result;

    if (!arg_1)
        continue_at(inside_9bb24);
    LOW8(result) = is_printable_text((uint8 *)arg_1);
    return result;
}

// Checks length and absence of control characters.
bool is_printable_text(uint8 *pointer_1) {
    uint8 value_1;
    bool result;
    uint8 *pointer_2;

    if (*pointer_1) {
        if (measure_text_length_limited(pointer_1, 0xFFu) - 1 > 0xFE) {
            return 0;
        } else {
            value_1 = *pointer_1;
            if (*pointer_1) {
                pointer_2 = pointer_1 + 1;
                do {
                    result = value_1 >= 0x20u && value_1 != 127;
                    if (!result)
                        break;
                    value_1 = *pointer_2++;
                } while (value_1);
            } else {
                return 1;
            }
        }
    }
    return result;
}

extern _UNKNOWN inside_9bb6f;

// Checks pointer and count before checking labels. Careful: it goes on inside of another function, and this C
// does not show what it hands over; the ELF uses the exact code.
int64 check_label_array_arguments(int64 arg_1, int arg_2) {
    if (!arg_1 || (uint32)(arg_2 - 1) > 3)
        continue_at(inside_9bb6f);
    return are_labels_valid(arg_1, arg_2);
}

// Checks every string of an array.
int64 are_labels_valid(int64 arg_1, uint32 arg_2) {
    int64 value_1, result;

    value_1 = 0;
    do {
        result = is_valid_optional_text(*(uint64 *)(arg_1 + 8 * value_1), 0);
        if (!(uint8)result)
            break;
    } while (arg_2 - 1LL != value_1++);
    return result;
}

// Checks up to five strings and joins them.
int64 join_page_lines(int64 arg_1, uint32 arg_2, uint8 *pointer_1) {
    uint32 is_valid_optional_text_2;
    int64 value_1, value_2;

    *pointer_1 = 0;
    if (arg_2 <= 5) {
        LOW8(is_valid_optional_text_2) = arg_2 == 0 || arg_1 != 0;
        if (arg_2 && arg_1) {
            value_1 = 0;
            value_2 = 0;
            do {
                is_valid_optional_text_2 = is_valid_optional_text(*(uint64 *)(arg_1 + 8 * value_1), 0);
                if (!(uint8)is_valid_optional_text_2)
                    break;
                value_2 += (int)measure_text_length_import();
                ++value_1;
            } while (arg_2 != value_1);
        }
    } else {
        return 0;
    }
    return is_valid_optional_text_2;
}

// Appends bytes to a growing terminated buffer.
int64 append_to_text_buffer(int64 arg_1, int64 arg_2, int64 strlen_2) {
    uint64 value_1;
    int64 value_2, result, value_3, value_4;

    value_1 = strlen_2 + AT(uint64, arg_1, 8) + 1;
    if (value_1 <= AT(uint64, arg_1, 16)) {
    LABEL_6:
        memcpy_import();
        result = *(uint64 *)arg_1;
        value_4 = AT(uint64, arg_1, 8) + strlen_2;
        AT(uint64, arg_1, 8) = value_4;
        AT(uint8, result, value_4) = 0;
        return result;
    }
    value_2 = 2 * value_1;
    result = malloc(value_2);
    if (result) {
        value_3 = result;
        if (AT(uint64, arg_1, 8))
            memcpy_import();
        free();
        *(uint64 *)arg_1 = value_3;
        AT(uint64, arg_1, 16) = value_2;
        goto LABEL_6;
    }
    AT(uint8, arg_1, 24) = 0;
    return result;
}

// Moves start and end pointers past surrounding white space.
uint8 *trim_white_space_cb45a(uint8 *pointer_1, uint8 *pointer_2) {
    int64 value_1;
    uint64 value_2, value_3;
    uint8 *pointer_3;
    uint8 *result;

    pointer_3 = pointer_2;
    result = pointer_1;
    value_1 = 0x100002200LL;
    if (pointer_1 < pointer_2) {
        while (1) {
            value_2 = *result;
            if (value_2 > 0x20 || !_bittest64(&value_1, value_2))
                break;
            if (++result == pointer_3) {
                result = pointer_3;
                break;
            }
        }
    }
    while (pointer_3 > result) {
        value_3 = *(pointer_3 - 1);
        if (value_3 > 0x20)
            break;
        if (!_bittest64(&value_1, value_3))
            break;
        --pointer_3;
    }
    return result;
}

// Decodes one UTF-8 character and advances the position.
int64 decode_utf8_character(int64 environment_value, int64 strlen_2, int64 *pointer_1) {
    int64 value_1, value_2, result, value_5, i;
    uint32 value_3, value_4, value_6;

    value_1 = *pointer_1;
    value_2 = *pointer_1 + 1;
    *pointer_1 = value_2;
    result = AT(uint8, environment_value, value_1);
    value_3 = 1;
    if ((uint8)(result + 62) < 0x1Eu || (value_3 = 2, (result & 0xF0) == 0xE0) || (value_3 = 3, (uint8)(result + 16) <= 4u)) {
        if (strlen_2 - value_1 > (uint64)value_3) {
            value_4 = result & (0x3Fu >> value_3);
            value_5 = environment_value + value_1 + 1;
            for (i = 0; i != value_3; value_4 = (value_4 << 6) | *(uint8 *)(value_5 + i++) & 0x3F) {
                value_6 = value_4;
                if ((AT(uint8, value_5, i) & 0xC0) != 0x80)
                    return result;
            }
            if (value_3 == 3) {
                if ((value_6 << 6) - 1114112 < 0xFFF00000)
                    return result;
            } else if (value_3 == 2 && (value_4 < 0x800 || (value_6 & 0x3FFFFE0) == 0x360)) {
                return result;
            }
            *pointer_1 = value_3 + value_2;
            return value_4;
        }
    }
    return result;
}

// Decodes one UTF-16 character, joining surrogate pairs.
int64 decode_utf16_character(int64 arg_1, int64 arg_2, int64 *pointer_1) {
    int64 value_1, value_2, result;
    int value_3;

    value_1 = *pointer_1;
    value_2 = *pointer_1 + 1;
    *pointer_1 = value_2;
    result = *(uint16 *)(arg_1 + 2 * value_1);
    if (value_2 != arg_2 && (uint32)(result - 56320) >= 0xFFFFFC00) {
        value_3 = *(uint16 *)(arg_1 + 2 * value_1 + 2);
        if ((*(uint16 *)(arg_1 + 2 * value_1 + 2) & 0xFC00) == 0xDC00) {
            *pointer_1 = value_1 + 2;
            return (uint32)(value_3 + ((uint32)result << 10) - 56613888);
        }
    }
    return result;
}

// Appends UTF-8 text to a wide output buffer.
void append_utf8_as_wide(int64 *pointer_1, int64 environment_value, uint64 strlen_2) {
    uint64 value_1, value_2, value_3;
    uint32 decode_utf8_character_2;
    int64 value_4;

    value_3 = 0;
    if (strlen_2) {
        value_4 = *pointer_1;
        value_1 = pointer_1[1];
        value_2 = pointer_1[2];
        do {
            decode_utf8_character_2 = decode_utf8_character(environment_value, strlen_2, (int64 *)&value_3);
            if (decode_utf8_character_2 >= (uint32)0x10000LL) {
                if (value_2 < value_1)
                    *(uint16 *)(value_4 + 2 * value_2) = ((decode_utf8_character_2 + 67043328) >> 10) - 10240;
                ++value_2;
                LOW16(decode_utf8_character_2) = decode_utf8_character_2 & 0x3FF | 0xDC00;
            }
            if (value_2 < value_1)
                *(uint16 *)(value_4 + 2 * value_2) = decode_utf8_character_2;
            pointer_1[2] = ++value_2;
        } while (value_3 < strlen_2);
    }
}

// Compares a wide name with a narrow one ignoring case.
bool equals_name_ignoring_case(int64 malloc_2, char *text_1) {
    char value_1;
    int64 value_2;
    int value_3, value_4;
    bool result;

    value_1 = *text_1;
    value_2 = 0;
    while (value_1) {
        value_3 = *(uint16 *)(malloc_2 + 2 * value_2);
        value_4 = value_1;
        if (value_3 != value_1) {
            result = 0;
            if ((uint16)value_3 < 0x61u || value_3 - 32 != value_4)
                return result;
        }
        value_1 = text_1[++value_2];
    }
    return *(uint16 *)(malloc_2 + 2 * value_2) == 0;
}

// Compares two wide strings ignoring ASCII case.
bool equals_wide_ignoring_case(int16 *pointer_1, int16 *pointer_2) {
    int16 value_1, value_2, value_3, value_4, value_5, value_6;
    int16 *pointer_3;

    value_1 = *pointer_1;
    if (*pointer_1) {
        pointer_3 = pointer_1 + 1;
        while (1) {
            value_2 = value_1 + 32;
            if ((uint16)(value_1 - 65) >= 0x1Au)
                value_2 = value_1;
            value_3 = *pointer_2 + 32;
            if ((uint16)(*pointer_2 - 65) >= 0x1Au)
                value_3 = *pointer_2;
            if (value_2 != value_3)
                break;
            ++pointer_2;
            value_1 = *pointer_3++;
            if (!value_1)
                goto LABEL_9;
        }
    } else {
    LABEL_9:
        value_1 = 0;
    }
    value_4 = value_1 + 32;
    if ((uint16)(value_1 - 65) >= 0x1Au)
        value_4 = value_1;
    value_5 = *pointer_2;
    value_6 = *pointer_2 + 32;
    if ((uint16)(value_5 - 65) >= 0x1Au)
        value_6 = value_5;
    return value_4 == value_6;
}

// Tells whether a string holds exactly one UTF-8 character.
bool is_single_utf8_character(char *text_1) {
    char value_1;
    int64 value_2, value_3;

    if (text_1) {
        value_1 = *text_1;
        if (*text_1) {
            value_2 = 1;
            if (value_1 >= 0)
                return text_1[value_2] == 0;
            value_2 = 2;
            if ((uint8)value_1 >= 0xE0u)
                value_2 = 4LL - ((uint8)value_1 < 0xF0u);
            value_3 = 1;
            while (text_1[value_3]) {
                if (value_2 == ++value_3)
                    return text_1[value_2] == 0;
            }
        }
    }
    return 0;
}

// Returns the game's text for a hash.
int64 get_label_for_hash(int64 arg_1) {
    if ((uint32)arg_1 && *((uint64 *)&world_block_4892b0 + 1))
        return (*((int64(**)(int64, uint64)) & world_block_4892b0 + 1))(arg_1, 0);
    else
        return 0;
}

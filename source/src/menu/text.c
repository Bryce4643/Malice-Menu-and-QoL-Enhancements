// ============================================================================
//  Text
//  Formatting, appending, comparing and converting text.
//
//  In this file:
//    Formatting Text                              9
//    Appending Text                               13
//    Formatting Numbers                           14
//    Comparing And Searching                      14
//    Converting Text                              5
// ============================================================================

#include "functions.h"

// ============================================================================
//  Formatting Text
// ============================================================================

// Formats text into a buffer with variable arguments.
int64 format_string(int64 arg_1, int64 arg_2, int64 text, ...) {
    gcc_va_list va;

    va_start(va, text);
    return (int64)format_string_args((uint8 *)arg_1, arg_2, (char *)text, &va[0].gp_offset);
}

// Small printf formatter into a bounded buffer.
uint8 *format_string_args(uint8 *pointer_1, uint64 arg_1, char *text, uint32 *pointer_2) {
    int value_1;
    char value_2, value_3, value_14;
    uint32 value_4;
    uint64 value_5, value_8, value_9;
    int64 value_6, value_7, value_10, value_12;
    bool value_11, value_13;
    char *text_1;
    char **pointer_3;
    int64 *pointer_4;
    char *text_2;
    int *pointer_5;
    uint8 buffer_1[73];

    value_1 = 1212417;
    while (1) {
        value_2 = *text;
        if (!*text || (uint64)pointer_1 >= arg_1)
            break;
        text_1 = text + 1;
        if (value_2 == 37) {
            value_3 = *text_1;
            value_4 = (uint8)*text_1 - 100;
            if (value_4 <= 0x14 && _bittest(&value_1, value_4)) {
                text += 2;
                if (value_3 == 115) {
                    value_5 = *pointer_2;
                    if (value_5 > 0x28) {
                        pointer_3 = (char **)*((uint64 *)pointer_2 + 1);
                        *((uint64 *)pointer_2 + 1) = pointer_3 + 1;
                    } else {
                        pointer_3 = (char **)(*((uint64 *)pointer_2 + 2) + value_5);
                        *pointer_2 = value_5 + 8;
                    }
                    text_2 = *pointer_3;
                    if (!text_2)
                        text_2 = "-";
                    while (*text_2 && (uint64)pointer_1 < arg_1)
                        *pointer_1++ = *text_2++;
                } else {
                    value_6 = *pointer_2;
                    if (value_3 == 120) {
                        if ((uint32)value_6 > 0x28) {
                            pointer_4 = (int64 *)*((uint64 *)pointer_2 + 1);
                            *((uint64 *)pointer_2 + 1) = pointer_4 + 1;
                        } else {
                            pointer_4 = (int64 *)(value_6 + *((uint64 *)pointer_2 + 2));
                            *pointer_2 = value_6 + 8;
                        }
                        value_7 = *pointer_4;
                        value_8 = 16;
                    } else {
                        if ((uint32)value_6 > 0x28) {
                            pointer_5 = (int *)*((uint64 *)pointer_2 + 1);
                            *((uint64 *)pointer_2 + 1) = pointer_5 + 2;
                        } else {
                            pointer_5 = (int *)(*((uint64 *)pointer_2 + 2) + value_6);
                            *pointer_2 = value_6 + 8;
                        }
                        value_7 = *pointer_5;
                        value_8 = 10;
                    }
                    value_9 = (uint32)value_7;
                    value_10 = -value_7;
                    value_11 = value_3 == 100 && value_7 < 0;
                    if (!value_11)
                        value_10 = value_7;
                    if (value_3 != 117)
                        value_9 = value_10;
                    value_12 = 22;
                    do {
                        buffer_1[value_12-- + 2] = a0123456789abcd_0[value_9 % value_8];
                        value_13 = value_8 <= value_9;
                        value_9 /= value_8;
                    } while (value_13);
                    if (value_3 == 120)
                        *(uint16 *)&buffer_1[value_12 + 1] = 30768;
                    else
                        value_12 += 2;
                    if (value_11)
                        buffer_1[value_12--] = 45;
                    while (value_12 <= 23 && (uint64)pointer_1 < arg_1) {
                        value_14 = buffer_1[++value_12];
                        *pointer_1++ = value_14;
                    }
                }
            } else {
                *pointer_1++ = 37;
                text += (value_3 == 37) + 1;
            }
        } else {
            *pointer_1++ = value_2;
            ++text;
        }
    }
    return pointer_1;
}

// Returns a small buffer reserved for the current thread.
char *get_thread_text_buffer(void) {
    int64 value_1, value_4;
    int64 value_3;
    char *text_1;
    char *value_2;

    text_1 = (char *)&text_data_2df4e0;
    value_1 = 0;
    value_2 = (char *)&text_data_2df4fc;
    value_3 = __readfsqword(0);
    while (value_1 != 56) {
        value_4 = *(uint64 *)((char *)&text_data_2df4a0 + value_1);
        if (value_4 == value_3 || !value_4 && !atomic_compare_exchange((volatile int64 *)((char *)&text_data_2df4a0 + value_1), value_3, 0))
            return text_1;
        text_1 += 4;
        value_1 += 8;
    }
    return value_2;
}

// Appends a (M) or (F) style tag to a name that has none.
int64 append_gender_tag(int64 text, int arg_1) {
    int has_gender_tag_2;
    int64 value_1;
    bool value_2;

    has_gender_tag_2 = has_gender_tag((uint8 *)text);
    value_1 = text + 3;
    do {
        value_2 = *(uint8 *)(value_1 - 3) == 0;
        ++value_1;
    } while (!value_2);
    if (has_gender_tag_2 != 0 || arg_1 == 0) {
        value_1 -= 4;
    } else {
        *(uint16 *)(value_1 - 4) = 10272;
        *(uint8 *)(value_1 - 2) = arg_1;
        *(uint16 *)(value_1 - 1) = 41;
    }
    return value_1;
}

// Tells whether a name already contains a male or female tag.
int64 has_gender_tag(uint8 *text) {
    int64 result;
    int buffer_1[5];

    result = 0;
    while (*text && !(uint32)result) {
        result = 0;
        if (*text == 40)
            result = parse_gender_tag(text, buffer_1);
        ++text;
    }
    return result;
}

// Parses a (male) or (female) tag and returns its initial and length.
int64 parse_gender_tag(uint8 *text, int *pointer_1) {
    int64 result, value_3, value_5;
    int value_1, value_2, value_6, value_7;
    char value_4;
    char *text_2;

    result = 0;
    if (*text == 40) {
        value_1 = (char)text[1];
        value_2 = text[1] | 0x20;
        if (value_2 == 109 || value_2 == 102) {
            text_2 = "female";
            if ((text[1] | 0x20) == 0x6D)
                text_2 = "male";
            value_3 = 0;
            while (1) {
                value_4 = text_2[value_3 + 1];
                value_5 = value_3;
                if (!value_4)
                    break;
                ++value_3;
                if (text[value_5 + 2] != value_4) {
                    result = 0;
                    if (value_5 || (value_1 & 0x20) != 0)
                        return result;
                LABEL_15:
                    value_6 = 1;
                LABEL_16:
                    value_7 = (uint8)text[value_5 + 2];
                    if (value_7 == 44 || value_7 == 41) {
                        *pointer_1 = value_6;
                        return value_1 & 0xFFFFFFDF;
                    }
                    return 0;
                }
            }
            if (value_3) {
                value_6 = value_3 + 1;
                goto LABEL_16;
            }
            if ((value_1 & 0x20) == 0)
                goto LABEL_15;
            return 0;
        }
    }
    return result;
}

// Formats a template with up to three %s values into a bounded buffer.
char format_text_with_strings(uint8 *append_text_bounded_2, uint64 arg_1, char *text_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int value_1;
    char result;
    int64 value_2;
    uint8 *text;
    uint64 buffer_1[6];

    value_1 = 0;
    buffer_1[0] = arg_2;
    buffer_1[1] = arg_3;
    buffer_1[2] = arg_4;
    while (1) {
        result = *text_1;
        if (!*text_1 || (uint64)append_text_bounded_2 >= arg_1)
            break;
        if (result == 37 && text_1[1] == 115) {
            if (value_1 > 2) {
                text = 0;
            } else {
                value_2 = value_1++;
                text = (uint8 *)buffer_1[value_2];
            }
            ++text_1;
            append_text_bounded_2 = append_text_bounded(append_text_bounded_2, arg_1, text);
        } else {
            *append_text_bounded_2++ = result;
        }
        ++text_1;
    }
    *append_text_bounded_2 = 0;
    return result;
}

// Checks whether a 32-bit value occurs in a block of words.
int64 is_dword_in_blob(int64 arg_1, uint32 entity_model_hash, int arg_2) {
    int64 result, i;

    result = 0;
    for (i = 0; (int)i + 4 <= entity_model_hash; i += 4) {
        if (AT(uint32, arg_1, i) == arg_2)
            return 1;
    }
    return result;
}

// Probably: thunk to another menu function.
int64 call_string_helper(int64 text) {
    return set_game_text_translated(text);
}

// ============================================================================
//  Appending Text
// ============================================================================

// Copies a string into a bounded buffer without cutting a character in half.
uint8 *copy_utf8_string(uint64 arg_1, int64 text, int64 text_2) {
    uint64 value_1;
    int64 i;
    char value_2;
    uint8 *result;
    uint8 *pointer_1;

    value_1 = text - 1;
    for (i = 0;; ++i) {
        value_2 = AT(uint8, text_2, i);
        result = (uint8 *)(arg_1 + i);
        if (!value_2 || (uint64)result >= value_1)
            break;
        *result = value_2;
    }
    if (value_2 <= -65) {
        do {
            pointer_1 = result;
            if ((uint64)result <= arg_1)
                break;
            --result;
        } while ((char)*(pointer_1 - 1) < -64);
        result = (uint8 *)((JOIN128(pointer_1, arg_1) - (uint64)pointer_1) >> 64);
    }
    *result = 0;
    return result;
}

// Copies a label of at most 80 characters.
int64 copy_label_text(int64 text, int64 arg_1) {
    int64 i, result;
    char value_1;

    for (i = 0;; ++i) {
        value_1 = AT(uint8, arg_1, i);
        if (!value_1 || (uint32)i >= 0x50)
            break;
        AT(uint8, text, i) = value_1;
    }
    result = text + i;
    AT(uint8, text, i) = 0;
    return result;
}

// Appends a string and returns the new end.
uint8 *append_string(uint8 *pointer_1, uint8 *text) {
    uint8 *result;

    result = pointer_1;
    while (*text)
        *result++ = *text++;
    *result = 0;
    return result;
}

// Copies UTF-8 text into a bounded buffer, escaping markup characters and filtering odd ones.
int64 copy_text_escaping_markup(int64 arg_1, int arg_2, uint8 *pointer_1) {
    int value_1, value_3, value_4, value_7, value_8, value_9, value_12, value_14, value_18, value_19;
    int64 value_2, value_5, value_10, value_13, value_15, value_16, i, value_20, result;
    uint8 value_6;
    bool value_11;
    uint64 value_17;
    char *text;

    value_2 = 0x5000004000000000LL;
    value_3 = 0;
    while (pointer_1) {
        value_4 = *pointer_1;
        value_5 = value_3;
        switch (value_4) {
        case 38:
            text = "&amp;";
            break;
        case 60:
            text = "&lt;";
            break;
        case 62:
            text = "&gt;";
            break;
        case 194:
            value_7 = pointer_1[1];
            if ((uint32)(value_7 - 160) > 0x1F)
                goto LABEL_24;
            value_8 = -2147483645;
            if (!_bittest(&value_8, value_7 - 160))
                goto LABEL_24;
            text = (char *)&data_265828;
            value_1 = 1;
            if ((uint8)value_7 == 0xA0)
                text = " ";
            break;
        case 226:
            if (!__OFSUB__(0, pointer_1[1]))
                goto LABEL_24;
            value_6 = pointer_1[2];
            if (!value_6)
                goto LABEL_24;
            value_1 = 2;
            text = "\"";
            if ((uint8)(value_6 + 100) >= 3u) {
                text = "'";
                if ((uint8)(value_6 + 104) >= 3u) {
                    text = "-";
                    if ((uint8)(value_6 + 109) >= 2u) {
                        text = "...";
                        if (value_6 != 0xA6)
                            goto LABEL_24;
                    }
                }
            }
            break;
        default:
            if (!*pointer_1)
                goto LABEL_45;
        LABEL_24:
            if (value_3 >= arg_2 - 1)
                goto LABEL_38;
            ++value_3;
            AT(uint8, arg_1, value_5) = value_4;
            value_1 = 0;
            goto LABEL_37;
        }
        value_9 = 0;
        value_10 = -1;
        do {
            value_11 = text[value_10 + 1] == 0;
            value_12 = value_9;
            ++value_10;
            ++value_9;
        } while (!value_11);
        if (value_3 + (int)value_10 >= arg_2) {
        LABEL_38:
            value_19 = 1;
            for (i = value_3; i-- != 0; value_5 = i) {
                if (*(char *)(arg_1 + value_5 - 1) > -65) {
                    value_20 = value_3 - value_19;
                    if (AT(char, arg_1, value_20) >= 0)
                        LOW32(value_20) = value_3;
                    value_3 = value_20;
                    goto LABEL_45;
                }
                ++value_19;
            }
            break;
        }
        value_13 = value_3;
        value_14 = value_3;
        value_15 = 0;
        value_16 = arg_1 + value_13;
        while (value_12 != value_15) {
            AT(uint8, value_16, value_15) = text[value_15];
            ++value_15;
        }
        value_17 = *pointer_1;
        value_18 = value_15 + value_14;
        if (value_17 > 0x3E || !_bittest64(&value_2, value_17))
            pointer_1 += value_1;
        value_3 = value_18;
    LABEL_37:
        ++pointer_1;
    }
LABEL_45:
    result = value_3;
    AT(uint8, arg_1, value_3) = 0;
    return result;
}

// Appends a string up to an end pointer and terminates it.
uint8 *append_text_bounded(uint8 *append_text_bounded_2, uint64 arg_1, uint8 *text) {
    uint8 *result;

    for (result = append_text_bounded_2; text && *text && (uint64)result < arg_1; ++result)
        *result = *text++;
    *result = 0;
    return result;
}

// Copies a string and returns the end pointer.
uint8 *copy_string(uint8 *pointer_1, uint8 *text) {
    uint8 *result;

    result = pointer_1;
    while (*text)
        *result++ = *text++;
    *result = 0;
    return result;
}

// Copies a name of at most 23 characters.
uint64 copy_name_capped(int64 arg_1, int64 arg_2) {
    uint64 result;
    char value_1;

    for (result = 0;; ++result) {
        value_1 = AT(uint8, arg_2, result);
        if (!value_1 || result > 0x16)
            break;
        AT(uint8, arg_1, result) = value_1;
    }
    AT(uint8, arg_1, result) = 0;
    return result;
}

// Appends a string without passing the buffer end.
uint8 *append_string_capped(uint8 *pointer_1, int64 text, uint8 *text_2) {
    uint64 value_1;
    uint8 *result;

    result = pointer_1;
    value_1 = text - 1;
    while (*text_2 && (uint64)result < value_1)
        *result++ = *text_2++;
    *result = 0;
    return result;
}

// Copies a string of at most 24 characters.
int64 copy_name_24(int64 arg_1, int64 arg_2) {
    int64 result;
    char value_1;

    for (result = 0; result != 24; ++result) {
        value_1 = AT(uint8, arg_2, result);
        if (!value_1)
            break;
        AT(uint8, arg_1, result) = value_1;
    }
    AT(uint8, arg_1, result) = 0;
    return result;
}

// Appends a text to a buffer, leaving out tags between angle brackets.
uint8 *append_plain_text(uint8 *append_plain_text_2, int64 text, uint8 *text_2) {
    uint64 value_1;
    char value_2;
    uint8 *result;
    uint8 *text_3;

    result = append_plain_text_2;
    value_1 = text - 1;
    while (1) {
        value_2 = *text_2;
        if (!*text_2 || (uint64)result >= value_1)
            break;
        if (value_2 == 60) {
            do {
                text_3 = text_2;
                if (!text_2[1])
                    break;
                ++text_2;
            } while (*text_3 != 62);
            text_2 = text_3;
        } else {
            *result++ = value_2;
        }
        ++text_2;
    }
    *result = 0;
    return result;
}

// Appends a text, preceded by spaces if the buffer is not empty.
int64 append_with_separator(uint64 append, uint64 append_string_2, int64 text, int64 text_2) {
    if (append > append_string_2)
        append = (uint64)copy_utf8_string(append, text, "    ");
    return (int64)copy_utf8_string(append, text, text_2);
}

// Appends a text to a buffer with an end limit.
char append_to_bounded_buffer(int64 text, char *text_2) {
    char result;
    char *text_1;

    while (1) {
        result = *text_2;
        if (!*text_2)
            break;
        text_1 = *(char **)text;
        if (*(uint64 *)text >= AT(uint64, text, 8))
            break;
        ++text_2;
        *(uint64 *)text = text_1 + 1;
        *text_1 = result;
    }
    return result;
}

// Appends text escaping HTML characters and counting visible characters.
uint8 *append_escaped_html(int64 text, int64 arg_1, uint32 arg_2) {
    int64 value_1, i, value_5;
    uint64 value_2;
    int value_3, value_4;
    uint8 *result;
    char *text_2;

    value_1 = arg_2;
    for (i = 0; value_1 != i; ++i) {
        result = *(uint8 **)text;
        if (*(uint64 *)text >= (uint64)(AT(uint64, text, 8) - 8LL))
            break;
        value_2 = AT(uint8, arg_1, i);
        value_3 = 32;
        if ((uint8)value_2 >= 0x21u)
            value_3 = AT(uint8, arg_1, i);
        value_4 = ((value_3 & 0xFFFFFFF8) == 240) + 1;
        if ((value_3 & 0xFFFFFFC0) == 0x80)
            value_4 = 0;
        AT(uint32, text, 16) += value_4;
        if (value_2 <= 0x3E && (value_5 = 0x5000004000000000LL, _bittest64(&value_5, value_2))) {
            text_2 = "&gt;";
            if ((uint8)value_2 != 62)
                text_2 = "&amp;";
            if ((uint8)value_2 == 60)
                text_2 = "&lt;";
            LOW8(result) = append_to_bounded_buffer(text, text_2);
        } else {
            *(uint64 *)text = result + 1;
            *result = value_3;
        }
    }
    return result;
}

// ============================================================================
//  Formatting Numbers
// ============================================================================

// Appends a whole number as text.
uint8 *append_number(uint8 *append_string_2, int arg_1) {
    uint64 value_1, value_2, value_4;
    bool value_3;
    char value_5;
    uint8 *result;
    uint8 buffer_1[13];

    value_1 = 0;
    do {
        value_2 = value_1 + 1;
        buffer_1[value_1 + 1] = arg_1 % 10 + 48;
        if ((uint32)(arg_1 - 10) > 0xFFFFFFEC)
            break;
        arg_1 /= 10;
        value_3 = value_1++ < 0xA;
    } while (value_3);
    value_4 = value_2;
    while (1) {
        value_3 = value_4-- == 0;
        if (value_3)
            break;
        value_5 = buffer_1[value_2];
        value_2 = value_4;
        *append_string_2++ = value_5;
    }
    result = append_string_2;
    *append_string_2 = 0;
    return result;
}

// Appends a 0x-prefixed eight digit hex number to a string.
uint8 *append_hex_number(int64 arg_1, uint32 arg_2) {
    int i;
    uint32 value_1;
    uint8 *result;

    result = append_string((uint8 *)arg_1, "0x");
    for (i = 28; i >= 0; i -= 4) {
        value_1 = arg_2 >> i;
        *result++ = a0123456789abcd_1[value_1 & 0xF];
    }
    *result = 0;
    return result;
}

// Writes an unsigned number as text into a bounded buffer.
uint8 *append_unsigned_number(uint8 *append_text_bounded_2, uint64 arg_1, uint32 arg_2) {
    int64 value_1, value_3, i;
    bool value_2, value_4;
    uint8 *result;
    uint8 buffer_1[13];

    value_1 = 0;
    do {
        buffer_1[++value_1] = (arg_2 % 0xA) | 0x30;
        value_2 = arg_2 <= 9;
        arg_2 /= 0xAu;
    } while (!value_2);
    value_3 = (int)value_1;
    for (i = (int)value_1;; value_3 = i) {
        value_4 = i-- != 0;
        if (!value_4 || (uint64)append_text_bounded_2 >= arg_1)
            break;
        *append_text_bounded_2++ = buffer_1[value_3];
    }
    result = append_text_bounded_2;
    *append_text_bounded_2 = 0;
    return result;
}

// Writes an unsigned number as decimal text.
uint8 *write_number_text(uint8 *string, uint32 arg_1) {
    uint64 value_1, value_2, value_4;
    bool value_3;
    char value_5;
    uint8 *result;
    uint8 buffer_1[13];

    value_1 = 0;
    do {
        value_2 = value_1 + 1;
        buffer_1[value_1 + 1] = (arg_1 % 0xA) | 0x30;
        if (arg_1 < 0xA)
            break;
        arg_1 /= 0xAu;
        value_3 = value_1++ < 0xA;
    } while (value_3);
    value_4 = value_2;
    while (1) {
        value_3 = value_4-- == 0;
        if (value_3)
            break;
        value_5 = buffer_1[value_2];
        value_2 = value_4;
        *string++ = value_5;
    }
    result = string;
    *string = 0;
    return result;
}

// Writes a number as text, optionally with thousands commas.
uint8 *format_number(uint8 *append_string_capped_2, int64 text, uint32 arg_1, int arg_2) {
    int value_1, value_3;
    int64 value_2, value_4, i;
    uint64 value_5;
    bool value_6;
    uint8 buffer_1[25];

    value_1 = 0;
    do {
        if (arg_2 && (value_1 & 0x80000003) == 3) {
            value_2 = (uint32)value_1++;
            buffer_1[value_2 + 1] = 44;
        }
        value_3 = value_1++;
        buffer_1[value_3 + 1] = (arg_1 % 0xA) | 0x30;
        if (arg_1 < 0xA)
            break;
        arg_1 /= 0xAu;
    } while (value_3 < 13);
    value_4 = value_1;
    value_5 = text - 1;
    for (i = value_1;; value_4 = i) {
        value_6 = i-- != 0;
        if (!value_6 || (uint64)append_string_capped_2 >= value_5)
            break;
        *append_string_capped_2++ = buffer_1[value_4];
    }
    *append_string_capped_2 = 0;
    return append_string_capped_2;
}

// Writes a dollar amount with commas.
int64 format_money(uint8 *pointer_1, int64 text, uint32 arg_1) {
    uint8 *append_string_capped_2;

    append_string_capped_2 = append_string_capped(pointer_1, text, "$");
    return (int64)format_number(append_string_capped_2, text, arg_1, 1);
}

// Writes a large number with K or M.
uint8 *format_short_number(uint8 *append_string_capped_2, int64 text, vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    float amount_1, amount_2, amount_3;
    Vec128 vector_2, vector_3, vector_4;
    uint8 *format_number_2;
    uint8 *append_string_capped_3;
    uint8 *format_number_3;
    char *text_2;

    if (vector_1.m128_f32[0] < 1000.0)
        return format_number(append_string_capped_2, text, (int64)vector_1.m128_f32[0], 0);
    amount_1 = vector_1.m128_f32[0];
    amount_3 = vector_1.m128_f32[0];
    vector_2.m128_i32[0] = 1120403456;
    vector_2.m128_i32[1] = 1120403456;
    vector_2.m128_i32[2] = 1120403456;
    vector_2.m128_i32[3] = 1120403456;
    vector_3 = v_cmpless((Vec128)0x497420E0u, vector_1);
    vector_4.m128_i32[0] = 1203982336;
    vector_4.m128_i32[1] = 1203982336;
    vector_4.m128_i32[2] = 1203982336;
    vector_4.m128_i32[3] = 1203982336;
    amount_2 = amount_1 / v_blendvps(vector_2, vector_4, vector_3).m128_f32[0];
    format_number_2 = format_number(append_string_capped_2, text, (uint32)(int64)amount_2 / 0xA, 0);
    append_string_capped_3 = append_string_capped(format_number_2, text, ".");
    format_number_3 = format_number(append_string_capped_3, text, (uint32)(int64)amount_2 % 0xA, 0);
    text_2 = "K";
    if (amount_3 >= 999950.0)
        text_2 = "M";
    return append_string_capped(format_number_3, text, text_2);
}

// Writes a distance in metres or kilometres.
int64 format_distance(int64 text, int64 text_2, int arg_1, float amount_1) {
    bool value_1;
    uint8 *format_number_2;
    char *text_3;
    char *text_4;
    uint8 *format_number_3;
    uint8 *append_string_capped_2;

    if (amount_1 >= 1000.0) {
        format_number_3 = format_number((uint8 *)text, text_2, (int64)(float)(amount_1 / 1000.0), 0);
        append_string_capped_2 = append_string_capped(format_number_3, text_2, ".");
        format_number_2 = format_number(append_string_capped_2, text_2, (uint32)(int64)(float)(amount_1 / 100.0) % 0xA, 0);
        value_1 = arg_1 == 0;
        text_3 = " km";
        text_4 = " KM";
    } else {
        format_number_2 = format_number((uint8 *)text, text_2, amount_1, 0);
        value_1 = arg_1 == 0;
        text_3 = " m";
        text_4 = " M";
    }
    if (value_1)
        text_4 = text_3;
    return (int64)append_string_capped(format_number_2, text_2, text_4);
}

// Formats a number with decimals chosen by its magnitude.
uint8 *format_float_by_size(uint8 *append_string_2, vec_f4 vector_1_in, float amount_1) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    int value_1, value_2, value_3;
    float amount_2;
    Vec128 vector_2, vector_3;

    value_1 = 0;
    if (amount_1 < 1000.0) {
        if (amount_1 >= 100.0) {
            value_3 = 1;
        } else {
            if (amount_1 < 10.0) {
                value_1 = (amount_1 < 1.0) + 3;
                goto LABEL_8;
            }
            value_3 = 2;
        }
        value_1 = value_3;
    }
LABEL_8:
    amount_2 = 1.0;
    value_2 = value_1;
    while (value_2-- != 0)
        amount_2 = amount_2 * 10.0;
    vector_2.m128_i32[0] = -1090519040;
    vector_2.m128_i32[1] = -1090519040;
    vector_2.m128_i32[2] = -1090519040;
    vector_2.m128_i32[3] = -1090519040;
    vector_3.m128_i32[0] = 1056964608;
    vector_3.m128_i32[1] = 1056964608;
    vector_3.m128_i32[2] = 1056964608;
    vector_3.m128_i32[3] = 1056964608;
    return format_fixed_point(
        append_string_2,
        (int)(float)((float)(vector_1.m128_f32[0] * amount_2) + v_blendvps(vector_3, vector_2, v_cmpltss(vector_1, (Vec128)0)).m128_f32[0]),
        value_1);
}

// Writes a scaled integer as a decimal number.
uint8 *format_fixed_point(uint8 *append_string_2, int arg_1, int arg_2) {
    uint32 value_1, value_2, value_4;
    int value_3;
    uint8 *append_number_2;
    uint8 *append_number_3;

    value_1 = arg_1;
    if (arg_1 < 0) {
        *append_string_2++ = 45;
        value_1 = -arg_1;
    }
    value_2 = 1;
    value_3 = arg_2;
    while (value_3-- != 0)
        value_2 *= 10;
    value_4 = value_1 % value_2;
    append_number_2 = append_number(append_string_2, value_1 / value_2);
    append_number_3 = append_number_2;
    if (arg_2) {
        *append_number_2 = 46;
        append_number_3 = append_number_2 + 1;
        while (value_2 > 9) {
            value_2 /= 0xAu;
            *append_number_3++ = (value_4 / value_2 % 0xA) | 0x30;
        }
        *append_number_3 = 0;
    }
    return append_number_3;
}

// Writes a colour as #RRGGBB.
uint8 *format_hex_color(uint8 *text, uint32 arg_1) {
    int value_1;
    int64 i;
    uint32 value_2;
    uint8 *result;

    result = text;
    value_1 = 20;
    for (i = 1; i != 7; ++i) {
        value_2 = arg_1 >> value_1;
        value_1 -= 4;
        text[i] = a0123456789abcd_1[value_2 & 0xF];
    }
    *text = 35;
    text[7] = 0;
    return result;
}

// Writes a 32 bit value as 0x hex text.
int64 format_hex_value(uint16 *pointer_1, uint32 arg_1) {
    int64 result;
    uint32 value_1;
    uint8 *pointer_2;

    *pointer_1 = 30768;
    pointer_2 = pointer_1 + 1;
    result = 28;
    while ((uint32)result != -4) {
        value_1 = arg_1 >> result;
        result = (uint32)(result - 4);
        *pointer_2++ = a0123456789abcd_1[value_1 & 0xF];
    }
    *pointer_2 = 0;
    return result;
}

// Appends texts and a number to a buffer.
int64 join_text_and_number(int64 append_string_2, int64 text, int64 text_2, uint32 arg_1, uint32 arg_2) {
    uint8 *utf8_string;
    uint8 *utf8_string_2;

    utf8_string = copy_utf8_string(append_string_2, text, text_2);
    utf8_string_2 = copy_utf8_string(utf8_string, text, " ");
    return (int64)format_fixed_point(utf8_string_2, arg_1, arg_2);
}

// Writes a number with thousands separators.
int64 format_number_with_commas(int64 append_string_2, uint32 arg_1) {
    uint32 value_1;
    int i;
    uint8 *format_number_2;
    uint8 *append_string_3;

    if (arg_1 < 0x3E8)
        return (int64)append_number((uint8 *)append_string_2, arg_1);
    value_1 = arg_1 % 0x3E8;
    format_number_2 = (uint8 *)format_number_with_commas(append_string_2, arg_1 / 0x3E8);
    append_string_3 = append_string(format_number_2, ",");
    for (i = 100; i; i /= 10)
        *append_string_3++ = ((uint16)(value_1 / i) % 0xAu) | 0x30;
    *append_string_3 = 0;
    return (int64)append_string_3;
}

// ============================================================================
//  Comparing And Searching
// ============================================================================

// Case-insensitive comparison of two strings over a given length.
int64 compare_text_ignoring_case(int64 arg_1, int64 text, int arg_2) {
    int64 result, i;
    char value_1, value_3;
    int value_2, value_4;

    result = 0;
    for (i = 0; arg_2 != (uint32)i; ++i) {
        value_1 = AT(uint8, arg_1, i);
        value_2 = value_1 + 32;
        value_3 = AT(uint8, text, i);
        if ((uint8)(value_1 - 65) >= 0x1Au)
            value_2 = AT(uint8, arg_1, i);
        value_4 = value_3 + 32;
        if ((uint8)(value_3 - 65) >= 0x1Au)
            value_4 = AT(uint8, text, i);
        if (!value_2 || value_2 != value_4)
            return (uint32)(value_2 - value_4);
    }
    return result;
}

// Skips N zero-terminated strings.
uint8 *skip_to_nth_string(uint8 *text, int arg_1) {
    uint8 *result;

    result = text;
    while (arg_1 > 0) {
        --arg_1;
        while (*result++ != 0)
            ;
    }
    return result;
}

// Checks whether a string contains another.
int64 contains_substring(uint8 *pointer_1, int64 text) {
    int64 result, value_1;
    uint8 value_2;

    result = 0;
LABEL_2:
    if (*pointer_1) {
        value_1 = 0;
        while (1) {
            value_2 = AT(uint8, text, value_1);
            if (!value_2)
                return 1;
            if (pointer_1[value_1++] != value_2) {
                ++pointer_1;
                goto LABEL_2;
            }
        }
    }
    return result;
}

// Parses decimal or hex text into a number.
int64 parse_integer_text(char *text_1, uint64 *pointer_1) {
    char value_1, value_5;
    int64 value_2, value_6;
    uint64 value_3, i, value_11;
    bool value_4;
    int value_7, value_9;
    uint32 value_8, value_10;
    char *text_2;

    value_1 = *text_1;
    if (*text_1 == 48 && (text_1[1] & 0xDF) == 0x58) {
        value_2 = 2;
        value_3 = 16;
        value_4 = 0;
        value_5 = 0;
    } else {
        value_5 = 1;
        value_3 = 10;
        value_4 = value_1 == 45;
        value_2 = value_1 == 45;
    }
    text_2 = &text_1[value_2];
    value_6 = 0;
    for (i = 0;; i = value_8 + value_3 * i) {
        value_7 = text_2[value_6];
        if (!text_2[value_6])
            break;
        if ((uint8)(value_7 - 48) > 9u) {
            value_9 = value_7 | 0x20;
            if ((uint8)value_5 | ((uint32)(value_9 - 103) < 0xFFFFFFFA))
                return 0;
            value_8 = value_9 - 87;
        } else {
            value_8 = value_7 - 48;
        }
        value_10 = 0;
        if (i > ~(uint64)value_8 / value_3)
            return value_10;
        ++value_6;
    }
    value_10 = 0;
    if ((uint32)value_6 && (!value_4 || i <= 0x80000000)) {
        value_10 = 1;
        value_11 = (uint32) - (int)i;
        if (!value_4)
            value_11 = i;
        *pointer_1 = value_11;
    }
    return value_10;
}

// Checks for a letter, digit or non-ASCII byte.
int64 is_word_character(char arg_1) {
    return ((uint8)((arg_1 | 0x20) - 97) < 0x1Au) | (uint8)(arg_1 < 0 || (uint8)(arg_1 - 48) < 0xAu);
}

// Compares two strings up to 95 characters.
int64 are_titles_equal(int64 arg_1, int64 arg_2) {
    int64 value_1;
    int64 result;
    char value_2, value_3;

    value_1 = 0;
    result = 1;
    while (value_1 != 95) {
        value_2 = AT(uint8, arg_1, value_1);
        value_3 = AT(uint8, arg_2, value_1);
        if (value_2) {
            ++value_1;
            if (value_2 == value_3)
                continue;
        }
        return value_2 == value_3;
    }
    return result;
}

// Compares two strings up to 63 characters.
int64 compare_strings_63(int64 arg_1, int64 arg_2) {
    int64 i;
    char value_1;

    for (i = 0; i != 63; ++i) {
        value_1 = AT(uint8, arg_1, i);
        if (!value_1 || value_1 != AT(uint8, arg_2, i))
            break;
    }
    return AT(uint8, arg_1, i) - (uint32)AT(uint8, arg_2, i);
}

// Advances over a number of zero terminated strings.
uint8 *skip_to_nth_string_1beacc(uint8 *text, int arg_1) {
    uint8 *result;

    result = text;
    while (arg_1 > 0) {
        --arg_1;
        while (*result++ != 0)
            ;
    }
    return result;
}

// Checks a string starts with another.
int64 is_text_prefix(int64 arg_1, int64 text) {
    int64 value_1, result;
    uint8 value_2;

    value_1 = 0;
    result = 1;
    while (1) {
        value_2 = AT(uint8, text, value_1);
        if (!value_2)
            break;
        if (*(uint8 *)(arg_1 + value_1++) != value_2)
            return 0;
    }
    return result;
}

// Compares two blocks of eight 32 bit values.
int64 are_eight_words_equal(int64 arg_1, int64 arg_2) {
    uint64 value_1, value_2;

    value_1 = 0;
    do {
        value_2 = value_1;
        if (value_1 == 8)
            break;
        ++value_1;
    } while (*(uint32 *)(arg_1 + 4 * value_2) == *(uint32 *)(arg_2 + 4 * value_2));
    return value_2 >= 8;
}

// Compares two texts for equality.
int64 are_strings_equal(int64 text, int64 text_2) {
    int64 i;
    char value_1, value_2;

    for (i = 0;; ++i) {
        value_1 = AT(uint8, text, i);
        value_2 = AT(uint8, text_2, i);
        if (!value_1 || value_1 != value_2)
            break;
    }
    return value_1 == value_2;
}

// Checks whether a text begins with another.
int64 starts_with(int64 arg_1, int64 text) {
    int64 value_1, result;
    uint8 value_2;

    value_1 = 0;
    result = 1;
    while (1) {
        value_2 = AT(uint8, text, value_1);
        if (!value_2)
            break;
        if (*(uint8 *)(arg_1 + value_1++) != value_2)
            return 0;
    }
    return result;
}

// Returns the length of a text.
int64 get_string_length(int64 text) {
    int64 result;

    for (result = 0; text && AT(uint8, text, result); ++result)
        ;
    return result;
}

// Says whether cutting here would split a UTF-8 character or an HTML entity.
int64 is_bad_line_cut(int64 arg_1, int64 arg_2) {
    int value_1, value_2;
    int64 result;

    if (*(char *)(arg_1 + (int)arg_2) < -64)
        return 1;
    arg_2 = (uint32)arg_2;
    value_1 = (arg_2 - 6) & ~(((int)arg_2 - 6) >> 31);
    result = 0;
    while (value_1 < (int)arg_2) {
        value_2 = *(uint8 *)(arg_1 + arg_2 - 1);
        if (value_2 == 59)
            break;
        --arg_2;
        if (value_2 == 38)
            return 1;
    }
    return result;
}

// ============================================================================
//  Converting Text
// ============================================================================

// Converts UTF-8 text to a bounded UTF-16 string.
int64 convert_utf8_to_wide(int64 arg_1, char *text_1) {
    int64 result;
    uint64 i;
    int value_1, value_2, value_4, j;
    uint32 value_3;
    int16 value_5;
    char value_6;

    result = arg_1;
    for (i = 0;; ++i) {
        value_1 = (uint8)*text_1;
        if (!*text_1 || i > 0x26)
            break;
        value_2 = 0;
        LOW16(value_3) = 127;
        if ((value_1 & 0x80u) != 0) {
            value_4 = 1;
            if ((value_1 & 0xFFFFFFE0) == 0xC0 || (value_4 = 2, value_2 = -1, LOW16(value_3) = 127, (value_1 & 0xFFFFFFF0) == 0xE0)) {
                value_3 = 0x3Fu >> value_4;
                value_2 = value_4;
            }
        }
        value_5 = value_1 & value_3;
        ++text_1;
        for (j = value_2; j > 0; --j) {
            value_6 = *text_1;
            if ((*text_1 & 0xC0) != 0x80)
                goto LABEL_14;
            ++text_1;
            value_5 = value_6 & 0x3F | (value_5 << 6);
        }
        if (value_2 < 0)
            break;
        *(uint16 *)(arg_1 + 2 * i) = value_5;
    }
LABEL_14:
    *(uint16 *)(arg_1 + 2LL * (uint32)i) = 0;
    return result;
}

// Turns an upper case letter into lower case.
int64 to_lower_char(uint32 arg_1) {
    int64 result;

    result = (uint8)(arg_1 + 32);
    if ((uint8)(arg_1 - 65) >= 0x1Au)
        return arg_1;
    return result;
}

// Copies a text and replaces ampersand and angle brackets with entities.
uint8 *escape_html_text(int64 arg_1, uint8 *text, int64 text_2) {
    uint64 value_1;
    int value_2;
    uint8 *format_readable_name_2;
    uint8 *text_3;
    uint8 *text_4;
    char *text_5;
    uint8 buffer_1[48];
    uint8 *value_3;

    format_readable_name_2 = (uint8 *)format_readable_name(arg_1, buffer_1);
    value_1 = text_2 - 6;
    text_3 = text;
    value_3 = text;
    while (1) {
        value_2 = (uint8)*format_readable_name_2;
        if (!*format_readable_name_2 || (uint64)text_3 >= value_1)
            break;
        switch (value_2) {
        case '&':
            text_4 = text_3;
            text_5 = "&amp;";
            goto LABEL_10;
        case '>':
            text_4 = text_3;
            text_5 = "&gt;";
            goto LABEL_10;
        case '<':
            text_4 = text_3;
            text_5 = "&lt;";
        LABEL_10:
            text_3 = append_string(text_4, text_5);
            goto LABEL_12;
        }
        *text_3++ = value_2;
    LABEL_12:
        ++format_readable_name_2;
    }
    *text_3 = 0;
    return value_3;
}

// Copies a text in upper case, including accented letters, leaving HTML entities.
int64 uppercase_utf8_text(int64 text, int arg_1, uint8 *text_2) {
    int value_1, value_2, value_3, value_8, value_9;
    int64 result, value_5, value_11;
    uint32 value_4, value_7, value_10;
    uint8 value_6;

    value_1 = arg_1 - 3;
    result = 0;
    value_2 = 0;
    value_3 = 0;
    while (1) {
        value_4 = *text_2;
        value_5 = value_2;
        if (!*text_2 || value_2 >= value_1)
            break;
        if (value_4 == 59)
            value_3 = 0;
        if (value_4 == 38)
            value_3 = 1;
        if ((uint8)(value_4 - 97) > 0x19u || value_3) {
            if ((value_4 & 0xFFFFFFE0) == 0xC0) {
                value_6 = text_2[1];
                if ((value_6 & 0xC0) == 0x80) {
                    value_7 = (value_4 & 0x1F) << 6;
                    value_4 = value_7 | value_6 & 0x3F;
                    value_8 = -32;
                    if ((value_4 - 224 >= 0x1F || value_4 == 247) && value_4 - 1072 >= 0x20) {
                        value_8 = -80;
                        if ((value_7 & 0x7F0 | value_6 & 0x30) != 0x450) {
                            if ((value_6 & 1) != 0)
                                value_9 = value_7 >= 0x100 && value_4 < 0x138 || value_4 - 330 < 0x2E;
                            else
                                value_9 = value_4 - 313 < 0x10 || value_4 - 377 < 6;
                            value_8 = -value_9;
                        }
                    }
                    ++text_2;
                    ++value_2;
                    value_10 = (value_8 + value_4) >> 6;
                    LOW8(value_4) = (value_8 + value_4) & 0x3F | 0x80;
                    AT(uint8, text, value_5) = value_10 | 0xC0;
                }
            }
        } else {
            LOW8(value_4) = value_4 - 32;
        }
        value_11 = value_2++;
        ++text_2;
        AT(uint8, text, value_11) = value_4;
    }
    AT(uint8, text, value_2) = 0;
    return result;
}

// Upper cases UTF-8 text while leaving tags and entities alone.
uint8 *uppercase_marked_text(uint8 *text, int64 text_2, uint8 *pointer_1) {
    uint64 value_1;
    char value_2;
    int value_3;
    uint8 value_4;
    uint32 value_5, value_6;
    uint8 *result;
    uint8 *pointer_2;

    result = text;
    value_1 = text_2 - 2;
    value_2 = 0;
    while (1) {
        value_3 = *pointer_1;
        if (!*pointer_1 || (uint64)text >= value_1)
            break;
        pointer_2 = pointer_1 + 1;
        if (value_2) {
            if ((uint8)value_3 == value_2)
                value_2 = 0;
        } else {
            if (value_3 == 60 || value_3 == 38) {
                value_2 = 3 * (value_3 == 60) + 59;
                goto LABEL_18;
            }
            if ((uint8)(value_3 - 97) <= 0x19u) {
                LOW8(value_3) = value_3 - 32;
            LABEL_17:
                value_2 = 0;
                goto LABEL_18;
            }
            if ((uint8)(value_3 + 62) > 0x1Du)
                goto LABEL_17;
            value_4 = *pointer_2;
            if (!*pointer_2)
                goto LABEL_17;
            value_5 = ((value_3 & 0x1F) << 6) + (value_4 & 0x3F);
            if (value_5 - 224 >= 0x1F || value_5 == 247) {
                if ((value_3 & 0x1E) == 4) {
                    value_5 -= ((value_5 - 313 < 0x10 || value_5 >= 0x179) ^ value_4) & 1;
                } else if (value_5 - 1072 <= 0x2F) {
                    value_6 = value_5 - 32;
                    if (value_5 >= 0x450)
                        value_6 = value_5 - 80;
                    value_5 = value_6;
                }
            } else {
                value_5 -= 32;
            }
            value_2 = 0;
            pointer_2 = pointer_1 + 2;
            *text++ = (value_5 >> 6) | 0xC0;
            LOW8(value_3) = value_5 & 0x3F | 0x80;
        }
    LABEL_18:
        *text++ = value_3;
        pointer_1 = pointer_2;
    }
    *text = 0;
    return result;
}

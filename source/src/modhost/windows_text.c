// ============================================================================
//  Windows Text
//  Windows text: wide characters, code pages, comparing.
//
//  In this file:
//    Windows Text                                 138
// ============================================================================

#include "functions.h"

// ============================================================================
//  Windows Text
// ============================================================================

// Converts UTF-8 text to UTF-16 with an optional output size limit.
int64 convert_utf8_to_utf16(int64 arg_1, int64 arg_2, int64 arg_3, int utf8_to_utf16, int64 malloc_2, int utf8_to_utf16_2) {
    int64 utf8_to_utf16_3, value_2, value_4, result;
    int value_1, value_7;
    uint8 value_3;
    uint32 value_5, value_6;

    utf8_to_utf16_3 = (uint32)utf8_to_utf16;
    value_1 = 0;
    LOW32(value_2) = 0;
    while (utf8_to_utf16 < 0 || (int)value_2 < utf8_to_utf16) {
        value_3 = *(uint8 *)(arg_3 + (int)value_2);
        LOW32(value_4) = 3;
        if (value_3 <= 0xEFu && (LOW32(value_4) = 2, value_3 < 0xE0u)) {
            value_4 = value_3 >= 0xC0u;
            LOW8(value_5) = -1;
            if (value_3 >= 0xC0u)
                LOW8(value_5) = 31;
        } else {
            value_5 = 0x3Fu >> value_4;
        }
        value_6 = value_5 & *(uint8 *)(arg_3 + (int)value_2);
        LOW32(value_2) = value_2 + 1;
        if (!(uint32)value_4 || (int)value_2 >= utf8_to_utf16 && utf8_to_utf16 >= 0)
            goto LABEL_21;
        value_2 = (int)value_2;
        do {
            if ((AT(uint8, arg_3, value_2) & 0xC0) != 0x80)
                break;
            value_6 = (value_6 << 6) | *(uint8 *)(arg_3 + value_2++) & 0x3F;
            if ((int)value_4 < 2)
                break;
            LOW32(value_4) = value_4 - 1;
        } while (value_2 < utf8_to_utf16_3 || utf8_to_utf16 < 0);
        if (value_6 >= (uint32)0x10000LL) {
            if (malloc_2) {
                if (value_1 < utf8_to_utf16_2)
                    *(uint16 *)(malloc_2 + 2LL * value_1) = ((value_6 + 67043328) >> 10) - 10240;
                ++value_1;
                value_7 = 1;
                if (value_1 < utf8_to_utf16_2)
                    *(uint16 *)(malloc_2 + 2LL * value_1) = value_6 & 0x3FF | 0xDC00;
            } else {
                ++value_1;
                value_7 = 1;
            }
        } else {
        LABEL_21:
            value_7 = value_6;
            if (malloc_2 && value_1 < utf8_to_utf16_2)
                *(uint16 *)(malloc_2 + 2LL * value_1) = value_6;
        }
        ++value_1;
        if (utf8_to_utf16 < 0 && !value_7)
            break;
    }
    result = 0;
    if (value_1 <= utf8_to_utf16_2)
        result = (uint32)value_1;
    if (!utf8_to_utf16_2)
        return (uint32)value_1;
    return result;
}

extern _UNKNOWN inside_412b6;

// Probably: starts the UTF-16 to UTF-8 conversion when the output size is zero. Careful: it goes on inside of
// another function, and this C does not show what it hands over; the ELF uses the exact code.
int64 convert_utf16_if_no_length(int64 arg_1, int64 arg_2, int64 malloc_2, int arg_3) {
    int64 value_1;
    int value_2;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    if (!arg_3)
        continue_at(inside_412b6);
    return convert_utf16_to_utf8(arg_1, 0, malloc_2, arg_3, value_1, value_2);
}

// Converts UTF-16 text with surrogate pairs to UTF-8.
int64 convert_utf16_to_utf8(int64 arg_1, int64 arg_2, int64 arg_3, int arg_4, int64 arg_5, int arg_6) {
    int value_1, value_4;
    int64 value_2, value_5, result;
    uint32 value_3;

    value_1 = 0;
    LOW32(value_2) = 0;
    do {
        value_3 = *(uint16 *)(arg_3 + 2LL * value_1);
        if ((*(uint16 *)(arg_3 + 2LL * value_1) & 0xFC00) == 0xD800) {
            value_4 = value_1 + 1;
            if (arg_4 < 0 || value_4 < arg_4) {
                value_3 = *(uint16 *)(arg_3 + 2LL * value_4) + (value_3 << 10) - 56613888;
                ++value_1;
            }
        }
        if (value_3 > 0x7F) {
            if (value_3 > 0x7FF) {
                if (value_3 > 0xFFFF) {
                    if (!arg_5) {
                        LOW32(value_2) = value_2 + 3;
                        goto LABEL_35;
                    }
                    if ((int)value_2 < arg_6)
                        *(uint8 *)(arg_5 + (int)value_2) = (value_3 >> 18) | 0xF0;
                    if ((int)value_2 + 1 < arg_6)
                        *(uint8 *)(arg_5 + (int)value_2 + 1LL) = (value_3 >> 12) & 0x3F | 0x80;
                    if ((int)value_2 + 2 < arg_6)
                        *(uint8 *)(arg_5 + (int)value_2 + 2LL) = (value_3 >> 6) & 0x3F | 0x80;
                    value_2 = (int)value_2 + 3LL;
                } else {
                    if (!arg_5) {
                        LOW32(value_2) = value_2 + 2;
                        goto LABEL_35;
                    }
                    if ((int)value_2 < arg_6)
                        *(uint8 *)(arg_5 + (int)value_2) = (value_3 >> 12) | 0xE0;
                    value_5 = (int)value_2 + 1LL;
                    if ((int)value_5 < arg_6)
                        AT(uint8, arg_5, value_5) = (value_3 >> 6) & 0x3F | 0x80;
                    value_2 = (int)value_2 + 2LL;
                }
            } else {
                if (!arg_5) {
                    LOW32(value_2) = value_2 + 1;
                    goto LABEL_35;
                }
                if ((int)value_2 < arg_6)
                    *(uint8 *)(arg_5 + (int)value_2) = (value_3 >> 6) | 0xC0;
                value_2 = (int)value_2 + 1LL;
            }
            if ((int)value_2 < arg_6)
                AT(uint8, arg_5, value_2) = value_3 & 0x3F | 0x80;
        } else if (arg_5 && (int)value_2 < arg_6) {
            *(uint8 *)(arg_5 + (int)value_2) = value_3;
        }
    LABEL_35:
        LOW32(value_2) = value_2 + 1;
        if (arg_4 < 0 && !value_3)
            break;
        ++value_1;
    } while (arg_4 < 0 || value_1 < arg_4);
    if ((int)value_2 <= arg_6)
        result = (uint32)value_2;
    if (!arg_6)
        return (uint32)value_2;
    return result;
}

extern _UNKNOWN inside_a2fc1;

// Prepares a wide copy of a string argument, keeping small ids as they are. Careful: it goes on inside of
// another function, and this C does not show what it hands over; the ELF uses the exact code.
int64 convert_ansi_argument(int64 arg_1, uint64 arg_2) {
    uint32 value_1;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    AT(uint64, arg_1, 520) = arg_2;
    if (arg_2 < 0x10000)
        continue_at(inside_a2fc1);
    return widen_string_to_buffer(arg_1, arg_2, value_1);
}

// Converts to UTF-16 in the local buffer or a new one.
int64 widen_string_to_buffer(int64 arg_1, int64 arg_2, uint32 utf8_to_utf16) {
    int utf8_to_utf16_2;
    int64 malloc_2, result;

    utf8_to_utf16_2 = convert_utf8_to_utf16(65001, 0, arg_2, utf8_to_utf16, 0, 0) + ((utf8_to_utf16 & 0x80000000) == 0);
    if (utf8_to_utf16_2 > 260) {
        result = malloc((uint32)(2 * utf8_to_utf16_2));
        malloc_2 = result;
        AT(uint64, arg_1, 520) = result;
        if (!result)
            return result;
    } else {
        AT(uint64, arg_1, 520) = arg_1;
        malloc_2 = arg_1;
    }
    result = convert_utf8_to_utf16(65001, 0, arg_2, utf8_to_utf16, malloc_2, utf8_to_utf16_2);
    if ((utf8_to_utf16 & 0x80000000) == 0) {
        result = AT(uint64, arg_1, 520);
        *(uint16 *)(result + 2LL * utf8_to_utf16_2 - 2) = 0;
    }
    return result;
}

// Converts both strings and calls lstrcmpiW.
int64 compare_strings_ignore_case_ansi(int64 arg_1, int64 arg_2) {
    uint32 value_2;
    int64 (*value_1)(uint8 *, int64, uint8 *, uint8 *);
    uint8 *pointer_1;
    uint8 buffer_1[520];
    uint8 *pointer_2;
    uint8 buffer_2[520];
    uint8 *pointer_3;

    if (windows_text_byte_3bf738 == 1) {
        value_1 = (int64 (*)(uint8 *, int64, uint8 *, uint8 *))windows_text_long_3bf730;
    } else {
        value_1 = (int64 (*)(uint8 *, int64, uint8 *, uint8 *))find_builtin_windows_function(aLstrcmpiw);
        windows_text_long_3bf730 = (int64)value_1;
        windows_text_byte_3bf738 = 1;
    }
    convert_ansi_argument(buffer_2, arg_1);
    pointer_1 = pointer_3;
    convert_ansi_argument(buffer_1, arg_2);
    value_2 = value_1(buffer_1, arg_2, pointer_2, pointer_1);
    if (pointer_2 != buffer_1 && (uint64)pointer_2 >= 0x10000)
        free();
    if (pointer_3 != buffer_2 && (uint64)pointer_3 >= 0x10000)
        free();
    return value_2;
}

// Converts wide text into a limited buffer and flags truncation.
int64 narrow_into_limited_buffer(int64 arg_1, int arg_2, int64 arg_3, uint32 arg_4, bool *pointer_1) {
    int value_1, value_2, value_3;
    uint32 utf16, utf16_2;
    uint16 *malloc_2;
    bool *pointer_2;

    *pointer_1 = 1;
    if (arg_2 <= 0) {
        utf16_2 = 0;
    } else {
        value_1 = 0;
        utf16 = 0;
        value_3 = arg_2;
        do {
            malloc_2 = (uint16 *)(arg_1 + 2LL * value_1);
            value_2 = ((*malloc_2 & 0xFC00) == 55296 && value_1 + 1 < arg_2) + 1;
            pointer_2 = pointer_1;
            utf16_2 = convert_utf16_if_no_length(65001, 0, malloc_2, value_2) + utf16;
            *pointer_2 = utf16_2 < arg_4;
            if (utf16_2 >= arg_4) {
                pointer_1 = pointer_2;
                utf16_2 = utf16;
                arg_2 = value_3;
            } else {
                memcpy_import();
                pointer_1 = pointer_2;
                value_1 += value_2;
                arg_2 = value_3;
                if (value_1 >= value_3)
                    break;
            }
            utf16 = utf16_2;
        } while (*pointer_1);
    }
    AT(uint8, arg_3, utf16_2) = 0;
    return utf16_2;
}

// Converts a wide result into the caller's buffer and returns its length.
int64 copy_wide_result_ansi(int64 malloc_2, uint32 arg_1, int64 arg_2, uint32 arg_3) {
    uint32 utf16;

    utf16 = convert_utf16_if_no_length(65001, 0, malloc_2, arg_1);
    if (arg_2 && utf16 < arg_3) {
        if (utf16)
            convert_utf16_if_no_length(65001, 0, malloc_2, arg_1);
        *(uint8 *)(arg_2 + (int)utf16) = 0;
    } else {
        ++utf16;
    }
    return utf16;
}

// Formats a date through GetDateFormatW and returns narrow text.
int64 GetDateFormatA(uint32 arg_1, uint32 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int arg_6) {
    int value_2, value_6, value_10;
    int64 value_3, value_7, result, value_8, value_9;
    uint32 value_4, value_5;
    int64 (*value_1)(uint8 *, int64, uint64, uint64, int64, uint8 *);
    uint8 buffer_1[520];
    uint8 *pointer_1;
    uint16 buffer_2[264];

    value_10 = arg_6;
    value_9 = arg_5;
    value_8 = arg_3;
    if (windows_text_byte_3bf938 == 1) {
        value_1 = (int64 (*)(uint8 *, int64, uint64, uint64, int64, uint8 *))windows_text_long_3bf930;
    } else {
        value_1 = (int64 (*)(uint8 *, int64, uint64, uint64, int64, uint8 *))find_builtin_windows_function(aGetdateformatw);
        windows_text_long_3bf930 = (int64)value_1;
        windows_text_byte_3bf938 = 1;
    }
    convert_ansi_argument(buffer_1, arg_4);
    value_2 = value_1(buffer_1, arg_4, arg_2, arg_1, value_8, pointer_1);
    if (pointer_1 != buffer_1 && (uint64)pointer_1 >= 0x10000)
        free();
    if (!value_2)
        return 0;
    value_3 = 0;
    while (buffer_2[value_3++] != 0)
        ;
    value_4 = value_3 - 1;
    value_5 = 0;
    value_6 = value_10;
    value_7 = value_9;
    if (value_10 > 0)
        value_5 = value_10;
    else
        value_7 = 0;
    result = copy_wide_result_ansi(buffer_2, value_4, value_7, value_5);
    if (value_6 > 0) {
        if ((uint32)result < value_6)
            return (uint32)(result + 1);
        *(uint32 *)(get_current_thread_block() + 7820) = 122;
        return 0;
    }
    return result;
}

// Formats a time through GetTimeFormatW and returns narrow text.
int64 GetTimeFormatA(uint32 arg_1, uint32 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int arg_6) {
    int value_2, value_6, value_10;
    int64 value_3, value_7, result, value_8, value_9;
    uint32 value_4, value_5;
    int64 (*value_1)(uint8 *, int64, uint64, uint64, int64, uint8 *);
    uint8 buffer_1[520];
    uint8 *pointer_1;
    uint16 buffer_2[264];

    value_10 = arg_6;
    value_9 = arg_5;
    value_8 = arg_3;
    if (windows_text_byte_3bf948 == 1) {
        value_1 = (int64 (*)(uint8 *, int64, uint64, uint64, int64, uint8 *))windows_text_long_3bf940;
    } else {
        value_1 = (int64 (*)(uint8 *, int64, uint64, uint64, int64, uint8 *))find_builtin_windows_function(aGettimeformatw);
        windows_text_long_3bf940 = (int64)value_1;
        windows_text_byte_3bf948 = 1;
    }
    convert_ansi_argument(buffer_1, arg_4);
    value_2 = value_1(buffer_1, arg_4, arg_2, arg_1, value_8, pointer_1);
    if (pointer_1 != buffer_1 && (uint64)pointer_1 >= 0x10000)
        free();
    if (!value_2)
        return 0;
    value_3 = 0;
    while (buffer_2[value_3++] != 0)
        ;
    value_4 = value_3 - 1;
    value_5 = 0;
    value_6 = value_10;
    value_7 = value_9;
    if (value_10 > 0)
        value_5 = value_10;
    else
        value_7 = 0;
    result = copy_wide_result_ansi(buffer_2, value_4, value_7, value_5);
    if (value_6 > 0) {
        if ((uint32)result < value_6)
            return (uint32)(result + 1);
        *(uint32 *)(get_current_thread_block() + 7820) = 122;
        return 0;
    }
    return result;
}

// Compares two narrow strings by converting them and calling CompareStringW.
int64 CompareStringA(uint32 arg_1, uint32 arg_2, int64 arg_3, uint32 arg_4, int64 arg_5, uint32 arg_6) {
    uint32 value_1, value_3, value_4;
    uint8 *pointer_1;
    uint8 buffer_1[520];
    uint8 *pointer_2;
    uint8 buffer_2[520];
    uint8 *pointer_3;
    int64 (*value_2)(uint8 *, int64, uint64, uint64, uint8 *, int64);

    if (!windows_text_byte_3bf958) {
        value_4 = arg_1;
        windows_text_long_3bf950 = find_builtin_windows_function(aComparestringw);
        windows_text_byte_3bf958 = 1;
    }
    if (arg_3 && arg_5) {
        value_2 = (int64 (*)(uint8 *, int64, uint64, uint64, uint8 *, int64))windows_text_long_3bf950;
        value_4 = arg_1;
        value_3 = arg_2;
        convert_ansi_argument(buffer_2, arg_3);
        pointer_1 = pointer_3;
        convert_ansi_argument(buffer_1, arg_5);
        value_1 = value_2(buffer_1, arg_5, value_3, value_4, pointer_1, 0xFFFFFFFFLL);
        if (pointer_2 != buffer_1 && (uint64)pointer_2 >= 0x10000)
            free();
        if (pointer_3 != buffer_2 && (uint64)pointer_3 >= 0x10000)
            free();
    } else {
        *(uint32 *)(get_current_thread_block() + 7820) = 87;
        return 0;
    }
    return value_1;
}

// Maps a narrow string through LCMapStringW.
int64 LCMapStringA(char *text_1, int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int arg_5) {
    int utf8_to_utf16, value_3;
    uint32 value_1, utf8_to_utf16_2, value_4;
    int64 value_2, value_6, value_7;
    uint64 malloc_2;
    int utf16;
    int64 (*value_5)(uint64, uint64, uint64, uint64, uint64, uint64);
    uint8 buffer_1[520];
    uint8 *pointer_1;

    utf8_to_utf16 = arg_3;
    value_1 = (uint32)text_1;
    if (!windows_text_byte_3bf968) {
        value_7 = arg_4;
        value_5 = (int64 (*)(uint64, uint64, uint64, uint64, uint64, uint64))find_builtin_windows_function(aLcmapstringw);
        arg_4 = value_7;
        windows_text_long_3bf960 = value_5;
        windows_text_byte_3bf968 = 1;
    }
    if (arg_2 && utf8_to_utf16) {
        value_7 = arg_4;
        if (utf8_to_utf16 < 0)
            strlen();
        convert_ansi_argument(buffer_1, arg_2);
        value_6 = 0;
        utf8_to_utf16_2 = convert_utf8_to_utf16(65001, 0, arg_2, utf8_to_utf16, 0, 0);
        value_2 = 2LL * (int)utf8_to_utf16_2;
        malloc_2 = malloc(value_2);
        if (malloc_2) {
            value_3 = windows_text_long_3bf960(value_2, 0, (uint32)arg_1, value_1, pointer_1, utf8_to_utf16_2);
            utf16 = 0;
            if (value_3) {
                value_4 = value_3;
                utf16 = convert_utf16_if_no_length(65001, 0, malloc_2, value_3);
                value_6 = value_4;
            }
        } else {
            utf16 = 0;
        }
        if (arg_5) {
            if (utf16 <= arg_5 && utf16)
                convert_utf16_if_no_length(65001, 0, malloc_2, value_6);
            free();
            if (utf16 > arg_5) {
                *(uint32 *)(get_current_thread_block() + 7820) = 122;
                utf16 = 0;
            }
        } else {
            free();
        }
        if (pointer_1 != buffer_1 && (uint64)pointer_1 >= 0x10000)
            free();
    } else {
        *(uint32 *)(get_current_thread_block() + 7820) = 87;
        return 0;
    }
    return (uint32)utf16;
}

// Gets character types of narrow text one byte at a time through GetStringTypeW.
int64 GetStringTypeA(char *text_1, int64 arg_1, char *text_2, int arg_2, int64 arg_3) {
    uint64 value_1, value_4;
    int64 value_2, value_3;
    int value_5;
    uint16 buffer_1[17];

    if (!windows_text_byte_3bf978) {
        text_1 = aGetstringtypew;
        windows_text_long_3bf970 =
            (int64 (*)(uint64, uint64, uint64, uint64, uint64, uint64))find_builtin_windows_function(aGetstringtypew);
        windows_text_byte_3bf978 = 1;
    }
    if (arg_2 < 0) {
        text_1 = text_2;
        arg_2 = strlen() + 1;
    }
    if (arg_2 <= 0)
        return 1;
    buffer_1[0] = (uint8)*text_2;
    if (!(uint32)windows_text_long_3bf970(text_1, arg_1, buffer_1, (uint32)arg_1, 1, arg_3))
        return 0;
    value_1 = (uint32)arg_2;
    value_2 = arg_3 + 2;
    value_3 = 1;
    do {
        value_4 = value_3;
        if (value_1 == value_3)
            break;
        buffer_1[0] = (uint8)text_2[value_3];
        value_5 = windows_text_long_3bf970(value_1, buffer_1, buffer_1, (uint32)arg_1, 1, value_2);
        value_3 = value_4 + 1;
        value_2 += 2;
    } while (value_5);
    return value_4 >= value_1;
}

extern _UNKNOWN arg_3;

// Calls the given callback once with the locale id 00000409.
int64 EnumSystemLocalesW(void (*pointer_1)(uint64, int64, int64, char *), int64 arg_1, int64 arg_2) {
    if (pointer_1) {
        pointer_1(pointer_1, arg_1, arg_2, arg_3);
        return 1;
    } else {
        *(uint32 *)(get_current_thread_block() + 7820) = 87;
        return 0;
    }
}

// Returns the length of a narrow string, zero for a null pointer.
int64 lstrlenA(int64 arg_1) {
    if (arg_1)
        return measure_narrow_string();
    else
        return 0;
}

// Returns the string length from the shared length routine.
int64 measure_narrow_string(void) {
    return strlen();
}

// Compares two narrow strings and handles null pointers.
int64 lstrcmpA(int64 arg_1, int64 arg_2) {
    if (arg_1 && arg_2)
        return strcmp();
    else
        return (arg_2 == 0) + (uint32)(arg_1 != 0) - 1;
}

extern _UNKNOWN inside_a5f39;

// Compares two wide strings, checking for null pointers first. Careful: it goes on inside of another function,
// and this C does not show what it hands over; the ELF uses the exact code.
int64 lstrcmpW(int64 arg_1, int64 arg_2) {
    if (!arg_1 || !arg_2)
        continue_at(inside_a5f39);
    return compare_wide_string_characters((uint16 *)arg_1, (uint16 *)arg_2);
}

// Compares two non-null wide strings character by character.
int64 compare_wide_string_characters(uint16 *pointer_1, uint16 *pointer_2) {
    int value_1;
    uint16 *pointer_3;

    LOW16(value_1) = *pointer_1;
    if (*pointer_1) {
        pointer_3 = pointer_1 + 1;
        while ((uint16)value_1 == *pointer_2) {
            ++pointer_2;
            LOW16(value_1) = *pointer_3++;
            if (!(uint16)value_1) {
                LOW16(value_1) = 0;
                break;
            }
        }
        value_1 = (uint16)value_1;
    } else {
        value_1 = 0;
    }
    return value_1 - (uint32)(uint16)*pointer_2;
}

// Copies a narrow string.
int64 lstrcpyA(int64 arg_1, int64 arg_2) {
    int64 result, value_1;
    char value_2;

    result = 0;
    if (arg_1 && arg_2) {
        value_1 = 0;
        while (1) {
            value_2 = AT(uint8, arg_2, value_1);
            if (!value_2)
                break;
            *(uint8 *)(arg_1 + value_1++) = value_2;
            if (value_1 == 2147483646) {
                value_1 = 2147483646;
                break;
            }
        }
        AT(uint8, arg_1, value_1) = 0;
        return arg_1;
    }
    return result;
}

// Copies a narrow string into a buffer of limited size and terminates it.
int64 lstrcpynA(int64 arg_1, int64 arg_2, uint32 arg_3) {
    int64 result, value_2, value_4;
    uint32 value_1;
    char value_3;

    result = 0;
    if (arg_1 && arg_2 && (int)arg_3 > 0) {
        if (arg_3 < 2) {
            value_4 = 0;
        } else {
            value_1 = arg_3 - 1;
            value_2 = 0;
            while (1) {
                value_3 = AT(uint8, arg_2, value_2);
                if (!value_3)
                    break;
                *(uint8 *)(arg_1 + value_2++) = value_3;
                if (value_1 == value_2)
                    goto LABEL_11;
            }
            value_1 = value_2;
        LABEL_11:
            value_4 = value_1;
        }
        AT(uint8, arg_1, value_4) = 0;
        return arg_1;
    }
    return result;
}

// Copies a wide string.
int64 lstrcpyW(int64 arg_1, int64 arg_2) {
    int64 result, value_1;
    int16 value_2;

    result = 0;
    if (arg_1 && arg_2) {
        value_1 = 0;
        while (1) {
            value_2 = *(uint16 *)(arg_2 + 2 * value_1);
            if (!value_2)
                break;
            *(uint16 *)(arg_1 + 2 * value_1++) = value_2;
            if (value_1 == 2147483646) {
                value_1 = 2147483646;
                break;
            }
        }
        *(uint16 *)(arg_1 + 2 * value_1) = 0;
        return arg_1;
    }
    return result;
}

// Copies a wide string into a buffer of limited size and terminates it.
int64 lstrcpynW(int64 arg_1, int64 arg_2, uint32 arg_3) {
    int64 result, value_2, value_4;
    uint32 value_1;
    int16 value_3;

    result = 0;
    if (arg_1 && arg_2 && (int)arg_3 > 0) {
        if (arg_3 < 2) {
            value_4 = 0;
        } else {
            value_1 = arg_3 - 1;
            value_2 = 0;
            while (1) {
                value_3 = *(uint16 *)(arg_2 + 2 * value_2);
                if (!value_3)
                    break;
                *(uint16 *)(arg_1 + 2 * value_2++) = value_3;
                if (value_1 == value_2)
                    goto LABEL_11;
            }
            value_1 = value_2;
        LABEL_11:
            value_4 = value_1;
        }
        *(uint16 *)(arg_1 + 2 * value_4) = 0;
        return arg_1;
    }
    return result;
}

extern _UNKNOWN inside_a6097;

// Appends a narrow string, checking for null pointers first. Careful: it goes on inside of another function, and
// this C does not show what it hands over; the ELF uses the exact code.
int64 lstrcatA(int64 arg_1, int64 arg_2) {
    if (!arg_1 || !arg_2)
        continue_at(inside_a6097);
    return (int64)append_narrow_string((uint8 *)arg_1, arg_2);
}

// Finds the end of a narrow string and copies another one there.
uint8 *append_narrow_string(uint8 *pointer_1, int64 arg_1) {
    int64 value_1;
    char value_2;
    uint8 *pointer_2;

    pointer_2 = pointer_1;
    while (*pointer_2++ != 0)
        ;
    value_1 = 0;
    while (1) {
        value_2 = AT(uint8, arg_1, value_1);
        if (!value_2)
            break;
        pointer_2[value_1++ - 1] = value_2;
        if (value_1 == 2147483646) {
            value_1 = 2147483646;
            break;
        }
    }
    pointer_2[value_1 - 1] = 0;
    return pointer_1;
}

extern _UNKNOWN inside_a60e6;

// Appends a wide string, checking for null pointers first. Careful: it goes on inside of another function, and
// this C does not show what it hands over; the ELF uses the exact code.
int64 lstrcatW(int64 arg_1, int64 arg_2) {
    if (!arg_1 || !arg_2)
        continue_at(inside_a60e6);
    return (int64)append_wide_string((uint16 *)arg_1, arg_2);
}

// Finds the end of a wide string and copies another one there.
uint16 *append_wide_string(uint16 *pointer_1, int64 arg_1) {
    int64 value_1;
    int16 value_2;
    uint16 *pointer_2;
    uint16 *pointer_3;

    pointer_2 = pointer_1;
    do
        pointer_3 = pointer_2++;
    while (*pointer_3);
    value_1 = 0;
    while (1) {
        value_2 = *(uint16 *)(arg_1 + 2 * value_1);
        if (!value_2)
            break;
        pointer_2[value_1++ - 1] = value_2;
        if (value_1 == 2147483646) {
            value_1 = 2147483646;
            break;
        }
    }
    pointer_3[value_1] = 0;
    return pointer_1;
}

extern _UNKNOWN inside_a6121;

// Lowers one character, or a whole narrow string in place. Careful: it goes on inside of another function, and
// this C does not show what it hands over; the ELF uses the exact code.
int64 CharLowerA(uint8 *pointer_1) {
    int64 value_1, value_2;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    if ((uint64)pointer_1 < 0x10000)
        return (uint8)((uint8)pointer_1 + 32 * ((uint8)((uint8)pointer_1 - 65) < 0x1Au));
    if (!*pointer_1)
        continue_at(inside_a6121);
    return lower_narrow_string_in_place(pointer_1, value_2, value_1, *pointer_1);
}

// Lowers each ASCII letter of a narrow string in place. Careful: this C does not know where the original gets
// rax from; the ELF uses the exact code.
int64 lower_narrow_string_in_place(int64 arg_1, int64 arg_2, int64 arg_3, char arg_4) {
    int64 result;
    char *text_1;

    // Never set in the original either: leftovers of the registers.
    result = 0;
    text_1 = (char *)(result + 1);
    do {
        *(text_1 - 1) = arg_4 + 32 * ((uint8)(arg_4 - 65) < 0x1Au);
        arg_4 = *text_1++;
    } while (arg_4);
    return result;
}

extern _UNKNOWN inside_a6174;

// Uppers one character, or a whole narrow string in place. Careful: it goes on inside of another function, and
// this C does not show what it hands over; the ELF uses the exact code.
int64 CharUpperA(uint8 *pointer_1) {
    int64 value_1;
    uint8 value_2;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    if ((uint64)pointer_1 < 0x10000) {
        value_2 = (uint8)pointer_1 - 32;
        if ((uint8)((uint8)pointer_1 - 97) >= 0x1Au)
            return (uint8)pointer_1;
        return value_2;
    } else {
        if (!*pointer_1)
            continue_at(inside_a6174);
        return upper_narrow_string_in_place(pointer_1, value_1, *pointer_1);
    }
}

// Uppers each ASCII letter of a narrow string in place. Careful: this C does not know where the original gets
// rax from; the ELF uses the exact code.
int64 upper_narrow_string_in_place(int64 arg_1, int64 arg_2, char arg_3) {
    int64 result;
    char *text_1;

    // Never set in the original either: leftovers of the registers.
    result = 0;
    text_1 = (char *)(result + 1);
    do {
        *(text_1 - 1) = arg_3 + 32 * ((uint8)(arg_3 - 97) >= 0x1Au) - 32;
        arg_3 = *text_1++;
    } while (arg_3);
    return result;
}

// Lowers one wide character, or a whole wide string in place.
uint16 *CharLowerW(uint16 *pointer_1) {
    int64 value_1, value_2;
    uint16 *result;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    result = pointer_1;
    if ((uint64)pointer_1 < 0x10000) {
        if ((uint16)((uint16)pointer_1 - 65) < 0x1Au || (uint16)pointer_1 != 215 && (uint16)((uint16)pointer_1 - 192) <= 0x1Eu)
            LOW16(result) = (uint16)pointer_1 + 32;
        return (uint16 *)(uint16)result;
    } else if (*pointer_1) {
        return (uint16 *)lower_wide_string_in_place(pointer_1, value_2, value_1, *pointer_1);
    }
    return result;
}

// Lowers each letter of a wide string in place. Careful: this C does not know where the original gets rax from;
// the ELF uses the exact code.
int64 lower_wide_string_in_place(int64 arg_1, int64 arg_2, int64 arg_3, int16 arg_4) {
    int64 result;
    int16 *pointer_1;

    // Never set in the original either: leftovers of the registers.
    result = 0;
    pointer_1 = (int16 *)(result + 2);
    do {
        if ((uint16)(arg_4 - 65) < 0x1Au || arg_4 != 215 && (uint16)(arg_4 - 192) <= 0x1Eu)
            arg_4 += 32;
        *(pointer_1 - 1) = arg_4;
        arg_4 = *pointer_1++;
    } while (arg_4);
    return result;
}

// Uppers one wide character, or a whole wide string in place.
uint16 *CharUpperW(uint16 *pointer_1) {
    int64 value_1, value_2;
    uint16 *result;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    result = pointer_1;
    if ((uint64)pointer_1 < 0x10000) {
        if ((uint16)((uint16)pointer_1 - 97) < 0x1Au || (uint16)pointer_1 != 247 && (uint16)((uint16)pointer_1 - 224) <= 0x1Eu)
            LOW16(result) = (uint16)pointer_1 - 32;
        return (uint16 *)(uint16)result;
    } else if (*pointer_1) {
        return (uint16 *)upper_wide_string_in_place(pointer_1, value_2, value_1, *pointer_1);
    }
    return result;
}

// Uppers each letter of a wide string in place. Careful: this C does not know where the original gets rax from;
// the ELF uses the exact code.
int64 upper_wide_string_in_place(int64 arg_1, int64 arg_2, int64 arg_3, int16 arg_4) {
    int64 result;
    int16 *pointer_1;

    // Never set in the original either: leftovers of the registers.
    result = 0;
    pointer_1 = (int16 *)(result + 2);
    do {
        if ((uint16)(arg_4 - 97) < 0x1Au || arg_4 != 247 && (uint16)(arg_4 - 224) <= 0x1Eu)
            arg_4 -= 32;
        *(pointer_1 - 1) = arg_4;
        arg_4 = *pointer_1++;
    } while (arg_4);
    return result;
}

// Lowers a counted narrow buffer in place.
int64 CharLowerBuffA(int64 arg_1, uint32 arg_2) {
    uint64 i;
    int64 result;

    if (arg_1 && arg_2) {
        for (i = 0; i < arg_2; ++i)
            AT(uint8, arg_1, i) += 32 * ((uint8)(AT(uint8, arg_1, i) - 65) < 0x1Au);
    }
    result = 0;
    if (arg_1)
        return arg_2;
    return result;
}

// Uppers a counted narrow buffer in place.
int64 CharUpperBuffA(int64 arg_1, uint32 arg_2) {
    uint64 i;
    int64 result;

    if (arg_1 && arg_2) {
        for (i = 0; i < arg_2; ++i)
            AT(uint8, arg_1, i) = AT(uint8, arg_1, i) + 32 * ((uint8)(AT(uint8, arg_1, i) - 97) >= 0x1Au) - 32;
    }
    result = 0;
    if (arg_1)
        return arg_2;
    return result;
}

// Lowers a counted wide buffer in place.
int64 CharLowerBuffW(int64 arg_1, uint32 arg_2) {
    uint64 i;
    int16 value_1;
    int64 result;

    if (arg_1 && arg_2) {
        for (i = 0; i < arg_2; *(uint16 *)(arg_1 + 2 * i++) = value_1) {
            value_1 = *(uint16 *)(arg_1 + 2 * i);
            if ((uint16)(value_1 - 65) < 0x1Au || value_1 != 215 && (uint16)(value_1 - 192) <= 0x1Eu)
                value_1 += 32;
        }
    }
    result = 0;
    if (arg_1)
        return arg_2;
    return result;
}

// Uppers a counted wide buffer in place.
int64 CharUpperBuffW(int64 arg_1, uint32 arg_2) {
    uint64 i;
    int16 value_1;
    int64 result;

    if (arg_1 && arg_2) {
        for (i = 0; i < arg_2; *(uint16 *)(arg_1 + 2 * i++) = value_1) {
            value_1 = *(uint16 *)(arg_1 + 2 * i);
            if ((uint16)(value_1 - 97) < 0x1Au || value_1 != 247 && (uint16)(value_1 - 224) <= 0x1Eu)
                value_1 -= 32;
        }
    }
    result = 0;
    if (arg_1)
        return arg_2;
    return result;
}

// Converts UTF-16 text to UTF-8 into a limited buffer and returns the needed length.
uint64 convert_utf16_to_utf8_a7116(int64 arg_1, uint64 arg_2, int64 malloc_2, uint64 arg_3) {
    uint64 value_1, value_4;
    uint32 decode_utf16_character_2;
    int value_2;
    char value_3;
    uint64 buffer_1[6];

    buffer_1[0] = 0;
    if (arg_2) {
        value_1 = 0;
        do {
            decode_utf16_character_2 = decode_utf16_character(arg_1, arg_2, (int64 *)buffer_1);
            if (decode_utf16_character_2 > 0x7F) {
                value_2 = ((decode_utf16_character_2 | 0x300000000LL) - (uint64)0x10000LL) >> 32;
                if (decode_utf16_character_2 < 0x800)
                    value_2 = 1;
                if (value_1 < arg_3)
                    AT(uint8, malloc_2, value_1) = (0x7F80u >> value_2) | (decode_utf16_character_2 >> (6 * value_2));
                ++value_1;
                value_3 = 6 * value_2 - 6;
                do {
                    if (value_1 < arg_3)
                        AT(uint8, malloc_2, value_1) = (decode_utf16_character_2 >> value_3) & 0x3F | 0x80;
                    --value_2;
                    ++value_1;
                    value_3 -= 6;
                } while (value_2);
            } else {
                if (value_1 < arg_3)
                    AT(uint8, malloc_2, value_1) = decode_utf16_character_2;
                ++value_1;
            }
        } while (buffer_1[0] < arg_2);
    } else {
        value_1 = 0;
    }
    if (arg_3) {
        value_4 = arg_3 - 1;
        if (value_1 < arg_3)
            value_4 = value_1;
        AT(uint8, malloc_2, value_4) = 0;
    }
    return value_1;
}

// Converts UTF-8 text to UTF-16 into a limited buffer and returns the needed length.
uint64 convert_utf8_to_utf16_a81b7(int64 environment_value, uint64 strlen_2, int64 malloc_2, uint64 arg_1) {
    uint64 value_1, value_2;
    uint32 decode_utf8_character_2;
    uint64 buffer_1[6];

    buffer_1[0] = 0;
    if (strlen_2) {
        value_1 = 0;
        do {
            decode_utf8_character_2 = decode_utf8_character(environment_value, strlen_2, (int64 *)buffer_1);
            if (decode_utf8_character_2 >= (uint32)0x10000LL) {
                if (value_1 < arg_1)
                    *(uint16 *)(malloc_2 + 2 * value_1) = ((decode_utf8_character_2 + 67043328) >> 10) - 10240;
                ++value_1;
                LOW16(decode_utf8_character_2) = decode_utf8_character_2 & 0x3FF | 0xDC00;
            }
            if (value_1 < arg_1)
                *(uint16 *)(malloc_2 + 2 * value_1) = decode_utf8_character_2;
            ++value_1;
        } while (buffer_1[0] < strlen_2);
    } else {
        value_1 = 0;
    }
    if (arg_1) {
        value_2 = arg_1 - 1;
        if (value_1 < arg_1)
            value_2 = value_1;
        *(uint16 *)(malloc_2 + 2 * value_2) = 0;
    }
    return value_1;
}

// Copies UTF-8 text character by character into a limited buffer and returns the full length.
uint64 copy_utf8_text_bounded(int64 environment_value, uint64 strlen_2, int64 malloc_2, uint64 arg_1) {
    uint64 value_1, value_4;
    uint32 decode_utf8_character_2;
    int value_2;
    char value_3;
    uint64 buffer_1[6];

    buffer_1[0] = 0;
    if (strlen_2) {
        value_1 = 0;
        do {
            decode_utf8_character_2 = decode_utf8_character(environment_value, strlen_2, (int64 *)buffer_1);
            if (decode_utf8_character_2 > 0x7F) {
                value_2 = ((decode_utf8_character_2 | 0x300000000LL) - (uint64)0x10000LL) >> 32;
                if (decode_utf8_character_2 < 0x800)
                    value_2 = 1;
                if (value_1 < arg_1)
                    AT(uint8, malloc_2, value_1) = (0x7F80u >> value_2) | (decode_utf8_character_2 >> (6 * value_2));
                ++value_1;
                value_3 = 6 * value_2 - 6;
                do {
                    if (value_1 < arg_1)
                        AT(uint8, malloc_2, value_1) = (decode_utf8_character_2 >> value_3) & 0x3F | 0x80;
                    --value_2;
                    ++value_1;
                    value_3 -= 6;
                } while (value_2);
            } else {
                if (value_1 < arg_1)
                    AT(uint8, malloc_2, value_1) = decode_utf8_character_2;
                ++value_1;
            }
        } while (buffer_1[0] < strlen_2);
    } else {
        value_1 = 0;
    }
    if (arg_1) {
        value_4 = arg_1 - 1;
        if (value_1 < arg_1)
            value_4 = value_1;
        AT(uint8, malloc_2, value_4) = 0;
    }
    return value_1;
}

// Decodes one UTF-8 character, keeping partial state between calls.
int64 decode_utf8_restartable(uint32 *pointer_1, uint8 *pointer_2, int64 arg_1, uint32 *pointer_3) {
    int16 value_1, value_3, value_4, value_7;
    int64 result;
    uint32 value_2, value_5, value_6, value_9;
    bool value_8;
    void *pointer_4;

    if (arg_1) {
        value_1 = *((uint16 *)pointer_3 + 2);
        if (value_1) {
            result = 0;
        } else {
            value_2 = *pointer_2;
            if (value_2 < 0xC2 || (value_3 = 2, (uint8)value_2 >= 0xE0u) && (value_3 = 3, (uint8)value_2 >= 0xF0u) &&
                                      (value_3 = 4, (uint8)value_2 >= 0xF5u)) {
                *pointer_1 = value_2;
                return 1;
            }
            value_1 = value_3 - 1;
            *pointer_3 = value_2 & (0x7Fu >> value_3);
            *((uint16 *)pointer_3 + 2) = value_3 - 1;
            *((uint16 *)pointer_3 + 3) = value_3;
            result = 1;
        }
        value_4 = value_1 - 1;
        while (arg_1 != result) {
            if ((pointer_2[result] & 0xC0) != 0x80)
                goto LABEL_23;
            value_5 = *pointer_3;
            value_6 = (*pointer_3 << 6) | pointer_2[result] & 0x3F;
            *pointer_3 = value_6;
            ++result;
            *((uint16 *)pointer_3 + 2) = value_4;
            if (value_4-- == 0) {
                value_7 = *((uint16 *)pointer_3 + 3);
                pointer_4 = 0x10000LL;
                if (value_7 == 3)
                    LOW32(pointer_4) = 2048;
                value_8 = value_7 == 2;
                value_9 = 128;
                if (!value_8)
                    value_9 = (uint32)pointer_4;
                if (value_6 > (uint32)0x10FFFFLL || value_6 < value_9) {
                LABEL_23:
                    *(uint64 *)pointer_3 = 0;
                } else {
                    *(uint64 *)pointer_3 = 0;
                    if ((value_5 & 0x3FFFFE0) != 0x360) {
                        *pointer_1 = value_6;
                        return result;
                    }
                }
                set_errno_value(42);
                return -1;
            }
        }
    }
    return -2;
}

// Copies a narrow argument into a small or allocated UTF-8 buffer.
uint64 copy_narrow_argument_to_utf8(int64 malloc_2, int64 environment_value) {
    uint64 result, strlen_2, value_2, strlen_3;
    bool value_1;

    AT(uint64, malloc_2, 600) = 0;
    if (environment_value) {
        strlen_2 = -1;
        do
            value_1 = *(uint8 *)(environment_value + strlen_2++ + 1) == 0;
        while (!value_1);
        result = copy_utf8_text_bounded(environment_value, strlen_2, malloc_2, 0x258u);
        if (result > 0x257) {
            value_2 = result + 1;
            result = malloc_a8935(result + 1);
            AT(uint64, malloc_2, 600) = result;
            if (result && result != malloc_2) {
                strlen_3 = -1;
                do
                    value_1 = *(uint8 *)(environment_value + strlen_3++ + 1) == 0;
                while (!value_1);
                return copy_utf8_text_bounded(environment_value, strlen_3, result, value_2);
            }
        } else {
            AT(uint64, malloc_2, 600) = malloc_2;
        }
    }
    return result;
}

// Converts a wide argument into a small or allocated UTF-8 buffer.
uint64 copy_wide_argument_to_utf8(int64 malloc_2, int64 arg_1) {
    uint64 result, value_1, value_3, value_4;
    bool value_2;

    AT(uint64, malloc_2, 600) = 0;
    if (arg_1) {
        value_1 = -1;
        do
            value_2 = *(uint16 *)(arg_1 + 2 * value_1++ + 2) == 0;
        while (!value_2);
        result = convert_utf16_to_utf8_a7116(arg_1, value_1, malloc_2, 0x258u);
        if (result > 0x257) {
            value_3 = result + 1;
            result = malloc_a8935(result + 1);
            AT(uint64, malloc_2, 600) = result;
            if (result && result != malloc_2) {
                value_4 = -1;
                do
                    value_2 = *(uint16 *)(arg_1 + 2 * value_4++ + 2) == 0;
                while (!value_2);
                return convert_utf16_to_utf8_a7116(arg_1, value_4, result, value_3);
            }
        } else {
            AT(uint64, malloc_2, 600) = malloc_2;
        }
    }
    return result;
}

// Compares a wide string without case with an upper-case narrow string.
bool equals_upper_ascii_name(uint16 *pointer_1, char *text_1) {
    char value_1;
    int value_2, value_3;
    char *i;

    value_1 = *text_1;
    if (!*text_1)
        return *pointer_1 == 0;
    for (i = text_1 + 1;; ++i) {
        value_2 = (uint16)*pointer_1;
        value_3 = value_2 - 32;
        if ((uint16)(value_2 - 97) >= 0x1Au)
            value_3 = (uint16)*pointer_1;
        if (value_3 != value_1)
            break;
        ++pointer_1;
        value_1 = *i;
        if (!value_1)
            return *pointer_1 == 0;
    }
    return 0;
}

// Returns the table of exported locale functions.
char ***get_locale_export_table(void) {
    return &windows_text_pointer_1f2930;
}

// Returns geographic information for the United States only.
int64 PC_CALL GetGeoInfoW(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int value_1;
    char *geo_info_text;

    if ((uint32)arg_1 == 244) {
        value_1 = arg_4;
        geo_info_text = get_geo_info_text(arg_2);
        if (geo_info_text)
            return copy_ascii_to_wide_output(geo_info_text, arg_3, value_1);
    }
    *(uint32 *)(get_current_thread_block() + 7820) = 87;
    return 0;
}

// Returns the US English language id.
int16 GetSystemDefaultLangID(void) {
    return 1033;
}

// Formats a number string by a number format structure.
int64 format_number_for_locale(int64 arg_1, int64 arg_2, int64 arg_3, uint32 *pointer_1, int64 arg_4, uint32 arg_5) {
    char value_1, value_11, value_13;
    int16 value_2, value_5, value_7, value_10;
    int value_3, value_9, value_12;
    int64 value_4, value_6, value_8, savedregs;
    uint32 *pointer_2;
    int16 *pointer_3;
    int16 *pointer_4;
    int16 *pointer_5;
    int16 *pointer_6;
    int16 *pointer_7;
    uint16 buffer_1[256];

    savedregs = (int64)&savedregs;
    if (!arg_3 || (arg_5 & 0x80000000) != 0)
        goto LABEL_9;
    pointer_2 = &windows_text_data_1f2a70;
    if (pointer_1)
        pointer_2 = pointer_1;
    value_12 = 0;
    if (pointer_2[8] <= 4u && (uint8)parse_and_group_number((uint16 *)arg_3, *pointer_2, pointer_2[1], pointer_2[2],
                                                            *((int16 **)pointer_2 + 2), *((int16 **)pointer_2 + 3))) {
        *(&value_10 + value_12) = 0;
        value_1 = value_13;
        if (value_13)
            pointer_3 = (int16 *)((char *)windows_text_data_1bc018 + windows_text_data_1bc018[pointer_2[8]]);
        else
            pointer_3 = (int16 *)&data_1a055e;
        value_2 = *pointer_3;
        if (*pointer_3) {
            pointer_4 = pointer_3 + 1;
            value_3 = 0;
            do {
                if (value_3 <= 254) {
                    value_4 = value_3++;
                    buffer_1[value_4] = value_2;
                }
                value_2 = *pointer_4++;
            } while (value_2);
        } else {
            value_3 = 0;
        }
        value_5 = value_10;
        if (value_10) {
            pointer_5 = (int16 *)&value_11;
            do {
                if (value_3 <= 254) {
                    value_6 = value_3++;
                    buffer_1[value_6] = value_5;
                }
                value_5 = *pointer_5++;
            } while (value_5);
        }
        if (value_1)
            pointer_6 = (int16 *)((char *)windows_text_data_1bc02c + windows_text_data_1bc02c[pointer_2[8]]);
        else
            pointer_6 = (int16 *)&data_1a055e;
        value_7 = *pointer_6;
        if (*pointer_6) {
            pointer_7 = pointer_6 + 1;
            do {
                if (value_3 <= 254) {
                    value_8 = value_3++;
                    buffer_1[value_8] = value_7;
                }
                value_7 = *pointer_7++;
            } while (value_7);
        }
        value_9 = value_3;
        return copy_formatted_result(buffer_1, arg_4, arg_5);
    } else {
    LABEL_9:
        *(uint32 *)(get_current_thread_block() + 7820) = 87;
        return 0;
    }
}

// Parses a number string, rounds it and adds digit grouping and separators.
int64 parse_and_group_number(uint16 *pointer_1, uint32 arg_1, int arg_2, uint32 arg_3, int16 *pointer_2, int16 *pointer_3) {
    uint32 value_1, value_8, value_9, value_18, value_27, value_37, value_46;
    int16 value_2, value_33, value_35, value_38, value_43;
    int value_3, value_4, value_5, value_10, value_23, value_29, value_34, value_39, value_41;
    int64 value_6, value_11, value_19, value_25, value_26, value_30, value_31, value_32, value_36, value_40, value_42, value_44, value_45;
    uint16 value_7;
    bool value_12, value_16, value_21, value_24;
    uint64 value_13;
    char value_14, value_15, value_20, value_22;
    int64 value_17;
    int value_28;
    int16 *pointer_4;
    int16 *pointer_5;
    int16 *pointer_6;
    uint8 *pointer_7;
    int16 *pointer_8;
    int16 *pointer_9;
    int16 *pointer_10;
    uint8 buffer_1[136];
    int16 *pointer_11;
    uint64 buffer_2[3];
    int16 *a5a;
    int16 *a6a;

    pointer_11 = pointer_3;
    value_16 = *pointer_1 == 45;
    pointer_4 = a5a;
    *(uint8 *)a5a = value_16;
    pointer_5 = &pointer_1[value_16];
    value_2 = *pointer_5;
    value_3 = 0;
    if ((uint16)(*pointer_5 - 48) > 9u) {
        value_5 = 0;
    } else {
        value_4 = 0;
        do {
            if (value_4 > 119) {
                value_5 = value_4;
            } else if (value_4 || (value_5 = 0, value_2 != 48)) {
                buffer_1[value_4 + 1] = value_2;
                value_5 = value_4 + 1;
            }
            value_2 = pointer_5[1];
            ++pointer_5;
            value_4 = value_5;
        } while ((uint16)(value_2 - 48) < 0xAu);
    }
    if (value_2 == 46) {
        value_2 = pointer_5[1];
        if ((uint16)(value_2 - 48) <= 9u) {
            pointer_6 = pointer_5 + 2;
            value_3 = 0;
            do {
                if (value_3 <= 9) {
                    value_6 = value_3++;
                    *((uint8 *)&buffer_2[1] + value_6) = value_2;
                }
                value_2 = *pointer_6;
                value_7 = *pointer_6++ - 48;
            } while (value_7 < 0xAu);
        }
    }
    LOW8(value_1) = value_2 == 0 && arg_1 < 0xA;
    if ((uint8)value_1 == 1) {
        value_46 = arg_1;
        if (value_3 <= 9) {
            value_8 = arg_3;
            value_9 = value_1;
            value_10 = arg_2;
            memset();
            pointer_4 = a5a;
            arg_2 = value_10;
            value_1 = value_9;
            arg_1 = value_46;
            arg_3 = value_8;
        }
        buffer_1[0] = 48;
        value_11 = arg_1;
        value_12 = *((uint8 *)&buffer_2[1] + arg_1) >= 53;
        if (*((char *)&buffer_2[1] + arg_1) >= 53 && arg_1) {
            value_13 = arg_1;
            do {
                value_14 = *((uint8 *)buffer_2 + value_13 + 7);
                value_15 = value_14 + 1;
                value_16 = value_14 == 57;
                value_12 = value_16;
                if (value_16)
                    value_15 = 48;
                *((uint8 *)buffer_2 + value_13 + 7) = value_15;
                if (!value_16)
                    break;
            } while (value_13-- > 1);
        }
        value_17 = 1;
        if (value_12 && value_5 >= 0) {
            value_18 = value_5;
            do {
                value_19 = value_18;
                value_20 = buffer_1[value_18];
                value_21 = value_18-- != 0;
                value_22 = value_20 + 1;
                if (value_20 == 57)
                    value_22 = 48;
                buffer_1[value_19] = value_22;
            } while (value_20 == 57 && value_21);
            value_17 = buffer_1[0] == 48;
        }
        pointer_7 = &buffer_1[value_17];
        value_23 = value_5 - value_17 + 1;
        value_24 = value_23 == 0;
        if (arg_1) {
            value_25 = 0;
            do
                value_24 = value_24 && *((uint8 *)&buffer_2[1] + value_25++) == 48;
            while (arg_1 != value_25);
        }
        if (value_24)
            *(uint8 *)pointer_4 = 0;
        if (arg_2 && !value_23) {
            value_26 = *((int *)a6a + 128);
            if (value_26 <= 254) {
                *((uint32 *)a6a + 128) = value_26 + 1;
                a6a[value_26] = 48;
            }
            goto LABEL_68;
        }
        value_27 = arg_3 / 0xA;
        value_28 = arg_3 % 0xA;
        if (arg_3 < 0xA) {
            value_27 = arg_3;
            value_28 = arg_3;
        }
        pointer_8 = pointer_11;
        if (value_23 <= 0) {
        LABEL_68:
            value_37 = value_46;
            if (value_46 && pointer_2) {
                value_38 = *pointer_2;
                if (!*pointer_2) {
                LABEL_76:
                    value_41 = *((uint32 *)a6a + 128);
                    value_42 = 0;
                    do {
                        if (value_41 <= 254) {
                            value_43 = *((char *)&buffer_2[1] + value_42);
                            value_44 = value_41++;
                            *((uint32 *)a6a + 128) = value_41;
                            a6a[value_44] = value_43;
                        }
                        ++value_42;
                    } while (value_11 != value_42);
                    return value_1;
                }
                value_39 = *((uint32 *)a6a + 128);
                pointer_10 = pointer_2 + 1;
                do {
                    if (value_39 <= 254) {
                        value_40 = value_39++;
                        *((uint32 *)a6a + 128) = value_39;
                        a6a[value_40] = value_38;
                    }
                    value_38 = *pointer_10++;
                } while (value_38);
            }
            if (!value_37)
                return value_1;
            goto LABEL_76;
        }
        value_29 = *((uint32 *)a6a + 128);
        value_30 = (uint32)value_23;
        value_45 = value_27;
        buffer_2[0] = pointer_11 + 1;
        value_31 = 0;
        while (1) {
            if (value_27 && value_31) {
                value_32 = value_30 - value_31;
                if (value_27 == (uint32)value_30 - (uint32)value_31) {
                    if (pointer_8)
                        goto LABEL_60;
                } else if (value_28 && value_32 > value_45 && pointer_8 && !((int)(value_32 - value_27) % value_28)) {
                LABEL_60:
                    value_33 = *pointer_8;
                    if (*pointer_8) {
                        pointer_9 = (int16 *)buffer_2[0];
                        value_34 = value_29;
                        do {
                            if (value_34 <= 254) {
                                value_29 = value_34 + 1;
                                *((uint32 *)a6a + 128) = value_34 + 1;
                                a6a[value_34++] = value_33;
                            }
                            value_33 = *pointer_9++;
                        } while (value_33);
                    }
                }
            }
            if (value_29 <= 254) {
                value_35 = (char)pointer_7[value_31];
                value_36 = value_29++;
                *((uint32 *)a6a + 128) = value_29;
                a6a[value_36] = value_35;
            }
            if (++value_31 == value_30)
                goto LABEL_68;
        }
    }
    return value_1;
}

// Terminates a formatted string and copies it to the caller's buffer if it fits.
int64 copy_formatted_result(int64 arg_1, int64 arg_2, int arg_3) {
    int64 value_1;
    uint32 value_2;
    uint16 buffer_1[272];

    memcpy_import();
    value_1 = AT(int, arg_1, 512);
    buffer_1[value_1] = 0;
    value_2 = value_1 + 1;
    if (arg_3) {
        if (arg_2 && (int)value_1 < arg_3) {
            memcpy_import();
        } else {
            *(uint32 *)(get_current_thread_block() + 7820) = 122;
            return 0;
        }
    }
    return value_2;
}

extern _UNKNOWN inside_bf618;

// Passes its arguments on to the number formatter. Careful: it goes on inside of another function, and this C
// does not show what it hands over; the ELF uses the exact code.
void format_number_thunk(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6) {
    continue_at(inside_bf618);
}

// Formats a number string as currency with symbol placement.
int64 format_currency_for_locale(int64 arg_1, int64 arg_2, int64 arg_3, uint32 *pointer_1, int64 arg_4, int arg_5) {
    int64 value_1, value_5, value_7, value_9, savedregs;
    int16 value_2, value_6, value_8, value_11;
    int value_3, value_4, value_10, value_13;
    char value_12, value_14;
    uint32 *pointer_2;
    char **pointer_3;
    char *text_1;
    int16 *pointer_4;
    int16 *pointer_5;
    int16 *pointer_6;
    uint16 buffer_1[256];

    savedregs = (int64)&savedregs;
    if (!arg_3 || arg_5 < 0)
        goto LABEL_10;
    pointer_2 = &windows_text_data_1f2a98;
    if (pointer_1)
        pointer_2 = pointer_1;
    value_13 = 0;
    if (pointer_2[9] > 3u || pointer_2[8] > 0xFu ||
        !(uint8)parse_and_group_number((uint16 *)arg_3, *pointer_2, pointer_2[1], pointer_2[2], *((int16 **)pointer_2 + 2),
                                       *((int16 **)pointer_2 + 3))) {
    LABEL_10:
        *(uint32 *)(get_current_thread_block() + 7820) = 87;
        return 0;
    }
    *(&value_11 + value_13) = 0;
    if (value_14) {
        value_1 = (uint32)pointer_2[8];
        pointer_3 = windows_text_pointer_1f2af0;
    } else {
        value_1 = (uint32)pointer_2[9];
        pointer_3 = windows_text_pointer_1f2ad0;
    }
    text_1 = pointer_3[value_1];
    value_2 = value_11;
    value_3 = 0;
    while (1) {
        value_4 = (uint8)*text_1;
        if (value_4 != 36)
            break;
        pointer_5 = (int16 *)*((uint64 *)pointer_2 + 5);
        if (pointer_5) {
            value_8 = *pointer_5;
            if (*pointer_5) {
                pointer_6 = pointer_5 + 1;
                do {
                    if (value_3 <= 254) {
                        value_9 = value_3++;
                        buffer_1[value_9] = value_8;
                    }
                    value_8 = *pointer_6++;
                } while (value_8);
            }
        }
    LABEL_30:
        ++text_1;
    }
    if (value_4 == 110) {
        if (value_2) {
            pointer_4 = (int16 *)&value_12;
            value_6 = value_2;
            do {
                if (value_3 <= 254) {
                    value_7 = value_3++;
                    buffer_1[value_7] = value_6;
                }
                value_6 = *pointer_4++;
            } while (value_6);
        }
        goto LABEL_30;
    }
    if (*text_1) {
        if (value_3 <= 254) {
            value_5 = value_3++;
            buffer_1[value_5] = (char)value_4;
        }
        goto LABEL_30;
    }
    value_10 = value_3;
    return copy_formatted_result(buffer_1, arg_4, arg_5);
}

extern _UNKNOWN inside_bfc03;

// Passes its arguments on to the currency formatter. Careful: it goes on inside of another function, and this C
// does not show what it hands over; the ELF uses the exact code.
void format_currency_thunk(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6) {
    continue_at(inside_bfc03);
}

// Handles NormalizeString for the four normal forms with limited support.
int64 normalize_string(int64 arg_1, uint16 *pointer_1, int arg_2, int64 arg_3, int arg_4) {
    int64 value_1, value_3;
    uint16 value_2;
    uint64 value_4;

    if (arg_2 < -1 || !pointer_1 || (((uint32)arg_1 - 1) & 0xFFFFFFFA) != 0 || arg_4 < 0) {
        *(uint32 *)(get_current_thread_block() + 7820) = 87;
    } else {
        LOW32(value_1) = arg_2;
        if (arg_2 < 0) {
            value_1 = 0;
            while (pointer_1[value_1++] != 0)
                ;
        }
        if ((int)value_1 <= 0)
            goto LABEL_20;
        value_2 = 767;
        if ((uint32)arg_1 != 1)
            value_2 = (((uint32)arg_1 == 2) << 6) + 127;
        if (value_2 < *pointer_1)
            goto LABEL_16;
        value_3 = 1;
        do {
            value_4 = value_3;
            if ((uint32)value_1 == value_3)
                break;
            ++value_3;
        } while (value_2 >= pointer_1[value_4]);
        if (value_4 >= (uint32)value_1) {
        LABEL_20:
            *(uint32 *)(get_current_thread_block() + 7820) = 0;
            if (!arg_4)
                return (uint32)value_1;
            if (arg_3 && (int)value_1 <= arg_4) {
                memcpy_import();
                return (uint32)value_1;
            }
            *(uint32 *)(get_current_thread_block() + 7820) = 122;
        } else {
        LABEL_16:
            *(uint32 *)(get_current_thread_block() + 7820) = 50;
        }
    }
    LOW32(value_1) = 0;
    return (uint32)value_1;
}

// Tells whether a wide string is already normalized, for simple characters only.
int64 is_normalized_string(uint64 arg_1, uint16 *pointer_1, int64 arg_2) {
    uint32 value_1;
    int value_2;
    uint16 value_3;
    uint64 value_4, value_6;
    int64 value_5;

    value_1 = 0;
    value_2 = 87;
    if ((int)arg_2 >= -1 && pointer_1 && (((uint32)arg_1 - 1) & 0xFFFFFFFA) == 0) {
        if ((int)arg_2 < 0) {
            arg_2 = 0;
            while (pointer_1[arg_2++] != 0)
                ;
        }
        value_1 = 1;
        value_2 = 0;
        if ((int)arg_2 > 0) {
            value_3 = 767;
            if ((uint32)arg_1 != 1)
                value_3 = (((uint32)arg_1 == 2) << 6) + 127;
            if (value_3 < *pointer_1)
                goto LABEL_15;
            value_4 = (uint32)arg_2;
            value_5 = 1;
            do {
                value_6 = value_5;
                if (value_4 == value_5)
                    break;
                ++value_5;
            } while (value_3 >= pointer_1[value_6]);
            if (value_6 < value_4) {
            LABEL_15:
                value_1 = 0;
                value_2 = 50;
            }
        }
    }
    *(uint32 *)(get_current_thread_block() + 7820) = value_2;
    return value_1;
}

// Probably: FoldStringW, maps the characters of a wide string by the given flags.
int64 fold_string(const char *text_1, int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int value_1;
    int64 result, value_2;
    uint32 value_3, value_4;
    int16 value_5;

    value_1 = 87;
    if (!arg_1)
        goto LABEL_26;
    result = (uint32)arg_2;
    if (!(uint32)arg_2)
        goto LABEL_26;
    if ((int)arg_4 < 0)
        goto LABEL_26;
    value_1 = 1004;
    if (!(uint32)text_1 || ((uint32)text_1 & 0xFFFFFF6F) != 0)
        goto LABEL_26;
    if ((int)arg_2 < 0) {
        result = 0;
        while (*(uint16 *)(arg_1 + 2 * result++) != 0)
            ;
    }
    if ((uint32)arg_4) {
        value_1 = 122;
        if (arg_3 && (int)result <= (int)arg_4) {
            if ((int)result > 0) {
                value_2 = 0;
                do {
                    value_3 = *(uint16 *)(arg_1 + 2 * value_2);
                    value_4 = value_3 - 65248;
                    if (value_3 >= 0xFF5F)
                        value_4 = *(uint16 *)(arg_1 + 2 * value_2);
                    if (value_3 < 0xFF01)
                        value_4 = *(uint16 *)(arg_1 + 2 * value_2);
                    if (((uint8)text_1 & 0x10) == 0)
                        value_4 = *(uint16 *)(arg_1 + 2 * value_2);
                    value_5 = value_4 - 128;
                    if ((value_4 & 0xFFFFFFFE) != 0xB2)
                        value_5 = value_4;
                    if ((uint32)text_1 <= 0x7F)
                        value_5 = value_4;
                    *(uint16 *)(arg_3 + 2 * value_2++) = value_5;
                } while ((uint32)result != value_2);
            }
            return result;
        }
    LABEL_26:
        *(uint32 *)(get_current_thread_block() + 7820) = value_1;
        return 0;
    }
    return result;
}

// Probably: copies a wide string to a buffer, checking length and reporting errors.
int64 copy_wide_string_checked(int64 arg_1, int64 arg_2, uint32 arg_3, int64 arg_4, int arg_5) {
    int64 value_1, value_2, savedregs;

    savedregs = (int64)&savedregs;
    if (!arg_2 || (LOW32(value_1) = arg_3) == 0 || arg_5 < 0) {
        *(uint32 *)(get_current_thread_block() + 7820) = 87;
        goto LABEL_18;
    }
    if ((arg_3 & 0x80000000) == 0)
        goto LABEL_8;
    value_1 = 0;
    while (*(uint16 *)(arg_2 + 2 * value_1++) != 0)
        ;
    if ((int)value_1 - 1 >= 0) {
    LABEL_8:
        value_2 = 0;
        while (*(uint16 *)(arg_2 + 2 * value_2) < 0x80u) {
            if ((uint32)value_1 == ++value_2)
                goto LABEL_11;
        }
        *(uint32 *)(get_current_thread_block() + 7820) = 123;
        goto LABEL_18;
    }
LABEL_11:
    if (arg_5) {
        if (arg_4 && (int)value_1 <= arg_5) {
            memcpy_import();
            return (uint32)value_1;
        }
        *(uint32 *)(get_current_thread_block() + 7820) = 122;
    LABEL_18:
        LOW32(value_1) = 0;
    }
    return (uint32)value_1;
}

extern _UNKNOWN inside_c0024;

// Probably: passes its arguments on to the checked wide string copy. Careful: it goes on inside of another
// function, and this C does not show what it hands over; the ELF uses the exact code.
void copy_wide_string_thunk(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5) {
    continue_at(inside_c0024);
}

// Looks up the fixed text for a geographic information type.
char *get_geo_info_text(int arg_1) {
    uint32 value_1;

    value_1 = arg_1 - 1;
    if (value_1 > 0xD)
        return 0;
    else
        return windows_text_pointer_1f2b70[value_1];
}

// Widens an ASCII string into the caller's buffer, or returns the size needed.
int64 copy_ascii_to_wide_output(char *geo_info_text, int64 arg_1, int arg_2) {
    char value_1;
    int64 value_2;
    int value_3;
    uint32 value_4;
    uint16 buffer_1[104];

    value_1 = *geo_info_text;
    if (*geo_info_text) {
        value_2 = 0;
        do {
            buffer_1[value_2] = value_1;
            value_1 = geo_info_text[++value_2];
        } while (value_1);
        value_3 = value_2;
    } else {
        value_3 = 0;
        value_2 = 0;
    }
    buffer_1[value_2] = 0;
    value_4 = value_3 + 1;
    if (arg_2) {
        if (arg_1 && value_3 < arg_2) {
            memcpy_import();
        } else {
            *(uint32 *)(get_current_thread_block() + 7820) = 122;
            return 0;
        }
    }
    return value_4;
}

// Returns geographic information when the region name is US.
int64 get_geo_info_by_name(uint64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int value_1;
    char *geo_info_text;

    if (arg_1) {
        if ((*(uint16 *)arg_1 & 0xFFDF) == 0x55 && (AT(uint16, arg_1, 2) & 0xFFDF) == 0x53 && !AT(uint16, arg_1, 4)) {
            value_1 = arg_4;
            geo_info_text = get_geo_info_text(arg_2);
            if (geo_info_text)
                return copy_ascii_to_wide_output(geo_info_text, arg_3, value_1);
        }
    }
    *(uint32 *)(get_current_thread_block() + 7820) = 87;
    return 0;
}

// Returns the geographic id of the United States.
int64 get_user_geo_id(void) {
    return 244;
}

// Returns US as the region name.
int64 get_user_default_geo_name(int64 arg_1, uint32 arg_2) {
    return copy_ascii_to_wide_output(aUs, arg_1, arg_2);
}

// Returns en-US as the locale name.
int64 get_user_default_locale_name(int64 arg_1, uint32 arg_2) {
    return copy_ascii_to_wide_output(aEnUs, arg_1, arg_2);
}

// Resolves a locale name to en-US or an empty name.
int64 resolve_locale_name(uint16 *pointer_1, int64 arg_1, int64 arg_2) {
    int16 value_1, value_2;
    char *geo_info_text;

    if (pointer_1) {
        value_1 = *pointer_1 & 0xFFDF;
        geo_info_text = (char *)&data_15b0c2;
        if (value_1 == 69 && (pointer_1[1] & 0xFFDF) == 0x4E) {
            value_2 = pointer_1[2];
            geo_info_text = aEnUs;
            if (value_2) {
                geo_info_text = (char *)&data_15b0c2;
                if (value_2 == 45)
                    geo_info_text = aEnUs;
            }
        }
    } else {
        geo_info_text = aEnUs;
    }
    return copy_ascii_to_wide_output(geo_info_text, arg_1, arg_2);
}

// Returns the US English locale id.
int64 get_default_locale_id(void) {
    return 1033;
}

extern _UNKNOWN inside_c02cb;

// Succeeds for US English or default locale ids, else fails. Careful: it goes on inside of another function, and
// this C does not show what it hands over; the ELF uses the exact code.
int64 accept_english_locale_only(int arg_1) {
    if ((arg_1 != 0) == (arg_1 == 1033 || arg_1 == 1024 || arg_1 == 2048))
        continue_at(inside_c02cb);
    return fail_with_invalid_parameter();
}

// Sets last error 87 and returns false.
int64 fail_with_invalid_parameter(void) {
    *(uint32 *)(get_current_thread_block() + 7820) = 87;
    return 0;
}

extern _UNKNOWN inside_c0a75;

// Tells whether a wide face name contains a narrow word. Careful: it goes on inside of another function, and
// this C does not show what it hands over; the ELF uses the exact code.
int64 wide_name_contains(uint16 *pointer_1) {
    int64 result;
    char *text_1;

    // Never set in the original either: leftovers of the registers.
    text_1 = 0;
    if (!pointer_1 || !*pointer_1)
        continue_at(inside_c0a75);
    LOW8(result) = search_word_in_wide_string(pointer_1, text_1);
    return result;
}

// Case-blind substring search of a narrow word in a wide string.
bool search_word_in_wide_string(int64 arg_1, char *text_1) {
    bool result, value_3;
    int64 value_1;
    char value_2;

    result = *text_1 == 0;
    do {
        if (!*text_1)
            break;
        value_1 = 0;
        value_2 = *text_1;
        while ((*(uint16 *)(arg_1 + 2 * value_1) | 0x20) == value_2) {
            value_2 = text_1[++value_1];
            if (!value_2)
                return 1;
        }
        value_3 = AT(uint16, arg_1, 2) == 0;
        arg_1 += 2;
    } while (!value_3);
    return result;
}

// Tells whether a wide family name contains a narrow word.
int64 family_name_contains(uint16 *pointer_1) {
    int64 result;
    char *text_1;

    // Never set in the original either: leftovers of the registers.
    text_1 = 0;
    if (!*pointer_1)
        return 0;
    LOW8(result) = find_word_in_family_name(pointer_1, text_1);
    return result;
}

// Case-blind substring search of a narrow word in a wide name.
bool find_word_in_family_name(int64 arg_1, char *text_1) {
    bool result, value_3;
    int64 value_1;
    char value_2;

    while (1) {
        result = 1;
        if (!*text_1)
            break;
        value_1 = 0;
        value_2 = *text_1;
        while ((*(uint16 *)(arg_1 + 2 * value_1) | 0x20) == value_2) {
            value_2 = text_1[++value_1];
            if (!value_2)
                return result;
        }
        value_3 = AT(uint16, arg_1, 2) == 0;
        arg_1 += 2;
        if (value_3)
            return *text_1 == 0;
    }
    return result;
}

// Reads one character from a wide string, joining surrogate pairs.
int64 read_next_utf16_code_point(int64 *pointer_1, int *pointer_2) {
    int64 value_1, value_2, result;
    int value_3;

    value_1 = *pointer_1;
    value_2 = *pointer_2;
    *pointer_2 = value_2 + 1;
    result = *(uint16 *)(value_1 + 2 * value_2);
    if ((uint32)(result - 55296) <= 0x3FF && (int)value_2 + 1 < *((uint32 *)pointer_1 + 2)) {
        value_3 = *(uint16 *)(value_1 + 2 * value_2 + 2);
        if ((*(uint16 *)(value_1 + 2 * value_2 + 2) & 0xFC00) == 0xDC00) {
            *pointer_2 = value_2 + 2;
            return (uint32)((((uint32)result - 55296) << 10) + value_3 + 9216);
        }
    }
    return result;
}

// Table entry that forwards WideCharToMultiByte to the common trampoline.
int64 PC_CALL WideCharToMultiByte(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6, int64 arg_7, int64 arg_8) {
    return ((int64 (*)())convert_wide_to_multibyte)(arg_1, arg_2, arg_3, arg_4, arg_5, arg_6, arg_7, arg_8);
}

// Returns the length of a wide string, zero for null.
int64 wide_string_length(int64 arg_1) {
    if (arg_1)
        return count_wide_characters((uint16 *)arg_1);
    else
        return 0;
}

// Counts characters of a wide string.
int64 count_wide_characters(uint16 *pointer_1) {
    int64 result;

    LOW32(result) = -1;
    do
        result = (uint32)(result + 1);
    while (*pointer_1++ != 0);
    return result;
}

// Compares two wide strings, optionally ignoring case, returning 1, 2 or 3.
int64 compare_string_ordinal(uint16 *pointer_1, int arg_1, uint16 *pointer_2, int arg_2, int arg_3) {
    bool value_1, value_8, value_11;
    int value_2, value_10;
    uint16 value_3, value_4;
    int64 value_5, result;
    int16 value_6, value_7;
    uint32 value_9, value_12, value_13;
    uint16 *pointer_3;
    uint16 *pointer_4;

    if (arg_1 < 0) {
        if (pointer_1) {
            arg_1 = -1;
            pointer_3 = pointer_1;
            do {
                ++arg_1;
                value_1 = *pointer_3++ == 0;
            } while (!value_1);
        } else {
            arg_1 = 0;
        }
    }
    if (arg_2 < 0) {
        if (pointer_2) {
            arg_2 = -1;
            pointer_4 = pointer_2;
            do {
                ++arg_2;
                value_1 = *pointer_4++ == 0;
            } while (!value_1);
        } else {
            arg_2 = 0;
        }
    }
    value_2 = arg_2;
    if (arg_1 < arg_2)
        value_2 = arg_1;
    if (value_2 <= 0) {
        value_1 = arg_1 == arg_2;
        value_9 = 2 * (arg_1 >= arg_2) + 1;
        result = 2;
        if (!value_1)
            return value_9;
    } else {
        value_3 = *pointer_1 - 32;
        if ((uint16)(*pointer_1 - 97) >= 0x1Au)
            value_3 = *pointer_1;
        value_4 = *pointer_2 - 32;
        if ((uint16)(*pointer_2 - 97) >= 0x1Au)
            value_4 = *pointer_2;
        if (!arg_3) {
            value_3 = *pointer_1;
            value_4 = *pointer_2;
        }
        if (value_3 == value_4) {
            value_5 = 1;
            while (value_2 != value_5) {
                value_6 = pointer_1[value_5];
                value_3 = value_6 - 32;
                if ((uint16)(value_6 - 97) >= 0x1Au)
                    value_3 = pointer_1[value_5];
                value_7 = pointer_2[value_5];
                value_4 = value_7 - 32;
                if ((uint16)(value_7 - 97) >= 0x1Au)
                    value_4 = pointer_2[value_5];
                if (!arg_3) {
                    value_3 = pointer_1[value_5];
                    value_4 = pointer_2[value_5];
                }
                ++value_5;
                if (value_3 != value_4) {
                    value_8 = value_5 - 1 >= (uint64)(uint32)value_2;
                    goto LABEL_37;
                }
            }
            value_1 = arg_1 == arg_2;
            value_13 = 2 * (arg_1 >= arg_2) + 1;
            result = 2;
            if (!value_1)
                return value_13;
        } else {
            value_8 = 0;
        LABEL_37:
            value_10 = 0;
            value_11 = value_3 >= value_4;
            value_1 = arg_1 == arg_2;
            value_12 = 2 * (arg_1 >= arg_2) + 1;
            result = 2;
            if (!value_1)
                result = value_12;
            if (!value_8) {
                LOW8(value_10) = value_11;
                return (uint32)(2 * value_10 + 1);
            }
        }
    }
    return result;
}

// WideCharToMultiByte with parameter and buffer checks.
int64 convert_wide_to_multibyte(int64 arg_1, int64 arg_2, int64 malloc_2, int arg_3, int64 arg_4, int64 arg_5) {
    int value_1;
    int64 result;
    uint32 *a6a;

    if (a6a)
        *a6a = 0;
    value_1 = 87;
    if (malloc_2 && arg_3) {
        result = convert_utf16_if_no_length(arg_1, arg_2, malloc_2, arg_3);
        if ((uint32)result)
            return result;
        value_1 = 122;
    }
    *(uint32 *)(get_current_thread_block() + 7820) = value_1;
    return 0;
}

// MultiByteToWideChar with parameter and buffer checks.
int64 convert_multibyte_to_wide(int64 arg_1, int64 arg_2, int64 arg_3, int utf8_to_utf16, int64 malloc_2, int64 utf8_to_utf16_2) {
    int value_1;
    int64 result;

    value_1 = 87;
    if (arg_3 && utf8_to_utf16) {
        result = convert_utf8_to_utf16(arg_1, arg_2, arg_3, utf8_to_utf16, malloc_2, utf8_to_utf16_2);
        if ((uint32)result)
            return result;
        value_1 = 122;
    }
    *(uint32 *)(get_current_thread_block() + 7820) = value_1;
    return 0;
}

// Returns the table of exported compare, date and time functions.
char ***get_time_locale_export_table(void) {
    return &windows_text_pointer_1f36d0;
}

// Table entry that forwards CompareStringEx to the common trampoline.
int64 PC_CALL CompareStringEx(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6, int64 arg_7, int64 arg_8) {
    return ((int64 (*)())compare_locale_strings_thunk)(arg_1, arg_2, arg_3, arg_4, arg_5, arg_6, arg_7, arg_8);
}

// Table entry that forwards GetDateFormatEx to the common trampoline.
int64 PC_CALL GetDateFormatEx(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6, int64 arg_7, int64 arg_8) {
    return ((int64 (*)())get_date_format)(arg_1, arg_2, arg_3, arg_4, arg_5, arg_6, arg_7, arg_8);
}

// Compares two wide strings with compare flags, returning 1, 2 or 3.
int64 compare_locale_strings(int64 arg_1, uint32 arg_2, uint16 *pointer_1, uint32 arg_3, uint16 *pointer_2, int arg_4) {
    char value_1, value_13;
    int value_2, value_12;
    bool value_3;
    int value_4;
    int64 value_5, value_6, result, savedregs;
    uint32 value_7, value_8, value_9, value_10, value_11;
    uint16 *pointer_3;
    uint16 *pointer_4;

    value_1 = arg_2;
    value_2 = arg_4;
    savedregs = (int64)&savedregs;
    if (pointer_1 && pointer_2) {
        if ((arg_3 & 0x80000000) != 0) {
            arg_3 = -1;
            pointer_3 = pointer_1;
            do {
                ++arg_3;
                value_3 = *pointer_3++ == 0;
            } while (!value_3);
        }
        if (arg_4 < 0) {
            value_2 = -1;
            pointer_4 = pointer_2;
            do {
                ++value_2;
                value_3 = *pointer_4++ == 0;
            } while (!value_3);
        }
        value_13 = value_1;
        value_4 = value_2;
        if ((int)arg_3 < value_2)
            value_4 = arg_3;
        if (value_4 <= 0) {
            value_7 = 0;
        LABEL_30:
            if (arg_3 == value_2) {
                result = 2;
                if ((value_13 & 0x11) == 0)
                    result = value_7;
                if (!value_7)
                    return 2;
            } else {
                return 2 * (uint32)((int)arg_3 >= value_2) + 1;
            }
        } else {
            value_5 = (uint32)value_4;
            value_6 = 0;
            value_7 = 0;
            while (1) {
                value_8 = (uint16)pointer_1[value_6];
                if (value_8 - 65 < 0x1A ||
                    (value_9 = (uint16)pointer_1[value_6], value_8 != 215) && (value_9 = (uint16)pointer_1[value_6], value_8 - 192 <= 0x1E))
                    value_9 = value_8 + 32;
                value_10 = (uint16)pointer_2[value_6];
                if (value_10 - 65 < 0x1A || (value_11 = (uint16)pointer_2[value_6], value_10 != 215) &&
                                                (value_11 = (uint16)pointer_2[value_6], value_10 - 192 <= 0x1E))
                    value_11 = value_10 + 32;
                if (value_9 != value_11)
                    break;
                value_12 = 2 * ((uint16)value_8 <= (uint16)value_10) + 1;
                if (value_7)
                    value_12 = value_7;
                if ((uint16)value_8 != (uint16)value_10)
                    value_7 = value_12;
                if (value_5 == ++value_6)
                    goto LABEL_30;
            }
            if (value_8 - 65 < 0x1A || value_8 != 215 && value_8 - 192 <= 0x1E)
                value_8 += 32;
            if (value_10 - 65 < 0x1A || value_10 != 215 && value_10 - 192 <= 0x1E)
                value_10 += 32;
            return 2 * (uint32)(value_8 >= value_10) + 1;
        }
    } else {
        *(uint32 *)(get_current_thread_block() + 7820) = 87;
        return 0;
    }
    return result;
}

// Passes its arguments on to the string comparison. Careful: it goes on inside of another function, and this C
// does not show what it hands over; the ELF uses the exact code.
void compare_locale_strings_thunk(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6) {
    continue_at(inside_ccdab);
}

// lstrcmpiW: handles null pointers and compares.
int64 compare_strings_ignore_case(int64 arg_1, int64 arg_2) {
    int64 value_1;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    if (arg_1 && arg_2)
        return compare_nonnull_strings_ignore_case(arg_1, arg_1, value_1, arg_2);
    else
        return (arg_2 == 0) + (uint32)(arg_1 != 0) - 1;
}

// Compares two strings without case and returns -1, 0 or 1.
int64 compare_nonnull_strings_ignore_case(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    return (uint32)((int64 (*)(int64, int64, int64, int64, int64))inside_ccdab)(1, arg_2, 0xFFFFFFFFLL, arg_4, 0xFFFFFFFFLL) - 2;
}

// Returns locale information as text or number.
int64 get_locale_info_wide(int64 arg_1, uint32 arg_2, int *pointer_1, uint32 arg_3) {
    uint32 value_1;
    int64 result, value_3, savedregs;
    int value_2, value_4;
    char *locale_info_text;
    char *locale_info_text_2;
    uint8 *pointer_2;

    savedregs = (int64)&savedregs;
    value_1 = arg_2;
    locale_info_text = lookup_locale_info_text(arg_2);
    if (!locale_info_text) {
        *(uint32 *)(get_current_thread_block() + 7820) = 1004;
        return 0;
    }
    locale_info_text_2 = locale_info_text;
    if ((value_1 & 0x20000000) == 0)
        return copy_ascii_as_wide(locale_info_text, pointer_1, arg_3);
    result = 2;
    if (arg_3) {
        if ((int)arg_3 <= 1) {
            *(uint32 *)(get_current_thread_block() + 7820) = 122;
            return 0;
        }
        value_2 = 10;
        if ((uint16)value_1 == 1)
            value_2 = 16;
        LOW8(value_3) = *locale_info_text_2;
        value_4 = 0;
        if ((uint8)(*locale_info_text_2 - 48) <= 9u) {
            pointer_2 = (uint8 *)(locale_info_text_2 + 1);
            value_4 = 0;
            do {
                value_4 = (uint8)(value_3 - 48) + value_2 * value_4;
                value_3 = *pointer_2++;
            } while ((uint8)(value_3 - 48) < 0xAu);
        }
        *pointer_1 = value_4;
    }
    return result;
}

extern _UNKNOWN arg_4;
extern _UNKNOWN arg_3;
extern _UNKNOWN arg_2;

// Returns the fixed US English text for a locale information type.
char *lookup_locale_info_text(uint16 arg_1) {
    char *result;

    if (arg_1 > 0x50u) {
        if (arg_1 > 0x5Bu) {
            switch (arg_1) {
            case 0x1001u:
            LABEL_10:
                result = aEnglish;
                break;
            case 0x1002u:
            LABEL_16:
                result = aUnitedStates;
                break;
            case 0x1003u:
                result = aHMmSsTt;
                break;
            case 0x1004u:
            LABEL_17:
                result = a65001_0;
                break;
            default:
                if (arg_1 == 92) {
                    result = aEnUs;
                } else {
                    if (arg_1 != 114)
                        return 0;
                LABEL_20:
                    result = aEnglishUnitedS_0;
                }
                break;
            }
        } else {
            switch (arg_1) {
            case 'Q':
                return text_165f38;
            case 'Y':
                return aEn_0;
            case 'Z':
                return aUs;
            default:
                return 0;
            }
        }
    } else {
        switch (arg_1) {
        case 1u:
            result = arg_4;
            break;
        case 2u:
            goto LABEL_20;
        case 3u:
            result = aEnu;
            break;
        case 4u:
            goto LABEL_10;
        case 5u:
        case 7u:
        case 8u:
        case 9u:
        case 0xAu:
        case 0xDu:
        case 0x12u:
        case 0x13u:
        case 0x15u:
        case 0x1Au:
        case 0x1Bu:
        case 0x1Cu:
        case 0x21u:
        case 0x22u:
        case 0x23u:
        case 0x24u:
        case 0x25u:
        case 0x26u:
        case 0x27u:
            return 0;
        case 6u:
            goto LABEL_16;
        case 0xBu:
            goto LABEL_17;
        case 0xCu:
        case 0xFu:
        case 0x17u:
            result = text_15d5d4;
            break;
        case 0xEu:
        case 0x16u:
            result = text_15b13b;
            break;
        case 0x10u:
        case 0x18u:
            result = arg_3;
            break;
        case 0x11u:
        case 0x19u:
            result = arg_2;
            break;
        case 0x14u:
            result = text_15f2bf;
            break;
        case 0x1Du:
            result = text_15a785;
            break;
        case 0x1Eu:
            result = windows_text_text_16142c;
            break;
        case 0x1Fu:
            result = aMDYyyy;
            break;
        case 0x20u:
            result = aDdddMmmmDYyyy;
            break;
        case 0x28u:
            result = aAm;
            break;
        case 0x29u:
            result = aPm;
            break;
        default:
            if (arg_1 != 80)
                return 0;
            result = (char *)&data_15b0c2;
            break;
        }
    }
    return result;
}

// Copies a narrow string to a wide buffer with size check.
int64 copy_ascii_as_wide(int64 arg_1, int64 arg_2, int arg_3) {
    int strlen_2;
    int64 result, value_1;

    strlen_2 = strlen();
    result = (uint32)(strlen_2 + 1);
    if (arg_3) {
        if (strlen_2 >= arg_3) {
            *(uint32 *)(get_current_thread_block() + 7820) = 122;
            return 0;
        } else if (strlen_2 >= 0) {
            value_1 = 0;
            do {
                *(uint16 *)(arg_2 + 2 * value_1) = AT(char, arg_1, value_1);
                ++value_1;
            } while ((uint32)result != value_1);
        }
    }
    return result;
}

extern _UNKNOWN inside_ccfa8;

// Passes its arguments on to the locale information routine. Careful: it goes on inside of another function, and
// this C does not show what it hands over; the ELF uses the exact code.
void get_locale_info_thunk(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    continue_at(inside_ccfa8);
}

// Returns locale information as narrow text.
int64 get_locale_info_ansi(int64 arg_1, uint32 arg_2, int64 arg_3, int arg_4) {
    int strlen_2;
    uint32 value_1;

    if (!lookup_locale_info_text(arg_2)) {
        *(uint32 *)(get_current_thread_block() + 7820) = 1004;
        return 0;
    }
    strlen_2 = strlen();
    if (arg_4 && strlen_2 >= arg_4) {
        *(uint32 *)(get_current_thread_block() + 7820) = 122;
        return 0;
    }
    value_1 = strlen_2 + 1;
    if (arg_4)
        memcpy_import();
    return value_1;
}

// Copies en-US into the caller's buffer.
int64 copy_default_locale_name(int64 arg_1, int64 arg_2) {
    return copy_ascii_as_wide(aEnUs, arg_1, arg_2);
}

// Returns en-US for any locale id.
int64 convert_lcid_to_locale_name(int64 arg_1, int64 arg_2, int64 arg_3) {
    return copy_ascii_as_wide(aEnUs, arg_2, arg_3);
}

// Returns 1033 for an English name, else invalid parameter.
int64 convert_locale_name_to_lcid(int64 arg_1) {
    char is_english_locale_name_2;
    int64 result;

    is_english_locale_name_2 = is_english_locale_name((uint16 *)arg_1);
    result = 1033;
    if (!is_english_locale_name_2) {
        *(uint32 *)(get_current_thread_block() + 7820) = 87;
        return 0;
    }
    return result;
}

extern _UNKNOWN inside_cd32c;

// Accepts an empty name or en-US. Careful: it goes on inside of another function, and this C does not show what
// it hands over; the ELF uses the exact code.
int64 is_english_locale_name(uint16 *pointer_1) {
    int64 result;

    if (!pointer_1 || !*pointer_1)
        continue_at(inside_cd32c);
    LOW8(result) = compare_with_en_us(pointer_1, pointer_1);
    return result;
}

// Compares a name with en-US ignoring case.
bool compare_with_en_us(int64 arg_1, int64 arg_2) {
    return (uint32)((int64 (*)(int64, int64, int64, int16 *, int64))inside_ccdab)(1, arg_2, 0xFFFFFFFFLL, aEnUs_0, 0xFFFFFFFFLL) == 2;
}

// Tells whether a locale name is accepted.
int64 is_valid_locale_name(int64 arg_1) {
    return (uint8)is_english_locale_name((uint16 *)arg_1);
}

// Returns 1033.
int64 get_thread_locale_id(void) {
    return 1033;
}

// Calls the callback once with the US locale id text.
int64 enum_system_locales(void (*pointer_1)(uint64, int64, int64, char *), int64 arg_1, int64 arg_2) {
    if (pointer_1) {
        pointer_1(pointer_1, arg_1, arg_2, a0_1);
        return 1;
    } else {
        *(uint32 *)(get_current_thread_block() + 7820) = 87;
        return 0;
    }
}

// Calls the callback once with en-US.
int64 enum_system_locales_ex(void (*pointer_1)(uint64, int64, uint64, int16 *, int64), int64 arg_1, int64 arg_2) {
    if (pointer_1) {
        pointer_1(pointer_1, arg_1, 0, aEnUs_0, arg_2);
        return 1;
    } else {
        *(uint32 *)(get_current_thread_block() + 7820) = 87;
        return 0;
    }
}

// Formats a date or time by a picture string. Careful: this C does not know where the original gets rdx from;
// the ELF uses the exact code.
int64 format_date_or_time(int64 arg_1, char arg_2, uint64 *pointer_1, int64 malloc_2, int64 arg_3, uint32 arg_4) {
    uint64 local_time_value, value_1, value_18;
    uint32 value_2, value_20, value_22, value_24;
    uint8 value_3, value_14;
    int value_4, value_7, text_length_import, value_21, value_23;
    uint16 value_5;
    Vec128 si128, vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_12,
        vector_13;
    Vec128 vector_14, vector_15, vector_16, vector_17, vector_18, vector_19, vector_20, vector_21, vector_22, vector_23, vector_24,
        vector_25, vector_26, vector_27;
    Vec128 vector_28, vector_29, vector_30, vector_31, vector_32, vector_33, vector_34, vector_35, vector_36, vector_37, vector_38,
        vector_39, vector_40, vector_41;
    Vec128 vector_42, vector_43, vector_44, vector_45, vector_46, vector_47, vector_48, vector_49, vector_50, vector_51, vector_52,
        vector_53, vector_54, vector_55;
    Vec128 vector_56, vector_57, vector_58, vector_59, vector_60, vector_61, vector_62, vector_63, vector_64, vector_65, vector_66,
        vector_67, vector_68, vector_69;
    Vec128 vector_70, vector_71, vector_72, vector_73, vector_74, vector_75, vector_76, vector_77, vector_78, vector_79, vector_80,
        vector_81, vector_82, vector_83;
    Vec128 vector_84, vector_85, vector_86, vector_87, vector_88, vector_89;
    int64 value_6, value_8, value_9, value_10, value_11, value_12, value_13, value_15, value_16, value_17, value_19, savedregs;
    char *text_1;
    char *text_2;
    uint8 *pointer_2;
    uint8 *pointer_3;
    uint8 buffer_1[160];
    char *text_3;

    text_1 = aDdddMmmmDYyyy;
    if ((arg_2 & 2) == 0)
        text_1 = aMDYyyy;
    savedregs = (int64)&savedregs;
    value_15 = arg_3;
    if (pointer_1) {
        local_time_value = *pointer_1;
        value_1 = pointer_1[1];
    } else {
        local_time_value = get_local_time_value(0, malloc_2, text_1);
    }
    if (malloc_2) {
        value_2 = 0;
        if ((int)convert_utf16_if_no_length(65001, 0, malloc_2, -1) <= 0) {
            *(uint32 *)(get_current_thread_block() + 7820) = 1004;
            return value_2;
        }
    } else {
        copy_string_bounded_import();
    }
    value_20 = arg_4;
    value_3 = value_14;
    if (value_14) {
        value_18 = HIGH16(local_time_value);
        text_2 = aPm;
        if ((uint16)value_1 < 0xCu)
            text_2 = aAm;
        text_3 = text_2;
        value_16 = WORD2(value_1);
        value_22 = WORD1(value_1);
        value_21 = (uint16)value_1;
        value_4 = value_1 - 3 * (((uint16)value_1 / 3u) & 0xFFFFFFFC);
        value_5 = 12;
        if ((uint16)value_4)
            value_5 = value_4;
        value_23 = value_5;
        value_24 = (uint16)local_time_value % 0x64u;
        value_17 = WORD1(local_time_value);
        value_19 = (uint32)(4 * (WORD1(local_time_value) + 11 - 12 * ((357913942 * (uint64)(WORD1(local_time_value) + 11)) >> 32)));
        pointer_2 = &value_14;
        si128 = mm_load_si128((const Vec128 *)&block_16c1e0);
        value_6 = 0;
        while (1) {
            if (value_3 == 39) {
                while (1) {
                    value_7 = *++pointer_2;
                    if (!*pointer_2 || value_7 == 39 || (uint64)(value_6 + 16) > 0x9F)
                        break;
                    buffer_1[value_6++] = value_7;
                }
                pointer_2 += (uint8)value_7 == 39;
                goto LABEL_79;
            }
            value_8 = 16;
            value_9 = 0;
            do {
                value_10 = value_9;
                value_11 = value_8;
                ++value_9;
                ++value_8;
            } while (pointer_2[value_10 + 1] == value_3);
            if (value_3 > 0x6Cu) {
                if (value_3 > 0x73u) {
                    if (value_3 != 116 && value_3 != 121) {
                    LABEL_42:
                        vector_1 = mm_shuffle_epi32((Vec128)(uint64)(value_9 - 1), 68);
                        pointer_3 = &buffer_1[value_6 + 15];
                        value_12 = value_11 & 0x1FFFFFFF0LL;
                        value_13 = 0;
                        vector_2 = mm_load_si128((const Vec128 *)&block_16b670);
                        vector_3 = mm_load_si128((const Vec128 *)&block_16bd40);
                        vector_4 = mm_load_si128((const Vec128 *)&windows_text_block_16bfc0);
                        vector_5 = mm_load_si128((const Vec128 *)&windows_text_block_16c0f0);
                        vector_6 = mm_load_si128((const Vec128 *)&windows_text_block_16bd90);
                        vector_7 = mm_load_si128((const Vec128 *)&windows_text_block_16b5f0);
                        vector_8 = mm_load_si128((const Vec128 *)&windows_text_block_16bf10);
                        vector_9 = mm_load_si128((const Vec128 *)&windows_text_block_16b680);
                        do {
                            vector_10 = mm_xor_si128(vector_1, si128);
                            vector_11 = mm_xor_si128(vector_2, si128);
                            vector_12 = mm_cmpgt_epi32(vector_11, vector_10);
                            vector_13 = mm_shuffle_epi32(vector_12, 160);
                            vector_14 = mm_shuffle_epi32(mm_cmpeq_epi32(vector_11, vector_10), 245);
                            vector_15 = mm_shuffle_epi32(vector_12, 245);
                            vector_16 = mm_xor_si128(
                                mm_or_si128(mm_shufflelo_epi16(vector_15, 232),
                                            mm_and_si128(mm_shufflelo_epi16(vector_14, 232), mm_shufflelo_epi16(vector_13, 232))),
                                (Vec128)-1LL);
                            if ((mm_cvtsi128_si32(mm_packs_epi32(vector_16, vector_16)) & 1) != 0)
                                pointer_3[value_13 - 15] = value_3;
                            vector_17 = mm_or_si128(mm_and_si128(vector_14, vector_13), vector_15);
                            vector_18 = mm_xor_si128(mm_packs_epi32(vector_17, vector_17), (Vec128)-1LL);
                            vector_19 = mm_packs_epi32(vector_18, vector_18);
                            if ((mm_extract_epi8(mm_packs_epi16(vector_19, vector_19), 1) & 1) != 0)
                                pointer_3[value_13 - 14] = value_3;
                            vector_20 = mm_xor_si128(vector_3, si128);
                            vector_21 = mm_cmpgt_epi32(vector_20, vector_10);
                            vector_22 = mm_shuffle_epi32(vector_21, 160);
                            vector_23 = mm_shuffle_epi32(mm_cmpeq_epi32(vector_20, vector_10), 245);
                            vector_24 = mm_shuffle_epi32(vector_21, 245);
                            vector_25 = mm_or_si128(mm_and_si128(vector_23, vector_22), vector_24);
                            vector_26 = mm_xor_si128(mm_packs_epi32(vector_25, vector_25), (Vec128)-1LL);
                            vector_27 = mm_packs_epi32(vector_26, vector_26);
                            if ((mm_extract_epi8(mm_packs_epi16(vector_27, vector_27), 2) & 1) != 0)
                                pointer_3[value_13 - 13] = value_3;
                            vector_28 = mm_xor_si128(
                                mm_or_si128(mm_shufflehi_epi16(vector_24, 132),
                                            mm_and_si128(mm_shufflehi_epi16(vector_23, 132), mm_shufflehi_epi16(vector_22, 132))),
                                (Vec128)-1LL);
                            vector_29 = mm_packs_epi32(vector_28, vector_28);
                            if ((mm_extract_epi8(mm_packs_epi16(vector_29, vector_29), 3) & 1) != 0)
                                pointer_3[value_13 - 12] = value_3;
                            vector_30 = mm_xor_si128(vector_4, si128);
                            vector_31 = mm_cmpgt_epi32(vector_30, vector_10);
                            vector_32 = mm_shuffle_epi32(vector_31, 160);
                            vector_33 = mm_shuffle_epi32(mm_cmpeq_epi32(vector_30, vector_10), 245);
                            vector_34 = mm_shuffle_epi32(vector_31, 245);
                            vector_35 = mm_xor_si128(
                                mm_or_si128(mm_shufflelo_epi16(vector_34, 232),
                                            mm_and_si128(mm_shufflelo_epi16(vector_33, 232), mm_shufflelo_epi16(vector_32, 232))),
                                (Vec128)-1LL);
                            vector_36 = mm_packs_epi32(vector_35, vector_35);
                            if ((mm_extract_epi8(mm_packs_epi16(vector_36, vector_36), 4) & 1) != 0)
                                pointer_3[value_13 - 11] = value_3;
                            vector_37 = mm_or_si128(mm_and_si128(vector_33, vector_32), vector_34);
                            vector_38 = mm_xor_si128(mm_packs_epi32(vector_37, vector_37), (Vec128)-1LL);
                            vector_39 = mm_packs_epi32(vector_38, vector_38);
                            if ((mm_extract_epi8(mm_packs_epi16(vector_39, vector_39), 5) & 1) != 0)
                                pointer_3[value_13 - 10] = value_3;
                            vector_40 = mm_xor_si128(vector_5, si128);
                            vector_41 = mm_cmpgt_epi32(vector_40, vector_10);
                            vector_42 = mm_shuffle_epi32(vector_41, 160);
                            vector_43 = mm_shuffle_epi32(mm_cmpeq_epi32(vector_40, vector_10), 245);
                            vector_44 = mm_shuffle_epi32(vector_41, 245);
                            vector_45 = mm_or_si128(mm_and_si128(vector_43, vector_42), vector_44);
                            vector_46 = mm_xor_si128(mm_packs_epi32(vector_45, vector_45), (Vec128)-1LL);
                            vector_47 = mm_packs_epi32(vector_46, vector_46);
                            if ((mm_extract_epi8(mm_packs_epi16(vector_47, vector_47), 6) & 1) != 0)
                                pointer_3[value_13 - 9] = value_3;
                            vector_48 = mm_xor_si128(
                                mm_or_si128(mm_shufflehi_epi16(vector_44, 132),
                                            mm_and_si128(mm_shufflehi_epi16(vector_43, 132), mm_shufflehi_epi16(vector_42, 132))),
                                (Vec128)-1LL);
                            vector_49 = mm_packs_epi32(vector_48, vector_48);
                            if ((mm_extract_epi8(mm_packs_epi16(vector_49, vector_49), 7) & 1) != 0)
                                pointer_3[value_13 - 8] = value_3;
                            vector_50 = mm_xor_si128(vector_6, si128);
                            vector_51 = mm_cmpgt_epi32(vector_50, vector_10);
                            vector_52 = mm_shuffle_epi32(vector_51, 160);
                            vector_53 = mm_shuffle_epi32(mm_cmpeq_epi32(vector_50, vector_10), 245);
                            vector_54 = mm_shuffle_epi32(vector_51, 245);
                            vector_55 = mm_xor_si128(
                                mm_or_si128(mm_shufflelo_epi16(vector_54, 232),
                                            mm_and_si128(mm_shufflelo_epi16(vector_53, 232), mm_shufflelo_epi16(vector_52, 232))),
                                (Vec128)-1LL);
                            vector_56 = mm_packs_epi32(vector_55, vector_55);
                            if ((mm_extract_epi8(mm_packs_epi16(vector_56, vector_56), 8) & 1) != 0)
                                pointer_3[value_13 - 7] = value_3;
                            vector_57 = mm_or_si128(mm_and_si128(vector_53, vector_52), vector_54);
                            vector_58 = mm_xor_si128(mm_packs_epi32(vector_57, vector_57), (Vec128)-1LL);
                            vector_59 = mm_packs_epi32(vector_58, vector_58);
                            if ((mm_extract_epi8(mm_packs_epi16(vector_59, vector_59), 9) & 1) != 0)
                                pointer_3[value_13 - 6] = value_3;
                            vector_60 = mm_xor_si128(vector_7, si128);
                            vector_61 = mm_cmpgt_epi32(vector_60, vector_10);
                            vector_62 = mm_shuffle_epi32(vector_61, 160);
                            vector_63 = mm_shuffle_epi32(mm_cmpeq_epi32(vector_60, vector_10), 245);
                            vector_64 = mm_shuffle_epi32(vector_61, 245);
                            vector_65 = mm_or_si128(mm_and_si128(vector_63, vector_62), vector_64);
                            vector_66 = mm_xor_si128(mm_packs_epi32(vector_65, vector_65), (Vec128)-1LL);
                            vector_67 = mm_packs_epi32(vector_66, vector_66);
                            if ((mm_extract_epi8(mm_packs_epi16(vector_67, vector_67), 10) & 1) != 0)
                                pointer_3[value_13 - 5] = value_3;
                            vector_68 = mm_xor_si128(
                                mm_or_si128(mm_shufflehi_epi16(vector_64, 132),
                                            mm_and_si128(mm_shufflehi_epi16(vector_63, 132), mm_shufflehi_epi16(vector_62, 132))),
                                (Vec128)-1LL);
                            vector_69 = mm_packs_epi32(vector_68, vector_68);
                            if ((mm_extract_epi8(mm_packs_epi16(vector_69, vector_69), 11) & 1) != 0)
                                pointer_3[value_13 - 4] = value_3;
                            vector_70 = mm_xor_si128(vector_8, si128);
                            vector_71 = mm_cmpgt_epi32(vector_70, vector_10);
                            vector_72 = mm_shuffle_epi32(vector_71, 160);
                            vector_73 = mm_shuffle_epi32(mm_cmpeq_epi32(vector_70, vector_10), 245);
                            vector_74 = mm_shuffle_epi32(vector_71, 245);
                            vector_75 = mm_xor_si128(
                                mm_or_si128(mm_shufflelo_epi16(vector_74, 232),
                                            mm_and_si128(mm_shufflelo_epi16(vector_73, 232), mm_shufflelo_epi16(vector_72, 232))),
                                (Vec128)-1LL);
                            vector_76 = mm_packs_epi32(vector_75, vector_75);
                            if ((mm_extract_epi8(mm_packs_epi16(vector_76, vector_76), 12) & 1) != 0)
                                pointer_3[value_13 - 3] = value_3;
                            vector_77 = mm_or_si128(mm_and_si128(vector_73, vector_72), vector_74);
                            vector_78 = mm_xor_si128(mm_packs_epi32(vector_77, vector_77), (Vec128)-1LL);
                            vector_79 = mm_packs_epi32(vector_78, vector_78);
                            if ((mm_extract_epi8(mm_packs_epi16(vector_79, vector_79), 13) & 1) != 0)
                                pointer_3[value_13 - 2] = value_3;
                            vector_80 = mm_xor_si128(vector_9, si128);
                            vector_81 = mm_cmpgt_epi32(vector_80, vector_10);
                            vector_82 = mm_shuffle_epi32(vector_81, 160);
                            vector_83 = mm_shuffle_epi32(mm_cmpeq_epi32(vector_80, vector_10), 245);
                            vector_84 = mm_shuffle_epi32(vector_81, 245);
                            vector_85 = mm_xor_si128(mm_packs_epi32(vector_81, mm_or_si128(mm_and_si128(vector_83, vector_82), vector_84)),
                                                     (Vec128)-1LL);
                            vector_86 = mm_packs_epi32(vector_85, vector_85);
                            if ((mm_extract_epi8(mm_packs_epi16(vector_86, vector_86), 14) & 1) != 0)
                                pointer_3[value_13 - 1] = value_3;
                            vector_87 = mm_and_si128(mm_shufflehi_epi16(vector_83, 132), mm_shufflehi_epi16(vector_82, 132));
                            vector_88 = mm_packs_epi32(
                                vector_87, mm_xor_si128(mm_or_si128(mm_shufflehi_epi16(vector_84, 132), vector_87), (Vec128)-1LL));
                            if ((mm_extract_epi8(mm_packs_epi16(vector_88, vector_88), 15) & 1) != 0)
                                pointer_3[value_13] = value_3;
                            value_13 += 16;
                            vector_89 = mm_load_si128((const Vec128 *)&block_16c0b0);
                            vector_2 = mm_add_epi64(vector_2, vector_89);
                            vector_3 = mm_add_epi64(vector_3, vector_89);
                            vector_4 = mm_add_epi64(vector_4, vector_89);
                            vector_5 = mm_add_epi64(vector_5, vector_89);
                            vector_6 = mm_add_epi64(vector_6, vector_89);
                            vector_7 = mm_add_epi64(vector_7, vector_89);
                            vector_8 = mm_add_epi64(vector_8, vector_89);
                            vector_9 = mm_add_epi64(vector_9, vector_89);
                        } while (value_12 != value_13);
                        text_length_import = value_9;
                        goto LABEL_78;
                    }
                } else if (value_3 != 109 && value_3 != 115) {
                    goto LABEL_42;
                }
            } else if (value_3 > 0x63u) {
                if (value_3 != 100 && value_3 != 104)
                    goto LABEL_42;
            } else if (value_3 != 72 && value_3 != 77) {
                goto LABEL_42;
            }
            text_length_import = measure_text_length_import();
            si128 = mm_load_si128((const Vec128 *)&block_16c1e0);
        LABEL_78:
            value_6 += text_length_import;
            pointer_2 += value_9;
        LABEL_79:
            value_3 = *pointer_2;
            if (!*pointer_2 || (uint64)(value_6 + 16) >= 0xA0)
                goto LABEL_83;
        }
    }
    value_6 = 0;
LABEL_83:
    buffer_1[value_6] = 0;
    return (uint32)copy_ascii_as_wide(buffer_1, value_15, value_20);
}

extern _UNKNOWN inside_cdcae;

// Forwards to the formatter with the default time picture. Careful: it goes on inside of another function, and
// this C does not show what it hands over; the ELF uses the exact code.
void get_time_format_ex(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6) {
    continue_at(inside_cdcae);
}

extern _UNKNOWN inside_cdcae;

// Forwards to the formatter with the default date picture. Careful: it goes on inside of another function, and
// this C does not show what it hands over; the ELF uses the exact code.
void get_date_format(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6) {
    continue_at(inside_cdcae);
}

extern _UNKNOWN inside_cdcae;

// Forwards to the formatter with the default time picture. Careful: it goes on inside of another function, and
// this C does not show what it hands over; the ELF uses the exact code.
void get_time_format(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6) {
    continue_at(inside_cdcae);
}

// Returns the table of exported message formatting functions.
char ***get_format_message_export_table(void) {
    return &windows_text_pointer_1f39b0;
}

// Table entry that forwards FormatMessageA to the common trampoline.
int64 PC_CALL FormatMessageA(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6, int64 arg_7, int64 arg_8) {
    return ((int64 (*)())format_message_narrow)(arg_1, arg_2, arg_3, arg_4, arg_5, arg_6, arg_7, arg_8);
}

// Table entry that forwards FormatMessageW to the common trampoline.
int64 PC_CALL FormatMessageW(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6, int64 arg_7, int64 arg_8) {
    return ((int64 (*)())format_message_wide)(arg_1, arg_2, arg_3, arg_4, arg_5, arg_6, arg_7, arg_8);
}

// FormatMessageA: finds the message text for a code and fills in the inserts.
int64 format_message_narrow(const char *text_1, uint16 *pointer_1, int64 arg_1, int64 arg_2, int64 *pointer_2, int64 arg_3) {
    uint32 value_1, value_5, value_12;
    int value_2;
    int64 value_3, environment_value, value_4, value_7, value_8, value_9, value_10, value_11;
    uint64 strlen_2;
    int128 wide_1, wide_2;
    int64 (*value_6)(char *, uint16 *, int64, uint64);
    uint16 malloc_2[104];
    uint8 *pointer_3;
    int64 *pointer_4;
    int64 *a5a;

    if (((uint16)text_1 & 0x1400) != 0 && pointer_2) {
        value_1 = arg_3;
        if (((uint16)text_1 & 0x400) == 0) {
            value_2 = (uint16)arg_1;
            if ((arg_1 & 0xFFFF0000) != 0x80070000)
                value_2 = arg_1;
            value_3 = 8;
            while (*(uint32 *)((char *)&windows_text_data_1f39e0 + value_3 - 8) != value_2) {
                value_3 += 16;
                if (value_3 == 1352)
                    goto LABEL_16;
            }
            environment_value = *(uint64 *)((char *)&windows_text_data_1f39e0 + value_3);
            if (environment_value) {
                strlen_2 = strlen();
                pointer_1 = malloc_2;
                *(uint16 *)((char *)malloc_2 + copy_utf8_text_bounded(environment_value, strlen_2, malloc_2, 0xBEu)) = 10;
                goto LABEL_13;
            }
        LABEL_16:
            *(uint32 *)(get_current_thread_block() + 7820) = 317;
            return 0;
        }
    LABEL_13:
        value_4 = (int64)a5a;
        pointer_4 = pointer_2;
        value_12 = value_1;
        if (a5a) {
            if (((uint16)text_1 & 0x2000) == 0)
                value_4 = *a5a;
        } else {
            value_4 = 0;
        }
        wide_2 = 0;
        value_10 = 0;
        pointer_3 = (uint8 *)pointer_1;
        value_11 = value_4;
        expand_message_inserts_narrow(&wide_2, (uint8 *)pointer_1, value_4, ((uint16)text_1 & 0x200) != 0, (uint8)text_1 == 255);
        *((uint64 *)&wide_1 + 1) = value_10 + 1;
        if (((uint16)text_1 & 0x100) != 0) {
            value_6 = (int64 (*)(char *, uint16 *, int64, uint64))find_builtin_windows_function(aLocalalloc);
            value_7 = value_12;
            if (*((uint64 *)&wide_1 + 1) > (uint64)value_12)
                value_7 = *((uint64 *)&wide_1 + 1);
            value_5 = 0;
            value_8 = value_6(aLocalalloc, pointer_1, value_7, 0);
            *pointer_4 = value_8;
            *(uint64 *)&wide_1 = value_8;
            if (!value_8) {
                *(uint32 *)(get_current_thread_block() + 7820) = 8;
                return value_5;
            }
        } else {
            if (*((uint64 *)&wide_1 + 1) > (uint64)value_12) {
                if (value_12)
                    *(uint8 *)pointer_4 = 0;
                *(uint32 *)(get_current_thread_block() + 7820) = 122;
                return 0;
            }
            *(uint64 *)&wide_1 = pointer_4;
        }
        wide_2 = wide_1;
        value_10 = 0;
        value_9 = wide_1;
        expand_message_inserts_narrow(&wide_2, pointer_3, value_11, ((uint16)text_1 & 0x200) != 0, (uint8)text_1 == 255);
        AT(uint8, value_9, value_10) = 0;
        return (uint32)value_10;
    }
    *(uint32 *)(get_current_thread_block() + 7820) = 87;
    return 0;
}

// Copies a narrow message template, replacing escape and insert sequences.
uint8 *expand_message_inserts_narrow(uint64 *pointer_1, uint8 *pointer_2, int64 arg_1, char arg_2, int64 arg_3) {
    char value_1, value_6;
    int64 value_2, value_11, value_14, value_15, value_17;
    uint64 value_3, value_4, value_7, value_8, value_9, value_10;
    uint8 value_5, value_12;
    bool value_13;
    int value_16;
    uint8 *result;
    uint8 *pointer_3;
    uint8 *i;
    uint128 buffer_1[2];

    value_1 = arg_3;
    value_2 = arg_1 - 8;
    while (1) {
        result = (uint8 *)*pointer_2;
        if (*pointer_2 <= 0xCu) {
            if ((uint32)result == 10) {
                value_3 = pointer_1[1];
                value_4 = pointer_1[2];
                if (!value_1) {
                    if (value_4 < value_3) {
                        *(uint8 *)(*pointer_1 + value_4) = 13;
                        value_3 = pointer_1[1];
                        value_4 = pointer_1[2];
                    }
                    pointer_1[2] = ++value_4;
                    if (value_4 >= value_3)
                        goto LABEL_24;
                    *(uint8 *)(*pointer_1 + value_4) = 10;
                    goto LABEL_23;
                }
                if (value_4 < value_3) {
                    *(uint8 *)(*pointer_1 + value_4) = 32;
                LABEL_23:
                    value_4 = pointer_1[2];
                }
            } else {
                if (!*pointer_2)
                    return result;
            LABEL_21:
                value_4 = pointer_1[2];
                if (value_4 < pointer_1[1]) {
                    *(uint8 *)(*pointer_1 + value_4) = *pointer_2;
                    goto LABEL_23;
                }
            }
        LABEL_24:
            pointer_1[2] = value_4 + 1;
            goto LABEL_25;
        }
        if ((uint32)result == 37)
            break;
        if ((uint32)result != 13 || pointer_2[1] != 10)
            goto LABEL_21;
    LABEL_25:
        ++pointer_2;
    }
    if (arg_2)
        goto LABEL_21;
    result = pointer_2 + 1;
    value_5 = pointer_2[1];
    value_6 = value_5;
    if (value_5 > 0x71u) {
        if (value_5 != 114 && value_5 != 116)
            goto LABEL_38;
        value_10 = pointer_1[2];
        if (value_10 < pointer_1[1]) {
            *(uint8 *)(*pointer_1 + value_10) = (4 * (value_5 == 114)) | 9;
            goto LABEL_34;
        }
    LABEL_35:
        pointer_1[2] = value_10 + 1;
    LABEL_36:
        ++pointer_2;
        goto LABEL_25;
    }
    if (!value_5)
        goto LABEL_21;
    if (value_5 == 110) {
        value_7 = pointer_1[1];
        value_8 = pointer_1[2];
        if (value_8 < value_7) {
            *(uint8 *)(*pointer_1 + value_8) = 13;
            value_7 = pointer_1[1];
            value_8 = pointer_1[2];
        }
        value_9 = value_8 + 1;
        pointer_1[2] = value_9;
        if (value_9 < value_7) {
            *(uint8 *)(*pointer_1 + value_9) = 10;
            value_9 = pointer_1[2];
        }
        pointer_1[2] = value_9 + 1;
        goto LABEL_36;
    }
    if (value_5 != 48) {
    LABEL_38:
        if ((uint8)(value_5 - 58) > 0xF6u) {
            value_11 = (uint8)(value_5 - 48);
            value_12 = pointer_2[2];
            pointer_3 = pointer_2 + 2;
            value_12 -= 48;
            value_13 = value_12 < 0xAu;
            value_14 = value_12 + 10 * value_11;
            if (value_13)
                result = pointer_3;
            else
                value_14 = value_11;
            buffer_1[1] = windows_text_block_1868d0;
            buffer_1[0] = windows_text_block_1868c0;
            if (result[1] == 33) {
                value_15 = 1;
                for (i = result + 2;; ++i) {
                    value_16 = *i;
                    if (!*i || value_16 == 33)
                        break;
                    if ((uint64)(value_15 + 1) <= 0x1F)
                        *((uint8 *)buffer_1 + value_15++) = value_16;
                }
                *((uint8 *)buffer_1 + value_15) = 0;
                pointer_2 = &i[-(*i == 0)];
            } else {
                pointer_2 = result;
            }
            if (arg_1) {
                value_17 = value_2;
                format_printf_narrow(pointer_1, buffer_1, (double *)(value_2 + 8 * value_14), 4);
                value_2 = value_17;
            }
            goto LABEL_25;
        }
        value_10 = pointer_1[2];
        if (value_10 < pointer_1[1]) {
            if (value_5 == 98)
                value_6 = 32;
            *(uint8 *)(*pointer_1 + value_10) = value_6;
        LABEL_34:
            value_10 = pointer_1[2];
        }
        goto LABEL_35;
    }
    return result;
}

// FormatMessageW: finds the message text for a code and fills in the inserts.
int64 format_message_wide(int64 arg_1, uint32 *pointer_1, int arg_2, int64 arg_3, int64 *pointer_2, uint32 arg_4) {
    int value_1;
    int64 value_2, value_3, value_4, value_7, value_8, value_9, value_10, value_11;
    uint64 strlen_2;
    int128 wide_1, wide_2;
    uint32 value_5, value_12;
    int64 (*value_6)(char *, uint32 *, int64, uint64);
    uint32 malloc_2[100];
    uint16 *pointer_3;
    int64 *pointer_4;
    int64 *a5a;

    if ((arg_1 & 0x1400) != 0 && pointer_2) {
        if ((arg_1 & 0x400) == 0) {
            value_1 = (uint16)arg_2;
            if ((arg_2 & 0xFFFF0000) != 0x80070000)
                value_1 = arg_2;
            value_2 = 8;
            while (*(uint32 *)((char *)&windows_text_data_1f39e0 + value_2 - 8) != value_1) {
                value_2 += 16;
                if (value_2 == 1352)
                    goto LABEL_16;
            }
            value_3 = *(uint64 *)((char *)&windows_text_data_1f39e0 + value_2);
            if (value_3) {
                strlen_2 = strlen();
                pointer_1 = malloc_2;
                *(uint32 *)((char *)malloc_2 + 2 * convert_utf8_to_utf16_a81b7(value_3, strlen_2, malloc_2, 0xBEu)) = 10;
                goto LABEL_13;
            }
        LABEL_16:
            *(uint32 *)(get_current_thread_block() + 7820) = 317;
            return 0;
        }
    LABEL_13:
        value_4 = (int64)a5a;
        pointer_4 = pointer_2;
        value_12 = arg_4;
        if (a5a) {
            if ((arg_1 & 0x2000) == 0)
                value_4 = *a5a;
        } else {
            value_4 = 0;
        }
        wide_2 = 0;
        value_10 = 0;
        pointer_3 = (uint16 *)pointer_1;
        value_11 = value_4;
        expand_message_inserts_wide(&wide_2, (uint16 *)pointer_1, value_4, (arg_1 & 0x200) != 0, (uint8)arg_1 == 255);
        *((uint64 *)&wide_1 + 1) = value_10 + 1;
        if ((arg_1 & 0x100) != 0) {
            value_6 = (int64 (*)(char *, uint32 *, int64, uint64))find_builtin_windows_function(aLocalalloc);
            value_7 = value_12;
            if (*((uint64 *)&wide_1 + 1) > (uint64)value_12)
                value_7 = *((uint64 *)&wide_1 + 1);
            value_5 = 0;
            value_8 = value_6(aLocalalloc, pointer_1, 2 * value_7, 0);
            *pointer_4 = value_8;
            *(uint64 *)&wide_1 = value_8;
            if (!value_8) {
                *(uint32 *)(get_current_thread_block() + 7820) = 8;
                return value_5;
            }
        } else {
            if (*((uint64 *)&wide_1 + 1) > (uint64)value_12) {
                if (value_12)
                    *(uint16 *)pointer_4 = 0;
                *(uint32 *)(get_current_thread_block() + 7820) = 122;
                return 0;
            }
            *(uint64 *)&wide_1 = pointer_4;
        }
        wide_2 = wide_1;
        value_10 = 0;
        value_9 = wide_1;
        expand_message_inserts_wide(&wide_2, pointer_3, value_11, (arg_1 & 0x200) != 0, (uint8)arg_1 == 255);
        value_5 = value_10;
        *(uint16 *)(value_9 + 2 * value_10) = 0;
        return value_5;
    }
    *(uint32 *)(get_current_thread_block() + 7820) = 87;
    return 0;
}

// Copies a wide message template, replacing escape and insert sequences.
uint16 *expand_message_inserts_wide(uint64 *pointer_1, uint16 *pointer_2, int64 arg_1, char arg_2, char arg_3) {
    int64 value_1, value_5, value_10, value_12, value_14;
    int128 wide_1;
    uint64 value_2, value_3, value_4, value_6, value_7, value_8, value_9;
    uint16 value_11;
    int value_13;
    uint16 *result;
    uint16 *pointer_3;
    uint128 buffer_1[4];

    value_1 = arg_1 - 8;
    wide_1 = 0;
    while (1) {
        result = (uint16 *)*pointer_2;
        if ((uint16)result > 0xCu)
            break;
        if ((uint16)result != 10) {
            if (!(uint16)result)
                return result;
        LABEL_21:
            value_7 = pointer_1[2];
            if (value_7 < pointer_1[1])
                *(uint16 *)(*pointer_1 + 2 * value_7) = (uint16)result;
            pointer_1[2] = value_7 + 1;
            goto LABEL_37;
        }
        value_2 = pointer_1[1];
        value_3 = pointer_1[2];
        if (arg_3) {
            if (value_3 < value_2)
                *(uint16 *)(*pointer_1 + 2 * value_3) = 32;
            value_4 = value_3 + 1;
        } else {
            if (value_3 < value_2)
                *(uint16 *)(*pointer_1 + 2 * value_3) = 13;
            if (value_3 + 1 < value_2)
                *(uint16 *)(*pointer_1 + 2 * value_3 + 2) = 10;
            value_4 = value_3 + 2;
        }
        pointer_1[2] = value_4;
    LABEL_37:
        ++pointer_2;
    }
    if ((uint16)result != 37) {
        if ((uint16)result == 13 && pointer_2[1] == 10)
            goto LABEL_37;
        goto LABEL_21;
    }
    if (arg_2)
        goto LABEL_21;
    value_5 = pointer_2[1];
    if (!pointer_2[1])
        goto LABEL_21;
    result = pointer_2 + 1;
    if (pointer_2[1] > 0x71u) {
        if ((uint32)value_5 == 114 || (uint32)value_5 == 116) {
            value_6 = pointer_1[2];
            if (value_6 < pointer_1[1])
                *(uint16 *)(*pointer_1 + 2 * value_6) = 4 * ((uint32)value_5 == 114) + 9;
            goto LABEL_19;
        }
    LABEL_39:
        if ((uint16)(value_5 - 58) <= 0xFFF6u) {
            value_6 = pointer_1[2];
            if (value_6 < pointer_1[1]) {
                if (value_5 == 98)
                    LOW16(value_5) = 32;
                *(uint16 *)(*pointer_1 + 2 * value_6) = value_5;
            }
        LABEL_19:
            pointer_1[2] = value_6 + 1;
        LABEL_36:
            ++pointer_2;
            goto LABEL_37;
        }
        value_10 = (uint32)(value_5 - 48);
        value_11 = pointer_2[2];
        if ((uint16)(value_11 - 48) <= 9u) {
            value_10 = (value_11 & 0xF) + 10 * value_10;
            result = pointer_2 + 2;
        }
        buffer_1[0] = wide_1;
        buffer_1[3] = wide_1;
        buffer_1[2] = wide_1;
        buffer_1[1] = wide_1;
        LOW32(buffer_1[0]) = 7536677;
        if (result[1] == 33) {
            pointer_3 = result + 2;
            value_12 = 1;
            while (1) {
                value_13 = *pointer_3;
                if (!*pointer_3 || value_13 == 33)
                    break;
                if ((uint64)(value_12 + 1) <= 0x1F)
                    *((uint16 *)buffer_1 + value_12++) = value_13;
                ++pointer_3;
            }
            *((uint16 *)buffer_1 + value_12) = 0;
            pointer_2 = &pointer_3[-(*pointer_3 == 0)];
        } else {
            pointer_2 = result;
        }
        if (arg_1) {
            value_14 = value_1;
            format_printf_wide(pointer_1, buffer_1, (double *)(value_1 + 8 * value_10), 4);
            wide_1 = 0;
            value_1 = value_14;
        }
        goto LABEL_37;
    }
    if ((uint32)value_5 == 110) {
        value_8 = pointer_1[1];
        value_9 = pointer_1[2];
        if (value_9 < value_8)
            *(uint16 *)(*pointer_1 + 2 * value_9) = 13;
        if (value_9 + 1 < value_8)
            *(uint16 *)(*pointer_1 + 2 * value_9 + 2) = 10;
        pointer_1[2] = value_9 + 2;
        goto LABEL_36;
    }
    if ((uint32)value_5 != 48)
        goto LABEL_39;
    return result;
}

// Finds one wide string inside another from the start or end.
int64 find_string_ordinal(int64 arg_1, uint16 *pointer_1, int64 arg_2, uint16 *pointer_2, int arg_3, int arg_4) {
    int value_1, value_3, value_4, value_6, value_21, value_30;
    uint32 value_2, value_22, value_31;
    bool value_5, value_8, value_15, value_24;
    uint64 value_7, value_14, value_23;
    int16 value_9, value_10, value_11, value_12, value_16, value_17, value_18, value_19, value_25, value_26, value_27, value_28;
    int64 value_13, result, value_20, value_29;
    uint16 *pointer_3;
    uint16 *pointer_4;
    uint16 *pointer_5;
    uint16 *pointer_6;

    if (arg_3 < -1 || (value_1 = arg_2, (int)arg_2 < -1) || !pointer_1 || !pointer_2) {
        *(uint32 *)(get_current_thread_block() + 7820) = 87;
        return 0xFFFFFFFFLL;
    }
    value_2 = __ROL4__(arg_1 - 0x100000, 12);
    if (value_2 > 7 || (value_3 = 139, !_bittest(&value_3, value_2))) {
        *(uint32 *)(get_current_thread_block() + 7820) = 1004;
        return 0xFFFFFFFFLL;
    }
    value_4 = arg_3;
    if ((int)arg_2 < 0) {
        value_1 = -1;
        pointer_3 = pointer_1;
        do {
            ++value_1;
            value_5 = *pointer_3++ == 0;
        } while (!value_5);
    }
    value_30 = arg_1;
    if (arg_3 < 0) {
        value_4 = -1;
        pointer_4 = pointer_2;
        do {
            ++value_4;
            value_5 = *pointer_4++ == 0;
        } while (!value_5);
    }
    *(uint32 *)(get_current_thread_block() + 7820) = 0;
    value_31 = value_1 - value_4;
    if (value_1 - value_4 < 0)
        return 0xFFFFFFFFLL;
    value_6 = arg_1;
    if ((uint32)arg_1 == (uint32)0x100000LL) {
        if (value_4 <= 0) {
            return 0;
        } else {
            value_14 = 1;
            value_15 = 0;
            do {
                value_16 = pointer_1[value_14 - 1];
                value_17 = pointer_2[value_14 - 1];
                if (arg_4) {
                    value_18 = value_16 - 32;
                    if ((uint16)(value_16 - 97) >= 0x1Au)
                        value_18 = pointer_1[value_14 - 1];
                    value_19 = value_17 - 32;
                    if ((uint16)(value_17 - 97) >= 0x1Au)
                        value_19 = pointer_2[value_14 - 1];
                    value_16 = value_18;
                    value_17 = value_19;
                }
                if (value_16 != value_17)
                    break;
                value_15 = value_14 >= (uint32)value_4;
                value_20 = value_14 - (uint32)value_4 + 1;
                ++value_14;
            } while (value_20 != 1);
            return (uint32)value_15 - 1;
        }
    } else {
        pointer_5 = pointer_1;
        if ((uint32)arg_1 == (uint32)0x200000LL) {
            if (value_4 <= 0)
                return value_31;
            value_7 = 1;
            value_8 = 0;
            do {
                value_9 = pointer_1[value_31 - 1 + value_7];
                value_10 = pointer_2[value_7 - 1];
                if (arg_4) {
                    value_11 = value_9 - 32;
                    if ((uint16)(value_9 - 97) >= 0x1Au)
                        value_11 = pointer_1[value_31 - 1 + value_7];
                    value_12 = value_10 - 32;
                    if ((uint16)(value_10 - 97) >= 0x1Au)
                        value_12 = pointer_2[value_7 - 1];
                    value_9 = value_11;
                    value_10 = value_12;
                }
                if (value_9 != value_10)
                    break;
                value_8 = value_7 >= (uint32)value_4;
                value_13 = value_7 - (uint32)value_4 + 1;
                ++value_7;
            } while (value_13 != 1);
            result = 0xFFFFFFFFLL;
            if (value_8)
                return value_31;
        } else {
            value_21 = value_1 - value_4 + 1;
            value_22 = 0;
            while (1) {
                result = value_31 - value_22;
                if (value_6 == (uint32)0x400000LL)
                    result = value_22;
                if (value_4 <= 0)
                    break;
                pointer_6 = &pointer_5[(int)result];
                value_23 = 1;
                value_24 = 0;
                do {
                    value_25 = pointer_6[value_23 - 1];
                    value_26 = pointer_2[value_23 - 1];
                    if (arg_4) {
                        value_27 = value_25 - 32;
                        if ((uint16)(value_25 - 97) >= 0x1Au)
                            value_27 = pointer_6[value_23 - 1];
                        value_28 = value_26 - 32;
                        if ((uint16)(value_26 - 97) >= 0x1Au)
                            value_28 = pointer_2[value_23 - 1];
                        value_25 = value_27;
                        value_26 = value_28;
                    }
                    if (value_25 != value_26)
                        break;
                    value_24 = value_23 >= (uint32)value_4;
                    value_29 = value_23 - (uint32)value_4 + 1;
                    ++value_23;
                } while (value_29 != 1);
                if (value_24)
                    break;
                ++value_22;
                pointer_5 = pointer_1;
                value_6 = value_30;
                if (value_22 == value_21)
                    return 0xFFFFFFFFLL;
            }
        }
    }
    return result;
}

// Converts a narrow argument into a local wide buffer, or keeps it empty.
int64 convert_argument_to_wide(int64 malloc_2, int64 arg_1) {
    int64 result;

    AT(uint64, malloc_2, 1040) = 0;
    if (arg_1) {
        result = convert_utf8_to_utf16(65001, 0, arg_1, -1, malloc_2, 520);
        if ((int)result > 0)
            AT(uint64, malloc_2, 1040) = malloc_2;
    }
    return result;
}

// Converts text to wide and returns the length or the size needed.
int64 copy_text_to_wide_output(int64 arg_1, int64 arg_2, uint32 arg_3) {
    uint32 value_1;
    int utf8_to_utf16;
    uint8 malloc_2[1072];

    value_1 = 0;
    utf8_to_utf16 = convert_utf8_to_utf16(65001, 0, arg_1, -1, malloc_2, 520);
    if (utf8_to_utf16 <= arg_3 && arg_2 && utf8_to_utf16 > 0) {
        memcpy_import();
        return (uint32)(utf8_to_utf16 - 1);
    } else if (utf8_to_utf16 > 0) {
        return (uint32)utf8_to_utf16;
    }
    return value_1;
}

// Copies text into a narrow buffer and returns the length or size needed.
int64 copy_text_to_narrow_output(int64 arg_1, int64 arg_2, uint32 arg_3) {
    uint32 strlen_2;
    uint8 malloc_2[1072];

    convert_utf8_to_utf16(65001, 0, arg_1, -1, malloc_2, 520);
    strlen_2 = strlen();
    if (arg_2 && strlen_2 + 1 <= arg_3)
        memcpy_import();
    else
        ++strlen_2;
    return strlen_2;
}

// Probably: empties a wide output string and returns zero.
int64 clear_wide_output_text(int arg_1, uint16 *pointer_1) {
    if (arg_1 && pointer_1)
        *pointer_1 = 0;
    return 0;
}

// Probably: empties a narrow output string and returns zero.
int64 clear_narrow_output_text(int arg_1, uint8 *pointer_1) {
    if (arg_1 && pointer_1)
        *pointer_1 = 0;
    return 0;
}

// Compares two strings, allowing null pointers.
int64 lstrcmp(int64 arg_1, int64 arg_2) {
    if (arg_1 && arg_2)
        return get_sign_of_text_compare();
    else
        return (arg_2 == 0) + (uint32)(arg_1 != 0) - 1;
}

// Reduces a string comparison to minus one, zero or one.
int64 get_sign_of_text_compare(void) {
    int strstr_2;

    strstr_2 = strstr();
    return (strstr_2 >> 31) | (uint32)(strstr_2 != 0);
}

// Probably: calls the callback for up to three fixed strings.
int64 enumerate_three_fixed_names(int64 (*pointer_1)(uint64, int64, int64, char *), int64 arg_1, int64 arg_2) {
    int64 value_1, result;
    int value_2;

    if (pointer_1) {
        value_1 = 0;
        do {
            value_2 = pointer_1(pointer_1, value_1 * 8, arg_2, (&windows_text_pointer_1f7920)[value_1]);
            result = 1;
            if (!value_2)
                break;
        } while (value_1++ != 2);
    } else {
        *(uint32 *)(get_current_thread_block() + 7820) = 87;
        return 0;
    }
    return result;
}

// Passes a narrow text query to the wide character type call.
int64 GetStringTypeA_e2113(char *text_1, int64 arg_1, int64 arg_2, uint32 arg_3, int64 arg_4) {
    int64 (*value_1)(char *, int64, int64, uint64, uint64, int64);

    if (windows_text_byte_3e25b8 == 1) {
        value_1 = (int64 (*)(char *, int64, int64, uint64, uint64, int64))windows_text_long_3e25b0;
    } else {
        text_1 = aGetstringtypew;
        value_1 = (int64 (*)(char *, int64, int64, uint64, uint64, int64))find_builtin_windows_function(aGetstringtypew);
        windows_text_long_3e25b0 = (int64)value_1;
        windows_text_byte_3e25b8 = 1;
    }
    return value_1(text_1, arg_1, arg_2, (uint32)arg_1, arg_3, arg_4);
}

// Returns the table of locale functions.
char ***get_locale_export_table_f1d49(void) {
    return &windows_text_pointer_1f91c0;
}

// Forwards to the string mapping routine.
int64 PC_CALL LCMapStringEx(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6, int64 arg_7, int64 arg_8) {
    return ((int64 (*)())map_string_case)(arg_1, arg_2, arg_3, arg_4, arg_5, arg_6, arg_7, arg_8);
}

// Returns code page UTF-8.
int64 GetACP(void) {
    return 65001;
}

// Accepts only UTF-8.
int64 IsValidCodePage(int arg_1) {
    return arg_1 == 65001;
}

// Fills code page information for UTF-8.
int64 GetCPInfo(int64 arg_1, int64 arg_2) {
    if ((uint32)arg_1 >= 2 && (uint32)arg_1 != 65001)
        return report_bad_code_page();
    *(uint32 *)arg_2 = 4;
    AT(uint8, arg_2, 4) = 63;
    AT(uint64, arg_2, 5) = 0;
    AT(uint64, arg_2, 12) = 0;
    return 1;
}

// Sets the bad parameter error.
int64 report_bad_code_page(void) {
    *(uint32 *)(get_current_thread_block() + 7820) = 87;
    return 0;
}

// Fills extended UTF-8 code page information with a wide name.
int64 GetCPInfoExW(int64 arg_1, int64 arg_2, int64 arg_3) {
    int64 value_1;

    if ((uint32)arg_1 >= 2 && (uint32)arg_1 != 65001)
        return report_bad_code_page_wide();
    *(uint32 *)arg_3 = 4;
    AT(uint8, arg_3, 4) = 63;
    value_1 = 0;
    AT(uint64, arg_3, 5) = 0;
    AT(uint64, arg_3, 10) = 0;
    AT(uint16, arg_3, 18) = -3;
    AT(uint32, arg_3, 20) = 65001;
    do {
        *(uint16 *)(arg_3 + 2 * value_1 + 24) = a65001Utf8[value_1];
        ++value_1;
    } while (value_1 != 14);
    return 1;
}

// Sets the bad parameter error.
int64 report_bad_code_page_wide(void) {
    *(uint32 *)(get_current_thread_block() + 7820) = 87;
    return 0;
}

// Fills extended UTF-8 code page information with a narrow name.
int64 GetCPInfoExA(int64 arg_1, int64 arg_2, int64 arg_3) {
    if ((uint32)arg_1 >= 2 && (uint32)arg_1 != 65001)
        return report_bad_code_page_narrow();
    *(uint32 *)arg_3 = 4;
    AT(uint8, arg_3, 4) = 63;
    AT(uint64, arg_3, 5) = 0;
    AT(uint64, arg_3, 10) = 0;
    AT(uint16, arg_3, 18) = -3;
    AT(uint32, arg_3, 20) = 65001;
    strcpy((char *)(arg_3 + 24), "65001 (UTF-8)");
    return 1;
}

// Sets the bad parameter error.
int64 report_bad_code_page_narrow(void) {
    *(uint32 *)(get_current_thread_block() + 7820) = 87;
    return 0;
}

// Writes character class flags for each wide character.
int64 GetStringTypeW(int arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 value_1, i;
    uint32 value_2;
    int16 value_3;
    bool value_4;

    if ((int)arg_3 < 0) {
        arg_3 = 0;
        while (*(uint16 *)(arg_2 + 2 * arg_3++) != 0)
            ;
    }
    if ((int)arg_3 > 0) {
        value_1 = (uint32)arg_3;
        for (i = 0; value_1 != i; ++i) {
            if (arg_1 != 1) {
                value_3 = 0;
                goto LABEL_12;
            }
            value_2 = *(uint16 *)(arg_2 + 2 * i);
            value_3 = 769;
            if (value_2 - 65 >= 0x1A) {
                if (value_2 != 215) {
                    value_3 = 769;
                    if (value_2 - 192 < 0x1F)
                        goto LABEL_12;
                }
                value_3 = 770;
                if (value_2 - 97 >= 0x1A) {
                    value_4 = value_2 - 223 < 0x21 && value_2 != 247;
                    if (value_2 > 0xFF || value_4) {
                        value_3 = 2 * value_4 + 768;
                        goto LABEL_12;
                    }
                    value_3 = 516;
                    if (value_2 - 48 < 0xA)
                        goto LABEL_10;
                    value_3 = 584;
                    if ((value_2 & 0xFF7F) != 0x20) {
                        if ((uint16)value_2 < 0x20u || (value_3 = 528, value_2 - 127 <= 0x20))
                            value_3 = ((value_2 == 9) << 6) + 8 * (value_2 - 9 < 5) + 544;
                    }
                }
            }
            if ((uint16)value_2 > 0x7Fu || (value_2 | 0x20) - 97 > 5)
                goto LABEL_12;
        LABEL_10:
            value_3 |= 0x80u;
        LABEL_12:
            *(uint16 *)(arg_4 + 2 * i) = value_3;
        }
    }
    return 1;
}

// Changes the case of a wide string by mapping flags.
int64 map_string_case(int64 arg_1, uint32 arg_2, int64 arg_3, uint32 arg_4, int64 arg_5, int arg_6) {
    int16 value_1, value_4;
    int value_2, value_3;
    int64 result, i, savedregs;
    bool value_5;

    value_1 = arg_2;
    savedregs = (int64)&savedregs;
    value_2 = 50;
    if ((value_1 & 0x400) != 0)
        goto LABEL_7;
    result = arg_4;
    if ((arg_4 & 0x80000000) != 0) {
        result = 0;
        while (*(uint16 *)(arg_3 + 2 * result++) != 0)
            ;
    }
    if (arg_6) {
        value_2 = 122;
        if ((int)result > arg_6) {
        LABEL_7:
            *(uint32 *)(get_current_thread_block() + 7820) = value_2;
            return 0;
        }
        if ((int)result > 0) {
            for (i = 0; (uint32)result != i; ++i) {
                value_3 = *(uint16 *)(arg_3 + 2 * i);
                if ((value_1 & 0x100) != 0) {
                    value_4 = 32;
                    if ((uint32)(value_3 - 65) >= 0x1A) {
                        value_4 = 32 * ((uint32)(value_3 - 192) < 0x1F && value_3 != 215);
                        if (((uint32)(value_3 - 192) >= 0x1F || value_3 == 215) && (value_1 & 0x200) != 0) {
                        LABEL_17:
                            value_5 = 1;
                            if ((uint32)(value_3 - 97) >= 0x1A)
                                value_5 = (uint32)(value_3 - 223) < 0x21 && value_3 != 247;
                            value_4 = 32 * (!value_5 || value_3 == 223 || value_3 == 255) - 32;
                        }
                    }
                } else {
                    if ((value_1 & 0x200) != 0)
                        goto LABEL_17;
                    value_4 = 0;
                }
                *(uint16 *)(arg_5 + 2 * i) = value_3 + value_4;
            }
        }
    }
    return result;
}

extern _UNKNOWN inside_f205c;

// Small wrapper around the case mapping. Careful: it goes on inside of another function, and this C does not
// show what it hands over; the ELF uses the exact code.
void LCMapStringW(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6) {
    continue_at(inside_f205c);
}

// Returns locale 1033.
int64 GetUserDefaultLCID(void) {
    return 1033;
}

// Accepts only locale 1033.
int64 IsValidLocale(int arg_1) {
    return arg_1 == 1033;
}

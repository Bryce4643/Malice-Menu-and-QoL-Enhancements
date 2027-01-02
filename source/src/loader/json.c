// ============================================================================
//  Json
//  Small JSON reader for settings, song information and plugin data.
//
//  In this file:
//    Reading Objects                              4
//    Reading Strings                              4
//    Built Again For Game 1.003.001               5
// ============================================================================

#include "functions.h"

// ============================================================================
//  Reading Objects
// ============================================================================

// Parses a JSON object and collects its members, reporting line and column on errors.
int64 json_index_object(uint8 *pointer_1, uint64 arg_1, int64 arg_2, uint32 *pointer_2, int64 arg_3, uint32 *pointer_3, int *pointer_4) {
    int64 value_1, result, value_3, value_10, value_18;
    uint64 value_2, value_4, value_6, value_7, value_8, value_9, value_13, value_15, value_19;
    uint32 value_5, value_12, value_17;
    int json_parse_string_2, current_json_parse_cursor_3, json_skip_value_2, value_11, value_14, value_16, json_parse_string_3,
        current_json_parse_cursor_4;
    uint8 *pointer_5;
    uint8 *pointer_6;
    uint8 *current_json_parse_cursor;
    uint8 *current_json_parse_cursor_2;
    uint8 *pointer_7;
    uint8 *pointer_8;
    uint8 *pointer_9;
    uint32 *pointer_10;

    pointer_5 = pointer_1;
    pointer_6 = &pointer_1[arg_1];
    *pointer_2 = 0;
    json_parse_cursor = (int64)pointer_1;
    json_parse_end = (int64)&pointer_1[arg_1];
    if (arg_1 < 3 || *(uint16 *)pointer_1 ^ 0xBBEF | pointer_1[2] ^ 0xBF) {
        if (pointer_1 >= pointer_6)
            goto LABEL_10;
    } else {
        pointer_1 += 3;
        json_parse_cursor = (int64)(pointer_5 + 3);
        if (pointer_5 + 3 >= pointer_6)
            goto LABEL_10;
    }
    value_1 = 0x100002600LL;
    while (1) {
        value_2 = *pointer_1;
        if (value_2 > 0x20 || !_bittest64(&value_1, value_2))
            break;
        json_parse_cursor = (int64)++pointer_1;
        if (pointer_1 == pointer_6)
            return 0;
    }
LABEL_10:
    result = 0;
    if (pointer_1 >= pointer_6)
        return result;
    current_json_parse_cursor = pointer_1 + 1;
    json_parse_cursor = (int64)(pointer_1 + 1);
    if (*pointer_1 != 123)
        goto LABEL_60;
    value_3 = 0x100002600LL;
    value_19 = arg_1;
    pointer_10 = pointer_3;
    if (current_json_parse_cursor < pointer_6) {
        while (1) {
            value_4 = *current_json_parse_cursor;
            if (value_4 > 0x20 || !_bittest64(&value_3, value_4))
                break;
            json_parse_cursor = (int64)++current_json_parse_cursor;
            if (current_json_parse_cursor == pointer_6) {
                current_json_parse_cursor = pointer_6;
                goto LABEL_19;
            }
        }
    }
    if (current_json_parse_cursor >= pointer_6 || *current_json_parse_cursor != 125) {
    LABEL_19:
        value_5 = 0;
        current_json_parse_cursor_2 = current_json_parse_cursor;
        value_18 = arg_3;
        if (current_json_parse_cursor >= pointer_6)
            goto LABEL_23;
        do {
        LABEL_20:
            value_6 = *current_json_parse_cursor_2;
            if (value_6 > 0x20)
                break;
            if (!_bittest64(&value_3, value_6))
                break;
            json_parse_cursor = (int64)++current_json_parse_cursor_2;
        } while (current_json_parse_cursor_2 != pointer_6);
        while (1) {
        LABEL_23:
            value_17 = value_5;
            pointer_9 = (uint8 *)(arg_3 + value_5);
            json_parse_string_2 = json_parse_string(pointer_9);
            current_json_parse_cursor_3 = json_parse_cursor;
            if (json_parse_string_2 < 0) {
                current_json_parse_cursor = (uint8 *)json_parse_cursor;
                goto LABEL_59;
            }
            current_json_parse_cursor = (uint8 *)json_parse_cursor;
            if (json_parse_cursor < (uint64)pointer_6) {
                current_json_parse_cursor = (uint8 *)json_parse_cursor;
                do {
                    value_7 = *current_json_parse_cursor;
                    if (value_7 > 0x20)
                        break;
                    if (!_bittest64(&value_3, value_7))
                        break;
                    json_parse_cursor = (int64)++current_json_parse_cursor;
                } while (current_json_parse_cursor != pointer_6);
            }
            if (current_json_parse_cursor >= pointer_6)
                goto LABEL_59;
            pointer_7 = current_json_parse_cursor + 1;
            json_parse_cursor = (int64)(current_json_parse_cursor + 1);
            if (*current_json_parse_cursor != 58) {
                ++current_json_parse_cursor;
                goto LABEL_59;
            }
            json_parse_string_3 = json_parse_string_2;
            current_json_parse_cursor_4 = current_json_parse_cursor_3;
            if (pointer_7 < pointer_6) {
                do {
                    value_8 = *pointer_7;
                    if (value_8 > 0x20)
                        break;
                    if (!_bittest64(&value_3, value_8))
                        break;
                    json_parse_cursor = (int64)++pointer_7;
                } while (pointer_7 != pointer_6);
            }
            json_skip_value_2 = json_skip_value();
            current_json_parse_cursor = (uint8 *)json_parse_cursor;
            if (json_skip_value_2)
                goto LABEL_59;
            value_9 = (uint32)*pointer_2;
            if (value_9 <= 0x3FF) {
                value_10 = 5 * value_9;
                value_11 = json_parse_cursor - (uint32)pointer_7;
                *(uint64 *)(arg_2 + 8 * value_10) = pointer_9;
                *(uint64 *)(arg_2 + 8 * value_10 + 8) = current_json_parse_cursor_2;
                *(uint64 *)(arg_2 + 8 * value_10 + 16) = pointer_7;
                *(uint32 *)(arg_2 + 8 * value_10 + 24) = json_parse_string_3;
                *(uint32 *)(arg_2 + 8 * value_10 + 28) = current_json_parse_cursor_4 - (uint32)current_json_parse_cursor_2;
                *(uint32 *)(arg_2 + 8 * value_10 + 32) = value_11;
                *(uint32 *)(arg_2 + 8 * value_10 + 36) = value_9;
                ++*pointer_2;
            }
            if (current_json_parse_cursor >= pointer_6) {
                arg_3 = value_18;
                value_12 = value_17;
            } else {
                arg_3 = value_18;
                value_12 = value_17;
                do {
                    value_13 = *current_json_parse_cursor;
                    if (value_13 > 0x20)
                        break;
                    if (!_bittest64(&value_3, value_13))
                        break;
                    json_parse_cursor = (int64)++current_json_parse_cursor;
                } while (current_json_parse_cursor != pointer_6);
            }
            if (current_json_parse_cursor >= pointer_6)
                goto LABEL_59;
            value_14 = *current_json_parse_cursor;
            if (value_14 != 44)
                break;
            value_5 = value_12 + json_parse_string_3 + 1;
            json_parse_cursor = (int64)(current_json_parse_cursor + 1);
            current_json_parse_cursor_2 = current_json_parse_cursor + 1;
            if (current_json_parse_cursor + 1 < pointer_6)
                goto LABEL_20;
        }
        if (value_14 == 125)
            goto LABEL_50;
    LABEL_59:
        pointer_3 = pointer_10;
        arg_1 = value_19;
        goto LABEL_60;
    }
LABEL_50:
    ++current_json_parse_cursor;
    result = 0;
    json_parse_cursor = (int64)current_json_parse_cursor;
    if (current_json_parse_cursor < pointer_6) {
        while (1) {
            value_15 = *current_json_parse_cursor;
            if (value_15 > 0x20 || !_bittest64(&value_3, value_15))
                break;
            json_parse_cursor = (int64)++current_json_parse_cursor;
            if (current_json_parse_cursor == pointer_6)
                return result;
        }
    }
    pointer_3 = pointer_10;
    arg_1 = value_19;
    if (current_json_parse_cursor < pointer_6) {
    LABEL_60:
        result = 4294967210LL;
        *pointer_3 = 1;
        *pointer_4 = 1;
        if (arg_1 && pointer_5 < current_json_parse_cursor) {
            pointer_8 = pointer_5 + 1;
            value_16 = 1;
            do {
                if (*(pointer_8 - 1) == 10) {
                    ++*pointer_3;
                    value_16 = 1;
                } else {
                    ++value_16;
                }
                *pointer_4 = value_16;
                if (pointer_8 >= current_json_parse_cursor)
                    break;
            } while (pointer_8++ < pointer_6);
        }
    }
    return result;
}

// Sort callback ordering members by key and then by position.
int compare_json_keys(int64 arg_1, int64 arg_2) {
    int result;
    uint32 value_1;

    result = strcmp(*(uint64 *)arg_1, *(uint64 *)arg_2);
    if (!result) {
        value_1 = AT(uint32, arg_2, 36);
        result = -1;
        if (AT(uint32, arg_1, 36) <= value_1)
            return AT(uint32, arg_1, 36) < value_1;
    }
    return result;
}

// Skips over one JSON value of any kind.
int64 json_skip_value() {
    int64 current_json_parse_cursor, value_3, value_10, value_11, current_json_parse_end_2, value_12;
    uint64 current_json_parse_end, value_4, value_6, value_7, value_8, value_9, current_json_parse_cursor_4, value_13;
    uint32 value_1;
    int value_2, value_14;
    char value_5;
    uint8 *current_json_parse_cursor_2;
    uint8 *current_json_parse_cursor_3;
    uint8 *pointer_1;
    uint8 *pointer_2;
    uint8 *current_json_parse_cursor_5;
    uint8 *pointer_3;
    uint8 *current_json_parse_end_3;

    current_json_parse_cursor = json_parse_cursor;
    current_json_parse_end = json_parse_end;
    value_1 = -1;
    if (json_parse_cursor >= (uint64)json_parse_end)
        return value_1;
    value_2 = *(uint8 *)json_parse_cursor;
    if (value_2 == 34)
        return (uint32)((int)json_parse_string(json_string_scratch) >> 31);
    if ((value_2 | 0x20) != 0x7B) {
        if ((uint64)(json_parse_end - json_parse_cursor) >= 4) {
            value_10 = 4;
            if (*(uint32 *)json_parse_cursor != 1702195828) {
                if (json_parse_end - json_parse_cursor == 4 ||
                    *(uint32 *)json_parse_cursor ^ 0x736C6166 | AT(uint8, json_parse_cursor, 4) ^ 0x65) {
                    if (*(uint32 *)json_parse_cursor != 1819047278)
                        goto LABEL_40;
                } else {
                    value_10 = 5;
                }
            }
            json_parse_cursor += value_10;
            return 0;
        }
    LABEL_40:
        current_json_parse_cursor_4 = json_parse_cursor;
        if (value_2 == 45)
            current_json_parse_cursor_4 = ++json_parse_cursor;
        if (current_json_parse_cursor_4 >= json_parse_end) {
        LABEL_56:
            json_parse_cursor = current_json_parse_cursor;
            return value_1;
        }
        current_json_parse_cursor_5 = (uint8 *)current_json_parse_cursor_4;
        value_11 = json_parse_end - current_json_parse_cursor_4;
        current_json_parse_end_2 = json_parse_end;
        while ((uint8)(*current_json_parse_cursor_5 - 48) <= 9u) {
            ++current_json_parse_cursor_5;
            --value_11;
            json_parse_cursor = (int64)current_json_parse_cursor_5;
            if (current_json_parse_cursor_5 == (uint8 *)json_parse_end) {
                current_json_parse_cursor_5 = (uint8 *)json_parse_end;
                goto LABEL_61;
            }
        }
        if (current_json_parse_cursor_5 == (uint8 *)current_json_parse_cursor_4)
            goto LABEL_56;
        if (*current_json_parse_cursor_5 == 46) {
            current_json_parse_cursor = (int64)(current_json_parse_cursor_5 + 1);
            if ((uint64)(current_json_parse_cursor_5 + 1) >= json_parse_end)
                goto LABEL_56;
            value_12 = 1;
            while ((uint8)(current_json_parse_cursor_5[value_12] - 48) <= 9u) {
                value_13 = (uint64)&current_json_parse_cursor_5[++value_12];
                if (value_13 >= json_parse_end) {
                    value_12 = value_11;
                    current_json_parse_cursor_5 = (uint8 *)json_parse_end;
                    goto LABEL_60;
                }
            }
            current_json_parse_cursor_5 += value_12;
            current_json_parse_end_2 = (int64)current_json_parse_cursor_5;
        LABEL_60:
            json_parse_cursor = current_json_parse_end_2;
            if (value_12 == 1)
                return value_1;
        }
    LABEL_61:
        if ((uint64)current_json_parse_cursor_5 < json_parse_end && (*current_json_parse_cursor_5 & 0xDF) == 0x45) {
            pointer_3 = current_json_parse_cursor_5 + 1;
            json_parse_cursor = (int64)(current_json_parse_cursor_5 + 1);
            if ((uint64)(current_json_parse_cursor_5 + 1) < json_parse_end) {
                value_14 = *pointer_3;
                if (value_14 == 45 || value_14 == 43) {
                    pointer_3 = current_json_parse_cursor_5 + 2;
                    json_parse_cursor = (int64)(current_json_parse_cursor_5 + 2);
                }
            }
            if ((uint64)pointer_3 >= json_parse_end)
                return value_1;
            current_json_parse_end_3 = pointer_3;
            while ((uint8)(*current_json_parse_end_3 - 48) <= 9u) {
                json_parse_cursor = (int64)++current_json_parse_end_3;
                if (current_json_parse_end_3 == (uint8 *)json_parse_end) {
                    current_json_parse_end_3 = (uint8 *)json_parse_end;
                    break;
                }
            }
            if (current_json_parse_end_3 == pointer_3)
                return value_1;
        }
        return 0;
    }
    value_3 = 0x100002600LL;
    current_json_parse_cursor_2 = (uint8 *)(json_parse_cursor + 1);
    json_parse_cursor = (int64)current_json_parse_cursor_2;
    if ((uint64)current_json_parse_cursor_2 < json_parse_end) {
        do {
            value_4 = (uint8)*current_json_parse_cursor_2;
            if (value_4 > 0x20)
                break;
            if (!_bittest64(&value_3, value_4))
                break;
            json_parse_cursor = (int64)++current_json_parse_cursor_2;
        } while (current_json_parse_cursor_2 != (uint8 *)json_parse_end);
    }
    value_5 = (32 * (value_2 == 123)) | 0x5D;
    if ((uint64)current_json_parse_cursor_2 < json_parse_end && *current_json_parse_cursor_2 == value_5)
        goto LABEL_48;
    while (1) {
        if (value_2 == 123) {
            if ((int)json_parse_string(json_string_scratch) < 0)
                return value_1;
            current_json_parse_cursor_3 = (uint8 *)json_parse_cursor;
            if (json_parse_cursor < current_json_parse_end) {
                do {
                    value_6 = (uint8)*current_json_parse_cursor_3;
                    if (value_6 > 0x20)
                        break;
                    if (!_bittest64(&value_3, value_6))
                        break;
                    json_parse_cursor = (int64)++current_json_parse_cursor_3;
                } while (current_json_parse_cursor_3 != (uint8 *)current_json_parse_end);
            }
            if ((uint64)current_json_parse_cursor_3 >= current_json_parse_end)
                return value_1;
            pointer_1 = current_json_parse_cursor_3 + 1;
            json_parse_cursor = (int64)(current_json_parse_cursor_3 + 1);
            if (*current_json_parse_cursor_3 != 58)
                return value_1;
            if ((uint64)pointer_1 < current_json_parse_end) {
                do {
                    value_7 = *pointer_1;
                    if (value_7 > 0x20)
                        break;
                    if (!_bittest64(&value_3, value_7))
                        break;
                    json_parse_cursor = (int64)++pointer_1;
                } while (pointer_1 != (uint8 *)current_json_parse_end);
            }
        }
        if ((uint32)json_skip_value())
            return value_1;
        current_json_parse_cursor_2 = (uint8 *)json_parse_cursor;
        if (json_parse_cursor < current_json_parse_end) {
            do {
                value_8 = (uint8)*current_json_parse_cursor_2;
                if (value_8 > 0x20)
                    break;
                if (!_bittest64(&value_3, value_8))
                    break;
                json_parse_cursor = (int64)++current_json_parse_cursor_2;
            } while (current_json_parse_cursor_2 != (uint8 *)current_json_parse_end);
        }
        if ((uint64)current_json_parse_cursor_2 >= current_json_parse_end)
            return value_1;
        if (*current_json_parse_cursor_2 != 44)
            break;
        pointer_2 = current_json_parse_cursor_2 + 1;
        json_parse_cursor = (int64)pointer_2;
        if ((uint64)pointer_2 < current_json_parse_end) {
            do {
                value_9 = *pointer_2;
                if (value_9 > 0x20)
                    break;
                if (!_bittest64(&value_3, value_9))
                    break;
                json_parse_cursor = (int64)++pointer_2;
            } while (pointer_2 != (uint8 *)current_json_parse_end);
        }
    }
    if (*current_json_parse_cursor_2 == value_5) {
    LABEL_48:
        json_parse_cursor = (int64)(current_json_parse_cursor_2 + 1);
        return 0;
    }
    return value_1;
}

// Checks that a text is a well formed brace enclosed list of quoted keys and values.
int64 is_flat_json_object(uint8 *pointer_1, uint64 arg_1, int *pointer_2) {
    int64 result;
    int value_1, value_4, value_6;
    int64 value_2;
    uint64 value_3, value_5;
    uint8 *pointer_3;
    void *pointer_4;
    uint8 *pointer_5;
    uint8 *pointer_6;

    result = 0;
    *pointer_2 = 0;
    if ((uint64)pointer_1 < arg_1 && *pointer_1 == 123) {
        pointer_3 = pointer_1 + 1;
        value_1 = 0;
        value_5 = arg_1;
        while ((uint64)pointer_3 < arg_1 && *pointer_3 != 125) {
            result = 0;
            if (*pointer_3 != 34)
                return result;
            pointer_4 = pointer_3 + 1;
            pointer_5 = memchr(pointer_4, 34, arg_1 - (uint64)pointer_4);
            if (!pointer_5)
                return 0;
            value_6 = value_1;
            value_2 = 1;
            pointer_6 = pointer_5;
            value_3 = pointer_5 - (uint8 *)pointer_4;
            while (value_3 != strlen((&json_pointer_a3a4b0)[value_2 - 1]) ||
                   memcmp(pointer_4, (&json_pointer_a3a4b0)[value_2 - 1], value_3)) {
                value_2 += 2;
                if (value_2 == 39)
                    return 0;
            }
            value_4 = (int)(&json_pointer_a3a4b0)[value_2];
            result = 0;
            if ((value_4 & value_6) != 0)
                return result;
            arg_1 = value_5;
            value_1 = value_4 | value_6;
            pointer_3 = pointer_6 + 1;
            *pointer_2 = value_4 | value_6;
            if ((uint64)(pointer_6 + 1) >= value_5)
                return result;
            if (*pointer_3 == 125)
                break;
            if (*pointer_3 == 44 && (uint64)(pointer_6 + 2) < value_5) {
                pointer_3 = pointer_6 + 2;
                if (pointer_6[2] != 125)
                    continue;
            }
            return result;
        }
        result = 0;
        if ((uint64)pointer_3 < arg_1)
            return *pointer_3 == 125;
    }
    return result;
}

// ============================================================================
//  Reading Strings
// ============================================================================

// Reads a quoted JSON string with escapes. Careful: this C does not know where the original gets rax from; the
// ELF uses the exact code.
int64 json_parse_string(uint8 *pointer_1) {
    uint64 current_json_parse_end;
    uint32 value_1, value_4;
    uint8 value_2, value_5;
    int value_3, value_6;
    uint8 *current_json_parse_cursor;
    uint8 *pointer_2;
    uint64 buffer_1[6];

    current_json_parse_end = json_parse_end;
    value_1 = -1;
    if (json_parse_cursor < (uint64)json_parse_end && *(uint8 *)json_parse_cursor == 34) {
        current_json_parse_cursor = (uint8 *)(json_parse_cursor + 1);
        json_parse_cursor = (int64)current_json_parse_cursor;
        if ((uint64)current_json_parse_cursor < json_parse_end) {
            pointer_2 = pointer_1;
            while (1) {
                value_2 = *current_json_parse_cursor;
                json_parse_cursor = (int64)(current_json_parse_cursor + 1);
                if (value_2 == 34) {
                    *pointer_2 = 0;
                    return (uint32)((uint32)pointer_2 - (uint32)pointer_1);
                }
                if (value_2 < 0x20u)
                    return value_1;
                if (value_2 != 92)
                    break;
                if ((uint64)(current_json_parse_cursor + 1) >= current_json_parse_end)
                    return value_1;
                json_parse_cursor = (int64)(current_json_parse_cursor + 2);
                value_3 = current_json_parse_cursor[1];
                value_4 = value_3;
                value_5 = __ROR1__(value_3 - 98, 1);
                if (value_5 <= 9u) {
                    value_6 = 837;
                    value_4 = value_3;
                    if (_bittest(&value_6, value_5))
                        value_4 = json_data_b0722c[value_5];
                }
                HIGH32(buffer_1[0]) = value_4;
                if (value_3 == 117) {
                    if ((uint32)json_parse_unicode_escape((int *)buffer_1 + 1))
                        return value_1;
                    value_4 = HIGH32(buffer_1[0]);
                    if ((HIGH32(buffer_1[0]) & 0xFFFFFC00) == 0xD800) {
                        if ((int64)(current_json_parse_end - json_parse_cursor) < 6)
                            return value_1;
                        if (*(uint8 *)json_parse_cursor != 92)
                            return value_1;
                        if (AT(uint8, json_parse_cursor, 1) != 117)
                            return value_1;
                        json_parse_cursor += 2;
                        if ((uint32)json_parse_unicode_escape((int *)buffer_1) || (uint32)(LOW32(buffer_1[0]) - 57344) < 0xFFFFFC00)
                            return value_1;
                        value_4 = (value_4 << 10) + LOW32(buffer_1[0]) - 56613888;
                        HIGH32(buffer_1[0]) = value_4;
                    LABEL_33:
                        *pointer_2 = (value_4 >> 18) | 0xF0;
                        pointer_2[1] = (HIGH32(buffer_1[0]) >> 12) & 0x3F | 0x80;
                        pointer_2[2] = (HIGH32(buffer_1[0]) >> 6) & 0x3F | 0x80;
                        pointer_2[3] = BYTE4(buffer_1[0]) & 0x3F | 0x80;
                        pointer_2 += 4;
                        goto LABEL_7;
                    }
                    if ((HIGH32(buffer_1[0]) & 0xFFFFFC00) == 0xDC00)
                        return value_1;
                } else if (!memchr("\"\\/bfnrt", value_3, 9u)) {
                    return value_1;
                }
                if (value_4 <= 0x7F) {
                    *pointer_2 = value_4;
                    goto LABEL_6;
                }
                if (value_4 > 0x7FF) {
                    if (value_4 > 0xFFFF)
                        goto LABEL_33;
                    *pointer_2 = (value_4 >> 12) | 0xE0;
                    pointer_2[1] = (HIGH32(buffer_1[0]) >> 6) & 0x3F | 0x80;
                    pointer_2[2] = BYTE4(buffer_1[0]) & 0x3F | 0x80;
                    pointer_2 += 3;
                } else {
                    *pointer_2 = (value_4 >> 6) | 0xC0;
                    pointer_2[1] = BYTE4(buffer_1[0]) & 0x3F | 0x80;
                    pointer_2 += 2;
                }
            LABEL_7:
                current_json_parse_cursor = (uint8 *)json_parse_cursor;
                if (json_parse_cursor >= current_json_parse_end)
                    return value_1;
            }
            *pointer_2 = value_2;
        LABEL_6:
            ++pointer_2;
            goto LABEL_7;
        }
    }
    return value_1;
}

// Reads the hex digits of a unicode escape.
int64 json_parse_unicode_escape(int *pointer_1) {
    int64 result;
    uint64 current_json_parse_end;
    int value_1, value_2, value_3, value_4, value_5, value_6, value_7, value_8, value_9, value_10, value_11, value_12, value_13, value_14;
    uint8 *current_json_parse_cursor;

    *pointer_1 = 0;
    result = 0xFFFFFFFFLL;
    current_json_parse_cursor = (uint8 *)json_parse_cursor;
    current_json_parse_end = json_parse_end;
    if (json_parse_cursor < (uint64)json_parse_end) {
        value_1 = *(uint8 *)json_parse_cursor;
        value_2 = value_1 - 48;
        if ((uint32)(value_1 - 48) >= 0xA) {
            value_3 = value_1 | 0x20;
            if ((uint32)(value_3 - 97) > 5)
                return result;
            value_2 = value_3 - 87;
        }
        *pointer_1 = value_2;
        json_parse_cursor = (int64)(current_json_parse_cursor + 1);
        if ((uint64)(current_json_parse_cursor + 1) < current_json_parse_end) {
            value_4 = current_json_parse_cursor[1];
            value_5 = value_4 - 48;
            if ((uint32)(value_4 - 48) >= 0xA) {
                value_6 = value_4 | 0x20;
                if ((uint32)(value_6 - 97) > 5)
                    return result;
                value_5 = value_6 - 87;
            }
            value_7 = value_5 | (16 * value_2);
            *pointer_1 = value_7;
            json_parse_cursor = (int64)(current_json_parse_cursor + 2);
            if ((uint64)(current_json_parse_cursor + 2) < current_json_parse_end) {
                value_8 = current_json_parse_cursor[2];
                value_9 = value_8 - 48;
                if ((uint32)(value_8 - 48) >= 0xA) {
                    value_10 = value_8 | 0x20;
                    if ((uint32)(value_10 - 97) > 5)
                        return result;
                    value_9 = value_10 - 87;
                }
                value_11 = value_9 | (16 * value_7);
                *pointer_1 = value_11;
                json_parse_cursor = (int64)(current_json_parse_cursor + 3);
                if ((uint64)(current_json_parse_cursor + 3) < current_json_parse_end) {
                    value_12 = current_json_parse_cursor[3];
                    value_13 = value_12 - 48;
                    if ((uint32)(value_12 - 48) >= 0xA) {
                        value_14 = value_12 | 0x20;
                        if ((uint32)(value_14 - 97) > 5)
                            return result;
                        value_13 = value_14 - 87;
                    }
                    result = 0;
                    *pointer_1 = value_13 | (16 * value_11);
                    json_parse_cursor = (int64)(current_json_parse_cursor + 4);
                }
            }
        }
    }
    return result;
}

// Walks an info.json text and picks out wanted string fields.
void parse_song_info_json(uint8 *pointer_1, int64 arg_1, uint128 *pointer_2, uint128 *pointer_3) {
    int value_1, value_3;
    int64 value_2;
    uint64 value_4, value_5;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7;
    Vec256 vector_1, vector_2, vector_3, vector_4;
    uint8 *json_string;
    uint8 *pointer_4;
    uint8 *current_json_string;
    uint8 *pointer_5;
    uint8 *pointer_6;
    uint128 *pointer_7;
    uint128 *pointer_8;
    uint8 buffer_1[7];

    pointer_8 = pointer_3;
    if (arg_1) {
        json_string = pointer_1;
        value_1 = 0;
        value_2 = 0x100002600LL;
        pointer_4 = &pointer_1[arg_1];
        do {
            value_3 = *json_string++;
            if ((value_3 & 0xFFFFFFDF) == 0x5D) {
                --value_1;
            } else if ((value_3 & 0xFFFFFFDF) == 0x5B) {
                ++value_1;
            } else if ((uint8)value_3 == 34) {
                json_string = (uint8 *)read_json_string(json_string, pointer_4, buffer_1, 8);
                if (!json_string)
                    return;
                if (json_string < pointer_4) {
                    current_json_string = json_string;
                    while (1) {
                        value_4 = *current_json_string;
                        if (value_4 > 0x20 || !_bittest64(&value_2, value_4))
                            break;
                        if (++current_json_string >= pointer_4)
                            goto LABEL_4;
                    }
                    if (value_1 == 1) {
                        value_1 = 1;
                        if ((uint8)value_4 == 58 && (!(*(uint32 *)buffer_1 ^ 0x6C746974 | *(uint16 *)&buffer_1[4] ^ 0x65) ||
                                                     !(*(uint32 *)buffer_1 ^ 0x69747261 | *(uint32 *)&buffer_1[3] ^ 0x747369))) {
                            pointer_5 = current_json_string + 1;
                            if (current_json_string + 1 < pointer_4) {
                                do {
                                    pointer_6 = pointer_5;
                                    value_5 = *pointer_5;
                                    if (value_5 > 0x22)
                                        break;
                                    if (!_bittest64(&value_2, value_5)) {
                                        if (value_5 != 34)
                                            break;
                                        json_string = (uint8 *)read_json_string(current_json_string + 2, pointer_4, &vector_1, 128);
                                        if (json_string) {
                                            if (LOW8(vector_1.m256_f32[0])) {
                                                wide_1 = *(uint128 *)vector_1.m256_f32;
                                                wide_2 = *(uint128 *)&vector_1.m256_f32[4];
                                                wide_3 = *(uint128 *)vector_2.m256_f32;
                                                wide_4 = *(uint128 *)&vector_2.m256_f32[4];
                                                wide_5 = *(uint128 *)vector_3.m256_f32;
                                                wide_6 = *(uint128 *)&vector_3.m256_f32[4];
                                                wide_7 = *(uint128 *)&vector_4.m256_f32[4];
                                                pointer_7 = pointer_8;
                                                if (buffer_1[0] == 116)
                                                    pointer_7 = pointer_2;
                                                pointer_7[6] = *(uint128 *)vector_4.m256_f32;
                                                pointer_7[7] = wide_7;
                                                pointer_7[4] = wide_5;
                                                pointer_7[5] = wide_6;
                                                pointer_7[2] = wide_3;
                                                pointer_7[3] = wide_4;
                                                *pointer_7 = wide_1;
                                                pointer_7[1] = wide_2;
                                            }
                                            break;
                                        }
                                        return;
                                    }
                                    pointer_5 = pointer_6 + 1;
                                    current_json_string = pointer_6;
                                } while (pointer_6 + 1 < pointer_4);
                            }
                        }
                    }
                }
            }
        LABEL_4:;
        } while (json_string < pointer_4);
    }
}

// Reads a quoted JSON string with escapes into a buffer.
uint8 *read_json_string(uint8 *pointer_1, uint64 arg_1, char *text_1, uint64 arg_2) {
    uint64 value_2, value_4, value_5, value_9, value_11, value_43, value_44;
    int value_3, value_7, value_8, value_10, value_17, value_19, value_20, value_21, value_22, value_23, value_24, value_25, value_26,
        value_27;
    int value_28, value_29, value_30, value_31, value_32, value_33, value_34, value_35, value_36, value_37, value_38, value_39, value_40,
        value_41;
    int value_42;
    uint32 value_6, value_15, value_18;
    char value_13, value_14, value_45;
    int64 value_16, value_46;
    uint8 *__ptr32 *value_1;
    uint8 *result;
    uint8 *pointer_2;
    uint8 *pointer_3;
    char *text_2;
    char *text_3;
    uint8 *__ptr32 *value_12;
    uint8 src[44];

    result = 0;
    if ((uint64)pointer_1 >= arg_1)
        return result;
    pointer_2 = pointer_1;
    value_2 = arg_1;
    value_3 = 0;
    value_4 = 0;
    while (1) {
        value_6 = *pointer_2;
        if (value_6 == 34)
            break;
        pointer_3 = pointer_2 + 1;
        if (value_6 == 92) {
            if ((uint64)pointer_3 >= value_2)
                return result;
            value_6 = pointer_2[1];
            pointer_3 = pointer_2 + 2;
            switch (pointer_2[1]) {
            case '"':
            case '/':
            case '\\':
                break;
            case 'b':
            case 'f':
            case 'n':
            case 'r':
            case 't':
                goto LABEL_14;
            case 'u':
                if ((int64)(value_2 - (uint64)pointer_3) < 4)
                    return result;
                value_7 = (char)*pointer_3;
                if ((uint8)(value_7 - 48) > 9u) {
                    value_19 = value_7 | 0x20;
                    if ((uint32)(value_19 - 97) > 5)
                        return result;
                    value_8 = value_19 - 87;
                } else {
                    value_8 = value_7 - 48;
                }
                value_20 = (char)pointer_2[3];
                if ((uint8)(pointer_2[3] - 48) >= 0xAu) {
                    value_22 = value_20 | 0x20;
                    if ((uint32)(value_22 - 97) >= 6)
                        return result;
                    value_21 = value_22 - 87;
                } else {
                    value_21 = value_20 - 48;
                }
                value_23 = (char)pointer_2[4];
                if ((uint8)(pointer_2[4] - 48) >= 0xAu) {
                    value_25 = value_23 | 0x20;
                    if ((uint32)(value_25 - 97) >= 6)
                        return result;
                    value_24 = value_25 - 87;
                } else {
                    value_24 = value_23 - 48;
                }
                value_26 = (char)pointer_2[5];
                if ((uint8)(pointer_2[5] - 48) >= 0xAu) {
                    value_28 = value_26 | 0x20;
                    if ((uint32)(value_28 - 97) >= 6)
                        return result;
                    value_27 = value_28 - 87;
                } else {
                    value_27 = value_26 - 48;
                }
                value_29 = value_24 + 16 * value_21;
                pointer_3 = pointer_2 + 6;
                value_6 = value_27 + 16 * ((value_8 << 8) + value_29);
                if ((value_6 & 0xFFFFFC00) != 0xD800 || (int64)(value_2 - (uint64)pointer_3) < 6 || *pointer_3 != 92 ||
                    pointer_2[7] != 117 || (int64)(value_2 - (uint64)(pointer_2 + 8)) < 4)
                    goto LABEL_48;
                value_30 = (char)pointer_2[8];
                if ((uint8)(pointer_2[8] - 48) > 9u) {
                    value_32 = value_30 | 0x20;
                    if ((uint32)(value_32 - 97) > 5)
                        goto LABEL_48;
                    value_31 = value_32 - 87;
                } else {
                    value_31 = value_30 - 48;
                }
                value_33 = (char)pointer_2[9];
                if ((uint8)(pointer_2[9] - 48) >= 0xAu) {
                    value_35 = value_33 | 0x20;
                    if ((uint32)(value_35 - 97) >= 6)
                        goto LABEL_48;
                    value_34 = value_35 - 87;
                } else {
                    value_34 = value_33 - 48;
                }
                value_36 = (char)pointer_2[10];
                if ((uint8)(pointer_2[10] - 48) >= 0xAu) {
                    value_38 = value_36 | 0x20;
                    if ((uint32)(value_38 - 97) >= 6)
                        goto LABEL_48;
                    value_37 = value_38 - 87;
                } else {
                    value_37 = value_36 - 48;
                }
                value_39 = (char)pointer_2[11];
                if ((uint8)(pointer_2[11] - 48) >= 0xAu) {
                    value_41 = value_39 | 0x20;
                    result = 0;
                    value_1 = jpt_F3770;
                    if ((uint32)(value_41 - 97) >= 6)
                        goto LABEL_48;
                    value_40 = value_41 - 87;
                } else {
                    value_40 = value_39 - 48;
                    result = 0;
                    value_1 = jpt_F3770;
                }
                value_42 = value_40 + 16 * ((value_31 << 8) + value_37 + 16 * value_34);
                if ((value_42 & 0xFFFFFC00) == 0xDC00) {
                    value_6 = (value_6 << 10) + value_42 - 56613888;
                    pointer_3 = pointer_2 + 12;
                    break;
                }
            LABEL_48:
                if ((value_6 & 0xFFFFF800) == 0xD800)
                    value_6 = 63;
                break;
            default:
                return result;
            }
        } else if ((value_6 & 0x80u) != 0) {
            goto LABEL_15;
        }
        if (value_6 < 0x20 || value_6 == 127) {
        LABEL_14:
            LOW8(value_6) = 32;
        } else if (value_6 >= 0x80) {
            value_13 = 18;
            value_9 = 4LL - (value_6 < 0x10000);
            if (value_6 < 0x10000)
                value_13 = 12;
            value_14 = (16 * (value_6 >= 0x10000)) | 0xE0;
            if (value_6 < 0x800) {
                value_13 = 6;
                value_14 = -64;
            }
            value_15 = value_6 >> value_13;
            if (value_6 < 0x800)
                value_9 = 2;
            src[0] = value_14 | value_15;
            value_16 = 1;
            value_17 = 6 * value_9 - 12;
            do {
                value_18 = value_6 >> value_17;
                value_17 -= 6;
                src[value_16++] = value_18 & 0x3F | 0x80;
            } while (value_9 != value_16);
            goto LABEL_16;
        }
    LABEL_15:
        value_9 = 1;
        src[0] = value_6;
    LABEL_16:
        pointer_2 = pointer_3;
        value_10 = 1;
        if (value_3 || (value_5 = value_9 + value_4, value_9 + value_4 >= arg_2)) {
            value_5 = value_4;
        } else {
            text_2 = &text_1[value_4];
            text_3 = text_1;
            value_11 = arg_2;
            value_12 = value_1;
            memcpy(text_2, src, value_9);
            value_1 = value_12;
            text_1 = text_3;
            value_2 = arg_1;
            arg_2 = value_11;
            result = 0;
            value_10 = 0;
        }
        value_3 = value_10;
        value_4 = value_5;
        if ((uint64)pointer_2 >= value_2)
            return result;
    }
    if (value_4) {
        value_43 = value_4 - 1;
        while (1) {
            value_44 = value_43;
            if (value_43-- == 0)
                break;
            value_45 = text_1[value_44];
            if (value_45 >= -64)
                goto LABEL_76;
        }
        value_45 = *text_1;
    LABEL_76:
        value_46 = 1;
        if (value_45 < 0) {
            value_46 = 4;
            if ((uint8)value_45 <= 0xEFu)
                value_46 = 2 - (((uint8)value_45 < 0xE0u) - 1LL);
        }
        if (value_44 + value_46 > value_4)
            value_4 = value_44;
    } else {
        value_4 = 0;
    }
    text_1[value_4] = 0;
    return pointer_2 + 1;
}

// ============================================================================
//  Built Again For Game 1.003.001
// ============================================================================

// Reads a quoted JSON string with escapes. Careful: this C does not know where the original gets rax from; the
// ELF uses the exact code.
int64 json_parse_string_a5950(uint8 *pointer_1) {
    uint64 current_json_parse_end_v1003;
    uint32 value_1, value_4;
    uint8 value_2, value_5;
    int value_3, value_6;
    uint8 *current_json_parse_cursor_v1003;
    uint8 *pointer_2;
    uint64 buffer_1[6];

    current_json_parse_end_v1003 = json_parse_end_v1003;
    value_1 = -1;
    if (json_parse_cursor_v1003 < (uint64)json_parse_end_v1003 && *(uint8 *)json_parse_cursor_v1003 == 34) {
        current_json_parse_cursor_v1003 = (uint8 *)(json_parse_cursor_v1003 + 1);
        json_parse_cursor_v1003 = (int64)current_json_parse_cursor_v1003;
        if ((uint64)current_json_parse_cursor_v1003 < json_parse_end_v1003) {
            pointer_2 = pointer_1;
            while (1) {
                value_2 = *current_json_parse_cursor_v1003;
                json_parse_cursor_v1003 = (int64)(current_json_parse_cursor_v1003 + 1);
                if (value_2 == 34) {
                    *pointer_2 = 0;
                    return (uint32)((uint32)pointer_2 - (uint32)pointer_1);
                }
                if (value_2 < 0x20u)
                    return value_1;
                if (value_2 != 92)
                    break;
                if ((uint64)(current_json_parse_cursor_v1003 + 1) >= current_json_parse_end_v1003)
                    return value_1;
                json_parse_cursor_v1003 = (int64)(current_json_parse_cursor_v1003 + 2);
                value_3 = current_json_parse_cursor_v1003[1];
                value_4 = value_3;
                value_5 = __ROR1__(value_3 - 98, 1);
                if (value_5 <= 9u) {
                    value_6 = 837;
                    value_4 = value_3;
                    if (_bittest(&value_6, value_5))
                        value_4 = json_data_b4cecc[value_5];
                }
                HIGH32(buffer_1[0]) = value_4;
                if (value_3 == 117) {
                    if ((uint32)json_parse_unicode_escape_a5bf0((int *)buffer_1 + 1))
                        return value_1;
                    value_4 = HIGH32(buffer_1[0]);
                    if ((HIGH32(buffer_1[0]) & 0xFFFFFC00) == 0xD800) {
                        if ((int64)(current_json_parse_end_v1003 - json_parse_cursor_v1003) < 6)
                            return value_1;
                        if (*(uint8 *)json_parse_cursor_v1003 != 92)
                            return value_1;
                        if (AT(uint8, json_parse_cursor_v1003, 1) != 117)
                            return value_1;
                        json_parse_cursor_v1003 += 2;
                        if ((uint32)json_parse_unicode_escape_a5bf0((int *)buffer_1) || (uint32)(LOW32(buffer_1[0]) - 57344) < 0xFFFFFC00)
                            return value_1;
                        value_4 = (value_4 << 10) + LOW32(buffer_1[0]) - 56613888;
                        HIGH32(buffer_1[0]) = value_4;
                    LABEL_33:
                        *pointer_2 = (value_4 >> 18) | 0xF0;
                        pointer_2[1] = (HIGH32(buffer_1[0]) >> 12) & 0x3F | 0x80;
                        pointer_2[2] = (HIGH32(buffer_1[0]) >> 6) & 0x3F | 0x80;
                        pointer_2[3] = BYTE4(buffer_1[0]) & 0x3F | 0x80;
                        pointer_2 += 4;
                        goto LABEL_7;
                    }
                    if ((HIGH32(buffer_1[0]) & 0xFFFFFC00) == 0xDC00)
                        return value_1;
                } else if (!memchr("\"\\/bfnrt", value_3, 9u)) {
                    return value_1;
                }
                if (value_4 <= 0x7F) {
                    *pointer_2 = value_4;
                    goto LABEL_6;
                }
                if (value_4 > 0x7FF) {
                    if (value_4 > 0xFFFF)
                        goto LABEL_33;
                    *pointer_2 = (value_4 >> 12) | 0xE0;
                    pointer_2[1] = (HIGH32(buffer_1[0]) >> 6) & 0x3F | 0x80;
                    pointer_2[2] = BYTE4(buffer_1[0]) & 0x3F | 0x80;
                    pointer_2 += 3;
                } else {
                    *pointer_2 = (value_4 >> 6) | 0xC0;
                    pointer_2[1] = BYTE4(buffer_1[0]) & 0x3F | 0x80;
                    pointer_2 += 2;
                }
            LABEL_7:
                current_json_parse_cursor_v1003 = (uint8 *)json_parse_cursor_v1003;
                if (json_parse_cursor_v1003 >= current_json_parse_end_v1003)
                    return value_1;
            }
            *pointer_2 = value_2;
        LABEL_6:
            ++pointer_2;
            goto LABEL_7;
        }
    }
    return value_1;
}

// Reads the hex digits of a unicode escape.
int64 json_parse_unicode_escape_a5bf0(int *pointer_1) {
    int64 result;
    uint64 current_json_parse_end_v1003;
    int value_1, value_2, value_3, value_4, value_5, value_6, value_7, value_8, value_9, value_10, value_11, value_12, value_13, value_14;
    uint8 *current_json_parse_cursor_v1003;

    *pointer_1 = 0;
    result = 0xFFFFFFFFLL;
    current_json_parse_cursor_v1003 = (uint8 *)json_parse_cursor_v1003;
    current_json_parse_end_v1003 = json_parse_end_v1003;
    if (json_parse_cursor_v1003 < (uint64)json_parse_end_v1003) {
        value_1 = *(uint8 *)json_parse_cursor_v1003;
        value_2 = value_1 - 48;
        if ((uint32)(value_1 - 48) >= 0xA) {
            value_3 = value_1 | 0x20;
            if ((uint32)(value_3 - 97) > 5)
                return result;
            value_2 = value_3 - 87;
        }
        *pointer_1 = value_2;
        json_parse_cursor_v1003 = (int64)(current_json_parse_cursor_v1003 + 1);
        if ((uint64)(current_json_parse_cursor_v1003 + 1) < current_json_parse_end_v1003) {
            value_4 = current_json_parse_cursor_v1003[1];
            value_5 = value_4 - 48;
            if ((uint32)(value_4 - 48) >= 0xA) {
                value_6 = value_4 | 0x20;
                if ((uint32)(value_6 - 97) > 5)
                    return result;
                value_5 = value_6 - 87;
            }
            value_7 = value_5 | (16 * value_2);
            *pointer_1 = value_7;
            json_parse_cursor_v1003 = (int64)(current_json_parse_cursor_v1003 + 2);
            if ((uint64)(current_json_parse_cursor_v1003 + 2) < current_json_parse_end_v1003) {
                value_8 = current_json_parse_cursor_v1003[2];
                value_9 = value_8 - 48;
                if ((uint32)(value_8 - 48) >= 0xA) {
                    value_10 = value_8 | 0x20;
                    if ((uint32)(value_10 - 97) > 5)
                        return result;
                    value_9 = value_10 - 87;
                }
                value_11 = value_9 | (16 * value_7);
                *pointer_1 = value_11;
                json_parse_cursor_v1003 = (int64)(current_json_parse_cursor_v1003 + 3);
                if ((uint64)(current_json_parse_cursor_v1003 + 3) < current_json_parse_end_v1003) {
                    value_12 = current_json_parse_cursor_v1003[3];
                    value_13 = value_12 - 48;
                    if ((uint32)(value_12 - 48) >= 0xA) {
                        value_14 = value_12 | 0x20;
                        if ((uint32)(value_14 - 97) > 5)
                            return result;
                        value_13 = value_14 - 87;
                    }
                    result = 0;
                    *pointer_1 = value_13 | (16 * value_11);
                    json_parse_cursor_v1003 = (int64)(current_json_parse_cursor_v1003 + 4);
                }
            }
        }
    }
    return result;
}

// Parses a JSON object and collects its members, reporting line and column on errors.
int64 json_index_object_af430(uint8 *pointer_1, uint64 arg_1, int64 arg_2, uint32 *pointer_2, int64 arg_3, uint32 *pointer_3,
                              int *pointer_4) {
    int64 value_1, result, value_3, value_10, value_18;
    uint64 value_2, value_4, value_6, value_7, value_8, value_9, value_13, value_15, value_19;
    uint32 value_5, value_12, value_17;
    int json_parse_string_2, current_json_parse_cursor_v1003_3, json_skip_value_2, value_11, value_14, value_16, json_parse_string_3,
        current_json_parse_cursor_v1003_4;
    uint8 *pointer_5;
    uint8 *pointer_6;
    uint8 *current_json_parse_cursor_v1003;
    uint8 *current_json_parse_cursor_v1003_2;
    uint8 *pointer_7;
    uint8 *pointer_8;
    uint8 *pointer_9;
    uint32 *pointer_10;

    pointer_5 = pointer_1;
    pointer_6 = &pointer_1[arg_1];
    *pointer_2 = 0;
    json_parse_cursor_v1003 = (int64)pointer_1;
    json_parse_end_v1003 = (int64)&pointer_1[arg_1];
    if (arg_1 < 3 || *(uint16 *)pointer_1 ^ 0xBBEF | pointer_1[2] ^ 0xBF) {
        if (pointer_1 >= pointer_6)
            goto LABEL_10;
    } else {
        pointer_1 += 3;
        json_parse_cursor_v1003 = (int64)(pointer_5 + 3);
        if (pointer_5 + 3 >= pointer_6)
            goto LABEL_10;
    }
    value_1 = 0x100002600LL;
    while (1) {
        value_2 = *pointer_1;
        if (value_2 > 0x20 || !_bittest64(&value_1, value_2))
            break;
        json_parse_cursor_v1003 = (int64)++pointer_1;
        if (pointer_1 == pointer_6)
            return 0;
    }
LABEL_10:
    result = 0;
    if (pointer_1 >= pointer_6)
        return result;
    current_json_parse_cursor_v1003 = pointer_1 + 1;
    json_parse_cursor_v1003 = (int64)(pointer_1 + 1);
    if (*pointer_1 != 123)
        goto LABEL_60;
    value_3 = 0x100002600LL;
    value_19 = arg_1;
    pointer_10 = pointer_3;
    if (current_json_parse_cursor_v1003 < pointer_6) {
        while (1) {
            value_4 = *current_json_parse_cursor_v1003;
            if (value_4 > 0x20 || !_bittest64(&value_3, value_4))
                break;
            json_parse_cursor_v1003 = (int64)++current_json_parse_cursor_v1003;
            if (current_json_parse_cursor_v1003 == pointer_6) {
                current_json_parse_cursor_v1003 = pointer_6;
                goto LABEL_19;
            }
        }
    }
    if (current_json_parse_cursor_v1003 >= pointer_6 || *current_json_parse_cursor_v1003 != 125) {
    LABEL_19:
        value_5 = 0;
        current_json_parse_cursor_v1003_2 = current_json_parse_cursor_v1003;
        value_18 = arg_3;
        if (current_json_parse_cursor_v1003 >= pointer_6)
            goto LABEL_23;
        do {
        LABEL_20:
            value_6 = *current_json_parse_cursor_v1003_2;
            if (value_6 > 0x20)
                break;
            if (!_bittest64(&value_3, value_6))
                break;
            json_parse_cursor_v1003 = (int64)++current_json_parse_cursor_v1003_2;
        } while (current_json_parse_cursor_v1003_2 != pointer_6);
        while (1) {
        LABEL_23:
            value_17 = value_5;
            pointer_9 = (uint8 *)(arg_3 + value_5);
            json_parse_string_2 = json_parse_string_a5950(pointer_9);
            current_json_parse_cursor_v1003_3 = json_parse_cursor_v1003;
            if (json_parse_string_2 < 0) {
                current_json_parse_cursor_v1003 = (uint8 *)json_parse_cursor_v1003;
                goto LABEL_59;
            }
            current_json_parse_cursor_v1003 = (uint8 *)json_parse_cursor_v1003;
            if (json_parse_cursor_v1003 < (uint64)pointer_6) {
                current_json_parse_cursor_v1003 = (uint8 *)json_parse_cursor_v1003;
                do {
                    value_7 = *current_json_parse_cursor_v1003;
                    if (value_7 > 0x20)
                        break;
                    if (!_bittest64(&value_3, value_7))
                        break;
                    json_parse_cursor_v1003 = (int64)++current_json_parse_cursor_v1003;
                } while (current_json_parse_cursor_v1003 != pointer_6);
            }
            if (current_json_parse_cursor_v1003 >= pointer_6)
                goto LABEL_59;
            pointer_7 = current_json_parse_cursor_v1003 + 1;
            json_parse_cursor_v1003 = (int64)(current_json_parse_cursor_v1003 + 1);
            if (*current_json_parse_cursor_v1003 != 58) {
                ++current_json_parse_cursor_v1003;
                goto LABEL_59;
            }
            json_parse_string_3 = json_parse_string_2;
            current_json_parse_cursor_v1003_4 = current_json_parse_cursor_v1003_3;
            if (pointer_7 < pointer_6) {
                do {
                    value_8 = *pointer_7;
                    if (value_8 > 0x20)
                        break;
                    if (!_bittest64(&value_3, value_8))
                        break;
                    json_parse_cursor_v1003 = (int64)++pointer_7;
                } while (pointer_7 != pointer_6);
            }
            json_skip_value_2 = json_skip_value_af7f0();
            current_json_parse_cursor_v1003 = (uint8 *)json_parse_cursor_v1003;
            if (json_skip_value_2)
                goto LABEL_59;
            value_9 = (uint32)*pointer_2;
            if (value_9 <= 0x3FF) {
                value_10 = 5 * value_9;
                value_11 = json_parse_cursor_v1003 - (uint32)pointer_7;
                *(uint64 *)(arg_2 + 8 * value_10) = pointer_9;
                *(uint64 *)(arg_2 + 8 * value_10 + 8) = current_json_parse_cursor_v1003_2;
                *(uint64 *)(arg_2 + 8 * value_10 + 16) = pointer_7;
                *(uint32 *)(arg_2 + 8 * value_10 + 24) = json_parse_string_3;
                *(uint32 *)(arg_2 + 8 * value_10 + 28) = current_json_parse_cursor_v1003_4 - (uint32)current_json_parse_cursor_v1003_2;
                *(uint32 *)(arg_2 + 8 * value_10 + 32) = value_11;
                *(uint32 *)(arg_2 + 8 * value_10 + 36) = value_9;
                ++*pointer_2;
            }
            if (current_json_parse_cursor_v1003 >= pointer_6) {
                arg_3 = value_18;
                value_12 = value_17;
            } else {
                arg_3 = value_18;
                value_12 = value_17;
                do {
                    value_13 = *current_json_parse_cursor_v1003;
                    if (value_13 > 0x20)
                        break;
                    if (!_bittest64(&value_3, value_13))
                        break;
                    json_parse_cursor_v1003 = (int64)++current_json_parse_cursor_v1003;
                } while (current_json_parse_cursor_v1003 != pointer_6);
            }
            if (current_json_parse_cursor_v1003 >= pointer_6)
                goto LABEL_59;
            value_14 = *current_json_parse_cursor_v1003;
            if (value_14 != 44)
                break;
            value_5 = value_12 + json_parse_string_3 + 1;
            json_parse_cursor_v1003 = (int64)(current_json_parse_cursor_v1003 + 1);
            current_json_parse_cursor_v1003_2 = current_json_parse_cursor_v1003 + 1;
            if (current_json_parse_cursor_v1003 + 1 < pointer_6)
                goto LABEL_20;
        }
        if (value_14 == 125)
            goto LABEL_50;
    LABEL_59:
        pointer_3 = pointer_10;
        arg_1 = value_19;
        goto LABEL_60;
    }
LABEL_50:
    ++current_json_parse_cursor_v1003;
    result = 0;
    json_parse_cursor_v1003 = (int64)current_json_parse_cursor_v1003;
    if (current_json_parse_cursor_v1003 < pointer_6) {
        while (1) {
            value_15 = *current_json_parse_cursor_v1003;
            if (value_15 > 0x20 || !_bittest64(&value_3, value_15))
                break;
            json_parse_cursor_v1003 = (int64)++current_json_parse_cursor_v1003;
            if (current_json_parse_cursor_v1003 == pointer_6)
                return result;
        }
    }
    pointer_3 = pointer_10;
    arg_1 = value_19;
    if (current_json_parse_cursor_v1003 < pointer_6) {
    LABEL_60:
        result = 4294967210LL;
        *pointer_3 = 1;
        *pointer_4 = 1;
        if (arg_1 && pointer_5 < current_json_parse_cursor_v1003) {
            pointer_8 = pointer_5 + 1;
            value_16 = 1;
            do {
                if (*(pointer_8 - 1) == 10) {
                    ++*pointer_3;
                    value_16 = 1;
                } else {
                    ++value_16;
                }
                *pointer_4 = value_16;
                if (pointer_8 >= current_json_parse_cursor_v1003)
                    break;
            } while (pointer_8++ < pointer_6);
        }
    }
    return result;
}

// Sort callback ordering members by key and then by position.
int64 compare_json_keys_af7b0(int64 arg_1, int64 arg_2) {
    int64 result;
    uint32 value_1;

    result = strcmp(*(uint64 *)arg_1, *(uint64 *)arg_2);
    if (!(uint32)result) {
        value_1 = AT(uint32, arg_2, 36);
        result = 0xFFFFFFFFLL;
        if (AT(uint32, arg_1, 36) <= value_1)
            return AT(uint32, arg_1, 36) < value_1;
    }
    return result;
}

// Skips over one JSON value of any kind.
int64 json_skip_value_af7f0() {
    int64 current_json_parse_cursor_v1003, value_3, value_10, value_11, current_json_parse_end_v1003_2, value_12;
    uint64 current_json_parse_end_v1003, value_4, value_6, value_7, value_8, value_9, current_json_parse_cursor_v1003_4, value_13;
    uint32 value_1;
    int value_2, value_14;
    char value_5;
    uint8 *current_json_parse_cursor_v1003_2;
    uint8 *current_json_parse_cursor_v1003_3;
    uint8 *pointer_1;
    uint8 *pointer_2;
    uint8 *current_json_parse_cursor_v1003_5;
    uint8 *pointer_3;
    uint8 *current_json_parse_end_v1003_3;

    current_json_parse_cursor_v1003 = json_parse_cursor_v1003;
    current_json_parse_end_v1003 = json_parse_end_v1003;
    value_1 = -1;
    if (json_parse_cursor_v1003 >= (uint64)json_parse_end_v1003)
        return value_1;
    value_2 = *(uint8 *)json_parse_cursor_v1003;
    if (value_2 == 34)
        return (uint32)((int)json_parse_string_a5950(json_string_scratch_v1003) >> 31);
    if ((value_2 | 0x20) != 0x7B) {
        if ((uint64)(json_parse_end_v1003 - json_parse_cursor_v1003) >= 4) {
            value_10 = 4;
            if (*(uint32 *)json_parse_cursor_v1003 != 1702195828) {
                if (json_parse_end_v1003 - json_parse_cursor_v1003 == 4 ||
                    *(uint32 *)json_parse_cursor_v1003 ^ 0x736C6166 | AT(uint8, json_parse_cursor_v1003, 4) ^ 0x65) {
                    if (*(uint32 *)json_parse_cursor_v1003 != 1819047278)
                        goto LABEL_40;
                } else {
                    value_10 = 5;
                }
            }
            json_parse_cursor_v1003 += value_10;
            return 0;
        }
    LABEL_40:
        current_json_parse_cursor_v1003_4 = json_parse_cursor_v1003;
        if (value_2 == 45)
            current_json_parse_cursor_v1003_4 = ++json_parse_cursor_v1003;
        if (current_json_parse_cursor_v1003_4 >= json_parse_end_v1003) {
        LABEL_56:
            json_parse_cursor_v1003 = current_json_parse_cursor_v1003;
            return value_1;
        }
        current_json_parse_cursor_v1003_5 = (uint8 *)current_json_parse_cursor_v1003_4;
        value_11 = json_parse_end_v1003 - current_json_parse_cursor_v1003_4;
        current_json_parse_end_v1003_2 = json_parse_end_v1003;
        while ((uint8)(*current_json_parse_cursor_v1003_5 - 48) <= 9u) {
            ++current_json_parse_cursor_v1003_5;
            --value_11;
            json_parse_cursor_v1003 = (int64)current_json_parse_cursor_v1003_5;
            if (current_json_parse_cursor_v1003_5 == (uint8 *)json_parse_end_v1003) {
                current_json_parse_cursor_v1003_5 = (uint8 *)json_parse_end_v1003;
                goto LABEL_61;
            }
        }
        if (current_json_parse_cursor_v1003_5 == (uint8 *)current_json_parse_cursor_v1003_4)
            goto LABEL_56;
        if (*current_json_parse_cursor_v1003_5 == 46) {
            current_json_parse_cursor_v1003 = (int64)(current_json_parse_cursor_v1003_5 + 1);
            if ((uint64)(current_json_parse_cursor_v1003_5 + 1) >= json_parse_end_v1003)
                goto LABEL_56;
            value_12 = 1;
            while ((uint8)(current_json_parse_cursor_v1003_5[value_12] - 48) <= 9u) {
                value_13 = (uint64)&current_json_parse_cursor_v1003_5[++value_12];
                if (value_13 >= json_parse_end_v1003) {
                    value_12 = value_11;
                    current_json_parse_cursor_v1003_5 = (uint8 *)json_parse_end_v1003;
                    goto LABEL_60;
                }
            }
            current_json_parse_cursor_v1003_5 += value_12;
            current_json_parse_end_v1003_2 = (int64)current_json_parse_cursor_v1003_5;
        LABEL_60:
            json_parse_cursor_v1003 = current_json_parse_end_v1003_2;
            if (value_12 == 1)
                return value_1;
        }
    LABEL_61:
        if ((uint64)current_json_parse_cursor_v1003_5 < json_parse_end_v1003 && (*current_json_parse_cursor_v1003_5 & 0xDF) == 0x45) {
            pointer_3 = current_json_parse_cursor_v1003_5 + 1;
            json_parse_cursor_v1003 = (int64)(current_json_parse_cursor_v1003_5 + 1);
            if ((uint64)(current_json_parse_cursor_v1003_5 + 1) < json_parse_end_v1003) {
                value_14 = *pointer_3;
                if (value_14 == 45 || value_14 == 43) {
                    pointer_3 = current_json_parse_cursor_v1003_5 + 2;
                    json_parse_cursor_v1003 = (int64)(current_json_parse_cursor_v1003_5 + 2);
                }
            }
            if ((uint64)pointer_3 >= json_parse_end_v1003)
                return value_1;
            current_json_parse_end_v1003_3 = pointer_3;
            while ((uint8)(*current_json_parse_end_v1003_3 - 48) <= 9u) {
                json_parse_cursor_v1003 = (int64)++current_json_parse_end_v1003_3;
                if (current_json_parse_end_v1003_3 == (uint8 *)json_parse_end_v1003) {
                    current_json_parse_end_v1003_3 = (uint8 *)json_parse_end_v1003;
                    break;
                }
            }
            if (current_json_parse_end_v1003_3 == pointer_3)
                return value_1;
        }
        return 0;
    }
    value_3 = 0x100002600LL;
    current_json_parse_cursor_v1003_2 = (uint8 *)(json_parse_cursor_v1003 + 1);
    json_parse_cursor_v1003 = (int64)current_json_parse_cursor_v1003_2;
    if ((uint64)current_json_parse_cursor_v1003_2 < json_parse_end_v1003) {
        do {
            value_4 = (uint8)*current_json_parse_cursor_v1003_2;
            if (value_4 > 0x20)
                break;
            if (!_bittest64(&value_3, value_4))
                break;
            json_parse_cursor_v1003 = (int64)++current_json_parse_cursor_v1003_2;
        } while (current_json_parse_cursor_v1003_2 != (uint8 *)json_parse_end_v1003);
    }
    value_5 = (32 * (value_2 == 123)) | 0x5D;
    if ((uint64)current_json_parse_cursor_v1003_2 < json_parse_end_v1003 && *current_json_parse_cursor_v1003_2 == value_5)
        goto LABEL_48;
    while (1) {
        if (value_2 == 123) {
            if ((int)json_parse_string_a5950(json_string_scratch_v1003) < 0)
                return value_1;
            current_json_parse_cursor_v1003_3 = (uint8 *)json_parse_cursor_v1003;
            if (json_parse_cursor_v1003 < current_json_parse_end_v1003) {
                do {
                    value_6 = (uint8)*current_json_parse_cursor_v1003_3;
                    if (value_6 > 0x20)
                        break;
                    if (!_bittest64(&value_3, value_6))
                        break;
                    json_parse_cursor_v1003 = (int64)++current_json_parse_cursor_v1003_3;
                } while (current_json_parse_cursor_v1003_3 != (uint8 *)current_json_parse_end_v1003);
            }
            if ((uint64)current_json_parse_cursor_v1003_3 >= current_json_parse_end_v1003)
                return value_1;
            pointer_1 = current_json_parse_cursor_v1003_3 + 1;
            json_parse_cursor_v1003 = (int64)(current_json_parse_cursor_v1003_3 + 1);
            if (*current_json_parse_cursor_v1003_3 != 58)
                return value_1;
            if ((uint64)pointer_1 < current_json_parse_end_v1003) {
                do {
                    value_7 = *pointer_1;
                    if (value_7 > 0x20)
                        break;
                    if (!_bittest64(&value_3, value_7))
                        break;
                    json_parse_cursor_v1003 = (int64)++pointer_1;
                } while (pointer_1 != (uint8 *)current_json_parse_end_v1003);
            }
        }
        if ((uint32)json_skip_value_af7f0())
            return value_1;
        current_json_parse_cursor_v1003_2 = (uint8 *)json_parse_cursor_v1003;
        if (json_parse_cursor_v1003 < current_json_parse_end_v1003) {
            do {
                value_8 = (uint8)*current_json_parse_cursor_v1003_2;
                if (value_8 > 0x20)
                    break;
                if (!_bittest64(&value_3, value_8))
                    break;
                json_parse_cursor_v1003 = (int64)++current_json_parse_cursor_v1003_2;
            } while (current_json_parse_cursor_v1003_2 != (uint8 *)current_json_parse_end_v1003);
        }
        if ((uint64)current_json_parse_cursor_v1003_2 >= current_json_parse_end_v1003)
            return value_1;
        if (*current_json_parse_cursor_v1003_2 != 44)
            break;
        pointer_2 = current_json_parse_cursor_v1003_2 + 1;
        json_parse_cursor_v1003 = (int64)pointer_2;
        if ((uint64)pointer_2 < current_json_parse_end_v1003) {
            do {
                value_9 = *pointer_2;
                if (value_9 > 0x20)
                    break;
                if (!_bittest64(&value_3, value_9))
                    break;
                json_parse_cursor_v1003 = (int64)++pointer_2;
            } while (pointer_2 != (uint8 *)current_json_parse_end_v1003);
        }
    }
    if (*current_json_parse_cursor_v1003_2 == value_5) {
    LABEL_48:
        json_parse_cursor_v1003 = (int64)(current_json_parse_cursor_v1003_2 + 1);
        return 0;
    }
    return value_1;
}

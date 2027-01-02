// ============================================================================
//  Xml
//  Reads and writes the XML of saved files and cleans the names in them.
//
//  In this file:
//    Reading XML                                  7
//    Writing XML                                  2
//    Safe Names                                   2
//    Built Again For Game 1.003.001               11
// ============================================================================

#include "functions.h"

// ============================================================================
//  Reading XML
// ============================================================================

// Copies an XML attribute value while decoding entities.
void xml_decode_entities(int64 arg_1, uint64 arg_2, int64 arg_3) {
    int64 value_1, value_4, value_7, value_8, value_17;
    uint64 value_2, value_5, value_6, value_9, value_11, value_12, value_13, value_14, value_15, value_16;
    char value_3, value_18, value_19, value_20, value_21;
    int value_10;
    char *text;
    char *text_1;
    char *text_2;
    char *text_3;
    char *text_4;
    char *endptr;

    if (arg_2) {
        value_1 = 0;
        value_2 = 0;
        value_17 = arg_1;
        value_15 = arg_2;
        value_14 = arg_1 + arg_2;
        while (1) {
            value_3 = AT(uint8, arg_1, value_2);
            value_4 = 1;
            value_18 = 0;
            if (value_3 == 38)
                break;
        LABEL_22:
            if (value_3 != 0 && (uint64)value_1 < 0xFF) {
                text_2 = &value_18;
                value_11 = value_1;
                do {
                    value_1 = value_11 + 1;
                    if ((uint8)value_3 < 0x21u)
                        value_3 = 32;
                    AT(uint8, arg_3, value_11) = value_3;
                    value_3 = *text_2;
                    if (!*text_2)
                        break;
                    ++text_2;
                } while (value_11++ < 0xFE);
            }
            value_2 += value_4;
            if (value_2 >= arg_2 || value_1 >= 255)
                goto LABEL_47;
        }
        value_5 = arg_1 + value_2;
        value_6 = arg_2 + ~value_2;
        if (value_6 >= 4) {
            if (AT(uint32, value_5, 1) == 997223777) {
                value_7 = 4;
                value_8 = 5;
                text = "amp;&";
            LABEL_21:
                value_3 = text[value_7];
                value_4 = value_8;
                goto LABEL_22;
            }
        } else if (value_6 != 3) {
            goto LABEL_13;
        }
        value_7 = 3;
        value_8 = 4;
        if (AT(uint16, value_5, 1) ^ 0x746C | AT(uint8, value_5, 3) ^ 0x3B) {
            text = "gt;>";
            if (AT(uint16, value_5, 1) ^ 0x7467 | AT(uint8, value_5, 3) ^ 0x3B) {
                if (value_6 < 5)
                    goto LABEL_13;
                value_8 = 6;
                value_7 = 5;
                if (AT(uint32, value_5, 1) ^ 0x746F7571 | AT(uint8, value_5, 5) ^ 0x3B) {
                    text = "apos;'";
                    if (AT(uint32, value_5, 1) ^ 0x736F7061 | AT(uint8, value_5, 5) ^ 0x3B) {
                    LABEL_13:
                        value_3 = 38;
                        if (value_2 + 1 < arg_2 && *(uint8 *)(arg_1 + value_2 + 1) == 35) {
                            value_9 = value_2 + 2;
                            value_16 = arg_1 + value_2;
                            if (value_2 + 2 >= arg_2) {
                                text_1 = (char *)(value_5 + 2);
                                value_10 = 10;
                            } else {
                                value_10 = 10;
                                if ((AT(uint8, arg_1, value_9) & 0xDF) == 0x58)
                                    value_10 = 16;
                                text_1 = (char *)(value_5 + ((AT(uint8, arg_1, value_9) & 0xDF) == 88) + 2);
                            }
                            value_12 = strtoul(text_1, &endptr, value_10);
                            value_3 = 38;
                            value_4 = 1;
                            if (endptr > text_1 && (uint64)endptr < value_14) {
                                arg_2 = value_15;
                                if (*endptr == 59) {
                                    arg_1 = value_17;
                                    if (value_12 - 1 <= 0x10FFFE) {
                                        if (value_12 > 0x7F) {
                                            value_13 = value_16;
                                            if (value_12 > 0x7FF) {
                                                if (value_12 > 0xFFFF) {
                                                    value_3 = ((uint32)value_12 >> 18) | 0xF0;
                                                    value_18 = ((uint32)value_12 >> 12) & 0x3F | 0x80;
                                                    value_19 = ((uint32)value_12 >> 6) & 0x3F | 0x80;
                                                    value_20 = value_12 & 0x3F | 0x80;
                                                    text_3 = &value_21;
                                                } else {
                                                    value_3 = ((uint32)value_12 >> 12) | 0xE0;
                                                    value_18 = ((uint32)value_12 >> 6) & 0x3F | 0x80;
                                                    value_19 = value_12 & 0x3F | 0x80;
                                                    text_3 = &value_20;
                                                }
                                            } else {
                                                value_3 = ((uint32)value_12 >> 6) | 0xC0;
                                                value_18 = value_12 & 0x3F | 0x80;
                                                text_3 = &value_19;
                                            }
                                        } else {
                                            value_13 = value_16;
                                            value_3 = value_12;
                                            text_3 = &value_18;
                                        }
                                        text_4 = &endptr[-value_13];
                                        *text_3 = 0;
                                        value_4 = (int64)(text_4 + 1);
                                    }
                                } else {
                                    arg_1 = value_17;
                                }
                            } else {
                                arg_1 = value_17;
                                arg_2 = value_15;
                            }
                        }
                        goto LABEL_22;
                    }
                } else {
                    text = "quot;\"";
                }
            }
        } else {
            text = "lt;<";
        }
        goto LABEL_21;
    }
    value_1 = 0;
LABEL_47:
    AT(uint8, arg_3, value_1) = 0;
}

// Reads the next attribute or the end of a tag.
int64 xml_next_attribute(int64 text, uint64 arg_1, uint64 *pointer_1, uint64 *pointer_2, uint64 *pointer_3, int64 arg_2,
                         uint32 *pointer_4) {
    uint64 value_1, value_3, value_5, i, value_7, value_9, value_11;
    int64 result, value_6, value_10, value_12, value_13;
    int value_2, value_4, value_8;
    uint64 *pointer_5;
    uint64 *pointer_6;
    uint64 *pointer_7;

    value_1 = *pointer_1;
    result = 0xFFFFFFFFLL;
    if (*pointer_1 < arg_1) {
        while (1) {
            value_2 = AT(uint8, text, value_1);
            if (!AT(uint8, text, value_1) || (uint8)value_2 > 0x3Fu || ((1LL << value_2) & 0x100002601LL) == 0)
                break;
            if (arg_1 == ++value_1)
                return result;
        }
        if (arg_1 - value_1 >= 2 && AT(uint16, text, value_1) == 15919) {
            result = 0;
            *pointer_1 = value_1 + 2;
            *pointer_4 = 1;
        } else if (value_2 == 62) {
            result = 0;
            *pointer_1 = value_1 + 1;
            *pointer_4 = 0;
        } else {
            *pointer_2 = value_1;
            value_3 = value_1;
            if (arg_1 <= value_1) {
            LABEL_18:
                *pointer_3 = value_3 - value_1;
                if (value_3 < arg_1) {
                    for (i = value_3 + 1;; ++i) {
                        value_8 = *(uint8 *)(text + i - 1);
                        if (value_8 != 32 && value_8 != 9)
                            break;
                        value_7 = i - arg_1 + 1;
                        if (value_7 == 1)
                            return result;
                    }
                    if (value_3 != value_1 && (uint8)value_8 == 61 && i < arg_1) {
                        value_9 = i + 2;
                        while (2) {
                            switch (*(uint8 *)(text + value_9 - 2)) {
                            case 9:
                            case 0x20:
                                if (value_9++ - 1 < arg_1)
                                    continue;
                                break;
                            case 0x22:
                            case 0x27:
                                if (value_9 - 1 < arg_1) {
                                    value_10 = 2;
                                    while (*(uint8 *)(value_9 + text + value_10 - 3) != *(uint8 *)(text + value_9 - 2)) {
                                        value_11 = value_9 + value_10++ - 2;
                                        if (value_11 >= arg_1)
                                            return result;
                                    }
                                    value_12 = text + value_9 - 1;
                                    pointer_5 = pointer_1;
                                    xml_decode_entities(value_12, value_10 - 2, arg_2);
                                    *pointer_5 = value_9 + value_10 - 2;
                                    result = 1;
                                }
                                break;
                            default:
                                return result;
                            }
                            break;
                        }
                    }
                }
            } else {
                value_3 = value_1;
                pointer_7 = pointer_3;
                value_13 = arg_2;
                pointer_6 = pointer_1;
                do {
                    value_4 = AT(uint8, text, value_3);
                    if (!isalnum(value_4)) {
                        value_5 = (uint32)(value_4 - 45);
                        if ((uint32)value_5 > 0x32 || (value_6 = 0x4000000002001LL, !_bittest64(&value_6, value_5))) {
                            pointer_1 = pointer_6;
                            arg_2 = value_13;
                            pointer_3 = pointer_7;
                            result = 0xFFFFFFFFLL;
                            goto LABEL_18;
                        }
                    }
                    ++value_3;
                } while (value_3 < arg_1);
                *pointer_7 = arg_1 - value_1;
                return 0xFFFFFFFFLL;
            }
        }
    }
    return result;
}

// Parses a decimal or hex number with an upper limit.
int64 xml_parse_unsigned(void *pointer_1, uint64 arg_1, int64 arg_2) {
    char value_1;
    uint32 value_2;
    int value_3;
    uint64 value_4;
    char *text_1;
    char *i;
    char *endptr;

    text_1 = (char *)pointer_1 - 1;
    do
        value_1 = *++text_1;
    while (value_1 == 32);
    value_2 = 0;
    if ((uint8)(value_1 - 48) <= 9u) {
        *__error() = 0;
        value_3 = 10;
        if (*text_1 == 48 && (text_1[1] & 0xDF) == 0x58)
            value_3 = 16;
        value_4 = strtoull(text_1, &endptr, value_3);
        for (i = endptr; *i == 32; ++i)
            ;
        if (!*i && !*__error() && value_4 <= arg_2) {
            value_2 = 1;
            *(uint64 *)arg_1 = value_4;
        }
    }
    return value_2;
}

// Reads true or false text and sets or clears a flag bit.
int64 xml_parse_flag(void *pointer_1, char arg_1, int arg_2, int64 arg_3) {
    int value_1, value_4;
    char value_2, value_6;
    bool value_3, value_5;
    int64 result;

    value_1 = arg_3;
    value_2 = arg_2;
    value_3 = !strcasecmp((char *)pointer_1, "true") || *(uint8 *)pointer_1 == 49 && *((uint8 *)pointer_1 + 1) == 0;
    value_4 = value_3;
    if (!strcasecmp((char *)pointer_1, "false"))
        goto LABEL_11;
    result = 0;
    value_5 = 0;
    if (*(uint8 *)pointer_1 == 48)
        value_5 = *((uint8 *)pointer_1 + 1) == 0;
    if (value_4 || value_5) {
    LABEL_11:
        if (value_1 == value_4)
            value_6 = *(uint8 *)arg_1 & ~value_2;
        else
            value_6 = *(uint8 *)arg_1 | value_2;
        result = 1;
        *(uint8 *)arg_1 = value_6;
    }
    return result;
}

// Parses a finite floating point number.
int64 xml_parse_float(char *nptr, float *pointer_1) {
    uint32 value_1;
    float amount_1;
    char *i;
    char *endptr;

    value_1 = 0;
    if (*nptr) {
        if (!strchr(nptr, 120) && !strchr(nptr, 88)) {
            *__error() = 0;
            amount_1 = strtof(nptr, &endptr);
            for (i = endptr; *i == 32; ++i)
                ;
            if (!*i && !*__error() && AS_FLOAT(LOW32(amount_1) & 0x7FFFFFFF) <= 3.4e38) {
                value_1 = 1;
                *pointer_1 = amount_1;
            }
        }
    }
    return value_1;
}

// Returns a model hash from a number or by hashing the name. Careful: this C does not know where the original
// gets rax from; the ELF uses the exact code.
uint64 parse_model_hash(uint8 *pointer_1) {
    char value_1;
    int value_2, value_6;
    uint64 value_3, value_4, result;
    uint8 value_5;
    uint32 value_7;
    uint8 *pointer_2;
    char *i;
    uint8 *pointer_3;
    char *endptr;

    pointer_2 = pointer_1 - 1;
    do
        value_1 = *++pointer_2;
    while (value_1 == 32);
    if ((uint8)(value_1 - 48) > 9u)
        goto LABEL_13;
    *__error() = 0;
    value_2 = 10;
    if (*pointer_2 == 48 && (pointer_2[1] & 0xDF) == 0x58)
        value_2 = 16;
    value_3 = strtoull((char *)pointer_2, &endptr, value_2);
    for (i = endptr; *i == 32; ++i)
        ;
    if (*i || (value_4 = value_3, *__error()) || (result = value_4, HIGH32(value_4))) {
    LABEL_13:
        value_5 = *pointer_1;
        if (*pointer_1) {
            pointer_3 = pointer_1 + 1;
            value_6 = 0;
            do {
                value_7 = 1025 * (value_6 + (uint8)tolower(value_5));
                value_5 = *pointer_3++;
                value_6 = value_7 ^ (value_7 >> 6);
            } while (value_5);
            return 32769 * ((9 * value_6) ^ ((uint32)(9 * value_6) >> 11));
        } else {
            return 0;
        }
    }
    return result;
}

// Finds the place of the name value in a file's root element.
int64 find_xml_name_attribute(uint64 arg_1, uint32 arg_2, uint64 *pointer_1, uint64 *pointer_2) {
    uint64 value_1, value_2, value_3, value_5, value_6, value_10, value_12, value_13, value_16, value_17, value_18, value_21;
    int64 value_4, result, value_9, value_11, value_14, value_19, value_20;
    int value_7, attribute, value_15;
    uint8 value_8;
    uint8 *current_xml_read_buffer;
    uint8 *current_xml_read_buffer_2;
    uint8 *pointer_3;
    uint8 *pointer_4;
    uint64 *pointer_5;
    uint8 buffer_1[264];
    void *s2;
    uint64 *pointer_6;
    uint64 *pointer_7;
    uint32 buffer_2[11];

    value_1 = arg_1;
    s2 = (void *)data_a35e90[5 * arg_2 + 1];
    value_2 = strlen((char *)s2);
    buffer_2[0] = 0;
    if (!arg_1)
        return 0;
    pointer_7 = pointer_1;
    value_3 = value_2;
    value_4 = 0;
    current_xml_read_buffer = xml_read_buffer;
    pointer_6 = pointer_2;
    value_18 = arg_1;
    value_5 = value_2 + 1;
    while (1) {
        while (1) {
            value_6 = value_1 - value_4;
            if (value_1 - value_4 >= 4) {
                if (*(uint32 *)&current_xml_read_buffer[value_4] == 757932348) {
                    result = 0;
                    if (value_4 + 4 >= value_1)
                        return result;
                    value_11 = (int64)&current_xml_read_buffer[value_4 + 4];
                    value_9 = -7 - value_4;
                    value_12 = value_1 - 4 - value_4;
                    while (value_12 < 3 || *(uint16 *)value_11 ^ 0x2D2D | AT(uint8, value_11, 2) ^ 0x3E) {
                        --value_9;
                        ++value_11;
                        if (!--value_12)
                            return result;
                    }
                    goto LABEL_27;
                }
            } else if (value_6 < 2) {
                break;
            }
            if (*(uint16 *)&current_xml_read_buffer[value_4] != 16188)
                break;
            result = 0;
            if (value_4 + 2 >= value_1)
                return result;
            pointer_4 = &current_xml_read_buffer[value_4 + 2];
            value_9 = -4 - value_4;
            value_10 = value_1 - 2 - value_4;
            while (value_10 < 2 || *(uint16 *)pointer_4 != 15935) {
                --value_9;
                ++pointer_4;
                if (!--value_10)
                    return result;
            }
        LABEL_27:
            value_4 = -value_9;
            if (-value_9 >= value_1)
                return 0;
        }
        if (current_xml_read_buffer[value_4] == 60 && value_6 > value_5) {
            current_xml_read_buffer_2 = current_xml_read_buffer;
            pointer_3 = &current_xml_read_buffer[value_4 + 1];
            value_7 = memcmp(pointer_3, s2, value_3);
            current_xml_read_buffer = current_xml_read_buffer_2;
            value_1 = value_18;
            if (!value_7) {
                value_8 = pointer_3[value_3];
                if (value_8) {
                    if (value_8 <= 0x3Fu && ((1LL << value_8) & 0x4000800100002601LL) != 0)
                        break;
                }
            }
        }
        if (++value_4 >= value_1)
            return 0;
    }
    value_21 = value_4 + value_5;
    attribute = xml_next_attribute((uint32)xml_read_buffer, value_18, (uint32)&value_21, (uint32)&value_19, (uint32)&value_20,
                                   (uint32)buffer_1, buffer_2);
    if (attribute <= 0) {
    LABEL_44:
        pointer_5 = pointer_7;
        if (!(buffer_2[0] | attribute)) {
            value_16 = value_21 - 1;
            *pointer_6 = value_21 - 1;
            *pointer_5 = value_16;
            return 2;
        }
        return 0;
    }
    while (value_20 != 4 || *(uint32 *)&((uint8 *)&xml_read_buffer)[value_19] != 1701667182) {
        attribute = xml_next_attribute((uint32)xml_read_buffer, value_1, (uint32)&value_21, (uint32)&value_19, (uint32)&value_20,
                                       (uint32)buffer_1, buffer_2);
        if (attribute <= 0)
            goto LABEL_44;
    }
    result = 0;
    if (value_19 + 4 < value_1) {
        value_13 = value_19 + 5;
        while (1) {
            value_15 = ((uint8 *)&xml_read_buffer)[value_13 - 1];
            if (value_15 != 32 && value_15 != 9)
                break;
            value_14 = 4 - value_1 + value_13++ + 1;
            if (value_14 == 5)
                return result;
        }
        if ((uint8)value_15 == 61 && value_13 < value_1) {
            while (2) {
                switch (((uint8 *)&xml_read_buffer)[value_13]) {
                case 9u:
                case 0x20u:
                    if (++value_13 < value_1)
                        continue;
                    break;
                case 0x22u:
                case 0x27u:
                    value_17 = value_21;
                    if (value_21) {
                        if (((uint8 *)&xml_read_buffer)[value_21 - 1] == ((uint8 *)&xml_read_buffer)[value_13]) {
                            *pointer_7 = value_13;
                            *pointer_6 = value_17;
                            result = 1;
                        }
                    }
                    break;
                default:
                    return result;
                }
                break;
            }
        }
    }
    return result;
}

// ============================================================================
//  Writing XML
// ============================================================================

// Appends text with XML special characters escaped.
char *xml_escape_text(char *dest, char *text_1) {
    char value_1;
    char *result;
    char *text_2;
    char *text;

    result = dest;
    while (2) {
        value_1 = *text_1;
        switch (*text_1) {
        case '"':
            text_2 = result;
            text = "&quot;";
            goto LABEL_3;
        case '#':
        case '$':
        case '%':
        case '\'':
        case '(':
        case ')':
        case '*':
        case '+':
        case ',':
        case '-':
        case '.':
        case '/':
        case '0':
        case '1':
        case '2':
        case '3':
        case '4':
        case '5':
        case '6':
        case '7':
        case '8':
        case '9':
        case ':':
        case ';':
        case '=':
            goto LABEL_9;
        case '&':
            text_2 = result;
            text = "&amp;";
            goto LABEL_3;
        case '<':
            text_2 = result;
            text = "&lt;";
            goto LABEL_3;
        case '>':
            text_2 = result;
            text = "&gt;";
        LABEL_3:
            result = (char *)stpcpy(text_2, text);
            ++text_1;
            continue;
        default:
            if (*text_1) {
            LABEL_9:
                if ((uint8)value_1 < 0x21u)
                    value_1 = 32;
                ++text_1;
                *result++ = value_1;
                continue;
            }
            return result;
        }
    }
}

// Writes the XML declaration and root tag with escaped name and author.
#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/loader/xml.s.
int64 write_xml_record_header(void) {
    int value_1;
    char value_2;
    char *text_1;
    char *text_2;
    char *text_3;
    char *text;

    value_1 = sprintf(xml_output_buffer,
                      "<?xml version=\"1.0\" encoding=\"UTF-8\"?>\n"
                      "<!-- Leonida %s (XML_COMMUNITY.md). Share it: copy this file into /data/leonida/xml/%s/ -->\n"
                      "<%s version=\"1\"",
                      *((char **)&data_a35e90 + 5 * (uint8)spooner_file_kind + 3), *((char **)&data_a35e90 + 5 * (uint8)spooner_file_kind),
                      *((char **)&data_a35e90 + 5 * (uint8)spooner_file_kind + 1));
    text_1 = (char *)stpcpy(&((char *)&xml_output_buffer)[value_1], " name=\"");
    text_2 = dest;
    while (1) {
        value_2 = *text_2;
        switch (*text_2) {
        case '"':
            text_3 = text_1;
            text = "&quot;";
            goto LABEL_3;
        case '#':
        case '$':
        case '%':
        case '\'':
        case '(':
        case ')':
        case '*':
        case '+':
        case ',':
        case '-':
        case '.':
        case '/':
        case '0':
        case '1':
        case '2':
        case '3':
        case '4':
        case '5':
        case '6':
        case '7':
        case '8':
        case '9':
        case ':':
        case ';':
        case '=':
            goto LABEL_9;
        case '&':
            text_3 = text_1;
            text = "&amp;";
            goto LABEL_3;
        case '<':
            text_3 = text_1;
            text = "&lt;";
            goto LABEL_3;
        case '>':
            text_3 = text_1;
            text = "&gt;";
        LABEL_3:
            text_1 = (char *)stpcpy(text_3, text);
            ++text_2;
            break;
        default:
            if (!*text_2) {
                stpcpy(text_1, "\" author=\"");
                JUMPOUT(0x40F3F);
            }
        LABEL_9:
            if ((uint8)value_2 < 0x21u)
                value_2 = 32;
            ++text_2;
            *text_1++ = value_2;
            break;
        }
    }
}
#endif

// ============================================================================
//  Safe Names
// ============================================================================

// Cleans a UTF-8 name into a short fixed size field.
uint64 sanitize_display_name(uint128 *pointer_1, char *text_1) {
    uint64 result, value_3, value_4;
    char value_1, value_2, value_5, value_11;
    uint32 value_6, value_7;
    bool value_8, value_14;
    int value_9, value_10, value_12, value_13;

    *pointer_1 = 0u;
    pointer_1[1] = 0u;
    value_1 = *text_1;
    if (!*text_1)
        return result;
    result = 0;
    while (1) {
        value_2 = value_1;
        if (value_1 >= 0) {
            if (result >= 0x1F)
                return result;
            value_3 = result + 1;
            value_4 = 1;
        LABEL_8:
            value_5 = 32;
            if (value_1 != 127) {
                if ((uint8)value_1 < 0x21u)
                    value_2 = 32;
                value_5 = value_2;
            }
            *((uint8 *)pointer_1 + result) = value_5;
            goto LABEL_4;
        }
        value_6 = 1;
        if ((uint8)(value_1 + 62) >= 0x1Eu) {
            value_6 = 2;
            if ((value_1 & 0xF0) != 0xE0)
                value_6 = 4 - ((uint8)(value_1 + 16) < 5u);
        }
        value_7 = (uint8)value_1 & (0x3Fu >> value_6);
        if (value_6 != 4)
            break;
        value_8 = 1;
        value_6 = 0;
    LABEL_17:
        if (value_8) {
            value_9 = value_6;
        LABEL_19:
            value_3 = result + 1;
            if (result + 1 > 0x1F)
                return result;
            value_4 = (uint32)(value_9 + 1);
            *((uint8 *)pointer_1 + result) = 63;
            goto LABEL_4;
        }
        if (value_6 == 3) {
            value_9 = 3;
            if (value_7 - 1114112 < 0xFFF00000)
                goto LABEL_19;
        } else if (value_6 == 2) {
            value_9 = 2;
            if (value_7 < 0x800 || (value_7 & 0xFFFFF800) == 55296)
                goto LABEL_19;
        }
        value_3 = result + value_6 + 1;
        if (value_3 >= 0x20)
            return result;
        value_4 = value_6 + 1LL;
        if (!value_6)
            goto LABEL_8;
        memcpy((char *)pointer_1 + result, text_1, value_4);
    LABEL_4:
        value_1 = text_1[value_4];
        text_1 += value_4;
        result = value_3;
        if (!value_1)
            return result;
    }
    value_10 = 1;
    while (1) {
        value_11 = text_1[value_10];
        if (!value_11)
            return result;
        value_12 = value_11 & 0xC0;
        value_13 = (value_7 << 6) | value_11 & 0x3F;
        value_14 = value_12 == 128;
        value_8 = value_12 != 128;
        if (!value_14) {
            value_6 = 0;
            goto LABEL_17;
        }
        value_7 = value_13;
        if (++value_10 > value_6)
            goto LABEL_17;
    }
}

// Copies a name into 24 bytes, replacing odd characters.
void *copy_safe_short_name(int64 arg_1, int64 arg_2) {
    int64 value_1;
    int value_2;

    value_1 = 0;
    while (1) {
        value_2 = AT(char, arg_2, value_1);
        if (!AT(uint8, arg_2, value_1))
            break;
        if (!isalnum(AT(uint8, arg_2, value_1)) && !memchr("_.-", value_2, 4u))
            LOW8(value_2) = 95;
        *(uint8 *)(arg_1 + value_1++) = value_2;
        if (value_1 == 23) {
            LOW32(value_1) = 23;
            return memset((void *)((uint32)value_1 + arg_1), 0, 24 - (int)value_1);
        }
    }
    return memset((void *)((uint32)value_1 + arg_1), 0, 24 - (int)value_1);
}

// ============================================================================
//  Built Again For Game 1.003.001
// ============================================================================

// Cleans a UTF-8 name into a short fixed size field.
uint64 sanitize_display_name_a64e0(uint128 *pointer_1, char *text_1) {
    uint64 result, value_3, value_4;
    char value_1, value_2, value_5, value_11;
    uint32 value_6, value_7;
    bool value_8, value_14;
    int value_9, value_10, value_12, value_13;

    *pointer_1 = 0u;
    pointer_1[1] = 0u;
    value_1 = *text_1;
    if (!*text_1)
        return result;
    result = 0;
    while (1) {
        value_2 = value_1;
        if (value_1 >= 0) {
            if (result >= 0x1F)
                return result;
            value_3 = result + 1;
            value_4 = 1;
        LABEL_8:
            value_5 = 32;
            if (value_1 != 127) {
                if ((uint8)value_1 < 0x21u)
                    value_2 = 32;
                value_5 = value_2;
            }
            *((uint8 *)pointer_1 + result) = value_5;
            goto LABEL_4;
        }
        value_6 = 1;
        if ((uint8)(value_1 + 62) >= 0x1Eu) {
            value_6 = 2;
            if ((value_1 & 0xF0) != 0xE0)
                value_6 = 4 - ((uint8)(value_1 + 16) < 5u);
        }
        value_7 = (uint8)value_1 & (0x3Fu >> value_6);
        if (value_6 != 4)
            break;
        value_8 = 1;
        value_6 = 0;
    LABEL_17:
        if (value_8) {
            value_9 = value_6;
        LABEL_19:
            value_3 = result + 1;
            if (result + 1 > 0x1F)
                return result;
            value_4 = (uint32)(value_9 + 1);
            *((uint8 *)pointer_1 + result) = 63;
            goto LABEL_4;
        }
        if (value_6 == 3) {
            value_9 = 3;
            if (value_7 - 1114112 < 0xFFF00000)
                goto LABEL_19;
        } else if (value_6 == 2) {
            value_9 = 2;
            if (value_7 < 0x800 || (value_7 & 0xFFFFF800) == 55296)
                goto LABEL_19;
        }
        value_3 = result + value_6 + 1;
        if (value_3 >= 0x20)
            return result;
        value_4 = value_6 + 1LL;
        if (!value_6)
            goto LABEL_8;
        memcpy((char *)pointer_1 + result, text_1, value_4);
    LABEL_4:
        value_1 = text_1[value_4];
        text_1 += value_4;
        result = value_3;
        if (!value_1)
            return result;
    }
    value_10 = 1;
    while (1) {
        value_11 = text_1[value_10];
        if (!value_11)
            return result;
        value_12 = value_11 & 0xC0;
        value_13 = (value_7 << 6) | value_11 & 0x3F;
        value_14 = value_12 == 128;
        value_8 = value_12 != 128;
        if (!value_14) {
            value_6 = 0;
            goto LABEL_17;
        }
        value_7 = value_13;
        if (++value_10 > value_6)
            goto LABEL_17;
    }
}

// Copies an XML attribute value while decoding entities.
void xml_decode_entities_a73c0(int64 arg_1, uint64 arg_2, int64 arg_3) {
    int64 value_1, value_4, value_7, value_8, value_17;
    uint64 value_2, value_5, value_6, value_9, value_11, value_12, value_13, value_14, value_15, value_16;
    char value_3, value_18, value_19, value_20, value_21;
    int value_10;
    char *text;
    char *text_1;
    char *text_2;
    char *text_3;
    char *text_4;
    char *endptr;

    if (arg_2) {
        value_1 = 0;
        value_2 = 0;
        value_17 = arg_1;
        value_15 = arg_2;
        value_14 = arg_1 + arg_2;
        while (1) {
            value_3 = AT(uint8, arg_1, value_2);
            value_4 = 1;
            value_18 = 0;
            if (value_3 == 38)
                break;
        LABEL_22:
            if (value_3 != 0 && (uint64)value_1 < 0xFF) {
                text_2 = &value_18;
                value_11 = value_1;
                do {
                    value_1 = value_11 + 1;
                    if ((uint8)value_3 < 0x21u)
                        value_3 = 32;
                    AT(uint8, arg_3, value_11) = value_3;
                    value_3 = *text_2;
                    if (!*text_2)
                        break;
                    ++text_2;
                } while (value_11++ < 0xFE);
            }
            value_2 += value_4;
            if (value_2 >= arg_2 || value_1 >= 255)
                goto LABEL_47;
        }
        value_5 = arg_1 + value_2;
        value_6 = arg_2 + ~value_2;
        if (value_6 >= 4) {
            if (AT(uint32, value_5, 1) == 997223777) {
                value_7 = 4;
                value_8 = 5;
                text = "amp;&";
            LABEL_21:
                value_3 = text[value_7];
                value_4 = value_8;
                goto LABEL_22;
            }
        } else if (value_6 != 3) {
            goto LABEL_13;
        }
        value_7 = 3;
        value_8 = 4;
        if (AT(uint16, value_5, 1) ^ 0x746C | AT(uint8, value_5, 3) ^ 0x3B) {
            text = "gt;>";
            if (AT(uint16, value_5, 1) ^ 0x7467 | AT(uint8, value_5, 3) ^ 0x3B) {
                if (value_6 < 5)
                    goto LABEL_13;
                value_8 = 6;
                value_7 = 5;
                if (AT(uint32, value_5, 1) ^ 0x746F7571 | AT(uint8, value_5, 5) ^ 0x3B) {
                    text = "apos;'";
                    if (AT(uint32, value_5, 1) ^ 0x736F7061 | AT(uint8, value_5, 5) ^ 0x3B) {
                    LABEL_13:
                        value_3 = 38;
                        if (value_2 + 1 < arg_2 && *(uint8 *)(arg_1 + value_2 + 1) == 35) {
                            value_9 = value_2 + 2;
                            value_16 = arg_1 + value_2;
                            if (value_2 + 2 >= arg_2) {
                                text_1 = (char *)(value_5 + 2);
                                value_10 = 10;
                            } else {
                                value_10 = 10;
                                if ((AT(uint8, arg_1, value_9) & 0xDF) == 0x58)
                                    value_10 = 16;
                                text_1 = (char *)(value_5 + ((AT(uint8, arg_1, value_9) & 0xDF) == 88) + 2);
                            }
                            value_12 = strtoul(text_1, &endptr, value_10);
                            value_3 = 38;
                            value_4 = 1;
                            if (endptr > text_1 && (uint64)endptr < value_14) {
                                arg_2 = value_15;
                                if (*endptr == 59) {
                                    arg_1 = value_17;
                                    if (value_12 - 1 <= 0x10FFFE) {
                                        if (value_12 > 0x7F) {
                                            value_13 = value_16;
                                            if (value_12 > 0x7FF) {
                                                if (value_12 > 0xFFFF) {
                                                    value_3 = ((uint32)value_12 >> 18) | 0xF0;
                                                    value_18 = ((uint32)value_12 >> 12) & 0x3F | 0x80;
                                                    value_19 = ((uint32)value_12 >> 6) & 0x3F | 0x80;
                                                    value_20 = value_12 & 0x3F | 0x80;
                                                    text_3 = &value_21;
                                                } else {
                                                    value_3 = ((uint32)value_12 >> 12) | 0xE0;
                                                    value_18 = ((uint32)value_12 >> 6) & 0x3F | 0x80;
                                                    value_19 = value_12 & 0x3F | 0x80;
                                                    text_3 = &value_20;
                                                }
                                            } else {
                                                value_3 = ((uint32)value_12 >> 6) | 0xC0;
                                                value_18 = value_12 & 0x3F | 0x80;
                                                text_3 = &value_19;
                                            }
                                        } else {
                                            value_13 = value_16;
                                            value_3 = value_12;
                                            text_3 = &value_18;
                                        }
                                        text_4 = &endptr[-value_13];
                                        *text_3 = 0;
                                        value_4 = (int64)(text_4 + 1);
                                    }
                                } else {
                                    arg_1 = value_17;
                                }
                            } else {
                                arg_1 = value_17;
                                arg_2 = value_15;
                            }
                        }
                        goto LABEL_22;
                    }
                } else {
                    text = "quot;\"";
                }
            }
        } else {
            text = "lt;<";
        }
        goto LABEL_21;
    }
    value_1 = 0;
LABEL_47:
    AT(uint8, arg_3, value_1) = 0;
}

// Appends text with XML special characters escaped.
char *xml_escape_text_a77e0(char *dest, char *text_1) {
    char value_1;
    char *result;
    char *text_2;
    char *text;

    result = dest;
    while (2) {
        value_1 = *text_1;
        switch (*text_1) {
        case '"':
            text_2 = result;
            text = "&quot;";
            goto LABEL_3;
        case '#':
        case '$':
        case '%':
        case '\'':
        case '(':
        case ')':
        case '*':
        case '+':
        case ',':
        case '-':
        case '.':
        case '/':
        case '0':
        case '1':
        case '2':
        case '3':
        case '4':
        case '5':
        case '6':
        case '7':
        case '8':
        case '9':
        case ':':
        case ';':
        case '=':
            goto LABEL_9;
        case '&':
            text_2 = result;
            text = "&amp;";
            goto LABEL_3;
        case '<':
            text_2 = result;
            text = "&lt;";
            goto LABEL_3;
        case '>':
            text_2 = result;
            text = "&gt;";
        LABEL_3:
            result = (char *)stpcpy(text_2, text);
            ++text_1;
            continue;
        default:
            if (*text_1) {
            LABEL_9:
                if ((uint8)value_1 < 0x21u)
                    value_1 = 32;
                ++text_1;
                *result++ = value_1;
                continue;
            }
            return result;
        }
    }
}

// Reads the next attribute or the end of a tag.
int64 xml_next_attribute_ad110(int64 text, uint64 arg_1, uint64 *pointer_1, uint64 *pointer_2, uint64 *pointer_3, int64 arg_2,
                               uint32 *pointer_4) {
    uint64 value_1, value_3, value_5, i, value_7, value_9, value_11;
    int64 result, value_6, value_10, value_12, value_13;
    int value_2, value_4, value_8;
    uint64 *pointer_5;
    uint64 *pointer_6;
    uint64 *pointer_7;

    value_1 = *pointer_1;
    result = 0xFFFFFFFFLL;
    if (*pointer_1 < arg_1) {
        while (1) {
            value_2 = AT(uint8, text, value_1);
            if (!AT(uint8, text, value_1) || (uint8)value_2 > 0x3Fu || ((1LL << value_2) & 0x100002601LL) == 0)
                break;
            if (arg_1 == ++value_1)
                return result;
        }
        if (arg_1 - value_1 >= 2 && AT(uint16, text, value_1) == 15919) {
            result = 0;
            *pointer_1 = value_1 + 2;
            *pointer_4 = 1;
        } else if (value_2 == 62) {
            result = 0;
            *pointer_1 = value_1 + 1;
            *pointer_4 = 0;
        } else {
            *pointer_2 = value_1;
            value_3 = value_1;
            if (arg_1 <= value_1) {
            LABEL_18:
                *pointer_3 = value_3 - value_1;
                if (value_3 < arg_1) {
                    for (i = value_3 + 1;; ++i) {
                        value_8 = *(uint8 *)(text + i - 1);
                        if (value_8 != 32 && value_8 != 9)
                            break;
                        value_7 = i - arg_1 + 1;
                        if (value_7 == 1)
                            return result;
                    }
                    if (value_3 != value_1 && (uint8)value_8 == 61 && i < arg_1) {
                        value_9 = i + 2;
                        while (2) {
                            switch (*(uint8 *)(text + value_9 - 2)) {
                            case 9:
                            case 0x20:
                                if (value_9++ - 1 < arg_1)
                                    continue;
                                break;
                            case 0x22:
                            case 0x27:
                                if (value_9 - 1 < arg_1) {
                                    value_10 = 2;
                                    while (*(uint8 *)(value_9 + text + value_10 - 3) != *(uint8 *)(text + value_9 - 2)) {
                                        value_11 = value_9 + value_10++ - 2;
                                        if (value_11 >= arg_1)
                                            return result;
                                    }
                                    value_12 = text + value_9 - 1;
                                    pointer_5 = pointer_1;
                                    xml_decode_entities_a73c0(value_12, value_10 - 2, arg_2);
                                    *pointer_5 = value_9 + value_10 - 2;
                                    result = 1;
                                }
                                break;
                            default:
                                return result;
                            }
                            break;
                        }
                    }
                }
            } else {
                value_3 = value_1;
                pointer_7 = pointer_3;
                value_13 = arg_2;
                pointer_6 = pointer_1;
                do {
                    value_4 = AT(uint8, text, value_3);
                    if (!isalnum(value_4)) {
                        value_5 = (uint32)(value_4 - 45);
                        if ((uint32)value_5 > 0x32 || (value_6 = 0x4000000002001LL, !_bittest64(&value_6, value_5))) {
                            pointer_1 = pointer_6;
                            arg_2 = value_13;
                            pointer_3 = pointer_7;
                            result = 0xFFFFFFFFLL;
                            goto LABEL_18;
                        }
                    }
                    ++value_3;
                } while (value_3 < arg_1);
                *pointer_7 = arg_1 - value_1;
                return 0xFFFFFFFFLL;
            }
        }
    }
    return result;
}

// Parses a decimal or hex number with an upper limit.
int64 xml_parse_unsigned_ad330(void *pointer_1, uint64 arg_1, int64 arg_2) {
    char value_1;
    uint32 value_2;
    int value_3;
    uint64 value_4;
    char *text_1;
    char *i;
    char *endptr;

    text_1 = (char *)pointer_1 - 1;
    do
        value_1 = *++text_1;
    while (value_1 == 32);
    value_2 = 0;
    if ((uint8)(value_1 - 48) <= 9u) {
        *__error() = 0;
        value_3 = 10;
        if (*text_1 == 48 && (text_1[1] & 0xDF) == 0x58)
            value_3 = 16;
        value_4 = strtoull(text_1, &endptr, value_3);
        for (i = endptr; *i == 32; ++i)
            ;
        if (!*i && !*__error() && value_4 <= arg_2) {
            value_2 = 1;
            *(uint64 *)arg_1 = value_4;
        }
    }
    return value_2;
}

// Copies a name into 24 bytes, replacing odd characters.
void *copy_safe_short_name_ad3f0(int64 arg_1, int64 arg_2) {
    int64 value_1;
    int value_2;

    value_1 = 0;
    while (1) {
        value_2 = AT(char, arg_2, value_1);
        if (!AT(uint8, arg_2, value_1))
            break;
        if (!isalnum(AT(uint8, arg_2, value_1)) && !memchr("_.-", value_2, 4u))
            LOW8(value_2) = 95;
        *(uint8 *)(arg_1 + value_1++) = value_2;
        if (value_1 == 23) {
            LOW32(value_1) = 23;
            return memset((void *)((uint32)value_1 + arg_1), 0, 24 - (int)value_1);
        }
    }
    return memset((void *)((uint32)value_1 + arg_1), 0, 24 - (int)value_1);
}

// Reads true or false text and sets or clears a flag bit.
int64 xml_parse_flag_ad490(void *pointer_1, char arg_1, int arg_2, int64 arg_3) {
    int value_1, value_4;
    char value_2, value_6;
    bool value_3, value_5;
    int64 result;

    value_1 = arg_3;
    value_2 = arg_2;
    value_3 = !strcasecmp((char *)pointer_1, "true") || *(uint8 *)pointer_1 == 49 && *((uint8 *)pointer_1 + 1) == 0;
    value_4 = value_3;
    if (!strcasecmp((char *)pointer_1, "false"))
        goto LABEL_11;
    result = 0;
    value_5 = 0;
    if (*(uint8 *)pointer_1 == 48)
        value_5 = *((uint8 *)pointer_1 + 1) == 0;
    if (value_4 || value_5) {
    LABEL_11:
        if (value_1 == value_4)
            value_6 = *(uint8 *)arg_1 & ~value_2;
        else
            value_6 = *(uint8 *)arg_1 | value_2;
        result = 1;
        *(uint8 *)arg_1 = value_6;
    }
    return result;
}

// Parses a finite floating point number.
int64 xml_parse_float_ad530(char *nptr, float *pointer_1) {
    uint32 value_1;
    float amount_1;
    char *i;
    char *endptr;

    value_1 = 0;
    if (*nptr) {
        if (!strchr(nptr, 120) && !strchr(nptr, 88)) {
            *__error() = 0;
            amount_1 = strtof(nptr, &endptr);
            for (i = endptr; *i == 32; ++i)
                ;
            if (!*i && !*__error() && AS_FLOAT(LOW32(amount_1) & 0x7FFFFFFF) <= 3.4e38) {
                value_1 = 1;
                *pointer_1 = amount_1;
            }
        }
    }
    return value_1;
}

// Returns a model hash from a number or by hashing the name. Careful: this C does not know where the original
// gets rax from; the ELF uses the exact code.
uint64 parse_model_hash_ad600(uint8 *pointer_1) {
    char value_1;
    int value_2, value_6;
    uint64 value_3, value_4, result;
    uint8 value_5;
    uint32 value_7;
    uint8 *pointer_2;
    char *i;
    uint8 *pointer_3;
    char *endptr;

    pointer_2 = pointer_1 - 1;
    do
        value_1 = *++pointer_2;
    while (value_1 == 32);
    if ((uint8)(value_1 - 48) > 9u)
        goto LABEL_13;
    *__error() = 0;
    value_2 = 10;
    if (*pointer_2 == 48 && (pointer_2[1] & 0xDF) == 0x58)
        value_2 = 16;
    value_3 = strtoull((char *)pointer_2, &endptr, value_2);
    for (i = endptr; *i == 32; ++i)
        ;
    if (*i || (value_4 = value_3, *__error()) || (result = value_4, HIGH32(value_4))) {
    LABEL_13:
        value_5 = *pointer_1;
        if (*pointer_1) {
            pointer_3 = pointer_1 + 1;
            value_6 = 0;
            do {
                value_7 = 1025 * (value_6 + (uint8)tolower(value_5));
                value_5 = *pointer_3++;
                value_6 = value_7 ^ (value_7 >> 6);
            } while (value_5);
            return 32769 * ((9 * value_6) ^ ((uint32)(9 * value_6) >> 11));
        } else {
            return 0;
        }
    }
    return result;
}

// Builds the XML text of an outfit or item record with name, author and entries.
int64 build_simple_record_xml(void) {
    int value_1, value_6;
    char value_2, value_3, current_spooner_file_kind_v1003;
    uint64 value_4;
    int64 value_5;
    char *text_1;
    char *text_2;
    char *text_3;
    char *text;
    char *text_4;
    char *text_5;
    char *text_6;
    char *text_7;
    char *text_8;
    char *text_9;
    char *text_10;
    char *text_11;

    text_11 = (char *)*((uint64 *)&data_a39360 + 5 * (uint8)spooner_file_kind_v1003 + 1);
    value_1 = sprintf(xml_output_buffer_v1003,
                      "<?xml version=\"1.0\" encoding=\"UTF-8\"?>\n"
                      "<!-- Leonida %s (XML_COMMUNITY.md). Share it: copy this file into /data/leonida/xml/%s/ -->\n"
                      "<%s version=\"1\"",
                      *((char **)&data_a39360 + 5 * (uint8)spooner_file_kind_v1003 + 3),
                      *((char **)&data_a39360 + 5 * (uint8)spooner_file_kind_v1003), text_11);
    text_1 = (char *)stpcpy(&xml_output_buffer_v1003[value_1], " name=\"");
    text_2 = block_463cf10;
    while (2) {
        value_2 = *text_2;
        switch (*text_2) {
        case '"':
            text_3 = text_1;
            text = "&quot;";
            goto LABEL_3;
        case '#':
        case '$':
        case '%':
        case '\'':
        case '(':
        case ')':
        case '*':
        case '+':
        case ',':
        case '-':
        case '.':
        case '/':
        case '0':
        case '1':
        case '2':
        case '3':
        case '4':
        case '5':
        case '6':
        case '7':
        case '8':
        case '9':
        case ':':
        case ';':
        case '=':
            goto LABEL_9;
        case '&':
            text_3 = text_1;
            text = "&amp;";
            goto LABEL_3;
        case '<':
            text_3 = text_1;
            text = "&lt;";
            goto LABEL_3;
        case '>':
            text_3 = text_1;
            text = "&gt;";
        LABEL_3:
            text_1 = (char *)stpcpy(text_3, text);
            ++text_2;
            continue;
        default:
            if (*text_2) {
            LABEL_9:
                if ((uint8)value_2 < 0x21u)
                    value_2 = 32;
                ++text_2;
                *text_1++ = value_2;
                continue;
            }
            text_4 = (char *)stpcpy(text_1, "\" author=\"");
            text_5 = block_463cf30;
            while (2) {
                value_3 = *text_5;
                switch (*text_5) {
                case '"':
                    text_6 = text_4;
                    text_7 = "&quot;";
                    goto LABEL_14;
                case '#':
                case '$':
                case '%':
                case '\'':
                case '(':
                case ')':
                case '*':
                case '+':
                case ',':
                case '-':
                case '.':
                case '/':
                case '0':
                case '1':
                case '2':
                case '3':
                case '4':
                case '5':
                case '6':
                case '7':
                case '8':
                case '9':
                case ':':
                case ';':
                case '=':
                    goto LABEL_20;
                case '&':
                    text_6 = text_4;
                    text_7 = "&amp;";
                    goto LABEL_14;
                case '<':
                    text_6 = text_4;
                    text_7 = "&lt;";
                    goto LABEL_14;
                case '>':
                    text_6 = text_4;
                    text_7 = "&gt;";
                LABEL_14:
                    text_4 = (char *)stpcpy(text_6, text_7);
                    ++text_5;
                    continue;
                default:
                    if (*text_5) {
                    LABEL_20:
                        if ((uint8)value_3 < 0x21u)
                            value_3 = 32;
                        ++text_5;
                        *text_4++ = value_3;
                        continue;
                    }
                    text_8 = (char *)stpcpy(text_4, "\"");
                    text_9 = text_8;
                    if (spooner_file_kind_v1003 != 3) {
                        text_9 = &text_8[sprintf(text_8, " model=\"0x%016llX\"", spooner_owner_id_v1003)];
                        current_spooner_file_kind_v1003 = spooner_file_kind_v1003;
                        if (spooner_file_kind_v1003 != 1)
                            goto LABEL_27;
                        if (spooner_header_block_v1003) {
                            text_9 += sprintf(text_9, " base=\"0x%08X\"", spooner_header_block_v1003);
                            current_spooner_file_kind_v1003 = spooner_file_kind_v1003;
                        LABEL_27:
                            if (current_spooner_file_kind_v1003 == 2 && spooner_save_flag_v1003)
                                text_9 += sprintf(text_9, " neon=\"%u\"", (uint8)spooner_save_flag_v1003);
                        }
                    }
                    text_10 = (char *)stpcpy(text_9, ">\n");
                    if (spooner_entry_count_v1003) {
                        value_4 = 0;
                        do {
                            value_5 = 2 * value_4;
                            if (spooner_file_kind_v1003 == 2) {
                                value_6 = sprintf(text_10, "  <Part hash=\"0x%08X\"/>\n", spooner_entry_ids_v1003[value_5]);
                            } else if (spooner_file_kind_v1003 == 1) {
                                value_6 = sprintf(text_10, "  <Item hash=\"0x%08X\" variant=\"0x%08X\"/>\n",
                                                  spooner_entry_ids_v1003[value_5], spooner_entry_ids_v1003[2 * value_4 + 1]);
                            } else {
                                value_6 = sprintf(text_10, "  <Model hash=\"0x%016llX\"/>\n", *(uint64 *)&spooner_entry_ids_v1003[value_5]);
                            }
                            text_10 += value_6;
                            if (value_4 + 1 >= (uint16)spooner_entry_count_v1003)
                                break;
                        } while (value_4++ < 0xFF);
                    }
                    return (uint32)text_10 + sprintf(text_10, "</%s>\n", text_11) - (uint32)xml_output_buffer_v1003;
                }
            }
        }
    }
}

// Finds the place of the name value in a file's root element.
int64 find_xml_name_attribute_aeb40(uint64 arg_1, uint32 arg_2, uint64 *pointer_1, uint64 *pointer_2) {
    uint64 value_1, value_2, value_3, value_5, value_6, value_10, value_12, value_13, value_16, value_17, value_18, value_21;
    int64 value_4, result, value_9, value_11, value_14, value_19, value_20;
    int value_7, attribute_ad110, value_15;
    uint8 value_8;
    uint8 *current_xml_read_buffer_v1003;
    uint8 *current_xml_read_buffer_v1003_2;
    uint8 *pointer_3;
    uint8 *pointer_4;
    uint64 *pointer_5;
    uint8 buffer_1[264];
    void *s2;
    uint64 *pointer_6;
    uint64 *pointer_7;
    uint32 buffer_2[11];

    value_1 = arg_1;
    s2 = (void *)data_a39360[5 * arg_2 + 1];
    value_2 = strlen((char *)s2);
    buffer_2[0] = 0;
    if (!arg_1)
        return 0;
    pointer_7 = pointer_1;
    value_3 = value_2;
    value_4 = 0;
    current_xml_read_buffer_v1003 = xml_read_buffer_v1003;
    pointer_6 = pointer_2;
    value_18 = arg_1;
    value_5 = value_2 + 1;
    while (1) {
        while (1) {
            value_6 = value_1 - value_4;
            if (value_1 - value_4 >= 4) {
                if (*(uint32 *)&current_xml_read_buffer_v1003[value_4] == 757932348) {
                    result = 0;
                    if (value_4 + 4 >= value_1)
                        return result;
                    value_11 = (int64)&current_xml_read_buffer_v1003[value_4 + 4];
                    value_9 = -7 - value_4;
                    value_12 = value_1 - 4 - value_4;
                    while (value_12 < 3 || *(uint16 *)value_11 ^ 0x2D2D | AT(uint8, value_11, 2) ^ 0x3E) {
                        --value_9;
                        ++value_11;
                        if (!--value_12)
                            return result;
                    }
                    goto LABEL_27;
                }
            } else if (value_6 < 2) {
                break;
            }
            if (*(uint16 *)&current_xml_read_buffer_v1003[value_4] != 16188)
                break;
            result = 0;
            if (value_4 + 2 >= value_1)
                return result;
            pointer_4 = &current_xml_read_buffer_v1003[value_4 + 2];
            value_9 = -4 - value_4;
            value_10 = value_1 - 2 - value_4;
            while (value_10 < 2 || *(uint16 *)pointer_4 != 15935) {
                --value_9;
                ++pointer_4;
                if (!--value_10)
                    return result;
            }
        LABEL_27:
            value_4 = -value_9;
            if (-value_9 >= value_1)
                return 0;
        }
        if (current_xml_read_buffer_v1003[value_4] == 60 && value_6 > value_5) {
            current_xml_read_buffer_v1003_2 = current_xml_read_buffer_v1003;
            pointer_3 = &current_xml_read_buffer_v1003[value_4 + 1];
            value_7 = memcmp(pointer_3, s2, value_3);
            current_xml_read_buffer_v1003 = current_xml_read_buffer_v1003_2;
            value_1 = value_18;
            if (!value_7) {
                value_8 = pointer_3[value_3];
                if (value_8) {
                    if (value_8 <= 0x3Fu && ((1LL << value_8) & 0x4000800100002601LL) != 0)
                        break;
                }
            }
        }
        if (++value_4 >= value_1)
            return 0;
    }
    value_21 = value_4 + value_5;
    attribute_ad110 = xml_next_attribute_ad110((uint32)xml_read_buffer_v1003, value_18, (uint32)&value_21, (uint32)&value_19,
                                               (uint32)&value_20, (uint32)buffer_1, (int64)buffer_2);
    if (attribute_ad110 <= 0) {
    LABEL_44:
        pointer_5 = pointer_7;
        if (!(buffer_2[0] | attribute_ad110)) {
            value_16 = value_21 - 1;
            *pointer_6 = value_21 - 1;
            *pointer_5 = value_16;
            return 2;
        }
        return 0;
    }
    while (value_20 != 4 || *(uint32 *)&((uint8 *)&xml_read_buffer_v1003)[value_19] != 1701667182) {
        attribute_ad110 = xml_next_attribute_ad110((uint32)xml_read_buffer_v1003, value_1, (uint32)&value_21, (uint32)&value_19,
                                                   (uint32)&value_20, (uint32)buffer_1, (int64)buffer_2);
        if (attribute_ad110 <= 0)
            goto LABEL_44;
    }
    result = 0;
    if (value_19 + 4 < value_1) {
        value_13 = value_19 + 5;
        while (1) {
            value_15 = ((uint8 *)&xml_read_buffer_v1003)[value_13 - 1];
            if (value_15 != 32 && value_15 != 9)
                break;
            value_14 = 4 - value_1 + value_13++ + 1;
            if (value_14 == 5)
                return result;
        }
        if ((uint8)value_15 == 61 && value_13 < value_1) {
            while (2) {
                switch (((uint8 *)&xml_read_buffer_v1003)[value_13]) {
                case 9u:
                case 0x20u:
                    if (++value_13 < value_1)
                        continue;
                    break;
                case 0x22u:
                case 0x27u:
                    value_17 = value_21;
                    if (value_21) {
                        if (((uint8 *)&xml_read_buffer_v1003)[value_21 - 1] == ((uint8 *)&xml_read_buffer_v1003)[value_13]) {
                            *pointer_7 = value_13;
                            *pointer_6 = value_17;
                            result = 1;
                        }
                    }
                    break;
                default:
                    return result;
                }
                break;
            }
        }
    }
    return result;
}

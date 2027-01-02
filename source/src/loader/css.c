// ============================================================================
//  Css
//  Reads CSS colors of web pages and drops ones too dark to read.
//
//  In this file:
//    Reading Colors                               1
//    Built Again For Game 1.003.001               1
// ============================================================================

#include "functions.h"

// ============================================================================
//  Reading Colors
// ============================================================================

// Parses a CSS color and drops ones too dark to read.
int64 css_parse_color(char *s) {
    int value_1, value_2, value_3, value_4, value_5, value_6, value_7, value_8, value_9, value_10, value_11, value_12, value_13, value_14;
    int value_15, value_16, value_17, value_18, value_19, value_24, value_25, value_27, value_28, value_29, value_30;
    uint32 value_20, value_23, value_26;
    int64 value_21, result;
    uint64 value_22;
    char *text_1;

    while (1) {
        value_1 = (uint8)*s;
        if (value_1 != 32)
            break;
        ++s;
    }
    if (value_1 != 35) {
        if (!strncasecmp(s, "rgb", 3u)) {
            text_1 = strchr(s, 40);
            value_20 = -1;
            if (text_1 && sscanf(text_1 + 1, "%d ,%d ,%d", &value_28, &value_29, &value_30) == 3 && value_30 <= 255 && value_29 <= 255 &&
                value_28 <= 255 && (value_30 | value_28 | value_29) >= 0)
                value_20 = value_30 | (value_28 << 16) | (value_29 << 8);
        } else {
            value_21 = 0;
            while (1) {
                value_22 = strlen((&css_pointer_a36100)[value_21]);
                if (!strncasecmp(s, (&css_pointer_a36100)[value_21], value_22) && !isalpha((uint8)s[value_22]))
                    break;
                value_21 += 2;
                if (value_21 == 32)
                    return 0;
            }
            value_20 = (uint32)(&css_pointer_a36100)[value_21 + 1];
        }
        if (value_20 <= 0xFFFFFF)
            goto LABEL_39;
        return 0;
    }
    value_2 = s[1];
    value_3 = value_2 - 48;
    if ((uint32)(value_2 - 48) >= 0xA) {
        value_4 = value_2 | 0x20;
        if ((uint32)(value_4 - 97) > 5)
            return 0;
        value_3 = value_4 - 87;
    }
    value_5 = s[2];
    value_6 = value_5 - 48;
    if ((uint32)(value_5 - 48) >= 0xA) {
        value_7 = value_5 | 0x20;
        if ((uint32)(value_7 - 97) > 5)
            return 0;
        value_6 = value_7 - 87;
    }
    value_8 = s[3];
    value_9 = value_8 - 48;
    if ((uint32)(value_8 - 48) >= 0xA) {
        value_10 = value_8 | 0x20;
        if ((uint32)(value_10 - 97) > 5)
            return 0;
        value_9 = value_10 - 87;
    }
    value_11 = s[4];
    value_12 = value_11 - 48;
    if ((uint32)(value_11 - 48) < 0xA) {
    LABEL_16:
        value_14 = s[5];
        value_15 = value_14 - 48;
        if ((uint32)(value_14 - 48) >= 0xA) {
            value_16 = value_14 | 0x20;
            if ((uint32)(value_16 - 97) > 5)
                return 0;
            value_15 = value_16 - 87;
        }
        value_17 = s[6];
        value_18 = value_17 - 48;
        if ((uint32)(value_17 - 48) < 0xA) {
        LABEL_22:
            value_20 = (value_3 << 20) | (value_6 << 16) | (value_9 << 12) | (value_12 << 8) | value_18 | (16 * value_15);
            goto LABEL_39;
        }
        value_19 = value_17 | 0x20;
        if ((uint32)(value_19 - 97) <= 5) {
            value_18 = value_19 - 87;
            goto LABEL_22;
        }
        return 0;
    }
    value_13 = value_11 | 0x20;
    if ((uint32)(value_13 - 97) <= 5) {
        value_12 = value_13 - 87;
        goto LABEL_16;
    }
    value_20 = (1114112 * value_3) | (4352 * value_6) | (17 * value_9);
LABEL_39:
    value_23 = value_20;
    value_24 = (uint8)value_20;
    value_25 = BYTE1(value_20);
    value_26 = value_20 | 0x1000000;
    value_27 = 299 * HIGH16(value_23) + 114 * value_24;
    result = 0;
    if ((uint32)(587 * value_25 + value_27) < 0x2EA18)
        return value_26;
    return result;
}

// ============================================================================
//  Built Again For Game 1.003.001
// ============================================================================

// Parses a CSS color and drops ones too dark to read.
int64 css_parse_color_ba000(char *s) {
    int value_1, value_2, value_3, value_4, value_5, value_6, value_7, value_8, value_9, value_10, value_11, value_12, value_13, value_14;
    int value_15, value_16, value_17, value_18, value_19, value_24, value_25, value_27, value_28, value_29, value_30;
    uint32 value_20, value_23, value_26;
    int64 value_21, result;
    uint64 value_22;
    char *text_1;

    while (1) {
        value_1 = (uint8)*s;
        if (value_1 != 32)
            break;
        ++s;
    }
    if (value_1 != 35) {
        if (!strncasecmp(s, "rgb", 3u)) {
            text_1 = strchr(s, 40);
            value_20 = -1;
            if (text_1 && sscanf(text_1 + 1, "%d ,%d ,%d", &value_28, &value_29, &value_30) == 3 && value_30 <= 255 && value_29 <= 255 &&
                value_28 <= 255 && (value_30 | value_28 | value_29) >= 0)
                value_20 = value_30 | (value_28 << 16) | (value_29 << 8);
        } else {
            value_21 = 0;
            while (1) {
                value_22 = strlen((&css_pointer_a395d0)[value_21]);
                if (!strncasecmp(s, (&css_pointer_a395d0)[value_21], value_22) && !isalpha((uint8)s[value_22]))
                    break;
                value_21 += 2;
                if (value_21 == 32)
                    return 0;
            }
            value_20 = (uint32)(&css_pointer_a395d0)[value_21 + 1];
        }
        if (value_20 <= 0xFFFFFF)
            goto LABEL_39;
        return 0;
    }
    value_2 = s[1];
    value_3 = value_2 - 48;
    if ((uint32)(value_2 - 48) >= 0xA) {
        value_4 = value_2 | 0x20;
        if ((uint32)(value_4 - 97) > 5)
            return 0;
        value_3 = value_4 - 87;
    }
    value_5 = s[2];
    value_6 = value_5 - 48;
    if ((uint32)(value_5 - 48) >= 0xA) {
        value_7 = value_5 | 0x20;
        if ((uint32)(value_7 - 97) > 5)
            return 0;
        value_6 = value_7 - 87;
    }
    value_8 = s[3];
    value_9 = value_8 - 48;
    if ((uint32)(value_8 - 48) >= 0xA) {
        value_10 = value_8 | 0x20;
        if ((uint32)(value_10 - 97) > 5)
            return 0;
        value_9 = value_10 - 87;
    }
    value_11 = s[4];
    value_12 = value_11 - 48;
    if ((uint32)(value_11 - 48) < 0xA) {
    LABEL_16:
        value_14 = s[5];
        value_15 = value_14 - 48;
        if ((uint32)(value_14 - 48) >= 0xA) {
            value_16 = value_14 | 0x20;
            if ((uint32)(value_16 - 97) > 5)
                return 0;
            value_15 = value_16 - 87;
        }
        value_17 = s[6];
        value_18 = value_17 - 48;
        if ((uint32)(value_17 - 48) < 0xA) {
        LABEL_22:
            value_20 = (value_3 << 20) | (value_6 << 16) | (value_9 << 12) | (value_12 << 8) | value_18 | (16 * value_15);
            goto LABEL_39;
        }
        value_19 = value_17 | 0x20;
        if ((uint32)(value_19 - 97) <= 5) {
            value_18 = value_19 - 87;
            goto LABEL_22;
        }
        return 0;
    }
    value_13 = value_11 | 0x20;
    if ((uint32)(value_13 - 97) <= 5) {
        value_12 = value_13 - 87;
        goto LABEL_16;
    }
    value_20 = (1114112 * value_3) | (4352 * value_6) | (17 * value_9);
LABEL_39:
    value_23 = value_20;
    value_24 = (uint8)value_20;
    value_25 = BYTE1(value_20);
    value_26 = value_20 | 0x1000000;
    value_27 = 299 * HIGH16(value_23) + 114 * value_24;
    result = 0;
    if ((uint32)(587 * value_25 + value_27) < 0x2EA18)
        return value_26;
    return result;
}

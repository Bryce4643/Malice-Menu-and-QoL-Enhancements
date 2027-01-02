// ============================================================================
//  Outfits
//  Reads, writes and checks the saved outfits.
//
//  In this file:
//    Outfit Files                                 2
//    Built Again For Game 1.003.001               2
// ============================================================================

#include "functions.h"

// ============================================================================
//  Outfit Files
// ============================================================================

// Reads or writes the outfits JSON file for the menu.
int64 handle_outfits_file_request(uint64 arg_1, int arg_2) {
    int64 result, value_4, value_7, value_9, value_16, value_20, value_22, value_23, value_24, value_29, value_37, value_42, value_43,
        value_46;
    int64 value_51, value_53, value_54, value_61, current_goodloader_status_bits_2, value_63, value_64, value_65, value_66;
    int value_1, value_5, value_10, value_11, value_14, value_19, value_26, value_28, value_30, value_33, value_34, value_36, value_39,
        value_41;
    int value_45, value_48, value_52, value_56, value_59, value_60, value_62;
    uint32 value_2, value_3, value_6, value_8, value_12, current_goodloader_status_bits, value_21, value_35, value_47, value_49;
    uint64 value_13, value_15, value_17, value_18, value_25, value_27, value_32, value_40, value_55, value_57, value_58, value_67;
    uint8 value_31;
    char value_38, value_44;
    bool value_50;
    char *text_1;
    char *text;
    char *text_2;
    char *text_3;
    char *text_4;
    char *text_5;
    char *text_6;
    char *text_7;
    int *current_request_payload_buffer;
    char *text_8;
    uint8 *pointer_1;
    char *text_9;
    char *text_10;
    char *text_11;
    char *text_12;
    uint8 *pointer_2;
    char *text_13;
    uint8 s[1664];
    uint64 buf[18];
    char *text_14;
    char *text_15;
    char *text_16;
    char *text_17;
    char *text_18;

    if (lstat("/data/leonida/config/outfits.json", buf)) {
        if (*__error() != 2)
            return (uint32) - *__error();
        if (!arg_2) {
            if (lstat("/data/leonida/config/outfits.cfg", buf))
                return (uint32) - *__error();
            result = 4294967274LL;
            if (LOW_INT16(buf[1]) > -28673 || buf[9] != arg_1)
                return result;
        }
    } else {
        if (!arg_2)
            return 0;
        result = 4294967274LL;
        if (LOW_INT16(buf[1]) >= -28672)
            return result;
    }
    if (arg_1 < 0x160 || request_payload_buffer[0] != 826691404)
        return 4294967274LL;
    value_1 = *(uint16 *)request_payload_body;
    value_2 = 230;
    value_3 = 21;
    value_4 = 30;
    if (*(uint16 *)request_payload_body == 2)
        value_2 = 32;
    if (*(uint16 *)request_payload_body == 4)
        value_3 = 31;
    else
        value_4 = 0;
    value_5 = 8 * value_2;
    if (*(uint16 *)request_payload_body == 1)
        value_5 = 0;
    if ((uint16)(*(uint16 *)request_payload_body - 5) < 0xFFFCu)
        return 4294967274LL;
    value_6 = 1024;
    if (*(uint16 *)request_payload_body == 4)
        value_6 = 1664;
    if (value_3 != *(uint16 *)&request_payload_body[2])
        return 4294967274LL;
    if (goodloader_status_bits > value_6)
        return 4294967274LL;
    value_7 = 16 * value_3;
    value_8 = value_7 + 16 + value_5;
    if (arg_1 != value_8 + 24 * (uint32)value_4 + 8 * goodloader_status_bits)
        return 4294967274LL;
    text_18 = (char *)(value_7 + 16);
    value_9 = 16;
    value_10 = -2128831035;
    do {
        value_11 = *((uint8 *)request_payload_buffer + value_9++);
        value_10 = 16777619 * (value_10 ^ value_11);
    } while (arg_1 != value_9);
    if (value_10 != is_goodloader_allowed)
        return 4294967274LL;
    value_65 = value_4;
    current_goodloader_status_bits_2 = (uint32)goodloader_status_bits;
    LOW32(value_64) = value_3 - 1;
    value_63 = value_8 + 24 * (uint32)value_4;
    value_12 = snprintf(outfit_list_json, 0x20000u, "{\n  \"cfgVersion\": %u,\n  \"pairCount\": %u,\n  \"favorites\": [",
                        *(uint16 *)request_payload_body, goodloader_status_bits);
    result = 4294967212LL;
    if (value_12 < 0x20000) {
        text_1 = (char *)value_12;
        if (value_1 == 1) {
            text = &byte_a816a4;
        } else {
            value_46 = *(uint64 *)((char *)request_payload_buffer + (uint64)text_18);
            if (value_46) {
                text_18 = (char *)value_12;
                value_47 = 0x20000 - value_12;
                value_48 = snprintf(&outfit_list_json[value_12], 0x20000LL - value_12, "%s\n    \"0x%016llX\"", &byte_a816a4, value_46);
                if (value_48 < 0)
                    return 4294967212LL;
                value_49 = value_48;
                value_50 = value_47 <= value_48;
                result = 4294967212LL;
                if (value_50)
                    return result;
                value_51 = 4 * value_3;
                value_52 = 1;
                text_1 = &text_18[value_49];
            } else {
                value_51 = 4 * value_3;
                value_52 = 0;
            }
            value_53 = 1;
            value_66 = value_2;
            value_67 = (uint64)&request_payload_buffer[value_51 + 6];
            do {
                value_54 = *(uint64 *)(value_67 + 8 * value_53 - 8);
                if (value_54) {
                    if (value_53 != value_52)
                        return 4294967274LL;
                    LOW32(text_18) = value_52;
                    text_13 = text_1;
                    value_55 = 0x20000LL - (uint64)text_1;
                    value_56 =
                        snprintf(&outfit_list_json[(uint64)text_1], 0x20000LL - (uint64)text_1, "%s\n    \"0x%016llX\"", ",", value_54);
                    if (value_56 < 0)
                        return 4294967212LL;
                    value_57 = (uint32)value_56;
                    result = 4294967212LL;
                    if (value_55 <= value_57)
                        return result;
                    text_1 = &text_13[value_57];
                    value_52 = (uint32)text_18 + 1;
                }
                ++value_53;
            } while (value_66 != value_53);
            text = "\n  ";
            if (!value_52)
                text = &byte_a816a4;
        }
        text_18 = text_1;
        value_13 = 0x20000LL - (uint64)text_1;
        value_14 = snprintf(&outfit_list_json[(uint64)text_1], 0x20000LL - (uint64)text_1, "%s],\n  \"slots\": [\n", text);
        if (value_14 >= 0) {
            value_15 = (uint32)value_14;
            result = 4294967212LL;
            if (value_13 > value_15) {
                text_18 += value_15;
                memset(s, 0, sizeof(s));
                value_16 = value_8;
                value_17 = (uint32)value_64;
                value_18 = 0;
                value_19 = 0;
                value_61 = value_16;
                text_15 = (char *)request_payload_buffer + value_16;
                text_17 = (char *)request_payload_buffer + value_16 + 1;
                current_goodloader_status_bits = current_goodloader_status_bits_2;
                text_2 = (char *)request_payload_buffer + (uint32)value_63;
                text_16 = text_2 + 12;
                buf[17] = text_2;
                buf[15] = (uint32)value_65;
                text_14 = (char *)value_3;
                do {
                    value_67 = value_18;
                    value_20 = 4 * value_18;
                    value_21 = -22;
                    value_22 = HIGH16(request_payload_buffer[value_20 + 6]);
                    if ((uint32)value_22 > 0xFF)
                        return value_21;
                    value_23 = LOW16(request_payload_buffer[value_20 + 6]);
                    if ((int)value_22 + (int)value_23 > current_goodloader_status_bits)
                        return value_21;
                    value_24 = *(uint64 *)&request_payload_buffer[value_20 + 4];
                    if ((uint32)value_22 != 0 && value_24 == 0)
                        return value_21;
                    value_62 = value_19;
                    value_66 = value_22;
                    value_63 = value_24;
                    value_65 = (uint32)(8 * value_23);
                    buf[16] = &text_2[value_65];
                    if (!(uint32)validate_outfit_values(&text_2[value_65], value_22))
                        return 4294967274LL;
                    value_25 = 0x20000LL - (uint64)text_18;
                    value_26 = snprintf(&outfit_list_json[(uint64)text_18], 0x20000LL - (uint64)text_18,
                                        "    {\n      \"index\": %u, \"slot\": ", value_67);
                    if (value_26 < 0)
                        return 4294967212LL;
                    value_64 = value_23;
                    if (value_25 <= (uint32)value_26)
                        return 4294967212LL;
                    text_3 = &text_18[value_26];
                    text_4 = &outfit_list_json[(uint64)text_3];
                    text_5 = text_3;
                    value_27 = 0x20000LL - (uint64)text_3;
                    if (value_67 == value_17) {
                        value_28 = snprintf(text_4, 0x20000LL - (uint64)text_3, "\"undo\"");
                        if (value_28 < 0)
                            return 4294967212LL;
                    } else {
                        value_28 = snprintf(text_4, value_27, "%u", value_67 + 1);
                        if (value_28 < 0)
                            return 4294967212LL;
                    }
                    if (value_27 <= (uint32)value_28)
                        return 4294967212LL;
                    text_6 = &text_5[value_28];
                    if (value_67 < buf[15]) {
                        text_7 = (char *)value_17;
                        value_29 = 24 * value_67;
                        if (text_15[24 * value_67 + 23])
                            return 4294967274LL;
                        value_30 = snprintf(&outfit_list_json[(uint64)text_6], 0x20000LL - (uint64)text_6, ", \"name\": \"");
                        if (value_30 < 0)
                            return 4294967212LL;
                        current_request_payload_buffer = request_payload_buffer;
                        if (0x20000 - (int64)text_6 <= (uint64)(uint32)value_30)
                            return 4294967212LL;
                        text_8 = &text_6[value_30];
                        value_31 = *((uint8 *)request_payload_buffer + value_61 + value_29);
                        if (value_31) {
                            pointer_1 = (uint8 *)text_17;
                            do {
                                if (value_31 == 92 || value_31 == 34) {
                                    value_32 = 0x20000LL - (uint64)text_8;
                                    value_33 = snprintf(&outfit_list_json[(uint64)text_8], 0x20000LL - (uint64)text_8, "\\%c");
                                } else {
                                    value_32 = 0x20000LL - (uint64)text_8;
                                    text_9 = value_31 > 0x1Fu ? "%c" : "\\u%04X";
                                    value_33 = snprintf(&outfit_list_json[(uint64)text_8], 0x20000LL - (uint64)text_8, text_9);
                                }
                                if (value_33 < 0 || value_32 <= (uint32)value_33)
                                    return 4294967212LL;
                                text_8 += (uint32)value_33;
                                value_31 = *pointer_1++;
                            } while (value_31);
                        }
                        value_34 =
                            snprintf(&outfit_list_json[(uint64)text_8], 0x20000LL - (uint64)text_8, "\"", current_request_payload_buffer);
                        if (value_34 < 0 || 0x20000 - (int64)text_8 <= (uint64)(uint32)value_34)
                            return 4294967212LL;
                        value_17 = (uint64)text_7;
                        text_6 = &text_8[value_34];
                    }
                    value_35 = value_64;
                    value_36 = snprintf(
                        &outfit_list_json[(uint64)text_6], 0x20000LL - (uint64)text_6,
                        ",\n      \"model\": \"0x%016llX\", \"base\": \"0x%08X\",\n      \"first\": %u, \"count\": %u,\n      \"pairs\": [",
                        value_63, request_payload_buffer[value_20 + 7], value_64, value_66);
                    if (value_36 < 0 || 0x20000 - (int64)text_6 <= (uint64)(uint32)value_36)
                        return 4294967212LL;
                    text_10 = &text_6[value_36];
                    if ((uint32)value_66) {
                        text_18 = (char *)value_17;
                        value_37 = value_35;
                        value_38 = s[value_35];
                        s[value_35] = value_38 + 1;
                        if (value_38)
                            return 4294967274LL;
                        value_39 = snprintf(&outfit_list_json[(uint64)text_10], 0x20000LL - (uint64)text_10,
                                            "%s\n        {\"hash\": \"0x%08X\", \"variant\": \"0x%08X\"}", &byte_a816a4, *(uint32 *)buf[16],
                                            *(uint32 *)(buf[16] + 4LL));
                        if (value_39 < 0 || 0x20000 - (int64)text_10 <= (uint64)(uint32)value_39)
                            return 4294967212LL;
                        text_10 += (uint32)value_39;
                        if ((uint32)value_66 != 1) {
                            value_42 = 0;
                            value_43 = (uint32)value_66 - 1LL;
                            pointer_2 = &s[value_37 + 1];
                            value_65 += (int64)text_16;
                            while (1) {
                                value_44 = pointer_2[value_42];
                                pointer_2[value_42] = value_44 + 1;
                                if (value_44)
                                    return 4294967274LL;
                                value_45 = snprintf(&outfit_list_json[(uint64)text_10], 0x20000LL - (uint64)text_10,
                                                    "%s\n        {\"hash\": \"0x%08X\", \"variant\": \"0x%08X\"}", ",",
                                                    *(uint32 *)(value_65 + 8 * value_42 - 4), *(uint32 *)(value_65 + 8 * value_42));
                                if (value_45 < 0 || 0x20000 - (int64)text_10 <= (uint64)(uint32)value_45)
                                    return 4294967212LL;
                                text_10 += (uint32)value_45;
                                if (value_43 == ++value_42) {
                                    value_17 = (uint64)text_18;
                                    text_11 = "\n      ";
                                    goto LABEL_74;
                                }
                            }
                        }
                        value_17 = (uint64)text_18;
                        text_11 = "\n      ";
                    } else {
                        text_11 = &byte_a816a4;
                    }
                LABEL_74:
                    text_12 = ",";
                    text_18 = text_10;
                    value_40 = 0x20000LL - (uint64)text_10;
                    if (value_67 == value_17)
                        text_12 = &byte_a816a4;
                    value_41 =
                        snprintf(&outfit_list_json[(uint64)text_10], 0x20000LL - (uint64)text_10, "%s]\n    }%s\n", text_11, text_12);
                    text_2 = (char *)buf[17];
                    if (value_41 < 0)
                        return 4294967212LL;
                    current_goodloader_status_bits = current_goodloader_status_bits_2;
                    if (value_40 <= (uint32)value_41)
                        return 4294967212LL;
                    value_19 = value_66 + value_62;
                    text_18 += (uint32)value_41;
                    text_17 += 24;
                    value_18 = value_67 + 1;
                } while ((char *)(value_67 + 1) != text_14);
                value_21 = -22;
                if (value_19 != (uint32)current_goodloader_status_bits_2)
                    return value_21;
                value_58 = 0x20000LL - (uint64)text_18;
                value_59 = snprintf(&outfit_list_json[(uint64)text_18], 0x20000LL - (uint64)text_18, "  ]\n}\n",
                                    current_goodloader_status_bits_2, 4294967274LL);
                value_21 = -84;
                if (value_58 <= (uint32)value_59 || value_59 < 0)
                    return value_21;
                value_60 = (uint32)text_18 + value_59;
                if (value_60 < 0)
                    return (uint32)value_60;
                else
                    return ((int64 (*)())write_file_atomically)("/data/leonida/config/outfits.json", outfit_list_json);
            }
            return result;
        }
        return 4294967212LL;
    }
    return result;
}

// Probably: checks a list of outfit hash and value pairs for allowed entries.
int64 validate_outfit_values(uint32 *pointer_1, int arg_1) {
    int64 result, value_2;
    int value_1, value_3, value_4, value_5;
    char value_6;
    bool value_7;

    result = 1;
    if (!arg_1)
        return result;
    result = 0;
    if ((*pointer_1 & 0xFFFFFC00) == 0xF0F10000)
        return result;
    if (!*pointer_1)
        return result;
    result = 1;
    if (arg_1 == 1)
        return result;
    value_1 = 0;
    value_2 = 0;
    value_3 = 0;
    value_4 = arg_1 - 1;
    while (1) {
        value_5 = pointer_1[2 * value_2 + 2];
        if (!value_1)
            break;
        if (value_5 != -252640768) {
            value_1 = 1;
        LABEL_20:
            value_6 = 0;
            return (uint8)value_6 & (value_1 == 0);
        }
        --value_1;
    LABEL_7:
        if (value_4 == (uint32)++value_2) {
            value_6 = 1;
            return (uint8)value_6 & (value_1 == 0);
        }
    }
    if ((value_5 & 0xFFFFFC00) != 0xF0F10000) {
        value_1 = 0;
        if (!value_5)
            goto LABEL_20;
        value_6 = 0;
        value_7 = value_3 == 0;
        value_3 = 0;
        if (!value_7)
            return (uint8)value_6 & (value_1 == 0);
        goto LABEL_7;
    }
    if (value_5 == -252640767) {
        value_3 = 1;
        value_1 = 0;
        if ((~pointer_1[2 * value_2 + 3] & 0x7F800000) == 0)
            goto LABEL_20;
        goto LABEL_7;
    }
    if ((value_5 & 0x200) == 0) {
        value_1 = (uint8)value_5;
        value_3 = 1;
        goto LABEL_7;
    }
    value_6 = 0;
    value_1 = 0;
    return (uint8)value_6 & (value_1 == 0);
}

// ============================================================================
//  Built Again For Game 1.003.001
// ============================================================================

// Reads or writes the outfits JSON file for the menu.
int64 handle_outfits_file_request_a5040(uint64 arg_1, int arg_2) {
    int64 result, value_4, value_7, value_9, value_16, value_20, value_22, value_23, value_24, value_29, value_37, value_42, value_43,
        value_46;
    int64 value_51, value_53, value_54, value_61, current_goodloader_status_bits_v1003_2, value_63, value_64, value_65, value_66;
    int value_1, value_5, value_10, value_11, value_14, value_19, value_26, value_28, value_30, value_33, value_34, value_36, value_39,
        value_41;
    int value_45, value_48, value_52, value_56, value_59, value_60, value_62;
    uint32 value_2, value_3, value_6, value_8, value_12, current_goodloader_status_bits_v1003, value_21, value_35, value_47, value_49;
    uint64 value_13, value_15, value_17, value_18, value_25, value_27, value_32, value_40, value_55, value_57, value_58, value_67;
    uint8 value_31;
    char value_38, value_44;
    bool value_50;
    char *text_1;
    char *text;
    char *text_2;
    char *text_3;
    char *text_4;
    char *text_5;
    char *text_6;
    char *text_7;
    int *current_request_payload_buffer_v1003;
    char *text_8;
    uint8 *pointer_1;
    char *text_9;
    char *text_10;
    char *text_11;
    char *text_12;
    uint8 *pointer_2;
    char *text_13;
    uint8 s[1664];
    uint64 buf[18];
    char *text_14;
    char *text_15;
    char *text_16;
    char *text_17;
    char *text_18;

    if (lstat("/data/leonida/config/outfits.json", buf)) {
        if (*__error() != 2)
            return (uint32) - *__error();
        if (!arg_2) {
            if (lstat("/data/leonida/config/outfits.cfg", buf))
                return (uint32) - *__error();
            result = 4294967274LL;
            if (LOW_INT16(buf[1]) > -28673 || buf[9] != arg_1)
                return result;
        }
    } else {
        if (!arg_2)
            return 0;
        result = 4294967274LL;
        if (LOW_INT16(buf[1]) >= -28672)
            return result;
    }
    if (arg_1 < 0x160 || request_payload_buffer_v1003[0] != 826691404)
        return 4294967274LL;
    value_1 = *(uint16 *)request_payload_body_v1003;
    value_2 = 230;
    value_3 = 21;
    value_4 = 30;
    if (*(uint16 *)request_payload_body_v1003 == 2)
        value_2 = 32;
    if (*(uint16 *)request_payload_body_v1003 == 4)
        value_3 = 31;
    else
        value_4 = 0;
    value_5 = 8 * value_2;
    if (*(uint16 *)request_payload_body_v1003 == 1)
        value_5 = 0;
    if ((uint16)(*(uint16 *)request_payload_body_v1003 - 5) < 0xFFFCu)
        return 4294967274LL;
    value_6 = 1024;
    if (*(uint16 *)request_payload_body_v1003 == 4)
        value_6 = 1664;
    if (value_3 != *(uint16 *)&request_payload_body_v1003[2])
        return 4294967274LL;
    if (goodloader_status_bits_v1003 > value_6)
        return 4294967274LL;
    value_7 = 16 * value_3;
    value_8 = value_7 + 16 + value_5;
    if (arg_1 != value_8 + 24 * (uint32)value_4 + 8 * goodloader_status_bits_v1003)
        return 4294967274LL;
    text_18 = (char *)(value_7 + 16);
    value_9 = 16;
    value_10 = -2128831035;
    do {
        value_11 = *((uint8 *)request_payload_buffer_v1003 + value_9++);
        value_10 = 16777619 * (value_10 ^ value_11);
    } while (arg_1 != value_9);
    if (value_10 != is_goodloader_allowed_v1003)
        return 4294967274LL;
    value_65 = value_4;
    current_goodloader_status_bits_v1003_2 = (uint32)goodloader_status_bits_v1003;
    LOW32(value_64) = value_3 - 1;
    value_63 = value_8 + 24 * (uint32)value_4;
    value_12 = snprintf(outfit_list_json_v1003, 0x20000u, "{\n  \"cfgVersion\": %u,\n  \"pairCount\": %u,\n  \"favorites\": [",
                        *(uint16 *)request_payload_body_v1003, goodloader_status_bits_v1003);
    result = 4294967212LL;
    if (value_12 < 0x20000) {
        text_1 = (char *)value_12;
        if (value_1 == 1) {
            text = &byte_a816a4;
        } else {
            value_46 = *(uint64 *)((char *)request_payload_buffer_v1003 + (uint64)text_18);
            if (value_46) {
                text_18 = (char *)value_12;
                value_47 = 0x20000 - value_12;
                value_48 =
                    snprintf(&outfit_list_json_v1003[value_12], 0x20000LL - value_12, "%s\n    \"0x%016llX\"", &byte_a816a4, value_46);
                if (value_48 < 0)
                    return 4294967212LL;
                value_49 = value_48;
                value_50 = value_47 <= value_48;
                result = 4294967212LL;
                if (value_50)
                    return result;
                value_51 = 4 * value_3;
                value_52 = 1;
                text_1 = &text_18[value_49];
            } else {
                value_51 = 4 * value_3;
                value_52 = 0;
            }
            value_53 = 1;
            value_66 = value_2;
            value_67 = (uint64)&request_payload_buffer_v1003[value_51 + 6];
            do {
                value_54 = *(uint64 *)(value_67 + 8 * value_53 - 8);
                if (value_54) {
                    if (value_53 != value_52)
                        return 4294967274LL;
                    LOW32(text_18) = value_52;
                    text_13 = text_1;
                    value_55 = 0x20000LL - (uint64)text_1;
                    value_56 = snprintf(&outfit_list_json_v1003[(uint64)text_1], 0x20000LL - (uint64)text_1, "%s\n    \"0x%016llX\"", ",",
                                        value_54);
                    if (value_56 < 0)
                        return 4294967212LL;
                    value_57 = (uint32)value_56;
                    result = 4294967212LL;
                    if (value_55 <= value_57)
                        return result;
                    text_1 = &text_13[value_57];
                    value_52 = (uint32)text_18 + 1;
                }
                ++value_53;
            } while (value_66 != value_53);
            text = "\n  ";
            if (!value_52)
                text = &byte_a816a4;
        }
        text_18 = text_1;
        value_13 = 0x20000LL - (uint64)text_1;
        value_14 = snprintf(&outfit_list_json_v1003[(uint64)text_1], 0x20000LL - (uint64)text_1, "%s],\n  \"slots\": [\n", text);
        if (value_14 >= 0) {
            value_15 = (uint32)value_14;
            result = 4294967212LL;
            if (value_13 > value_15) {
                text_18 += value_15;
                memset(s, 0, sizeof(s));
                value_16 = value_8;
                value_17 = (uint32)value_64;
                value_18 = 0;
                value_19 = 0;
                value_61 = value_16;
                text_15 = (char *)request_payload_buffer_v1003 + value_16;
                text_17 = (char *)request_payload_buffer_v1003 + value_16 + 1;
                current_goodloader_status_bits_v1003 = current_goodloader_status_bits_v1003_2;
                text_2 = (char *)request_payload_buffer_v1003 + (uint32)value_63;
                text_16 = text_2 + 12;
                buf[17] = text_2;
                buf[15] = (uint32)value_65;
                text_14 = (char *)value_3;
                do {
                    value_67 = value_18;
                    value_20 = 4 * value_18;
                    value_21 = -22;
                    value_22 = HIGH16(request_payload_buffer_v1003[value_20 + 6]);
                    if ((uint32)value_22 > 0xFF)
                        return value_21;
                    value_23 = LOW16(request_payload_buffer_v1003[value_20 + 6]);
                    if ((int)value_22 + (int)value_23 > current_goodloader_status_bits_v1003)
                        return value_21;
                    value_24 = *(uint64 *)&request_payload_buffer_v1003[value_20 + 4];
                    if ((uint32)value_22 != 0 && value_24 == 0)
                        return value_21;
                    value_62 = value_19;
                    value_66 = value_22;
                    value_63 = value_24;
                    value_65 = (uint32)(8 * value_23);
                    buf[16] = &text_2[value_65];
                    if (!(uint32)validate_outfit_values_aff20(&text_2[value_65], value_22))
                        return 4294967274LL;
                    value_25 = 0x20000LL - (uint64)text_18;
                    value_26 = snprintf(&outfit_list_json_v1003[(uint64)text_18], 0x20000LL - (uint64)text_18,
                                        "    {\n      \"index\": %u, \"slot\": ", value_67);
                    if (value_26 < 0)
                        return 4294967212LL;
                    value_64 = value_23;
                    if (value_25 <= (uint32)value_26)
                        return 4294967212LL;
                    text_3 = &text_18[value_26];
                    text_4 = &outfit_list_json_v1003[(uint64)text_3];
                    text_5 = text_3;
                    value_27 = 0x20000LL - (uint64)text_3;
                    if (value_67 == value_17) {
                        value_28 = snprintf(text_4, 0x20000LL - (uint64)text_3, "\"undo\"");
                        if (value_28 < 0)
                            return 4294967212LL;
                    } else {
                        value_28 = snprintf(text_4, value_27, "%u", value_67 + 1);
                        if (value_28 < 0)
                            return 4294967212LL;
                    }
                    if (value_27 <= (uint32)value_28)
                        return 4294967212LL;
                    text_6 = &text_5[value_28];
                    if (value_67 < buf[15]) {
                        text_7 = (char *)value_17;
                        value_29 = 24 * value_67;
                        if (text_15[24 * value_67 + 23])
                            return 4294967274LL;
                        value_30 = snprintf(&outfit_list_json_v1003[(uint64)text_6], 0x20000LL - (uint64)text_6, ", \"name\": \"");
                        if (value_30 < 0)
                            return 4294967212LL;
                        current_request_payload_buffer_v1003 = request_payload_buffer_v1003;
                        if (0x20000 - (int64)text_6 <= (uint64)(uint32)value_30)
                            return 4294967212LL;
                        text_8 = &text_6[value_30];
                        value_31 = *((uint8 *)request_payload_buffer_v1003 + value_61 + value_29);
                        if (value_31) {
                            pointer_1 = (uint8 *)text_17;
                            do {
                                if (value_31 == 92 || value_31 == 34) {
                                    value_32 = 0x20000LL - (uint64)text_8;
                                    value_33 = snprintf(&outfit_list_json_v1003[(uint64)text_8], 0x20000LL - (uint64)text_8, "\\%c");
                                } else {
                                    value_32 = 0x20000LL - (uint64)text_8;
                                    text_9 = value_31 > 0x1Fu ? "%c" : "\\u%04X";
                                    value_33 = snprintf(&outfit_list_json_v1003[(uint64)text_8], 0x20000LL - (uint64)text_8, text_9);
                                }
                                if (value_33 < 0 || value_32 <= (uint32)value_33)
                                    return 4294967212LL;
                                text_8 += (uint32)value_33;
                                value_31 = *pointer_1++;
                            } while (value_31);
                        }
                        value_34 = snprintf(&outfit_list_json_v1003[(uint64)text_8], 0x20000LL - (uint64)text_8, "\"",
                                            current_request_payload_buffer_v1003);
                        if (value_34 < 0 || 0x20000 - (int64)text_8 <= (uint64)(uint32)value_34)
                            return 4294967212LL;
                        value_17 = (uint64)text_7;
                        text_6 = &text_8[value_34];
                    }
                    value_35 = value_64;
                    value_36 = snprintf(
                        &outfit_list_json_v1003[(uint64)text_6], 0x20000LL - (uint64)text_6,
                        ",\n      \"model\": \"0x%016llX\", \"base\": \"0x%08X\",\n      \"first\": %u, \"count\": %u,\n      \"pairs\": [",
                        value_63, request_payload_buffer_v1003[value_20 + 7], value_64, value_66);
                    if (value_36 < 0 || 0x20000 - (int64)text_6 <= (uint64)(uint32)value_36)
                        return 4294967212LL;
                    text_10 = &text_6[value_36];
                    if ((uint32)value_66) {
                        text_18 = (char *)value_17;
                        value_37 = value_35;
                        value_38 = s[value_35];
                        s[value_35] = value_38 + 1;
                        if (value_38)
                            return 4294967274LL;
                        value_39 = snprintf(&outfit_list_json_v1003[(uint64)text_10], 0x20000LL - (uint64)text_10,
                                            "%s\n        {\"hash\": \"0x%08X\", \"variant\": \"0x%08X\"}", &byte_a816a4, *(uint32 *)buf[16],
                                            *(uint32 *)(buf[16] + 4LL));
                        if (value_39 < 0 || 0x20000 - (int64)text_10 <= (uint64)(uint32)value_39)
                            return 4294967212LL;
                        text_10 += (uint32)value_39;
                        if ((uint32)value_66 != 1) {
                            value_42 = 0;
                            value_43 = (uint32)value_66 - 1LL;
                            pointer_2 = &s[value_37 + 1];
                            value_65 += (int64)text_16;
                            while (1) {
                                value_44 = pointer_2[value_42];
                                pointer_2[value_42] = value_44 + 1;
                                if (value_44)
                                    return 4294967274LL;
                                value_45 = snprintf(&outfit_list_json_v1003[(uint64)text_10], 0x20000LL - (uint64)text_10,
                                                    "%s\n        {\"hash\": \"0x%08X\", \"variant\": \"0x%08X\"}", ",",
                                                    *(uint32 *)(value_65 + 8 * value_42 - 4), *(uint32 *)(value_65 + 8 * value_42));
                                if (value_45 < 0 || 0x20000 - (int64)text_10 <= (uint64)(uint32)value_45)
                                    return 4294967212LL;
                                text_10 += (uint32)value_45;
                                if (value_43 == ++value_42) {
                                    value_17 = (uint64)text_18;
                                    text_11 = "\n      ";
                                    goto LABEL_74;
                                }
                            }
                        }
                        value_17 = (uint64)text_18;
                        text_11 = "\n      ";
                    } else {
                        text_11 = &byte_a816a4;
                    }
                LABEL_74:
                    text_12 = ",";
                    text_18 = text_10;
                    value_40 = 0x20000LL - (uint64)text_10;
                    if (value_67 == value_17)
                        text_12 = &byte_a816a4;
                    value_41 =
                        snprintf(&outfit_list_json_v1003[(uint64)text_10], 0x20000LL - (uint64)text_10, "%s]\n    }%s\n", text_11, text_12);
                    text_2 = (char *)buf[17];
                    if (value_41 < 0)
                        return 4294967212LL;
                    current_goodloader_status_bits_v1003 = current_goodloader_status_bits_v1003_2;
                    if (value_40 <= (uint32)value_41)
                        return 4294967212LL;
                    value_19 = value_66 + value_62;
                    text_18 += (uint32)value_41;
                    text_17 += 24;
                    value_18 = value_67 + 1;
                } while ((char *)(value_67 + 1) != text_14);
                value_21 = -22;
                if (value_19 != (uint32)current_goodloader_status_bits_v1003_2)
                    return value_21;
                value_58 = 0x20000LL - (uint64)text_18;
                value_59 = snprintf(&outfit_list_json_v1003[(uint64)text_18], 0x20000LL - (uint64)text_18, "  ]\n}\n",
                                    current_goodloader_status_bits_v1003_2, 4294967274LL);
                value_21 = -84;
                if (value_58 <= (uint32)value_59 || value_59 < 0)
                    return value_21;
                value_60 = (uint32)text_18 + value_59;
                if (value_60 < 0)
                    return (uint32)value_60;
                else
                    return ((int64 (*)())write_file_atomically_93410)("/data/leonida/config/outfits.json", outfit_list_json_v1003);
            }
            return result;
        }
        return 4294967212LL;
    }
    return result;
}

// Probably: checks a list of outfit hash and value pairs for allowed entries.
int64 validate_outfit_values_aff20(uint32 *pointer_1, int arg_1) {
    int64 result, value_2;
    int value_1, value_3, value_4, value_5;
    char value_6;
    bool value_7;

    result = 1;
    if (!arg_1)
        return result;
    result = 0;
    if ((*pointer_1 & 0xFFFFFC00) == 0xF0F10000)
        return result;
    if (!*pointer_1)
        return result;
    result = 1;
    if (arg_1 == 1)
        return result;
    value_1 = 0;
    value_2 = 0;
    value_3 = 0;
    value_4 = arg_1 - 1;
    while (1) {
        value_5 = pointer_1[2 * value_2 + 2];
        if (!value_1)
            break;
        if (value_5 != -252640768) {
            value_1 = 1;
        LABEL_20:
            value_6 = 0;
            return (uint8)value_6 & (value_1 == 0);
        }
        --value_1;
    LABEL_7:
        if (value_4 == (uint32)++value_2) {
            value_6 = 1;
            return (uint8)value_6 & (value_1 == 0);
        }
    }
    if ((value_5 & 0xFFFFFC00) != 0xF0F10000) {
        value_1 = 0;
        if (!value_5)
            goto LABEL_20;
        value_6 = 0;
        value_7 = value_3 == 0;
        value_3 = 0;
        if (!value_7)
            return (uint8)value_6 & (value_1 == 0);
        goto LABEL_7;
    }
    if (value_5 == -252640767) {
        value_3 = 1;
        value_1 = 0;
        if ((~pointer_1[2 * value_2 + 3] & 0x7F800000) == 0)
            goto LABEL_20;
        goto LABEL_7;
    }
    if ((value_5 & 0x200) == 0) {
        value_1 = (uint8)value_5;
        value_3 = 1;
        goto LABEL_7;
    }
    value_6 = 0;
    value_1 = 0;
    return (uint8)value_6 & (value_1 == 0);
}

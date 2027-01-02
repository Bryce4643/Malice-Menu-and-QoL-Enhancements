// ============================================================================
//  Stb Image
//  stb_image by Sean Barrett: reads and writes pictures.
//
//  In this file:
//    Stb Image                                    39
// ============================================================================

#include "functions.h"

// ============================================================================
//  Stb Image
// ============================================================================

// Tries each picture format to read width, height and channels.
int64 stbi__info_main(uint8 **pointer_1, uint32 *pointer_2, uint32 *pointer_3, uint32 *pointer_4) {
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6;
    uint32 value_1, value_3;
    int64 value_2, result, value_4, value_5;
    char value_6, value_7;
    int value_8, value_9, value_10;
    uint8 *pointer_5;
    uint8 *pointer_6;
    uint8 *pointer_7;
    uint8 *pointer_8;
    uint8 *pointer_9;
    uint8 *pointer_10;
    char *text_1;
    int64 *calloc_2;
    int64 *calloc_3;
    uint32 *pointer_11;
    uint32 *pointer_12;
    int *malloc_2;
    int *malloc_3;
    uint64 buffer_1[2];
    uint8 **pointer_13;
    int64 buffer_2[3];
    uint32 *pointer_14;
    uint32 *pointer_15;
    uint32 *pointer_16;
    uint32 buffer_3[8];

    pointer_15 = pointer_3;
    pointer_14 = pointer_4;
    pointer_16 = pointer_2;
    wide_1 = *((uint128 *)&pointer_1bd4d0 + 268372700);
    value_4 = (int64) * (&pointer_1bd4d0 + 536745402);
    wide_3 = wide_1;
    pointer_13 = pointer_1;
    value_5 = 0x8000000001LL;
    value_8 = 0;
    *(uint64 *)&wide_5 = &value_6;
    *(uint64 *)&wide_4 = &value_6;
    pointer_5 = *pointer_1;
    pointer_6 = pointer_1[1];
    value_1 = **pointer_1;
    if ((value_1 & 1) != 0) {
        pointer_7 = (uint8 *)*((uint64 *)pointer_5 + 1);
        pointer_8 = (uint8 *)*((uint64 *)pointer_5 + 2);
    } else {
        pointer_7 = (uint8 *)(value_1 >> 1);
        pointer_8 = pointer_5 + 1;
    }
    value_2 = 128;
    if ((uint64)(pointer_7 - pointer_6) < 0x80)
        value_2 = pointer_7 - pointer_6;
    pointer_9 = &pointer_8[(uint64)pointer_6];
    memcpy_import();
    pointer_1[1] = &pointer_6[value_2];
    pointer_10 = pointer_1[2];
    if (pointer_10)
        ((void (*)(char *, uint8 *))pointer_10)(&value_6, pointer_9);
    value_8 += wide_4 - wide_5;
    if (pointer_7 == pointer_6) {
        LOW32(value_5) = 0;
        text_1 = &value_7;
        value_6 = 0;
    } else {
        text_1 = &value_6 + value_2;
    }
    *(uint64 *)&wide_4 = &value_6;
    *((uint64 *)&wide_4 + 1) = text_1;
    *((uint64 *)&wide_5 + 1) = text_1;
    ((int64 (*)())memset)(buffer_3, 0, 28);
    calloc_2 = (int64 *)calloc(1u, 0x4888u);
    if (calloc_2) {
        calloc_3 = calloc_2;
        *calloc_2 = (int64)buffer_1;
        if ((uint32)stbi__jpeg_info_raw(calloc_2, 2u)) {
            wide_2 = *(uint64 *)*calloc_3;
            buffer_3[3] = 2 * (*(uint32 *)(*calloc_3 + 8) >= 3) + 1;
        LABEL_14:
            wide_6 = wide_2;
            free();
            *(uint64 *)&wide_2 = wide_6;
            goto LABEL_19;
        }
        *(uint128 *)(*calloc_3 + 192) = *(uint128 *)(*calloc_3 + 208);
        free();
    } else {
        *(&pointer_1bd4d0 + 536745409) = (uint8 *)((char *)&pointer_1bd4d0 + 4293961142LL);
    }
    buffer_2[0] = (int64)buffer_1;
    if ((uint32)stbi__parse_png_file(buffer_2, 2, 0)) {
        *(uint64 *)&wide_2 = *(uint64 *)buffer_2[0];
        buffer_3[3] = *(uint32 *)(buffer_2[0] + 8);
        goto LABEL_19;
    }
    *(uint128 *)(buffer_2[0] + 192) = *(uint128 *)(buffer_2[0] + 208);
    malloc_2 = (int *)malloc(13920);
    if (malloc_2) {
        malloc_3 = malloc_2;
        if ((uint32)stbi__gif_header(buffer_1, malloc_2, &buffer_3[3], 1)) {
            wide_2 = *(uint64 *)malloc_3;
            goto LABEL_14;
        }
        free();
        wide_4 = wide_5;
    } else {
        *(&pointer_1bd4d0 + 536745409) = (uint8 *)((char *)&pointer_1bd4d0 + 4293961142LL);
    }
    value_10 = 255;
    if (!stbi__bmp_parse_header(buffer_1, (int *)buffer_2)) {
        wide_2 = wide_5;
        *(&pointer_1bd4d0 + 536745409) = &pointer_1bd4d0 + 536745126;
        result = 0;
        wide_4 = wide_2;
        goto LABEL_25;
    }
    *(uint64 *)&wide_2 = buffer_1[0];
    buffer_3[3] = 4 - ((LOW32(buffer_2[0]) ^ 0x18 | value_9 ^ 0xFF000000) == 0 || value_9 == 0);
LABEL_19:
    pointer_11 = pointer_14;
    pointer_12 = pointer_15;
    if (pointer_16)
        *pointer_16 = wide_2;
    if (pointer_12)
        *pointer_12 = DWORD1(wide_2);
    result = 1;
    if (pointer_11)
        *pointer_11 = buffer_3[3];
LABEL_25:
    if ((uint64)wide_4 != *((uint64 *)&wide_4 + 1) && (uint64)wide_3) {
        if (*((uint64 *)&wide_3 + 1)) {
            value_3 = result;
            (*((void (**)(uint8 **, uint64, double))&wide_3 + 1))(pointer_13, (uint32)(wide_4 - DWORD2(wide_4)), *(double *)&wide_2);
            return value_3;
        }
    }
    return result;
}

// Returns a picture's size and channels from memory.
bool stbi_info_from_memory(int64 arg_1, int64 arg_2, int64 arg_3) {
    int128 wide_1;
    int value_1;
    uint8 *pointer_1;

    pointer_1 = (uint8 *)arg_1;
    wide_1 = 0u;
    return (uint32)stbi__info_main(&pointer_1, (uint32 *)arg_2, (uint32 *)arg_3, &value_1) != 0;
}

// Decodes a picture held in memory.
int64 stbi_load_from_memory(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int value_1;
    uint8 *buffer_1[3];

    buffer_1[0] = (uint8 *)arg_1;
    buffer_1[1] = 0;
    buffer_1[2] = (uint8 *)arg_4;
    value_1 = 0;
    return stbi__load_and_postprocess_8bit(buffer_1, (int *)arg_2, (uint32 *)arg_3, &value_1);
}

// Loads a picture and converts it to 8 bits per channel.
int64 stbi__load_and_postprocess_8bit(uint8 **pointer_1, int *pointer_2, uint32 *pointer_3, int64 arg_1) {
    int128 wide_1, wide_2;
    uint32 value_1, value_3, value_5;
    int64 value_2, result, value_6, value_8, value_9, i, value_10, value_11, malloc_3, value_12, value_13, value_14, value_18;
    int value_4;
    int value_7, value_17;
    uint64 malloc_2;
    Vec256 vector_1, vector_2, vector_3, vector_4;
    Vec128 vector_5;
    char value_15, value_16;
    uint8 *pointer_4;
    uint8 *pointer_5;
    uint8 *pointer_6;
    uint8 *pointer_7;
    uint8 *pointer_8;
    uint8 *pointer_9;
    char *text_1;
    uint32 *pointer_10;
    int *pointer_11;
    char buffer_1[16];
    uint8 **pointer_12;
    char *text_2;
    char *text_3;
    char *text_4;
    char *text_5;
    int buffer_2[3];
    uint32 *pointer_13;
    int *pointer_14;

    pointer_13 = pointer_3;
    value_18 = arg_1;
    pointer_14 = pointer_2;
    wide_1 = *((uint128 *)&pointer_1bd4d0 + 268372700);
    value_13 = (int64) * (&pointer_1bd4d0 + 536745402);
    wide_2 = wide_1;
    pointer_12 = pointer_1;
    value_14 = 0x8000000001LL;
    value_17 = 0;
    text_4 = &value_15;
    text_2 = &value_15;
    pointer_4 = *pointer_1;
    pointer_5 = pointer_1[1];
    value_1 = **pointer_1;
    if ((value_1 & 1) != 0) {
        pointer_6 = (uint8 *)*((uint64 *)pointer_4 + 1);
        pointer_7 = (uint8 *)*((uint64 *)pointer_4 + 2);
    } else {
        pointer_6 = (uint8 *)(value_1 >> 1);
        pointer_7 = pointer_4 + 1;
    }
    value_2 = 128;
    if ((uint64)(pointer_6 - pointer_5) < 0x80)
        value_2 = pointer_6 - pointer_5;
    pointer_8 = &pointer_7[(uint64)pointer_5];
    memcpy_import();
    pointer_1[1] = &pointer_5[value_2];
    pointer_9 = pointer_1[2];
    if (pointer_9)
        ((void (*)(char *, uint8 *))pointer_9)(&value_15, pointer_8);
    value_17 += (uint32)text_2 - (uint32)text_4;
    if (pointer_6 == pointer_5) {
        LOW32(value_14) = 0;
        text_1 = &value_16;
        value_15 = 0;
    } else {
        text_1 = &value_15 + value_2;
    }
    pointer_10 = pointer_13;
    pointer_11 = pointer_14;
    text_2 = &value_15;
    text_3 = text_1;
    text_5 = text_1;
    result = ((uint64 (*)())stbi__load_main)(buffer_1, pointer_14, pointer_13, value_18, buffer_2);
    if (result) {
        if (buffer_2[0] != 8) {
            value_3 = *pointer_10;
            value_4 = *pointer_11;
            if (((*pointer_11 | *pointer_10) & 0x80000000) != 0) {
            LABEL_17:
                value_6 = 4293959806LL;
            LABEL_27:
                *(&pointer_1bd4d0 + 536745409) = (uint8 *)((char *)&pointer_1bd4d0 + value_6);
                result = 0;
                goto LABEL_39;
            }
            if (value_3) {
                if ((int)(0x7FFFFFFF / value_3) < value_4)
                    goto LABEL_17;
                value_5 = value_4 * value_3;
                if (value_5 >= 0x20000000)
                    goto LABEL_17;
            } else {
                value_5 = 0;
            }
            value_7 = 4 * value_5;
            value_8 = result;
            malloc_2 = malloc(4 * value_5);
            if (!malloc_2) {
                free();
                value_6 = 4293961142LL;
                goto LABEL_27;
            }
            if (!value_5) {
            LABEL_38:
                malloc_3 = malloc_2;
                free();
                result = malloc_3;
                goto LABEL_39;
            }
            value_9 = 1;
            if (value_7 >= 2)
                value_9 = (uint32)value_7;
            if (value_5 == 1) {
                for (i = 0; i != value_9; ++i)
                LABEL_37:
                    AT(uint8, malloc_2, i) = *(uint8 *)(value_8 + 2 * i + 1);
                goto LABEL_38;
            }
            if (value_5 >= 0x10) {
                value_10 = 0;
                i = value_9 & 0x7FFFFFC0;
                do {
                    vector_1 = v256_psrlw(*(Vec256 *)(value_8 + 2 * value_10 + 32), 8);
                    vector_2 = v256_psrlw(*(Vec256 *)(value_8 + 2 * value_10), 8);
                    vector_3 = v256_psrlw(*(Vec256 *)(value_8 + 2 * value_10 + 64), 8);
                    vector_4 = v256_psrlw(*(Vec256 *)(value_8 + 2 * value_10 + 96), 8);
                    AT(Vec128, malloc_2, value_10) = v_packuswb(*(Vec128 *)vector_2.m256i_i8, *(Vec128 *)&vector_2.m256i_u64[2]);
                    *(Vec128 *)(malloc_2 + value_10 + 16) = v_packuswb(*(Vec128 *)vector_1.m256i_i8, *(Vec128 *)&vector_1.m256i_u64[2]);
                    *(Vec128 *)(malloc_2 + value_10 + 32) = v_packuswb(*(Vec128 *)vector_3.m256i_i8, *(Vec128 *)&vector_3.m256i_u64[2]);
                    *(Vec128 *)(malloc_2 + value_10 + 48) = v_packuswb(*(Vec128 *)vector_4.m256i_i8, *(Vec128 *)&vector_4.m256i_u64[2]);
                    value_10 += 64;
                } while (i != value_10);
                if (i == value_9)
                    goto LABEL_38;
                if ((value_9 & 0x38) == 0)
                    goto LABEL_37;
            } else {
                i = 0;
            }
            vector_5.m128i_i64[0] = stb_image_long_16d290;
            vector_5.m128i_i64[1] = stb_image_long_16d290;
            value_11 = i;
            i = value_9 & 0x7FFFFFF8;
            do {
                AT(uint64, malloc_2, value_11) = v_pshufb(*(Vec128 *)(value_8 + 2 * value_11), vector_5).m128i_u64[0];
                value_11 += 8;
            } while (i != value_11);
            if (i == value_9)
                goto LABEL_38;
            goto LABEL_37;
        }
    } else {
        result = 0;
    }
LABEL_39:
    if (text_2 != text_3 && (uint64)wide_2) {
        if (*((uint64 *)&wide_2 + 1)) {
            value_12 = result;
            (*((void (**)(uint8 **, uint64))&wide_2 + 1))(pointer_12, (uint32)((uint32)text_2 - (uint32)text_3));
            return value_12;
        }
    }
    return result;
}

// Reads JPEG headers up to the frame header for size information.
int64 stbi__jpeg_info_raw(int64 *calloc_2, uint32 arg_1) {
    int64 result, value_1, value_2;
    uint8 stbi_get_marker;
    int stbi_process_marker;

    calloc_2[2313] = 0xFFFFFFFF00000000LL;
    *((uint8 *)calloc_2 + 18472) = -1;
    if (stbi__get_marker(calloc_2) != -40) {
        value_2 = 4293960968LL;
    LABEL_15:
        *(&pointer_1bd4d0 + 536745409) = (uint8 *)((char *)&pointer_1bd4d0 + value_2);
        return 0;
    }
    result = 1;
    if (arg_1 != 1) {
        stbi_get_marker = stbi__get_marker(calloc_2);
    LABEL_4:
        if (stbi_get_marker == 0xC2 || (stbi_get_marker & 0xFE) == 0xC0) {
            *((uint32 *)calloc_2 + 4620) = stbi_get_marker == 0xC2;
            return stbi__process_frame_header((int **)calloc_2, arg_1);
        }
        stbi_process_marker = stbi__process_marker(calloc_2, stbi_get_marker);
        result = 0;
        if (stbi_process_marker) {
            while (1) {
                while (1) {
                    stbi_get_marker = stbi__get_marker(calloc_2);
                    if (stbi_get_marker != 0xFF)
                        goto LABEL_4;
                    value_1 = *calloc_2;
                    if (*(uint64 *)(*calloc_2 + 16))
                        break;
                LABEL_9:
                    if (AT(uint64, value_1, 192) >= AT(uint64, value_1, 200)) {
                    LABEL_18:
                        value_2 = 4293959786LL;
                        goto LABEL_15;
                    }
                }
                if ((*(uint32(**)(uint64))(value_1 + 32))(AT(uint64, value_1, 40))) {
                    if (!AT(uint32, value_1, 48))
                        goto LABEL_18;
                    goto LABEL_9;
                }
            }
        }
    }
    return result;
}

// Reads the next JPEG marker byte.
char stbi__get_marker(uint8 *calloc_2) {
    char result, value_2;
    int64 value_1, value_4, value_6;
    int value_3, value_5;
    char *text_1;
    char *text_2;
    char *text_3;
    char *text_4;
    char *text_5;
    char *text_6;

    result = calloc_2[18472];
    if (result != -1) {
        calloc_2[18472] = -1;
        return result;
    }
    value_1 = *(uint64 *)calloc_2;
    text_1 = *(char **)(*(uint64 *)calloc_2 + 192LL);
    if ((uint64)text_1 >= *(uint64 *)(*(uint64 *)calloc_2 + 200LL)) {
        if (!AT(uint32, value_1, 48))
            return -1;
        text_2 = (char *)(value_1 + 56);
        value_3 = (*(int64(**)(uint64, int64, uint64))(value_1 + 16))(AT(uint64, value_1, 40), value_1 + 56, AT(uint32, value_1, 52));
        AT(uint32, value_1, 184) += AT(uint32, value_1, 192) - AT(uint32, value_1, 208);
        if (value_3) {
            value_2 = *text_2;
            text_3 = &text_2[value_3];
        } else {
            AT(uint32, value_1, 48) = 0;
            text_3 = (char *)(value_1 + 57);
            AT(uint8, value_1, 56) = 0;
            value_2 = 0;
        }
        AT(uint64, value_1, 200) = text_3;
        AT(uint64, value_1, 192) = value_1 + 57;
    } else {
        AT(uint64, value_1, 192) = text_1 + 1;
        value_2 = *text_1;
    }
    result = -1;
    if (value_2 == -1) {
        while (1) {
            while (1) {
                value_4 = *(uint64 *)calloc_2;
                text_4 = *(char **)(*(uint64 *)calloc_2 + 192LL);
                if ((uint64)text_4 >= *(uint64 *)(*(uint64 *)calloc_2 + 200LL))
                    break;
                AT(uint64, value_4, 192) = text_4 + 1;
                result = *text_4;
                if (result != -1)
                    return result;
            }
            if (!AT(uint32, value_4, 48))
                break;
            text_5 = (char *)(value_4 + 56);
            value_5 = (*(int64(**)(uint64, int64, uint64))(value_4 + 16))(AT(uint64, value_4, 40), value_4 + 56, AT(uint32, value_4, 52));
            AT(uint32, value_4, 184) += AT(uint32, value_4, 192) - AT(uint32, value_4, 208);
            if (value_5) {
                value_6 = value_5;
                result = *text_5;
                text_6 = &text_5[value_6];
            } else {
                AT(uint32, value_4, 48) = 0;
                text_6 = (char *)(value_4 + 57);
                AT(uint8, value_4, 56) = 0;
                result = 0;
            }
            AT(uint64, value_4, 200) = text_6;
            AT(uint64, value_4, 192) = value_4 + 57;
            if (result != -1)
                return result;
        }
        return 0;
    }
    return result;
}

// Handles one JPEG marker segment such as tables or application data. Careful: this C does not know where the
// original gets r8 from; the ELF uses the exact code.
int64 stbi__process_marker(uint64 *calloc_2, int stbi_get_marker) {
    uint32 stbi_get16be, value_7, stbi_get16be_2, value_19, value_42, value_44, value_45;
    int64 value_1, value_3, value_6, value_8, value_9, value_10, value_11, value_12, value_14, value_18, value_21, value_23, value_24,
        value_25;
    int64 value_26, value_27, value_28, value_29, value_31, value_33, value_34, value_35, value_36, stbi_get16be_3, value_47, value_48,
        value_50, value_52;
    int64 value_54, value_55, value_56, value_58, value_60, value_62, value_64, value_65, value_67, value_68, value_69;
    int value_2, value_5, value_13, value_15, value_16, value_22, value_32, value_38, value_39, value_43, value_49, value_53, value_57,
        value_61;
    int value_63, value_66;
    uint8 value_4, value_17, value_20, value_46, stbi_get8;
    char value_30, value_41, value_51, value_59;
    int16 value_37, value_40;
    uint8 *pointer_1;
    int64 *calloc_3;
    uint8 *pointer_2;
    uint8 *pointer_3;
    uint8 *pointer_4;
    int64 *pointer_5;
    uint8 *pointer_6;
    uint8 *pointer_7;
    uint8 *pointer_8;
    uint64 *calloc_4;
    uint8 *pointer_9;
    uint8 *pointer_10;
    uint8 *pointer_11;
    uint8 *pointer_12;
    uint8 *pointer_13;
    uint8 *pointer_14;
    char *text_1;
    char *text_2;
    char *text_3;
    uint64 *pointer_15;
    int64 *calloc_5;
    uint8 *pointer_16;
    char *text_4;
    char *text_5;
    char *text_6;
    uint8 *pointer_17;
    char *text_7;
    char *text_8;
    char *text_9;
    uint32 buffer_1[16];
    uint64 *pointer_18;
    uint64 *pointer_19;
    uint8 *pointer_20;
    uint64 *calloc_6;

    // Never set in the original either: leftovers of the registers.
    value_47 = 0;
    calloc_6 = calloc_2;
    if (stbi_get_marker > 220) {
        if (stbi_get_marker == 221) {
            if ((uint32)stbi__get16be(*calloc_2) == 4) {
                *((uint32 *)calloc_2 + 4634) = stbi__get16be(*calloc_2);
                return 1;
            }
            value_12 = 4293959245LL;
        } else {
            if (stbi_get_marker != 255)
                goto LABEL_34;
            value_12 = 4293961027LL;
        }
    LABEL_95:
        *(&pointer_1bd4d0 + 536745409) = (uint8 *)((char *)&pointer_1bd4d0 + value_12);
        return 0;
    }
    if (stbi_get_marker == 196) {
        stbi_get16be_2 = stbi__get16be(*calloc_2);
        value_13 = stbi_get16be_2 - 2;
        if (stbi_get16be_2 < 3)
            return value_13 == 0;
        calloc_4 = calloc_2;
        pointer_19 = calloc_2 + 841;
        pointer_18 = calloc_2 + 1;
        while (1) {
            value_14 = *calloc_4;
            LOW32(pointer_20) = value_13;
            pointer_9 = *(uint8 **)(value_14 + 192);
            if ((uint64)pointer_9 >= AT(uint64, value_14, 200)) {
                if (AT(uint32, value_14, 48)) {
                    pointer_10 = (uint8 *)(value_14 + 56);
                    value_16 = (*(int64(**)(uint64, int64, uint64))(value_14 + 16))(AT(uint64, value_14, 40), value_14 + 56,
                                                                                    AT(uint32, value_14, 52));
                    AT(uint32, value_14, 184) += AT(uint32, value_14, 192) - AT(uint32, value_14, 208);
                    if (value_16) {
                        value_15 = *pointer_10;
                        pointer_11 = &pointer_10[value_16];
                    } else {
                        AT(uint32, value_14, 48) = 0;
                        pointer_11 = (uint8 *)(value_14 + 57);
                        AT(uint8, value_14, 56) = 0;
                        value_15 = 0;
                    }
                    calloc_4 = calloc_6;
                    AT(uint64, value_14, 200) = pointer_11;
                    AT(uint64, value_14, 192) = value_14 + 57;
                } else {
                    value_15 = 0;
                }
            } else {
                AT(uint64, value_14, 192) = pointer_9 + 1;
                value_15 = *pointer_9;
            }
            if ((uint8)value_15 > 0x1Fu)
                goto LABEL_96;
            value_17 = value_15 & 0xF;
            if ((value_15 & 0xFu) > 3)
                goto LABEL_96;
            value_18 = 0;
            value_19 = 0;
            LOW32(value_68) = value_15;
            do {
                value_21 = *calloc_4;
                pointer_12 = *(uint8 **)(*calloc_4 + 192LL);
                if ((uint64)pointer_12 < *(uint64 *)(*calloc_4 + 200LL)) {
                    AT(uint64, value_21, 192) = pointer_12 + 1;
                    value_20 = *pointer_12;
                } else if (AT(uint32, value_21, 48)) {
                    pointer_13 = (uint8 *)(value_21 + 56);
                    value_22 = (*(int64(**)(uint64, int64, uint64))(value_21 + 16))(AT(uint64, value_21, 40), value_21 + 56,
                                                                                    AT(uint32, value_21, 52));
                    AT(uint32, value_21, 184) += AT(uint32, value_21, 192) - AT(uint32, value_21, 208);
                    if (value_22) {
                        value_23 = value_22;
                        value_20 = *pointer_13;
                        pointer_14 = &pointer_13[value_23];
                    } else {
                        AT(uint32, value_21, 48) = 0;
                        pointer_14 = (uint8 *)(value_21 + 57);
                        AT(uint8, value_21, 56) = 0;
                        value_20 = 0;
                    }
                    calloc_4 = calloc_6;
                    AT(uint64, value_21, 200) = pointer_14;
                    AT(uint64, value_21, 192) = value_21 + 57;
                } else {
                    value_20 = 0;
                }
                buffer_1[value_18] = value_20;
                value_19 += value_20;
                ++value_18;
            } while (value_18 != 16);
            if (value_19 > 0x100) {
            LABEL_96:
                value_48 = 4293960030LL;
                goto LABEL_113;
            }
            value_24 = value_17;
            value_67 = value_17;
            if ((uint8)value_68 > 0xFu) {
                value_27 = 210LL * value_17;
                if (!(uint32)stbi__build_huffman((Vec256 *)&pointer_19[210 * value_24], buffer_1))
                    return 0;
                calloc_4 = calloc_6;
                value_26 = (int64)&calloc_6[value_27 + 969];
                if (!value_19)
                    goto LABEL_77;
            } else {
                value_25 = 210LL * value_17;
                if (!(uint32)stbi__build_huffman((Vec256 *)&pointer_18[210 * value_24], buffer_1))
                    return 0;
                calloc_4 = calloc_6;
                value_26 = (int64)&calloc_6[value_25 + 129];
                if (!value_19)
                    goto LABEL_77;
            }
            value_28 = value_19;
            value_29 = 0;
            value_69 = value_19;
            do {
                value_31 = *calloc_4;
                text_1 = *(char **)(*calloc_4 + 192LL);
                if ((uint64)text_1 < *(uint64 *)(*calloc_4 + 200LL)) {
                    AT(uint64, value_31, 192) = text_1 + 1;
                    value_30 = *text_1;
                } else if (AT(uint32, value_31, 48)) {
                    text_2 = (char *)(value_31 + 56);
                    value_32 = (*(int64(**)(uint64, int64, uint64))(value_31 + 16))(AT(uint64, value_31, 40), value_31 + 56,
                                                                                    AT(uint32, value_31, 52));
                    AT(uint32, value_31, 184) += AT(uint32, value_31, 192) - AT(uint32, value_31, 208);
                    if (value_32) {
                        value_33 = value_32;
                        value_30 = *text_2;
                        text_3 = &text_2[value_33];
                    } else {
                        AT(uint32, value_31, 48) = 0;
                        text_3 = (char *)(value_31 + 57);
                        AT(uint8, value_31, 56) = 0;
                        value_30 = 0;
                    }
                    value_28 = value_69;
                    calloc_4 = calloc_6;
                    AT(uint64, value_31, 200) = text_3;
                    AT(uint64, value_31, 192) = value_31 + 57;
                } else {
                    value_30 = 0;
                }
                *(uint8 *)(value_26 + value_29++) = value_30;
            } while (value_28 != value_29);
        LABEL_77:
            if ((uint8)value_68 >= 0x10u) {
                value_34 = 0;
                pointer_15 = &pointer_19[210 * value_67];
                value_35 = (int64)calloc_4 + (uint32)((uint32)value_67 << 10) + 13960;
                do {
                    value_36 = *((uint8 *)pointer_15 + value_34);
                    *(uint16 *)(value_35 + 2 * value_34) = 0;
                    if (value_36 != 255) {
                        value_37 = *((uint8 *)pointer_15 + value_36 + 1024);
                        value_38 = *((uint8 *)pointer_15 + value_36 + 1024) & 0xF;
                        if ((*((uint8 *)pointer_15 + value_36 + 1024) & 0xF) != 0) {
                            value_39 = *((uint8 *)pointer_15 + value_36 + 1280);
                            value_40 = value_38 + value_39;
                            if ((uint32)(value_38 + value_39) <= 9) {
                                value_41 = 9 - value_38;
                                value_42 = ((uint32)value_34 << value_39) & 0x1FF;
                                value_43 = (-1 << value_38) | 1;
                                value_44 = value_42 >> value_41;
                                if (value_42 >= 0x100)
                                    value_43 = 0;
                                value_45 = value_44 + value_43;
                                if ((char)value_45 == value_45)
                                    *(uint16 *)(value_35 + 2 * value_34) = value_40 | value_37 & 0xFFF0 | ((uint16)value_45 << 8);
                            }
                        }
                    }
                    ++value_34;
                } while (value_34 != 512);
            }
            value_13 = (uint32)pointer_20 - 17 - value_19;
            if (value_13 <= 0)
                return value_13 == 0;
        }
    }
    if (stbi_get_marker == 219) {
        stbi_get16be = stbi__get16be(*calloc_2);
        value_1 = stbi_get16be - 2;
        if (stbi_get16be < 3)
            return (uint32)value_1 == 0;
        calloc_3 = calloc_6;
        pointer_20 = (uint8 *)(&pointer_1bd4d0 + 536745182);
        while (1) {
            value_3 = *calloc_3;
            pointer_2 = *(uint8 **)(*calloc_3 + 192);
            if ((uint64)pointer_2 >= *(uint64 *)(*calloc_3 + 200)) {
                if (!AT(uint32, value_3, 48)) {
                    LOW32(pointer_1) = 0;
                    value_7 = 0;
                    goto LABEL_18;
                }
                pointer_1 = (uint8 *)(value_3 + 56);
                value_5 =
                    (*(int64(**)(uint64, int64, uint64))(value_3 + 16))(AT(uint64, value_3, 40), value_3 + 56, AT(uint32, value_3, 52));
                AT(uint32, value_3, 184) += AT(uint32, value_3, 192) - AT(uint32, value_3, 208);
                if (value_5) {
                    value_6 = value_5;
                    value_4 = *pointer_1;
                    pointer_3 = &pointer_1[value_6];
                } else {
                    AT(uint32, value_3, 48) = 0;
                    pointer_3 = (uint8 *)(value_3 + 57);
                    AT(uint8, value_3, 56) = 0;
                    value_4 = 0;
                }
                calloc_3 = calloc_6;
                AT(uint64, value_3, 200) = pointer_3;
                AT(uint64, value_3, 192) = value_3 + 57;
            } else {
                AT(uint64, value_3, 192) = pointer_2 + 1;
                value_4 = *pointer_2;
            }
            LOW8(pointer_1) = value_4 >= 0x10u;
            if (value_4 >= 0x10u && (value_4 & 0xF0) != 0x10) {
                value_48 = 4293959793LL;
                goto LABEL_113;
            }
            value_7 = value_4 & 0xF;
            if (value_7 > 3) {
                value_48 = 4293960461LL;
            LABEL_113:
                *(&pointer_1bd4d0 + 536745409) = (uint8 *)((char *)&pointer_1bd4d0 + value_48);
                return 0;
            }
        LABEL_18:
            pointer_4 = pointer_20;
            value_68 = value_1;
            value_8 = 64;
            LOW32(value_69) = (uint32)pointer_1;
            pointer_5 = &calloc_3[16 * value_7];
            do {
                value_10 = *calloc_3;
                if ((uint8)pointer_1) {
                    LOW16(pointer_6) = stbi__get16be(value_10);
                    calloc_3 = calloc_6;
                } else {
                    pointer_6 = *(uint8 **)(value_10 + 192);
                    if ((uint64)pointer_6 >= AT(uint64, value_10, 200)) {
                        if (AT(uint32, value_10, 48)) {
                            pointer_7 = (uint8 *)(value_10 + 56);
                            LOW32(pointer_6) = (*(int64(**)(uint64, int64, uint64))(value_10 + 16))(AT(uint64, value_10, 40), value_10 + 56,
                                                                                                    AT(uint32, value_10, 52));
                            AT(uint32, value_10, 184) += AT(uint32, value_10, 192) - AT(uint32, value_10, 208);
                            if ((uint32)pointer_6) {
                                value_11 = (int)pointer_6;
                                LOW8(pointer_6) = *pointer_7;
                                pointer_8 = &pointer_7[value_11];
                            } else {
                                AT(uint32, value_10, 48) = 0;
                                pointer_8 = (uint8 *)(value_10 + 57);
                                AT(uint8, value_10, 56) = 0;
                                LOW8(pointer_6) = 0;
                            }
                            AT(uint64, value_10, 200) = pointer_8;
                            calloc_3 = calloc_6;
                            LOW32(pointer_1) = value_69;
                            AT(uint64, value_10, 192) = value_10 + 57;
                        } else {
                            LOW8(pointer_6) = 0;
                        }
                    } else {
                        AT(uint64, value_10, 192) = pointer_6 + 1;
                        LOW8(pointer_6) = *pointer_6;
                    }
                    LOW16(pointer_6) = (uint8)pointer_6;
                }
                value_9 = *pointer_4++;
                --value_8;
                *((uint16 *)pointer_5 + value_9 + 6724) = (uint16)pointer_6;
            } while (value_8);
            value_2 = ((uint8)pointer_1 ^ 1) << 6;
            value_1 = (uint32)(value_2 + value_68 - 129);
            if (value_2 + (int)value_68 - 129 <= 0)
                return (uint32)value_1 == 0;
        }
    }
LABEL_34:
    if (stbi_get_marker != 254 && (stbi_get_marker & 0xFFFFFFF0) != 0xE0) {
        value_12 = 4293961182LL;
        goto LABEL_95;
    }
    stbi_get16be_3 = stbi__get16be(*calloc_2);
    if ((uint32)stbi_get16be_3 <= 1) {
        if (stbi_get_marker == 254)
            value_12 = 4293959088LL;
        else
            value_12 = 4293960863LL;
        goto LABEL_95;
    }
    if (stbi_get_marker == 224 && (uint32)stbi_get16be_3 >= 7) {
        calloc_5 = calloc_6;
        value_69 = stbi_get16be_3;
        value_49 = 1;
        value_50 = 5;
        pointer_16 = (char *)&pointer_1bd4d0 + 4293961255LL;
        do {
            value_52 = *calloc_5;
            text_4 = *(char **)(*calloc_5 + 192);
            if ((uint64)text_4 < *(uint64 *)(*calloc_5 + 200)) {
                AT(uint64, value_52, 192) = text_4 + 1;
                value_51 = *text_4;
            } else if (AT(uint32, value_52, 48)) {
                text_5 = (char *)(value_52 + 56);
                value_53 =
                    (*(int64(**)(uint64, int64, uint64))(value_52 + 16))(AT(uint64, value_52, 40), value_52 + 56, AT(uint32, value_52, 52));
                AT(uint32, value_52, 184) += AT(uint32, value_52, 192) - AT(uint32, value_52, 208);
                if (value_53) {
                    value_54 = value_53;
                    value_51 = *text_5;
                    text_6 = &text_5[value_54];
                } else {
                    AT(uint32, value_52, 48) = 0;
                    text_6 = (char *)(value_52 + 57);
                    AT(uint8, value_52, 56) = 0;
                    value_51 = 0;
                }
                calloc_5 = calloc_6;
                AT(uint64, value_52, 200) = text_6;
                AT(uint64, value_52, 192) = value_52 + 57;
            } else {
                value_51 = 0;
            }
            if (value_51 != *pointer_16)
                value_49 = 0;
            ++pointer_16;
            --value_50;
        } while (value_50);
        value_63 = value_69 - 7;
        if (value_49)
            *((uint32 *)calloc_5 + 4626) = 1;
    LABEL_136:
        LOW32(value_55) = value_63;
        goto LABEL_137;
    }
    calloc_5 = calloc_6;
    value_55 = (uint32)(stbi_get16be_3 - 2);
    if (stbi_get_marker == 238 && (uint32)stbi_get16be_3 >= 0xE) {
        value_56 = 4293959274LL;
        value_57 = 1;
        value_58 = 6;
        value_69 = stbi_get16be_3;
        pointer_17 = (char *)&pointer_1bd4d0 + 4293959274LL;
        do {
            value_60 = *calloc_5;
            text_7 = *(char **)(*calloc_5 + 192);
            if ((uint64)text_7 < *(uint64 *)(*calloc_5 + 200)) {
                value_56 = (int64)(text_7 + 1);
                AT(uint64, value_60, 192) = text_7 + 1;
                value_59 = *text_7;
            } else if (AT(uint32, value_60, 48)) {
                text_8 = (char *)(value_60 + 56);
                value_61 = (*(int64(**)(uint64, int64, uint64, int64, int64, int64))(value_60 + 16))(
                    AT(uint64, value_60, 40), value_60 + 56, AT(uint32, value_60, 52), value_56, value_47, value_55);
                AT(uint32, value_60, 184) += AT(uint32, value_60, 192) - AT(uint32, value_60, 208);
                if (value_61) {
                    value_62 = value_61;
                    value_59 = *text_8;
                    text_9 = &text_8[value_62];
                } else {
                    AT(uint32, value_60, 48) = 0;
                    text_9 = (char *)(value_60 + 57);
                    AT(uint8, value_60, 56) = 0;
                    value_59 = 0;
                }
                calloc_5 = calloc_6;
                AT(uint64, value_60, 200) = text_9;
                value_56 = value_60 + 57;
                AT(uint64, value_60, 192) = value_60 + 57;
            } else {
                value_59 = 0;
            }
            if (value_59 != *pointer_17)
                value_57 = 0;
            ++pointer_17;
            --value_58;
        } while (value_58);
        if (value_57) {
            stbi__get8(*calloc_5);
            stbi__get16be(*calloc_6);
            stbi__get16be(*calloc_6);
            stbi_get8 = stbi__get8(*calloc_6);
            calloc_5 = calloc_6;
            *((uint32 *)calloc_6 + 4627) = stbi_get8;
            value_63 = value_69 - 14;
        } else {
            value_63 = value_69 - 8;
        }
        goto LABEL_136;
    }
LABEL_137:
    value_46 = 1;
    if ((uint32)value_55) {
        value_64 = *calloc_5;
        if ((int)value_55 < 0) {
            AT(uint64, value_64, 192) = AT(uint64, value_64, 200);
            return value_46;
        }
        if (AT(uint64, value_64, 16)) {
            value_65 = AT(uint64, value_64, 192);
            value_66 = AT(uint64, value_64, 200) - value_65;
            if ((int)value_55 > value_66) {
                AT(uint64, value_64, 192) = AT(uint64, value_64, 200);
                (*(void (**)(uint64, uint64))(value_64 + 24))(AT(uint64, value_64, 40), (uint32)(value_55 - value_66));
                return value_46;
            }
        } else {
            value_65 = AT(uint64, value_64, 192);
        }
        AT(uint64, value_64, 192) = value_65 + (uint32)value_55;
    }
    return value_46;
}

// Reads the JPEG frame header and allocates the component buffers.
int64 stbi__process_frame_header(int **pointer_1, int arg_1) {
    uint32 stbi_get16be, stbi_get16be_2, stbi_get16be_3, stbi_get16be_5, value_17;
    int64 value_1, result, value_4, value_7, value_8, value_16, value_18, value_21, value_22, value_23, value_24, value_25, value_26,
        stbi_malloc_mad2;
    int64 stbi_malloc_mad3, value_35, value_36, value_37;
    int value_2, stbi_get16be_4, value_5, value_6, value_10, value_12, value_13, value_15, value_27, value_28, value_29, value_30, value_38;
    char value_3;
    uint8 value_9, value_11, value_14;
    int32 value_19, value_20, value_31, value_32, value_33, value_34;
    Vec256 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11;
    int128 wide_1, wide_2;
    Vec128 vector_12, vector_13, vector_14, vector_15;
    int *pointer_2;
    uint8 *pointer_3;
    char *text_1;
    char *text_2;
    char *text_3;
    char *text_4;
    int **pointer_4;
    uint8 *pointer_5;
    uint32 *pointer_6;
    uint8 *pointer_7;
    char *text_5;
    char *text_6;
    char *text_7;
    int **pointer_8;
    int **pointer_9;
    char *text_8;
    int *pointer_10;
    uint32 *pointer_11;
    uint8 *pointer_12;
    uint8 *pointer_13;
    int *pointer_14;

    pointer_2 = *pointer_1;
    stbi_get16be = stbi__get16be((int64)*pointer_1);
    if (stbi_get16be <= 0xA)
        goto LABEL_2;
    pointer_3 = (uint8 *)*((uint64 *)pointer_2 + 24);
    if ((uint64)pointer_3 >= *((uint64 *)pointer_2 + 25)) {
        if (!pointer_2[12])
            goto LABEL_16;
        text_1 = (char *)(pointer_2 + 14);
        stbi_get16be_2 = stbi_get16be;
        value_2 = (*((int64(**)(uint64, int *, uint64))pointer_2 + 2))(*((uint64 *)pointer_2 + 5), pointer_2 + 14, (uint32)pointer_2[13]);
        pointer_2[46] += pointer_2[48] - pointer_2[52];
        if (value_2) {
            value_3 = *text_1;
            text_2 = &text_1[value_2];
        } else {
            pointer_2[12] = 0;
            text_2 = (char *)pointer_2 + 57;
            *((uint8 *)pointer_2 + 56) = 0;
            value_3 = 0;
        }
        *((uint64 *)pointer_2 + 25) = text_2;
        *((uint64 *)pointer_2 + 24) = (char *)pointer_2 + 57;
        stbi_get16be = stbi_get16be_2;
        if (value_3 != 8)
            goto LABEL_16;
    } else {
        *((uint64 *)pointer_2 + 24) = pointer_3 + 1;
        if (*pointer_3 != 8) {
        LABEL_16:
            value_1 = 4293961197LL;
            goto LABEL_19;
        }
    }
    stbi_get16be_3 = stbi_get16be;
    stbi_get16be_4 = stbi__get16be(pointer_2);
    pointer_2[1] = stbi_get16be_4;
    if (!stbi_get16be_4) {
        value_1 = 4293961151LL;
        goto LABEL_19;
    }
    stbi_get16be_5 = stbi__get16be(pointer_2);
    *pointer_2 = stbi_get16be_5;
    if (!stbi_get16be_5) {
        value_1 = 4293961295LL;
        goto LABEL_19;
    }
    if ((uint32)pointer_2[1] >= 0x1001 || stbi_get16be_5 >= 0x1001) {
    LABEL_15:
        value_1 = 4293959806LL;
        goto LABEL_19;
    }
    value_4 = *((uint64 *)pointer_2 + 24);
    text_3 = (char *)*((uint64 *)pointer_2 + 25);
    if (value_4 >= (uint64)text_3) {
        if (!pointer_2[12]) {
        LABEL_67:
            value_1 = 4293960271LL;
            goto LABEL_19;
        }
        pointer_12 = pointer_2 + 14;
        value_5 = (*((int64(**)(uint64, int *, uint64))pointer_2 + 2))(*((uint64 *)pointer_2 + 5), pointer_2 + 14, (uint32)pointer_2[13]);
        pointer_2[46] += pointer_2[48] - pointer_2[52];
        if (value_5) {
            LOW8(value_4) = *pointer_12;
            text_3 = &pointer_12[value_5];
        } else {
            pointer_2[12] = 0;
            text_3 = (char *)pointer_2 + 57;
            *((uint8 *)pointer_2 + 56) = 0;
            LOW8(value_4) = 0;
        }
        text_4 = (char *)pointer_2 + 57;
        *((uint64 *)pointer_2 + 25) = text_3;
        *((uint64 *)pointer_2 + 24) = (char *)pointer_2 + 57;
    } else {
        text_4 = (char *)(value_4 + 1);
        *((uint64 *)pointer_2 + 24) = value_4 + 1;
        LOW8(value_4) = *(uint8 *)value_4;
    }
    if ((uint8)value_4 > 4u)
        goto LABEL_67;
    LOW32(value_4) = (uint8)value_4;
    value_6 = 26;
    if (!_bittest(&value_6, (uint8)value_4))
        goto LABEL_67;
    value_7 = (uint8)value_4;
    pointer_4 = pointer_1 + 2266;
    pointer_2[2] = (uint8)value_4;
    do {
        *pointer_4 = 0;
        pointer_4[3] = 0;
        pointer_4 += 12;
        --value_7;
    } while (value_7);
    if (stbi_get16be_3 != 3 * (uint8)value_4 + 8) {
    LABEL_2:
        value_1 = 4293959100LL;
        goto LABEL_19;
    }
    *((uint32 *)pointer_1 + 4628) = 0;
    if ((uint8)value_4) {
        pointer_5 = (uint8 *)(pointer_2 + 14);
        pointer_6 = (uint32 *)pointer_1 + 4523;
        value_8 = 0;
        pointer_7 = (char *)&pointer_1bd4d0 + 4293961535LL;
        while (1) {
            pointer_13 = pointer_7;
            pointer_11 = pointer_6;
            value_35 = value_8;
            if (text_4 >= text_3) {
                if (pointer_2[12]) {
                    value_10 = (*((int64(**)(uint64, int *, uint64))pointer_2 + 2))(*((uint64 *)pointer_2 + 5), pointer_2 + 14,
                                                                                    (uint32)pointer_2[13]);
                    pointer_2[46] += pointer_2[48] - pointer_2[52];
                    if (value_10) {
                        value_9 = *pointer_5;
                        pointer_7 = pointer_13;
                        pointer_6 = pointer_11;
                        text_5 = (char *)pointer_2 + 57;
                        text_3 = (char *)&pointer_5[value_10];
                    } else {
                        text_5 = (char *)pointer_2 + 57;
                        pointer_7 = pointer_13;
                        pointer_6 = pointer_11;
                        pointer_2[12] = 0;
                        *((uint8 *)pointer_2 + 56) = 0;
                        value_9 = 0;
                        text_3 = (char *)pointer_2 + 57;
                    }
                    *((uint64 *)pointer_2 + 25) = text_3;
                    *((uint64 *)pointer_2 + 24) = text_5;
                    text_4 = text_5;
                    LOW32(value_4) = pointer_2[2];
                } else {
                    value_9 = 0;
                }
            } else {
                *((uint64 *)pointer_2 + 24) = text_4 + 1;
                value_9 = *text_4++;
            }
            *(pointer_6 - 3) = value_9;
            if ((uint32)value_4 == 3 && value_9 == *pointer_7)
                ++*((uint32 *)pointer_1 + 4628);
            if (text_4 >= text_3) {
                if (!pointer_2[12]) {
                    *(pointer_6 - 2) = 0;
                    value_1 = 4293960409LL;
                    goto LABEL_19;
                }
                value_12 =
                    (*((int64(**)(uint64, int *, uint64))pointer_2 + 2))(*((uint64 *)pointer_2 + 5), pointer_2 + 14, (uint32)pointer_2[13]);
                pointer_2[46] += pointer_2[48] - pointer_2[52];
                if (value_12) {
                    value_11 = *pointer_5;
                    text_6 = (char *)pointer_2 + 57;
                    text_3 = (char *)&pointer_5[value_12];
                } else {
                    text_6 = (char *)pointer_2 + 57;
                    pointer_2[12] = 0;
                    *((uint8 *)pointer_2 + 56) = 0;
                    value_11 = 0;
                    text_3 = (char *)pointer_2 + 57;
                }
                pointer_7 = pointer_13;
                pointer_6 = pointer_11;
                text_4 = text_6;
                *((uint64 *)pointer_2 + 25) = text_3;
                *((uint64 *)pointer_2 + 24) = text_6;
            } else {
                *((uint64 *)pointer_2 + 24) = text_4 + 1;
                value_11 = *text_4++;
            }
            *(pointer_6 - 2) = value_11 >> 4;
            if ((uint8)(value_11 - 80) <= 0xBFu)
                goto LABEL_96;
            value_13 = value_11 & 0xF;
            *(pointer_6 - 1) = value_13;
            if ((uint32)(value_13 - 5) <= 0xFFFFFFFB) {
            LABEL_97:
                value_1 = 4293959816LL;
                goto LABEL_19;
            }
            if (text_4 >= text_3) {
                if (!pointer_2[12]) {
                    value_16 = value_35;
                    *pointer_6 = 0;
                    goto LABEL_65;
                }
                value_15 =
                    (*((int64(**)(uint64, int *, uint64))pointer_2 + 2))(*((uint64 *)pointer_2 + 5), pointer_2 + 14, (uint32)pointer_2[13]);
                pointer_2[46] += pointer_2[48] - pointer_2[52];
                if (value_15) {
                    value_14 = *pointer_5;
                    text_7 = (char *)pointer_2 + 57;
                    text_3 = (char *)&pointer_5[value_15];
                } else {
                    text_7 = (char *)pointer_2 + 57;
                    pointer_2[12] = 0;
                    *((uint8 *)pointer_2 + 56) = 0;
                    value_14 = 0;
                    text_3 = (char *)pointer_2 + 57;
                }
                pointer_7 = pointer_13;
                pointer_6 = pointer_11;
                text_4 = text_7;
                *((uint64 *)pointer_2 + 25) = text_3;
                *((uint64 *)pointer_2 + 24) = text_7;
            } else {
                *((uint64 *)pointer_2 + 24) = text_4 + 1;
                value_14 = *text_4++;
            }
            value_16 = value_35;
            *pointer_6 = value_14;
            if (value_14 >= 4u) {
                value_1 = 4293959397LL;
                goto LABEL_19;
            }
        LABEL_65:
            value_4 = pointer_2[2];
            value_8 = value_16 + 1;
            pointer_6 += 24;
            ++pointer_7;
            if (value_8 >= value_4)
                goto LABEL_69;
        }
    }
    value_4 = 0;
LABEL_69:
    result = 1;
    if (!arg_1) {
        value_17 = pointer_2[1];
        value_18 = value_4;
        value_38 = *pointer_2;
        if (!(uint32)stbi__mad3sizes_valid(*pointer_2, value_17, value_4, 0))
            goto LABEL_15;
        value_19 = 1;
        value_20 = 1;
        value_21 = value_18;
        if ((int)value_18 <= 0) {
        LABEL_89:
            *((uint32 *)pointer_1 + 4514) = value_20;
            *((uint32 *)pointer_1 + 4515) = value_19;
            *((uint32 *)pointer_1 + 4518) = 8 * value_20;
            *((uint32 *)pointer_1 + 4519) = 8 * value_19;
            *((uint32 *)pointer_1 + 4516) = (value_38 + 8 * value_20 - 1) / (uint32)(8 * value_20);
            *((uint32 *)pointer_1 + 4517) = (value_17 + 8 * value_19 - 1) / (8 * value_19);
            if ((int)value_18 <= 0)
                return 1;
            value_26 = 0;
            value_31 = value_19;
            value_32 = value_20;
            value_34 = value_19 - 1;
            text_8 = (char *)pointer_1 + 18172;
            value_33 = value_20 - 1;
            while (1) {
                value_27 = *((uint32 *)text_8 - 22);
                pointer_14 = (int *)text_8;
                value_28 = *((uint32 *)text_8 - 21);
                value_37 = value_26;
                value_36 = value_21;
                *((uint32 *)text_8 - 16) = (value_33 + value_27 * *pointer_2) / (uint32)value_20;
                *((uint32 *)text_8 - 15) = (value_34 + value_28 * pointer_2[1]) / (uint32)value_19;
                value_29 = *((uint32 *)pointer_1 + 4516) * value_27;
                *((uint32 *)text_8 - 14) = 8 * value_29;
                value_30 = *((uint32 *)pointer_1 + 4517) * value_28;
                *((uint32 *)text_8 - 13) = 8 * value_30;
                stbi_malloc_mad2 = stbi__malloc_mad2(8 * value_29, 8 * value_30, 15);
                pointer_10 = pointer_14;
                *(uint128 *)(pointer_14 - 7) = 0u;
                *(uint64 *)(pointer_14 - 3) = 0;
                *(uint64 *)(pointer_14 - 9) = stbi_malloc_mad2;
                if (!stbi_malloc_mad2)
                    break;
                value_21 = value_36;
                *(uint64 *)(pointer_14 - 11) = (stbi_malloc_mad2 + 15) & 0xFFFFFFFFFFFFFFF0LL;
                if (*((uint32 *)pointer_1 + 4620)) {
                    *(pointer_14 - 1) = value_29;
                    *pointer_14 = value_30;
                    stbi_malloc_mad3 = stbi__malloc_mad3(8 * value_29, 8 * value_30, 2u, 15);
                    *(uint64 *)(pointer_14 - 7) = stbi_malloc_mad3;
                    if (!stbi_malloc_mad3)
                        break;
                    *(uint64 *)(pointer_14 - 3) = (stbi_malloc_mad3 + 15) & 0xFFFFFFFFFFFFFFF0LL;
                    memset();
                    pointer_10 = pointer_14;
                    value_21 = (uint32)pointer_2[2];
                }
                value_19 = value_31;
                value_20 = value_32;
                text_8 = (char *)(pointer_10 + 24);
                value_26 = value_37 + 1;
                if (value_37 + 1 >= (int)value_21)
                    return 1;
            }
            *(&pointer_1bd4d0 + 536745409) = (uint8 *)((char *)&pointer_1bd4d0 + 4293961142LL);
            stbi__free_jpeg_components(pointer_1, value_37 + 1);
            return 0;
        }
        if ((uint32)value_18 >= 0x20) {
            vector_1.m256i_i32[0] = int_16c83c;
            vector_1.m256i_i32[1] = int_16c83c;
            vector_1.m256i_i32[2] = int_16c83c;
            vector_1.m256i_i32[3] = int_16c83c;
            vector_1.m256i_i32[4] = int_16c83c;
            vector_1.m256i_i32[5] = int_16c83c;
            vector_1.m256i_i32[6] = int_16c83c;
            vector_1.m256i_i32[7] = int_16c83c;
            pointer_8 = pointer_1 + 2633;
            value_23 = 0;
            value_22 = value_18 & 0x7FFFFFE0;
            vector_2 = vector_1;
            vector_3 = vector_1;
            vector_4 = vector_1;
            vector_5 = vector_1;
            vector_6 = vector_1;
            vector_7 = vector_1;
            vector_8 = vector_1;
            do {
                LOW32(wide_1) = *((uint32 *)&pointer_8[value_23 - 324] - 1);
                LOW32(wide_2) = *((uint32 *)&pointer_8[value_23 - 372] - 1);
                DWORD1(wide_1) = *((uint32 *)&pointer_8[value_23 - 312] - 1);
                DWORD1(wide_2) = *((uint32 *)&pointer_8[value_23 - 360] - 1);
                DWORD2(wide_1) = *((uint32 *)&pointer_8[value_23 - 300] - 1);
                DWORD2(wide_2) = *((uint32 *)&pointer_8[value_23 - 348] - 1);
                HIGH32(wide_1) = *((uint32 *)&pointer_8[value_23 - 288] - 1);
                HIGH32(wide_2) = *((uint32 *)&pointer_8[value_23 - 336] - 1);
                *(uint128 *)vector_9.m256i_i8 = wide_2;
                *(uint128 *)&vector_9.m256i_u64[2] = wide_1;
                LOW32(wide_2) = *((uint32 *)&pointer_8[value_23 - 276] - 1);
                vector_5 = v256_pmaxsd(vector_9, vector_5);
                LOW32(wide_1) = *((uint32 *)&pointer_8[value_23 - 228] - 1);
                DWORD1(wide_2) = *((uint32 *)&pointer_8[value_23 - 264] - 1);
                DWORD1(wide_1) = *((uint32 *)&pointer_8[value_23 - 216] - 1);
                DWORD2(wide_2) = *((uint32 *)&pointer_8[value_23 - 252] - 1);
                DWORD2(wide_1) = *((uint32 *)&pointer_8[value_23 - 204] - 1);
                HIGH32(wide_2) = *((uint32 *)&pointer_8[value_23 - 240] - 1);
                HIGH32(wide_1) = *((uint32 *)&pointer_8[value_23 - 192] - 1);
                *(uint128 *)vector_9.m256i_i8 = wide_2;
                *(uint128 *)&vector_9.m256i_u64[2] = wide_1;
                LOW32(wide_2) = *((uint32 *)&pointer_8[value_23 - 180] - 1);
                vector_6 = v256_pmaxsd(vector_9, vector_6);
                LOW32(wide_1) = *((uint32 *)&pointer_8[value_23 - 132] - 1);
                DWORD1(wide_2) = *((uint32 *)&pointer_8[value_23 - 168] - 1);
                DWORD1(wide_1) = *((uint32 *)&pointer_8[value_23 - 120] - 1);
                DWORD2(wide_2) = *((uint32 *)&pointer_8[value_23 - 156] - 1);
                DWORD2(wide_1) = *((uint32 *)&pointer_8[value_23 - 108] - 1);
                HIGH32(wide_2) = *((uint32 *)&pointer_8[value_23 - 144] - 1);
                HIGH32(wide_1) = *((uint32 *)&pointer_8[value_23 - 96] - 1);
                *(uint128 *)vector_9.m256i_i8 = wide_2;
                *(uint128 *)&vector_9.m256i_u64[2] = wide_1;
                LOW32(wide_2) = *((uint32 *)&pointer_8[value_23 - 84] - 1);
                vector_7 = v256_pmaxsd(vector_9, vector_7);
                LOW32(wide_1) = *((uint32 *)&pointer_8[value_23 - 36] - 1);
                DWORD1(wide_2) = *((uint32 *)&pointer_8[value_23 - 72] - 1);
                DWORD1(wide_1) = *((uint32 *)&pointer_8[value_23 - 24] - 1);
                DWORD2(wide_2) = *((uint32 *)&pointer_8[value_23 - 60] - 1);
                DWORD2(wide_1) = *((uint32 *)&pointer_8[value_23 - 12] - 1);
                HIGH32(wide_2) = *((uint32 *)&pointer_8[value_23 - 48] - 1);
                HIGH32(wide_1) = HIGH32(pointer_8[value_23 - 1]);
                *(uint128 *)vector_9.m256i_i8 = wide_2;
                *(uint128 *)&vector_9.m256i_u64[2] = wide_1;
                LOW32(wide_2) = pointer_8[value_23 - 372];
                vector_8 = v256_pmaxsd(vector_9, vector_8);
                LOW32(wide_1) = pointer_8[value_23 - 324];
                DWORD1(wide_2) = pointer_8[value_23 - 360];
                DWORD1(wide_1) = pointer_8[value_23 - 312];
                DWORD2(wide_2) = pointer_8[value_23 - 348];
                DWORD2(wide_1) = pointer_8[value_23 - 300];
                HIGH32(wide_2) = pointer_8[value_23 - 336];
                HIGH32(wide_1) = pointer_8[value_23 - 288];
                *(uint128 *)vector_9.m256i_i8 = wide_2;
                *(uint128 *)&vector_9.m256i_u64[2] = wide_1;
                LOW32(wide_2) = pointer_8[value_23 - 276];
                vector_1 = v256_pmaxsd(vector_9, vector_1);
                LOW32(wide_1) = pointer_8[value_23 - 228];
                DWORD1(wide_2) = pointer_8[value_23 - 264];
                DWORD1(wide_1) = pointer_8[value_23 - 216];
                DWORD2(wide_2) = pointer_8[value_23 - 252];
                DWORD2(wide_1) = pointer_8[value_23 - 204];
                HIGH32(wide_2) = pointer_8[value_23 - 240];
                HIGH32(wide_1) = pointer_8[value_23 - 192];
                *(uint128 *)vector_9.m256i_i8 = wide_2;
                *(uint128 *)&vector_9.m256i_u64[2] = wide_1;
                LOW32(wide_2) = pointer_8[value_23 - 180];
                vector_2 = v256_pmaxsd(vector_9, vector_2);
                LOW32(wide_1) = pointer_8[value_23 - 132];
                DWORD1(wide_2) = pointer_8[value_23 - 168];
                DWORD1(wide_1) = pointer_8[value_23 - 120];
                DWORD2(wide_2) = pointer_8[value_23 - 156];
                DWORD2(wide_1) = pointer_8[value_23 - 108];
                HIGH32(wide_2) = pointer_8[value_23 - 144];
                HIGH32(wide_1) = pointer_8[value_23 - 96];
                *(uint128 *)vector_9.m256i_i8 = wide_2;
                *(uint128 *)&vector_9.m256i_u64[2] = wide_1;
                LOW32(wide_2) = pointer_8[value_23 - 84];
                vector_3 = v256_pmaxsd(vector_9, vector_3);
                LOW32(wide_1) = pointer_8[value_23 - 36];
                DWORD1(wide_2) = pointer_8[value_23 - 72];
                DWORD1(wide_1) = pointer_8[value_23 - 24];
                DWORD2(wide_2) = pointer_8[value_23 - 60];
                DWORD2(wide_1) = pointer_8[value_23 - 12];
                HIGH32(wide_2) = pointer_8[value_23 - 48];
                HIGH32(wide_1) = pointer_8[value_23];
                value_23 += 384;
                *(uint128 *)vector_9.m256i_i8 = wide_2;
                *(uint128 *)&vector_9.m256i_u64[2] = wide_1;
                vector_4 = v256_pmaxsd(vector_9, vector_4);
            } while (384LL * (((uint32)value_18 >> 5) & 0x3FFFFFF) != value_23);
            vector_10 = v256_pmaxsd(v256_pmaxsd(vector_1, vector_2), v256_pmaxsd(vector_3, vector_4));
            vector_11 = v256_pmaxsd(v256_pmaxsd(vector_5, vector_6), v256_pmaxsd(vector_7, vector_8));
            vector_12 = v_pmaxsd(*(Vec128 *)vector_10.m256i_i8, *(Vec128 *)&vector_10.m256i_u64[2]);
            vector_13 = v_pmaxsd(*(Vec128 *)vector_11.m256i_i8, *(Vec128 *)&vector_11.m256i_u64[2]);
            vector_14 = v_pmaxsd(vector_12, v_pshufd(vector_12, 238));
            vector_15 = v_pmaxsd(vector_13, v_pshufd(vector_13, 238));
            value_19 = v_pmaxsd(vector_14, v_pshufd(vector_14, 85)).m128i_u32[0];
            value_20 = v_pmaxsd(vector_15, v_pshufd(vector_15, 85)).m128i_u32[0];
            if (value_22 == (uint32)value_18)
                goto LABEL_85;
        } else {
            value_19 = 1;
            value_22 = 0;
            value_20 = 1;
        }
        value_24 = (uint32)value_18 - value_22;
        pointer_9 = &pointer_1[12 * value_22 + 2261];
        do {
            if (*((uint32 *)pointer_9 - 1) > value_20)
                value_20 = *((uint32 *)pointer_9 - 1);
            if (*(uint32 *)pointer_9 > value_19)
                value_19 = *(uint32 *)pointer_9;
            pointer_9 += 12;
            --value_24;
        } while (value_24);
    LABEL_85:
        value_25 = 0;
        while (!(value_20 % HIGH_INT32(pointer_1[value_25 + 2260]))) {
            if (value_19 % LOW_INT32(pointer_1[value_25 + 2261]))
                goto LABEL_97;
            value_25 += 12;
            if (12LL * (uint32)value_18 == value_25)
                goto LABEL_89;
        }
    LABEL_96:
        value_1 = 4293960409LL;
    LABEL_19:
        *(&pointer_1bd4d0 + 536745409) = (uint8 *)((char *)&pointer_1bd4d0 + value_1);
        return 0;
    }
    return result;
}

// Reads one byte from the picture stream, refilling the buffer.
int64 stbi__get8(int64 arg_1) {
    int64 result, value_2, value_3;
    int value_1;
    uint8 *pointer_1;
    uint8 *pointer_2;

    pointer_1 = *(uint8 **)(arg_1 + 192);
    if ((uint64)pointer_1 >= AT(uint64, arg_1, 200)) {
        if (AT(uint32, arg_1, 48)) {
            pointer_2 = (uint8 *)(arg_1 + 56);
            value_1 = (*(int64(**)(uint64, int64, uint64))(arg_1 + 16))(AT(uint64, arg_1, 40), arg_1 + 56, AT(uint32, arg_1, 52));
            AT(uint32, arg_1, 184) += AT(uint32, arg_1, 192) - AT(uint32, arg_1, 208);
            if (value_1) {
                value_2 = value_1;
                result = *pointer_2;
                value_3 = (int64)&pointer_2[value_2];
            } else {
                AT(uint32, arg_1, 48) = 0;
                value_3 = arg_1 + 57;
                AT(uint8, arg_1, 56) = 0;
                result = 0;
            }
            AT(uint64, arg_1, 200) = value_3;
            AT(uint64, arg_1, 192) = arg_1 + 57;
        } else {
            return 0;
        }
    } else {
        AT(uint64, arg_1, 192) = pointer_1 + 1;
        return *pointer_1;
    }
    return result;
}

// Reads a big-endian 16-bit value from the stream.
int64 stbi__get16be(int64 arg_1) {
    uint64 value_1, value_4;
    uint8 value_2, value_7;
    int value_3, value_5;
    int64 value_6, value_8;
    uint8 *pointer_1;
    uint8 *pointer_2;
    uint8 *pointer_3;

    pointer_1 = *(uint8 **)(arg_1 + 192);
    value_1 = AT(uint64, arg_1, 200);
    if ((uint64)pointer_1 >= value_1) {
        if (AT(uint32, arg_1, 48)) {
            pointer_2 = (uint8 *)(arg_1 + 56);
            value_3 = (*(int64(**)(uint64, int64, uint64))(arg_1 + 16))(AT(uint64, arg_1, 40), arg_1 + 56, AT(uint32, arg_1, 52));
            AT(uint32, arg_1, 184) += AT(uint32, arg_1, 192) - AT(uint32, arg_1, 208);
            if (value_3) {
                value_2 = *pointer_2;
                value_4 = (uint64)&pointer_2[value_3];
            } else {
                AT(uint32, arg_1, 48) = 0;
                value_4 = arg_1 + 57;
                AT(uint8, arg_1, 56) = 0;
                value_2 = 0;
            }
            pointer_1 = (uint8 *)(arg_1 + 57);
            AT(uint64, arg_1, 200) = value_4;
            AT(uint64, arg_1, 192) = arg_1 + 57;
            if (arg_1 + 57 < value_4)
                goto LABEL_14;
        } else {
            value_2 = 0;
            if ((uint64)pointer_1 < value_1) {
            LABEL_14:
                AT(uint64, arg_1, 192) = pointer_1 + 1;
                value_7 = *pointer_1;
                return (value_2 << 8) | (uint32)value_7;
            }
        }
    } else {
        AT(uint64, arg_1, 192) = pointer_1 + 1;
        value_2 = *pointer_1++;
        if ((uint64)pointer_1 < value_1)
            goto LABEL_14;
    }
    if (AT(uint32, arg_1, 48)) {
        pointer_3 = (uint8 *)(arg_1 + 56);
        value_5 = (*(int64(**)(uint64, int64, uint64))(arg_1 + 16))(AT(uint64, arg_1, 40), arg_1 + 56, AT(uint32, arg_1, 52));
        AT(uint32, arg_1, 184) += AT(uint32, arg_1, 192) - AT(uint32, arg_1, 208);
        if (value_5) {
            value_6 = value_5;
            value_7 = *pointer_3;
            value_8 = (int64)&pointer_3[value_6];
        } else {
            AT(uint32, arg_1, 48) = 0;
            value_8 = arg_1 + 57;
            AT(uint8, arg_1, 56) = 0;
            value_7 = 0;
        }
        AT(uint64, arg_1, 200) = value_8;
        AT(uint64, arg_1, 192) = arg_1 + 57;
    } else {
        value_7 = 0;
    }
    return (value_2 << 8) | (uint32)value_7;
}

// Builds JPEG Huffman decoding tables from code length counts. Careful: this C does not know where the original
// gets ymm0 from; the ELF uses the exact code.
int64 stbi__build_huffman(Vec256 *pointer_1, int64 arg_1) {
    Vec256 vector_1, vector_2;
    int64 value_1, value_5, value_6, value_8, value_11, result, value_12, i, value_15;
    int value_2, value_3, value_4, value_7, value_9;
    int32 value_10;
    uint64 value_13;
    char value_14;
    char *text_1;
    int16 *pointer_2;
    uint8 *pointer_3;
    int8 *pointer_4;

    // Never set in the original either: leftovers of the registers.
    memset_zero(vector_1);
    value_1 = 0;
    value_2 = 0;
    text_1 = (char *)&pointer_1bd4d0 + 4293960257LL;
    while (*(int *)(arg_1 + 4 * value_1) <= 0) {
    LABEL_2:
        if (++value_1 == 16) {
            value_6 = value_2;
            value_7 = 0;
            value_8 = 1;
            value_9 = 0;
            pointer_1[40].m256i_i8[value_6] = 0;
            text_1 = (char *)&pointer_1bd4d0 + 4293959019LL;
            while (1) {
                pointer_1[50].m256i_i32[value_8 + 3] = value_9 - value_7;
                if (value_8 == pointer_1[40].m256i_u8[value_9]) {
                    pointer_2 = &pointer_1[16].m256i_i16[value_9];
                    pointer_3 = &pointer_1[40].m256i_u8[value_9 + 1];
                    do {
                        *pointer_2++ = value_7++;
                        ++value_9;
                        value_11 = *pointer_3++;
                    } while (value_8 == value_11);
                    if ((uint32)(value_7 - 1) >> value_8)
                        break;
                }
                value_10 = value_7 << (16 - value_8);
                value_7 *= 2;
                pointer_1[48].m256i_i32[++value_8] = value_10;
                if (value_8 == 17) {
                    vector_2 = v256_pcmpeqd(vector_1, vector_1);
                    result = 1;
                    pointer_1[50].m256i_i32[2] = -1;
                    *pointer_1 = vector_2;
                    pointer_1[1] = vector_2;
                    pointer_1[2] = vector_2;
                    pointer_1[3] = vector_2;
                    pointer_1[4] = vector_2;
                    pointer_1[5] = vector_2;
                    pointer_1[6] = vector_2;
                    pointer_1[7] = vector_2;
                    pointer_1[8] = vector_2;
                    pointer_1[9] = vector_2;
                    pointer_1[10] = vector_2;
                    pointer_1[11] = vector_2;
                    pointer_1[12] = vector_2;
                    pointer_1[13] = vector_2;
                    pointer_1[14] = vector_2;
                    pointer_1[15] = vector_2;
                    if (value_9 > 0) {
                        value_12 = (uint32)value_9;
                        for (i = 0; i != value_12; ++i) {
                            value_13 = pointer_1[40].m256i_u8[i];
                            if (value_13 <= 9) {
                                value_14 = 9 - value_13;
                                value_15 = 0;
                                pointer_4 = &pointer_1->m256i_i8[(uint64)pointer_1[16].m256i_u16[i] << (9 - (uint8)value_13)];
                                do
                                    pointer_4[value_15++] = i;
                                while (!((uint32)value_15 >> value_14));
                            }
                        }
                    }
                    return result;
                }
            }
            goto LABEL_16;
        }
    }
    value_3 = 256;
    if (value_2 >= 257)
        value_3 = value_2;
    value_4 = value_2 - value_3;
    value_5 = 0;
    while (1) {
        pointer_1[40].m256i_i8[value_2 + value_5] = value_1 + 1;
        if (!((uint32)value_5 + value_4))
            break;
        if ((int)++value_5 >= *(uint32 *)(arg_1 + 4 * value_1)) {
            value_2 += value_5;
            goto LABEL_2;
        }
    }
LABEL_16:
    *(&pointer_1bd4d0 + 536745409) = text_1;
    return 0;
}

// Skips bytes of the picture stream.
void stbi__skip(int64 arg_1, int arg_2) {
    int64 value_1, value_3;
    int value_2;

    if (arg_2) {
        if (arg_2 < 0) {
            value_3 = AT(uint64, arg_1, 200);
        } else {
            if (AT(uint64, arg_1, 16)) {
                value_1 = AT(uint64, arg_1, 192);
                value_2 = AT(uint64, arg_1, 200) - value_1;
                if (arg_2 > value_2) {
                    AT(uint64, arg_1, 192) = AT(uint64, arg_1, 200);
                    (*(void (**)(uint64, uint64))(arg_1 + 24))(AT(uint64, arg_1, 40), (uint32)(arg_2 - value_2));
                    return;
                }
            } else {
                value_1 = AT(uint64, arg_1, 192);
            }
            value_3 = value_1 + (uint32)arg_2;
        }
        AT(uint64, arg_1, 192) = value_3;
    }
}

// Checks that a product of three sizes plus one does not overflow.
int64 stbi__mad3sizes_valid(int arg_1, uint32 arg_2, uint32 arg_3, int arg_4) {
    int64 value_1;
    int value_2;

    LOW32(value_1) = 0;
    if (((arg_1 | arg_2) & 0x80000000) == 0) {
        if (!arg_2 || (LOW32(value_1) = 0, (int)(0x7FFFFFFF / arg_2) >= arg_1)) {
            value_2 = arg_1 * arg_2;
            LOW32(value_1) = 0;
            if (((arg_3 | value_2) & 0x80000000) == 0) {
                if (!arg_3)
                    return (arg_4 ^ 0x7FFFFFFF) >= (int)(arg_3 * value_2);
                LOW32(value_1) = 0;
                if ((int)(0x7FFFFFFF / arg_3) >= value_2)
                    return (arg_4 ^ 0x7FFFFFFF) >= (int)(arg_3 * value_2);
            }
        }
    }
    return (uint32)value_1;
}

// Allocates two sizes multiplied plus an extra after overflow checks.
int64 stbi__malloc_mad2(int arg_1, uint32 arg_2, int arg_3) {
    int value_1;

    if (((arg_1 | arg_2) & 0x80000000) != 0 || arg_2 && (int)(0x7FFFFFFF / arg_2) < arg_1)
        return 0;
    value_1 = arg_1 * arg_2;
    if ((arg_3 ^ 0x7FFFFFFF) < value_1)
        return 0;
    else
        return malloc(arg_3 + value_1);
}

// Frees the buffers of the JPEG components.
int64 stbi__free_jpeg_components(int64 arg_1, uint32 arg_2) {
    int64 value_1, result, value_2;

    if ((int)arg_2 > 0) {
        value_1 = 0;
        result = 32LL * arg_2;
        value_2 = arg_1 + 18160;
        do {
            if (*(uint64 *)(value_2 + value_1 - 24)) {
                result = free();
                *(uint128 *)(value_2 + value_1 - 32) = 0u;
            }
            if (*(uint64 *)(value_2 + value_1 - 16)) {
                result = free();
                *(uint64 *)(value_2 + value_1 - 16) = 0;
                AT(uint64, value_2, value_1) = 0;
            }
            if (*(uint64 *)(value_2 + value_1 - 8)) {
                result = free();
                *(uint64 *)(value_2 + value_1 - 8) = 0;
            }
            value_1 += 96;
        } while (96LL * arg_2 != value_1);
    }
    return result;
}

// Allocates three sizes multiplied plus an extra after overflow checks.
int64 stbi__malloc_mad3(int arg_1, uint32 arg_2, uint32 arg_3, int arg_4) {
    int value_1, value_2;

    if (((arg_1 | arg_2) & 0x80000000) != 0 || arg_2 && (int)(0x7FFFFFFF / arg_2) < arg_1)
        return 0;
    value_1 = arg_1 * arg_2;
    if (((arg_3 | value_1) & 0x80000000) != 0 || arg_3 && (int)(0x7FFFFFFF / arg_3) < value_1)
        return 0;
    value_2 = arg_3 * value_1;
    if ((arg_4 ^ 0x7FFFFFFF) < value_2)
        return 0;
    else
        return malloc(arg_4 + value_2);
}

// Walks the PNG chunks and decodes the picture.
int64 stbi__parse_png_file(int64 *pointer_1, int arg_1, int arg_2) {
    int64 value_1, value_2, value_6, value_11, value_12, stbi_realloc_sized_2, value_20, value_21, value_28, value_30, value_31, value_32,
        value_33, value_35;
    int64 value_36, value_39, value_48, value_54, value_59, value_65, value_67, value_73, value_75, value_77, value_78, value_79, value_80,
        value_86;
    int64 value_87, value_90, value_91, value_92, value_93, value_94, value_95, value_98, value_99, value_100, value_101, value_102,
        value_103, value_104;
    int64 value_105, value_106, value_107, value_108, value_109, value_110, value_111, value_112, value_113, value_114, value_115,
        value_117, value_118, value_119;
    int64 value_120, value_121, value_122, value_123, value_124, value_125, value_126, value_127, value_128, value_129, value_130,
        value_131, value_132, value_133;
    int64 value_134, value_135, value_136, value_137, value_138, value_139, value_140, value_141, value_142, value_143, value_144,
        value_145, value_146, value_148;
    int64 value_149, value_150, value_152, value_157, value_159, value_160, value_161, value_166;
    char value_3, stbi_get16be_7, value_88, value_89, value_165;
    int value_4, stbi_get16be_2, stbi_get16be_3, value_7, value_8, value_9, value_10, value_14, value_15, value_24, value_26, value_27,
        value_29, value_37;
    int value_38, value_42, value_44, value_49, value_51, value_52, value_53, value_56, value_57, value_58, value_60, value_62, value_64,
        value_68;
    int value_70, value_74, value_81, value_147, value_151, value_153, value_155, value_156, value_167;
    uint32 value_5, stbi_get16be, value_16, value_17, value_18, stbi_get16be_5, stbi_get16be_6, value_19, value_34, value_45, value_46,
        value_47, value_55, value_61;
    uint32 value_63, value_66, value_69, value_71, value_72, value_82, value_84, value_96, value_97, value_116, value_154;
    int16 stbi_get16be_4, value_164;
    uint8 value_13, value_22, value_23, value_25, value_41, stbi_get8;
    uint64 value_40, value_43, value_50, malloc_11, value_76, value_85, malloc_13, malloc_14, malloc_15, malloc_16, value_158, value_162,
        value_163, malloc_17;
    bool value_83;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_12,
        vector_13, vector_14;
    Vec128 vector_15, vector_16, vector_17, vector_18, vector_19, vector_20, vector_21, vector_22, vector_23, vector_24, vector_25,
        vector_26, vector_27, vector_28;
    Vec128 vector_29, vector_30, vector_31, vector_32, vector_33, vector_34, vector_35, vector_36, vector_37, vector_38, vector_39,
        vector_40, vector_41, vector_42;
    Vec128 vector_43, vector_44, vector_45, vector_46, vector_47, vector_48, vector_49, vector_50, vector_51, vector_52, vector_53,
        vector_54, vector_55, vector_56;
    Vec128 vector_57, vector_58, vector_59, vector_60, vector_61, vector_62, vector_63, vector_64, vector_65, vector_66, vector_67,
        vector_68, vector_69, vector_70;
    Vec128 vector_71, vector_72, vector_73, vector_74, vector_75, vector_76, vector_77, vector_78, vector_79, vector_80, vector_81,
        vector_82, vector_83, vector_84;
    Vec128 vector_85, vector_86, vector_87, vector_88, vector_89, vector_90, vector_91, vector_92, vector_93, vector_94, vector_95,
        vector_96, vector_97, vector_98;
    Vec128 vector_99, vector_100, vector_101, vector_102, vector_103, vector_104, vector_105, vector_106, vector_107, vector_108,
        vector_109, vector_110, vector_111, vector_112;
    Vec128 vector_113, vector_114, vector_115, vector_116, vector_117, vector_118, vector_119, vector_120, vector_121, vector_122,
        vector_123, vector_124, vector_125, vector_126;
    Vec128 vector_127, vector_128, vector_129, vector_130, vector_131, vector_132, vector_133, vector_134, vector_135, vector_136,
        vector_137, vector_138, vector_139, vector_140;
    Vec128 vector_141, vector_142, vector_143, vector_144, vector_145, vector_146, vector_147, vector_148, vector_149, vector_150,
        vector_151, vector_152, vector_153, vector_154;
    Vec128 vector_155, vector_156, vector_157, vector_158, vector_159, vector_160, vector_161, vector_162, vector_163, vector_164,
        vector_165, vector_166, vector_167, vector_168;
    Vec128 vector_169, vector_170, vector_171, vector_172, vector_173, vector_174, vector_175, vector_176, vector_177, vector_178,
        vector_179, vector_180, vector_181, vector_182;
    Vec128 vector_183, vector_184, vector_185, vector_186, vector_187, vector_188, vector_189, vector_192, vector_193;
    Vec256 vector_190, vector_191, vector_194, vector_195, vector_196, vector_197, vector_198, vector_199, vector_200, vector_201,
        vector_202, vector_203;
    uint8 *pointer_2;
    char *malloc_2;
    char *malloc_3;
    char *text_1;
    uint8 *pointer_3;
    char *malloc_4;
    uint8 *malloc_5;
    int64 *stbi_realloc_sized;
    uint8 *pointer_4;
    uint8 *pointer_5;
    uint8 *malloc_6;
    int64 *pointer_6;
    uint8 *pointer_7;
    uint8 *malloc_7;
    uint8 *pointer_8;
    char *text_2;
    uint8 *pointer_9;
    uint8 *malloc_8;
    int64 *pointer_10;
    void *pointer_11;
    uint8 *malloc_9;
    uint8 *malloc_10;
    int64 *pointer_12;
    uint8 *pointer_13;
    uint8 **pointer_14;
    uint8 **pointer_15;
    uint32 *pointer_16;
    int64 *pointer_17;
    uint8 *malloc_12;
    int64 *pointer_18;
    uint64 buffer_1[4];
    uint8 buffer_2[1032];
    uint8 **pointer_19;
    uint8 **pointer_20;
    uint8 **pointer_21;
    uint8 **pointer_22;
    uint16 buffer_3[3];
    uint8 *pointer_23;
    char *text_3;
    uint8 *pointer_24;
    int64 *pointer_25;
    int64 *pointer_26;

    value_165 = 0;
    value_164 = 0;
    value_153 = arg_2;
    LOW32(value_163) = arg_1;
    value_1 = 8;
    value_2 = *pointer_1;
    pointer_25 = pointer_1 + 1;
    *((uint32 *)pointer_1 + 9) = 0;
    AT(uint128, pointer_1, 1) = 0u;
    pointer_1[3] = 0;
    pointer_2 = &pointer_1bd4d0 - 41058;
    pointer_24 = (uint8 *)(value_2 + 56);
    malloc_17 = value_2 + 57;
    malloc_2 = *(char **)(value_2 + 192);
    malloc_3 = *(char **)(value_2 + 200);
    text_1 = (char *)(value_2 + 56);
    do {
        if (malloc_2 >= malloc_3) {
            if (AT(uint32, value_2, 48)) {
                value_4 =
                    (*(int64(**)(uint64, int64, uint64))(value_2 + 16))(AT(uint64, value_2, 40), value_2 + 56, AT(uint32, value_2, 52));
                AT(uint32, value_2, 184) += AT(uint32, value_2, 192) - AT(uint32, value_2, 208);
                if (value_4) {
                    value_3 = *text_1;
                    malloc_2 = (char *)malloc_17;
                    malloc_3 = &text_1[value_4];
                } else {
                    malloc_2 = (char *)malloc_17;
                    AT(uint32, value_2, 48) = 0;
                    AT(uint8, value_2, 56) = 0;
                    value_3 = 0;
                    malloc_3 = malloc_2;
                }
                AT(uint64, value_2, 200) = malloc_3;
                AT(uint64, value_2, 192) = malloc_2;
            } else {
                value_3 = 0;
            }
        } else {
            AT(uint64, value_2, 192) = malloc_2 + 1;
            value_3 = *malloc_2++;
        }
        if (value_3 != *pointer_2) {
            value_6 = 4293959280LL;
            goto LABEL_15;
        }
        ++pointer_2;
        --value_1;
    } while (value_1);
    pointer_26 = pointer_1;
    value_5 = 1;
    if ((uint32)value_163 == 1)
        return value_5;
    LOW32(value_166) = 1;
    LOW32(value_158) = 0;
    value_167 = 0;
    value_160 = 0;
    value_159 = 0;
    text_3 = (char *)&pointer_1bd4d0 + 4293961538LL;
    value_157 = 0;
    value_162 = 0;
    value_152 = 0;
    while (1) {
        stbi_get16be = (uint32)stbi__get16be(value_2) << 16;
        stbi_get16be_2 = stbi__get16be(value_2);
        value_161 = stbi_get16be_2 | stbi_get16be;
        stbi_get16be_3 = stbi__get16be(value_2);
        stbi_get16be_4 = stbi_get16be_3;
        value_7 = (stbi_get16be_3 << 16) | stbi__get16be(value_2);
        if (value_7 <= 1229472849)
            break;
        if (value_7 == 1229472850) {
            if (!(uint32)value_166) {
                value_6 = 4293961168LL;
                goto LABEL_15;
            }
            if ((uint32)value_161 != 13) {
                value_6 = 4293961303LL;
                goto LABEL_15;
            }
            stbi_get16be_5 = (uint32)stbi__get16be(value_2) << 16;
            *(uint32 *)value_2 = stbi_get16be_5 | stbi__get16be(value_2);
            stbi_get16be_6 = (uint32)stbi__get16be(value_2) << 16;
            value_19 = stbi_get16be_6 | stbi__get16be(value_2);
            AT(uint32, value_2, 4) = value_19;
            if (value_19 >= 0x1001 || *(uint32 *)value_2 >= 0x1001u) {
            LABEL_167:
                value_6 = 4293959806LL;
                goto LABEL_15;
            }
            pointer_4 = *(uint8 **)(value_2 + 192);
            pointer_5 = *(uint8 **)(value_2 + 200);
            if (pointer_4 >= pointer_5) {
                pointer_6 = pointer_26;
                pointer_7 = pointer_24;
                malloc_7 = (uint8 *)malloc_17;
                if (!AT(uint32, value_2, 48)) {
                    *((uint32 *)pointer_26 + 8) = 0;
                    value_6 = 4293960095LL;
                    goto LABEL_15;
                }
                LOW32(pointer_4) =
                    (*(int64(**)(uint64, uint8 *, uint64))(value_2 + 16))(AT(uint64, value_2, 40), pointer_24, AT(uint32, value_2, 52));
                AT(uint32, value_2, 184) += AT(uint32, value_2, 192) - AT(uint32, value_2, 208);
                if ((uint32)pointer_4) {
                    value_30 = (int)pointer_4;
                    LOW8(pointer_4) = *pointer_7;
                    pointer_5 = &pointer_7[value_30];
                } else {
                    AT(uint32, value_2, 48) = 0;
                    AT(uint8, value_2, 56) = 0;
                    LOW8(pointer_4) = 0;
                    pointer_5 = malloc_7;
                }
                malloc_6 = malloc_7;
                AT(uint64, value_2, 200) = pointer_5;
                AT(uint64, value_2, 192) = malloc_7;
            } else {
                malloc_6 = pointer_4 + 1;
                pointer_6 = pointer_26;
                pointer_7 = pointer_24;
                malloc_7 = (uint8 *)malloc_17;
                AT(uint64, value_2, 192) = pointer_4 + 1;
                LOW8(pointer_4) = *pointer_4;
            }
            LOW32(pointer_4) = (uint8)pointer_4;
            *((uint32 *)pointer_6 + 8) = (uint8)pointer_4;
            if ((uint8)pointer_4 > 0x10u || (pointer_11 = 0x10116LL, !_bittest((const int *)&pointer_11, (uint8)pointer_4))) {
                value_6 = 4293960095LL;
                goto LABEL_15;
            }
            if (malloc_6 < pointer_5) {
                AT(uint64, value_2, 192) = malloc_6 + 1;
                value_41 = *malloc_6;
                if (*malloc_6 >= 7u)
                    goto LABEL_171;
                goto LABEL_149;
            }
            if (AT(uint32, value_2, 48)) {
                value_42 =
                    (*(int64(**)(uint64, uint8 *, uint64))(value_2 + 16))(AT(uint64, value_2, 40), pointer_7, AT(uint32, value_2, 52));
                AT(uint32, value_2, 184) += AT(uint32, value_2, 192) - AT(uint32, value_2, 208);
                if (value_42) {
                    malloc_9 = &pointer_7[value_42];
                    value_41 = *pointer_7;
                } else {
                    AT(uint32, value_2, 48) = 0;
                    AT(uint8, value_2, 56) = 0;
                    value_41 = 0;
                    malloc_9 = malloc_7;
                }
                AT(uint64, value_2, 200) = malloc_9;
                AT(uint64, value_2, 192) = malloc_7;
                if (value_41 >= 7u) {
                LABEL_171:
                    value_6 = 4293959112LL;
                    goto LABEL_15;
                }
            LABEL_149:
                if (value_41 == 3) {
                    value_44 = *((uint32 *)pointer_6 + 8);
                    if (value_44 == 16)
                        goto LABEL_171;
                    value_41 = 3;
                    LOW8(pointer_6) = 3;
                    value_159 = 3;
                    if (value_44 > 7)
                        goto LABEL_158;
                    goto LABEL_156;
                }
                if ((value_41 & 1) != 0)
                    goto LABEL_171;
                value_159 = value_41;
                LOW32(pointer_4) = *((uint32 *)pointer_6 + 8);
            } else {
                value_41 = 0;
                value_159 = 0;
            }
            LOW32(pointer_6) = value_167;
            if ((int)pointer_4 > 7) {
            LABEL_158:
                if ((uint8)stbi__get8(value_2)) {
                    value_6 = 4293960045LL;
                    goto LABEL_15;
                }
                if ((uint8)stbi__get8(value_2)) {
                    value_6 = 4293959404LL;
                    goto LABEL_15;
                }
                stbi_get8 = stbi__get8(value_2);
                if (stbi_get8 >= 2u) {
                    value_6 = 4293959977LL;
                    goto LABEL_15;
                }
                value_45 = *(uint32 *)value_2;
                if (!*(uint32 *)value_2 || (value_46 = AT(uint32, value_2, 4)) == 0) {
                    value_6 = 4293959036LL;
                    goto LABEL_15;
                }
                value_160 = stbi_get8;
                if ((uint8)pointer_6) {
                    AT(uint32, value_2, 8) = 1;
                    if ((0x40000000 / value_45) >> 2 < value_46)
                        goto LABEL_167;
                    value_167 = (int)pointer_6;
                    LOW32(value_166) = 0;
                    memset();
                } else {
                    value_47 = (value_41 >= 4u) + (value_159 & 2) + 1;
                    AT(uint32, value_2, 8) = value_47;
                    LOW32(value_166) = 0;
                    value_167 = 0;
                    if (0x40000000 / value_45 / value_47 < value_46)
                        goto LABEL_167;
                }
                goto LABEL_19;
            }
        LABEL_156:
            if (value_41 && value_41 != 3)
                goto LABEL_171;
            goto LABEL_158;
        }
        value_8 = value_166;
        value_9 = value_161;
        if (value_7 == 1347179589) {
            pointer_8 = pointer_24;
            if ((uint32)value_166)
                goto LABEL_174;
            if ((uint32)value_161 >= 0x301 || (value_157 = (uint16)stbi_get16be_2 / 3u, 3 * (uint32)value_157 != (uint32)value_161)) {
                value_6 = 4293959672LL;
                goto LABEL_15;
            }
            if ((uint16)stbi_get16be_2 < 3u)
                goto LABEL_18;
            text_2 = *(char **)(value_2 + 192);
            pointer_9 = *(uint8 **)(value_2 + 200);
            malloc_8 = (uint8 *)malloc_17;
            LOW32(value_166) = 0;
            value_20 = ((uint32)value_157 == 0) + (uint32)value_157;
            value_21 = 0;
            do {
                if (text_2 >= (char *)pointer_9) {
                    if (AT(uint32, value_2, 48)) {
                        value_24 = (*(int64(**)(uint64, uint8 *, uint64))(value_2 + 16))(AT(uint64, value_2, 40), pointer_8,
                                                                                         AT(uint32, value_2, 52));
                        AT(uint32, value_2, 184) += AT(uint32, value_2, 192) - AT(uint32, value_2, 208);
                        if (value_24) {
                            value_23 = *pointer_8;
                            pointer_9 = &pointer_8[value_24];
                        } else {
                            AT(uint32, value_2, 48) = 0;
                            AT(uint8, value_2, 56) = 0;
                            value_23 = 0;
                            pointer_9 = malloc_8;
                        }
                        text_2 = (char *)malloc_8;
                        AT(uint64, value_2, 200) = pointer_9;
                        AT(uint64, value_2, 192) = malloc_8;
                    } else {
                        value_23 = 0;
                    }
                } else {
                    AT(uint64, value_2, 192) = text_2 + 1;
                    value_23 = *text_2++;
                }
                buffer_2[4 * value_21] = value_23;
                if (text_2 >= (char *)pointer_9) {
                    if (AT(uint32, value_2, 48)) {
                        value_26 = (*(int64(**)(uint64, uint8 *, uint64))(value_2 + 16))(AT(uint64, value_2, 40), pointer_8,
                                                                                         AT(uint32, value_2, 52));
                        AT(uint32, value_2, 184) += AT(uint32, value_2, 192) - AT(uint32, value_2, 208);
                        if (value_26) {
                            value_25 = *pointer_8;
                            pointer_9 = &pointer_8[value_26];
                        } else {
                            AT(uint32, value_2, 48) = 0;
                            AT(uint8, value_2, 56) = 0;
                            value_25 = 0;
                            pointer_9 = malloc_8;
                        }
                        text_2 = (char *)malloc_8;
                        AT(uint64, value_2, 200) = pointer_9;
                        AT(uint64, value_2, 192) = malloc_8;
                    } else {
                        value_25 = 0;
                    }
                } else {
                    AT(uint64, value_2, 192) = text_2 + 1;
                    value_25 = *text_2++;
                }
                buffer_2[4 * value_21 + 1] = value_25;
                if (text_2 < (char *)pointer_9) {
                    AT(uint64, value_2, 192) = text_2 + 1;
                    value_22 = *text_2++;
                } else if (AT(uint32, value_2, 48)) {
                    value_27 =
                        (*(int64(**)(uint64, uint8 *, uint64))(value_2 + 16))(AT(uint64, value_2, 40), pointer_8, AT(uint32, value_2, 52));
                    AT(uint32, value_2, 184) += AT(uint32, value_2, 192) - AT(uint32, value_2, 208);
                    if (value_27) {
                        value_22 = *pointer_8;
                        pointer_9 = &pointer_8[value_27];
                    } else {
                        AT(uint32, value_2, 48) = 0;
                        AT(uint8, value_2, 56) = 0;
                        value_22 = 0;
                        pointer_9 = malloc_8;
                    }
                    text_2 = (char *)malloc_8;
                    AT(uint64, value_2, 200) = pointer_9;
                    AT(uint64, value_2, 192) = malloc_8;
                } else {
                    value_22 = 0;
                }
                buffer_2[4 * value_21 + 2] = value_22;
                buffer_2[4 * value_21++ + 3] = -1;
            } while (value_20 != value_21);
        } else {
            if (value_7 != 1951551059)
                goto LABEL_102;
            if ((uint32)value_166)
                goto LABEL_174;
            if (*pointer_25) {
                value_6 = 4293960475LL;
                goto LABEL_15;
            }
            if ((uint8)value_167) {
                pointer_3 = pointer_24;
                if ((uint32)value_163 == 2) {
                    AT(uint32, value_2, 8) = 4;
                    return 1;
                }
                value_10 = value_157;
                if (!(uint32)value_157) {
                    value_6 = 4293959257LL;
                    goto LABEL_15;
                }
                if ((uint32)value_157 < (uint32)value_161)
                    goto LABEL_183;
                LOW8(value_10) = 4;
                value_167 = value_10;
                if (!(uint32)value_161) {
                LABEL_18:
                    LOW32(value_166) = 0;
                    goto LABEL_19;
                }
                malloc_4 = *(char **)(value_2 + 192);
                malloc_5 = *(uint8 **)(value_2 + 200);
                value_11 = 0;
                LOW32(value_166) = 0;
                value_12 = 4LL * (stbi_get16be + stbi_get16be_2);
                do {
                    if (malloc_4 < (char *)malloc_5) {
                        AT(uint64, value_2, 192) = malloc_4 + 1;
                        value_13 = *malloc_4++;
                    } else if (AT(uint32, value_2, 48)) {
                        value_15 = (*(int64(**)(uint64, uint8 *, uint64))(value_2 + 16))(AT(uint64, value_2, 40), pointer_3,
                                                                                         AT(uint32, value_2, 52));
                        AT(uint32, value_2, 184) += AT(uint32, value_2, 192) - AT(uint32, value_2, 208);
                        if (value_15) {
                            value_13 = *pointer_3;
                            malloc_4 = (char *)malloc_17;
                            malloc_5 = &pointer_3[value_15];
                        } else {
                            malloc_4 = (char *)malloc_17;
                            AT(uint32, value_2, 48) = 0;
                            AT(uint8, value_2, 56) = 0;
                            value_13 = 0;
                            malloc_5 = (uint8 *)malloc_4;
                        }
                        AT(uint64, value_2, 200) = malloc_5;
                        AT(uint64, value_2, 192) = malloc_4;
                    } else {
                        value_13 = 0;
                    }
                    value_14 = value_11;
                    value_11 += 4;
                    buffer_2[(value_14 & 0xFFFFFFFC) + 3] = value_13;
                } while (value_12 != value_11);
            } else {
                value_38 = AT(uint32, value_2, 8);
                if ((value_38 & 1) == 0) {
                    value_6 = 4293959725LL;
                    goto LABEL_15;
                }
                value_39 = (uint32)(2 * value_38);
                if ((uint32)value_39 != (uint32)value_161) {
                LABEL_183:
                    value_6 = 4293960187LL;
                    goto LABEL_15;
                }
                if ((uint32)value_163 == 2) {
                    value_5 = 1;
                    AT(uint32, value_2, 8) = value_38 + 1;
                    return value_5;
                }
                pointer_10 = pointer_26;
                if (*((uint32 *)pointer_26 + 8) == 16) {
                    LOW8(value_39) = 1;
                    value_152 = value_39;
                    if (value_38 > 0) {
                        value_40 = 0;
                        do {
                            buffer_3[value_40] = stbi__get16be(value_2);
                            if (value_40 > 1)
                                break;
                            ++value_40;
                        } while ((int64)value_40 < AT(int, value_2, 8));
                    }
                } else {
                    LOW8(value_39) = 1;
                    value_152 = value_39;
                    if (value_38 > 0) {
                        value_43 = 0;
                        do {
                            stbi_get16be_7 = stbi__get16be(value_2);
                            *((uint8 *)&value_164 + value_43) = stbi_get16be_7 * text_3[*((int *)pointer_10 + 8)];
                            if (value_43 > 1)
                                break;
                            ++value_43;
                        } while ((int64)value_43 < AT(int, value_2, 8));
                    }
                }
                LOW32(value_166) = 0;
                value_167 = 0;
            }
        }
    LABEL_19:
        stbi__get16be(value_2);
        stbi__get16be(value_2);
    }
    if (value_7 == 1130840649) {
        value_9 = value_161;
        *((uint32 *)pointer_26 + 9) = 1;
        if (!value_9)
            goto LABEL_19;
        if (value_9 >= 0) {
            if (AT(uint64, value_2, 16)) {
            LABEL_99:
                value_28 = AT(uint64, value_2, 192);
                value_29 = AT(uint64, value_2, 200) - value_28;
                if (value_9 > value_29) {
                    AT(uint64, value_2, 192) = AT(uint64, value_2, 200);
                    (*(void (**)(uint64, uint64))(value_2 + 24))(AT(uint64, value_2, 40), (uint32)(value_9 - value_29));
                    goto LABEL_19;
                }
                goto LABEL_108;
            }
        LABEL_107:
            value_28 = AT(uint64, value_2, 192);
        LABEL_108:
            AT(uint64, value_2, 192) = value_28 + (uint32)value_9;
            goto LABEL_19;
        }
        goto LABEL_130;
    }
    value_8 = value_166;
    value_9 = value_161;
    if (value_7 == 1229209940) {
        value_16 = value_162;
        if ((uint32)value_166)
            goto LABEL_174;
        if ((uint8)value_167 && !(uint32)value_157) {
            value_6 = 4293959998LL;
            goto LABEL_15;
        }
        if ((uint32)value_163 == 2) {
            value_5 = 1;
            if ((uint8)value_167)
                AT(uint32, value_2, 8) = (uint8)value_167;
            return value_5;
        }
        if ((uint32)value_161 >= 0x40000001) {
            value_6 = 4293960540LL;
            goto LABEL_15;
        }
        value_5 = 0;
        if ((int)(value_161 ^ 0x7FFFFFFF) < (int)value_162)
            return value_5;
        value_17 = value_161 + value_162;
        if ((int)value_161 + (int)value_162 <= (uint32)value_158) {
            stbi_realloc_sized_2 = *pointer_25;
            if (!(uint32)value_161)
                goto LABEL_59;
        } else {
            value_18 = 4096;
            if ((uint32)value_161 >= 0x1001)
                value_18 = value_161;
            if ((uint32)value_158)
                value_18 = value_158;
            if (value_17 > value_18) {
                while (value_18 < 0x40000000) {
                    value_18 *= 2;
                    if (value_17 <= value_18)
                        goto LABEL_57;
                }
                value_48 = 4293960540LL;
                goto LABEL_169;
            }
        LABEL_57:
            stbi_realloc_sized = pointer_25;
            stbi_realloc_sized_2 = stbi__realloc_sized(*pointer_25, (uint32)value_158, value_18);
            if (!stbi_realloc_sized_2)
                goto LABEL_250;
            value_16 = value_162;
            value_9 = value_161;
            *stbi_realloc_sized = stbi_realloc_sized_2;
            LOW32(value_158) = value_18;
            if (!value_9) {
            LABEL_59:
                LOW32(value_166) = 0;
            LABEL_128:
                value_162 = value_17;
                goto LABEL_19;
            }
        }
        value_31 = AT(uint64, value_2, 192);
        LOW32(value_166) = 0;
        value_32 = value_16 + stbi_realloc_sized_2;
        value_33 = AT(uint64, value_2, 200) - value_31;
        if (!AT(uint64, value_2, 16) || (value_34 = value_9 - value_33, value_9 <= (int)value_33)) {
            if (value_33 < (uint32)value_9) {
            LABEL_189:
                value_6 = 4293959122LL;
                goto LABEL_15;
            }
            memcpy_import();
            AT(uint64, value_2, 192) += (uint32)value_9;
            goto LABEL_128;
        }
        value_35 = (int)value_33;
        value_36 = value_32;
        memcpy_import();
        value_37 = (*(int64(**)(uint64, int64, uint64))(value_2 + 16))(AT(uint64, value_2, 40), value_35 + value_36, value_34);
        AT(uint64, value_2, 192) = AT(uint64, value_2, 200);
        value_162 = value_17;
        if (value_37 != value_34)
            goto LABEL_189;
        goto LABEL_19;
    }
    if (value_7 != 1229278788) {
    LABEL_102:
        if (value_8)
            goto LABEL_174;
        if ((stbi_get16be_4 & 0x2000) == 0) {
            value_6 = 4293959822LL;
            goto LABEL_15;
        }
        if (!value_9)
            goto LABEL_18;
        if (value_9 >= 0) {
            LOW32(value_166) = 0;
            if (AT(uint64, value_2, 16))
                goto LABEL_99;
            goto LABEL_107;
        }
        LOW32(value_166) = 0;
    LABEL_130:
        AT(uint64, value_2, 192) = AT(uint64, value_2, 200);
        goto LABEL_19;
    }
    if ((uint32)value_166) {
    LABEL_174:
        value_6 = 4293959422LL;
        goto LABEL_15;
    }
    value_49 = value_153;
    value_5 = 1;
    if (!(uint32)value_163) {
        value_50 = *pointer_25;
        if (*pointer_25) {
            value_51 = *((uint32 *)pointer_26 + 9);
            value_52 = AT(uint32, value_2, 4) + ((uint32)(*(uint32 *)value_2 * *((uint32 *)pointer_26 + 8) + 7) >> 3) *
                                                    AT(uint32, value_2, 4) * AT(uint32, value_2, 8);
            malloc_10 = (uint8 *)malloc(value_52);
            if (malloc_10) {
                buffer_1[0] = value_50;
                buffer_1[1] = value_50 + (int)value_162;
                if ((uint32)stbi__do_zlib(buffer_1, malloc_10, value_52, 1, value_51 == 0)) {
                    value_53 = value_147;
                    value_54 = value_148;
                    pointer_12 = pointer_26;
                    value_5 = 0;
                    pointer_26[2] = value_148;
                    if (!value_54)
                        return value_5;
                    value_55 = value_53 - value_54;
                    free();
                    pointer_12[1] = 0;
                    value_56 = AT(uint32, value_2, 8);
                    value_57 = value_56 + 1;
                    if ((uint8)value_152)
                        ++value_56;
                    value_58 = value_57;
                    if (value_49 == 3)
                        value_58 = value_56;
                    if ((uint8)value_167)
                        value_58 = value_56;
                    if (value_57 != value_49)
                        value_58 = value_56;
                    AT(uint32, value_2, 12) = value_58;
                    value_59 = *((uint32 *)pointer_12 + 8);
                    pointer_13 = (uint8 *)pointer_12[2];
                    value_60 = *(uint32 *)*pointer_12;
                    value_61 = *(uint32 *)(*pointer_12 + 4);
                    if ((uint32)value_160) {
                        value_154 = value_55;
                        pointer_23 = pointer_13;
                        value_150 = value_59;
                        if (((value_60 | value_61) & 0x80000000) == 0 && (!value_61 || (int)(0x7FFFFFFF / value_61) >= value_60)) {
                            value_62 = value_60 * value_61;
                            value_63 = value_58 << ((uint32)value_59 == 16);
                            if (((value_63 | value_62) & 0x80000000) == 0 && (!value_63 || (int)(0x7FFFFFFF / value_63) >= value_62)) {
                                value_155 = value_58;
                                value_156 = value_58 << ((uint32)value_59 == 16);
                                malloc_11 = malloc((int)(value_63 * value_62));
                                value_64 = value_155;
                                malloc_16 = malloc_11;
                                if (malloc_11) {
                                    value_65 = 0;
                                    pointer_14 = &pointer_1bd4d0 + 536745302;
                                    pointer_15 = &pointer_1bd4d0 + 536745310;
                                    malloc_17 = value_156;
                                    pointer_19 = &pointer_1bd4d0 + 536745306;
                                    pointer_20 = &pointer_1bd4d0 + 536745314;
                                    pointer_21 = &pointer_1bd4d0 + 536745302;
                                    pointer_22 = &pointer_1bd4d0 + 536745310;
                                    do {
                                        value_67 = *((int *)pointer_15 + value_65);
                                        pointer_16 = (uint32 *)*pointer_26;
                                        value_68 = *((uint32 *)pointer_14 + value_65);
                                        value_158 = value_68;
                                        value_69 = value_67 + *pointer_16 + ~value_68;
                                        LOW32(pointer_25) = *((uint32 *)pointer_19 + value_65);
                                        value_70 = pointer_16[1] + ~(uint32)pointer_25;
                                        LOW32(text_3) = value_69 / (uint32)value_67;
                                        value_71 = *((uint32 *)pointer_20 + value_65);
                                        value_72 = value_71 + value_70;
                                        LOW32(value_160) = value_72 / value_71;
                                        if ((uint32)value_67 <= value_69 && value_71 <= value_72) {
                                            value_73 = value_67;
                                            value_74 = value_160;
                                            value_149 = value_65;
                                            value_151 = pointer_16[2] * value_150 * (uint32)text_3;
                                            if (!(uint32)stbi__create_png_image(pointer_26, pointer_23, value_154, value_64, (int)text_3,
                                                                                value_160)) {
                                                free();
                                                return 0;
                                            }
                                            if (value_74 > 0) {
                                                value_75 = (int)text_3;
                                                value_76 = malloc_17 * value_73;
                                                value_162 = (uint32)value_160;
                                                value_166 = (int)text_3;
                                                value_158 = malloc_16 + malloc_17 * value_158;
                                                value_163 = 0;
                                                LOW32(pointer_25) = value_156 * (uint32)pointer_25;
                                                LOW32(value_157) = value_156 * value_71;
                                                do {
                                                    if ((int)text_3 > 0) {
                                                        value_77 = 0;
                                                        value_78 = (uint32)((uint32)pointer_25 * *(uint32 *)*pointer_26);
                                                        pointer_24 = (uint8 *)pointer_26[3];
                                                        value_161 = value_75 * value_163;
                                                        value_79 = value_158 + value_78;
                                                        do {
                                                            memcpy_import();
                                                            value_75 = value_166;
                                                            ++value_77;
                                                            value_79 += value_76;
                                                        } while (value_77 < value_166);
                                                    }
                                                    LOW32(pointer_25) = value_157 + (uint32)pointer_25;
                                                    ++value_163;
                                                } while (value_163 < value_162);
                                            }
                                            value_66 = value_160 * (((value_151 + 7) >> 3) + 1);
                                            free();
                                            value_154 -= value_66;
                                            value_64 = value_155;
                                            value_65 = value_149;
                                            pointer_14 = pointer_21;
                                            pointer_15 = pointer_22;
                                            pointer_23 += value_66;
                                        }
                                        ++value_65;
                                    } while (value_65 != 7);
                                    pointer_26[3] = malloc_16;
                                    if ((uint8)value_152)
                                        goto LABEL_233;
                                    goto LABEL_239;
                                }
                            }
                        }
                    LABEL_250:
                        value_48 = 4293961142LL;
                    LABEL_169:
                        *(&pointer_1bd4d0 + 536745409) = (uint8 *)((char *)&pointer_1bd4d0 + value_48);
                        return value_5;
                    }
                    if (!(uint32)stbi__create_png_image(pointer_26, pointer_13, value_55, value_58, value_60, value_61))
                        return value_5;
                    if ((uint8)value_152) {
                    LABEL_233:
                        value_80 = AT(uint32, value_2, 12);
                        if (*((uint32 *)pointer_26 + 8) == 16)
                            ((uint64 (*)())stbi__compute_transparency16)(pointer_26, buffer_3, value_80);
                        else
                            ((uint64 (*)())stbi__compute_transparency)(pointer_26, &value_164, value_80);
                        if (!(uint8)value_167) {
                            ++AT(uint32, value_2, 8);
                        LABEL_260:
                            pointer_18 = pointer_26;
                            free();
                            pointer_18[2] = 0;
                            stbi__get16be(value_2);
                            stbi__get16be(value_2);
                            return 1;
                        }
                    } else {
                    LABEL_239:
                        if (!(uint8)value_167)
                            goto LABEL_260;
                    }
                    value_81 = value_153;
                    value_82 = (uint8)value_167;
                    pointer_17 = pointer_26;
                    value_83 = value_153 < 3;
                    AT(uint32, value_2, 8) = (uint8)value_167;
                    if (!value_83)
                        value_82 = value_81;
                    AT(uint32, value_2, 12) = value_82;
                    value_84 = *(uint32 *)*pointer_17 * *(uint32 *)(*pointer_17 + 4);
                    if (((value_82 | value_84) & 0x80000000) != 0)
                        goto LABEL_250;
                    if ((int)(0x7FFFFFFF / value_82) < (int)value_84)
                        goto LABEL_250;
                    value_85 = pointer_26[3];
                    malloc_17 = malloc((int)(value_82 * value_84));
                    if (!malloc_17)
                        goto LABEL_250;
                    if (value_82 == 3) {
                        if (value_84) {
                            malloc_12 = (uint8 *)malloc_17;
                            value_86 = 0;
                            do {
                                value_87 = *(uint8 *)(value_85 + value_86++);
                                value_88 = buffer_2[4 * value_87];
                                value_89 = buffer_2[4 * value_87 + 1];
                                LOW8(value_87) = buffer_2[4 * value_87 + 2];
                                *malloc_12 = value_88;
                                malloc_12[1] = value_89;
                                malloc_12[2] = value_87;
                                malloc_12 += 3;
                            } while (value_84 != value_86);
                        }
                        goto LABEL_259;
                    }
                    if (value_84) {
                        if (value_84 < 0x10 || malloc_17 < value_85 + value_84 && value_85 < malloc_17 + 4LL * value_84) {
                            malloc_13 = malloc_17;
                            value_90 = 0;
                            goto LABEL_257;
                        }
                        if (value_84 >= 0x20) {
                            value_113 = 0;
                            value_90 = value_84 & 0xFFFFFFE0;
                            do {
                                value_114 = *(uint8 *)(value_85 + value_113 + 16);
                                value_115 = AT(uint8, value_85, value_113);
                                vector_67 = (Vec128) * (uint32 *)&buffer_2[4 * value_114];
                                vector_68 = (Vec128)(uint8)buffer_2[4 * value_114 + 1];
                                vector_69 = (Vec128)(uint8)buffer_2[4 * value_115 + 1];
                                value_116 = (uint8)buffer_2[4 * value_114 + 2];
                                vector_70 = (Vec128)(uint8)buffer_2[4 * value_114 + 3];
                                value_117 = *(uint8 *)(value_85 + value_113 + 17);
                                vector_71 = v_pinsrb(vector_67, (Vec128)(uint8)buffer_2[4 * value_117], 1);
                                vector_72 = v_pinsrb(vector_68, (Vec128)(uint8)buffer_2[4 * value_117 + 1], 1);
                                vector_73 = v_pinsrb((Vec128)value_116, (Vec128)(uint8)buffer_2[4 * value_117 + 2], 1);
                                vector_74 = v_pinsrb(vector_70, (Vec128)(uint8)buffer_2[4 * value_117 + 3], 1);
                                value_118 = *(uint8 *)(value_85 + value_113 + 18);
                                vector_75 = (Vec128)(uint8)buffer_2[4 * value_115 + 2];
                                vector_76 = v_pinsrb(vector_71, (Vec128)(uint8)buffer_2[4 * value_118], 2);
                                vector_77 = v_pinsrb(vector_72, (Vec128)(uint8)buffer_2[4 * value_118 + 1], 2);
                                vector_78 = v_pinsrb(vector_73, (Vec128)(uint8)buffer_2[4 * value_118 + 2], 2);
                                vector_79 = v_pinsrb(vector_74, (Vec128)(uint8)buffer_2[4 * value_118 + 3], 2);
                                value_119 = *(uint8 *)(value_85 + value_113 + 19);
                                vector_80 = v_pinsrb(vector_76, (Vec128)(uint8)buffer_2[4 * value_119], 3);
                                vector_81 = v_pinsrb(vector_77, (Vec128)(uint8)buffer_2[4 * value_119 + 1], 3);
                                vector_82 = v_pinsrb(vector_78, (Vec128)(uint8)buffer_2[4 * value_119 + 2], 3);
                                vector_83 = v_pinsrb(vector_79, (Vec128)(uint8)buffer_2[4 * value_119 + 3], 3);
                                value_120 = *(uint8 *)(value_85 + value_113 + 20);
                                vector_84 = v_pinsrb(vector_80, (Vec128)(uint8)buffer_2[4 * value_120], 4);
                                vector_85 = v_pinsrb(vector_81, (Vec128)(uint8)buffer_2[4 * value_120 + 1], 4);
                                vector_86 = v_pinsrb(vector_82, (Vec128)(uint8)buffer_2[4 * value_120 + 2], 4);
                                vector_87 = v_pinsrb(vector_83, (Vec128)(uint8)buffer_2[4 * value_120 + 3], 4);
                                value_121 = *(uint8 *)(value_85 + value_113 + 21);
                                vector_88 = v_pinsrb(vector_84, (Vec128)(uint8)buffer_2[4 * value_121], 5);
                                vector_89 = v_pinsrb(vector_85, (Vec128)(uint8)buffer_2[4 * value_121 + 1], 5);
                                vector_90 = v_pinsrb(vector_86, (Vec128)(uint8)buffer_2[4 * value_121 + 2], 5);
                                vector_91 = v_pinsrb(vector_87, (Vec128)(uint8)buffer_2[4 * value_121 + 3], 5);
                                value_122 = *(uint8 *)(value_85 + value_113 + 22);
                                vector_92 = v_pinsrb(vector_88, (Vec128)(uint8)buffer_2[4 * value_122], 6);
                                vector_93 = v_pinsrb(vector_89, (Vec128)(uint8)buffer_2[4 * value_122 + 1], 6);
                                vector_94 = v_pinsrb(vector_90, (Vec128)(uint8)buffer_2[4 * value_122 + 2], 6);
                                vector_95 = v_pinsrb(vector_91, (Vec128)(uint8)buffer_2[4 * value_122 + 3], 6);
                                value_123 = *(uint8 *)(value_85 + value_113 + 23);
                                vector_96 = v_pinsrb(vector_92, (Vec128)(uint8)buffer_2[4 * value_123], 7);
                                vector_97 = v_pinsrb(vector_93, (Vec128)(uint8)buffer_2[4 * value_123 + 1], 7);
                                vector_98 = v_pinsrb(vector_94, (Vec128)(uint8)buffer_2[4 * value_123 + 2], 7);
                                vector_99 = v_pinsrb(vector_95, (Vec128)(uint8)buffer_2[4 * value_123 + 3], 7);
                                value_124 = *(uint8 *)(value_85 + value_113 + 24);
                                vector_100 = v_pinsrb(vector_96, (Vec128)(uint8)buffer_2[4 * value_124], 8);
                                vector_101 = v_pinsrb(vector_97, (Vec128)(uint8)buffer_2[4 * value_124 + 1], 8);
                                vector_102 = v_pinsrb(vector_98, (Vec128)(uint8)buffer_2[4 * value_124 + 2], 8);
                                vector_103 = v_pinsrb(vector_99, (Vec128)(uint8)buffer_2[4 * value_124 + 3], 8);
                                value_125 = *(uint8 *)(value_85 + value_113 + 25);
                                vector_104 = v_pinsrb(vector_100, (Vec128)(uint8)buffer_2[4 * value_125], 9);
                                vector_105 = v_pinsrb(vector_101, (Vec128)(uint8)buffer_2[4 * value_125 + 1], 9);
                                vector_106 = v_pinsrb(vector_102, (Vec128)(uint8)buffer_2[4 * value_125 + 2], 9);
                                vector_107 = v_pinsrb(vector_103, (Vec128)(uint8)buffer_2[4 * value_125 + 3], 9);
                                value_126 = *(uint8 *)(value_85 + value_113 + 26);
                                vector_108 = v_pinsrb(vector_104, (Vec128)(uint8)buffer_2[4 * value_126], 10);
                                vector_109 = v_pinsrb(vector_105, (Vec128)(uint8)buffer_2[4 * value_126 + 1], 10);
                                vector_110 = v_pinsrb(vector_106, (Vec128)(uint8)buffer_2[4 * value_126 + 2], 10);
                                vector_111 = v_pinsrb(vector_107, (Vec128)(uint8)buffer_2[4 * value_126 + 3], 10);
                                value_127 = *(uint8 *)(value_85 + value_113 + 27);
                                vector_112 = v_pinsrb(vector_108, (Vec128)(uint8)buffer_2[4 * value_127], 11);
                                vector_113 = v_pinsrb(vector_109, (Vec128)(uint8)buffer_2[4 * value_127 + 1], 11);
                                vector_114 = v_pinsrb(vector_110, (Vec128)(uint8)buffer_2[4 * value_127 + 2], 11);
                                vector_115 = v_pinsrb(vector_111, (Vec128)(uint8)buffer_2[4 * value_127 + 3], 11);
                                value_128 = *(uint8 *)(value_85 + value_113 + 28);
                                vector_116 = v_pinsrb(vector_112, (Vec128)(uint8)buffer_2[4 * value_128], 12);
                                vector_117 = v_pinsrb(vector_113, (Vec128)(uint8)buffer_2[4 * value_128 + 1], 12);
                                vector_118 = v_pinsrb(vector_114, (Vec128)(uint8)buffer_2[4 * value_128 + 2], 12);
                                vector_119 = v_pinsrb(vector_115, (Vec128)(uint8)buffer_2[4 * value_128 + 3], 12);
                                value_129 = *(uint8 *)(value_85 + value_113 + 29);
                                vector_120 = v_pinsrb(vector_116, (Vec128)(uint8)buffer_2[4 * value_129], 13);
                                vector_121 = v_pinsrb(vector_117, (Vec128)(uint8)buffer_2[4 * value_129 + 1], 13);
                                vector_122 = v_pinsrb(vector_118, (Vec128)(uint8)buffer_2[4 * value_129 + 2], 13);
                                vector_123 = v_pinsrb(vector_119, (Vec128)(uint8)buffer_2[4 * value_129 + 3], 13);
                                value_130 = *(uint8 *)(value_85 + value_113 + 30);
                                vector_124 = v_pinsrb(vector_120, (Vec128)(uint8)buffer_2[4 * value_130], 14);
                                vector_125 = v_pinsrb(vector_121, (Vec128)(uint8)buffer_2[4 * value_130 + 1], 14);
                                vector_126 = v_pinsrb(vector_122, (Vec128)(uint8)buffer_2[4 * value_130 + 2], 14);
                                vector_127 = v_pinsrb(vector_123, (Vec128)(uint8)buffer_2[4 * value_130 + 3], 14);
                                value_131 = *(uint8 *)(value_85 + value_113 + 31);
                                vector_128 = v_pinsrb(vector_126, (Vec128)(uint8)buffer_2[4 * value_131 + 2], 15);
                                vector_129 = (Vec128) * (uint32 *)&buffer_2[4 * value_115];
                                vector_130 = v_pinsrb(vector_124, (Vec128)(uint8)buffer_2[4 * value_131], 15);
                                vector_131 = v_pinsrb(vector_125, (Vec128)(uint8)buffer_2[4 * value_131 + 1], 15);
                                vector_132 = v_pinsrb(vector_127, (Vec128)(uint8)buffer_2[4 * value_131 + 3], 15);
                                vector_133 = (Vec128)(uint8)buffer_2[4 * value_115 + 3];
                                value_132 = *(uint8 *)(value_85 + value_113 + 1);
                                vector_134 = v_pinsrb(vector_129, (Vec128)(uint8)buffer_2[4 * value_132], 1);
                                vector_135 = v_pinsrb(vector_69, (Vec128)(uint8)buffer_2[4 * value_132 + 1], 1);
                                vector_136 = v_pinsrb(vector_75, (Vec128)(uint8)buffer_2[4 * value_132 + 2], 1);
                                vector_137 = v_pinsrb(vector_133, (Vec128)(uint8)buffer_2[4 * value_132 + 3], 1);
                                value_133 = *(uint8 *)(value_85 + value_113 + 2);
                                vector_138 = v_pinsrb(vector_134, (Vec128)(uint8)buffer_2[4 * value_133], 2);
                                vector_139 = v_pinsrb(vector_135, (Vec128)(uint8)buffer_2[4 * value_133 + 1], 2);
                                vector_140 = v_pinsrb(vector_136, (Vec128)(uint8)buffer_2[4 * value_133 + 2], 2);
                                vector_141 = v_pinsrb(vector_137, (Vec128)(uint8)buffer_2[4 * value_133 + 3], 2);
                                value_134 = *(uint8 *)(value_85 + value_113 + 3);
                                vector_142 = v_pinsrb(vector_138, (Vec128)(uint8)buffer_2[4 * value_134], 3);
                                vector_143 = v_pinsrb(vector_139, (Vec128)(uint8)buffer_2[4 * value_134 + 1], 3);
                                vector_144 = v_pinsrb(vector_140, (Vec128)(uint8)buffer_2[4 * value_134 + 2], 3);
                                vector_145 = v_pinsrb(vector_141, (Vec128)(uint8)buffer_2[4 * value_134 + 3], 3);
                                value_135 = *(uint8 *)(value_85 + value_113 + 4);
                                vector_146 = v_pinsrb(vector_142, (Vec128)(uint8)buffer_2[4 * value_135], 4);
                                vector_147 = v_pinsrb(vector_143, (Vec128)(uint8)buffer_2[4 * value_135 + 1], 4);
                                vector_148 = v_pinsrb(vector_144, (Vec128)(uint8)buffer_2[4 * value_135 + 2], 4);
                                vector_149 = v_pinsrb(vector_145, (Vec128)(uint8)buffer_2[4 * value_135 + 3], 4);
                                value_136 = *(uint8 *)(value_85 + value_113 + 5);
                                vector_150 = v_pinsrb(vector_146, (Vec128)(uint8)buffer_2[4 * value_136], 5);
                                vector_151 = v_pinsrb(vector_147, (Vec128)(uint8)buffer_2[4 * value_136 + 1], 5);
                                vector_152 = v_pinsrb(vector_148, (Vec128)(uint8)buffer_2[4 * value_136 + 2], 5);
                                vector_153 = v_pinsrb(vector_149, (Vec128)(uint8)buffer_2[4 * value_136 + 3], 5);
                                value_137 = *(uint8 *)(value_85 + value_113 + 6);
                                vector_154 = v_pinsrb(vector_150, (Vec128)(uint8)buffer_2[4 * value_137], 6);
                                vector_155 = v_pinsrb(vector_151, (Vec128)(uint8)buffer_2[4 * value_137 + 1], 6);
                                vector_156 = v_pinsrb(vector_152, (Vec128)(uint8)buffer_2[4 * value_137 + 2], 6);
                                vector_157 = v_pinsrb(vector_153, (Vec128)(uint8)buffer_2[4 * value_137 + 3], 6);
                                value_138 = *(uint8 *)(value_85 + value_113 + 7);
                                vector_158 = v_pinsrb(vector_154, (Vec128)(uint8)buffer_2[4 * value_138], 7);
                                vector_159 = v_pinsrb(vector_155, (Vec128)(uint8)buffer_2[4 * value_138 + 1], 7);
                                vector_160 = v_pinsrb(vector_156, (Vec128)(uint8)buffer_2[4 * value_138 + 2], 7);
                                vector_161 = v_pinsrb(vector_157, (Vec128)(uint8)buffer_2[4 * value_138 + 3], 7);
                                value_139 = *(uint8 *)(value_85 + value_113 + 8);
                                vector_162 = v_pinsrb(vector_158, (Vec128)(uint8)buffer_2[4 * value_139], 8);
                                vector_163 = v_pinsrb(vector_159, (Vec128)(uint8)buffer_2[4 * value_139 + 1], 8);
                                vector_164 = v_pinsrb(vector_160, (Vec128)(uint8)buffer_2[4 * value_139 + 2], 8);
                                vector_165 = v_pinsrb(vector_161, (Vec128)(uint8)buffer_2[4 * value_139 + 3], 8);
                                value_140 = *(uint8 *)(value_85 + value_113 + 9);
                                vector_166 = v_pinsrb(vector_162, (Vec128)(uint8)buffer_2[4 * value_140], 9);
                                vector_167 = v_pinsrb(vector_163, (Vec128)(uint8)buffer_2[4 * value_140 + 1], 9);
                                vector_168 = v_pinsrb(vector_164, (Vec128)(uint8)buffer_2[4 * value_140 + 2], 9);
                                vector_169 = v_pinsrb(vector_165, (Vec128)(uint8)buffer_2[4 * value_140 + 3], 9);
                                value_141 = *(uint8 *)(value_85 + value_113 + 10);
                                vector_170 = v_pinsrb(vector_166, (Vec128)(uint8)buffer_2[4 * value_141], 10);
                                vector_171 = v_pinsrb(vector_167, (Vec128)(uint8)buffer_2[4 * value_141 + 1], 10);
                                vector_172 = v_pinsrb(vector_168, (Vec128)(uint8)buffer_2[4 * value_141 + 2], 10);
                                vector_173 = v_pinsrb(vector_169, (Vec128)(uint8)buffer_2[4 * value_141 + 3], 10);
                                value_142 = *(uint8 *)(value_85 + value_113 + 11);
                                vector_174 = v_pinsrb(vector_170, (Vec128)(uint8)buffer_2[4 * value_142], 11);
                                vector_175 = v_pinsrb(vector_171, (Vec128)(uint8)buffer_2[4 * value_142 + 1], 11);
                                vector_176 = v_pinsrb(vector_172, (Vec128)(uint8)buffer_2[4 * value_142 + 2], 11);
                                vector_177 = v_pinsrb(vector_173, (Vec128)(uint8)buffer_2[4 * value_142 + 3], 11);
                                value_143 = *(uint8 *)(value_85 + value_113 + 12);
                                vector_178 = v_pinsrb(vector_174, (Vec128)(uint8)buffer_2[4 * value_143], 12);
                                vector_179 = v_pinsrb(vector_175, (Vec128)(uint8)buffer_2[4 * value_143 + 1], 12);
                                vector_180 = v_pinsrb(vector_176, (Vec128)(uint8)buffer_2[4 * value_143 + 2], 12);
                                vector_181 = v_pinsrb(vector_177, (Vec128)(uint8)buffer_2[4 * value_143 + 3], 12);
                                value_144 = *(uint8 *)(value_85 + value_113 + 13);
                                vector_182 = v_pinsrb(vector_178, (Vec128)(uint8)buffer_2[4 * value_144], 13);
                                vector_183 = v_pinsrb(vector_179, (Vec128)(uint8)buffer_2[4 * value_144 + 1], 13);
                                vector_184 = v_pinsrb(vector_180, (Vec128)(uint8)buffer_2[4 * value_144 + 2], 13);
                                vector_185 = v_pinsrb(vector_181, (Vec128)(uint8)buffer_2[4 * value_144 + 3], 13);
                                value_145 = *(uint8 *)(value_85 + value_113 + 14);
                                vector_186 = v_pinsrb(vector_182, (Vec128)(uint8)buffer_2[4 * value_145], 14);
                                vector_187 = v_pinsrb(vector_183, (Vec128)(uint8)buffer_2[4 * value_145 + 1], 14);
                                vector_188 = v_pinsrb(vector_184, (Vec128)(uint8)buffer_2[4 * value_145 + 2], 14);
                                vector_189 = v_pinsrb(vector_185, (Vec128)(uint8)buffer_2[4 * value_145 + 3], 14);
                                value_146 = *(uint8 *)(value_85 + value_113 + 15);
                                *(Vec128 *)vector_190.m256i_i8 = v_pinsrb(vector_187, (Vec128)(uint8)buffer_2[4 * value_146 + 1], 15);
                                *(Vec128 *)vector_191.m256i_i8 = v_pinsrb(vector_188, (Vec128)(uint8)buffer_2[4 * value_146 + 2], 15);
                                vector_192 = v_pinsrb(vector_186, (Vec128)(uint8)buffer_2[4 * value_146], 15);
                                vector_193 = v_pinsrb(vector_189, (Vec128)(uint8)buffer_2[4 * value_146 + 3], 15);
                                malloc_15 = malloc_17;
                                *(Vec128 *)vector_194.m256i_i8 = vector_192;
                                *(Vec128 *)&vector_194.m256i_u64[2] = vector_130;
                                *(Vec128 *)&vector_190.m256i_u64[2] = vector_131;
                                *(Vec128 *)&vector_191.m256i_u64[2] = vector_128;
                                *(Vec128 *)vector_195.m256i_i8 = vector_193;
                                *(Vec128 *)&vector_195.m256i_u64[2] = vector_132;
                                vector_196 = v256_punpcklbw(vector_194, vector_190);
                                vector_197 = v256_punpckhbw(vector_194, vector_190);
                                vector_198 = v256_punpcklbw(vector_191, vector_195);
                                vector_199 = v256_punpckhbw(vector_191, vector_195);
                                vector_200 = v256_punpcklwd(vector_196, vector_198);
                                vector_201 = v256_punpcklwd(vector_197, vector_199);
                                vector_202 = v256_punpckhwd(vector_197, vector_199);
                                vector_203 = v256_punpckhwd(vector_196, vector_198);
                                *(uint128 *)(malloc_17 + 4 * value_113 + 32) = *(uint128 *)vector_201.m256i_i8;
                                *(uint128 *)(malloc_15 + 4 * value_113 + 48) = *(uint128 *)vector_202.m256i_i8;
                                *(uint128 *)(malloc_15 + 4 * value_113) = *(uint128 *)vector_200.m256i_i8;
                                *(uint128 *)(malloc_15 + 4 * value_113 + 16) = *(uint128 *)vector_203.m256i_i8;
                                *(Vec256 *)(malloc_15 + 4 * value_113 + 96) = v256_perm2i128(vector_201, vector_202, 49);
                                *(Vec256 *)(malloc_15 + 4 * value_113 + 64) = v256_perm2i128(vector_200, vector_203, 49);
                                value_113 += 32;
                            } while (value_90 != value_113);
                            if (value_90 != value_84) {
                                if ((value_84 & 0x10) == 0) {
                                    malloc_13 = malloc_17 + 4 * value_90;
                                    goto LABEL_257;
                                }
                                goto LABEL_263;
                            }
                        } else {
                            value_90 = 0;
                        LABEL_263:
                            value_94 = value_90;
                            value_90 = value_84 & 0xFFFFFFF0;
                            malloc_13 = malloc_17 + 4 * value_90;
                            do {
                                value_95 = AT(uint8, value_85, value_94);
                                value_96 = (uint8)buffer_2[4 * value_95 + 1];
                                value_97 = (uint8)buffer_2[4 * value_95 + 2];
                                vector_1 = (Vec128) * (uint32 *)&buffer_2[4 * value_95];
                                vector_2 = (Vec128)(uint8)buffer_2[4 * value_95 + 3];
                                value_98 = *(uint8 *)(value_85 + value_94 + 1);
                                vector_3 = v_pinsrb(vector_1, (Vec128)(uint8)buffer_2[4 * value_98], 1);
                                vector_4 = v_pinsrb((Vec128)value_96, (Vec128)(uint8)buffer_2[4 * value_98 + 1], 1);
                                vector_5 = v_pinsrb((Vec128)value_97, (Vec128)(uint8)buffer_2[4 * value_98 + 2], 1);
                                vector_6 = v_pinsrb(vector_2, (Vec128)(uint8)buffer_2[4 * value_98 + 3], 1);
                                value_99 = *(uint8 *)(value_85 + value_94 + 2);
                                vector_7 = v_pinsrb(vector_3, (Vec128)(uint8)buffer_2[4 * value_99], 2);
                                vector_8 = v_pinsrb(vector_4, (Vec128)(uint8)buffer_2[4 * value_99 + 1], 2);
                                vector_9 = v_pinsrb(vector_5, (Vec128)(uint8)buffer_2[4 * value_99 + 2], 2);
                                vector_10 = v_pinsrb(vector_6, (Vec128)(uint8)buffer_2[4 * value_99 + 3], 2);
                                value_100 = *(uint8 *)(value_85 + value_94 + 3);
                                vector_11 = v_pinsrb(vector_7, (Vec128)(uint8)buffer_2[4 * value_100], 3);
                                vector_12 = v_pinsrb(vector_8, (Vec128)(uint8)buffer_2[4 * value_100 + 1], 3);
                                vector_13 = v_pinsrb(vector_9, (Vec128)(uint8)buffer_2[4 * value_100 + 2], 3);
                                vector_14 = v_pinsrb(vector_10, (Vec128)(uint8)buffer_2[4 * value_100 + 3], 3);
                                value_101 = *(uint8 *)(value_85 + value_94 + 4);
                                vector_15 = v_pinsrb(vector_11, (Vec128)(uint8)buffer_2[4 * value_101], 4);
                                vector_16 = v_pinsrb(vector_12, (Vec128)(uint8)buffer_2[4 * value_101 + 1], 4);
                                vector_17 = v_pinsrb(vector_13, (Vec128)(uint8)buffer_2[4 * value_101 + 2], 4);
                                vector_18 = v_pinsrb(vector_14, (Vec128)(uint8)buffer_2[4 * value_101 + 3], 4);
                                value_102 = *(uint8 *)(value_85 + value_94 + 5);
                                vector_19 = v_pinsrb(vector_15, (Vec128)(uint8)buffer_2[4 * value_102], 5);
                                vector_20 = v_pinsrb(vector_16, (Vec128)(uint8)buffer_2[4 * value_102 + 1], 5);
                                vector_21 = v_pinsrb(vector_17, (Vec128)(uint8)buffer_2[4 * value_102 + 2], 5);
                                vector_22 = v_pinsrb(vector_18, (Vec128)(uint8)buffer_2[4 * value_102 + 3], 5);
                                value_103 = *(uint8 *)(value_85 + value_94 + 6);
                                vector_23 = v_pinsrb(vector_19, (Vec128)(uint8)buffer_2[4 * value_103], 6);
                                vector_24 = v_pinsrb(vector_20, (Vec128)(uint8)buffer_2[4 * value_103 + 1], 6);
                                vector_25 = v_pinsrb(vector_21, (Vec128)(uint8)buffer_2[4 * value_103 + 2], 6);
                                vector_26 = v_pinsrb(vector_22, (Vec128)(uint8)buffer_2[4 * value_103 + 3], 6);
                                value_104 = *(uint8 *)(value_85 + value_94 + 7);
                                vector_27 = v_pinsrb(vector_23, (Vec128)(uint8)buffer_2[4 * value_104], 7);
                                vector_28 = v_pinsrb(vector_24, (Vec128)(uint8)buffer_2[4 * value_104 + 1], 7);
                                vector_29 = v_pinsrb(vector_25, (Vec128)(uint8)buffer_2[4 * value_104 + 2], 7);
                                vector_30 = v_pinsrb(vector_26, (Vec128)(uint8)buffer_2[4 * value_104 + 3], 7);
                                value_105 = *(uint8 *)(value_85 + value_94 + 8);
                                vector_31 = v_pinsrb(vector_27, (Vec128)(uint8)buffer_2[4 * value_105], 8);
                                vector_32 = v_pinsrb(vector_28, (Vec128)(uint8)buffer_2[4 * value_105 + 1], 8);
                                vector_33 = v_pinsrb(vector_29, (Vec128)(uint8)buffer_2[4 * value_105 + 2], 8);
                                vector_34 = v_pinsrb(vector_30, (Vec128)(uint8)buffer_2[4 * value_105 + 3], 8);
                                value_106 = *(uint8 *)(value_85 + value_94 + 9);
                                vector_35 = v_pinsrb(vector_31, (Vec128)(uint8)buffer_2[4 * value_106], 9);
                                vector_36 = v_pinsrb(vector_32, (Vec128)(uint8)buffer_2[4 * value_106 + 1], 9);
                                vector_37 = v_pinsrb(vector_33, (Vec128)(uint8)buffer_2[4 * value_106 + 2], 9);
                                vector_38 = v_pinsrb(vector_34, (Vec128)(uint8)buffer_2[4 * value_106 + 3], 9);
                                value_107 = *(uint8 *)(value_85 + value_94 + 10);
                                vector_39 = v_pinsrb(vector_35, (Vec128)(uint8)buffer_2[4 * value_107], 10);
                                vector_40 = v_pinsrb(vector_36, (Vec128)(uint8)buffer_2[4 * value_107 + 1], 10);
                                vector_41 = v_pinsrb(vector_37, (Vec128)(uint8)buffer_2[4 * value_107 + 2], 10);
                                vector_42 = v_pinsrb(vector_38, (Vec128)(uint8)buffer_2[4 * value_107 + 3], 10);
                                value_108 = *(uint8 *)(value_85 + value_94 + 11);
                                vector_43 = v_pinsrb(vector_39, (Vec128)(uint8)buffer_2[4 * value_108], 11);
                                vector_44 = v_pinsrb(vector_40, (Vec128)(uint8)buffer_2[4 * value_108 + 1], 11);
                                vector_45 = v_pinsrb(vector_41, (Vec128)(uint8)buffer_2[4 * value_108 + 2], 11);
                                vector_46 = v_pinsrb(vector_42, (Vec128)(uint8)buffer_2[4 * value_108 + 3], 11);
                                value_109 = *(uint8 *)(value_85 + value_94 + 12);
                                vector_47 = v_pinsrb(vector_43, (Vec128)(uint8)buffer_2[4 * value_109], 12);
                                vector_48 = v_pinsrb(vector_44, (Vec128)(uint8)buffer_2[4 * value_109 + 1], 12);
                                vector_49 = v_pinsrb(vector_45, (Vec128)(uint8)buffer_2[4 * value_109 + 2], 12);
                                vector_50 = v_pinsrb(vector_46, (Vec128)(uint8)buffer_2[4 * value_109 + 3], 12);
                                value_110 = *(uint8 *)(value_85 + value_94 + 13);
                                vector_51 = v_pinsrb(vector_47, (Vec128)(uint8)buffer_2[4 * value_110], 13);
                                vector_52 = v_pinsrb(vector_48, (Vec128)(uint8)buffer_2[4 * value_110 + 1], 13);
                                vector_53 = v_pinsrb(vector_49, (Vec128)(uint8)buffer_2[4 * value_110 + 2], 13);
                                vector_54 = v_pinsrb(vector_50, (Vec128)(uint8)buffer_2[4 * value_110 + 3], 13);
                                value_111 = *(uint8 *)(value_85 + value_94 + 14);
                                vector_55 = v_pinsrb(vector_51, (Vec128)(uint8)buffer_2[4 * value_111], 14);
                                vector_56 = v_pinsrb(vector_52, (Vec128)(uint8)buffer_2[4 * value_111 + 1], 14);
                                vector_57 = v_pinsrb(vector_53, (Vec128)(uint8)buffer_2[4 * value_111 + 2], 14);
                                vector_58 = v_pinsrb(vector_54, (Vec128)(uint8)buffer_2[4 * value_111 + 3], 14);
                                value_112 = *(uint8 *)(value_85 + value_94 + 15);
                                vector_59 = v_pinsrb(vector_55, (Vec128)(uint8)buffer_2[4 * value_112], 15);
                                vector_60 = v_pinsrb(vector_56, (Vec128)(uint8)buffer_2[4 * value_112 + 1], 15);
                                vector_61 = v_pinsrb(vector_57, (Vec128)(uint8)buffer_2[4 * value_112 + 2], 15);
                                vector_62 = v_pinsrb(vector_58, (Vec128)(uint8)buffer_2[4 * value_112 + 3], 15);
                                malloc_14 = malloc_17;
                                vector_63 = v_punpcklbw(vector_59, vector_60);
                                vector_64 = v_punpckhbw(vector_59, vector_60);
                                vector_65 = v_punpcklbw(vector_61, vector_62);
                                vector_66 = v_punpckhbw(vector_61, vector_62);
                                *(Vec128 *)(malloc_17 + 4 * value_94 + 48) = v_punpckhwd(vector_64, vector_66);
                                *(Vec128 *)(malloc_14 + 4 * value_94 + 32) = v_punpcklwd(vector_64, vector_66);
                                *(Vec128 *)(malloc_14 + 4 * value_94 + 16) = v_punpckhwd(vector_63, vector_65);
                                *(Vec128 *)(malloc_14 + 4 * value_94) = v_punpcklwd(vector_63, vector_65);
                                value_94 += 16;
                            } while (value_90 != value_94);
                            if (value_90 != value_84) {
                            LABEL_257:
                                value_91 = value_84 - value_90;
                                value_92 = value_85 + value_90;
                                value_93 = 0;
                                do {
                                    *(uint32 *)(malloc_13 + 4 * value_93) = *(uint32 *)&buffer_2[4 * AT(uint8, value_92, value_93)];
                                    ++value_93;
                                } while (value_91 != value_93);
                            }
                        }
                    }
                LABEL_259:
                    free();
                    pointer_26[3] = malloc_17;
                    goto LABEL_260;
                }
                free();
            }
            pointer_26[2] = 0;
        } else {
            value_6 = 4293959132LL;
        LABEL_15:
            *(&pointer_1bd4d0 + 536745409) = (uint8 *)((char *)&pointer_1bd4d0 + value_6);
        }
        return 0;
    }
    return value_5;
}

// Allocates a new block, copies the old data and frees it.
int64 stbi__realloc_sized(int64 arg_1, uint64 arg_2, uint64 arg_3) {
    uint64 malloc_2;
    int64 malloc_3;

    malloc_2 = malloc(arg_3);
    malloc_3 = malloc_2;
    if (arg_1 && malloc_2) {
        memcpy_import();
    LABEL_5:
        free();
        return malloc_3;
    }
    if (malloc_2)
        goto LABEL_5;
    return malloc_3;
}

extern Vec256 ymmword_186880;

// Sets alpha to zero where a 16-bit pixel equals the transparent color. Careful: this C does not know where the
// original gets ymm3 from; the ELF uses the exact code.
uint64 stbi__compute_transparency16(uint64 *pointer_1, Vec128 *pointer_2, int arg_1, double amount_1, double amount_2, vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec256 vector_2, vector_3, vector_4, vector_5, vector_6, vector_7;
    uint64 result;
    uint32 value_1;
    int64 value_2, value_3, value_4, value_5, value_6, value_7, value_9;
    Vec128 vector_8, vector_9, vector_10;
    int value_8;

    // Never set in the original either: leftovers of the registers.
    memset_zero(vector_2);
    result = pointer_1[3];
    value_1 = *(uint32 *)*pointer_1 * *(uint32 *)(*pointer_1 + 4LL);
    if (arg_1 == 2) {
        if (!value_1)
            return result;
        LOW32(value_2) = 0;
        if (value_1 < 9 || result < (uint64)pointer_2->m128i_u64 + 2 && result + 4LL * (value_1 - 1) + 4 > (uint64)pointer_2)
            goto LABEL_26;
        if (value_1 >= 0x11) {
            vector_3 = v256_pbroadcastw(*pointer_2);
            vector_4 = (Vec256)stb_image_block_186760;
            vector_5 = (Vec256)stb_image_block_186880;
            vector_1 = *(Vec128 *)ymmword_186880.m256_f32;
            value_5 = 16;
            vector_6 = v256_pcmpeqd(vector_2, vector_2);
            if ((value_1 & 0xF) != 0)
                value_5 = value_1 & 0xF;
            value_6 = 0;
            value_3 = value_1 - value_5;
            do {
                vector_7 = v256_pcmpeqw(v256_permq(v256_pblendd(v256_pshufb(*(Vec256 *)(result + 4 * value_6), vector_5),
                                                                v256_pshufb(*(Vec256 *)(result + 4 * value_6 + 32), vector_4), 204),
                                                   216),
                                        vector_3);
                *(uint16 *)(result + 4 * value_6 + 2) = vector_7.m256i_i16[0] ^ vector_6.m256i_i16[0];
                *(uint16 *)(result + 4 * value_6 + 6) = (uint32)(vector_7.m256i_i32[0] ^ vector_6.m256i_i32[0]) >> 16;
                *(uint16 *)(result + 4 * value_6 + 10) = (uint64)(vector_7.m256i_i64[0] ^ vector_6.m256i_i64[0]) >> 32;
                *(uint16 *)(result + 4 * value_6 + 14) = (uint64)(vector_7.m256i_i64[0] ^ vector_6.m256i_i64[0]) >> 48;
                *(uint16 *)(result + 4 * value_6 + 18) = vector_7.m256i_i16[4] ^ vector_6.m256i_i16[4];
                *(uint16 *)(result + 4 * value_6 + 22) = (uint32)(vector_7.m256i_i32[2] ^ vector_6.m256i_i32[2]) >> 16;
                *(uint16 *)(result + 4 * value_6 + 26) = (uint64)(vector_7.m256i_i64[1] ^ vector_6.m256i_i64[1]) >> 32;
                *(uint16 *)(result + 4 * value_6 + 30) = (uint64)(vector_7.m256i_i64[1] ^ vector_6.m256i_i64[1]) >> 48;
                *(uint16 *)(result + 4 * value_6 + 34) = vector_7.m256i_i16[8] ^ vector_6.m256i_i16[8];
                *(uint16 *)(result + 4 * value_6 + 38) = (uint32)(vector_7.m256i_i32[4] ^ vector_6.m256i_i32[4]) >> 16;
                *(uint16 *)(result + 4 * value_6 + 42) = (uint64)(vector_7.m256i_i64[2] ^ vector_6.m256i_i64[2]) >> 32;
                *(uint16 *)(result + 4 * value_6 + 46) = (uint64)(vector_7.m256i_i64[2] ^ vector_6.m256i_i64[2]) >> 48;
                *(uint16 *)(result + 4 * value_6 + 50) = vector_7.m256i_i16[12] ^ vector_6.m256i_i16[12];
                *(uint16 *)(result + 4 * value_6 + 54) = (uint32)(vector_7.m256i_i32[6] ^ vector_6.m256i_i32[6]) >> 16;
                *(uint16 *)(result + 4 * value_6 + 58) = (uint64)(vector_7.m256i_i64[3] ^ vector_6.m256i_i64[3]) >> 32;
                *(uint16 *)(result + 4 * value_6 + 62) = (uint64)(vector_7.m256i_i64[3] ^ vector_6.m256i_i64[3]) >> 48;
                value_6 += 16;
            } while (value_3 != value_6);
            if ((uint32)value_5 < 9) {
                result += 4 * value_3;
                LOW32(value_2) = value_1 - value_5;
            LABEL_26:
                value_8 = value_1 - value_2;
                value_9 = 0;
                do {
                    *(uint16 *)(result + 4 * value_9 + 2) = -(*(uint16 *)(result + 4 * value_9) != pointer_2->m128i_i16[0]);
                    ++value_9;
                } while (value_8 != (uint32)value_9);
                return result;
            }
        } else {
            value_3 = 0;
        }
        vector_8 = v_pbroadcastw((Vec128)pointer_2->m128i_u16[0]);
        value_7 = 8;
        vector_9 = v_pcmpeqd(vector_1, vector_1);
        if ((value_1 & 7) != 0)
            value_7 = value_1 & 7;
        value_2 = value_1 - value_7;
        do {
            vector_10 = v_pcmpeqw(v_packusdw(v_pblendw((Vec128)0LL, *(Vec128 *)(result + 4 * value_3), 85),
                                             v_pblendw((Vec128)0LL, *(Vec128 *)(result + 4 * value_3 + 16), 85)),
                                  vector_8);
            *(uint16 *)(result + 4 * value_3 + 2) = vector_10.m128i_i16[0] ^ vector_9.m128i_i16[0];
            *(uint16 *)(result + 4 * value_3 + 6) = (uint32)(vector_10.m128i_i32[0] ^ vector_9.m128i_i32[0]) >> 16;
            *(uint16 *)(result + 4 * value_3 + 10) = (uint64)(vector_10.m128i_i64[0] ^ vector_9.m128i_i64[0]) >> 32;
            *(uint16 *)(result + 4 * value_3 + 14) = (uint64)(vector_10.m128i_i64[0] ^ vector_9.m128i_i64[0]) >> 48;
            *(uint16 *)(result + 4 * value_3 + 18) = vector_10.m128i_i16[4] ^ vector_9.m128i_i16[4];
            *(uint16 *)(result + 4 * value_3 + 22) = (uint32)(vector_10.m128i_i32[2] ^ vector_9.m128i_i32[2]) >> 16;
            *(uint16 *)(result + 4 * value_3 + 26) = (uint64)(vector_10.m128i_i64[1] ^ vector_9.m128i_i64[1]) >> 32;
            *(uint16 *)(result + 4 * value_3 + 30) = (uint64)(vector_10.m128i_i64[1] ^ vector_9.m128i_i64[1]) >> 48;
            value_3 += 8;
        } while (value_2 != value_3);
        result += 4 * value_2;
        goto LABEL_26;
    }
    if (value_1) {
        value_4 = 0;
        do {
            if (*(uint16 *)(result + 8 * value_4) == pointer_2->m128i_i16[0] &&
                *(uint16 *)(result + 8 * value_4 + 2) == pointer_2->m128i_i16[1] &&
                *(uint16 *)(result + 8 * value_4 + 4) == pointer_2->m128i_i16[2]) {
                *(uint16 *)(result + 8 * value_4 + 6) = 0;
            }
            ++value_4;
        } while (value_1 != (uint32)value_4);
    }
    return result;
}

// Sets alpha to zero where an 8-bit pixel equals the transparent color. Careful: this C does not know where the
// original gets ymm3 from; the ELF uses the exact code.
uint64 stbi__compute_transparency(uint64 *pointer_1, Vec128 *pointer_2, int arg_1, double amount_1, double amount_2, vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec256 vector_2, vector_3, vector_4, vector_5, vector_6, vector_7;
    uint64 result;
    uint32 value_1;
    int64 value_2, value_3, value_4, value_5, value_6, value_7, value_9;
    Vec128 vector_8, vector_9, vector_10, vector_11;
    int value_8;

    // Never set in the original either: leftovers of the registers.
    memset_zero(vector_2);
    result = pointer_1[3];
    value_1 = *(uint32 *)*pointer_1 * *(uint32 *)(*pointer_1 + 4LL);
    if (arg_1 == 2) {
        if (!value_1)
            return result;
        LOW32(value_2) = 0;
        if (value_1 < 0x11 || result < (uint64)pointer_2->m128i_u64 + 1 && result + 2LL * (value_1 - 1) + 2 > (uint64)pointer_2)
            goto LABEL_26;
        if (value_1 >= 0x21) {
            vector_3 = v256_pbroadcastb(*pointer_2);
            vector_4.m256i_i64[0] = stb_image_long_16d030;
            vector_4.m256i_i64[1] = stb_image_long_16d030;
            vector_4.m256i_i64[2] = stb_image_long_16d030;
            vector_4.m256i_i64[3] = stb_image_long_16d030;
            vector_5.m256i_i64[0] = stb_image_long_16d030;
            vector_5.m256i_i64[1] = stb_image_long_16d030;
            vector_5.m256i_i64[2] = stb_image_long_16d030;
            vector_5.m256i_i64[3] = stb_image_long_16d030;
            vector_1 = *(Vec128 *)vector_5.m256i_i8;
            value_5 = 32;
            vector_6 = v256_pcmpeqd(vector_2, vector_2);
            if ((value_1 & 0x1F) != 0)
                value_5 = value_1 & 0x1F;
            value_6 = 0;
            value_3 = value_1 - value_5;
            do {
                vector_7 = v256_pcmpeqb(v256_permq(v256_pblendd(v256_pshufb(*(Vec256 *)(result + 2 * value_6), vector_5),
                                                                v256_pshufb(*(Vec256 *)(result + 2 * value_6 + 32), vector_4), 204),
                                                   216),
                                        vector_3);
                *(uint8 *)(result + 2 * value_6 + 1) = vector_7.m256i_i8[0] ^ vector_6.m256i_i8[0];
                *(uint8 *)(result + 2 * value_6 + 3) = (uint16)(vector_7.m256i_i16[0] ^ vector_6.m256i_i16[0]) >> 8;
                *(uint8 *)(result + 2 * value_6 + 5) = (uint32)(vector_7.m256i_i32[0] ^ vector_6.m256i_i32[0]) >> 16;
                *(uint8 *)(result + 2 * value_6 + 7) = (uint32)(vector_7.m256i_i32[0] ^ vector_6.m256i_i32[0]) >> 24;
                *(uint8 *)(result + 2 * value_6 + 9) = (uint64)(vector_7.m256i_i64[0] ^ vector_6.m256i_i64[0]) >> 32;
                *(uint8 *)(result + 2 * value_6 + 11) = (uint16)((uint64)(vector_7.m256i_i64[0] ^ vector_6.m256i_i64[0]) >> 32) >> 8;
                *(uint8 *)(result + 2 * value_6 + 13) = (uint64)(vector_7.m256i_i64[0] ^ vector_6.m256i_i64[0]) >> 48;
                *(uint8 *)(result + 2 * value_6 + 15) = (uint64)(vector_7.m256i_i64[0] ^ vector_6.m256i_i64[0]) >> 56;
                *(uint8 *)(result + 2 * value_6 + 17) = vector_7.m256i_i8[8] ^ vector_6.m256i_i8[8];
                *(uint8 *)(result + 2 * value_6 + 19) = (uint16)(vector_7.m256i_i16[4] ^ vector_6.m256i_i16[4]) >> 8;
                *(uint8 *)(result + 2 * value_6 + 21) = (uint32)(vector_7.m256i_i32[2] ^ vector_6.m256i_i32[2]) >> 16;
                *(uint8 *)(result + 2 * value_6 + 23) = (uint32)(vector_7.m256i_i32[2] ^ vector_6.m256i_i32[2]) >> 24;
                *(uint8 *)(result + 2 * value_6 + 25) = (uint64)(vector_7.m256i_i64[1] ^ vector_6.m256i_i64[1]) >> 32;
                *(uint8 *)(result + 2 * value_6 + 27) = (uint16)((uint64)(vector_7.m256i_i64[1] ^ vector_6.m256i_i64[1]) >> 32) >> 8;
                *(uint8 *)(result + 2 * value_6 + 29) = (uint64)(vector_7.m256i_i64[1] ^ vector_6.m256i_i64[1]) >> 48;
                *(uint8 *)(result + 2 * value_6 + 31) = (uint64)(vector_7.m256i_i64[1] ^ vector_6.m256i_i64[1]) >> 56;
                *(uint8 *)(result + 2 * value_6 + 33) = vector_7.m256i_i8[16] ^ vector_6.m256i_i8[16];
                *(uint8 *)(result + 2 * value_6 + 35) = (uint16)(vector_7.m256i_i16[8] ^ vector_6.m256i_i16[8]) >> 8;
                *(uint8 *)(result + 2 * value_6 + 37) = (uint32)(vector_7.m256i_i32[4] ^ vector_6.m256i_i32[4]) >> 16;
                *(uint8 *)(result + 2 * value_6 + 39) = (uint32)(vector_7.m256i_i32[4] ^ vector_6.m256i_i32[4]) >> 24;
                *(uint8 *)(result + 2 * value_6 + 41) = (uint64)(vector_7.m256i_i64[2] ^ vector_6.m256i_i64[2]) >> 32;
                *(uint8 *)(result + 2 * value_6 + 43) = (uint16)((uint64)(vector_7.m256i_i64[2] ^ vector_6.m256i_i64[2]) >> 32) >> 8;
                *(uint8 *)(result + 2 * value_6 + 45) = (uint64)(vector_7.m256i_i64[2] ^ vector_6.m256i_i64[2]) >> 48;
                *(uint8 *)(result + 2 * value_6 + 47) = (uint64)(vector_7.m256i_i64[2] ^ vector_6.m256i_i64[2]) >> 56;
                *(uint8 *)(result + 2 * value_6 + 49) = vector_7.m256i_i8[24] ^ vector_6.m256i_i8[24];
                *(uint8 *)(result + 2 * value_6 + 51) = (uint16)(vector_7.m256i_i16[12] ^ vector_6.m256i_i16[12]) >> 8;
                *(uint8 *)(result + 2 * value_6 + 53) = (uint32)(vector_7.m256i_i32[6] ^ vector_6.m256i_i32[6]) >> 16;
                *(uint8 *)(result + 2 * value_6 + 55) = (uint32)(vector_7.m256i_i32[6] ^ vector_6.m256i_i32[6]) >> 24;
                *(uint8 *)(result + 2 * value_6 + 57) = (uint64)(vector_7.m256i_i64[3] ^ vector_6.m256i_i64[3]) >> 32;
                *(uint8 *)(result + 2 * value_6 + 59) = (uint16)((uint64)(vector_7.m256i_i64[3] ^ vector_6.m256i_i64[3]) >> 32) >> 8;
                *(uint8 *)(result + 2 * value_6 + 61) = (uint64)(vector_7.m256i_i64[3] ^ vector_6.m256i_i64[3]) >> 48;
                *(uint8 *)(result + 2 * value_6 + 63) = (uint64)(vector_7.m256i_i64[3] ^ vector_6.m256i_i64[3]) >> 56;
                value_6 += 32;
            } while (value_3 != value_6);
            if ((uint32)value_5 < 0x11) {
                result += 2 * value_3;
                LOW32(value_2) = value_1 - value_5;
            LABEL_26:
                value_8 = value_1 - value_2;
                value_9 = 0;
                do {
                    *(uint8 *)(result + 2 * value_9 + 1) = -(*(uint8 *)(result + 2 * value_9) != pointer_2->m128i_i8[0]);
                    ++value_9;
                } while (value_8 != (uint32)value_9);
                return result;
            }
        } else {
            value_3 = 0;
        }
        vector_8 = v_pbroadcastb((Vec128)pointer_2->m128i_u8[0]);
        vector_9 = v_pbroadcastw((Vec128)(uint16)stb_image_short_1bce18);
        value_7 = 16;
        vector_10 = v_pcmpeqd(vector_1, vector_1);
        if ((value_1 & 0xF) != 0)
            value_7 = value_1 & 0xF;
        value_2 = value_1 - value_7;
        do {
            vector_11 = v_pcmpeqb(v_packuswb((Vec128)(*(uint128 *)&vector_9 & *(uint128 *)(result + 2 * value_3)),
                                             (Vec128)(*(uint128 *)&vector_9 & *(uint128 *)(result + 2 * value_3 + 16))),
                                  vector_8);
            *(uint8 *)(result + 2 * value_3 + 1) = vector_11.m128i_i8[0] ^ vector_10.m128i_i8[0];
            *(uint8 *)(result + 2 * value_3 + 3) = (uint16)(vector_11.m128i_i16[0] ^ vector_10.m128i_i16[0]) >> 8;
            *(uint8 *)(result + 2 * value_3 + 5) = (uint32)(vector_11.m128i_i32[0] ^ vector_10.m128i_i32[0]) >> 16;
            *(uint8 *)(result + 2 * value_3 + 7) = (uint32)(vector_11.m128i_i32[0] ^ vector_10.m128i_i32[0]) >> 24;
            *(uint8 *)(result + 2 * value_3 + 9) = (uint64)(vector_11.m128i_i64[0] ^ vector_10.m128i_i64[0]) >> 32;
            *(uint8 *)(result + 2 * value_3 + 11) = (uint16)((uint64)(vector_11.m128i_i64[0] ^ vector_10.m128i_i64[0]) >> 32) >> 8;
            *(uint8 *)(result + 2 * value_3 + 13) = (uint64)(vector_11.m128i_i64[0] ^ vector_10.m128i_i64[0]) >> 48;
            *(uint8 *)(result + 2 * value_3 + 15) = (uint64)(vector_11.m128i_i64[0] ^ vector_10.m128i_i64[0]) >> 56;
            *(uint8 *)(result + 2 * value_3 + 17) = vector_11.m128i_i8[8] ^ vector_10.m128i_i8[8];
            *(uint8 *)(result + 2 * value_3 + 19) = (uint16)(vector_11.m128i_i16[4] ^ vector_10.m128i_i16[4]) >> 8;
            *(uint8 *)(result + 2 * value_3 + 21) = (uint32)(vector_11.m128i_i32[2] ^ vector_10.m128i_i32[2]) >> 16;
            *(uint8 *)(result + 2 * value_3 + 23) = (uint32)(vector_11.m128i_i32[2] ^ vector_10.m128i_i32[2]) >> 24;
            *(uint8 *)(result + 2 * value_3 + 25) = (uint64)(vector_11.m128i_i64[1] ^ vector_10.m128i_i64[1]) >> 32;
            *(uint8 *)(result + 2 * value_3 + 27) = (uint16)((uint64)(vector_11.m128i_i64[1] ^ vector_10.m128i_i64[1]) >> 32) >> 8;
            *(uint8 *)(result + 2 * value_3 + 29) = (uint64)(vector_11.m128i_i64[1] ^ vector_10.m128i_i64[1]) >> 48;
            *(uint8 *)(result + 2 * value_3 + 31) = (uint64)(vector_11.m128i_i64[1] ^ vector_10.m128i_i64[1]) >> 56;
            value_3 += 16;
        } while (value_2 != value_3);
        result += 2 * value_2;
        goto LABEL_26;
    }
    if (value_1) {
        value_4 = 0;
        do {
            if (*(uint8 *)(result + 4 * value_4) == pointer_2->m128i_i8[0] &&
                *(uint8 *)(result + 4 * value_4 + 1) == pointer_2->m128i_i8[1] &&
                *(uint8 *)(result + 4 * value_4 + 2) == pointer_2->m128i_i8[2]) {
                *(uint8 *)(result + 4 * value_4 + 3) = 0;
            }
            ++value_4;
        } while (value_1 != (uint32)value_4);
    }
    return result;
}

// Inflates a zlib stream into an output buffer.
int64 stbi__do_zlib(uint64 *pointer_1, uint8 *pointer_2, int arg_1, int arg_2, int arg_3) {
    uint64 value_1, malloc_2, value_13, value_15, value_25, value_26, malloc_3, value_36, value_38, value_43, value_56, value_61, value_64,
        malloc_4;
    uint64 malloc_5, malloc_6, malloc_7, value_87, value_98, value_113, value_128, value_129, malloc_9, value_134, value_136, value_137,
        malloc_10, malloc_11;
    int16 value_2, value_3;
    int64 value_4, value_20, value_34, value_35, value_37, value_54, value_55, value_62, value_69, value_70, value_71, value_72, value_73,
        value_86;
    int64 value_88, value_91, value_96, value_111, value_112, value_123, value_124, value_126, value_127, value_146, value_147, value_148,
        value_150;
    int value_5, value_7, value_10, value_12, value_14, value_18, value_22, value_24, value_33, value_39, value_41, value_42, value_45,
        value_47;
    int value_49, value_53, value_58, value_60, value_68, value_74, value_75, value_77, value_79, value_82, value_85, value_89, value_90,
        value_93;
    int value_94, value_95, value_101, value_104, value_106, value_110, value_115, value_117, value_119, value_120, value_121, malloc_8,
        stbi_zbuild_huffman, value_122;
    int value_139, value_140, value_143, value_144;
    char value_6, value_83, value_135;
    uint8 value_8, value_17, value_40, value_44, value_59, value_78, value_81, value_92, value_100, value_114, value_116, value_118,
        value_138, value_142;
    uint8 value_145;
    uint32 value_9, value_16, value_19, value_21, value_23, value_27, value_28, value_29, value_30, value_31, value_32, value_46, value_48,
        value_50;
    uint32 value_51, value_52, value_63, value_65, value_66, value_67, value_76, value_80, value_84, value_99, value_102, value_103,
        value_105, value_107;
    uint32 value_108, value_109, value_125, value_130, value_131, value_132, value_133, value_141;
    bool value_11, value_97;
    int value_57, value_149;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7;
    uint8 *pointer_3;
    uint8 *pointer_4;
    char *text_1;
    uint8 *pointer_5;
    uint8 **pointer_6;
    char *text_2;
    uint8 *pointer_7;
    uint8 *pointer_8;
    uint8 *pointer_9;
    uint8 *pointer_10;
    uint8 *pointer_11;
    uint8 *pointer_12;
    uint8 *pointer_13;
    uint8 *pointer_14;
    uint8 *pointer_15;
    char *text_3;
    uint8 *pointer_16;
    uint8 *pointer_17;
    uint8 *pointer_18;
    uint8 *pointer_19;
    uint8 *pointer_20;
    uint8 *pointer_21;
    char *text_4;
    char *text_5;
    uint8 *pointer_22;
    uint8 *pointer_23;
    uint8 *pointer_24;
    void *pointer_25;
    uint16 buffer_1[1010];
    uint8 buffer_2[464];
    uint8 buffer_3[24];
    uint8 **pointer_26;
    uint8 **pointer_27;
    uint8 **pointer_28;
    uint8 **pointer_29;
    uint8 **pointer_30;
    uint8 **pointer_31;
    char *text_6;
    char *text_7;
    char *text_8;
    char *text_9;
    uint8 **pointer_32;
    uint64 *pointer_33;
    char *text_10;
    char *text_11;
    char *text_12;
    char *text_13;

    pointer_3 = pointer_2;
    pointer_1[5] = (uint64)pointer_2;
    pointer_1[4] = (uint64)pointer_2;
    pointer_1[6] = (uint64)&pointer_2[arg_1];
    *((uint32 *)pointer_1 + 14) = arg_2;
    if (arg_3) {
        pointer_4 = (uint8 *)*pointer_1;
        value_1 = pointer_1[1];
        value_2 = 0;
        if (*pointer_1 >= value_1) {
            value_3 = 0;
        } else {
            *pointer_1 = (uint64)(pointer_4 + 1);
            value_3 = *pointer_4++;
            if ((uint64)pointer_4 < value_1) {
                *pointer_1 = (uint64)(pointer_4 + 1);
                value_2 = *pointer_4++;
            }
        }
        text_1 = (char *)&pointer_1bd4d0 + 4293960006LL;
        if ((uint64)pointer_4 < value_1 && (uint16)(31711 * (value_2 | (value_3 << 8))) <= 0x842u) {
            if ((value_2 & 0x20) != 0) {
                value_146 = 4293961260LL;
            } else {
                if ((value_3 & 0xF) == 8)
                    goto LABEL_11;
                value_146 = 4293959292LL;
            }
            text_1 = (char *)&pointer_1bd4d0 + value_146;
        }
        *(&pointer_1bd4d0 + 536745409) = text_1;
        return 0;
    }
LABEL_11:
    pointer_1[2] = 0;
    *((uint32 *)pointer_1 + 6) = 0;
    value_4 = 0;
    value_148 = (int64)pointer_1 + 60;
    text_11 = (char *)&pointer_1bd4d0 + 4293960556LL;
    text_7 = (char *)&pointer_1bd4d0 + 4293959685LL;
    pointer_29 = &pointer_1bd4d0 + 536745194;
    pointer_30 = &pointer_1bd4d0 + 536745230;
    text_13 = (char *)&pointer_1bd4d0 + 4293961043LL;
    text_9 = (char *)&pointer_1bd4d0 + 4293961127LL;
    pointer_26 = &pointer_1bd4d0 + 536745238;
    pointer_27 = &pointer_1bd4d0 + 536745270;
    text_6 = (char *)&pointer_1bd4d0 + 4293960491LL;
    pointer_31 = &pointer_1bd4d0 + 536745286;
    pointer_28 = &pointer_1bd4d0 + 536745254;
    pointer_32 = &pointer_1bd4d0 + 536745234;
    pointer_33 = pointer_1 + 260;
    text_8 = (char *)&pointer_1bd4d0 + 4293961275LL;
    text_10 = (char *)&pointer_1bd4d0 + 4293961142LL;
    value_5 = 0;
    while (2) {
        while (!((uint32)value_4 >> value_5)) {
            pointer_22 = (uint8 *)*pointer_1;
            if (*pointer_1 < pointer_1[1]) {
                *pointer_1 = (uint64)(pointer_22 + 1);
                value_138 = *pointer_22;
            } else {
                value_138 = 0;
            }
            value_4 = (value_138 << value_5) | (uint32)value_4;
            value_139 = value_5 + 8;
            *((uint32 *)pointer_1 + 6) = value_4;
            *((uint32 *)pointer_1 + 4) = value_5 + 8;
            value_11 = value_5 < 17;
            value_5 += 8;
            if (!value_11) {
                value_140 = value_139 - 1;
                value_141 = (uint32)value_4 >> 1;
                goto LABEL_275;
            }
        }
        *pointer_1 = pointer_1[1];
    LABEL_266:
        value_140 = value_5 - 1;
        value_141 = (uint32)value_4 >> 1;
        *((uint32 *)pointer_1 + 6) = (uint32)value_4 >> 1;
        *((uint32 *)pointer_1 + 4) = value_5 - 1;
        if (value_5 <= 2) {
            do {
                if (value_141 >> value_140) {
                    *pointer_1 = pointer_1[1];
                    goto LABEL_275;
                }
                pointer_23 = (uint8 *)*pointer_1;
                if (*pointer_1 < pointer_1[1]) {
                    *pointer_1 = (uint64)(pointer_23 + 1);
                    value_142 = *pointer_23;
                } else {
                    value_142 = 0;
                }
                value_141 |= value_142 << value_140;
                value_143 = value_140 + 8;
                *((uint32 *)pointer_1 + 6) = value_141;
                *((uint32 *)pointer_1 + 4) = value_140 + 8;
                value_11 = value_140 < 17;
                value_140 += 8;
            } while (value_11);
            value_140 = value_143;
        }
    LABEL_275:
        value_12 = value_140 - 2;
        value_150 = value_4;
        value_9 = value_141 >> 2;
        value_144 = value_141 & 3;
        *((uint32 *)pointer_1 + 6) = value_9;
        *((uint32 *)pointer_1 + 4) = value_140 - 2;
        if (!value_144) {
            value_7 = value_12 & 7;
            if ((value_12 & 7) != 0) {
                if (value_12 < value_7) {
                    while (!(value_9 >> value_12)) {
                        pointer_5 = (uint8 *)*pointer_1;
                        if (*pointer_1 < pointer_1[1]) {
                            *pointer_1 = (uint64)(pointer_5 + 1);
                            value_8 = *pointer_5;
                        } else {
                            value_8 = 0;
                        }
                        value_9 |= value_8 << value_12;
                        value_10 = value_12 + 8;
                        *((uint32 *)pointer_1 + 6) = value_9;
                        *((uint32 *)pointer_1 + 4) = value_12 + 8;
                        value_11 = value_12 < 17;
                        value_12 += 8;
                        if (!value_11)
                            goto LABEL_224;
                    }
                    *pointer_1 = pointer_1[1];
                }
                value_10 = value_12;
            LABEL_224:
                value_9 >>= value_7;
                value_12 = value_10 - value_7;
                *((uint32 *)pointer_1 + 6) = value_9;
                *((uint32 *)pointer_1 + 4) = value_10 - value_7;
            }
            if (value_12 <= 0) {
                if (value_12 < 0)
                    goto LABEL_299;
                value_126 = 0;
            } else {
                value_124 = 0;
                value_125 = (value_12 - 1) & 0xFFFFFFF8;
                value_126 = ((uint32)(value_12 - 1) >> 3) + 1;
                do {
                    *((uint8 *)buffer_1 + value_124++) = value_9;
                    value_9 >>= 8;
                } while ((uint32)value_126 != value_124);
                *((uint32 *)pointer_1 + 6) = value_9;
                *((uint32 *)pointer_1 + 4) = value_12 - value_125 - 8;
                if (value_12 - value_125 != 8)
                    goto LABEL_299;
                if ((uint32)value_12 > 0x18)
                    goto LABEL_230;
            }
            text_5 = (char *)*pointer_1;
            value_134 = pointer_1[1];
            do {
                if ((uint64)text_5 < value_134) {
                    *pointer_1 = (uint64)(text_5 + 1);
                    value_135 = *text_5++;
                } else {
                    value_135 = 0;
                }
                *((uint8 *)buffer_1 + value_126++) = value_135;
            } while (value_126 != 4);
        LABEL_230:
            if ((buffer_1[0] ^ buffer_1[1]) == 0xFFFF) {
                value_127 = buffer_1[0];
                if (*pointer_1 + buffer_1[0] > pointer_1[1]) {
                    pointer_25 = text_7;
                    goto LABEL_302;
                }
                value_128 = pointer_1[6];
                if ((uint64)&pointer_3[buffer_1[0]] > value_128) {
                    if (!*((uint32 *)pointer_1 + 14)) {
                        pointer_25 = text_8;
                        goto LABEL_302;
                    }
                    value_129 = pointer_1[5];
                    value_130 = (uint32)pointer_3 - value_129;
                    value_131 = value_130 + buffer_1[0];
                    if (__CFADD__(value_130, buffer_1[0]))
                        goto LABEL_297;
                    value_132 = value_128 - value_129;
                    value_133 = 1;
                    if (value_132 >= 2)
                        value_133 = value_132;
                    if (value_131 > value_133) {
                        while ((value_133 & 0x80000000) == 0) {
                            value_133 *= 2;
                            if (value_131 <= value_133)
                                goto LABEL_240;
                        }
                        goto LABEL_297;
                    }
                LABEL_240:
                    text_12 = (char *)value_133;
                    malloc_9 = malloc(value_133);
                    malloc_11 = malloc_9;
                    if (value_129 && malloc_9) {
                        text_4 = text_12;
                        memcpy_import();
                    } else {
                        text_4 = text_12;
                        if (!malloc_9) {
                        LABEL_297:
                            pointer_25 = text_10;
                        LABEL_302:
                            *(&pointer_1bd4d0 + 536745409) = pointer_25;
                            return 0;
                        }
                    }
                    free();
                    value_136 = malloc_11 + value_130;
                    value_137 = (uint64)&text_4[malloc_11];
                    pointer_1[5] = malloc_11;
                    pointer_1[4] = value_136;
                    pointer_1[6] = value_137;
                }
                memcpy_import();
                *pointer_1 += value_127;
                value_6 = value_150;
                pointer_3 = (uint8 *)(pointer_1[4] + value_127);
                pointer_1[4] = (uint64)pointer_3;
                goto LABEL_253;
            }
        LABEL_299:
            pointer_25 = text_11;
            goto LABEL_302;
        }
        if (value_144 != 1) {
            if (value_144 == 3)
                return 0;
            if (value_140 > 6) {
                pointer_6 = pointer_32;
            } else {
                pointer_6 = pointer_32;
                while (!(value_9 >> value_12)) {
                    pointer_24 = (uint8 *)*pointer_1;
                    if (*pointer_1 < pointer_1[1]) {
                        *pointer_1 = (uint64)(pointer_24 + 1);
                        value_145 = *pointer_24;
                    } else {
                        value_145 = 0;
                    }
                    value_9 |= value_145 << value_12;
                    value_74 = value_12 + 8;
                    *((uint32 *)pointer_1 + 6) = value_9;
                    *((uint32 *)pointer_1 + 4) = value_12 + 8;
                    value_11 = value_12 < 17;
                    value_12 += 8;
                    if (!value_11)
                        goto LABEL_130;
                }
                *pointer_1 = pointer_1[1];
            }
            value_74 = value_12;
        LABEL_130:
            value_75 = value_74 - 5;
            value_76 = value_9 >> 5;
            *((uint32 *)pointer_1 + 6) = value_9 >> 5;
            *((uint32 *)pointer_1 + 4) = value_74 - 5;
            if (value_74 <= 9) {
                while (!(value_76 >> value_75)) {
                    pointer_14 = (uint8 *)*pointer_1;
                    if (*pointer_1 < pointer_1[1]) {
                        *pointer_1 = (uint64)(pointer_14 + 1);
                        value_78 = *pointer_14;
                    } else {
                        value_78 = 0;
                    }
                    value_77 = value_75 + 8;
                    value_76 |= value_78 << value_75;
                    *((uint32 *)pointer_1 + 6) = value_76;
                    *((uint32 *)pointer_1 + 4) = value_75 + 8;
                    value_11 = value_75 < 17;
                    value_75 += 8;
                    if (!value_11)
                        goto LABEL_138;
                }
                value_77 = value_75;
                *pointer_1 = pointer_1[1];
            } else {
                value_77 = value_74 - 5;
            }
        LABEL_138:
            value_79 = value_77 - 5;
            value_80 = value_76 >> 5;
            *((uint32 *)pointer_1 + 6) = value_76 >> 5;
            *((uint32 *)pointer_1 + 4) = value_77 - 5;
            if (value_77 <= 8) {
                while (!(value_80 >> value_79)) {
                    pointer_15 = (uint8 *)*pointer_1;
                    if (*pointer_1 < pointer_1[1]) {
                        *pointer_1 = (uint64)(pointer_15 + 1);
                        value_81 = *pointer_15;
                    } else {
                        value_81 = 0;
                    }
                    value_80 |= value_81 << value_79;
                    value_82 = value_79 + 8;
                    *((uint32 *)pointer_1 + 6) = value_80;
                    *((uint32 *)pointer_1 + 4) = value_79 + 8;
                    value_11 = value_79 < 17;
                    value_79 += 8;
                    if (!value_11)
                        goto LABEL_147;
                }
                *pointer_1 = pointer_1[1];
            }
            value_82 = value_79;
        LABEL_147:
            value_83 = value_80;
            value_84 = value_80 >> 4;
            value_85 = value_82 - 4;
            value_86 = 0;
            value_87 = (value_9 & 0x1F) + 257;
            text_3 = (char *)((value_76 & 0x1F) + 1);
            *((uint32 *)pointer_1 + 6) = value_84;
            *((uint32 *)pointer_1 + 4) = value_85;
            ((int64 (*)())memset)(buffer_3, 0, 19);
            value_88 = (value_83 & 0xFu) + 4;
            do {
                if (value_85 <= 2) {
                    while (!(value_84 >> value_85)) {
                        pointer_16 = (uint8 *)*pointer_1;
                        if (*pointer_1 < pointer_1[1]) {
                            *pointer_1 = (uint64)(pointer_16 + 1);
                            value_92 = *pointer_16;
                        } else {
                            value_92 = 0;
                        }
                        value_84 |= value_92 << value_85;
                        value_89 = value_85 + 8;
                        *((uint32 *)pointer_1 + 6) = value_84;
                        *((uint32 *)pointer_1 + 4) = value_85 + 8;
                        value_11 = value_85 < 17;
                        value_85 += 8;
                        if (!value_11)
                            goto LABEL_150;
                    }
                    *pointer_1 = pointer_1[1];
                }
                value_89 = value_85;
            LABEL_150:
                value_90 = value_89 - 3;
                *((uint32 *)pointer_1 + 6) = value_84 >> 3;
                *((uint32 *)pointer_1 + 4) = value_90;
                value_91 = *((uint8 *)pointer_6 + value_86++);
                buffer_3[value_91] = value_84 & 7;
                value_85 = value_90;
                value_84 >>= 3;
            } while (value_86 != value_88);
            if (!(uint32)stbi__zbuild_huffman(buffer_1, buffer_3, 19))
                return 0;
            malloc_11 = value_87;
            value_93 = (uint32)text_3 + value_87;
            value_94 = *((uint32 *)pointer_1 + 4);
            value_95 = 0;
            text_12 = text_3;
            while (1) {
                while (1) {
                    if (value_94 <= 15) {
                        pointer_17 = (uint8 *)*pointer_1;
                        value_98 = pointer_1[1];
                        if (*pointer_1 >= value_98) {
                            if (*((uint32 *)pointer_1 + 5))
                                goto LABEL_289;
                            value_94 += 16;
                            *((uint32 *)pointer_1 + 5) = 1;
                            *((uint32 *)pointer_1 + 4) = value_94;
                        } else {
                            value_99 = *((uint32 *)pointer_1 + 6);
                            while (!(value_99 >> value_94)) {
                                if ((uint64)pointer_17 < value_98) {
                                    *pointer_1 = (uint64)(pointer_17 + 1);
                                    value_100 = *pointer_17++;
                                } else {
                                    value_100 = 0;
                                }
                                value_99 |= value_100 << value_94;
                                value_101 = value_94 + 8;
                                *((uint32 *)pointer_1 + 6) = value_99;
                                *((uint32 *)pointer_1 + 4) = value_94 + 8;
                                value_11 = value_94 < 17;
                                value_94 += 8;
                                if (!value_11)
                                    goto LABEL_173;
                            }
                            *pointer_1 = value_98;
                        }
                    }
                    value_101 = value_94;
                LABEL_173:
                    value_102 = *((uint32 *)pointer_1 + 6);
                    if (buffer_1[value_102 & 0x1FF]) {
                        value_103 = buffer_1[pointer_1[3] & 0x1FF] & 0x1FF;
                        value_104 = (uint16)buffer_1[pointer_1[3] & 0x1FF] >> 9;
                        value_105 = value_102 >> value_104;
                        value_106 = value_101 - value_104;
                        *((uint32 *)pointer_1 + 6) = value_105;
                        *((uint32 *)pointer_1 + 4) = value_106;
                    } else {
                        HIGH16(value_107) = HIGH16(value_102);
                        LOW16(value_107) = __ROL2__(value_102, 8);
                        value_108 = (16 * (value_107 & 0xF0F)) | (value_107 >> 4) & 0xF0F;
                        value_109 = ((value_108 >> 2) & 0x3333) + 4 * (value_108 & 0x3333);
                        value_110 = ((value_109 >> 1) & 0x5555) + 2 * (value_109 & 0x5555);
                        value_111 = 0;
                        do
                            value_112 = value_111++;
                        while (*(uint32 *)&buffer_1[2 * value_112 + 548] <= value_110);
                        if ((uint32)(value_111 + 9) > 0xF)
                            goto LABEL_289;
                        value_113 = ((uint32)value_110 >> (7 - value_111)) - (uint64)(uint16)buffer_1[value_111 + 521] +
                                    (uint16)buffer_1[value_111 + 571];
                        if ((int)value_113 > 287 || (uint32)value_111 - *((uint8 *)&buffer_1[578] + value_113) != -9)
                            goto LABEL_289;
                        value_105 = value_102 >> (value_111 + 9);
                        value_106 = value_101 - value_111 - 9;
                        *((uint32 *)pointer_1 + 6) = value_105;
                        *((uint32 *)pointer_1 + 4) = value_106;
                        value_103 = (uint16)buffer_1[value_113 + 722];
                    }
                    value_94 = value_106;
                    if (value_103 > 0x12)
                        goto LABEL_289;
                    if (value_103 > 0xF)
                        break;
                    value_96 = value_95++;
                    buffer_2[value_96] = value_103;
                    value_97 = value_95 == value_93;
                    if (value_95 >= value_93)
                        goto LABEL_219;
                }
                if (value_103 == 17) {
                    if (value_106 <= 2) {
                        while (!(value_105 >> value_94)) {
                            pointer_19 = (uint8 *)*pointer_1;
                            if (*pointer_1 < pointer_1[1]) {
                                *pointer_1 = (uint64)(pointer_19 + 1);
                                value_116 = *pointer_19;
                            } else {
                                value_116 = 0;
                            }
                            value_105 |= value_116 << value_94;
                            value_117 = value_94 + 8;
                            *((uint32 *)pointer_1 + 6) = value_105;
                            *((uint32 *)pointer_1 + 4) = value_94 + 8;
                            value_11 = value_94 < 17;
                            value_94 += 8;
                            if (!value_11)
                                goto LABEL_212;
                        }
                        *pointer_1 = pointer_1[1];
                    }
                    value_117 = value_94;
                LABEL_212:
                    value_121 = value_117 - 3;
                    *((uint32 *)pointer_1 + 6) = value_105 >> 3;
                    *((uint32 *)pointer_1 + 4) = value_121;
                    value_120 = (value_105 & 7) + 3;
                } else {
                    if (value_103 == 16) {
                        if (value_106 <= 1) {
                            while (!(value_105 >> value_94)) {
                                pointer_18 = (uint8 *)*pointer_1;
                                if (*pointer_1 < pointer_1[1]) {
                                    *pointer_1 = (uint64)(pointer_18 + 1);
                                    value_114 = *pointer_18;
                                } else {
                                    value_114 = 0;
                                }
                                value_105 |= value_114 << value_94;
                                value_115 = value_94 + 8;
                                *((uint32 *)pointer_1 + 6) = value_105;
                                *((uint32 *)pointer_1 + 4) = value_94 + 8;
                                value_11 = value_94 < 17;
                                value_94 += 8;
                                if (!value_11)
                                    goto LABEL_208;
                            }
                            *pointer_1 = pointer_1[1];
                        }
                        value_115 = value_94;
                    LABEL_208:
                        value_94 = value_115 - 2;
                        *((uint32 *)pointer_1 + 6) = value_105 >> 2;
                        *((uint32 *)pointer_1 + 4) = value_115 - 2;
                        if (!value_95)
                            goto LABEL_289;
                        value_120 = (value_105 & 3) + 3;
                        goto LABEL_217;
                    }
                    if (value_106 <= 6) {
                        while (!(value_105 >> value_94)) {
                            pointer_20 = (uint8 *)*pointer_1;
                            if (*pointer_1 < pointer_1[1]) {
                                *pointer_1 = (uint64)(pointer_20 + 1);
                                value_118 = *pointer_20;
                            } else {
                                value_118 = 0;
                            }
                            value_105 |= value_118 << value_94;
                            value_119 = value_94 + 8;
                            *((uint32 *)pointer_1 + 6) = value_105;
                            *((uint32 *)pointer_1 + 4) = value_94 + 8;
                            value_11 = value_94 < 17;
                            value_94 += 8;
                            if (!value_11)
                                goto LABEL_215;
                        }
                        *pointer_1 = pointer_1[1];
                    }
                    value_119 = value_94;
                LABEL_215:
                    value_121 = value_119 - 7;
                    *((uint32 *)pointer_1 + 6) = value_105 >> 7;
                    *((uint32 *)pointer_1 + 4) = value_121;
                    value_120 = (value_105 & 0x7F) + 11;
                }
                value_94 = value_121;
            LABEL_217:
                if (value_93 - value_95 < value_120)
                    goto LABEL_289;
                memset();
                value_95 += value_120;
                value_97 = value_95 == value_93;
                if (value_95 >= value_93) {
                LABEL_219:
                    if (value_97) {
                        malloc_8 = malloc_11;
                        stbi_zbuild_huffman = stbi__zbuild_huffman(value_148, buffer_2, malloc_11);
                        value_122 = (int)text_12;
                        if (stbi_zbuild_huffman) {
                            value_123 = (int64)pointer_33;
                            pointer_21 = &buffer_2[malloc_8];
                            goto LABEL_287;
                        }
                    } else {
                    LABEL_289:
                        *(&pointer_1bd4d0 + 536745409) = (uint8 *)((char *)&pointer_1bd4d0 + 4293959437LL);
                    }
                    return 0;
                }
            }
        }
        if (!(uint32)stbi__zbuild_huffman(value_148, pointer_29, 288))
            return 0;
        value_123 = (int64)pointer_33;
        pointer_21 = pointer_30;
        value_122 = 32;
    LABEL_287:
        if (!(uint32)stbi__zbuild_huffman(value_123, pointer_21, value_122))
            return 0;
        pointer_3 = (uint8 *)pointer_1[4];
        value_6 = value_150;
        while (1) {
            while (1) {
                value_14 = *((uint32 *)pointer_1 + 4);
                if (value_14 <= 15) {
                    pointer_7 = (uint8 *)*pointer_1;
                    value_15 = pointer_1[1];
                    if (*pointer_1 >= value_15) {
                        if (*((uint32 *)pointer_1 + 5))
                            goto LABEL_290;
                        value_14 += 16;
                        *((uint32 *)pointer_1 + 5) = 1;
                        *((uint32 *)pointer_1 + 4) = value_14;
                    } else {
                        value_16 = *((uint32 *)pointer_1 + 6);
                        while (!(value_16 >> value_14)) {
                            if ((uint64)pointer_7 < value_15) {
                                *pointer_1 = (uint64)(pointer_7 + 1);
                                value_17 = *pointer_7++;
                            } else {
                                value_17 = 0;
                            }
                            value_16 |= value_17 << value_14;
                            value_18 = value_14 + 8;
                            *((uint32 *)pointer_1 + 6) = value_16;
                            *((uint32 *)pointer_1 + 4) = value_14 + 8;
                            value_11 = value_14 < 17;
                            value_14 += 8;
                            if (!value_11)
                                goto LABEL_37;
                        }
                        *pointer_1 = value_15;
                    }
                }
                value_18 = value_14;
            LABEL_37:
                value_19 = *((uint32 *)pointer_1 + 6);
                value_20 = value_19 & 0x1FF;
                if (*((uint16 *)pointer_1 + value_20 + 30))
                    break;
                HIGH16(value_30) = HIGH16(value_19);
                LOW16(value_30) = __ROL2__(value_19, 8);
                value_31 = (16 * (value_30 & 0xF0F)) | (value_30 >> 4) & 0xF0F;
                value_32 = ((value_31 >> 2) & 0x3333) + 4 * (value_31 & 0x3333);
                value_33 = ((value_32 >> 1) & 0x5555) + 2 * (value_32 & 0x5555);
                value_34 = 0;
                do
                    value_35 = value_34++;
                while (*((uint32 *)pointer_1 + value_35 + 289) <= value_33);
                if ((uint32)(value_34 + 9) > 0xF ||
                    (value_36 = ((uint32)value_33 >> (7 - value_34)) - (uint64) * ((uint16 *)pointer_1 + value_34 + 551) +
                                *((uint16 *)pointer_1 + value_34 + 601),
                     (int)value_36 > 287) ||
                    (uint32)value_34 - *((uint8 *)pointer_1 + value_36 + 1216) != -9) {
                LABEL_290:
                    text_2 = text_13;
                    goto LABEL_291;
                }
                value_23 = value_19 >> (value_34 + 9);
                value_24 = value_18 - value_34 - 9;
                *((uint32 *)pointer_1 + 6) = value_23;
                *((uint32 *)pointer_1 + 4) = value_24;
                value_21 = *((uint16 *)pointer_1 + value_36 + 752);
                if (value_21 > 0xFF)
                    goto LABEL_56;
            LABEL_39:
                value_25 = pointer_1[6];
                if ((uint64)pointer_3 >= value_25) {
                    pointer_1[4] = (uint64)pointer_3;
                    if (!*((uint32 *)pointer_1 + 14))
                        goto LABEL_298;
                    value_26 = pointer_1[5];
                    text_2 = (char *)&pointer_1bd4d0 + 4293961142LL;
                    value_27 = (uint32)pointer_3 - value_26;
                    if (value_27 == -1)
                        goto LABEL_291;
                    value_28 = value_25 - value_26;
                    value_29 = 1;
                    if (value_28 >= 2)
                        value_29 = value_28;
                    if (value_29 <= value_27) {
                        while ((value_29 & 0x80000000) == 0) {
                            value_29 *= 2;
                            if (value_29 > value_27)
                                goto LABEL_47;
                        }
                        goto LABEL_291;
                    }
                LABEL_47:
                    text_12 = (char *)&pointer_1bd4d0 + 4293961142LL;
                    malloc_11 = value_29;
                    malloc_3 = malloc(value_29);
                    malloc_10 = malloc_3;
                    if (value_26 && malloc_3) {
                        malloc_2 = malloc_11;
                        memcpy_import();
                    } else {
                        text_2 = text_12;
                        malloc_2 = malloc_11;
                        if (!malloc_3)
                            goto LABEL_291;
                    }
                    free();
                    value_6 = value_150;
                    pointer_3 = (uint8 *)(malloc_10 + value_27);
                    value_13 = malloc_10 + malloc_2;
                    pointer_1[5] = malloc_10;
                    pointer_1[4] = (uint64)pointer_3;
                    pointer_1[6] = value_13;
                }
                *pointer_3++ = value_21;
            }
            value_21 = *((uint16 *)pointer_1 + value_20 + 30) & 0x1FF;
            value_22 = *((uint16 *)pointer_1 + value_20 + 30) >> 9;
            value_23 = value_19 >> value_22;
            value_24 = value_18 - value_22;
            *((uint32 *)pointer_1 + 6) = value_23;
            *((uint32 *)pointer_1 + 4) = value_24;
            if (value_21 <= 0xFF)
                goto LABEL_39;
        LABEL_56:
            if (value_21 == 256)
                break;
            if (value_21 > 0x11D)
                goto LABEL_290;
            value_37 = value_21 - 257;
            value_38 = *((uint32 *)pointer_26 + value_37);
            if ((uint64)(value_37 - 28) >= 0xFFFFFFFFFFFFFFECLL) {
                value_39 = *((uint32 *)pointer_28 + value_37);
                if (value_24 < value_39) {
                    while (!(value_23 >> value_24)) {
                        pointer_8 = (uint8 *)*pointer_1;
                        if (*pointer_1 < pointer_1[1]) {
                            *pointer_1 = (uint64)(pointer_8 + 1);
                            value_40 = *pointer_8;
                        } else {
                            value_40 = 0;
                        }
                        value_23 |= value_40 << value_24;
                        value_41 = value_24 + 8;
                        *((uint32 *)pointer_1 + 6) = value_23;
                        *((uint32 *)pointer_1 + 4) = value_24 + 8;
                        value_11 = value_24 < 17;
                        value_24 += 8;
                        if (!value_11)
                            goto LABEL_68;
                    }
                    *pointer_1 = pointer_1[1];
                }
                value_41 = value_24;
            LABEL_68:
                value_42 = _bzhi_u32(value_23, value_39);
                value_23 >>= value_39;
                value_38 = (uint32)(value_42 + value_38);
                value_24 = value_41 - value_39;
                *((uint32 *)pointer_1 + 6) = value_23;
                *((uint32 *)pointer_1 + 4) = value_41 - value_39;
            }
            if (value_24 <= 15) {
                pointer_9 = (uint8 *)*pointer_1;
                value_43 = pointer_1[1];
                if (*pointer_1 < value_43) {
                    while (!(value_23 >> value_24)) {
                        if ((uint64)pointer_9 < value_43) {
                            *pointer_1 = (uint64)(pointer_9 + 1);
                            value_44 = *pointer_9++;
                        } else {
                            value_44 = 0;
                        }
                        value_23 |= value_44 << value_24;
                        value_45 = value_24 + 8;
                        *((uint32 *)pointer_1 + 6) = value_23;
                        *((uint32 *)pointer_1 + 4) = value_24 + 8;
                        value_11 = value_24 < 17;
                        value_24 += 8;
                        if (!value_11)
                            goto LABEL_80;
                    }
                    *pointer_1 = value_43;
                } else {
                    if (*((uint32 *)pointer_1 + 5))
                        goto LABEL_290;
                    value_24 += 16;
                    *((uint32 *)pointer_1 + 5) = 1;
                    *((uint32 *)pointer_1 + 4) = value_24;
                }
            }
            value_45 = value_24;
        LABEL_80:
            if (*((uint16 *)pointer_33 + (value_23 & 0x1FF))) {
                value_46 = *((uint16 *)pointer_33 + (value_23 & 0x1FF)) & 0x1FF;
                value_47 = *((uint16 *)pointer_33 + (value_23 & 0x1FF)) >> 9;
                value_48 = value_23 >> value_47;
                value_49 = value_45 - value_47;
                *((uint32 *)pointer_1 + 6) = value_48;
                *((uint32 *)pointer_1 + 4) = value_49;
                if (value_46 > 0x1D)
                    goto LABEL_290;
            } else {
                HIGH16(value_50) = HIGH16(value_23);
                LOW16(value_50) = __ROL2__(value_23, 8);
                value_51 = (16 * (value_50 & 0xF0F)) | (value_50 >> 4) & 0xF0F;
                value_52 = ((value_51 >> 2) & 0x3333) + 4 * (value_51 & 0x3333);
                value_53 = ((value_52 >> 1) & 0x5555) + 2 * (value_52 & 0x5555);
                value_54 = 0;
                do
                    value_55 = value_54++;
                while (*((uint32 *)pointer_1 + value_55 + 794) <= value_53);
                if ((uint32)(value_54 + 9) > 0xF)
                    goto LABEL_290;
                value_56 = ((uint32)value_53 >> (7 - value_54)) - (uint64) * ((uint16 *)pointer_1 + value_54 + 1561) +
                           *((uint16 *)pointer_1 + value_54 + 1611);
                if ((int)value_56 > 287)
                    goto LABEL_290;
                if ((uint32)value_54 - *((uint8 *)pointer_1 + value_56 + 3236) != -9)
                    goto LABEL_290;
                value_48 = value_23 >> (value_54 + 9);
                value_49 = value_45 - value_54 - 9;
                *((uint32 *)pointer_1 + 6) = value_48;
                *((uint32 *)pointer_1 + 4) = value_49;
                value_46 = *((uint16 *)pointer_1 + value_56 + 1762);
                if (value_46 > 0x1D)
                    goto LABEL_290;
            }
            value_57 = *((uint32 *)pointer_27 + value_46);
            if (value_46 >= 4) {
                value_58 = *((uint32 *)pointer_31 + value_46);
                if (value_49 < value_58) {
                    while (!(value_48 >> value_49)) {
                        pointer_10 = (uint8 *)*pointer_1;
                        if (*pointer_1 < pointer_1[1]) {
                            *pointer_1 = (uint64)(pointer_10 + 1);
                            value_59 = *pointer_10;
                        } else {
                            value_59 = 0;
                        }
                        value_48 |= value_59 << value_49;
                        value_60 = value_49 + 8;
                        *((uint32 *)pointer_1 + 6) = value_48;
                        *((uint32 *)pointer_1 + 4) = value_49 + 8;
                        value_11 = value_49 < 17;
                        value_49 += 8;
                        if (!value_11)
                            goto LABEL_99;
                    }
                    *pointer_1 = pointer_1[1];
                }
                value_60 = value_49;
            LABEL_99:
                value_57 += _bzhi_u32(value_48, value_58);
                *((uint32 *)pointer_1 + 6) = value_48 >> value_58;
                *((uint32 *)pointer_1 + 4) = value_60 - value_58;
            }
            value_61 = pointer_1[5];
            value_62 = value_57;
            value_63 = (uint32)pointer_3 - value_61;
            if ((int64)&pointer_3[-value_61] < value_57) {
                text_2 = text_6;
                goto LABEL_291;
            }
            value_64 = pointer_1[6];
            if ((int64)(value_64 - (uint64)pointer_3) < (int)value_38) {
                pointer_1[4] = (uint64)pointer_3;
                if (!*((uint32 *)pointer_1 + 14)) {
                LABEL_298:
                    text_2 = (char *)&pointer_1bd4d0 + 4293961275LL;
                    goto LABEL_291;
                }
                text_2 = (char *)&pointer_1bd4d0 + 4293961142LL;
                value_65 = value_38 + value_63;
                if (__CFADD__((uint32)value_38, value_63))
                    goto LABEL_291;
                value_66 = value_64 - value_61;
                value_67 = 1;
                if (value_66 >= 2)
                    value_67 = value_66;
                if (value_65 > value_67) {
                    while ((value_67 & 0x80000000) == 0) {
                        value_67 *= 2;
                        if (value_65 <= value_67)
                            goto LABEL_109;
                    }
                    goto LABEL_291;
                }
            LABEL_109:
                value_147 = value_57;
                text_12 = (char *)&pointer_1bd4d0 + 4293961142LL;
                value_149 = value_57;
                malloc_10 = value_38;
                malloc_11 = value_67;
                malloc_4 = malloc(value_67);
                if (value_61 && malloc_4) {
                    malloc_5 = malloc_11;
                    malloc_6 = malloc_4;
                    memcpy_import();
                } else {
                    text_2 = text_12;
                    malloc_5 = malloc_11;
                    malloc_6 = malloc_4;
                    if (!malloc_4)
                        goto LABEL_291;
                }
                free();
                value_6 = value_150;
                LOW32(value_38) = malloc_10;
                value_57 = value_149;
                value_62 = value_147;
                malloc_7 = malloc_6;
                pointer_1[5] = malloc_6;
                pointer_3 = (uint8 *)(malloc_6 + value_63);
                pointer_1[4] = (uint64)pointer_3;
                pointer_1[6] = malloc_7 + malloc_5;
            }
            pointer_11 = &pointer_3[-value_62];
            if (value_57 == 1) {
                if ((uint32)value_38) {
                    value_68 = value_38;
                    memset();
                    value_6 = value_150;
                    pointer_3 += (uint32)(value_68 - 1) + 1;
                }
            } else if ((uint32)value_38) {
                if ((uint32)value_38 < 0x80 || (uint32)value_57 < 0x80) {
                    pointer_12 = pointer_3;
                    goto LABEL_125;
                }
                value_69 = (uint32)value_38;
                value_70 = 0;
                value_71 = (int64)&pointer_3[-value_62 + 96];
                value_72 = (uint32)value_38 & 0xFFFFFF80;
                pointer_12 = &pointer_3[value_72];
                pointer_11 += value_72;
                LOW32(value_38) = value_38 - value_72;
                pointer_13 = pointer_3 + 96;
                do {
                    wide_1 = *(uint128 *)(value_71 + value_70 - 96 + 16);
                    wide_3 = *(uint128 *)(value_71 + value_70 - 64 + 16);
                    wide_2 = *(uint128 *)(value_71 + value_70 - 64);
                    wide_5 = *(uint128 *)(value_71 + value_70 - 32 + 16);
                    wide_4 = *(uint128 *)(value_71 + value_70 - 32);
                    wide_7 = *(uint128 *)(value_71 + value_70 + 16);
                    wide_6 = AT(uint128, value_71, value_70);
                    *(uint128 *)&pointer_13[value_70 - 96] = *(uint128 *)(value_71 + value_70 - 96);
                    *(uint128 *)&pointer_13[value_70 - 80] = wide_1;
                    *(uint128 *)&pointer_13[value_70 - 64] = wide_2;
                    *(uint128 *)&pointer_13[value_70 - 48] = wide_3;
                    *(uint128 *)&pointer_13[value_70 - 32] = wide_4;
                    *(uint128 *)&pointer_13[value_70 - 16] = wide_5;
                    *(uint128 *)&pointer_13[value_70] = wide_6;
                    *(uint128 *)&pointer_13[value_70 + 16] = wide_7;
                    value_70 += 128;
                } while (value_72 != value_70);
                pointer_3 = pointer_12;
                if (value_72 != value_69) {
                LABEL_125:
                    value_73 = 0;
                    do {
                        pointer_12[value_73] = pointer_11[value_73];
                        ++value_73;
                    } while ((uint32)value_38 != (uint32)value_73);
                    pointer_3 = &pointer_12[value_73];
                }
            }
        }
        pointer_1[4] = (uint64)pointer_3;
        if (*((uint32 *)pointer_1 + 5) && value_24 < 16) {
            text_2 = text_9;
        LABEL_291:
            *(&pointer_1bd4d0 + 536745409) = text_2;
            return 0;
        }
    LABEL_253:
        if ((value_6 & 1) == 0) {
            value_5 = *((uint32 *)pointer_1 + 4);
            value_4 = *((uint32 *)pointer_1 + 6);
            if (value_5 <= 0)
                continue;
            goto LABEL_266;
        }
        return 1;
    }
}

// Builds a deflate Huffman table from code lengths.
int64 stbi__zbuild_huffman(int64 arg_1, int64 arg_2, int arg_3) {
    int64 value_1, value_2, value_3, result, value_9, value_10, value_12;
    Vec256 vector_1;
    int value_4, value_6, value_7, value_8, value_11, value_16;
    int16 value_5;
    float amount_1;
    uint32 value_13, value_14, value_15;
    uint64 i;
    char *text_1;
    uint32 buffer_1[16];
    Vec256 buffer_2[2];

    value_16 = 0;
    ((int64 (*)())memset)(buffer_2, 0, sizeof(buffer_2));
    memset();
    if (arg_3 <= 0) {
        if (LOW_INT32(buffer_2[0].m256_f32[2]) > 4) {
            text_1 = (char *)&pointer_1bd4d0 + 4293959050LL;
            goto LABEL_16;
        }
    } else {
        value_1 = 0;
        do {
            value_2 = *(uint8 *)(arg_2 + value_1++);
            ++LOW32(buffer_2[0].m256_f32[value_2]);
        } while (arg_3 != value_1);
        text_1 = (char *)&pointer_1bd4d0 + 4293959050LL;
        if (LOW_INT32(buffer_2[0].m256_f32[1]) > 2 || LOW_INT32(buffer_2[0].m256_f32[2]) > 4)
            goto LABEL_16;
    }
    vector_1 = (Vec256)v256_pcmpgtd(*(Vec256 *)((char *)buffer_2 + 12), (Vec256)stb_image_block_1868a0);
    text_1 = (char *)&pointer_1bd4d0 + 4293959050LL;
    if (v256_testpsz(vector_1, vector_1) &&
        !(uint8)mm_movemask_ps((Vec128)v_pcmpgtd(*(Vec128 *)&buffer_2[1].m256_f32[3], (Vec128)stb_image_block_16bdc0)) &&
        LOW_INT32(buffer_2[1].m256_f32[7]) <= 0x8000) {
        value_3 = 0;
        value_4 = 15;
        value_5 = 0;
        value_6 = 0;
        text_1 = (char *)&pointer_1bd4d0 + 4293959437LL;
        while (1) {
            buffer_1[value_3 + 1] = value_6;
            *(uint16 *)(arg_1 + 2 * value_3 + 1026) = value_6;
            *(uint16 *)(arg_1 + 2 * value_3 + 1126) = value_5;
            amount_1 = buffer_2[0].m256_f32[value_3 + 1];
            value_8 = LOW32(amount_1) + value_6;
            if (amount_1 != 0.0 && value_8 > 1 << (value_3 + 1))
                break;
            value_7 = value_8 << value_4;
            value_6 = 2 * value_8;
            value_5 += LOW16(amount_1);
            --value_4;
            *(uint32 *)(arg_1 + 4 * value_3++ + 1060) = value_7;
            if (value_3 == 15) {
                result = 1;
                AT(uint32, arg_1, 1120) = (uint32)0x10000LL;
                if (arg_3 > 0) {
                    value_9 = 0;
                    do {
                        value_10 = AT(uint8, arg_2, value_9);
                        if (AT(uint8, arg_2, value_9)) {
                            value_11 = buffer_1[value_10];
                            value_12 =
                                *(uint16 *)(arg_1 + 2 * value_10 + 1124) + (int64)(value_11 - *(uint16 *)(arg_1 + 2 * value_10 + 1024));
                            *(uint8 *)(arg_1 + value_12 + 1156) = value_10;
                            *(uint16 *)(arg_1 + 2 * value_12 + 1444) = value_9;
                            if ((uint8)value_10 <= 9u) {
                                HIGH16(value_13) = HIGH16(value_11);
                                LOW16(value_13) = __ROL2__(value_11, 8);
                                value_14 = (16 * (value_13 & 0xF0F)) | (value_13 >> 4) & 0xF0F;
                                value_15 = ((value_14 >> 2) & 0x3333) + 4 * (value_14 & 0x3333);
                                LOW32(i) = (((value_15 >> 1) & 0x5555) + 2 * (value_15 & 0x5555)) >> (16 - value_10);
                                if ((uint32)i <= 0x1FF) {
                                    for (i = (uint32)i; i < 0x200; i += 1LL << value_10)
                                        *(uint16 *)(arg_1 + 2 * i) = ((uint16)value_10 << 9) | value_9;
                                }
                            }
                            buffer_1[value_10] = value_11 + 1;
                        }
                        ++value_9;
                    } while (value_9 != arg_3);
                }
                return result;
            }
        }
    }
LABEL_16:
    *(&pointer_1bd4d0 + 536745409) = text_1;
    return 0;
}

extern Vec256 ymmword_186720;
extern Vec256 ymmword_186700;

// Unfilters PNG rows and expands them into the output picture.
// clang-format off
int64  stbi__create_png_image(uint64 *pointer_1, uint8 *pointer_2, uint32 arg_1, int arg_2, int arg_3, uint32 arg_4)
{
  __int64 _RDI;
  __int64 _RSI;
  __int64 _CX;
  Vec128 vector_1, vector_4, vector_5, vector_6, vector_7, vector_10, vector_11, vector_12, vector_13, vector_14, vector_15, vector_17, vector_18, vector_56;
  Vec128 vector_64, vector_65, vector_66, vector_67, vector_68, vector_69, vector_70, vector_71, vector_72, vector_73, vector_74, vector_75, vector_76, vector_77;
  Vec128 vector_78, vector_79, vector_80, vector_81, vector_82, vector_83, vector_118, vector_119, vector_120, vector_121, vector_125, vector_126, vector_127, vector_128;
  Vec128 vector_135, vector_136, vector_141, vector_142, vector_166;
  Vec256 vector_2, vector_37, vector_38, vector_96, vector_97, vector_98, vector_108, vector_109, vector_110;
  Vec256 vector_3, vector_8, vector_9, vector_16, vector_19, vector_20, vector_21, vector_22, vector_23, vector_24, vector_25, vector_26, vector_27, vector_28;
  Vec256 vector_29, vector_30, vector_31, vector_32, vector_33, vector_34, vector_35, vector_36, vector_39, vector_40, vector_41, vector_42, vector_43, vector_44;
  Vec256 vector_45, vector_46, vector_47, vector_48, vector_49, vector_50, vector_51, vector_52, vector_53, vector_54, vector_55, vector_57, vector_58, vector_59;
  Vec256 vector_60, vector_61, vector_62, vector_63, vector_84, vector_85, vector_86, vector_87, vector_88, vector_89, vector_90, vector_91, vector_92, vector_93;
  Vec256 vector_94, vector_95, vector_99, vector_100, vector_101, vector_102, vector_103, vector_104, vector_105, vector_106, vector_107, vector_111, vector_112, vector_113;
  Vec256 vector_114, vector_115, vector_116, vector_117, vector_122, vector_123, vector_124, vector_129, vector_130, vector_131, vector_132, vector_133, vector_134, vector_137;
  Vec256 vector_138, vector_139, vector_140, vector_143, vector_144, vector_145, vector_146, vector_147, vector_148, vector_149, vector_150, vector_151, vector_152, vector_153;
  Vec256 vector_154, vector_155, vector_156, vector_157, vector_158, vector_159, vector_160, vector_161, vector_162, vector_163, vector_164, vector_165, vector_167, vector_168;
  Vec256 vector_169, vector_170;
  char value_1, value_55, value_79, value_93, value_107, value_211;
  uint32 value_2, value_7, value_14, value_18, value_82, value_84, value_88, value_89, value_95, value_99, value_105, value_114, value_128, value_134;
  uint32 value_136, value_170, value_185, value_190, value_202, value_214, a6a;
  int value_3, value_204;
  int64 value_4, value_9, value_10, value_11, value_15, value_16, value_17, value_19, value_22, value_24, value_26, value_27, value_28, value_30;
  int64 j, value_31, value_33, value_34, value_36, i, value_41, value_43, value_44, value_47, value_56, value_59, value_60, value_62;
  int64 value_64, value_68, value_69, value_70, value_72, value_74, value_76, value_78, value_83, value_85, value_86, value_92, value_94, value_96;
  int64 value_97, value_98, value_100, value_101, value_102, value_103, value_104, value_106, value_112, value_113, value_115, value_116, value_118, value_119;
  int64 value_120, value_122, value_123, value_124, value_125, value_126, value_127, value_129, value_130, value_131, value_133, value_135, value_137, value_138;
  int64 value_139, value_140, value_142, value_144, value_146, value_147, value_148, value_149, value_150, value_151, value_152, value_153, value_154, value_155;
  int64 value_156, value_157, value_158, value_159, value_160, value_161, value_162, value_163, value_164, value_165, value_166, value_167, value_168, value_169;
  int64 value_171, value_172, value_173, value_174, value_175, value_176, value_177, value_179, value_180, value_182, value_184, value_186, value_187, value_188;
  int64 value_189, value_192, value_194, value_198, value_199, value_201, value_205, value_208, value_209, value_213;
  uint64 malloc_2, value_12, value_13, value_21, value_23, value_25, value_29, value_32, value_35, value_37, value_38, value_39, value_40, value_42;
  uint64 value_45, value_46, value_48, value_57, value_58, value_61, value_63, value_65, value_66, value_67, value_71, value_73, value_75, value_77;
  uint64 value_121, value_143, value_178, value_191, value_193, value_196, value_197, malloc_3, value_200, value_203, value_210;
  int value_5, value_6, value_8, value_20, value_49, value_50, value_51, value_52, value_54, value_108, value_109, value_110, value_111, value_132;
  int value_141, value_145, value_181, value_183, value_195, a5a;
  int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11, wide_12, wide_13, wide_14;
  int128 wide_15, wide_16, wide_17, wide_18, wide_19, wide_20, wide_21, wide_22, wide_23, wide_24, wide_25, wide_26, wide_27, wide_28;
  int128 wide_29, wide_30, wide_31, wide_32, wide_33, wide_34, wide_35;
  bool value_53, value_87, value_117, value_207, value_212;
  uint8 value_80, value_81, value_90, value_91, value_206;
  uint8 *pointer_3;
  uint8 *pointer_4;
  uint8 *pointer_5;
  uint8 *pointer_6;
  Vec256 *pointer_7;
  uint8 *pointer_8;
  Vec128 *pointer_9;
  Vec128 *pointer_10;
  Vec128 *pointer_11;
  Vec128 *pointer_12;
  uint8 *pointer_13;
  uint8 *pointer_14;
  uint8 *pointer_15;
  uint8 *pointer_16;
  uint8 *pointer_17;
  Vec128 *pointer_18;
  uint8 *pointer_19;
  Vec256 *pointer_20;
  uint128 *pointer_21;
  uint8 *pointer_22;
  uint8 *pointer_23;
  Vec256 *pointer_24;
  uint8 *pointer_25;

  // Never set in the original either: leftovers of the registers.
  memset_zero(vector_1);
  value_1 = a5a == 16;
  if ( ((arg_3 | arg_4) & 0x80000000) != 0
    || arg_4 && (int)(0x7FFFFFFF / arg_4) < arg_3
    || (value_2 = arg_2 << value_1, value_3 = arg_3 * arg_4, (((arg_3 * arg_4) | (arg_2 << value_1)) & 0x80000000) != 0)
    || value_2 && (int)(0x7FFFFFFF / value_2) < value_3 )
  {
    pointer_1[3] = 0;
LABEL_8:
    value_4 = 4293961142LL;
LABEL_9:
    *(&pointer_1bd4d0 + 536745409) = (uint8 *)((char *)&pointer_1bd4d0 + value_4);
    return 0;
  }
  value_204 = *(uint32 *)(*pointer_1 + 8LL);
  malloc_2 = malloc((int)(value_3 * value_2));
  pointer_1[3] = malloc_2;
  if ( !malloc_2 )
    goto LABEL_8;
  if ( (arg_3 | value_204) < 0 || arg_3 && (int)(0x7FFFFFFFu / arg_3) < value_204 || (value_5 = arg_3 * value_204, (a5a | (arg_3 * value_204)) < 0) )
  {
LABEL_25:
    value_4 = 4293959806LL;
    goto LABEL_9;
  }
  if ( a5a )
  {
    if ( (int)(0x7FFFFFFFu / a5a) < value_5 )
      goto LABEL_25;
    value_6 = a5a * value_5;
    if ( a5a * value_5 >= 2147483641 )
      goto LABEL_25;
  }
  else
  {
    value_6 = 0;
  }
  value_7 = (uint32)(value_6 + 7) >> 3;
  if ( (arg_4 & 0x80000000) != 0 || arg_4 && 0x7FFFFFFF / arg_4 < value_7 || (int)(value_7 ^ 0x7FFFFFFF) < (int)(arg_4 * value_7) )
    goto LABEL_25;
  if ( arg_4 * (value_7 + 1) > arg_1 )
  {
    value_4 = 4293959702LL;
    goto LABEL_9;
  }
  value_190 = value_7;
  value_202 = arg_3 * value_204;
  malloc_3 = malloc(2 * value_7);
  if ( !malloc_3 )
  {
    *(&pointer_1bd4d0 + 536745409) = (uint8 *)((char *)&pointer_1bd4d0 + 4293961142LL);
    return 0;
  }
  if ( !arg_4 )
  {
LABEL_278:
    free();
    return 1;
  }
  value_8 = arg_3;
  vector_4.m128i_i32[0] = arg_3;
  value_9 = (uint32)(arg_3 - 1);
  value_214 = arg_4;
  vector_5.m128i_i64[0] = long_16d2e0;
  vector_5.m128i_i64[1] = long_16d2e0;
  *(uint64 *)&wide_1 = long_16d1a8;
  *((uint64 *)&wide_1 + 1) = long_16d1a8;
  vector_6.m128i_i64[0] = long_16d210;
  vector_6.m128i_i64[1] = long_16d210;
  vector_7.m128i_i64[0] = stb_image_long_16d038;
  vector_7.m128i_i64[1] = stb_image_long_16d038;
  vector_8 = (Vec256)stb_image_block_186720;
  vector_9 = (Vec256)stb_image_block_186700;
  vector_10 = v_pbroadcastb((Vec128)(uint8)stb_image_byte_1bce1a);
  vector_11 = v_pcmpeqd(vector_1, vector_1);
  value_211 = 1;
  value_185 = arg_3;
  value_195 = (arg_2 * arg_3) << value_1;
  value_10 = 1;
  if ( a5a < 8 )
    value_8 = value_190;
  value_209 = (uint32)(arg_3 - 1);
  if ( a5a >= 8 )
    value_10 = (uint32)(value_204 << value_1);
  value_156 = 4 * value_9;
  value_11 = (uint32)(value_10 * value_8);
  vector_4.m128i_i32[1] = arg_3;
  vector_4.m128i_i32[2] = arg_3;
  vector_4.m128i_i32[3] = arg_3;
  value_186 = (uint32)(4 * arg_3 - 4);
  value_198 = value_10;
  vector_12 = v_paddd(v_pslld(vector_4, 2), (Vec128)stb_image_block_16b4b0);
  value_157 = value_186 - 4 * value_9;
  vector_13.m128i_i32[0] = v_pslld((Vec128)(uint32)value_9, 2).m128i_u32[0];
  value_208 = (int)value_10;
  vector_13.m128i_i32[1] = vector_13.m128i_i32[0];
  vector_13.m128i_i32[2] = vector_13.m128i_i32[0];
  vector_13.m128i_i32[3] = vector_13.m128i_i32[0];
  value_12 = (int)value_11;
  value_205 = value_11;
  value_13 = (int)value_11 - (int64)(int)value_10;
  value_210 = value_13;
  value_196 = value_13 & 0xFFFFFFFFFFFFFF80LL;
  value_173 = value_10 & 0x7FFFFFF0;
  vector_14 = (Vec128)(*(uint128 *)&vector_13 ^ *(uint128 *)&PUT_DOWN(v_pminud(vector_13, vector_12)));
  value_212 = value_13 < 0x10 || (uint32)value_10 < 0x80;
  vector_15.m128i_i64[0] = stb_image_long_16d1b0;
  vector_15.m128i_i64[1] = stb_image_long_16d1b0;
  *(Vec128 *)vector_16.m256i_i8 = vector_15;
  vector_16.m256i_i64[2] = 0;
  vector_16.m256i_i64[3] = 0;
  value_171 = value_10 & 0x7FFFFF80;
  value_203 = value_13 & 0xFFFFFFFFFFFFFFF0LL;
  value_172 = (uint32)(2 * arg_3 - 2);
  value_197 = value_13 & 0xFFFFFFFFFFFFFFE0LL;
  value_147 = value_11 & 0x7FFFFFF0;
  value_176 = value_11 & 0x7FFFFF80;
  value_194 = (uint32)arg_3;
  value_183 = arg_3 * value_204;
  value_179 = arg_3 & 0xFFFFFFF8;
  value_189 = arg_3 & 0xFFFFFFF0;
  value_192 = value_5 & 0xFFFFFFC0;
  vector_17.m128i_i64[0] = stb_image_long_16d390;
  vector_17.m128i_i64[1] = stb_image_long_16d390;
  value_160 = value_5 & 0xFFFFFFF8;
  value_187 = -4 * value_9;
  value_206 = ((uint32)value_9 >= 0x40000000) | (v_ptestz(vector_14, vector_14) == 0);
  value_199 = value_9 + 1;
  value_188 = arg_3 & 0xFFFFFFE0;
  value_168 = (uint32)(arg_3 - 1) - value_188;
  value_177 = value_9 - value_189;
  value_14 = 0;
  value_207 = (uint32)value_172 > 2 * arg_3 - 1;
  value_142 = value_214;
  value_15 = (uint32)(value_5 - 1);
  value_151 = 2 * value_15 + 2;
  value_148 = malloc_3 + 2 * value_15 + 2;
  value_191 = malloc_3 - (int)value_10;
  value_175 = -2 * value_9;
  value_16 = arg_3 & 0xFFFFFF80;
  value_180 = value_16;
  value_166 = value_9 - value_16;
  value_163 = -value_16;
  value_174 = -(int64)(value_13 & 0xFFFFFFFFFFFFFFF0LL);
  value_158 = malloc_3 + 3 * value_9 + 3;
  value_154 = malloc_3 + 6 * value_9 + 6;
  value_165 = malloc_3 + 3 * value_9 - 45;
  value_167 = malloc_3 + 3 * value_9 - 93;
  value_17 = vector_12.m128i_u32[3];
  vector_18 = vector_5;
  vector_19 = v256_pbroadcastb(*(Vec128 *)&stb_image_byte_1bce1a);
  value_149 = value_17;
  value_150 = value_17 + 1;
  value_155 = malloc_3 + 2 * value_9 + 2;
  value_152 = value_17 + 2;
  value_184 = malloc_3 + value_208;
  value_164 = value_9 + malloc_3 - 31;
  value_159 = 8 * value_9;
  value_153 = value_17 + 3;
  value_193 = (value_13 & 0xFFFFFFFFFFFFFFF0LL) + value_208;
  value_18 = value_190;
  value_178 = (value_13 & 0xFFFFFFFFFFFFFFE0LL) + value_208;
  pointer_3 = pointer_2 + 1;
  value_161 = 2 * value_160;
  value_19 = 4 * value_9 + 4;
  value_162 = value_9 + malloc_3 - 15;
  value_20 = 4 * arg_3 - 4;
  value_200 = malloc_3 + 96;
  value_143 = value_12 + 1;
  pointer_4 = &pointer_2[value_208 + 97];
  pointer_5 = &pointer_2[value_208 + 1];
  value_21 = (uint32)(2 * arg_3 - 194);
  value_144 = value_19;
  value_181 = 2 * arg_3 - 194;
  value_169 = 2LL * (value_202 & 0xFFFFFFC0);
  value_141 = value_20 + 3;
  value_146 = 3 * value_9 + 2;
  LOW32(value_15) = value_20 + 1;
  value_22 = 0;
  value_145 = value_15;
  while ( 1 )
  {
    value_23 = *pointer_2;
    if ( value_23 > 4 )
      break;
    pointer_24 = (Vec256 *)pointer_5;
    pointer_22 = pointer_4;
    if ( !value_22 )
      LOW8(value_23) = *((uint8 *)&pointer_1bd4d0 + value_23 + 4293962540u);
    value_182 = value_22;
    pointer_23 = pointer_2 + 1;
    value_213 = value_18 & -(value_22 & 1);
    pointer_25 = (uint8 *)(value_213 + malloc_3);
    value_201 = pointer_1[3];
    value_24 = value_19;
    value_25 = value_21;
    value_26 = value_190 * ((value_22 & 1) == 0);
    value_27 = value_190 * (value_211 & 1);
    value_21 = value_200 + value_27;
    value_19 = malloc_3 + value_27;
    value_28 = value_184 + value_27;
    switch ( (char)value_23 )
    {
      case 0:
        memcpy_import();
        vector_19 = v256_pbroadcastb(*(Vec128 *)&stb_image_byte_1bce1a);
        vector_7.m128i_i64[0] = stb_image_long_16d038;
        vector_7.m128i_i64[1] = stb_image_long_16d038;
        vector_18.m128i_i64[0] = long_16d2e0;
        vector_18.m128i_i64[1] = long_16d2e0;
        vector_17.m128i_i64[0] = stb_image_long_16d390;
        vector_17.m128i_i64[1] = stb_image_long_16d390;
        vector_15.m128i_i64[0] = stb_image_long_16d1b0;
        vector_15.m128i_i64[1] = stb_image_long_16d1b0;
        *(Vec128 *)vector_16.m256i_i8 = vector_15;
        vector_16.m256i_i64[2] = 0;
        vector_16.m256i_i64[3] = 0;
        vector_10 = v_pbroadcastb((Vec128)(uint8)stb_image_byte_1bce1a);
        vector_6.m128i_i64[0] = long_16d210;
        vector_6.m128i_i64[1] = long_16d210;
        vector_9 = (Vec256)stb_image_block_186700;
        vector_8 = (Vec256)stb_image_block_186720;
        *(uint64 *)&wide_1 = long_16d1a8;
        *((uint64 *)&wide_1 + 1) = long_16d1a8;
        vector_11 = v_pcmpeqd(vector_11, vector_11);
        goto LABEL_144;
      case 1:
        memcpy_import();
        vector_19 = v256_pbroadcastb(*(Vec128 *)&stb_image_byte_1bce1a);
        vector_7.m128i_i64[0] = stb_image_long_16d038;
        vector_7.m128i_i64[1] = stb_image_long_16d038;
        vector_18.m128i_i64[0] = long_16d2e0;
        vector_18.m128i_i64[1] = long_16d2e0;
        vector_17.m128i_i64[0] = stb_image_long_16d390;
        vector_17.m128i_i64[1] = stb_image_long_16d390;
        vector_15.m128i_i64[0] = stb_image_long_16d1b0;
        vector_15.m128i_i64[1] = stb_image_long_16d1b0;
        *(Vec128 *)vector_16.m256i_i8 = vector_15;
        vector_16.m256i_i64[2] = 0;
        vector_16.m256i_i64[3] = 0;
        vector_10 = v_pbroadcastb((Vec128)(uint8)stb_image_byte_1bce1a);
        vector_6.m128i_i64[0] = long_16d210;
        vector_6.m128i_i64[1] = long_16d210;
        vector_9 = (Vec256)stb_image_block_186700;
        vector_8 = (Vec256)stb_image_block_186720;
        *(uint64 *)&wide_1 = long_16d1a8;
        *((uint64 *)&wide_1 + 1) = long_16d1a8;
        vector_11 = v_pcmpeqd(vector_11, vector_11);
        if ( (int)value_198 >= (int)value_205 )
          goto LABEL_144;
        value_37 = value_208;
        if ( value_212 )
          goto LABEL_134;
        if ( value_210 >= 0x80 )
        {
          wide_10 = *(uint128 *)ymmword_186700.m256_f32;
          wide_11 = *(uint128 *)&ymmword_186700.m256_f32[4];
          wide_12 = *(uint128 *)ymmword_186720.m256_f32;
          wide_13 = *(uint128 *)&ymmword_186720.m256_f32[4];
          *(Vec128 *)vector_3.m256i_i8 = vector_15;
          vector_3.m256i_i64[2] = 0;
          vector_3.m256i_i64[3] = 0;
          *(uint128 *)vector_2.m256_f32 = wide_1;
          *(uint64 *)&vector_2.m256_f32[4] = 0;
          *(uint64 *)&vector_2.m256_f32[6] = 0;
          value_70 = 0;
          value_71 = value_213 + value_200;
          value_72 = value_213 + value_200 + value_208;
          do
          {
            vector_53 = v256_paddb(*(Vec256 *)(value_71 + value_70 - 64), *(Vec256 *)&pointer_22[value_70 - 64]);
            vector_54 = v256_paddb(*(Vec256 *)(value_71 + value_70 - 32), *(Vec256 *)&pointer_22[value_70 - 32]);
            vector_55 = v256_paddb(AT(Vec256, value_71, value_70), *(Vec256 *)&pointer_22[value_70]);
            *(Vec256 *)(value_72 + value_70 - 96) = v256_paddb(*(Vec256 *)(value_71 + value_70 - 96), *(Vec256 *)&pointer_22[value_70 - 96]);
            *(Vec256 *)(value_72 + value_70 - 64) = vector_53;
            *(Vec256 *)(value_72 + value_70 - 32) = vector_54;
            AT(Vec256, value_72, value_70) = vector_55;
            value_70 += 128;
          }
          while ( value_196 != value_70 );
          *(uint128 *)vector_8.m256i_i8 = wide_12;
          *(uint128 *)&vector_8.m256i_u64[2] = wide_13;
          *(uint128 *)vector_9.m256i_i8 = wide_10;
          *(uint128 *)&vector_9.m256i_u64[2] = wide_11;
          *(Vec128 *)vector_16.m256i_i8 = vector_15;
          vector_16.m256i_i64[2] = 0;
          vector_16.m256i_i64[3] = 0;
          vector_11 = v_pcmpeqd(vector_17, vector_17);
          if ( value_210 == value_196 )
            goto LABEL_144;
          value_38 = value_196;
          value_37 = value_196 + value_208;
          if ( (value_210 & 0x70) == 0 )
            goto LABEL_134;
        }
        else
        {
          value_38 = 0;
        }
        *(Vec128 *)vector_2.m256_f32 = vector_18;
        *(uint64 *)&vector_2.m256_f32[4] = 0;
        *(uint64 *)&vector_2.m256_f32[6] = 0;
        value_73 = value_174 + value_38;
        pointer_9 = (Vec128 *)(malloc_3 + value_38 + value_213);
        pointer_10 = (Vec128 *)&pointer_24->m256i_i8[value_38];
        do
        {
          vector_56 = v_paddb(*pointer_9, *pointer_10++);
          *(Vec128 *)((char *)pointer_9++ + value_208) = vector_56;
          value_73 += 16LL;
        }
        while ( value_73 );
        value_37 = value_193;
        if ( value_210 != value_203 )
        {
          do
          {
LABEL_134:
            pointer_25[value_37] = pointer_3[value_37] + *(uint8 *)(value_213 + value_191 + value_37);
            ++value_37;
          }
          while ( value_12 != value_37 );
          goto LABEL_144;
        }
        goto LABEL_144;
      case 2:
        if ( (int)value_205 <= 0 )
          goto LABEL_144;
        if ( (uint32)value_205 < 0x10 )
        {
          value_31 = 0;
          value_33 = value_19;
          do
          {
LABEL_104:
            pointer_25[value_31] = pointer_3[value_31] + AT(uint8, value_33, value_31);
            ++value_31;
          }
          while ( value_205 != value_31 );
          goto LABEL_144;
        }
        value_31 = 0;
        value_32 = value_213 - value_26;
        value_33 = value_19;
        if ( value_32 < 0x80 )
          goto LABEL_104;
        if ( (uint32)value_205 >= 0x80 )
        {
          *(Vec128 *)vector_3.m256i_i8 = vector_15;
          vector_3.m256i_i64[2] = 0;
          vector_3.m256i_i64[3] = 0;
          *(uint128 *)vector_2.m256_f32 = wide_1;
          *(uint64 *)&vector_2.m256_f32[4] = 0;
          *(uint64 *)&vector_2.m256_f32[6] = 0;
          value_60 = 0;
          value_61 = value_200 + value_213;
          do
          {
            vector_40 = v256_paddb(*(Vec256 *)(value_21 + value_60 - 64), *(Vec256 *)&pointer_3[value_60 + 32]);
            vector_41 = v256_paddb(*(Vec256 *)(value_21 + value_60 - 32), *(Vec256 *)&pointer_3[value_60 + 64]);
            vector_42 = v256_paddb(AT(Vec256, value_21, value_60), *(Vec256 *)&pointer_3[value_60 + 96]);
            *(Vec256 *)(value_61 + value_60 - 96) = v256_paddb(*(Vec256 *)(value_21 + value_60 - 96), *(Vec256 *)&pointer_3[value_60]);
            *(Vec256 *)(value_61 + value_60 - 64) = vector_40;
            *(Vec256 *)(value_61 + value_60 - 32) = vector_41;
            AT(Vec256, value_61, value_60) = vector_42;
            value_60 += 128;
          }
          while ( value_176 != value_60 );
          *(Vec128 *)vector_16.m256i_i8 = vector_15;
          vector_16.m256i_i64[2] = 0;
          vector_16.m256i_i64[3] = 0;
          vector_11 = v_pcmpeqd(vector_17, vector_17);
          if ( value_176 == value_205 )
            goto LABEL_144;
          value_31 = value_176;
          value_33 = value_19;
          value_34 = value_176;
          if ( (value_205 & 0x70) == 0 )
            goto LABEL_104;
        }
        else
        {
          value_34 = 0;
          value_33 = value_19;
        }
        *(Vec128 *)vector_2.m256_f32 = vector_18;
        *(uint64 *)&vector_2.m256_f32[4] = 0;
        *(uint64 *)&vector_2.m256_f32[6] = 0;
        do
        {
          *(Vec128 *)&pointer_25[value_34] = v_paddb(AT(Vec128, value_33, value_34), *(Vec128 *)&pointer_3[value_34]);
          value_34 += 16;
        }
        while ( value_147 != value_34 );
        value_31 = value_147;
        if ( value_147 != value_205 )
          goto LABEL_104;
        goto LABEL_144;
      case 3:
        value_35 = value_213 + malloc_3;
        if ( (int)value_198 <= 0 )
          goto LABEL_115;
        if ( (uint32)value_198 < 0x10 )
        {
          for ( i = 0; i != value_198; ++i )
          {
LABEL_114:
            value_21 = AT(uint8, value_19, i);
            LOW8(value_21) = pointer_3[i] + ((uint8)value_21 >> 1);
            AT(uint8, value_35, i) = value_21;
          }
          goto LABEL_115;
        }
        value_36 = malloc_3 + value_27;
        i = 0;
        value_35 = value_213 + malloc_3;
        if ( (uint64)(value_213 - value_26) < 0x80 )
          goto LABEL_114;
        if ( (uint32)value_198 >= 0x80 )
        {
          *(Vec128 *)vector_3.m256i_i8 = vector_15;
          vector_3.m256i_i64[2] = 0;
          vector_3.m256i_i64[3] = 0;
          *(uint128 *)vector_2.m256_f32 = wide_1;
          *(uint64 *)&vector_2.m256_f32[4] = 0;
          *(uint64 *)&vector_2.m256_f32[6] = 0;
          value_62 = 0;
          value_63 = value_213 + value_200;
          do
          {
            vector_43 = v256_psrlw(*(Vec256 *)(value_21 + value_62 - 96), 1);
            vector_44 = v256_psrlw(*(Vec256 *)(value_21 + value_62 - 64), 1);
            vector_45 = v256_psrlw(*(Vec256 *)(value_21 + value_62 - 32), 1);
            vector_46 = v256_psrlw(AT(Vec256, value_21, value_62), 1);
            *(uint64 *)&wide_2 = vector_43.m256i_i64[0] & vector_19.m256i_i64[0];
            *((uint64 *)&wide_2 + 1) = vector_43.m256i_i64[1] & vector_19.m256i_i64[1];
            *(uint64 *)&wide_3 = vector_43.m256i_i64[2] & vector_19.m256i_i64[2];
            *((uint64 *)&wide_3 + 1) = vector_43.m256i_i64[3] & vector_19.m256i_i64[3];
            *(uint128 *)vector_43.m256i_i8 = wide_2;
            *(uint128 *)&vector_43.m256i_u64[2] = wide_3;
            *(uint64 *)&wide_4 = vector_44.m256i_i64[0] & vector_19.m256i_i64[0];
            *((uint64 *)&wide_4 + 1) = vector_44.m256i_i64[1] & vector_19.m256i_i64[1];
            *(uint64 *)&wide_5 = vector_44.m256i_i64[2] & vector_19.m256i_i64[2];
            *((uint64 *)&wide_5 + 1) = vector_44.m256i_i64[3] & vector_19.m256i_i64[3];
            *(uint128 *)vector_44.m256i_i8 = wide_4;
            *(uint128 *)&vector_44.m256i_u64[2] = wide_5;
            *(uint64 *)&wide_6 = vector_45.m256i_i64[0] & vector_19.m256i_i64[0];
            *((uint64 *)&wide_6 + 1) = vector_45.m256i_i64[1] & vector_19.m256i_i64[1];
            *(uint64 *)&wide_7 = vector_45.m256i_i64[2] & vector_19.m256i_i64[2];
            *((uint64 *)&wide_7 + 1) = vector_45.m256i_i64[3] & vector_19.m256i_i64[3];
            *(uint128 *)vector_45.m256i_i8 = wide_6;
            *(uint128 *)&vector_45.m256i_u64[2] = wide_7;
            *(uint64 *)&wide_8 = vector_46.m256i_i64[0] & vector_19.m256i_i64[0];
            *((uint64 *)&wide_8 + 1) = vector_46.m256i_i64[1] & vector_19.m256i_i64[1];
            *(uint64 *)&wide_9 = vector_46.m256i_i64[2] & vector_19.m256i_i64[2];
            *((uint64 *)&wide_9 + 1) = vector_46.m256i_i64[3] & vector_19.m256i_i64[3];
            *(uint128 *)vector_46.m256i_i8 = wide_8;
            *(uint128 *)&vector_46.m256i_u64[2] = wide_9;
            vector_47 = v256_paddb(vector_44, *(Vec256 *)&pointer_3[value_62 + 32]);
            vector_48 = v256_paddb(vector_45, *(Vec256 *)&pointer_3[value_62 + 64]);
            vector_49 = v256_paddb(vector_46, *(Vec256 *)&pointer_3[value_62 + 96]);
            *(Vec256 *)(value_63 + value_62 - 96) = v256_paddb(vector_43, *(Vec256 *)&pointer_3[value_62]);
            *(Vec256 *)(value_63 + value_62 - 64) = vector_47;
            *(Vec256 *)(value_63 + value_62 - 32) = vector_48;
            AT(Vec256, value_63, value_62) = vector_49;
            value_62 += 128;
          }
          while ( value_171 != value_62 );
          value_35 = value_213 + malloc_3;
          *(Vec128 *)vector_16.m256i_i8 = vector_15;
          vector_16.m256i_i64[2] = 0;
          vector_16.m256i_i64[3] = 0;
          vector_11 = v_pcmpeqd(vector_17, vector_17);
          value_19 = value_36;
          if ( value_171 == value_198 )
            goto LABEL_115;
          value_21 = value_171;
          i = value_171;
          if ( (value_198 & 0x70) == 0 )
            goto LABEL_114;
        }
        else
        {
          value_21 = 0;
        }
        *(Vec128 *)vector_2.m256_f32 = vector_18;
        *(uint64 *)&vector_2.m256_f32[4] = 0;
        *(uint64 *)&vector_2.m256_f32[6] = 0;
        do
        {
          AT(Vec128, value_35, value_21) = v_paddb((Vec128)(*(uint128 *)&vector_10 & *(uint128 *)&PUT_DOWN(v_psrlw(AT(Vec128, value_19, value_21), 1))), *(Vec128 *)&pointer_3[value_21]);
          value_21 += 16LL;
        }
        while ( value_173 != value_21 );
        i = value_173;
        if ( value_173 != value_198 )
          goto LABEL_114;
LABEL_115:
        if ( (int)value_198 >= (int)value_205 )
          goto LABEL_144;
        value_21 = value_208;
        if ( value_210 < 0x10 )
          goto LABEL_117;
        value_21 = value_208;
        if ( (uint64)(value_213 - value_26) < 0x20 )
          goto LABEL_117;
        value_21 = value_208;
        if ( (uint32)value_198 < 0x20 )
          goto LABEL_117;
        value_64 = value_19;
        if ( value_210 >= 0x20 )
        {
          *(Vec128 *)vector_3.m256i_i8 = vector_17;
          vector_3.m256i_i64[2] = 0;
          vector_3.m256i_i64[3] = 0;
          *(Vec128 *)vector_2.m256_f32 = vector_15;
          *(uint64 *)&vector_2.m256_f32[4] = 0;
          *(uint64 *)&vector_2.m256_f32[6] = 0;
          value_21 = 0;
          do
          {
            *(Vec256 *)&pointer_25[value_208 + value_21] = v256_paddb(
                                              v256_permq(
                                                v256_packuswb(
                                                  v256_psrlw(v256_paddw(v256_pmovzxbw(*(Vec128 *)&pointer_25[value_21]), v256_pmovzxbw(AT(Vec128, value_28, value_21))), 1),
                                                  v256_psrlw(
                                                    v256_paddw(v256_pmovzxbw(*(Vec128 *)&pointer_25[value_21 + 16]), v256_pmovzxbw(*(Vec128 *)(value_28 + value_21 + 16))),
                                                    1)),
                                                216),
                                              *(Vec256 *)&pointer_5[value_21]);
            value_21 += 32LL;
          }
          while ( value_197 != value_21 );
          *(Vec128 *)vector_16.m256i_i8 = vector_15;
          vector_16.m256i_i64[2] = 0;
          vector_16.m256i_i64[3] = 0;
          if ( value_210 == value_197 )
            goto LABEL_144;
          value_65 = value_197;
          value_21 = value_178;
          if ( (value_210 & 0x10) == 0 )
            goto LABEL_117;
        }
        else
        {
          value_65 = 0;
        }
        pointer_8 = pointer_5;
        value_66 = value_203;
        value_67 = value_213 + malloc_3;
        *(Vec128 *)vector_3.m256i_i8 = vector_18;
        vector_3.m256i_i64[2] = 0;
        vector_3.m256i_i64[3] = 0;
        *(Vec128 *)vector_2.m256_f32 = vector_17;
        *(uint64 *)&vector_2.m256_f32[4] = 0;
        *(uint64 *)&vector_2.m256_f32[6] = 0;
        value_68 = value_184 + value_190 * (value_211 & 1);
        value_69 = value_184 + value_213;
        do
        {
          vector_50 = v256_pmovzxbw(AT(Vec128, value_68, value_65));
          vector_51 = v256_pmovzxbw(AT(Vec128, value_67, value_65));
          value_67 += 16LL;
          value_66 -= 16LL;
          value_68 += 16;
          vector_52 = v256_psrlw(v256_paddw(vector_51, vector_50), 1);
          *(Vec128 *)vector_52.m256i_i8 = v_paddb(v_packuswb(*(Vec128 *)vector_52.m256i_i8, *(Vec128 *)&vector_52.m256i_u64[2]), *(Vec128 *)&pointer_8[value_65]);
          pointer_8 += 16;
          AT(uint128, value_69, value_65) = *(uint128 *)vector_52.m256i_i8;
          value_69 += 16;
        }
        while ( value_65 != value_66 );
        value_21 = value_193;
        value_19 = value_64;
        if ( value_210 != value_203 )
        {
          do
          {
LABEL_117:
            pointer_25[value_21] = pointer_3[value_21] + ((AT(uint8, value_19, value_21) + (uint32)*(uint8 *)(value_191 + value_213 + value_21)) >> 1);
            ++value_21;
          }
          while ( value_12 != value_21 );
          goto LABEL_144;
        }
        goto LABEL_144;
      case 4:
        value_29 = value_213 + malloc_3;
        if ( (int)value_198 <= 0 )
          goto LABEL_74;
        if ( (uint32)value_198 < 0x10 )
        {
          for ( j = 0; j != value_198; ++j )
          {
LABEL_73:
            value_21 = AT(uint8, value_19, j);
            LOW8(value_21) = pointer_2[j + 1] + value_21;
            AT(uint8, value_29, j) = value_21;
          }
          goto LABEL_74;
        }
        value_30 = malloc_3 + value_27;
        j = 0;
        value_29 = value_213 + malloc_3;
        if ( (uint64)(value_213 - value_26) < 0x80 )
          goto LABEL_73;
        if ( (uint32)value_198 >= 0x80 )
        {
          *(Vec128 *)vector_3.m256i_i8 = vector_15;
          vector_3.m256i_i64[2] = 0;
          vector_3.m256i_i64[3] = 0;
          *(uint128 *)vector_2.m256_f32 = wide_1;
          *(uint64 *)&vector_2.m256_f32[4] = 0;
          *(uint64 *)&vector_2.m256_f32[6] = 0;
          value_41 = 0;
          value_42 = value_213 + value_200;
          do
          {
            vector_20 = v256_paddb(*(Vec256 *)(value_21 + value_41 - 64), *(Vec256 *)&pointer_2[value_41 + 33]);
            vector_21 = v256_paddb(*(Vec256 *)(value_21 + value_41 - 32), *(Vec256 *)&pointer_2[value_41 + 65]);
            vector_22 = v256_paddb(AT(Vec256, value_21, value_41), *(Vec256 *)&pointer_2[value_41 + 97]);
            *(Vec256 *)(value_42 + value_41 - 96) = v256_paddb(*(Vec256 *)(value_21 + value_41 - 96), *(Vec256 *)&pointer_2[value_41 + 1]);
            *(Vec256 *)(value_42 + value_41 - 64) = vector_20;
            *(Vec256 *)(value_42 + value_41 - 32) = vector_21;
            AT(Vec256, value_42, value_41) = vector_22;
            value_41 += 128;
          }
          while ( value_171 != value_41 );
          value_29 = value_213 + malloc_3;
          *(Vec128 *)vector_16.m256i_i8 = vector_15;
          vector_16.m256i_i64[2] = 0;
          vector_16.m256i_i64[3] = 0;
          vector_11 = v_pcmpeqd(vector_17, vector_17);
          value_19 = value_30;
          if ( value_171 == value_198 )
            goto LABEL_74;
          value_21 = value_171;
          j = value_171;
          if ( (value_198 & 0x70) == 0 )
            goto LABEL_73;
        }
        else
        {
          value_21 = 0;
        }
        *(Vec128 *)vector_2.m256_f32 = vector_18;
        *(uint64 *)&vector_2.m256_f32[4] = 0;
        *(uint64 *)&vector_2.m256_f32[6] = 0;
        do
        {
          AT(Vec128, value_29, value_21) = v_paddb(AT(Vec128, value_19, value_21), *(Vec128 *)&pointer_2[value_21 + 1]);
          value_21 += 16LL;
        }
        while ( value_173 != value_21 );
        j = value_173;
        if ( value_173 != value_198 )
          goto LABEL_73;
LABEL_74:
        value_43 = value_190 * (value_211 & 1);
        if ( (int)value_198 >= (int)value_205 )
          goto LABEL_144;
        value_21 = value_208;
        value_44 = value_19;
        value_170 = value_14;
        if ( value_210 < 0x10 )
          goto LABEL_76;
        value_21 = value_208;
        if ( (uint32)value_198 < 0x20 )
          goto LABEL_76;
        value_21 = value_208;
        if ( (uint64)(value_213 - value_26) < 0x20 )
          goto LABEL_76;
        value_21 = value_208;
        if ( (uint64)(value_208 + value_213 - value_26) < 0x20 )
          goto LABEL_76;
        value_56 = value_19;
        if ( value_210 < 0x20 )
        {
          value_57 = 0;
LABEL_92:
          pointer_7 = pointer_24;
          value_19 = value_203;
          value_58 = value_213 + malloc_3;
          value_59 = value_184 + value_213;
          do
          {
            vector_23 = v256_pmovzxbd(*(Vec128 *)(value_44 + value_57 + 8));
            vector_24.m256i_i32[0] = stb_image_int_16c73c;
            vector_24.m256i_i32[1] = stb_image_int_16c73c;
            vector_24.m256i_i32[2] = stb_image_int_16c73c;
            vector_24.m256i_i32[3] = stb_image_int_16c73c;
            vector_24.m256i_i32[4] = stb_image_int_16c73c;
            vector_24.m256i_i32[5] = stb_image_int_16c73c;
            vector_24.m256i_i32[6] = stb_image_int_16c73c;
            vector_24.m256i_i32[7] = stb_image_int_16c73c;
            vector_25 = v256_pmovzxbd(AT(Vec128, value_44, value_57));
            vector_26 = v256_pmovzxbd(*(Vec128 *)(value_58 + value_57 + 8));
            vector_27 = v256_pmovzxbd(*(Vec128 *)(value_28 + value_57 + 8));
            vector_28 = v256_pmovzxbd(AT(Vec128, value_58, value_57));
            vector_29 = v256_pmovzxbd(AT(Vec128, value_28, value_57));
            value_58 += 16LL;
            value_44 += 16;
            value_19 -= 16;
            value_28 += 16;
            vector_30 = v256_pminsd(vector_28, vector_29);
            vector_31 = v256_psubd(v256_pmaddwd(vector_23, vector_24), v256_paddd(vector_27, vector_26));
            vector_32 = v256_paddd(vector_29, vector_28);
            vector_33 = v256_pmaxsd(vector_28, vector_29);
            vector_34 = v256_psubd(v256_pmaddwd(vector_25, vector_24), vector_32);
            vector_35 = v256_pminsd(vector_26, vector_27);
            vector_36 = v256_pmaxsd(vector_26, vector_27);
            vector_37 = (Vec256)v256_pcmpgtd(vector_33, vector_34);
            vector_3 = v256_pcmpgtd(vector_34, vector_30);
            vector_38 = v256_blendvps((Vec256)vector_35, (Vec256)vector_23, (Vec256)v256_pcmpgtd(vector_36, vector_31));
            vector_2 = (Vec256)v256_pcmpgtd(vector_31, vector_35);
            vector_39 = v256_packusdw(
                     (Vec256)v256_blendvps((Vec256)vector_33, v256_blendvps((Vec256)vector_30, (Vec256)vector_25, vector_37), (Vec256)vector_3),
                     (Vec256)v256_blendvps((Vec256)vector_36, vector_38, vector_2));
            *(Vec128 *)vector_39.m256i_i8 = v_paddb(
                                          v_pshufd(v_packuswb(*(Vec128 *)vector_39.m256i_i8, *(Vec128 *)&vector_39.m256i_u64[2]), 216),
                                          *(Vec128 *)&pointer_7->m256i_i8[value_57]);
            pointer_7 = (Vec256 *)((char *)pointer_7 + 16);
            AT(uint128, value_59, value_57) = *(uint128 *)vector_39.m256i_i8;
            value_59 += 16;
          }
          while ( value_57 != value_19 );
          vector_17.m128i_i64[0] = stb_image_long_16d390;
          vector_17.m128i_i64[1] = stb_image_long_16d390;
          vector_18.m128i_i64[0] = long_16d2e0;
          vector_18.m128i_i64[1] = long_16d2e0;
          vector_7.m128i_i64[0] = stb_image_long_16d038;
          vector_7.m128i_i64[1] = stb_image_long_16d038;
          vector_19 = v256_pbroadcastb(*(Vec128 *)&stb_image_byte_1bce1a);
          *(uint64 *)&wide_1 = long_16d1a8;
          *((uint64 *)&wide_1 + 1) = long_16d1a8;
          vector_6.m128i_i64[0] = long_16d210;
          vector_6.m128i_i64[1] = long_16d210;
          vector_15.m128i_i64[0] = stb_image_long_16d1b0;
          vector_15.m128i_i64[1] = stb_image_long_16d1b0;
          *(Vec128 *)vector_16.m256i_i8 = vector_15;
          vector_16.m256i_i64[2] = 0;
          vector_16.m256i_i64[3] = 0;
          value_21 = value_193;
          value_14 = value_170;
          value_43 = value_190 * (value_211 & 1);
          value_44 = value_56;
          if ( value_210 == value_203 )
            goto LABEL_144;
          goto LABEL_76;
        }
        pointer_20 = pointer_24;
        value_19 = value_213 + malloc_3;
        value_119 = value_44;
        value_21 = value_197;
        do
        {
          vector_84 = v256_pmovzxbd(AT(Vec128, value_119, 8));
          vector_85.m256i_i32[0] = stb_image_int_16c73c;
          vector_85.m256i_i32[1] = stb_image_int_16c73c;
          vector_85.m256i_i32[2] = stb_image_int_16c73c;
          vector_85.m256i_i32[3] = stb_image_int_16c73c;
          vector_85.m256i_i32[4] = stb_image_int_16c73c;
          vector_85.m256i_i32[5] = stb_image_int_16c73c;
          vector_85.m256i_i32[6] = stb_image_int_16c73c;
          vector_85.m256i_i32[7] = stb_image_int_16c73c;
          vector_86 = v256_pmovzxbd(AT(Vec128, value_19, 8));
          vector_87 = v256_pmovzxbd(*(Vec128 *)(value_119 + value_208 + 8));
          vector_88 = v256_pmovzxbd(*(Vec128 *)value_19);
          vector_89 = v256_pmovzxbd(AT(Vec128, value_119, 24));
          vector_90 = v256_pmovzxbd(AT(Vec128, value_19, 24));
          vector_91 = v256_pmovzxbd(*(Vec128 *)(value_119 + value_208 + 24));
          vector_92 = v256_pmovzxbd(AT(Vec128, value_19, 16));
          vector_93 = v256_psubd(v256_pmaddwd(vector_84, vector_85), v256_paddd(vector_87, vector_86));
          vector_94 = v256_pminsd(vector_86, vector_87);
          vector_95 = v256_pmaxsd(vector_86, vector_87);
          vector_96 = (Vec256)v256_pcmpgtd(vector_95, vector_93);
          vector_97 = (Vec256)v256_pcmpgtd(vector_93, vector_94);
          vector_98 = v256_blendvps((Vec256)vector_94, (Vec256)vector_84, vector_96);
          vector_99 = v256_pmovzxbd(*(Vec128 *)value_119);
          vector_100 = v256_pmovzxbd(AT(Vec128, value_119, value_208));
          vector_2 = v256_blendvps((Vec256)vector_95, vector_98, vector_97);
          vector_101 = v256_psubd(v256_pmaddwd(vector_99, vector_85), v256_paddd(vector_100, vector_88));
          vector_102 = v256_pminsd(vector_88, vector_100);
          vector_103 = v256_pmaxsd(vector_88, vector_100);
          vector_104 = (Vec256)v256_blendvps(
                            (Vec256)vector_103,
                            v256_blendvps((Vec256)vector_102, (Vec256)vector_99, (Vec256)v256_pcmpgtd(vector_103, vector_101)),
                            (Vec256)v256_pcmpgtd(vector_101, vector_102));
          vector_105 = v256_psubd(v256_pmaddwd(vector_89, vector_85), v256_paddd(vector_91, vector_90));
          vector_106 = v256_pminsd(vector_90, vector_91);
          vector_107 = v256_pmaxsd(vector_90, vector_91);
          vector_108 = (Vec256)v256_pcmpgtd(vector_107, vector_105);
          vector_109 = (Vec256)v256_pcmpgtd(vector_105, vector_106);
          vector_110 = v256_blendvps((Vec256)vector_106, (Vec256)vector_89, vector_108);
          vector_111 = v256_pmovzxbd(*(Vec128 *)(value_119 + value_208 + 16));
          vector_112 = (Vec256)v256_blendvps((Vec256)vector_107, vector_110, vector_109);
          vector_113 = v256_pmovzxbd(AT(Vec128, value_119, 16));
          value_119 += 32;
          vector_3 = v256_paddd(vector_111, vector_92);
          vector_114 = v256_pminsd(vector_92, vector_111);
          vector_115 = v256_pmaxsd(vector_92, vector_111);
          vector_116 = v256_psubd(v256_pmaddwd(vector_113, vector_85), vector_3);
          vector_117 = v256_paddb(
                   v256_permq(
                     v256_packuswb(
                       v256_permq(v256_packusdw(vector_104, (Vec256)vector_2), 216),
                       v256_permq(
                         v256_packusdw(
                           (Vec256)v256_blendvps(
                                      (Vec256)vector_115,
                                      v256_blendvps((Vec256)vector_114, (Vec256)vector_113, (Vec256)v256_pcmpgtd(vector_115, vector_116)),
                                      (Vec256)v256_pcmpgtd(vector_116, vector_114)),
                           vector_112),
                         216)),
                     216),
                   *pointer_20++);
          AT(Vec256, value_19, value_208) = vector_117;
          value_19 += 32;
          value_21 -= 32LL;
        }
        while ( value_21 );
        vector_17.m128i_i64[0] = stb_image_long_16d390;
        vector_17.m128i_i64[1] = stb_image_long_16d390;
        vector_18.m128i_i64[0] = long_16d2e0;
        vector_18.m128i_i64[1] = long_16d2e0;
        vector_7.m128i_i64[0] = stb_image_long_16d038;
        vector_7.m128i_i64[1] = stb_image_long_16d038;
        vector_19 = v256_pbroadcastb(*(Vec128 *)&stb_image_byte_1bce1a);
        *(uint64 *)&wide_1 = long_16d1a8;
        *((uint64 *)&wide_1 + 1) = long_16d1a8;
        vector_6.m128i_i64[0] = long_16d210;
        vector_6.m128i_i64[1] = long_16d210;
        vector_15.m128i_i64[0] = stb_image_long_16d1b0;
        vector_15.m128i_i64[1] = stb_image_long_16d1b0;
        *(Vec128 *)vector_16.m256i_i8 = vector_15;
        vector_16.m256i_i64[2] = 0;
        vector_16.m256i_i64[3] = 0;
        value_43 = value_190 * (value_211 & 1);
        if ( value_210 == value_197 )
          goto LABEL_144;
        value_57 = value_197;
        value_21 = value_178;
        if ( (value_210 & 0x10) != 0 )
          goto LABEL_92;
LABEL_76:
        value_45 = value_213 + malloc_3;
        value_46 = value_12;
        value_19 = (int64)pointer_3;
        value_47 = value_191 + value_43;
        value_48 = value_191 + value_213;
        do
        {
          pointer_6 = pointer_3;
          value_49 = AT(uint8, value_47, value_21);
          value_50 = AT(uint8, value_48, value_21);
          value_51 = AT(uint8, value_44, value_21);
          value_52 = 3 * value_49 - value_51 - value_50;
          value_53 = value_50 < value_51;
          value_54 = value_51;
          if ( value_50 > value_51 )
            value_51 = AT(uint8, value_48, value_21);
          if ( value_53 )
            value_54 = AT(uint8, value_48, value_21);
          if ( value_51 <= value_52 )
            LOW8(value_49) = value_54;
          if ( value_52 <= value_54 )
            LOW8(value_49) = value_51;
          value_55 = AT(uint8, value_19, value_21) + value_49;
          value_14 = value_170;
          ++value_48;
          ++value_47;
          ++value_19;
          ++value_44;
          --value_46;
          AT(uint8, value_45, value_21) = value_55;
          pointer_3 = pointer_6;
          ++value_45;
        }
        while ( value_21 != value_46 );
LABEL_144:
        value_78 = (uint32)(value_182 * value_195);
        _RDI = value_201 + value_78;
        if ( a5a <= 7 )
        {
          value_79 = 1;
          if ( !a6a )
            value_79 = *((uint8 *)&pointer_1bd4d0 + a5a + 4293961538LL);
          if ( a5a == 4 )
          {
            if ( value_202 )
            {
              value_21 = 0;
              value_90 = 0;
              do
              {
                if ( (value_21 & 1) == 0 )
                  value_90 = *pointer_25++;
                value_91 = value_90;
                value_90 *= 16;
                *(uint8 *)(value_201 + value_14 + value_21++) = value_79 * (value_91 >> 4);
              }
              while ( value_183 != (uint32)value_21 );
            }
          }
          else if ( a5a == 2 )
          {
            if ( value_202 )
            {
              value_21 = 0;
              value_80 = 0;
              do
              {
                if ( (value_21 & 3) == 0 )
                  value_80 = *pointer_25++;
                value_81 = value_80;
                value_80 *= 4;
                *(uint8 *)(value_201 + value_14 + value_21++) = value_79 * (value_81 >> 6);
              }
              while ( value_183 != (uint32)value_21 );
            }
          }
          else if ( value_202 )
          {
            value_92 = 0;
            value_21 = 0;
            do
            {
              if ( (value_92 & 7) == 0 )
                value_21 = *pointer_25++;
              value_93 = value_21;
              LOW8(value_21) = 2 * value_21;
              *(uint8 *)(value_14 + value_201 + value_92++) = value_79 & (value_93 >> 7);
            }
            while ( value_183 != (uint32)value_92 );
          }
          value_19 = value_144;
          if ( value_204 != arg_2 )
          {
            if ( value_204 == 1 )
            {
              if ( (int)value_209 >= 0 )
              {
                value_94 = value_209;
                value_95 = value_172;
                do
                {
                  value_96 = value_95 + 1;
                  value_97 = value_95;
                  value_95 -= 2;
                  AT(uint8, _RDI, value_96) = -1;
                  LOW8(value_96) = *(uint8 *)(value_14 + value_201 + value_94);
                  value_87 = value_94-- != 0;
                  AT(uint8, _RDI, value_97) = value_96;
                }
                while ( value_87 );
              }
            }
            else if ( (int)value_209 >= 0 )
            {
              value_98 = 0;
              pointer_14 = (uint8 *)(value_14 + value_146 + value_201);
              do
              {
                value_99 = value_145 + value_98;
                value_21 = (uint64)pointer_14;
                value_100 = (uint32)(value_145 + value_98 - 1);
                value_101 = (uint32)(value_98 + value_141);
                value_98 -= 4;
                AT(uint8, _RDI, value_101) = -1;
                *(uint8 *)(_RDI + value_99 + 1) = *pointer_14;
                LOW8(value_101) = *(pointer_14 - 1);
                pointer_14 -= 3;
                AT(uint8, _RDI, value_99) = value_101;
                AT(uint8, _RDI, value_100) = *(uint8 *)(value_21 - 2);
              }
              while ( value_98 + value_144 );
            }
          }
          goto LABEL_36;
        }
        value_82 = value_185;
        if ( a5a == 8 )
        {
          if ( value_204 == arg_2 )
          {
            memcpy_import();
            vector_19 = v256_pbroadcastb(*(Vec128 *)&stb_image_byte_1bce1a);
            vector_7.m128i_i64[0] = stb_image_long_16d038;
            vector_7.m128i_i64[1] = stb_image_long_16d038;
            vector_18.m128i_i64[0] = long_16d2e0;
            vector_18.m128i_i64[1] = long_16d2e0;
            vector_17.m128i_i64[0] = stb_image_long_16d390;
            vector_17.m128i_i64[1] = stb_image_long_16d390;
            vector_15.m128i_i64[0] = stb_image_long_16d1b0;
            vector_15.m128i_i64[1] = stb_image_long_16d1b0;
            *(Vec128 *)vector_16.m256i_i8 = vector_15;
            vector_16.m256i_i64[2] = 0;
            vector_16.m256i_i64[3] = 0;
            vector_10 = v_pbroadcastb((Vec128)(uint8)stb_image_byte_1bce1a);
            vector_6.m128i_i64[0] = long_16d210;
            vector_6.m128i_i64[1] = long_16d210;
            vector_9 = (Vec256)stb_image_block_186700;
            vector_8 = (Vec256)stb_image_block_186720;
            *(uint64 *)&wide_1 = long_16d1a8;
            *((uint64 *)&wide_1 + 1) = long_16d1a8;
            vector_11 = v_pcmpeqd(vector_11, vector_11);
          }
          else if ( value_204 == 1 )
          {
            if ( (int)value_209 >= 0 )
            {
              value_83 = value_209;
              if ( (uint32)value_209 >= 0xF )
              {
                value_83 = value_209;
                if ( !value_207 && value_78 + value_201 + value_172 + 1 + value_175 <= (uint64)(value_78 + value_201 + value_172 + 1) )
                {
                  value_83 = value_209;
                  if ( value_78 + value_172 + value_201 + value_175 <= (uint64)(value_78 + value_172 + value_201) )
                  {
                    if ( (uint32)value_209 >= 0x7F )
                    {
                      value_19 = value_163;
                      *(uint128 *)vector_3.m256i_i8 = wide_1;
                      vector_3.m256i_i64[2] = 0;
                      vector_3.m256i_i64[3] = 0;
                      value_126 = 0;
                      vector_2 = (Vec256)v256_pcmpeqd((Vec256)vector_2, (Vec256)vector_2);
                      value_127 = value_213 + value_164;
                      value_128 = value_181;
                      do
                      {
                        vector_137 = AT(Vec256, value_127, value_126);
                        vector_138 = *(Vec256 *)(value_127 + value_126 - 32);
                        vector_139 = *(Vec256 *)(value_127 + value_126 - 64);
                        vector_140 = *(Vec256 *)(value_127 + value_126 - 96);
                        value_129 = value_128 + 192;
                        value_130 = value_128 + 128;
                        value_21 = value_128 + 64;
                        value_131 = value_128;
                        value_128 -= 256;
                        value_126 -= 128;
                        *(Vec256 *)(_RDI + value_129 - 30) = v256_punpcklbw(v256_permq(vector_137, 246), (Vec256)vector_2);
                        *(Vec256 *)(_RDI + value_129 - 62) = v256_punpcklbw(v256_permq(vector_137, 212), (Vec256)vector_2);
                        *(Vec256 *)(_RDI + value_130 - 30) = v256_punpcklbw(v256_permq(vector_138, 246), (Vec256)vector_2);
                        *(Vec256 *)(_RDI + value_130 - 62) = v256_punpcklbw(v256_permq(vector_138, 212), (Vec256)vector_2);
                        *(Vec256 *)(_RDI + value_21 - 30) = v256_punpcklbw(v256_permq(vector_139, 246), (Vec256)vector_2);
                        *(Vec256 *)(_RDI + value_21 - 62) = v256_punpcklbw(v256_permq(vector_139, 212), (Vec256)vector_2);
                        *(Vec256 *)(_RDI + value_131 - 30) = v256_punpcklbw(v256_permq(vector_140, 246), (Vec256)vector_2);
                        *(Vec256 *)(_RDI + value_131 - 62) = v256_punpcklbw(v256_permq(vector_140, 212), (Vec256)vector_2);
                      }
                      while ( value_163 != value_126 );
                      vector_19 = v256_pbroadcastb(*(Vec128 *)&stb_image_byte_1bce1a);
                      vector_15.m128i_i64[0] = stb_image_long_16d1b0;
                      vector_15.m128i_i64[1] = stb_image_long_16d1b0;
                      *(Vec128 *)vector_16.m256i_i8 = vector_15;
                      vector_16.m256i_i64[2] = 0;
                      vector_16.m256i_i64[3] = 0;
                      vector_17.m128i_i64[0] = stb_image_long_16d390;
                      vector_17.m128i_i64[1] = stb_image_long_16d390;
                      vector_18.m128i_i64[0] = long_16d2e0;
                      vector_18.m128i_i64[1] = long_16d2e0;
                      if ( value_199 == value_180 )
                        goto LABEL_36;
                      value_112 = value_180;
                      value_83 = value_166;
                      if ( (value_199 & 0x70) != 0 )
                        goto LABEL_263;
                    }
                    else
                    {
                      value_112 = 0;
LABEL_263:
                      vector_141 = vector_18;
                      *(Vec128 *)vector_3.m256i_i8 = vector_18;
                      vector_3.m256i_i64[2] = 0;
                      vector_3.m256i_i64[3] = 0;
                      *(Vec128 *)vector_2.m256_f32 = vector_17;
                      *(uint64 *)&vector_2.m256_f32[4] = 0;
                      *(uint64 *)&vector_2.m256_f32[6] = 0;
                      value_132 = value_209 - value_112;
                      value_133 = -value_112;
                      value_134 = 2 * value_132;
                      do
                      {
                        vector_142 = *(Vec128 *)(value_162 + value_213 + value_133);
                        value_135 = value_134;
                        value_134 -= 32;
                        value_133 -= 16;
                        *(Vec128 *)(_RDI + value_135 - 14) = v_punpckhbw(vector_142, vector_11);
                        *(Vec128 *)(_RDI + value_135 - 30) = v_punpcklbw(vector_142, vector_11);
                      }
                      while ( -value_189 != value_133 );
                      value_83 = value_177;
                      vector_18 = vector_141;
                      if ( value_199 == value_189 )
                        goto LABEL_36;
                    }
                  }
                }
              }
              value_84 = 2 * value_83;
              do
              {
                value_85 = value_84 + 1;
                value_86 = value_84;
                value_84 -= 2;
                AT(uint8, _RDI, value_85) = -1;
                LOW8(value_85) = pointer_25[value_83];
                value_87 = value_83-- != 0;
                AT(uint8, _RDI, value_86) = value_85;
              }
              while ( value_87 );
            }
          }
          else if ( (int)value_209 >= 0 )
          {
            value_102 = value_209;
            if ( (uint32)value_209 >= 0xF )
            {
              value_102 = value_209;
              if ( !(value_206
                   | (value_78 + value_201 + value_150 + value_187 > (uint64)(value_78 + value_201 + value_150) || value_78 + value_201 + value_149 + value_187 > (uint64)(value_78 + value_201 + value_149))) )
              {
                value_102 = value_209;
                if ( value_78 + value_201 + value_152 + value_187 <= (uint64)(value_78 + value_201 + value_152) )
                {
                  value_102 = value_209;
                  if ( value_78 + value_201 + value_153 + value_187 <= (uint64)(value_78 + value_201 + value_153) )
                  {
                    if ( (uint64)pointer_25 >= value_78 + value_201 + value_186 + 4 || (value_102 = value_209, value_78 + value_157 + value_201 >= (uint64)(value_213 + value_158)) )
                    {
                      value_21 = value_12;
                      if ( (uint32)value_209 >= 0x1F )
                      {
                        *(uint128 *)vector_143.m256i_i8 = stb_image_block_16c2a0;
                        *(uint128 *)&vector_143.m256i_u64[2] = stb_image_block_16c2a0;
                        *(uint128 *)vector_144.m256i_i8 = stb_image_block_16b750;
                        *(uint128 *)&vector_144.m256i_u64[2] = stb_image_block_16b750;
                        vector_145 = v256_pcmpeqd(vector_3, vector_3);
                        value_136 = value_186;
                        pointer_21 = (uint128 *)(value_213 + value_167);
                        value_137 = value_188;
                        do
                        {
                          *(uint128 *)vector_146.m256i_i8 = *pointer_21;
                          *(uint128 *)vector_147.m256i_i8 = pointer_21[1];
                          *(uint128 *)vector_148.m256i_i8 = pointer_21[2];
                          value_138 = value_136;
                          value_136 -= 128;
                          *(uint128 *)&vector_146.m256i_u64[2] = pointer_21[3];
                          *(uint128 *)&vector_147.m256i_u64[2] = pointer_21[4];
                          *(uint128 *)&vector_148.m256i_u64[2] = pointer_21[5];
                          pointer_21 -= 6;
                          value_117 = value_137 == 32;
                          value_137 -= 32;
                          vector_149 = v256_pshufb(vector_146, vector_143);
                          vector_150 = v256_pshufb(vector_148, vector_143);
                          vector_151 = v256_pshufb(vector_147, vector_143);
                          vector_152 = v256_palignr(vector_149, vector_150, 11);
                          vector_153 = v256_palignr(vector_151, vector_149, 11);
                          vector_154 = v256_palignr(vector_150, vector_151, 11);
                          vector_155 = v256_palignr(vector_154, vector_152, 11);
                          vector_156 = v256_palignr(vector_152, vector_153, 11);
                          vector_157 = v256_palignr(vector_156, vector_156, 10);
                          vector_158 = v256_punpcklbw(vector_155, vector_145);
                          vector_159 = v256_punpckhbw(vector_155, vector_145);
                          vector_160 = v256_punpckhbw(vector_157, v256_pblendvb(vector_154, vector_153, vector_144));
                          vector_161 = v256_punpcklbw(vector_157, vector_153);
                          vector_162 = v256_punpcklwd(vector_161, vector_158);
                          vector_163 = v256_punpcklwd(vector_160, vector_159);
                          vector_164 = v256_punpckhwd(vector_160, vector_159);
                          vector_165 = v256_punpckhwd(vector_161, vector_158);
                          *(uint128 *)(_RDI + value_138 - 92) = *(uint128 *)vector_163.m256i_i8;
                          *(uint128 *)(_RDI + value_138 - 92 + 16) = *(uint128 *)vector_164.m256i_i8;
                          *(uint128 *)(_RDI + value_138 - 124) = *(uint128 *)vector_162.m256i_i8;
                          *(uint128 *)(_RDI + value_138 - 124 + 16) = *(uint128 *)vector_165.m256i_i8;
                          *(Vec256 *)(_RDI + value_138 - 28) = v256_perm2i128(vector_163, vector_164, 49);
                          *(Vec256 *)(_RDI + value_138 - 60) = v256_perm2i128(vector_162, vector_165, 49);
                        }
                        while ( !value_117 );
                        vector_65 = (Vec128)stb_image_block_16c2a0;
                        *(uint128 *)vector_2.m256_f32 = stb_image_block_16c2a0;
                        *(uint64 *)&vector_2.m256_f32[4] = 0;
                        *(uint64 *)&vector_2.m256_f32[6] = 0;
                        vector_66 = (Vec128)stb_image_block_16b750;
                        *(uint128 *)vector_3.m256i_i8 = stb_image_block_16b750;
                        vector_3.m256i_i64[2] = 0;
                        vector_3.m256i_i64[3] = 0;
                        *(uint64 *)&wide_1 = long_16d1a8;
                        *((uint64 *)&wide_1 + 1) = long_16d1a8;
                        vector_6.m128i_i64[0] = long_16d210;
                        vector_6.m128i_i64[1] = long_16d210;
                        vector_15.m128i_i64[0] = stb_image_long_16d1b0;
                        vector_15.m128i_i64[1] = stb_image_long_16d1b0;
                        *(Vec128 *)vector_16.m256i_i8 = vector_15;
                        vector_16.m256i_i64[2] = 0;
                        vector_16.m256i_i64[3] = 0;
                        vector_17.m128i_i64[0] = stb_image_long_16d390;
                        vector_17.m128i_i64[1] = stb_image_long_16d390;
                        vector_18.m128i_i64[0] = long_16d2e0;
                        vector_18.m128i_i64[1] = long_16d2e0;
                        vector_7.m128i_i64[0] = stb_image_long_16d038;
                        vector_7.m128i_i64[1] = stb_image_long_16d038;
                        vector_8 = (Vec256)stb_image_block_186720;
                        vector_9 = (Vec256)stb_image_block_186700;
                        vector_10 = v_pbroadcastb((Vec128)(uint8)stb_image_byte_1bce1a);
                        vector_19 = v256_pbroadcastb(*(Vec128 *)&stb_image_byte_1bce1a);
                        vector_11 = v_pcmpeqd(vector_11, vector_11);
                        if ( value_199 == value_188 )
                          goto LABEL_36;
                        value_113 = value_188;
                        value_102 = value_168;
                        if ( (value_199 & 0x10) != 0 )
                          goto LABEL_225;
                      }
                      else
                      {
                        vector_65 = (Vec128)stb_image_block_16c2a0;
                        *(uint128 *)vector_2.m256_f32 = stb_image_block_16c2a0;
                        *(uint64 *)&vector_2.m256_f32[4] = 0;
                        *(uint64 *)&vector_2.m256_f32[6] = 0;
                        vector_66 = (Vec128)stb_image_block_16b750;
                        *(uint128 *)vector_3.m256i_i8 = stb_image_block_16b750;
                        vector_3.m256i_i64[2] = 0;
                        vector_3.m256i_i64[3] = 0;
                        value_113 = 0;
                        vector_11 = v_pcmpeqd(vector_11, vector_11);
LABEL_225:
                        value_114 = 4 * (value_209 - value_113);
                        pointer_18 = (Vec128 *)(value_165 + value_213 - 3 * value_113);
                        value_115 = value_113 - value_189;
                        do
                        {
                          vector_67 = *pointer_18;
                          vector_68 = pointer_18[1];
                          vector_69 = pointer_18[2];
                          value_116 = value_114;
                          value_114 -= 64;
                          pointer_18 -= 3;
                          value_117 = value_115 == -16;
                          value_115 += 16;
                          vector_70 = v_pshufb(vector_67, vector_65);
                          vector_71 = v_pshufb(vector_69, vector_65);
                          vector_72 = v_pshufb(vector_68, vector_65);
                          vector_73 = v_palignr(vector_70, vector_71, 11);
                          vector_74 = v_palignr(vector_72, vector_70, 11);
                          vector_75 = v_palignr(vector_71, vector_72, 11);
                          vector_76 = v_palignr(vector_75, vector_73, 11);
                          vector_77 = v_palignr(vector_73, vector_74, 11);
                          vector_78 = v_pblendvb(vector_75, vector_74, vector_66);
                          vector_79 = v_palignr(vector_77, vector_77, 10);
                          vector_80 = v_punpcklbw(vector_76, vector_11);
                          vector_81 = v_punpckhbw(vector_76, vector_11);
                          vector_82 = v_punpcklbw(vector_79, vector_74);
                          vector_83 = v_punpckhbw(vector_79, vector_78);
                          *(Vec128 *)(_RDI + value_116 - 12) = v_punpckhwd(vector_83, vector_81);
                          *(Vec128 *)(_RDI + value_116 - 28) = v_punpcklwd(vector_83, vector_81);
                          *(Vec128 *)(_RDI + value_116 - 44) = v_punpckhwd(vector_82, vector_80);
                          *(Vec128 *)(_RDI + value_116 - 60) = v_punpcklwd(vector_82, vector_80);
                        }
                        while ( !value_117 );
                        *(uint64 *)&wide_1 = long_16d1a8;
                        *((uint64 *)&wide_1 + 1) = long_16d1a8;
                        vector_6.m128i_i64[0] = long_16d210;
                        vector_6.m128i_i64[1] = long_16d210;
                        vector_15.m128i_i64[0] = stb_image_long_16d1b0;
                        vector_15.m128i_i64[1] = stb_image_long_16d1b0;
                        *(Vec128 *)vector_16.m256i_i8 = vector_15;
                        vector_16.m256i_i64[2] = 0;
                        vector_16.m256i_i64[3] = 0;
                        vector_17.m128i_i64[0] = stb_image_long_16d390;
                        vector_17.m128i_i64[1] = stb_image_long_16d390;
                        vector_18.m128i_i64[0] = long_16d2e0;
                        vector_18.m128i_i64[1] = long_16d2e0;
                        vector_7.m128i_i64[0] = stb_image_long_16d038;
                        vector_7.m128i_i64[1] = stb_image_long_16d038;
                        vector_8 = (Vec256)stb_image_block_186720;
                        vector_9 = (Vec256)stb_image_block_186700;
                        vector_10 = v_pbroadcastb((Vec128)(uint8)stb_image_byte_1bce1a);
                        vector_19 = v256_pbroadcastb(*(Vec128 *)&stb_image_byte_1bce1a);
                        value_102 = value_177;
                        if ( value_199 == value_189 )
                          goto LABEL_36;
                      }
                    }
                  }
                }
              }
            }
            value_103 = value_213 + 3 * value_102;
            value_104 = value_102 + 1;
            value_105 = 4 * value_102;
            pointer_15 = (uint8 *)(malloc_3 + 2 + value_103);
            do
            {
              *(uint8 *)(_RDI + value_105 + 3) = -1;
              *(uint8 *)(_RDI + value_105 + 2) = *pointer_15;
              *(uint8 *)(_RDI + value_105 + 1) = *(pointer_15 - 1);
              value_106 = value_105;
              value_105 -= 4;
              value_107 = *(pointer_15 - 2);
              pointer_15 -= 3;
              --value_104;
              AT(uint8, _RDI, value_106) = value_107;
            }
            while ( value_104 );
          }
        }
        else if ( a5a == 16 )
        {
          if ( value_204 == arg_2 )
          {
            if ( value_202 )
            {
              value_88 = 0;
              if ( value_202 < 8 || (value_21 = value_213, _RDI < value_213 + value_148) && (uint64)pointer_25 < value_201 + value_151 + value_78 )
              {
                pointer_13 = (uint8 *)(value_213 + malloc_3);
                goto LABEL_169;
              }
              if ( value_202 >= 0x40 )
              {
                vector_128.m128i_i64[0] = stb_image_long_16d290;
                vector_128.m128i_i64[1] = stb_image_long_16d290;
                value_21 = value_200 + value_213;
                value_124 = value_201 + value_14 + 96;
                value_125 = 0;
                do
                {
                  vector_2 = (Vec256)v256_psllw(*(Vec256 *)(value_21 + 2 * value_125 - 64), 8);
                  vector_3 = v256_psllw(*(Vec256 *)(value_21 + 2 * value_125 - 32), 8);
                  vector_129 = v256_psllw(*(Vec256 *)(value_21 + 2 * value_125), 8);
                  vector_130 = v256_pmovzxbw(v_punpcklqdq(v_pshufb(*(Vec128 *)(value_21 + 2 * value_125 - 96), vector_128), v_pshufb(*(Vec128 *)(value_21 + 2 * value_125 - 80), vector_128)));
                  vector_131 = v256_pmovzxbw(v_punpcklqdq(v_pshufb(*(Vec128 *)(value_21 + 2 * value_125 - 64), vector_128), v_pshufb(*(Vec128 *)(value_21 + 2 * value_125 - 48), vector_128)));
                  *(uint64 *)&wide_26 = *(uint64 *)vector_2.m256_f32 | vector_131.m256i_i64[0];
                  *((uint64 *)&wide_26 + 1) = *(uint64 *)&vector_2.m256_f32[2] | vector_131.m256i_i64[1];
                  *(uint64 *)&wide_27 = *(uint64 *)&vector_2.m256_f32[4] | vector_131.m256i_i64[2];
                  *((uint64 *)&wide_27 + 1) = *(uint64 *)&vector_2.m256_f32[6] | vector_131.m256i_i64[3];
                  vector_132 = v256_pmovzxbw(v_punpcklqdq(v_pshufb(*(Vec128 *)(value_21 + 2 * value_125 - 32), vector_128), v_pshufb(*(Vec128 *)(value_21 + 2 * value_125 - 16), vector_128)));
                  *(uint64 *)&wide_28 = vector_3.m256i_i64[0] | vector_132.m256i_i64[0];
                  *((uint64 *)&wide_28 + 1) = vector_3.m256i_i64[1] | vector_132.m256i_i64[1];
                  *(uint64 *)&wide_29 = vector_3.m256i_i64[2] | vector_132.m256i_i64[2];
                  *((uint64 *)&wide_29 + 1) = vector_3.m256i_i64[3] | vector_132.m256i_i64[3];
                  vector_133 = v256_pmovzxbw(v_punpcklqdq(v_pshufb(*(Vec128 *)(value_21 + 2 * value_125), vector_128), v_pshufb(*(Vec128 *)(value_21 + 2 * value_125 + 16), vector_128)));
                  *(uint64 *)&wide_30 = vector_129.m256i_i64[0] | vector_133.m256i_i64[0];
                  *((uint64 *)&wide_30 + 1) = vector_129.m256i_i64[1] | vector_133.m256i_i64[1];
                  *(uint64 *)&wide_31 = vector_129.m256i_i64[2] | vector_133.m256i_i64[2];
                  *((uint64 *)&wide_31 + 1) = vector_129.m256i_i64[3] | vector_133.m256i_i64[3];
                  vector_134 = v256_psllw(*(Vec256 *)(value_21 + 2 * value_125 - 96), 8);
                  *(uint64 *)&wide_32 = vector_134.m256i_i64[0] | vector_130.m256i_i64[0];
                  *((uint64 *)&wide_32 + 1) = vector_134.m256i_i64[1] | vector_130.m256i_i64[1];
                  *(uint64 *)&wide_33 = vector_134.m256i_i64[2] | vector_130.m256i_i64[2];
                  *((uint64 *)&wide_33 + 1) = vector_134.m256i_i64[3] | vector_130.m256i_i64[3];
                  *(uint128 *)(value_201 + value_14 + 2 * value_125) = wide_32;
                  *(uint128 *)(value_201 + value_14 + 2 * value_125 + 16) = wide_33;
                  *(uint128 *)(value_124 + 2 * value_125 - 64) = wide_26;
                  *(uint128 *)(value_124 + 2 * value_125 - 64 + 16) = wide_27;
                  *(uint128 *)(value_124 + 2 * value_125 - 32) = wide_28;
                  *(uint128 *)(value_124 + 2 * value_125 - 32 + 16) = wide_29;
                  *(uint128 *)(value_124 + 2 * value_125) = wide_30;
                  *(uint128 *)(value_124 + 2 * value_125 + 16) = wide_31;
                  value_125 += 64;
                }
                while ( value_192 != value_125 );
                vector_135.m128i_i64[0] = stb_image_long_16d038;
                vector_135.m128i_i64[1] = stb_image_long_16d038;
                vector_18.m128i_i64[0] = long_16d2e0;
                vector_18.m128i_i64[1] = long_16d2e0;
                vector_19 = v256_pbroadcastb(*(Vec128 *)&stb_image_byte_1bce1a);
                vector_15.m128i_i64[0] = stb_image_long_16d1b0;
                vector_15.m128i_i64[1] = stb_image_long_16d1b0;
                *(Vec128 *)vector_16.m256i_i8 = vector_15;
                vector_16.m256i_i64[2] = 0;
                vector_16.m256i_i64[3] = 0;
                vector_17.m128i_i64[0] = stb_image_long_16d390;
                vector_17.m128i_i64[1] = stb_image_long_16d390;
                vector_7 = vector_135;
                vector_6.m128i_i64[0] = long_16d210;
                vector_6.m128i_i64[1] = long_16d210;
                if ( value_192 == value_202 )
                  goto LABEL_36;
                value_118 = value_202 & 0xFFFFFFC0;
                pointer_19 = pointer_3;
                if ( (value_183 & 0x38) == 0 )
                {
                  *(uint64 *)&wide_1 = long_16d1a8;
                  *((uint64 *)&wide_1 + 1) = long_16d1a8;
                  vector_6.m128i_i64[0] = long_16d210;
                  vector_6.m128i_i64[1] = long_16d210;
                  vector_15.m128i_i64[0] = stb_image_long_16d1b0;
                  vector_15.m128i_i64[1] = stb_image_long_16d1b0;
                  *(Vec128 *)vector_16.m256i_i8 = vector_15;
                  vector_16.m256i_i64[2] = 0;
                  vector_16.m256i_i64[3] = 0;
                  vector_17.m128i_i64[0] = stb_image_long_16d390;
                  vector_17.m128i_i64[1] = stb_image_long_16d390;
                  vector_18.m128i_i64[0] = long_16d2e0;
                  vector_18.m128i_i64[1] = long_16d2e0;
                  vector_7.m128i_i64[0] = stb_image_long_16d038;
                  vector_7.m128i_i64[1] = stb_image_long_16d038;
                  vector_8 = (Vec256)stb_image_block_186720;
                  vector_9 = (Vec256)stb_image_block_186700;
                  vector_10 = v_pbroadcastb((Vec128)(uint8)stb_image_byte_1bce1a);
                  vector_19 = v256_pbroadcastb(*(Vec128 *)&stb_image_byte_1bce1a);
                  vector_11 = v_pcmpeqd(vector_11, vector_11);
                  _RDI += value_169;
                  value_88 = value_192;
                  pointer_13 = &pointer_25[value_169];
LABEL_169:
                  value_89 = value_202 - value_88;
                  _RSI = 0;
                  do
                  {
                    _CX = *(uint16 *)&pointer_13[2 * _RSI];
                    __asm { movbe   [rdi+rsi*2], cx }
                    ++_RSI;
                  }
                  while ( value_89 != (uint32)_RSI );
                  goto LABEL_36;
                }
              }
              else
              {
                pointer_19 = pointer_3;
                value_118 = 0;
              }
              vector_136 = (Vec128)stb_image_block_16b610;
              _RDI += value_161;
              pointer_13 = &pointer_25[value_161];
              value_21 = value_14 + value_201;
              do
              {
                *(Vec128 *)(value_21 + 2 * value_118) = v_pshufb(*(Vec128 *)&pointer_25[2 * value_118], vector_136);
                value_118 += 8;
              }
              while ( value_160 != value_118 );
              *(uint64 *)&wide_1 = long_16d1a8;
              *((uint64 *)&wide_1 + 1) = long_16d1a8;
              vector_6.m128i_i64[0] = long_16d210;
              vector_6.m128i_i64[1] = long_16d210;
              vector_15.m128i_i64[0] = stb_image_long_16d1b0;
              vector_15.m128i_i64[1] = stb_image_long_16d1b0;
              *(Vec128 *)vector_16.m256i_i8 = vector_15;
              vector_16.m256i_i64[2] = 0;
              vector_16.m256i_i64[3] = 0;
              vector_17.m128i_i64[0] = stb_image_long_16d390;
              vector_17.m128i_i64[1] = stb_image_long_16d390;
              vector_18.m128i_i64[0] = long_16d2e0;
              vector_18.m128i_i64[1] = long_16d2e0;
              vector_7.m128i_i64[0] = stb_image_long_16d038;
              vector_7.m128i_i64[1] = stb_image_long_16d038;
              vector_8 = (Vec256)stb_image_block_186720;
              vector_9 = (Vec256)stb_image_block_186700;
              vector_10 = v_pbroadcastb((Vec128)(uint8)stb_image_byte_1bce1a);
              vector_19 = v256_pbroadcastb(*(Vec128 *)&stb_image_byte_1bce1a);
              value_88 = value_202 & 0xFFFFFFF8;
              vector_11 = v_pcmpeqd(vector_11, vector_11);
              pointer_3 = pointer_19;
              if ( value_160 == value_202 )
                goto LABEL_36;
              goto LABEL_169;
            }
          }
          else if ( value_204 == 1 )
          {
            if ( value_185 )
            {
              value_108 = 0;
              if ( value_185 < 8 || _RDI < value_155 + value_213 && (uint64)pointer_25 < value_78 + value_201 + value_156 + 4 )
              {
                pointer_16 = (uint8 *)(value_213 + malloc_3);
                goto LABEL_203;
              }
              value_21 = (uint64)pointer_3;
              if ( value_185 >= 0x10 )
              {
                vector_166.m128i_i64[0] = stb_image_long_16d290;
                vector_166.m128i_i64[1] = stb_image_long_16d290;
                value_139 = 0;
                vector_167 = v256_pcmpeqd(vector_16, vector_16);
                value_140 = value_14 + value_201;
                do
                {
                  vector_168 = *(Vec256 *)&pointer_25[2 * value_139];
                  vector_169 = v256_pmovzxbw(v_punpcklqdq(v_pshufb(*(Vec128 *)vector_168.m256i_i8, vector_166), v_pshufb(*(Vec128 *)&vector_168.m256i_u64[2], vector_166)));
                  vector_170 = v256_psllw(vector_168, 8);
                  *(uint64 *)&wide_34 = vector_170.m256i_i64[0] | vector_169.m256i_i64[0];
                  *((uint64 *)&wide_34 + 1) = vector_170.m256i_i64[1] | vector_169.m256i_i64[1];
                  *(uint64 *)&wide_35 = vector_170.m256i_i64[2] | vector_169.m256i_i64[2];
                  *((uint64 *)&wide_35 + 1) = vector_170.m256i_i64[3] | vector_169.m256i_i64[3];
                  *(uint128 *)vector_169.m256i_i8 = wide_34;
                  *(uint128 *)&vector_169.m256i_u64[2] = wide_35;
                  *(Vec256 *)(value_140 + 4 * value_139 + 32) = v256_punpcklwd(v256_permq(vector_169, 246), vector_167);
                  *(Vec256 *)(value_140 + 4 * value_139) = v256_punpcklwd(v256_permq(vector_169, 212), vector_167);
                  value_139 += 16;
                }
                while ( value_189 != value_139 );
                *(uint64 *)&wide_1 = long_16d1a8;
                *((uint64 *)&wide_1 + 1) = long_16d1a8;
                vector_6.m128i_i64[0] = long_16d210;
                vector_6.m128i_i64[1] = long_16d210;
                vector_15.m128i_i64[0] = stb_image_long_16d1b0;
                vector_15.m128i_i64[1] = stb_image_long_16d1b0;
                *(Vec128 *)vector_16.m256i_i8 = vector_15;
                vector_16.m256i_i64[2] = 0;
                vector_16.m256i_i64[3] = 0;
                vector_17.m128i_i64[0] = stb_image_long_16d390;
                vector_17.m128i_i64[1] = stb_image_long_16d390;
                vector_18.m128i_i64[0] = long_16d2e0;
                vector_18.m128i_i64[1] = long_16d2e0;
                vector_7.m128i_i64[0] = stb_image_long_16d038;
                vector_7.m128i_i64[1] = stb_image_long_16d038;
                vector_8 = (Vec256)stb_image_block_186720;
                vector_9 = (Vec256)stb_image_block_186700;
                vector_10 = v_pbroadcastb((Vec128)(uint8)stb_image_byte_1bce1a);
                vector_19 = v256_pbroadcastb(*(Vec128 *)&stb_image_byte_1bce1a);
                vector_11 = v_pcmpeqd(vector_11, vector_11);
                if ( value_189 == value_194 )
                  goto LABEL_36;
                value_120 = value_189;
                if ( (value_194 & 8) == 0 )
                {
                  *(uint64 *)&wide_1 = long_16d1a8;
                  *((uint64 *)&wide_1 + 1) = long_16d1a8;
                  vector_6.m128i_i64[0] = long_16d210;
                  vector_6.m128i_i64[1] = long_16d210;
                  vector_15.m128i_i64[0] = stb_image_long_16d1b0;
                  vector_15.m128i_i64[1] = stb_image_long_16d1b0;
                  *(Vec128 *)vector_16.m256i_i8 = vector_15;
                  vector_16.m256i_i64[2] = 0;
                  vector_16.m256i_i64[3] = 0;
                  vector_17.m128i_i64[0] = stb_image_long_16d390;
                  vector_17.m128i_i64[1] = stb_image_long_16d390;
                  vector_18.m128i_i64[0] = long_16d2e0;
                  vector_18.m128i_i64[1] = long_16d2e0;
                  vector_7.m128i_i64[0] = stb_image_long_16d038;
                  vector_7.m128i_i64[1] = stb_image_long_16d038;
                  vector_8 = (Vec256)stb_image_block_186720;
                  vector_9 = (Vec256)stb_image_block_186700;
                  vector_10 = v_pbroadcastb((Vec128)(uint8)stb_image_byte_1bce1a);
                  vector_19 = v256_pbroadcastb(*(Vec128 *)&stb_image_byte_1bce1a);
                  _RDI += 4 * value_189;
                  value_82 = value_185;
                  value_108 = value_189;
                  pointer_16 = &pointer_25[2 * value_189];
LABEL_203:
                  value_109 = value_82 - value_108;
                  _RSI = 0;
                  do
                  {
                    _CX = *(uint16 *)&pointer_16[2 * _RSI];
                    __asm { movbe   [rdi+rsi*4], cx }
                    *(uint16 *)(_RDI + 4 * _RSI++ + 2) = -1;
                  }
                  while ( value_109 != (uint32)_RSI );
                  goto LABEL_36;
                }
              }
              else
              {
                value_120 = 0;
              }
              vector_118 = (Vec128)stb_image_block_16b610;
              _RDI += 4 * value_179;
              vector_11 = v_pcmpeqd(vector_11, vector_11);
              pointer_16 = &pointer_25[2 * value_179];
              value_19 = value_14 + value_201;
              do
              {
                vector_119 = v_pshufb(*(Vec128 *)&pointer_25[2 * value_120], vector_118);
                *(Vec128 *)(value_19 + 4 * value_120 + 16) = v_punpckhwd(vector_119, vector_11);
                *(Vec128 *)(value_19 + 4 * value_120) = v_punpcklwd(vector_119, vector_11);
                value_120 += 8;
              }
              while ( value_179 != value_120 );
              *(uint64 *)&wide_1 = long_16d1a8;
              *((uint64 *)&wide_1 + 1) = long_16d1a8;
              vector_6.m128i_i64[0] = long_16d210;
              vector_6.m128i_i64[1] = long_16d210;
              vector_15.m128i_i64[0] = stb_image_long_16d1b0;
              vector_15.m128i_i64[1] = stb_image_long_16d1b0;
              *(Vec128 *)vector_16.m256i_i8 = vector_15;
              vector_16.m256i_i64[2] = 0;
              vector_16.m256i_i64[3] = 0;
              vector_17.m128i_i64[0] = stb_image_long_16d390;
              vector_17.m128i_i64[1] = stb_image_long_16d390;
              vector_18.m128i_i64[0] = long_16d2e0;
              vector_18.m128i_i64[1] = long_16d2e0;
              vector_7.m128i_i64[0] = stb_image_long_16d038;
              vector_7.m128i_i64[1] = stb_image_long_16d038;
              vector_8 = (Vec256)stb_image_block_186720;
              vector_9 = (Vec256)stb_image_block_186700;
              vector_10 = v_pbroadcastb((Vec128)(uint8)stb_image_byte_1bce1a);
              vector_19 = v256_pbroadcastb(*(Vec128 *)&stb_image_byte_1bce1a);
              value_82 = value_185;
              value_108 = value_179;
              if ( value_179 == value_194 )
                goto LABEL_36;
              goto LABEL_203;
            }
          }
          else if ( value_185 )
          {
            value_110 = 0;
            if ( value_185 >= 8 && (_RDI >= value_154 + value_213 || (uint64)pointer_25 >= value_78 + value_201 + value_159 + 8) )
            {
              vector_120 = (Vec128)stb_image_block_16bbc0;
              _RDI += 8 * value_179;
              value_121 = value_213 + malloc_3;
              value_122 = value_14 + value_201;
              value_123 = 0;
              vector_121 = vector_17;
              pointer_17 = &pointer_25[6 * value_179];
              do
              {
                *(uint128 *)vector_122.m256i_i8 = AT(uint128, value_121, 32);
                vector_122.m256i_i64[2] = 0;
                vector_122.m256i_i64[3] = 0;
                vector_123 = v256_pblendw(*(Vec256 *)value_121, vector_122, 36);
                vector_124 = v256_pblendw(*(Vec256 *)value_121, vector_122, 73);
                *(Vec128 *)vector_3.m256i_i8 = v_pshufb(*(Vec128 *)vector_124.m256i_i8, vector_121);
                vector_3.m256i_i64[2] = 0;
                vector_3.m256i_i64[3] = 0;
                vector_125 = v_pshufb(v_pblendw(*(Vec128 *)vector_122.m256i_i8, *(Vec128 *)value_121, 109), (Vec128)stb_image_block_16c000);
                vector_126 = (Vec128)(*(uint128 *)&PUT_DOWN(v_pshufb(*(Vec128 *)vector_124.m256i_i8, vector_7)) | *(uint128 *)&PUT_DOWN(v_pshufb(*(Vec128 *)&vector_124.m256i_u64[2], vector_18)));
                vector_127 = AT(Vec128, value_121, 16);
                *(uint128 *)vector_2.m256_f32 = *(uint128 *)vector_3.m256i_i8 | *(uint128 *)&PUT_DOWN(v_pshufb(*(Vec128 *)&vector_124.m256i_u64[2], vector_15));
                *(uint64 *)&vector_2.m256_f32[4] = 0;
                *(uint64 *)&vector_2.m256_f32[6] = 0;
                value_121 += 48LL;
                *(uint128 *)vector_122.m256i_i8 = *(uint128 *)&vector_125 | *(uint128 *)&PUT_DOWN(v_pshufb(vector_127, vector_120));
                *(uint128 *)&vector_122.m256i_u64[2] = block_16b0f0;
                *(uint128 *)vector_124.m256i_i8 = *(uint128 *)&PUT_DOWN(v_punpcklbw(
                                                         (Vec128)0,
                                                         (Vec128)(*(uint128 *)&PUT_DOWN(v_pshufb(*(Vec128 *)vector_123.m256i_i8, (Vec128)stb_image_block_16bfe0))
                                                                 | *(uint128 *)&PUT_DOWN(v_pshufb(*(Vec128 *)&vector_123.m256i_u64[2], (Vec128)stb_image_block_16b550)))))
                                         | *(uint128 *)&PUT_DOWN(v_pmovzxbw((Vec128)(*(uint128 *)&PUT_DOWN(v_pshufb(*(Vec128 *)vector_123.m256i_i8, vector_6))
                                                                          | *(uint128 *)&PUT_DOWN(v_pshufb(*(Vec128 *)&vector_123.m256i_u64[2], (Vec128)stb_image_block_16bff0)))));
                *(uint128 *)&vector_124.m256i_u64[2] = *(uint128 *)&PUT_DOWN(v_punpcklbw((Vec128)0, *(Vec128 *)vector_2.m256_f32)) | *(uint128 *)&PUT_DOWN(v_pmovzxbw(vector_126));
                *(Vec256 *)(value_122 + 8 * value_123 + 32) = v256_pblendd(v256_pshufb(v256_permq(vector_124, 221), vector_8), v256_pshufb(v256_permq(vector_122, 221), vector_9), 170);
                *(Vec256 *)(value_122 + 8 * value_123) = v256_pblendd(v256_pshufb(v256_permq(vector_124, 136), vector_8), v256_pshufb(v256_permq(vector_122, 136), vector_9), 170);
                value_123 += 8;
              }
              while ( value_179 != value_123 );
              vector_17 = vector_121;
              vector_10 = v_pbroadcastb((Vec128)(uint8)stb_image_byte_1bce1a);
              vector_19 = v256_pbroadcastb(*(Vec128 *)&stb_image_byte_1bce1a);
              *(uint64 *)&wide_1 = long_16d1a8;
              *((uint64 *)&wide_1 + 1) = long_16d1a8;
              value_110 = value_179;
              *(Vec128 *)vector_16.m256i_i8 = vector_15;
              vector_16.m256i_i64[2] = 0;
              vector_16.m256i_i64[3] = 0;
              vector_11 = v_pcmpeqd(vector_18, vector_18);
              if ( value_179 == value_194 )
                goto LABEL_36;
            }
            else
            {
              pointer_17 = (uint8 *)(value_213 + malloc_3);
            }
            value_111 = value_185 - value_110;
            _RSI = 0;
            do
            {
              _CX = *(uint16 *)pointer_17;
              __asm { movbe   [rdi+rsi*8], cx }
              _CX = *((uint16 *)pointer_17 + 1);
              __asm { movbe   [rdi+rsi*8+2], cx }
              _CX = *((uint16 *)pointer_17 + 2);
              pointer_17 += 6;
              __asm { movbe   [rdi+rsi*8+4], cx }
              *(uint16 *)(_RDI + 8 * _RSI++ + 6) = -1;
            }
            while ( value_111 != (uint32)_RSI );
          }
        }
LABEL_36:
        value_14 += value_195;
        ++value_211;
        value_18 = value_190;
        pointer_2 = &pointer_23[value_12];
        value_22 = value_182 + 1;
        pointer_4 = &pointer_22[value_143];
        pointer_5 = &pointer_24->m256i_u8[value_143];
        pointer_3 += value_143;
        if ( value_182 + 1 == value_142 )
          goto LABEL_278;
        break;
      case 5:
        memcpy_import();
        vector_19 = v256_pbroadcastb(*(Vec128 *)&stb_image_byte_1bce1a);
        vector_7.m128i_i64[0] = stb_image_long_16d038;
        vector_7.m128i_i64[1] = stb_image_long_16d038;
        vector_18.m128i_i64[0] = long_16d2e0;
        vector_18.m128i_i64[1] = long_16d2e0;
        vector_17.m128i_i64[0] = stb_image_long_16d390;
        vector_17.m128i_i64[1] = stb_image_long_16d390;
        vector_15.m128i_i64[0] = stb_image_long_16d1b0;
        vector_15.m128i_i64[1] = stb_image_long_16d1b0;
        *(Vec128 *)vector_16.m256i_i8 = vector_15;
        vector_16.m256i_i64[2] = 0;
        vector_16.m256i_i64[3] = 0;
        vector_10 = v_pbroadcastb((Vec128)(uint8)stb_image_byte_1bce1a);
        vector_6.m128i_i64[0] = long_16d210;
        vector_6.m128i_i64[1] = long_16d210;
        vector_9 = (Vec256)stb_image_block_186700;
        vector_8 = (Vec256)stb_image_block_186720;
        *(uint64 *)&wide_1 = long_16d1a8;
        *((uint64 *)&wide_1 + 1) = long_16d1a8;
        vector_11 = v_pcmpeqd(vector_11, vector_11);
        if ( (int)value_198 >= (int)value_205 )
          goto LABEL_144;
        value_39 = value_208;
        if ( value_212 )
          goto LABEL_143;
        if ( value_210 >= 0x80 )
        {
          wide_14 = *(uint128 *)ymmword_186700.m256_f32;
          wide_15 = *(uint128 *)&ymmword_186700.m256_f32[4];
          wide_16 = *(uint128 *)ymmword_186720.m256_f32;
          wide_17 = *(uint128 *)&ymmword_186720.m256_f32[4];
          *(Vec128 *)vector_3.m256i_i8 = vector_15;
          vector_3.m256i_i64[2] = 0;
          vector_3.m256i_i64[3] = 0;
          *(uint128 *)vector_2.m256_f32 = wide_1;
          *(uint64 *)&vector_2.m256_f32[4] = 0;
          *(uint64 *)&vector_2.m256_f32[6] = 0;
          value_74 = 0;
          value_75 = value_213 + value_200;
          value_76 = value_213 + value_200 + value_208;
          do
          {
            vector_57 = v256_psrlw(*(Vec256 *)(value_75 + value_74 - 96), 1);
            vector_58 = v256_psrlw(*(Vec256 *)(value_75 + value_74 - 64), 1);
            vector_59 = v256_psrlw(*(Vec256 *)(value_75 + value_74 - 32), 1);
            vector_60 = v256_psrlw(AT(Vec256, value_75, value_74), 1);
            *(uint64 *)&wide_18 = vector_57.m256i_i64[0] & vector_19.m256i_i64[0];
            *((uint64 *)&wide_18 + 1) = vector_57.m256i_i64[1] & vector_19.m256i_i64[1];
            *(uint64 *)&wide_19 = vector_57.m256i_i64[2] & vector_19.m256i_i64[2];
            *((uint64 *)&wide_19 + 1) = vector_57.m256i_i64[3] & vector_19.m256i_i64[3];
            *(uint128 *)vector_57.m256i_i8 = wide_18;
            *(uint128 *)&vector_57.m256i_u64[2] = wide_19;
            *(uint64 *)&wide_20 = vector_58.m256i_i64[0] & vector_19.m256i_i64[0];
            *((uint64 *)&wide_20 + 1) = vector_58.m256i_i64[1] & vector_19.m256i_i64[1];
            *(uint64 *)&wide_21 = vector_58.m256i_i64[2] & vector_19.m256i_i64[2];
            *((uint64 *)&wide_21 + 1) = vector_58.m256i_i64[3] & vector_19.m256i_i64[3];
            *(uint128 *)vector_58.m256i_i8 = wide_20;
            *(uint128 *)&vector_58.m256i_u64[2] = wide_21;
            *(uint64 *)&wide_22 = vector_59.m256i_i64[0] & vector_19.m256i_i64[0];
            *((uint64 *)&wide_22 + 1) = vector_59.m256i_i64[1] & vector_19.m256i_i64[1];
            *(uint64 *)&wide_23 = vector_59.m256i_i64[2] & vector_19.m256i_i64[2];
            *((uint64 *)&wide_23 + 1) = vector_59.m256i_i64[3] & vector_19.m256i_i64[3];
            *(uint128 *)vector_59.m256i_i8 = wide_22;
            *(uint128 *)&vector_59.m256i_u64[2] = wide_23;
            *(uint64 *)&wide_24 = vector_60.m256i_i64[0] & vector_19.m256i_i64[0];
            *((uint64 *)&wide_24 + 1) = vector_60.m256i_i64[1] & vector_19.m256i_i64[1];
            *(uint64 *)&wide_25 = vector_60.m256i_i64[2] & vector_19.m256i_i64[2];
            *((uint64 *)&wide_25 + 1) = vector_60.m256i_i64[3] & vector_19.m256i_i64[3];
            *(uint128 *)vector_60.m256i_i8 = wide_24;
            *(uint128 *)&vector_60.m256i_u64[2] = wide_25;
            vector_61 = v256_paddb(vector_58, *(Vec256 *)&pointer_22[value_74 - 64]);
            vector_62 = v256_paddb(vector_59, *(Vec256 *)&pointer_22[value_74 - 32]);
            vector_63 = v256_paddb(vector_60, *(Vec256 *)&pointer_22[value_74]);
            *(Vec256 *)(value_76 + value_74 - 96) = v256_paddb(vector_57, *(Vec256 *)&pointer_22[value_74 - 96]);
            *(Vec256 *)(value_76 + value_74 - 64) = vector_61;
            *(Vec256 *)(value_76 + value_74 - 32) = vector_62;
            AT(Vec256, value_76, value_74) = vector_63;
            value_74 += 128;
          }
          while ( value_196 != value_74 );
          *(uint128 *)vector_8.m256i_i8 = wide_16;
          *(uint128 *)&vector_8.m256i_u64[2] = wide_17;
          *(uint128 *)vector_9.m256i_i8 = wide_14;
          *(uint128 *)&vector_9.m256i_u64[2] = wide_15;
          *(Vec128 *)vector_16.m256i_i8 = vector_15;
          vector_16.m256i_i64[2] = 0;
          vector_16.m256i_i64[3] = 0;
          vector_11 = v_pcmpeqd(vector_17, vector_17);
          if ( value_210 == value_196 )
            goto LABEL_144;
          value_40 = value_196;
          value_39 = value_196 + value_208;
          if ( (value_210 & 0x70) == 0 )
            goto LABEL_143;
        }
        else
        {
          value_40 = 0;
        }
        *(Vec128 *)vector_2.m256_f32 = vector_18;
        *(uint64 *)&vector_2.m256_f32[4] = 0;
        *(uint64 *)&vector_2.m256_f32[6] = 0;
        value_77 = value_174 + value_40;
        pointer_11 = (Vec128 *)(malloc_3 + value_40 + value_213);
        pointer_12 = (Vec128 *)&pointer_24->m256i_i8[value_40];
        do
        {
          vector_64 = v_paddb((Vec128)(*(uint128 *)&vector_10 & *(uint128 *)&PUT_DOWN(v_psrlw(*pointer_11, 1))), *pointer_12++);
          *(Vec128 *)((char *)pointer_11++ + value_208) = vector_64;
          value_77 += 16LL;
        }
        while ( value_77 );
        value_39 = value_193;
        if ( value_210 != value_203 )
        {
          do
          {
LABEL_143:
            pointer_25[value_39] = pointer_2[value_39 + 1] + (*(uint8 *)(value_213 + value_191 + value_39) >> 1);
            ++value_39;
          }
          while ( value_12 != value_39 );
          goto LABEL_144;
        }
        goto LABEL_144;
      default:
        value_21 = value_25;
        value_19 = value_24;
        goto LABEL_144;
    }
  }
  *(&pointer_1bd4d0 + 536745409) = (uint8 *)((char *)&pointer_1bd4d0 + 4293959060LL);
  free();
  return 0;
}
// clang-format on

// Reads the GIF header and global color table.
int64 stbi__gif_header(int64 arg_1, int *pointer_1, uint32 *pointer_2, int arg_2) {
    uint64 value_1, value_16;
    int value_2, value_4, value_6, value_8, value_11, value_13, value_18, value_20, value_22, value_25, value_27;
    char value_3, value_5, value_7, value_9, value_10, value_12;
    int64 value_14, value_15, result, value_23, value_24, value_26;
    uint8 value_17, value_19, value_21;
    uint8 *pointer_3;
    uint8 *pointer_4;
    char *text_1;
    uint8 *pointer_5;
    char *text_2;
    uint8 *pointer_6;
    char *text_3;
    char *text_4;
    char *text_5;
    char *text_6;
    char *text_7;
    char *text_8;
    uint8 *pointer_7;
    uint8 *pointer_8;
    uint8 *pointer_9;
    uint8 *pointer_10;

    pointer_3 = *(uint8 **)(arg_1 + 192);
    value_1 = AT(uint64, arg_1, 200);
    if ((uint64)pointer_3 >= value_1) {
        if (!AT(uint32, arg_1, 48))
            goto LABEL_52;
        text_1 = (char *)(arg_1 + 56);
        value_2 = (*(int64(**)(uint64, int64, uint64))(arg_1 + 16))(AT(uint64, arg_1, 40), arg_1 + 56, AT(uint32, arg_1, 52));
        AT(uint32, arg_1, 184) += AT(uint32, arg_1, 192) - AT(uint32, arg_1, 208);
        if (value_2) {
            value_3 = *text_1;
            value_1 = (uint64)&text_1[value_2];
        } else {
            AT(uint32, arg_1, 48) = 0;
            value_1 = arg_1 + 57;
            AT(uint8, arg_1, 56) = 0;
            value_3 = 0;
        }
        pointer_4 = (uint8 *)(arg_1 + 57);
        AT(uint64, arg_1, 200) = value_1;
        AT(uint64, arg_1, 192) = arg_1 + 57;
        if (value_3 != 71)
            goto LABEL_52;
    } else {
        pointer_4 = pointer_3 + 1;
        AT(uint64, arg_1, 192) = pointer_3 + 1;
        if (*pointer_3 != 71)
            goto LABEL_52;
    }
    if ((uint64)pointer_4 >= value_1) {
        if (!AT(uint32, arg_1, 48))
            goto LABEL_52;
        text_2 = (char *)(arg_1 + 56);
        value_4 = (*(int64(**)(uint64, int64, uint64))(arg_1 + 16))(AT(uint64, arg_1, 40), arg_1 + 56, AT(uint32, arg_1, 52));
        AT(uint32, arg_1, 184) += AT(uint32, arg_1, 192) - AT(uint32, arg_1, 208);
        if (value_4) {
            value_5 = *text_2;
            value_1 = (uint64)&text_2[value_4];
        } else {
            AT(uint32, arg_1, 48) = 0;
            value_1 = arg_1 + 57;
            AT(uint8, arg_1, 56) = 0;
            value_5 = 0;
        }
        pointer_5 = (uint8 *)(arg_1 + 57);
        AT(uint64, arg_1, 200) = value_1;
        AT(uint64, arg_1, 192) = arg_1 + 57;
        if (value_5 != 73)
            goto LABEL_52;
    } else {
        pointer_5 = pointer_4 + 1;
        AT(uint64, arg_1, 192) = pointer_4 + 1;
        if (*pointer_4 != 73)
            goto LABEL_52;
    }
    if ((uint64)pointer_5 >= value_1) {
        if (!AT(uint32, arg_1, 48))
            goto LABEL_52;
        text_3 = (char *)(arg_1 + 56);
        value_6 = (*(int64(**)(uint64, int64, uint64))(arg_1 + 16))(AT(uint64, arg_1, 40), arg_1 + 56, AT(uint32, arg_1, 52));
        AT(uint32, arg_1, 184) += AT(uint32, arg_1, 192) - AT(uint32, arg_1, 208);
        if (value_6) {
            value_7 = *text_3;
            value_1 = (uint64)&text_3[value_6];
        } else {
            AT(uint32, arg_1, 48) = 0;
            value_1 = arg_1 + 57;
            AT(uint8, arg_1, 56) = 0;
            value_7 = 0;
        }
        pointer_6 = (uint8 *)(arg_1 + 57);
        AT(uint64, arg_1, 200) = value_1;
        AT(uint64, arg_1, 192) = arg_1 + 57;
        if (value_7 != 70)
            goto LABEL_52;
    } else {
        pointer_6 = pointer_5 + 1;
        AT(uint64, arg_1, 192) = pointer_5 + 1;
        if (*pointer_5 != 70)
            goto LABEL_52;
    }
    if ((uint64)pointer_6 >= value_1) {
        if (!AT(uint32, arg_1, 48))
            goto LABEL_52;
        text_5 = (char *)(arg_1 + 56);
        value_8 = (*(int64(**)(uint64, int64, uint64))(arg_1 + 16))(AT(uint64, arg_1, 40), arg_1 + 56, AT(uint32, arg_1, 52));
        AT(uint32, arg_1, 184) += AT(uint32, arg_1, 192) - AT(uint32, arg_1, 208);
        if (value_8) {
            value_9 = *text_5;
            value_1 = (uint64)&text_5[value_8];
        } else {
            AT(uint32, arg_1, 48) = 0;
            value_1 = arg_1 + 57;
            AT(uint8, arg_1, 56) = 0;
            value_9 = 0;
        }
        text_4 = (char *)(arg_1 + 57);
        AT(uint64, arg_1, 200) = value_1;
        AT(uint64, arg_1, 192) = arg_1 + 57;
        if (value_9 != 56)
            goto LABEL_52;
    } else {
        text_4 = pointer_6 + 1;
        AT(uint64, arg_1, 192) = pointer_6 + 1;
        if (*pointer_6 != 56)
            goto LABEL_52;
    }
    if ((uint64)text_4 >= value_1) {
        if (!AT(uint32, arg_1, 48))
            goto LABEL_52;
        text_7 = (char *)(arg_1 + 56);
        value_11 = (*(int64(**)(uint64, int64, uint64))(arg_1 + 16))(AT(uint64, arg_1, 40), arg_1 + 56, AT(uint32, arg_1, 52));
        AT(uint32, arg_1, 184) += AT(uint32, arg_1, 192) - AT(uint32, arg_1, 208);
        if (value_11) {
            value_10 = *text_7;
            value_1 = (uint64)&text_7[value_11];
        } else {
            AT(uint32, arg_1, 48) = 0;
            value_1 = arg_1 + 57;
            AT(uint8, arg_1, 56) = 0;
            value_10 = 0;
        }
        text_6 = (char *)(arg_1 + 57);
        AT(uint64, arg_1, 200) = value_1;
        AT(uint64, arg_1, 192) = arg_1 + 57;
    } else {
        text_6 = text_4 + 1;
        AT(uint64, arg_1, 192) = text_4 + 1;
        value_10 = *text_4;
    }
    if (value_10 != 55 && value_10 != 57)
        goto LABEL_52;
    if ((uint64)text_6 < value_1) {
        AT(uint64, arg_1, 192) = text_6 + 1;
        value_12 = *text_6;
        goto LABEL_49;
    }
    if (!AT(uint32, arg_1, 48)) {
    LABEL_52:
        *(&pointer_1bd4d0 + 536745409) = (uint8 *)((char *)&pointer_1bd4d0 + 4293960500LL);
        return 0;
    }
    text_8 = (char *)(arg_1 + 56);
    value_13 = (*(int64(**)(uint64, int64, uint64))(arg_1 + 16))(AT(uint64, arg_1, 40), arg_1 + 56, AT(uint32, arg_1, 52));
    AT(uint32, arg_1, 184) += AT(uint32, arg_1, 192) - AT(uint32, arg_1, 208);
    if (value_13) {
        value_14 = value_13;
        value_12 = *text_8;
        value_15 = (int64)&text_8[value_14];
    } else {
        AT(uint32, arg_1, 48) = 0;
        value_15 = arg_1 + 57;
        AT(uint8, arg_1, 56) = 0;
        value_12 = 0;
    }
    AT(uint64, arg_1, 200) = value_15;
    AT(uint64, arg_1, 192) = arg_1 + 57;
LABEL_49:
    if (value_12 != 97)
        goto LABEL_52;
    *(&pointer_1bd4d0 + 536745409) = (uint8 *)((char *)&pointer_1bd4d0 + 4293959764LL);
    *pointer_1 = stbi__get16le(arg_1);
    pointer_1[1] = stbi__get16le(arg_1);
    pointer_7 = *(uint8 **)(arg_1 + 192);
    value_16 = AT(uint64, arg_1, 200);
    if ((uint64)pointer_7 >= value_16) {
        if (AT(uint32, arg_1, 48)) {
            pointer_8 = (uint8 *)(arg_1 + 56);
            value_18 = (*(int64(**)(uint64, int64, uint64))(arg_1 + 16))(AT(uint64, arg_1, 40), arg_1 + 56, AT(uint32, arg_1, 52));
            AT(uint32, arg_1, 184) += AT(uint32, arg_1, 192) - AT(uint32, arg_1, 208);
            if (value_18) {
                value_17 = *pointer_8;
                value_16 = (uint64)&pointer_8[value_18];
            } else {
                AT(uint32, arg_1, 48) = 0;
                value_16 = arg_1 + 57;
                AT(uint8, arg_1, 56) = 0;
                value_17 = 0;
            }
            pointer_7 = (uint8 *)(arg_1 + 57);
            AT(uint64, arg_1, 200) = value_16;
            AT(uint64, arg_1, 192) = arg_1 + 57;
        } else {
            value_17 = 0;
        }
    } else {
        AT(uint64, arg_1, 192) = pointer_7 + 1;
        value_17 = *pointer_7++;
    }
    pointer_1[4] = value_17;
    if ((uint64)pointer_7 >= value_16) {
        if (AT(uint32, arg_1, 48)) {
            pointer_9 = (uint8 *)(arg_1 + 56);
            value_20 = (*(int64(**)(uint64, int64, uint64))(arg_1 + 16))(AT(uint64, arg_1, 40), arg_1 + 56, AT(uint32, arg_1, 52));
            AT(uint32, arg_1, 184) += AT(uint32, arg_1, 192) - AT(uint32, arg_1, 208);
            if (value_20) {
                value_19 = *pointer_9;
                value_16 = (uint64)&pointer_9[value_20];
            } else {
                AT(uint32, arg_1, 48) = 0;
                value_16 = arg_1 + 57;
                AT(uint8, arg_1, 56) = 0;
                value_19 = 0;
            }
            pointer_7 = (uint8 *)(arg_1 + 57);
            AT(uint64, arg_1, 200) = value_16;
            AT(uint64, arg_1, 192) = arg_1 + 57;
        } else {
            value_19 = 0;
        }
    } else {
        AT(uint64, arg_1, 192) = pointer_7 + 1;
        value_19 = *pointer_7++;
    }
    pointer_1[5] = value_19;
    if ((uint64)pointer_7 >= value_16) {
        if (AT(uint32, arg_1, 48)) {
            pointer_10 = (uint8 *)(arg_1 + 56);
            value_22 = (*(int64(**)(uint64, int64, uint64))(arg_1 + 16))(AT(uint64, arg_1, 40), arg_1 + 56, AT(uint32, arg_1, 52));
            AT(uint32, arg_1, 184) += AT(uint32, arg_1, 192) - AT(uint32, arg_1, 208);
            if (value_22) {
                value_23 = value_22;
                value_21 = *pointer_10;
                value_24 = (int64)&pointer_10[value_23];
            } else {
                AT(uint32, arg_1, 48) = 0;
                value_24 = arg_1 + 57;
                AT(uint8, arg_1, 56) = 0;
                value_21 = 0;
            }
            AT(uint64, arg_1, 200) = value_24;
            AT(uint64, arg_1, 192) = arg_1 + 57;
        } else {
            value_21 = 0;
        }
    } else {
        AT(uint64, arg_1, 192) = pointer_7 + 1;
        value_21 = *pointer_7;
    }
    pointer_1[6] = value_21;
    pointer_1[7] = -1;
    if (*pointer_1 > 4096 || (value_25 = pointer_1[1], value_25 >= 4097)) {
        value_26 = 4293959806LL;
    LABEL_80:
        *(&pointer_1bd4d0 + 536745409) = (uint8 *)((char *)&pointer_1bd4d0 + value_26);
        return 0;
    }
    if (!*pointer_1 || !value_25) {
        value_26 = 4293960508LL;
        goto LABEL_80;
    }
    if (pointer_2)
        *pointer_2 = 4;
    result = 1;
    if (!arg_2) {
        value_27 = pointer_1[4];
        if ((value_27 & 0x80u) != 0) {
            stbi__gif_parse_colortable(arg_1, (int64)(pointer_1 + 3096), 2 << (value_27 & 7));
            return 1;
        } else {
            pointer_1[5] = -1;
        }
    }
    return result;
}

// Reads a little-endian 16-bit value from the stream.
int64 stbi__get16le(int64 arg_1) {
    uint64 value_1, value_4;
    uint8 value_2, value_7;
    int value_3, value_5;
    int64 value_6, value_8;
    uint8 *pointer_1;
    uint8 *pointer_2;
    uint8 *pointer_3;

    pointer_1 = *(uint8 **)(arg_1 + 192);
    value_1 = AT(uint64, arg_1, 200);
    if ((uint64)pointer_1 >= value_1) {
        if (AT(uint32, arg_1, 48)) {
            pointer_2 = (uint8 *)(arg_1 + 56);
            value_3 = (*(int64(**)(uint64, int64, uint64))(arg_1 + 16))(AT(uint64, arg_1, 40), arg_1 + 56, AT(uint32, arg_1, 52));
            AT(uint32, arg_1, 184) += AT(uint32, arg_1, 192) - AT(uint32, arg_1, 208);
            if (value_3) {
                value_2 = *pointer_2;
                value_4 = (uint64)&pointer_2[value_3];
            } else {
                AT(uint32, arg_1, 48) = 0;
                value_4 = arg_1 + 57;
                AT(uint8, arg_1, 56) = 0;
                value_2 = 0;
            }
            pointer_1 = (uint8 *)(arg_1 + 57);
            AT(uint64, arg_1, 200) = value_4;
            AT(uint64, arg_1, 192) = arg_1 + 57;
            if (arg_1 + 57 < value_4)
                goto LABEL_14;
        } else {
            value_2 = 0;
            if ((uint64)pointer_1 < value_1) {
            LABEL_14:
                AT(uint64, arg_1, 192) = pointer_1 + 1;
                value_7 = *pointer_1;
                return value_2 | (value_7 << 8);
            }
        }
    } else {
        AT(uint64, arg_1, 192) = pointer_1 + 1;
        value_2 = *pointer_1++;
        if ((uint64)pointer_1 < value_1)
            goto LABEL_14;
    }
    if (AT(uint32, arg_1, 48)) {
        pointer_3 = (uint8 *)(arg_1 + 56);
        value_5 = (*(int64(**)(uint64, int64, uint64))(arg_1 + 16))(AT(uint64, arg_1, 40), arg_1 + 56, AT(uint32, arg_1, 52));
        AT(uint32, arg_1, 184) += AT(uint32, arg_1, 192) - AT(uint32, arg_1, 208);
        if (value_5) {
            value_6 = value_5;
            value_7 = *pointer_3;
            value_8 = (int64)&pointer_3[value_6];
        } else {
            AT(uint32, arg_1, 48) = 0;
            value_8 = arg_1 + 57;
            AT(uint8, arg_1, 56) = 0;
            value_7 = 0;
        }
        AT(uint64, arg_1, 200) = value_8;
        AT(uint64, arg_1, 192) = arg_1 + 57;
    } else {
        value_7 = 0;
    }
    return value_2 | (value_7 << 8);
}

// Reads a GIF color table into the palette.
void stbi__gif_parse_colortable(int64 arg_1, int64 arg_2, uint32 arg_3) {
    int64 value_1, value_2, value_6, value_7, value_10, value_11, value_13, value_14, value_15;
    char value_3, value_4, value_8;
    int value_5, value_9, value_12;
    char *text_1;
    char *text_2;
    char *text_3;
    char *text_4;

    if ((int)arg_3 > 0) {
        text_1 = (char *)(arg_1 + 56);
        value_1 = arg_1 + 57;
        value_2 = 0;
        value_15 = 3LL * arg_3;
        do {
            text_2 = *(char **)(arg_1 + 192);
            if ((uint64)text_2 >= AT(uint64, arg_1, 200)) {
                if (AT(uint32, arg_1, 48)) {
                    value_5 = (*(int64(**)(uint64, char *, uint64))(arg_1 + 16))(AT(uint64, arg_1, 40), text_1, AT(uint32, arg_1, 52));
                    AT(uint32, arg_1, 184) += AT(uint32, arg_1, 192) - AT(uint32, arg_1, 208);
                    if (value_5) {
                        value_6 = value_5;
                        value_4 = *text_1;
                        value_7 = (int64)&text_1[value_6];
                    } else {
                        AT(uint32, arg_1, 48) = 0;
                        AT(uint8, arg_1, 56) = 0;
                        value_4 = 0;
                        value_7 = arg_1 + 57;
                    }
                    AT(uint64, arg_1, 200) = value_7;
                    AT(uint64, arg_1, 192) = value_1;
                } else {
                    value_4 = 0;
                }
            } else {
                AT(uint64, arg_1, 192) = text_2 + 1;
                value_4 = *text_2;
            }
            AT(uint8, arg_2, value_2) = value_4;
            text_3 = *(char **)(arg_1 + 192);
            if ((uint64)text_3 >= AT(uint64, arg_1, 200)) {
                if (AT(uint32, arg_1, 48)) {
                    value_9 = (*(int64(**)(uint64, char *, uint64))(arg_1 + 16))(AT(uint64, arg_1, 40), text_1, AT(uint32, arg_1, 52));
                    AT(uint32, arg_1, 184) += AT(uint32, arg_1, 192) - AT(uint32, arg_1, 208);
                    if (value_9) {
                        value_10 = value_9;
                        value_8 = *text_1;
                        value_11 = (int64)&text_1[value_10];
                    } else {
                        AT(uint32, arg_1, 48) = 0;
                        AT(uint8, arg_1, 56) = 0;
                        value_8 = 0;
                        value_11 = arg_1 + 57;
                    }
                    AT(uint64, arg_1, 200) = value_11;
                    AT(uint64, arg_1, 192) = value_1;
                } else {
                    value_8 = 0;
                }
            } else {
                AT(uint64, arg_1, 192) = text_3 + 1;
                value_8 = *text_3;
            }
            *(uint8 *)(arg_2 + value_2 + 1) = value_8;
            text_4 = *(char **)(arg_1 + 192);
            if ((uint64)text_4 < AT(uint64, arg_1, 200)) {
                AT(uint64, arg_1, 192) = text_4 + 1;
                value_3 = *text_4;
            } else if (AT(uint32, arg_1, 48)) {
                value_12 = (*(int64(**)(uint64, char *, uint64))(arg_1 + 16))(AT(uint64, arg_1, 40), text_1, AT(uint32, arg_1, 52));
                AT(uint32, arg_1, 184) += AT(uint32, arg_1, 192) - AT(uint32, arg_1, 208);
                if (value_12) {
                    value_13 = value_12;
                    value_3 = *text_1;
                    value_14 = (int64)&text_1[value_13];
                } else {
                    AT(uint32, arg_1, 48) = 0;
                    AT(uint8, arg_1, 56) = 0;
                    value_3 = 0;
                    value_14 = arg_1 + 57;
                }
                AT(uint64, arg_1, 200) = value_14;
                AT(uint64, arg_1, 192) = value_1;
            } else {
                value_3 = 0;
            }
            *(uint8 *)(arg_2 + value_2 + 2) = value_3;
            value_2 += 3;
        } while (value_15 != value_2);
    }
}

// Reads the BMP file and info headers.
int64 stbi__bmp_parse_header(int64 arg_1, int *pointer_1) {
    uint64 value_1;
    int value_2, value_4, stbi_get16le, stbi_get16le_2, stbi_get16le_3, stbi_get16le_4, stbi_get16le_5, stbi_get16le_6, value_10, value_11,
        value_12, stbi_get32le, value_13;
    char value_3, value_6;
    int64 value_5, value_7, result, value_9;
    int value_8;
    uint32 stbi_get16le_7;
    uint8 *pointer_2;
    uint8 *pointer_3;
    char *text_1;
    char *text_2;
    int *pointer_4;

    pointer_2 = *(uint8 **)(arg_1 + 192);
    value_1 = AT(uint64, arg_1, 200);
    if ((uint64)pointer_2 >= value_1) {
        if (!AT(uint32, arg_1, 48))
            goto LABEL_27;
        text_1 = (char *)(arg_1 + 56);
        value_2 = (*(int64(**)(uint64, int64, uint64))(arg_1 + 16))(AT(uint64, arg_1, 40), arg_1 + 56, AT(uint32, arg_1, 52));
        AT(uint32, arg_1, 184) += AT(uint32, arg_1, 192) - AT(uint32, arg_1, 208);
        if (value_2) {
            value_3 = *text_1;
            value_1 = (uint64)&text_1[value_2];
        } else {
            AT(uint32, arg_1, 48) = 0;
            value_1 = arg_1 + 57;
            AT(uint8, arg_1, 56) = 0;
            value_3 = 0;
        }
        pointer_3 = (uint8 *)(arg_1 + 57);
        AT(uint64, arg_1, 200) = value_1;
        AT(uint64, arg_1, 192) = arg_1 + 57;
        if (value_3 != 66)
            goto LABEL_27;
    } else {
        pointer_3 = pointer_2 + 1;
        AT(uint64, arg_1, 192) = pointer_2 + 1;
        if (*pointer_2 != 66)
            goto LABEL_27;
    }
    if ((uint64)pointer_3 >= value_1) {
        if (!AT(uint32, arg_1, 48))
            goto LABEL_27;
        text_2 = (char *)(arg_1 + 56);
        value_4 = (*(int64(**)(uint64, int64, uint64))(arg_1 + 16))(AT(uint64, arg_1, 40), arg_1 + 56, AT(uint32, arg_1, 52));
        AT(uint32, arg_1, 184) += AT(uint32, arg_1, 192) - AT(uint32, arg_1, 208);
        if (value_4) {
            value_5 = value_4;
            value_6 = *text_2;
            value_7 = (int64)&text_2[value_5];
        } else {
            AT(uint32, arg_1, 48) = 0;
            value_7 = arg_1 + 57;
            AT(uint8, arg_1, 56) = 0;
            value_6 = 0;
        }
        AT(uint64, arg_1, 200) = value_7;
        AT(uint64, arg_1, 192) = arg_1 + 57;
        if (value_6 != 77)
            goto LABEL_27;
    } else {
        AT(uint64, arg_1, 192) = pointer_3 + 1;
        if (*pointer_3 != 77) {
        LABEL_27:
            value_9 = 4293960022LL;
            goto LABEL_28;
        }
    }
    stbi__get16le(arg_1);
    stbi__get16le(arg_1);
    stbi__get16le(arg_1);
    stbi__get16le(arg_1);
    stbi_get16le = stbi__get16le(arg_1);
    pointer_1[1] = stbi_get16le | ((uint32)stbi__get16le(arg_1) << 16);
    stbi_get16le_2 = stbi__get16le(arg_1);
    value_8 = stbi_get16le_2 | ((uint32)stbi__get16le(arg_1) << 16);
    pointer_1[2] = value_8;
    AT(uint128, pointer_1, 3) = 0u;
    pointer_1[8] = 14;
    if (pointer_1[1] < 0)
        goto LABEL_53;
    if (value_8 > 55) {
        if (value_8 == 56 || value_8 == 108 || value_8 == 124)
            goto LABEL_22;
    LABEL_32:
        value_9 = 4293960520LL;
        goto LABEL_28;
    }
    if (value_8 == 12) {
        *(uint32 *)arg_1 = stbi__get16le(arg_1);
        stbi_get16le_5 = stbi__get16le(arg_1);
        goto LABEL_23;
    }
    if (value_8 != 40)
        goto LABEL_32;
LABEL_22:
    stbi_get16le_3 = stbi__get16le(arg_1);
    *(uint32 *)arg_1 = stbi_get16le_3 | ((uint32)stbi__get16le(arg_1) << 16);
    stbi_get16le_4 = stbi__get16le(arg_1);
    stbi_get16le_5 = stbi_get16le_4 | ((uint32)stbi__get16le(arg_1) << 16);
LABEL_23:
    AT(uint32, arg_1, 4) = stbi_get16le_5;
    if ((uint32)stbi__get16le(arg_1) != 1)
        goto LABEL_53;
    *pointer_1 = stbi__get16le(arg_1);
    result = 1;
    if (value_8 == 12)
        return result;
    stbi_get16le_6 = stbi__get16le(arg_1);
    stbi_get16le_7 = (uint32)stbi__get16le(arg_1) << 16;
    if (stbi_get16le_7 + stbi_get16le_6 - 1 <= 1) {
        value_9 = 4293960532LL;
    LABEL_28:
        *(&pointer_1bd4d0 + 536745409) = (uint8 *)((char *)&pointer_1bd4d0 + value_9);
        return 0;
    }
    value_10 = stbi_get16le_6 | stbi_get16le_7;
    if (value_10 >= 4) {
        value_9 = 4293961408LL;
        goto LABEL_28;
    }
    if (value_10 == 3 && *pointer_1 != 16 && *pointer_1 != 32)
        goto LABEL_53;
    value_11 = value_10;
    stbi__get32le(arg_1);
    stbi__get32le(arg_1);
    stbi__get32le(arg_1);
    stbi__get32le(arg_1);
    stbi__get32le(arg_1);
    if (value_8 == 40) {
        value_12 = *pointer_1;
        result = 1;
        if (*pointer_1 != 32 && value_12 != 16)
            return result;
        if (!value_11) {
            if (value_12 == 32) {
                AT(uint128, pointer_1, 3) = stb_image_block_16bf30;
                pointer_1[7] = 0;
            } else {
                pointer_4 = pointer_1 + 3;
                if (value_12 == 16)
                    *(uint128 *)pointer_4 = stb_image_block_16bf40;
                else
                    *(uint128 *)pointer_4 = 0u;
            }
            return result;
        }
        if (value_11 == 3) {
            pointer_1[3] = stbi__get32le(arg_1);
            pointer_1[4] = stbi__get32le(arg_1);
            stbi_get32le = stbi__get32le(arg_1);
            result = 1;
            pointer_1[5] = stbi_get32le;
            pointer_1[8] += 12;
            value_13 = pointer_1[4];
            if (pointer_1[3] != value_13 || value_13 != stbi_get32le)
                return result;
        }
    LABEL_53:
        value_9 = 4293960291LL;
        goto LABEL_28;
    }
    pointer_1[3] = stbi__get32le(arg_1);
    pointer_1[4] = stbi__get32le(arg_1);
    pointer_1[5] = stbi__get32le(arg_1);
    pointer_1[6] = stbi__get32le(arg_1);
    if (value_11 != 3)
        stbi__bmp_set_mask_defaults(pointer_1, value_11);
    if ((uint32)value_8 >= 0x6C) {
        stbi__get32le(arg_1);
        stbi__get16le(arg_1);
        stbi__get16le(arg_1);
        stbi__get16le(arg_1);
        stbi__get16le(arg_1);
        stbi__get16le(arg_1);
        stbi__get16le(arg_1);
        stbi__get16le(arg_1);
        stbi__get16le(arg_1);
        stbi__get16le(arg_1);
        stbi__get16le(arg_1);
        stbi__get16le(arg_1);
        stbi__get16le(arg_1);
        stbi__get16le(arg_1);
        stbi__get16le(arg_1);
        stbi__get16le(arg_1);
        stbi__get16le(arg_1);
        stbi__get16le(arg_1);
        stbi__get16le(arg_1);
        stbi__get16le(arg_1);
        stbi__get16le(arg_1);
        stbi__get16le(arg_1);
        stbi__get16le(arg_1);
        stbi__get16le(arg_1);
        stbi__get16le(arg_1);
    }
    result = 1;
    if (value_8 != 56 && value_8 != 108) {
        stbi__get32le(arg_1);
        stbi__get32le(arg_1);
        stbi__get32le(arg_1);
        stbi__get32le(arg_1);
        return 1;
    }
    return result;
}

// Reads a little-endian 32-bit value from the stream.
int64 stbi__get32le(int64 arg_1) {
    int stbi_get16le;

    stbi_get16le = stbi__get16le(arg_1);
    return stbi_get16le | ((uint32)stbi__get16le(arg_1) << 16);
}

// Sets the default color masks for a BMP bit depth.
void stbi__bmp_set_mask_defaults(int *pointer_1, int arg_1) {
    int value_1;
    int *pointer_2;

    if (!arg_1) {
        value_1 = *pointer_1;
        if (*pointer_1 == 32) {
            AT(uint128, pointer_1, 3) = stb_image_block_16bf30;
            pointer_1[7] = 0;
        } else {
            pointer_2 = pointer_1 + 3;
            if (value_1 == 16)
                *(uint128 *)pointer_2 = stb_image_block_16bf40;
            else
                *(uint128 *)pointer_2 = 0u;
        }
    }
}

// Detects the picture format and decodes it, with the decoders inlined. Careful: this C does not know where the
// original gets xmm5 from; the ELF uses the exact code.
uint64 stbi__load_main(int *pointer_1, int *pointer_2, uint32 *pointer_3, uint32 *pointer_4, int64 arg_1, vec_f4 vector_1_in,
                       vec_f4 vector_2_in, vec_f4 vector_3_in, vec_f4 vector_4_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2 = {.f4 = vector_2_in};
    Vec128 vector_3 = {.f4 = vector_3_in};
    Vec128 vector_4 = {.f4 = vector_4_in};
    int16 value_1; // fps OVERLAPPED
    Vec128 vector_5;
    Vec256 vector_6;
    int64 *pointer_5;
    int64 value_2;
    int64 *pointer_6;
    int64 *pointer_7;
    uint8 *pointer_8;
    char value_3;
    int value_4;
    int *pointer_9;
    int64 malloc_2;
    int value_5;
    char *text_1;
    uint32 value_6;
    int64 *pointer_10;
    uint64 malloc_3;
    int64 *malloc_4;
    uint32 value_7;
    int value_8;
    int value_9;
    Vec128 vector_7;
    Vec128 vector_8;
    Vec256 vector_9;
    Vec256 vector_10;
    Vec256 vector_11;
    Vec256 vector_12;
    Vec128 vector_13;
    Vec128 vector_14;
    Vec256 vector_15;
    int128 wide_1;
    int128 wide_2;
    Vec128 vector_16;
    Vec128 vector_17;
    Vec256 vector_18;
    int value_10;
    int64 value_11;
    uint64 value_12;
    uint64 value_13;
    uint32 value_14;
    int64 value_15;
    uint32 value_16;
    int64 *pointer_11;
    int64 *pointer_12;
    int64 *pointer_13;
    int value_17;
    char value_18;
    uint64 value_19;
    uint128 *pointer_14;
    char *text_2;
    uint8 *pointer_15;
    uint8 *pointer_16;
    int value_20;
    int value_21;
    int value_22;
    uint64 value_23;
    Vec128 *pointer_17;
    Vec128 vector_19;
    Vec128 vector_20;
    Vec128 vector_21;
    Vec128 vector_22;
    Vec128 vector_23;
    Vec128 vector_24;
    Vec128 vector_25;
    Vec128 vector_26;
    Vec128 vector_27;
    Vec128 vector_28;
    Vec128 vector_29;
    Vec128 vector_30;
    Vec128 vector_31;
    Vec128 vector_32;
    Vec128 vector_33;
    Vec128 vector_34;
    Vec128 vector_35;
    uint64 value_24;
    Vec128 vector_36;
    Vec128 vector_37;
    Vec128 vector_38;
    Vec128 vector_39;
    Vec128 vector_40;
    int64 value_25;
    int64 value_26;
    Vec256 vector_41;
    Vec256 vector_42;
    Vec256 vector_43;
    Vec256 vector_44;
    Vec256 vector_45;
    Vec256 vector_46;
    Vec256 vector_47;
    Vec256 vector_48;
    Vec256 vector_49;
    Vec256 vector_50;
    Vec256 vector_51;
    Vec256 vector_52;
    Vec256 vector_53;
    Vec256 vector_54;
    Vec256 vector_55;
    Vec256 vector_56;
    Vec256 vector_57;
    Vec256 vector_58;
    Vec256 vector_59;
    Vec256 vector_60;
    Vec256 vector_61;
    Vec256 vector_62;
    char value_27;
    uint64 value_28;
    Vec256 vector_63;
    Vec256 vector_64;
    Vec256 vector_65;
    Vec256 vector_66;
    Vec256 vector_67;
    Vec256 vector_68;
    Vec256 vector_69;
    Vec256 vector_70;
    Vec256 vector_71;
    Vec256 vector_72;
    Vec256 vector_73;
    Vec256 vector_74;
    Vec256 vector_75;
    Vec256 vector_76;
    int64 value_29;
    int64 value_30;
    int64 value_31;
    int64 value_32;
    int64 value_33;
    Vec256 vector_77;
    Vec256 vector_78;
    Vec256 vector_79;
    Vec256 vector_80;
    Vec256 vector_81;
    Vec256 vector_82;
    Vec256 vector_83;
    Vec256 vector_84;
    Vec256 vector_85;
    Vec256 vector_86;
    Vec256 vector_87;
    Vec256 vector_88;
    int128 wide_3;
    int128 wide_4;
    Vec256 vector_89;
    Vec256 vector_90;
    Vec256 vector_91;
    Vec256 vector_92;
    Vec256 vector_93;
    Vec256 vector_94;
    Vec256 vector_95;
    Vec256 vector_96;
    Vec256 vector_97;
    Vec256 vector_98;
    Vec256 vector_99;
    Vec256 vector_100;
    Vec256 vector_101;
    Vec256 vector_102;
    Vec256 vector_103;
    Vec256 vector_104;
    Vec256 vector_105;
    Vec256 vector_106;
    Vec256 vector_107;
    Vec256 vector_108;
    Vec256 vector_109;
    Vec256 vector_110;
    Vec256 vector_111;
    Vec256 vector_112;
    Vec256 vector_113;
    Vec256 vector_114;
    Vec256 vector_115;
    bool value_34;
    Vec128 vector_116;
    Vec128 vector_117;
    Vec128 vector_118;
    Vec128 vector_119;
    Vec128 vector_120;
    int64 value_35;
    int value_36;
    int64 value_37;
    char value_38;
    int64 *pointer_18;
    int64 *pointer_19;
    int64 *pointer_20;
    int64 value_39;
    uint32 value_40;
    uint64 malloc_5;
    Vec128 vector_121;
    uint64 malloc_6;
    uint32 value_41;
    int value_42;
    int value_43;
    Vec256 vector_122;
    Vec256 vector_123;
    Vec128 vector_124;
    Vec256 vector_125;
    Vec256 vector_126;
    Vec128 vector_127;
    Vec128 vector_128;
    uint32 value_44;
    uint32 value_45;
    int64 value_46;
    int64 value_47;
    char *text_3;
    Vec128 vector_129;
    Vec128 *pointer_21;
    uint64 value_48;
    int value_49;
    int value_50;
    int value_51;
    int value_52;
    int64 value_53;
    Vec128 vector_130;
    Vec128 vector_131;
    Vec128 vector_132;
    int64 value_54;
    Vec128 vector_133;
    Vec128 vector_134;
    Vec128 vector_135;
    Vec128 vector_136;
    Vec128 vector_137;
    Vec128 vector_138;
    Vec128 vector_139;
    Vec128 vector_140;
    Vec128 vector_141;
    Vec128 vector_142;
    Vec128 vector_143;
    Vec256 vector_144;
    Vec256 vector_145;
    Vec256 vector_146;
    int64 value_55;
    int64 value_56;
    uint64 value_57;
    Vec256 vector_147;
    Vec256 vector_148;
    Vec256 vector_149;
    Vec256 vector_150;
    Vec256 vector_151;
    Vec256 vector_152;
    Vec256 vector_153;
    Vec256 vector_154;
    int stbi_get16le;
    uint64 value_58;
    int64 value_59;
    int64 value_60;
    int64 *pointer_22;
    int64 *pointer_23;
    int value_61;
    int64 value_62;
    char value_63;
    int64 *pointer_24;
    int value_64;
    int64 value_65;
    char value_66;
    int64 *pointer_25;
    int value_67;
    int64 value_68;
    char value_69;
    float amount_1;
    int value_70;
    float amount_2;
    float amount_3;
    float amount_4;
    int64 value_71;
    int64 *pointer_26;
    char value_72;
    int value_73;
    int64 value_74;
    int64 *pointer_27;
    char value_75;
    int value_76;
    int64 value_77;
    char value_78;
    int value_79;
    int value_80;
    int value_81;
    uint32 value_82;
    int64 value_83;
    char value_84;
    int value_85;
    int64 calloc_2;
    int64 i;
    char stbi_get_marker;
    int128 wide_5;
    char stbi_get_marker_2;
    int64 *calloc_3;
    int64 value_86;
    int stbi_jpeg_info_raw;
    int64 *calloc_4;
    uint8 stbi_get_marker_3;
    int stbi_process_marker;
    int64 *pointer_28;
    int stbi_get16be;
    uint32 stbi_get16be_2;
    int64 value_87;
    uint8 *pointer_29;
    uint8 value_88;
    uint8 *pointer_30;
    int value_89;
    int64 value_90;
    uint8 *pointer_31;
    int64 value_91;
    int64 value_92;
    uint8 *pointer_32;
    uint64 value_93;
    uint8 value_94;
    uint8 value_95;
    int value_96;
    int64 value_97;
    int value_98;
    int64 value_99;
    int64 value_100;
    int64 value_101;
    uint32 *pointer_33;
    int64 value_102;
    int64 value_103;
    uint32 value_104;
    uint8 *pointer_34;
    uint64 value_105;
    uint8 value_106;
    int value_107;
    int64 value_108;
    uint8 value_109;
    int value_110;
    int64 value_111;
    uint8 value_112;
    int value_113;
    int64 value_114;
    int64 value_115;
    uint32 value_116;
    int value_117;
    int value_118;
    int value_119;
    int value_120;
    int value_121;
    int64 value_122;
    int value_123;
    int value_124;
    int64 value_125;
    int value_126;
    int *pointer_35;
    int value_127;
    int value_128;
    int n;
    int value_129;
    int64 ii;
    int64 value_130;
    int value_131;
    int64 value_132;
    int value_133;
    int value_134;
    int jj;
    int block_prog_dc;
    bool value_135;
    char value_136;
    int value_137;
    int value_138;
    int64 value_139;
    int value_140;
    int64 value_141;
    int64 value_142;
    int value_143;
    int64 value_144;
    uint8 *pointer_36;
    int64 value_145;
    int64 value_146;
    int value_147;
    int value_148;
    int value_149;
    int16 value_150;
    int block_prog_dc_2;
    int value_151;
    int64 value_152;
    uint32 value_153;
    int64 value_154;
    int value_155;
    int value_156;
    int value_157;
    int64 value_158;
    int64 value_159;
    int value_160;
    uint32 value_161;
    int value_162;
    uint32 value_163;
    int value_164;
    int value_165;
    int value_166;
    int value_167;
    int value_168;
    int value_169;
    bool value_170;
    int value_171;
    int value_172;
    int64 value_173;
    uint8 *pointer_37;
    int16 value_174;
    int64 value_175;
    int value_176;
    int value_177;
    int64 value_178;
    int value_179;
    int64 value_180;
    int value_181;
    int value_182;
    uint32 value_183;
    int64 value_184;
    uint32 value_185;
    int value_186;
    int value_187;
    int value_188;
    uint64 value_189;
    int value_190;
    int64 value_191;
    int value_192;
    int value_193;
    int64 value_194;
    int64 value_195;
    char value_196;
    uint32 value_197;
    int value_198;
    uint8 value_199;
    int value_200;
    int64 value_201;
    int value_202;
    int value_203;
    int value_204;
    int value_205;
    int value_206;
    int64 value_207;
    int value_208;
    int value_209;
    int64 *pointer_38;
    int value_210;
    int value_211;
    int value_212;
    int value_213;
    int value_214;
    int value_215;
    int64 k;
    int64 value_216;
    int64 value_217;
    int value_218;
    int value_219;
    int m;
    int value_220;
    int64 *pointer_39;
    int64 value_221;
    int value_222;
    int64 *calloc_5;
    int value_223;
    int64 value_224;
    char *text_4;
    char value_225;
    char *text_5;
    int value_226;
    int64 value_227;
    char *text_6;
    int value_228;
    int64 value_229;
    char *text_7;
    int value_230;
    int64 value_231;
    int64 value_232;
    int value_233;
    void *pointer_40;
    int64 value_234;
    int64 value_235;
    int64 value_236;
    int value_237;
    int64 value_238;
    int value_239;
    int value_240;
    Vec256 vector_155;
    Vec256 vector_156;
    Vec256 vector_157;
    Vec256 vector_158;
    Vec256 vector_159;
    int64 value_241;
    int64 value_242;
    uint128 *pointer_41;
    uint64 value_243;
    int64 j;
    uint32 *pointer_42;
    char *text_8;
    float amount_5;
    uint8 *pointer_43;
    int *calloc_6;
    int *calloc_7;
    int value_244;
    uint32 value_245;
    int64 value_246;
    int64 value_247;
    uint64 value_248;
    int64 value_249;
    int64 *pointer_44;
    char value_250;
    int value_251;
    int64 calloc_8;
    uint8 *pointer_45;
    int64 *pointer_46;
    int64 *pointer_47;
    int64 *pointer_48;
    uint8 value_252;
    uint8 *pointer_49;
    int value_253;
    uint8 value_254;
    uint8 *pointer_50;
    int value_255;
    int64 *pointer_51;
    uint8 value_256;
    uint8 *pointer_52;
    int value_257;
    uint8 value_258;
    int value_259;
    int64 value_260;
    int64 *pointer_53;
    int64 *pointer_54;
    uint8 value_261;
    int value_262;
    uint8 value_263;
    int64 *pointer_55;
    uint8 *pointer_56;
    int value_264;
    int *calloc_9;
    int stbi_get16le_2;
    int stbi_get16le_3;
    int stbi_get16le_4;
    int value_265;
    int value_266;
    int64 value_267;
    char *text_9;
    int64 value_268;
    int64 value_269;
    int64 *pointer_57;
    int64 *pointer_58;
    int64 kk;
    char value_270;
    int value_271;
    char value_272;
    int value_273;
    char value_274;
    int value_275;
    int value_276;
    int64 value_277;
    uint32 value_278;
    double amount_6;
    uint64 value_279;
    char *text_10;
    uint64 value_280;
    int64 value_281;
    int64 (*current_resample_row_1)(int64, int64);
    uint64 malloc_7;
    int64 *pointer_59;
    uint32 value_282;
    int value_283;
    int64 value_284;
    uint64 *pointer_60;
    uint32 value_285;
    int value_286;
    uint32 *pointer_61;
    int value_287;
    int64 *pointer_62;
    char *text_11;
    int64 value_288;
    int *pointer_63;
    int64 *pointer_64;
    int value_289;
    int value_290;
    int64 value_291;
    int64 value_292;
    int value_293;
    uint64 malloc_8;
    int64 value_294;
    uint64 value_295;
    int value_296;
    int value_297;
    int value_298;
    int64 value_299;
    int128 wide_6;
    uint64 value_300;
    uint64 value_301;
    int value_302;
    int128 wide_7;
    uint64 value_303;
    uint64 value_304;
    uint64 value_305;
    uint64 value_306;
    int64 value_307;
    uint64 value_308;
    uint64 value_309;
    int value_310;
    int value_311;
    int value_312;
    int value_313;
    int value_314;
    int value_315;
    uint32 value_316;
    uint32 value_317;
    uint32 stbi_bitcount;
    int64 *pointer_65;
    uint64 value_318;
    int64 value_319;
    int64 *pointer_66;
    int64 value_320;
    uint32 value_321;
    uint32 stbi_bitcount_2;
    uint32 value_322;
    uint32 stbi_bitcount_3;
    uint32 value_323;
    int stbi_bitcount_4;
    uint32 value_324;
    int value_325;
    uint8 *pointer_67;
    int value_326;
    uint64 value_327;
    float amount_7;
    int64 value_328;
    int value_329;
    int value_330;
    uint64 value_331;
    int64 value_332;
    uint8 **pointer_68;
    int64 value_333;
    uint32 value_334;
    int value_335;
    uint32 value_336;
    int value_337;
    uint32 value_338;
    int64 value_339;
    int value_340;
    char value_341;
    uint32 value_342;
    uint32 value_343;
    int value_344;
    int stbi_get16le_5;
    uint64 value_345;
    int64 *pointer_69;
    int64 *pointer_70;
    int64 value_346;
    int64 *pointer_71;
    uint64 value_347;
    char value_348;
    uint8 value_349;
    char value_350;
    uint8 *pointer_72;
    int value_351;
    char value_352;
    uint8 *pointer_73;
    int value_353;
    char value_354;
    uint8 *pointer_74;
    int value_355;
    uint8 *pointer_75;
    int value_356;
    float amount_8;
    int64 value_357;
    int64 value_358;
    int64 value_359;
    uint8 *pointer_76;
    int value_360;
    int value_361;
    int value_362;
    int value_363;
    int64 *pointer_77;
    char *text_12;
    int64 *pointer_78;
    int64 value_364;
    int value_365;
    int64 *pointer_79;
    uint8 value_366;
    uint32 value_367;
    char value_368;
    char value_369;
    char value_370;
    uint8 value_371;
    int value_372;
    uint8 *pointer_80;
    int value_373;
    int64 value_374;
    char value_375;
    char value_376;
    int value_377;
    uint8 *pointer_81;
    int value_378;
    int64 value_379;
    int value_380;
    int64 value_381;
    uint8 *pointer_82;
    int value_382;
    int value_383;
    uint32 value_384;
    int64 *pointer_83;
    int64 *pointer_84;
    uint32 value_385;
    uint8 *pointer_85;
    int value_386;
    int value_387;
    int value_388;
    int64 value_389;
    uint64 value_390;
    int64 value_391;
    char value_392;
    uint8 *pointer_86;
    int value_393;
    int value_394;
    int64 value_395;
    int64 value_396;
    int value_397;
    int64 malloc_9;
    uint64 value_398;
    int value_399;
    uint32 *pointer_87;
    int value_400;
    int value_401;
    int value_402;
    uint8 *pointer_88;
    uint8 value_403;
    int value_404;
    int64 value_405;
    int64 *pointer_89;
    int64 value_406;
    int64 *pointer_90;
    int64 *pointer_91;
    int64 value_407;
    int64 value_408;
    int value_409;
    int64 *pointer_92;
    int64 value_410;
    int64 value_411;
    int64 value_412;
    char value_413;
    int value_414;
    int64 value_415;
    int64 value_416;
    uint8 *pointer_93;
    uint8 value_417;
    int value_418;
    int64 value_419;
    int64 *pointer_94;
    int64 *pointer_95;
    uint64 malloc_10;
    char *text_13;
    char *text_14;
    int64 value_420;
    int64 value_421;
    int64 value_422;
    int value_423;
    int value_424;
    int value_425;
    int value_426;
    uint64 value_427;
    int value_428;
    int64 *pointer_96;
    int64 *pointer_97;
    int value_429;
    uint8 value_430;
    int value_431;
    uint8 value_432;
    int value_433;
    int value_434;
    int value_435;
    uint32 value_436;
    uint32 value_437;
    int64 value_438;
    uint32 malloc_11;
    char value_439;
    int value_440;
    int64 value_441;
    int64 value_442;
    int64 value_443;
    int value_444;
    int64 value_445;
    int value_446;
    int64 value_447;
    int64 value_448;
    int64 value_449;
    int64 value_450;
    int64 value_451;
    uint32 *pointer_98;
    int value_452;
    int value_453;
    int value_454;
    int value_455;
    int64 value_456;
    int64 value_457;
    int64 value_458;
    Vec128 vector_160;
    int64 value_459;
    int64 value_460;
    int64 *pointer_99;
    int64 value_461;
    uint64 value_462;
    int64 value_463;
    char *text_15;
    int64 *pointer_100;
    int value_464;
    int64 value_465;
    int64 value_466;
    int64 value_467;
    char value_468;
    uint64 buffer_1[3];
    uint64 value_469;
    uint32 buffer_2[2];
    uint32 buffer_3[1013];
    char value_470;
    int64 value_471;
    uint64 value_472;
    int64 value_473;
    int64 value_474;
    uint32 *pointer_101;
    int *pointer_102;
    Vec256 vector_161;
    int value_475;
    int64 value_476;
    int value_477;
    uint64 value_478;
    uint8 **pointer_103;
    int value_479;
    int64 value_480;
    int64 value_481;
    int64 value_482;
    int value_483;
    uint32 *pointer_104;
    int64 value_484;
    uint64 value_485;
    int value_486;
    int64 value_487;
    uint64 value_488;
    char *text_16;
    float amount_9;
    int64 value_489;
    int64 value_490;
    int64 value_491;
    int64 value_492;
    int64 value_493;
    uint64 value_494;
    uint64 value_495;
    int64 value_496;
    int64 value_497;
    int64 value_498;
    uint64 malloc_12;
    uint64 value_499;
    int64 value_500;
    int64 *calloc_10;

    // Never set in the original either: leftovers of the registers.
    memset_zero(vector_5);
    memset_zero(vector_6);
    memset_zero(vector_121);
    *(uint64 *)arg_1 = 8;
    AT(uint32, arg_1, 8) = 0;
    pointer_104 = pointer_4;
    pointer_101 = pointer_3;
    pointer_102 = pointer_2;
    pointer_5 = (int64 *)(pointer_1 + 14);
    value_2 = 8;
    calloc_10 = (int64 *)((char *)pointer_1 + 57);
    pointer_6 = (int64 *)*((uint64 *)pointer_1 + 24);
    pointer_7 = (int64 *)*((uint64 *)pointer_1 + 25);
    pointer_8 = &pointer_1bd4d0 - 41058;
    do {
        if (pointer_6 >= pointer_7) {
            if (pointer_1[12]) {
                value_4 = (*((int64(**)(uint64, int64 *, uint64, double, double, double, double))pointer_1 + 2))(
                    *((uint64 *)pointer_1 + 5), pointer_5, (uint32)pointer_1[13], *(double *)vector_1.m128i_i64,
                    *(double *)vector_2.m128i_i64, *(double *)vector_3.m128i_i64, *(double *)vector_4.m128i_i64);
                pointer_1[46] += pointer_1[48] - pointer_1[52];
                if (value_4) {
                    value_3 = *(uint8 *)pointer_5;
                    pointer_6 = calloc_10;
                    pointer_7 = (int64 *)((char *)pointer_5 + value_4);
                } else {
                    pointer_6 = calloc_10;
                    pointer_1[12] = 0;
                    *((uint8 *)pointer_1 + 56) = 0;
                    value_3 = 0;
                    pointer_7 = pointer_6;
                }
                *((uint64 *)pointer_1 + 25) = pointer_7;
                *((uint64 *)pointer_1 + 24) = pointer_6;
            } else {
                value_3 = 0;
            }
        } else {
            *((uint64 *)pointer_1 + 24) = (char *)pointer_6 + 1;
            value_3 = *(uint8 *)pointer_6;
            pointer_6 = (int64 *)((char *)pointer_6 + 1);
        }
        if (value_3 != *pointer_8) {
            *(&pointer_1bd4d0 + 536745409) = &pointer_1bd4d0 + 536744910;
            pointer_11 = (int64 *)*((uint64 *)pointer_1 + 26);
            pointer_12 = (int64 *)*((uint64 *)pointer_1 + 27);
            *((uint64 *)pointer_1 + 24) = pointer_11;
            *((uint64 *)pointer_1 + 25) = pointer_12;
            if (pointer_11 >= pointer_12) {
                if (!pointer_1[12])
                    goto LABEL_152;
                value_17 = (*((int64(**)(uint64, int64 *, uint64, double, double, double, double))pointer_1 + 2))(
                    *((uint64 *)pointer_1 + 5), pointer_5, (uint32)pointer_1[13], *(double *)vector_1.m128i_i64,
                    *(double *)vector_2.m128i_i64, *(double *)vector_3.m128i_i64, *(double *)vector_4.m128i_i64);
                pointer_11 = (int64 *)*((uint64 *)pointer_1 + 26);
                pointer_1[46] += pointer_1[48] - (uint32)pointer_11;
                if (value_17) {
                    value_18 = *(uint8 *)pointer_5;
                    pointer_13 = calloc_10;
                    pointer_12 = (int64 *)((char *)pointer_5 + value_17);
                } else {
                    pointer_13 = calloc_10;
                    pointer_1[12] = 0;
                    *((uint8 *)pointer_1 + 56) = 0;
                    value_18 = 0;
                    pointer_12 = pointer_13;
                }
                *((uint64 *)pointer_1 + 25) = pointer_12;
                *((uint64 *)pointer_1 + 24) = pointer_13;
                if (value_18 != 66)
                    goto LABEL_152;
            } else {
                pointer_13 = (int64 *)((char *)pointer_11 + 1);
                *((uint64 *)pointer_1 + 24) = (char *)pointer_11 + 1;
                if (*(uint8 *)pointer_11 != 66)
                    goto LABEL_152;
            }
            if (pointer_13 >= pointer_12) {
                if (!pointer_1[12])
                    goto LABEL_152;
                value_36 = (*((int64(**)(uint64, int64 *, uint64, double, double, double, double))pointer_1 + 2))(
                    *((uint64 *)pointer_1 + 5), pointer_5, (uint32)pointer_1[13], *(double *)vector_1.m128i_i64,
                    *(double *)vector_2.m128i_i64, *(double *)vector_3.m128i_i64, *(double *)vector_4.m128i_i64);
                pointer_11 = (int64 *)*((uint64 *)pointer_1 + 26);
                pointer_1[46] += pointer_1[48] - (uint32)pointer_11;
                if (value_36) {
                    value_37 = value_36;
                    value_38 = *(uint8 *)pointer_5;
                    pointer_18 = calloc_10;
                    pointer_19 = (int64 *)((char *)pointer_5 + value_37);
                } else {
                    pointer_18 = calloc_10;
                    pointer_1[12] = 0;
                    *((uint8 *)pointer_1 + 56) = 0;
                    value_38 = 0;
                    pointer_19 = pointer_18;
                }
                *((uint64 *)pointer_1 + 25) = pointer_19;
                *((uint64 *)pointer_1 + 24) = pointer_18;
                if (value_38 != 77)
                    goto LABEL_152;
            } else {
                *((uint64 *)pointer_1 + 24) = (char *)pointer_13 + 1;
                if (*(uint8 *)pointer_13 != 77) {
                LABEL_152:
                    *((uint64 *)pointer_1 + 24) = pointer_11;
                    pointer_22 = (int64 *)*((uint64 *)pointer_1 + 27);
                    *((uint64 *)pointer_1 + 25) = pointer_22;
                    goto LABEL_153;
                }
            }
            value_500 = (int64)pointer_5;
            stbi__get16le(pointer_1);
            stbi__get16le(pointer_1);
            stbi__get16le(pointer_1);
            stbi__get16le(pointer_1);
            stbi__get16le(pointer_1);
            stbi__get16le(pointer_1);
            stbi_get16le = stbi__get16le(pointer_1);
            value_58 = stbi_get16le | ((uint32)stbi__get16le(pointer_1) << 16);
            if ((uint32)value_58 <= 0x38 && (value_59 = 0x100010000001000LL, _bittest64(&value_59, value_58)) || (uint32)value_58 == 108) {
                vector_1 = *((Vec128 *)pointer_1 + 13);
                *((Vec128 *)pointer_1 + 12) = vector_1;
            } else {
                pointer_11 = (int64 *)*((uint64 *)pointer_1 + 26);
                pointer_22 = (int64 *)*((uint64 *)pointer_1 + 27);
                pointer_5 = (int64 *)value_500;
                *((uint64 *)pointer_1 + 24) = pointer_11;
                *((uint64 *)pointer_1 + 25) = pointer_22;
                if ((uint32)value_58 != 124) {
                LABEL_153:
                    if (pointer_11 >= pointer_22) {
                        if (!pointer_1[12])
                            goto LABEL_226;
                        value_61 = (*((int64(**)(uint64, int64 *, uint64, double, double, double, double))pointer_1 + 2))(
                            *((uint64 *)pointer_1 + 5), pointer_5, (uint32)pointer_1[13], *(double *)vector_1.m128i_i64,
                            *(double *)vector_2.m128i_i64, *(double *)vector_3.m128i_i64, *(double *)vector_4.m128i_i64);
                        pointer_11 = (int64 *)*((uint64 *)pointer_1 + 26);
                        pointer_1[46] += pointer_1[48] - (uint32)pointer_11;
                        if (value_61) {
                            value_62 = value_61;
                            value_63 = *(uint8 *)pointer_5;
                            pointer_23 = calloc_10;
                            pointer_22 = (int64 *)((char *)pointer_5 + value_62);
                        } else {
                            pointer_23 = calloc_10;
                            pointer_1[12] = 0;
                            *((uint8 *)pointer_1 + 56) = 0;
                            value_63 = 0;
                            pointer_22 = pointer_23;
                        }
                        *((uint64 *)pointer_1 + 25) = pointer_22;
                        *((uint64 *)pointer_1 + 24) = pointer_23;
                        if (value_63 != 71)
                            goto LABEL_226;
                    } else {
                        pointer_23 = (int64 *)((char *)pointer_11 + 1);
                        *((uint64 *)pointer_1 + 24) = (char *)pointer_11 + 1;
                        if (*(uint8 *)pointer_11 != 71)
                            goto LABEL_226;
                    }
                    if (pointer_23 >= pointer_22) {
                        if (!pointer_1[12])
                            goto LABEL_226;
                        value_64 = (*((int64(**)(uint64, int64 *, uint64, double, double, double, double))pointer_1 + 2))(
                            *((uint64 *)pointer_1 + 5), pointer_5, (uint32)pointer_1[13], *(double *)vector_1.m128i_i64,
                            *(double *)vector_2.m128i_i64, *(double *)vector_3.m128i_i64, *(double *)vector_4.m128i_i64);
                        pointer_11 = (int64 *)*((uint64 *)pointer_1 + 26);
                        pointer_1[46] += pointer_1[48] - (uint32)pointer_11;
                        if (value_64) {
                            value_65 = value_64;
                            value_66 = *(uint8 *)pointer_5;
                            pointer_24 = calloc_10;
                            pointer_22 = (int64 *)((char *)pointer_5 + value_65);
                        } else {
                            pointer_24 = calloc_10;
                            pointer_1[12] = 0;
                            *((uint8 *)pointer_1 + 56) = 0;
                            value_66 = 0;
                            pointer_22 = pointer_24;
                        }
                        *((uint64 *)pointer_1 + 25) = pointer_22;
                        *((uint64 *)pointer_1 + 24) = pointer_24;
                        if (value_66 != 73)
                            goto LABEL_226;
                    } else {
                        pointer_24 = (int64 *)((char *)pointer_23 + 1);
                        *((uint64 *)pointer_1 + 24) = (char *)pointer_23 + 1;
                        if (*(uint8 *)pointer_23 != 73)
                            goto LABEL_226;
                    }
                    if (pointer_24 >= pointer_22) {
                        if (!pointer_1[12])
                            goto LABEL_226;
                        value_67 = (*((int64(**)(uint64, int64 *, uint64, double, double, double, double))pointer_1 + 2))(
                            *((uint64 *)pointer_1 + 5), pointer_5, (uint32)pointer_1[13], *(double *)vector_1.m128i_i64,
                            *(double *)vector_2.m128i_i64, *(double *)vector_3.m128i_i64, *(double *)vector_4.m128i_i64);
                        pointer_11 = (int64 *)*((uint64 *)pointer_1 + 26);
                        pointer_1[46] += pointer_1[48] - (uint32)pointer_11;
                        if (value_67) {
                            value_68 = value_67;
                            value_69 = *(uint8 *)pointer_5;
                            pointer_25 = calloc_10;
                            pointer_22 = (int64 *)((char *)pointer_5 + value_68);
                        } else {
                            pointer_25 = calloc_10;
                            pointer_1[12] = 0;
                            *((uint8 *)pointer_1 + 56) = 0;
                            value_69 = 0;
                            pointer_22 = pointer_25;
                        }
                        *((uint64 *)pointer_1 + 25) = pointer_22;
                        *((uint64 *)pointer_1 + 24) = pointer_25;
                        if (value_69 != 70)
                            goto LABEL_226;
                    } else {
                        pointer_25 = (int64 *)((char *)pointer_24 + 1);
                        *((uint64 *)pointer_1 + 24) = (char *)pointer_24 + 1;
                        if (*(uint8 *)pointer_24 != 70)
                            goto LABEL_226;
                    }
                    if (pointer_25 >= pointer_22) {
                        if (!pointer_1[12])
                            goto LABEL_226;
                        value_73 = (*((int64(**)(uint64, int64 *, uint64, double, double, double, double))pointer_1 + 2))(
                            *((uint64 *)pointer_1 + 5), pointer_5, (uint32)pointer_1[13], *(double *)vector_1.m128i_i64,
                            *(double *)vector_2.m128i_i64, *(double *)vector_3.m128i_i64, *(double *)vector_4.m128i_i64);
                        pointer_11 = (int64 *)*((uint64 *)pointer_1 + 26);
                        pointer_1[46] += pointer_1[48] - (uint32)pointer_11;
                        if (value_73) {
                            value_74 = value_73;
                            value_72 = *(uint8 *)pointer_5;
                            pointer_26 = calloc_10;
                            pointer_22 = (int64 *)((char *)pointer_5 + value_74);
                        } else {
                            pointer_26 = calloc_10;
                            pointer_1[12] = 0;
                            *((uint8 *)pointer_1 + 56) = 0;
                            value_72 = 0;
                            pointer_22 = pointer_26;
                        }
                        *((uint64 *)pointer_1 + 25) = pointer_22;
                        *((uint64 *)pointer_1 + 24) = pointer_26;
                    } else {
                        pointer_26 = (int64 *)((char *)pointer_25 + 1);
                        *((uint64 *)pointer_1 + 24) = (char *)pointer_25 + 1;
                        value_72 = *(uint8 *)pointer_25;
                    }
                    if (value_72 == 56) {
                        if (pointer_26 >= pointer_22) {
                            if (!pointer_1[12])
                                goto LABEL_226;
                            value_76 = (*((int64(**)(uint64, int64 *, uint64, double, double, double, double))pointer_1 + 2))(
                                *((uint64 *)pointer_1 + 5), pointer_5, (uint32)pointer_1[13], *(double *)vector_1.m128i_i64,
                                *(double *)vector_2.m128i_i64, *(double *)vector_3.m128i_i64, *(double *)vector_4.m128i_i64);
                            pointer_11 = (int64 *)*((uint64 *)pointer_1 + 26);
                            pointer_1[46] += pointer_1[48] - (uint32)pointer_11;
                            if (value_76) {
                                value_77 = value_76;
                                value_75 = *(uint8 *)pointer_5;
                                pointer_27 = calloc_10;
                                pointer_22 = (int64 *)((char *)pointer_5 + value_77);
                            } else {
                                pointer_27 = calloc_10;
                                pointer_1[12] = 0;
                                *((uint8 *)pointer_1 + 56) = 0;
                                value_75 = 0;
                                pointer_22 = pointer_27;
                            }
                            *((uint64 *)pointer_1 + 25) = pointer_22;
                            *((uint64 *)pointer_1 + 24) = pointer_27;
                        } else {
                            pointer_27 = (int64 *)((char *)pointer_26 + 1);
                            *((uint64 *)pointer_1 + 24) = (char *)pointer_26 + 1;
                            value_75 = *(uint8 *)pointer_26;
                        }
                        if (value_75 != 57 && value_75 != 55)
                            goto LABEL_226;
                        if (pointer_27 < pointer_22) {
                            *((uint64 *)pointer_1 + 24) = (char *)pointer_27 + 1;
                            value_84 = *(uint8 *)pointer_27;
                        LABEL_570:
                            *((uint64 *)pointer_1 + 24) = pointer_11;
                            *((uint64 *)pointer_1 + 25) = *((uint64 *)pointer_1 + 27);
                            if (value_84 != 97) {
                            LABEL_227:
                                calloc_2 = calloc(1u, 0x4888u);
                                if (calloc_2) {
                                    i = calloc_2;
                                    *(uint64 *)calloc_2 = pointer_1;
                                    AT(uint64, calloc_2, 18544) = stbi__idct_simd;
                                    AT(uint64, calloc_2, 18552) = stbi__YCbCr_to_RGB_simd;
                                    AT(uint64, calloc_2, 18560) = inside_137d10;
                                    AT(uint32, calloc_2, 18508) = -1;
                                    AT(uint8, calloc_2, 18472) = -1;
                                    stbi_get_marker = stbi__get_marker((uint8 *)calloc_2);
                                    wide_5 = *((uint128 *)pointer_1 + 13);
                                    stbi_get_marker_2 = stbi_get_marker;
                                    *((uint128 *)pointer_1 + 12) = wide_5;
                                    free();
                                    if (stbi_get_marker_2 == -40) {
                                        calloc_3 = (int64 *)calloc(1u, 0x4888u);
                                        if (calloc_3) {
                                            *calloc_3 = (int64)pointer_1;
                                            calloc_10 = calloc_3;
                                            calloc_3[2318] = (int64)stbi__idct_simd;
                                            calloc_3[2319] = (int64)stbi__YCbCr_to_RGB_simd;
                                            calloc_3[2320] = (int64)inside_137d10;
                                            pointer_1[2] = 0;
                                            value_86 = 0;
                                            stbi_jpeg_info_raw = stbi__jpeg_info_raw(calloc_3, 0);
                                            calloc_4 = calloc_10;
                                            if (!stbi_jpeg_info_raw)
                                                goto LABEL_587;
                                            stbi_get_marker_3 = stbi__get_marker(calloc_10);
                                            calloc_4 = calloc_10;
                                            value_495 = (uint64)&pointer_1bd4d0 + 4293960415u;
                                            value_489 = (int64)&pointer_1bd4d0 + 4293959308LL;
                                            value_498 = (int64)&pointer_1bd4d0 + 4293960212LL;
                                            value_485 = (uint64)&pointer_1bd4d0 + 4293961431u;
                                            value_490 = (int64)(&pointer_1bd4d0 + 536744969);
                                            value_499 = (uint64)(calloc_10 + 841);
                                            malloc_12 = (uint64)(calloc_10 + 1);
                                            value_497 = (int64)(&pointer_1bd4d0 + 536745332);
                                            value_493 = (int64)&pointer_1bd4d0 + 4293961043LL;
                                            value_484 = (int64)(calloc_10 + 1047);
                                            value_478 = (uint64)(&pointer_1bd4d0 + 536745342);
                                            value_494 = (uint64)(&pointer_1bd4d0 + 536745182);
                                            text_16 = (char *)&pointer_1bd4d0 + 4293961083LL;
                                            value_492 = (int64)(&pointer_1bd4d0 + 536745025);
                                            value_500 = (int64)(calloc_10 + 2260);
                                            while (1) {
                                                if (stbi_get_marker_3 != 0xDA) {
                                                    if (stbi_get_marker_3 == 220) {
                                                        pointer_28 = calloc_4;
                                                        i = (uint32)stbi__get16be(*calloc_4);
                                                        stbi_get16be = stbi__get16be(*pointer_28);
                                                        if ((uint32)i != 4) {
                                                            pointer_40 = (void *)value_492;
                                                            calloc_4 = pointer_28;
                                                            goto LABEL_586;
                                                        }
                                                        calloc_4 = pointer_28;
                                                        if (stbi_get16be != *(uint32 *)(*pointer_28 + 4)) {
                                                            pointer_40 = text_16;
                                                            goto LABEL_586;
                                                        }
                                                        goto LABEL_239;
                                                    }
                                                    if (stbi_get_marker_3 != 217) {
                                                        stbi_process_marker = stbi__process_marker(calloc_4, stbi_get_marker_3);
                                                        calloc_4 = calloc_10;
                                                        if (!stbi_process_marker)
                                                            goto LABEL_587;
                                                        goto LABEL_239;
                                                    }
                                                    if (*((uint32 *)calloc_4 + 4620)) {
                                                        value_234 = *calloc_4;
                                                        if (*(int *)(*calloc_4 + 8) > 0) {
                                                            value_235 = 0;
                                                            value_496 = value_86;
                                                            value_500 = (int64)(calloc_4 + 1697);
                                                            do {
                                                                value_236 = 12 * value_235;
                                                                LOW32(malloc_12) = (LOW32(calloc_4[12 * value_235 + 2264]) + 7) >> 3;
                                                                if ((int)malloc_12 > 0) {
                                                                    value_237 = HIGH32(calloc_4[value_236 + 2263]);
                                                                    value_238 = (int64)&calloc_4[value_236 + 2270];
                                                                    value_239 = 0;
                                                                    value_499 = value_235;
                                                                    value_240 = (value_237 + 7) >> 3;
                                                                    do {
                                                                        if (value_240 > 0) {
                                                                            for (i = 0; i != value_240; ++i) {
                                                                                value_241 = (int64) * (int *)(value_238 - 68) << 7;
                                                                                value_242 = ((int)i + value_239 * AT(uint32, value_238, 8))
                                                                                            << 6;
                                                                                pointer_41 =
                                                                                    (uint128 *)((char *)calloc_4 + value_241 + 13448);
                                                                                value_243 = *(uint64 *)value_238 + 2 * value_242;
                                                                                if (value_243 >= value_500 + value_241 ||
                                                                                    (uint64)pointer_41 >=
                                                                                        *(uint64 *)value_238 + 2 * value_242 + 128) {
                                                                                    vector_155 = AT(Vec256, value_243, 32);
                                                                                    vector_2 = *(Vec128 *)vector_155.m256i_i8;
                                                                                    vector_156 = AT(Vec256, value_243, 64);
                                                                                    vector_3 = *(Vec128 *)vector_156.m256i_i8;
                                                                                    vector_157 = AT(Vec256, value_243, 96);
                                                                                    vector_4 = *(Vec128 *)vector_157.m256i_i8;
                                                                                    *(uint128 *)vector_158.m256i_i8 = *pointer_41;
                                                                                    *(uint128 *)&vector_158.m256i_u64[2] =
                                                                                        *(uint128 *)((char *)calloc_4 + value_241 + 13464);
                                                                                    *(Vec256 *)value_243 =
                                                                                        v256_pmullw(*(Vec256 *)value_243, vector_158);
                                                                                    AT(Vec256, value_243, 32) = v256_pmullw(
                                                                                        vector_155,
                                                                                        *(Vec256 *)((char *)calloc_4 + value_241 + 13480));
                                                                                    AT(Vec256, value_243, 64) = v256_pmullw(
                                                                                        vector_156,
                                                                                        *(Vec256 *)((char *)calloc_4 + value_241 + 13512));
                                                                                    vector_159 = v256_pmullw(
                                                                                        vector_157,
                                                                                        *(Vec256 *)((char *)calloc_4 + value_241 + 13544));
                                                                                    wide_5 = *(uint128 *)vector_159.m256i_i8;
                                                                                    AT(Vec256, value_243, 96) = vector_159;
                                                                                } else {
                                                                                    for (j = 0; j != 64; ++j)
                                                                                        *(uint16 *)(value_243 + 2 * j) *=
                                                                                            *((uint16 *)pointer_41 + j);
                                                                                }
                                                                                ((void (*)(int64, double, double, double,
                                                                                           double))calloc_10[2318])(
                                                                                    *(uint64 *)(value_238 - 32) +
                                                                                        *(uint32 *)(value_238 - 44) * 8 * value_239 + 8 * i,
                                                                                    *(double *)&wide_5, *(double *)vector_2.m128i_i64,
                                                                                    *(double *)vector_3.m128i_i64,
                                                                                    *(double *)vector_4.m128i_i64);
                                                                                calloc_4 = calloc_10;
                                                                            }
                                                                        }
                                                                        ++value_239;
                                                                    } while (value_239 != (uint32)malloc_12);
                                                                    value_234 = *calloc_4;
                                                                    LOW32(value_86) = value_496;
                                                                    value_235 = value_499;
                                                                }
                                                                ++value_235;
                                                            } while (value_235 < AT(int, value_234, 8));
                                                        }
                                                    }
                                                    if (!(uint32)value_86)
                                                        goto LABEL_587;
                                                    pointer_42 = (uint32 *)*calloc_4;
                                                    text_8 = (char *)*(uint32 *)(*calloc_4 + 8);
                                                    if (text_8 == "T\x1B") {
                                                        LOW8(i) = 1;
                                                        if (*((uint32 *)calloc_4 + 4628) != 3) {
                                                            if (*((uint32 *)calloc_4 + 4627))
                                                                i = 0;
                                                            else
                                                                LOW8(i) = *((uint32 *)calloc_4 + 4626) == 0;
                                                        }
                                                    } else {
                                                        i = 0;
                                                        if ((int)text_8 <= 0) {
                                                        LABEL_602:
                                                            malloc_2 = 0;
                                                            goto LABEL_759;
                                                        }
                                                    }
                                                    amount_6 = 0.0;
                                                    value_498 = *calloc_4;
                                                    value_279 = 0;
                                                    text_10 = text_8;
                                                    ((int64 (*)())memset)(&vector_161, 0, sizeof(vector_161));
                                                    value_280 = *pointer_42;
                                                    value_281 = (uint32)(value_280 + 3);
                                                    malloc_12 = value_280;
                                                    value_500 = (uint32)(value_280 - 1);
                                                    while (2) {
                                                        malloc_7 = malloc(value_281);
                                                        pointer_59 = calloc_10;
                                                        calloc_10[value_279 / 4 + 2269] = malloc_7;
                                                        if (malloc_7) {
                                                            value_282 = *((uint32 *)pointer_59 + 4514) /
                                                                        HIGH_INT32(pointer_59[value_279 / 4 + 2260]);
                                                            buffer_2[value_279 / 4 - 2] = value_282;
                                                            value_283 = *((uint32 *)pointer_59 + 4515) /
                                                                        LOW_INT32(pointer_59[value_279 / 4 + 2261]);
                                                            buffer_2[value_279 / 4 - 1] = value_283;
                                                            buffer_2[value_279 / 4 + 1] = value_283 >> 1;
                                                            value_284 = pointer_59[value_279 / 4 + 2266];
                                                            buffer_2[value_279 / 4] = (value_282 + (uint32)value_500) / value_282;
                                                            buffer_3[value_279 / 4] = 0;
                                                            buffer_1[value_279 / 8 + 2] = value_284;
                                                            buffer_1[value_279 / 8 + 1] = value_284;
                                                            if (value_282 == 2) {
                                                                current_resample_row_1 = (int64 (*)(int64, int64))inside_138340;
                                                                if (value_283 == 1)
                                                                    goto LABEL_723;
                                                                if (value_283 == 2) {
                                                                    current_resample_row_1 = (int64 (*)(int64, int64))pointer_59[2320];
                                                                    goto LABEL_723;
                                                                }
                                                            } else if (value_282 == 1) {
                                                                current_resample_row_1 = (int64 (*)(int64, int64))inside_138690;
                                                                if (value_283 == 2)
                                                                    current_resample_row_1 = (int64 (*)(int64, int64))inside_1381c0;
                                                                if (value_283 == 1)
                                                                    current_resample_row_1 = resample_row_1;
                                                            LABEL_723:
                                                                buffer_1[value_279 / 8] = current_resample_row_1;
                                                                value_279 += 48LL;
                                                                if (--text_10)
                                                                    continue;
                                                                value_497 = i;
                                                                if ((uint32)malloc_12 < 0x20000000) {
                                                                    value_285 = 4 * malloc_12;
                                                                    value_286 = AT(uint32, value_498, 4);
                                                                    if (value_286 >= 0 &&
                                                                        (!value_286 || 0x7FFFFFFFu / value_286 >= value_285)) {
                                                                        malloc_12 = malloc((value_286 * value_285) | 1);
                                                                        if (malloc_12) {
                                                                            value_500 = (int64)text_8;
                                                                            if (!value_286)
                                                                                goto LABEL_803;
                                                                            pointer_61 = (uint32 *)value_498;
                                                                            value_490 = (int64)(calloc_10 + 2264);
                                                                            value_499 = 0;
                                                                            value_287 = 0;
                                                                            while (1) {
                                                                                text_11 = (char *)*pointer_61;
                                                                                LOW32(value_498) = value_287;
                                                                                value_288 = value_490;
                                                                                pointer_63 = buffer_3;
                                                                                pointer_64 = 0;
                                                                                value_495 = (uint64)text_11;
                                                                                LOW32(value_494) = 4 * (uint32)text_11 * value_287;
                                                                                do {
                                                                                    value_289 = *(pointer_63 - 3);
                                                                                    value_290 = *(pointer_63 - 1);
                                                                                    value_291 = (*(
                                                                                        (int64(**)(uint64, uint64, uint64, uint64, uint64,
                                                                                                   double, double, double,
                                                                                                   double))pointer_63 -
                                                                                        5))(
                                                                                        AT(uint64, value_288, 40),
                                                                                        *(uint64 *)((char *)pointer_63 +
                                                                                                    ((8 * (value_290 >= value_289 >> 1)) |
                                                                                                     0xFFFFFFFFFFFFFFE0LL)),
                                                                                        *(uint64 *)((char *)pointer_63 +
                                                                                                    ((8 * (value_290 < value_289 >> 1)) |
                                                                                                     0xFFFFFFFFFFFFFFE0LL)),
                                                                                        (uint32) * (pointer_63 - 2),
                                                                                        (uint32) * (pointer_63 - 4), amount_6,
                                                                                        *(double *)vector_2.m128i_i64,
                                                                                        *(double *)vector_3.m128i_i64,
                                                                                        *(double *)vector_4.m128i_i64);
                                                                                    ++value_290;
                                                                                    *(uint64 *)&vector_161
                                                                                         .m256_f32[2 * (uint64)pointer_64] = value_291;
                                                                                    *(pointer_63 - 1) = value_290;
                                                                                    if (value_290 >= value_289) {
                                                                                        *(pointer_63 - 1) = 0;
                                                                                        value_292 = *((uint64 *)pointer_63 - 3);
                                                                                        *((uint64 *)pointer_63 - 4) = value_292;
                                                                                        value_293 = *pointer_63 + 1;
                                                                                        *pointer_63 = value_293;
                                                                                        if (value_293 < *(uint32 *)value_288)
                                                                                            *((uint64 *)pointer_63 - 3) =
                                                                                                AT(int, value_288, 4) + value_292;
                                                                                    }
                                                                                    pointer_64 = (int64 *)((char *)pointer_64 + 1);
                                                                                    value_288 += 96LL;
                                                                                    pointer_63 += 12;
                                                                                } while ((int64 *)value_500 != pointer_64);
                                                                                malloc_8 = malloc_12;
                                                                                value_294 = *(uint64 *)vector_161.m256_f32;
                                                                                pointer_61 = (uint32 *)*calloc_10;
                                                                                value_295 = malloc_12 + (uint32)value_494;
                                                                                value_296 = *(uint32 *)(*calloc_10 + 8);
                                                                                if (value_296 == 3) {
                                                                                    value_297 = value_499;
                                                                                    if ((uint8)value_497) {
                                                                                        if (*pointer_61) {
                                                                                            wide_7 = *(uint128 *)&vector_161.m256_f32[2];
                                                                                            value_303 = 0;
                                                                                            value_304 =
                                                                                                malloc_12 + (uint32)(value_499 * value_495);
                                                                                            do {
                                                                                                *(uint8 *)(value_304 + 4 * value_303) =
                                                                                                    AT(uint8, value_294, value_303);
                                                                                                *(uint8 *)(value_304 + 4 * value_303 + 1) =
                                                                                                    AT(uint8, wide_7, value_303);
                                                                                                *(uint8 *)(value_304 + 4 * value_303 + 2) =
                                                                                                    *(uint8 *)(*((uint64 *)&wide_7 + 1) +
                                                                                                               value_303);
                                                                                                *(uint8 *)(value_304 + 4 * value_303++ +
                                                                                                           3) = -1;
                                                                                            } while (value_303 < *pointer_61);
                                                                                        }
                                                                                        goto LABEL_761;
                                                                                    }
                                                                                } else {
                                                                                    vector_2 =
                                                                                        v_pbroadcastb((Vec128)(uint8)stb_image_byte_1bce1e);
                                                                                    vector_3.m128i_i32[0] = stb_image_int_16c5c8;
                                                                                    vector_3.m128i_i32[1] = stb_image_int_16c5c8;
                                                                                    vector_3.m128i_i32[2] = stb_image_int_16c5c8;
                                                                                    vector_3.m128i_i32[3] = stb_image_int_16c5c8;
                                                                                    value_297 = value_499;
                                                                                    if (value_296 != 4) {
                                                                                        if (*pointer_61) {
                                                                                            value_305 = 0;
                                                                                            value_306 =
                                                                                                malloc_12 + (uint32)(value_499 * value_495);
                                                                                            do {
                                                                                                *(uint64 *)&amount_6 =
                                                                                                    v_pshufb(v_pinsrb(vector_2,
                                                                                                                      (Vec128)AT(uint8,
                                                                                                                                 value_294,
                                                                                                                                 value_305),
                                                                                                                      0),
                                                                                                             vector_3)
                                                                                                        .m128i_u64[0];
                                                                                                *(uint32 *)(value_306 + 4 * value_305++) =
                                                                                                    LOW32(amount_6);
                                                                                            } while (value_305 < *pointer_61);
                                                                                        }
                                                                                        goto LABEL_761;
                                                                                    }
                                                                                    value_298 = *((uint32 *)calloc_10 + 4627);
                                                                                    if (value_298 == 2) {
                                                                                        ((void (*)(uint64, uint64, uint64, uint64, uint64,
                                                                                                   int64, int64))calloc_10[2319])(
                                                                                            value_295, *(uint64 *)vector_161.m256_f32,
                                                                                            *(uint64 *)&vector_161.m256_f32[2],
                                                                                            *(uint64 *)&vector_161.m256_f32[4], *pointer_61,
                                                                                            4, value_467);
                                                                                        pointer_61 = (uint32 *)*calloc_10;
                                                                                        if (*(uint32 *)*calloc_10) {
                                                                                            value_307 = *(uint64 *)&vector_161.m256_f32[6];
                                                                                            value_308 = 0;
                                                                                            value_309 =
                                                                                                malloc_8 + (uint32)(value_297 * value_495);
                                                                                            do {
                                                                                                value_310 = AT(uint8, value_307, value_308);
                                                                                                value_311 =
                                                                                                    value_310 *
                                                                                                    (*(uint8 *)(value_309 + 4 * value_308) ^
                                                                                                     0xFF);
                                                                                                *(uint8 *)(value_309 + 4 * value_308) =
                                                                                                    (uint16)(((uint32)(value_311 + 128) >>
                                                                                                              8) +
                                                                                                             value_311 + 128) >>
                                                                                                    8;
                                                                                                value_312 = value_310 *
                                                                                                            (*(uint8 *)(value_309 +
                                                                                                                        4 * value_308 + 1) ^
                                                                                                             0xFF);
                                                                                                *(uint8 *)(value_309 + 4 * value_308 + 1) =
                                                                                                    (uint16)(((uint32)(value_312 + 128) >>
                                                                                                              8) +
                                                                                                             value_312 + 128) >>
                                                                                                    8;
                                                                                                value_313 = value_310 *
                                                                                                            (*(uint8 *)(value_309 +
                                                                                                                        4 * value_308 + 2) ^
                                                                                                             0xFF);
                                                                                                *(uint8 *)(value_309 + 4 * value_308++ +
                                                                                                           2) =
                                                                                                    (uint16)(((uint32)(value_313 + 128) >>
                                                                                                              8) +
                                                                                                             value_313 + 128) >>
                                                                                                    8;
                                                                                            } while (value_308 < *pointer_61);
                                                                                        }
                                                                                        goto LABEL_761;
                                                                                    }
                                                                                    if (!value_298) {
                                                                                        if (*pointer_61) {
                                                                                            value_299 = *(uint64 *)&vector_161.m256_f32[6];
                                                                                            wide_6 = *(uint128 *)&vector_161.m256_f32[2];
                                                                                            value_300 = 0;
                                                                                            value_301 =
                                                                                                malloc_12 + (uint32)(value_499 * value_495);
                                                                                            do {
                                                                                                value_302 = AT(uint8, value_299, value_300);
                                                                                                *(uint8 *)(value_301 + 4 * value_300) =
                                                                                                    (uint16)(((value_302 *
                                                                                                                   (uint32)AT(uint8,
                                                                                                                              value_294,
                                                                                                                              value_300) +
                                                                                                               128) >>
                                                                                                              8) +
                                                                                                             value_302 * AT(uint8,
                                                                                                                            value_294,
                                                                                                                            value_300) +
                                                                                                             128) >>
                                                                                                    8;
                                                                                                *(uint8 *)(value_301 + 4 * value_300 + 1) =
                                                                                                    (uint16)(((value_302 *
                                                                                                                   (uint32)AT(uint8, wide_6,
                                                                                                                              value_300) +
                                                                                                               128) >>
                                                                                                              8) +
                                                                                                             value_302 * AT(uint8, wide_6,
                                                                                                                            value_300) +
                                                                                                             128) >>
                                                                                                    8;
                                                                                                *(uint8 *)(value_301 + 4 * value_300 + 2) =
                                                                                                    (uint16)(((value_302 * (uint32) *
                                                                                                                   (uint8
                                                                                                                        *)(*((uint64
                                                                                                                                  *)&wide_6 +
                                                                                                                             1) +
                                                                                                                           value_300) +
                                                                                                               128) >>
                                                                                                              8) +
                                                                                                             value_302 *
                                                                                                                 *(uint8
                                                                                                                       *)(*((uint64
                                                                                                                                 *)&wide_6 +
                                                                                                                            1) +
                                                                                                                          value_300) +
                                                                                                             128) >>
                                                                                                    8;
                                                                                                *(uint8 *)(value_301 + 4 * value_300++ +
                                                                                                           3) = -1;
                                                                                            } while (value_300 < *pointer_61);
                                                                                        }
                                                                                        goto LABEL_761;
                                                                                    }
                                                                                }
                                                                                ((void (*)(uint64, uint64, uint64, uint64, uint64,
                                                                                           int64))calloc_10[2319])(
                                                                                    value_295, *(uint64 *)vector_161.m256_f32,
                                                                                    *(uint64 *)&vector_161.m256_f32[2],
                                                                                    *(uint64 *)&vector_161.m256_f32[4], *pointer_61, 4);
                                                                                pointer_61 = (uint32 *)*calloc_10;
                                                                            LABEL_761:
                                                                                value_499 = (uint32)(value_297 + 4);
                                                                                value_287 = value_498 + 1;
                                                                                if ((int)value_498 + 1 >= pointer_61[1]) {
                                                                                    pointer_65 = (int64 *)pointer_61[2];
                                                                                    value_498 = (int64)pointer_61;
                                                                                    value_500 = (int64)pointer_65;
                                                                                LABEL_803:
                                                                                    if ((int)value_500 > 0) {
                                                                                        value_318 = 0;
                                                                                        value_319 = 96LL * (uint32)value_500;
                                                                                        pointer_66 = calloc_10;
                                                                                        do {
                                                                                            if (pointer_66[value_318 / 8 + 2267]) {
                                                                                                free();
                                                                                                pointer_66 = calloc_10;
                                                                                                *(uint128 *)&calloc_10[value_318 / 8 +
                                                                                                                       2266] = 0u;
                                                                                            }
                                                                                            if (pointer_66[value_318 / 8 + 2268]) {
                                                                                                free();
                                                                                                pointer_66 = calloc_10;
                                                                                                calloc_10[value_318 / 8 + 2268] = 0;
                                                                                                pointer_66[value_318 / 8 + 2270] = 0;
                                                                                            }
                                                                                            if (pointer_66[value_318 / 8 + 2269]) {
                                                                                                free();
                                                                                                pointer_66 = calloc_10;
                                                                                                calloc_10[value_318 / 8 + 2269] = 0;
                                                                                            }
                                                                                            value_318 += 96LL;
                                                                                        } while (value_319 != value_318);
                                                                                        value_498 = *pointer_66;
                                                                                    }
                                                                                    value_320 = value_498;
                                                                                    value_34 = pointer_104 == 0;
                                                                                    *pointer_102 = *(uint32 *)value_498;
                                                                                    *pointer_101 = AT(uint32, value_320, 4);
                                                                                    if (!value_34)
                                                                                        *pointer_104 =
                                                                                            2 * (AT(uint32, value_498, 8) >= 3) + 1;
                                                                                    malloc_2 = malloc_12;
                                                                                LABEL_759:
                                                                                    free();
                                                                                    return malloc_2;
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                                pointer_62 = calloc_10 + 2270;
                                                                do {
                                                                    if (*(pointer_62 - 3)) {
                                                                        free();
                                                                        *((uint128 *)pointer_62 - 2) = 0u;
                                                                    }
                                                                    if (*(pointer_62 - 2)) {
                                                                        free();
                                                                        *(pointer_62 - 2) = 0;
                                                                        *pointer_62 = 0;
                                                                    }
                                                                    if (*(pointer_62 - 1)) {
                                                                        free();
                                                                        *(pointer_62 - 1) = 0;
                                                                    }
                                                                    pointer_62 += 12;
                                                                    --text_8;
                                                                } while (text_8);
                                                            LABEL_758:
                                                                malloc_2 = 0;
                                                                *(&pointer_1bd4d0 + 536745409) =
                                                                    (uint8 *)((char *)&pointer_1bd4d0 + 4293961142LL);
                                                                goto LABEL_759;
                                                            }
                                                            current_resample_row_1 = (int64 (*)(int64, int64))inside_138690;
                                                            goto LABEL_723;
                                                        }
                                                        break;
                                                    }
                                                    pointer_60 = pointer_59 + 2270;
                                                    do {
                                                        if (*(pointer_60 - 3)) {
                                                            free();
                                                            *((uint128 *)pointer_60 - 2) = 0u;
                                                        }
                                                        if (*(pointer_60 - 2)) {
                                                            free();
                                                            *(pointer_60 - 2) = 0;
                                                            *pointer_60 = 0;
                                                        }
                                                        if (*(pointer_60 - 1)) {
                                                            free();
                                                            *(pointer_60 - 1) = 0;
                                                        }
                                                        pointer_60 += 12;
                                                        --text_8;
                                                    } while (text_8);
                                                    goto LABEL_758;
                                                }
                                                stbi_get16be_2 = stbi__get16be(*calloc_4);
                                                calloc_4 = calloc_10;
                                                i = stbi_get16be_2;
                                                value_87 = *calloc_10;
                                                pointer_29 = *(uint8 **)(*calloc_10 + 192);
                                                if ((uint64)pointer_29 >= *(uint64 *)(*calloc_10 + 200)) {
                                                    if (!AT(uint32, value_87, 48)) {
                                                        *((uint32 *)calloc_10 + 4629) = 0;
                                                    LABEL_585:
                                                        pointer_40 = (void *)value_498;
                                                        goto LABEL_586;
                                                    }
                                                    pointer_30 = (uint8 *)(value_87 + 56);
                                                    value_89 = (*(int64(**)(uint64, int64, uint64, double, double, double, double))(
                                                        value_87 + 16))(AT(uint64, value_87, 40), value_87 + 56, AT(uint32, value_87, 52),
                                                                        *(double *)&wide_5, *(double *)vector_2.m128i_i64,
                                                                        *(double *)vector_3.m128i_i64, *(double *)vector_4.m128i_i64);
                                                    AT(uint32, value_87, 184) += AT(uint32, value_87, 192) - AT(uint32, value_87, 208);
                                                    if (value_89) {
                                                        value_90 = value_89;
                                                        value_88 = *pointer_30;
                                                        pointer_31 = &pointer_30[value_90];
                                                    } else {
                                                        AT(uint32, value_87, 48) = 0;
                                                        pointer_31 = (uint8 *)(value_87 + 57);
                                                        AT(uint8, value_87, 56) = 0;
                                                        value_88 = 0;
                                                    }
                                                    calloc_4 = calloc_10;
                                                    AT(uint64, value_87, 200) = pointer_31;
                                                    AT(uint64, value_87, 192) = value_87 + 57;
                                                } else {
                                                    AT(uint64, value_87, 192) = pointer_29 + 1;
                                                    value_88 = *pointer_29;
                                                }
                                                *((uint32 *)calloc_4 + 4629) = value_88;
                                                if ((uint8)(value_88 - 5) < 0xFCu)
                                                    goto LABEL_585;
                                                value_91 = *calloc_4;
                                                if (*(uint32 *)(*calloc_4 + 8) < (int)value_88)
                                                    goto LABEL_585;
                                                if ((uint32)i != 2 * value_88 + 6) {
                                                    pointer_40 = (void *)value_489;
                                                    goto LABEL_586;
                                                }
                                                value_92 = 0;
                                                do {
                                                    pointer_32 = *(uint8 **)(value_91 + 192);
                                                    value_93 = AT(uint64, value_91, 200);
                                                    if ((uint64)pointer_32 >= value_93) {
                                                        if (AT(uint32, value_91, 48)) {
                                                            i = value_91 + 56;
                                                            value_96 = (*(int64(**)(uint64, int64, uint64, double, double, double, double))(
                                                                value_91 + 16))(
                                                                AT(uint64, value_91, 40), value_91 + 56, AT(uint32, value_91, 52),
                                                                *(double *)&wide_5, *(double *)vector_2.m128i_i64,
                                                                *(double *)vector_3.m128i_i64, *(double *)vector_4.m128i_i64);
                                                            AT(uint32, value_91, 184) +=
                                                                AT(uint32, value_91, 192) - AT(uint32, value_91, 208);
                                                            if (value_96) {
                                                                value_94 = *(uint8 *)i;
                                                                value_97 = i + value_96;
                                                            } else {
                                                                AT(uint32, value_91, 48) = 0;
                                                                value_97 = value_91 + 57;
                                                                AT(uint8, value_91, 56) = 0;
                                                                value_94 = 0;
                                                            }
                                                            calloc_4 = calloc_10;
                                                            AT(uint64, value_91, 200) = value_97;
                                                            AT(uint64, value_91, 192) = value_91 + 57;
                                                            value_91 = *calloc_4;
                                                            pointer_32 = *(uint8 **)(*calloc_4 + 192);
                                                            if ((uint64)pointer_32 < *(uint64 *)(*calloc_4 + 200)) {
                                                            LABEL_253:
                                                                AT(uint64, value_91, 192) = pointer_32 + 1;
                                                                value_95 = *pointer_32;
                                                                goto LABEL_267;
                                                            }
                                                        } else {
                                                            value_94 = 0;
                                                            if ((uint64)pointer_32 < value_93)
                                                                goto LABEL_253;
                                                        }
                                                    } else {
                                                        AT(uint64, value_91, 192) = pointer_32 + 1;
                                                        value_94 = *pointer_32++;
                                                        if ((uint64)pointer_32 < value_93)
                                                            goto LABEL_253;
                                                    }
                                                    if (AT(uint32, value_91, 48)) {
                                                        i = value_91 + 56;
                                                        value_98 = (*(int64(**)(uint64, int64, uint64, double, double, double, double))(
                                                            value_91 + 16))(AT(uint64, value_91, 40), value_91 + 56,
                                                                            AT(uint32, value_91, 52), *(double *)&wide_5,
                                                                            *(double *)vector_2.m128i_i64, *(double *)vector_3.m128i_i64,
                                                                            *(double *)vector_4.m128i_i64);
                                                        AT(uint32, value_91, 184) += AT(uint32, value_91, 192) - AT(uint32, value_91, 208);
                                                        if (value_98) {
                                                            value_99 = value_98;
                                                            value_95 = *(uint8 *)i;
                                                            value_100 = i + value_99;
                                                        } else {
                                                            AT(uint32, value_91, 48) = 0;
                                                            value_100 = value_91 + 57;
                                                            AT(uint8, value_91, 56) = 0;
                                                            value_95 = 0;
                                                        }
                                                        calloc_4 = calloc_10;
                                                        AT(uint64, value_91, 200) = value_100;
                                                        AT(uint64, value_91, 192) = value_91 + 57;
                                                        value_91 = *calloc_4;
                                                    } else {
                                                        value_95 = 0;
                                                    }
                                                LABEL_267:
                                                    value_101 = AT(uint32, value_91, 8);
                                                    if ((int)value_101 <= 0) {
                                                        LOW32(value_102) = 0;
                                                    } else {
                                                        pointer_33 = (uint32 *)value_500;
                                                        value_102 = 0;
                                                        while (*pointer_33 != value_94) {
                                                            ++value_102;
                                                            pointer_33 += 24;
                                                            if (value_101 == value_102)
                                                                goto LABEL_587;
                                                        }
                                                    }
                                                    if ((uint32)value_102 == (uint32)value_101) {
                                                    LABEL_587:
                                                        value_247 = *(uint32 *)(*calloc_4 + 8);
                                                        if ((int)value_247 > 0) {
                                                            malloc_2 = 0;
                                                            value_248 = 0;
                                                            value_249 = 96 * value_247;
                                                            pointer_44 = calloc_4 + 2270;
                                                            do {
                                                                if (pointer_44[value_248 / 8 - 3]) {
                                                                    free();
                                                                    *(uint128 *)&pointer_44[value_248 / 8 - 4] = 0u;
                                                                }
                                                                if (pointer_44[value_248 / 8 - 2]) {
                                                                    free();
                                                                    pointer_44[value_248 / 8 - 2] = 0;
                                                                    pointer_44[value_248 / 8] = 0;
                                                                }
                                                                if (pointer_44[value_248 / 8 - 1]) {
                                                                    free();
                                                                    pointer_44[value_248 / 8 - 1] = 0;
                                                                }
                                                                value_248 += 96LL;
                                                            } while (value_249 != value_248);
                                                            goto LABEL_759;
                                                        }
                                                        goto LABEL_602;
                                                    }
                                                    value_103 = 12LL * (uint32)value_102;
                                                    LOW32(calloc_4[value_103 + 2262]) = value_95 >> 4;
                                                    if (value_95 > 0x3Fu) {
                                                        pointer_40 = (void *)value_495;
                                                        goto LABEL_586;
                                                    }
                                                    value_104 = value_95 & 0xF;
                                                    HIGH32(calloc_4[value_103 + 2262]) = value_104;
                                                    if (value_104 > 3) {
                                                        pointer_40 = (void *)value_490;
                                                        goto LABEL_586;
                                                    }
                                                    *((uint32 *)calloc_4 + value_92++ + 4630) = value_102;
                                                } while (value_92 < *((int *)calloc_4 + 4629));
                                                pointer_34 = *(uint8 **)(value_91 + 192);
                                                value_105 = AT(uint64, value_91, 200);
                                                if ((uint64)pointer_34 >= value_105) {
                                                    if (AT(uint32, value_91, 48)) {
                                                        i = value_91 + 56;
                                                        value_107 = (*(int64(**)(uint64, int64, uint64, double, double, double, double))(
                                                            value_91 + 16))(AT(uint64, value_91, 40), value_91 + 56,
                                                                            AT(uint32, value_91, 52), *(double *)&wide_5,
                                                                            *(double *)vector_2.m128i_i64, *(double *)vector_3.m128i_i64,
                                                                            *(double *)vector_4.m128i_i64);
                                                        AT(uint32, value_91, 184) += AT(uint32, value_91, 192) - AT(uint32, value_91, 208);
                                                        if (value_107) {
                                                            value_106 = *(uint8 *)i;
                                                            value_108 = i + value_107;
                                                        } else {
                                                            AT(uint32, value_91, 48) = 0;
                                                            value_108 = value_91 + 57;
                                                            AT(uint8, value_91, 56) = 0;
                                                            value_106 = 0;
                                                        }
                                                        calloc_4 = calloc_10;
                                                        AT(uint64, value_91, 200) = value_108;
                                                        AT(uint64, value_91, 192) = value_91 + 57;
                                                        value_91 = *calloc_4;
                                                        pointer_34 = *(uint8 **)(*calloc_4 + 192);
                                                        value_105 = *(uint64 *)(*calloc_4 + 200);
                                                    } else {
                                                        value_106 = 0;
                                                    }
                                                } else {
                                                    AT(uint64, value_91, 192) = pointer_34 + 1;
                                                    value_106 = *pointer_34++;
                                                }
                                                *((uint32 *)calloc_4 + 4621) = value_106;
                                                if ((uint64)pointer_34 >= value_105) {
                                                    if (AT(uint32, value_91, 48)) {
                                                        i = value_91 + 56;
                                                        value_110 = (*(int64(**)(uint64, int64, uint64, double, double, double, double))(
                                                            value_91 + 16))(AT(uint64, value_91, 40), value_91 + 56,
                                                                            AT(uint32, value_91, 52), *(double *)&wide_5,
                                                                            *(double *)vector_2.m128i_i64, *(double *)vector_3.m128i_i64,
                                                                            *(double *)vector_4.m128i_i64);
                                                        AT(uint32, value_91, 184) += AT(uint32, value_91, 192) - AT(uint32, value_91, 208);
                                                        if (value_110) {
                                                            value_109 = *(uint8 *)i;
                                                            value_111 = i + value_110;
                                                        } else {
                                                            AT(uint32, value_91, 48) = 0;
                                                            value_111 = value_91 + 57;
                                                            AT(uint8, value_91, 56) = 0;
                                                            value_109 = 0;
                                                        }
                                                        calloc_4 = calloc_10;
                                                        AT(uint64, value_91, 200) = value_111;
                                                        AT(uint64, value_91, 192) = value_91 + 57;
                                                        value_91 = *calloc_4;
                                                        pointer_34 = *(uint8 **)(*calloc_4 + 192);
                                                        value_105 = *(uint64 *)(*calloc_4 + 200);
                                                    } else {
                                                        value_109 = 0;
                                                    }
                                                } else {
                                                    AT(uint64, value_91, 192) = pointer_34 + 1;
                                                    value_109 = *pointer_34++;
                                                }
                                                *((uint32 *)calloc_4 + 4622) = value_109;
                                                if ((uint64)pointer_34 >= value_105) {
                                                    if (AT(uint32, value_91, 48)) {
                                                        i = value_91 + 56;
                                                        value_113 = (*(int64(**)(uint64, int64, uint64, double, double, double, double))(
                                                            value_91 + 16))(AT(uint64, value_91, 40), value_91 + 56,
                                                                            AT(uint32, value_91, 52), *(double *)&wide_5,
                                                                            *(double *)vector_2.m128i_i64, *(double *)vector_3.m128i_i64,
                                                                            *(double *)vector_4.m128i_i64);
                                                        AT(uint32, value_91, 184) += AT(uint32, value_91, 192) - AT(uint32, value_91, 208);
                                                        if (value_113) {
                                                            value_114 = value_113;
                                                            value_112 = *(uint8 *)i;
                                                            value_115 = i + value_114;
                                                        } else {
                                                            AT(uint32, value_91, 48) = 0;
                                                            value_115 = value_91 + 57;
                                                            AT(uint8, value_91, 56) = 0;
                                                            value_112 = 0;
                                                        }
                                                        calloc_4 = calloc_10;
                                                        AT(uint64, value_91, 200) = value_115;
                                                        AT(uint64, value_91, 192) = value_91 + 57;
                                                    } else {
                                                        value_112 = 0;
                                                    }
                                                } else {
                                                    AT(uint64, value_91, 192) = pointer_34 + 1;
                                                    value_112 = *pointer_34;
                                                }
                                                value_116 = value_112 & 0xF;
                                                *((uint32 *)calloc_4 + 4623) = value_112 >> 4;
                                                *((uint32 *)calloc_4 + 4624) = value_116;
                                                value_117 = *((uint32 *)calloc_4 + 4620);
                                                value_118 = *((uint32 *)calloc_4 + 4621);
                                                if (value_117) {
                                                    if (value_118 > 63 || (value_119 = *((uint32 *)calloc_4 + 4622), value_119 > 63) ||
                                                        value_118 > value_119 || value_112 > 0xDFu || value_116 > 0xD) {
                                                    LABEL_672:
                                                        pointer_40 = (void *)value_485;
                                                        goto LABEL_586;
                                                    }
                                                } else {
                                                    if (value_118 || value_112 > 0xFu || (value_112 & 0xF) != 0)
                                                        goto LABEL_672;
                                                    *((uint32 *)calloc_4 + 4622) = 63;
                                                }
                                                value_120 = *((uint32 *)calloc_4 + 4634);
                                                value_121 = *((uint32 *)calloc_4 + 4629);
                                                calloc_4[2308] = 0;
                                                *((uint32 *)calloc_4 + 4619) = 0;
                                                *((uint32 *)calloc_4 + 4598) = 0;
                                                *((uint32 *)calloc_4 + 4574) = 0;
                                                *((uint32 *)calloc_4 + 4550) = 0;
                                                *((uint32 *)calloc_4 + 4526) = 0;
                                                *((uint8 *)calloc_4 + 18472) = -1;
                                                if (!value_120)
                                                    value_120 = 0x7FFFFFFF;
                                                *((uint32 *)calloc_4 + 4635) = value_120;
                                                *((uint32 *)calloc_4 + 4625) = 0;
                                                if (!value_117) {
                                                    if (value_121 == 1) {
                                                        value_124 = 1;
                                                        value_496 = *((int *)calloc_4 + 4630);
                                                        value_125 = 12 * value_496;
                                                        LOW32(value_481) = (LOW32(calloc_4[12 * value_496 + 2264]) + 7) >> 3;
                                                        if ((int)value_481 > 0) {
                                                            value_126 = HIGH32(calloc_4[value_125 + 2263]);
                                                            pointer_35 = (int *)&calloc_4[value_125 + 2262] + 1;
                                                            i = 0;
                                                            LOW32(value_491) = 0;
                                                            value_488 = (uint32)((value_126 + 7) >> 3);
                                                            value_487 = 8 * value_488;
                                                            while ((int)value_488 <= 0) {
                                                            LABEL_486:
                                                                i = (uint32)(i + 8);
                                                                LOW32(value_491) = value_491 + 1;
                                                                if ((uint32)value_491 == (uint32)value_481)
                                                                    goto LABEL_485;
                                                            }
                                                            value_221 = 0;
                                                            while (1) {
                                                                calloc_5 = calloc_4;
                                                                value_467 = (int64)&calloc_4[16 * (int64) * (pointer_35 - 2) + 1681];
                                                                if (!(uint32)stbi__jpeg_decode_block(
                                                                        (int64)calloc_4, buffer_1, malloc_12 + 1680LL * *(pointer_35 - 1),
                                                                        value_499 + 1680LL * *pointer_35,
                                                                        (int64)&calloc_4[128 * (int64)*pointer_35 + 1745], value_496))
                                                                    break;
                                                                ((void (*)(int64, uint64, uint64 *, double, double, double,
                                                                           double))calloc_5[2318])(
                                                                    value_221 + AT(uint64, pointer_35, 7) + pointer_35[4] * (int)i,
                                                                    (uint32)pointer_35[4], buffer_1, *(double *)&wide_5,
                                                                    *(double *)vector_2.m128i_i64, *(double *)vector_3.m128i_i64,
                                                                    *(double *)vector_4.m128i_i64);
                                                                value_223 = *((uint32 *)calloc_5 + 4635);
                                                                calloc_4 = calloc_5;
                                                                *((uint32 *)calloc_5 + 4635) = value_223 - 1;
                                                                if (value_223 <= 1) {
                                                                    if (*((int *)calloc_5 + 4617) <= 23) {
                                                                        stbi__grow_buffer_unsafe(calloc_5);
                                                                        calloc_4 = calloc_10;
                                                                    }
                                                                    if ((calloc_4[2309] & 0xF8) != 0xD0)
                                                                        goto LABEL_485;
                                                                    calloc_4[2308] = 0;
                                                                    *((uint32 *)calloc_4 + 4619) = 0;
                                                                    *((uint32 *)calloc_4 + 4598) = 0;
                                                                    *((uint32 *)calloc_4 + 4574) = 0;
                                                                    *((uint32 *)calloc_4 + 4550) = 0;
                                                                    *((uint32 *)calloc_4 + 4526) = 0;
                                                                    *((uint8 *)calloc_4 + 18472) = -1;
                                                                    value_222 = *((uint32 *)calloc_4 + 4634);
                                                                    if (!value_222)
                                                                        value_222 = 0x7FFFFFFF;
                                                                    *((uint32 *)calloc_4 + 4635) = value_222;
                                                                    *((uint32 *)calloc_4 + 4625) = 0;
                                                                }
                                                                value_221 += 8;
                                                                if (value_487 == value_221)
                                                                    goto LABEL_486;
                                                            }
                                                            value_124 = 0;
                                                            calloc_4 = calloc_5;
                                                        }
                                                    } else {
                                                        value_213 = *((uint32 *)calloc_4 + 4517);
                                                        value_124 = 1;
                                                        if (value_213 > 0) {
                                                            value_214 = *((uint32 *)calloc_4 + 4516);
                                                            LOW32(value_491) = 0;
                                                            while (value_214 <= 0) {
                                                            LABEL_484:
                                                                LOW32(value_491) = value_491 + 1;
                                                                if ((int)value_491 >= value_213)
                                                                    goto LABEL_485;
                                                            }
                                                            LOW32(value_488) = 0;
                                                            while (1) {
                                                                value_215 = *((uint32 *)calloc_4 + 4629);
                                                                if (value_215 <= 0)
                                                                    goto LABEL_475;
                                                                for (k = 0; k < value_215; ++k) {
                                                                    value_216 = *((int *)calloc_4 + k + 4630);
                                                                    value_487 = value_216;
                                                                    value_217 = 12 * value_216;
                                                                    value_218 = calloc_4[12 * value_216 + 2261];
                                                                    if (value_218 <= 0)
                                                                        continue;
                                                                    value_219 = HIGH32(calloc_4[value_217 + 2260]);
                                                                    i = (int64)&calloc_4[value_217 + 2261];
                                                                    value_481 = k;
                                                                    LOW32(value_496) = 0;
                                                                    while (2) {
                                                                        if (value_219 <= 0)
                                                                            goto LABEL_466;
                                                                        for (m = 0; m < value_219; ++m) {
                                                                            value_220 = *(uint32 *)i;
                                                                            pointer_39 = calloc_4;
                                                                            value_467 = (int64)&calloc_4[16 * (int64)AT(int, i, 4) + 1681];
                                                                            if (!(uint32)stbi__jpeg_decode_block(
                                                                                    (int64)calloc_4, buffer_1,
                                                                                    malloc_12 + 1680LL * AT(int, i, 8),
                                                                                    value_499 + 1680LL * AT(int, i, 12),
                                                                                    (int64)&calloc_4[128 * (int64)AT(int, i, 12) + 1745],
                                                                                    value_487)) {
                                                                                value_124 = 0;
                                                                                calloc_4 = pointer_39;
                                                                                goto LABEL_500;
                                                                            }
                                                                            ((void (*)(uint64, uint64, uint64 *, double, double, double,
                                                                                       double))pointer_39[2318])(
                                                                                AT(uint64, i, 40) +
                                                                                    8 * AT(uint32, i, 28) *
                                                                                        ((int)value_496 + (int)value_491 * value_220) +
                                                                                    8 * (m + (int)value_488 * value_219),
                                                                                AT(uint32, i, 28), buffer_1, *(double *)&wide_5,
                                                                                *(double *)vector_2.m128i_i64,
                                                                                *(double *)vector_3.m128i_i64,
                                                                                *(double *)vector_4.m128i_i64);
                                                                            value_219 = *(uint32 *)(i - 4);
                                                                            calloc_4 = pointer_39;
                                                                        }
                                                                        value_218 = *(uint32 *)i;
                                                                    LABEL_466:
                                                                        LOW32(value_496) = value_496 + 1;
                                                                        if ((int)value_496 < value_218)
                                                                            continue;
                                                                        break;
                                                                    }
                                                                    value_215 = *((uint32 *)calloc_4 + 4629);
                                                                    k = value_481;
                                                                }
                                                                value_120 = *((uint32 *)calloc_4 + 4635);
                                                            LABEL_475:
                                                                *((uint32 *)calloc_4 + 4635) = value_120 - 1;
                                                                value_135 = value_120-- <= 1;
                                                                if (value_135)
                                                                    break;
                                                            LABEL_482:
                                                                value_214 = *((uint32 *)calloc_4 + 4516);
                                                                LOW32(value_488) = value_488 + 1;
                                                                if ((int)value_488 >= value_214) {
                                                                    value_213 = *((uint32 *)calloc_4 + 4517);
                                                                    goto LABEL_484;
                                                                }
                                                            }
                                                            if (*((int *)calloc_4 + 4617) <= 23) {
                                                                stbi__grow_buffer_unsafe(calloc_4);
                                                                calloc_4 = calloc_10;
                                                            }
                                                            if ((calloc_4[2309] & 0xF8) == 0xD0) {
                                                                calloc_4[2308] = 0;
                                                                *((uint32 *)calloc_4 + 4619) = 0;
                                                                *((uint32 *)calloc_4 + 4598) = 0;
                                                                *((uint32 *)calloc_4 + 4574) = 0;
                                                                *((uint32 *)calloc_4 + 4550) = 0;
                                                                *((uint32 *)calloc_4 + 4526) = 0;
                                                                *((uint8 *)calloc_4 + 18472) = -1;
                                                                value_120 = *((uint32 *)calloc_4 + 4634);
                                                                if (!value_120)
                                                                    value_120 = 0x7FFFFFFF;
                                                                *((uint32 *)calloc_4 + 4635) = value_120;
                                                                *((uint32 *)calloc_4 + 4625) = 0;
                                                                goto LABEL_482;
                                                            }
                                                        LABEL_485:
                                                            value_124 = 1;
                                                        }
                                                    }
                                                LABEL_500:
                                                    if (!value_124)
                                                        goto LABEL_587;
                                                LABEL_501:
                                                    value_136 = *((uint8 *)calloc_4 + 18472);
                                                    goto LABEL_502;
                                                }
                                                if (value_121 != 1) {
                                                    value_127 = *((uint32 *)calloc_4 + 4517);
                                                    if (value_127 > 0) {
                                                        value_128 = *((uint32 *)calloc_4 + 4516);
                                                        LOW32(value_496) = 0;
                                                        do {
                                                            if (value_128 > 0) {
                                                                for (n = 0; n < value_128; ++n) {
                                                                    value_129 = *((uint32 *)calloc_4 + 4629);
                                                                    if (value_129 > 0) {
                                                                        for (ii = 0; ii < value_129; ++ii) {
                                                                            i = *((int *)calloc_4 + ii + 4630);
                                                                            value_130 = 12 * i;
                                                                            value_131 = calloc_4[12 * i + 2261];
                                                                            if (value_131 > 0) {
                                                                                value_132 = (int64)&calloc_4[value_130 + 2261];
                                                                                value_133 = HIGH32(calloc_4[value_130 + 2260]);
                                                                                value_134 = 0;
                                                                                value_487 = ii;
                                                                                do {
                                                                                    if (value_133 > 0) {
                                                                                        for (jj = 0; jj < value_133; ++jj) {
                                                                                            block_prog_dc = stbi__jpeg_decode_block_prog_dc(
                                                                                                calloc_4,
                                                                                                (uint16 *)(AT(uint64, value_132, 72) +
                                                                                                           2LL *
                                                                                                               ((AT(uint32, value_132, 80) *
                                                                                                                     (value_134 +
                                                                                                                      (int)value_496 *
                                                                                                                          *(uint32 *)
                                                                                                                              value_132) +
                                                                                                                 jj + n * value_133)
                                                                                                                << 6)),
                                                                                                (int64)&calloc_4[210 *
                                                                                                                     AT(int, value_132, 8) +
                                                                                                                 1],
                                                                                                i);
                                                                                            calloc_4 = calloc_10;
                                                                                            if (!block_prog_dc)
                                                                                                goto LABEL_587;
                                                                                            value_133 = *(uint32 *)(value_132 - 4);
                                                                                        }
                                                                                        value_131 = *(uint32 *)value_132;
                                                                                    }
                                                                                    ++value_134;
                                                                                } while (value_134 < value_131);
                                                                                value_129 = *((uint32 *)calloc_4 + 4629);
                                                                                ii = value_487;
                                                                            }
                                                                        }
                                                                        value_120 = *((uint32 *)calloc_4 + 4635);
                                                                    }
                                                                    *((uint32 *)calloc_4 + 4635) = value_120 - 1;
                                                                    value_135 = value_120-- <= 1;
                                                                    if (value_135) {
                                                                        if (*((int *)calloc_4 + 4617) <= 23) {
                                                                            stbi__grow_buffer_unsafe(calloc_4);
                                                                            calloc_4 = calloc_10;
                                                                        }
                                                                        value_136 = *((uint8 *)calloc_4 + 18472);
                                                                        if ((value_136 & 0xF8) != 0xD0)
                                                                            goto LABEL_502;
                                                                        calloc_4[2308] = 0;
                                                                        *((uint32 *)calloc_4 + 4619) = 0;
                                                                        *((uint32 *)calloc_4 + 4598) = 0;
                                                                        *((uint32 *)calloc_4 + 4574) = 0;
                                                                        *((uint32 *)calloc_4 + 4550) = 0;
                                                                        *((uint32 *)calloc_4 + 4526) = 0;
                                                                        *((uint8 *)calloc_4 + 18472) = -1;
                                                                        value_120 = *((uint32 *)calloc_4 + 4634);
                                                                        if (!value_120)
                                                                            value_120 = 0x7FFFFFFF;
                                                                        *((uint32 *)calloc_4 + 4635) = value_120;
                                                                        *((uint32 *)calloc_4 + 4625) = 0;
                                                                    }
                                                                    value_128 = *((uint32 *)calloc_4 + 4516);
                                                                }
                                                                value_127 = *((uint32 *)calloc_4 + 4517);
                                                            }
                                                            LOW32(value_496) = value_496 + 1;
                                                        } while ((int)value_496 < value_127);
                                                    }
                                                    goto LABEL_501;
                                                }
                                                value_474 = *((int *)calloc_4 + 4630);
                                                value_122 = 12 * value_474;
                                                value_483 = (LOW32(calloc_4[12 * value_474 + 2264]) + 7) >> 3;
                                                if (value_483 <= 0)
                                                    goto LABEL_501;
                                                value_123 = HIGH32(calloc_4[value_122 + 2263]);
                                                LOW32(pointer_103) = 0;
                                                value_473 = (int64)&calloc_4[value_122 + 2270];
                                                LOW32(value_488) = (value_123 + 7) >> 3;
                                                while ((int)value_488 <= 0) {
                                                LABEL_349:
                                                    LOW32(pointer_103) = (uint32)pointer_103 + 1;
                                                    if ((uint32)pointer_103 == value_483)
                                                        goto LABEL_501;
                                                }
                                                LOW32(value_487) = 0;
                                                while (2) {
                                                    if (*((uint32 *)calloc_4 + 4619))
                                                        goto LABEL_358;
                                                    value_139 = *((int *)calloc_4 + 4621);
                                                    value_140 = ((uint32)value_487 + (uint32)pointer_103 * AT(uint32, value_473, 8)) << 6;
                                                    value_141 = *(uint64 *)value_473 + 2LL * value_140;
                                                    if (!*((uint32 *)calloc_4 + 4621)) {
                                                        block_prog_dc_2 = stbi__jpeg_decode_block_prog_dc(
                                                            calloc_4, (uint16 *)(*(uint64 *)value_473 + 2LL * value_140),
                                                            (int64)&calloc_4[210 * *(int *)(value_473 - 64) + 1], value_474);
                                                        calloc_4 = calloc_10;
                                                        if (!block_prog_dc_2)
                                                            goto LABEL_587;
                                                        goto LABEL_358;
                                                    }
                                                    value_142 = *(int *)(value_473 - 60);
                                                    i = *((uint32 *)calloc_4 + 4624);
                                                    value_143 = *((uint32 *)calloc_4 + 4625);
                                                    value_496 = value_141;
                                                    value_144 = 1680 * value_142;
                                                    value_34 = *((uint32 *)calloc_4 + 4623) == 0;
                                                    value_481 = (int64)&calloc_4[210 * value_142 + 841];
                                                    if (!value_34) {
                                                        if (value_143) {
                                                            *((uint32 *)calloc_4 + 4625) = value_143 - 1;
                                                            if ((int)value_139 <= *((uint32 *)calloc_4 + 4622)) {
                                                                i = (uint32)((int)((uint32)0x10000LL << i) >> 16);
                                                                pointer_36 = (uint8 *)(value_494 + value_139);
                                                                value_145 = value_139 - 1;
                                                                do {
                                                                    value_146 = *pointer_36;
                                                                    if (*(uint16 *)(value_141 + 2 * value_146)) {
                                                                        value_147 = *((uint32 *)calloc_4 + 4617);
                                                                        if (value_147 > 0 ||
                                                                            (stbi__grow_buffer_unsafe(calloc_4), calloc_4 = calloc_10,
                                                                             value_141 = value_496,
                                                                             value_147 = *((uint32 *)calloc_10 + 4617), value_147 > 0)) {
                                                                            value_148 = *((uint32 *)calloc_4 + 4616);
                                                                            *((uint32 *)calloc_4 + 4616) = 2 * value_148;
                                                                            *((uint32 *)calloc_4 + 4617) = value_147 - 1;
                                                                            if (value_148 < 0) {
                                                                                value_149 = *(int16 *)(value_141 + 2 * value_146);
                                                                                if ((value_149 & (uint32)i) == 0) {
                                                                                    value_150 = -(int16)i;
                                                                                    if ((int16)value_149 > 0)
                                                                                        value_150 = i;
                                                                                    *(uint16 *)(value_141 + 2 * value_146) =
                                                                                        value_149 + value_150;
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                    ++value_145;
                                                                    ++pointer_36;
                                                                } while (value_145 < *((int *)calloc_4 + 4622));
                                                            }
                                                            goto LABEL_358;
                                                        }
                                                        value_476 = 1680 * value_142;
                                                        LOW32(value_491) = (int)((uint32)0x10000LL << i) >> 16;
                                                        value_479 = -(int)value_491;
                                                        value_151 = *((uint32 *)calloc_4 + 4617);
                                                        value_152 = value_484 + value_144;
                                                        value_480 = value_484 + value_144;
                                                        while (2) {
                                                            if (value_151 <= 15) {
                                                                stbi__grow_buffer_unsafe(calloc_4);
                                                                value_141 = value_496;
                                                                calloc_4 = calloc_10;
                                                            }
                                                            value_153 = *((uint32 *)calloc_4 + 4616);
                                                            value_154 = *(uint8 *)(value_481 + (value_153 >> 23));
                                                            if (value_154 == 255) {
                                                                value_158 = 0;
                                                                do
                                                                    value_159 = value_158++;
                                                                while (HIGH16(value_153) >= *(uint32 *)(value_152 + 4 * value_159 - 68));
                                                                value_160 = *((uint32 *)calloc_4 + 4617);
                                                                if ((uint32)value_158 == 8)
                                                                    goto LABEL_800;
                                                                if (value_160 < (int)value_158 + 9)
                                                                    goto LABEL_801;
                                                                value_161 = *(uint32 *)(value_152 + 4 * value_158) +
                                                                            (*(uint32 *)(value_497 + 4 * value_158 + 36) &
                                                                             (value_153 >> (23 - value_158)));
                                                                if (value_161 > 0xFF)
                                                                    goto LABEL_801;
                                                                value_162 = value_160 - value_158;
                                                                value_157 = value_153 << (value_158 + 9);
                                                                value_154 = value_161;
                                                                value_151 = value_162 - 9;
                                                                *((uint32 *)calloc_4 + 4617) = value_151;
                                                                *((uint32 *)calloc_4 + 4616) = value_157;
                                                            } else {
                                                                value_155 = *((uint8 *)calloc_4 + value_144 + value_154 + 8008);
                                                                value_156 = *((uint32 *)calloc_4 + 4617);
                                                                value_135 = value_156 < value_155;
                                                                value_151 = value_156 - value_155;
                                                                if (value_135)
                                                                    goto LABEL_801;
                                                                value_157 = value_153 << value_155;
                                                                *((uint32 *)calloc_4 + 4616) = value_157;
                                                                *((uint32 *)calloc_4 + 4617) = value_151;
                                                            }
                                                            value_163 = *((uint8 *)calloc_4 + value_144 + value_154 + 7752);
                                                            i = value_163 >> 4;
                                                            if ((value_163 & 0xF) != 1) {
                                                                if ((value_163 & 0xF) != 0)
                                                                    goto LABEL_801;
                                                                value_164 = 15;
                                                                LOW32(value_482) = 0;
                                                                if ((uint8)value_163 <= 0xEFu) {
                                                                    value_164 = 64;
                                                                    *((uint32 *)calloc_4 + 4625) = ~(-1 << i);
                                                                    if ((uint8)value_163 >= 0x10u) {
                                                                        if (value_151 < (int)i) {
                                                                            stbi__grow_buffer_unsafe(calloc_4);
                                                                            calloc_4 = calloc_10;
                                                                            value_141 = value_496;
                                                                            value_151 = *((uint32 *)calloc_10 + 4617);
                                                                        }
                                                                        value_165 = 0;
                                                                        LOW32(value_482) = 0;
                                                                        value_166 = value_151 - i;
                                                                        if (value_151 >= (int)i) {
                                                                            value_167 = *(uint32 *)(value_497 + 4 * i);
                                                                            value_168 = __ROL4__(*((uint32 *)calloc_4 + 4616), i);
                                                                            value_169 = value_168 & ~value_167;
                                                                            value_165 = value_167 & value_168;
                                                                            value_151 = value_166;
                                                                            *((uint32 *)calloc_4 + 4616) = value_169;
                                                                            *((uint32 *)calloc_4 + 4617) = value_166;
                                                                        }
                                                                        *((uint32 *)calloc_4 + 4625) += value_165;
                                                                    }
                                                                }
                                                            LABEL_409:
                                                                LOW32(value_173) = *((uint32 *)calloc_4 + 4622);
                                                                if ((int)value_139 <= (int)value_173) {
                                                                    pointer_37 = (uint8 *)(value_494 + (int)value_139);
                                                                    i = (int)value_139 - 1LL;
                                                                    do {
                                                                        value_175 = *pointer_37;
                                                                        if (*(uint16 *)(value_141 + 2 * value_175)) {
                                                                            if (value_151 > 0 ||
                                                                                (stbi__grow_buffer_unsafe(calloc_4), calloc_4 = calloc_10,
                                                                                 value_141 = value_496,
                                                                                 value_151 = *((uint32 *)calloc_10 + 4617),
                                                                                 value_151 > 0)) {
                                                                                value_176 = *((uint32 *)calloc_4 + 4616);
                                                                                --value_151;
                                                                                *((uint32 *)calloc_4 + 4616) = 2 * value_176;
                                                                                *((uint32 *)calloc_4 + 4617) = value_151;
                                                                                if (value_176 < 0) {
                                                                                    value_177 = *(int16 *)(value_141 + 2 * value_175);
                                                                                    if ((value_177 & (uint32)value_491) == 0) {
                                                                                        if ((int16)value_177 <= 0)
                                                                                            value_174 = value_177 - value_491;
                                                                                        else
                                                                                            value_174 = value_491 + value_177;
                                                                                        *(uint16 *)(value_141 + 2 * value_175) = value_174;
                                                                                    }
                                                                                }
                                                                            }
                                                                        } else {
                                                                            if (!value_164) {
                                                                                LOW32(value_139) = value_139 + 1;
                                                                                *(uint16 *)(value_141 + 2 * value_175) = value_482;
                                                                                break;
                                                                            }
                                                                            --value_164;
                                                                        }
                                                                        value_173 = *((int *)calloc_4 + 4622);
                                                                        ++i;
                                                                        ++pointer_37;
                                                                        LOW32(value_139) = value_139 + 1;
                                                                    } while (i < value_173);
                                                                }
                                                                value_144 = value_476;
                                                                value_152 = value_480;
                                                                if ((int)value_139 > (int)value_173)
                                                                    goto LABEL_358;
                                                                continue;
                                                            }
                                                            break;
                                                        }
                                                        if (value_151 > 0) {
                                                        LABEL_405:
                                                            --value_151;
                                                            value_170 = value_157 < 0;
                                                            value_171 = 2 * value_157;
                                                            value_172 = value_479;
                                                            value_164 = i;
                                                            if (value_170)
                                                                value_172 = value_491;
                                                            *((uint32 *)calloc_4 + 4616) = value_171;
                                                            *((uint32 *)calloc_4 + 4617) = value_151;
                                                        } else {
                                                            stbi__grow_buffer_unsafe(calloc_4);
                                                            calloc_4 = calloc_10;
                                                            value_151 = *((uint32 *)calloc_10 + 4617);
                                                            if (value_151 > 0) {
                                                                value_157 = *((uint32 *)calloc_10 + 4616);
                                                                value_141 = value_496;
                                                                goto LABEL_405;
                                                            }
                                                            value_172 = value_479;
                                                            value_141 = value_496;
                                                            value_164 = i;
                                                        }
                                                        LOW32(value_482) = value_172;
                                                        goto LABEL_409;
                                                    }
                                                    if (value_143)
                                                        goto LABEL_378;
                                                    LOW32(value_491) = i;
                                                    value_178 = (int64)&calloc_4[128 * value_142 + 1745];
                                                    value_179 = *((uint32 *)calloc_4 + 4617);
                                                    value_482 = value_178;
                                                    value_180 = value_484 + value_144;
                                                    while (2) {
                                                        if (value_179 <= 15) {
                                                            stbi__grow_buffer_unsafe(calloc_4);
                                                            value_141 = value_496;
                                                            calloc_4 = calloc_10;
                                                        }
                                                        value_183 = *((uint32 *)calloc_4 + 4616);
                                                        value_184 = value_183 >> 23;
                                                        value_185 = *(int16 *)(value_178 + 2 * value_184);
                                                        if (*(uint16 *)(value_178 + 2 * value_184)) {
                                                            value_186 = *((uint32 *)calloc_4 + 4617);
                                                            value_187 = value_185 & 0xF;
                                                            value_135 = value_186 < value_187;
                                                            value_179 = value_186 - value_187;
                                                            if (value_135)
                                                                goto LABEL_801;
                                                            value_188 = value_183 << value_187;
                                                            value_189 = value_494;
                                                            *((uint32 *)calloc_4 + 4616) = value_188;
                                                            *((uint32 *)calloc_4 + 4617) = value_179;
                                                            value_190 = ((uint8)value_185 >> 4) + value_139;
                                                            LOW32(value_139) = value_190 + 1;
                                                            *(uint16 *)(value_141 + 2LL * AT(uint8, value_190, value_189)) =
                                                                value_185 >> 8 << i;
                                                            goto LABEL_427;
                                                        }
                                                        if (*((int *)calloc_4 + 4617) <= 15) {
                                                            stbi__grow_buffer_unsafe(calloc_4);
                                                            calloc_4 = calloc_10;
                                                            value_141 = value_496;
                                                            value_183 = *((uint32 *)calloc_10 + 4616);
                                                            value_184 = value_183 >> 23;
                                                        }
                                                        value_191 = AT(uint8, value_481, value_184);
                                                        if (value_191 == 255) {
                                                            value_194 = 0;
                                                            do
                                                                value_195 = value_194++;
                                                            while (HIGH16(value_183) >= *(uint32 *)(value_180 + 4 * value_195 - 68));
                                                            value_160 = *((uint32 *)calloc_4 + 4617);
                                                            if ((uint32)value_194 == 8) {
                                                            LABEL_800:
                                                                *((uint32 *)calloc_4 + 4617) = value_160 - 16;
                                                            LABEL_801:
                                                                pointer_40 = (void *)value_493;
                                                            LABEL_586:
                                                                *(&pointer_1bd4d0 + 536745409) = pointer_40;
                                                                goto LABEL_587;
                                                            }
                                                            value_196 = value_194 + 9;
                                                            if (value_160 < (int)value_194 + 9)
                                                                goto LABEL_801;
                                                            value_197 = *(uint32 *)(value_180 + 4 * value_194) +
                                                                        (*(uint32 *)(value_497 + 4 * value_194 + 36) &
                                                                         (value_183 >> (23 - value_194)));
                                                            if (value_197 > 0xFF)
                                                                goto LABEL_801;
                                                            value_198 = value_160 - value_194;
                                                            value_191 = value_197;
                                                            value_179 = value_198 - 9;
                                                            *((uint32 *)calloc_4 + 4617) = value_179;
                                                            *((uint32 *)calloc_4 + 4616) = value_183 << value_196;
                                                        } else {
                                                            value_192 = *((uint8 *)calloc_4 + value_144 + value_191 + 8008);
                                                            value_193 = *((uint32 *)calloc_4 + 4617);
                                                            value_135 = value_193 < value_192;
                                                            value_179 = value_193 - value_192;
                                                            if (value_135)
                                                                goto LABEL_801;
                                                            *((uint32 *)calloc_4 + 4616) = value_183 << value_192;
                                                            *((uint32 *)calloc_4 + 4617) = value_179;
                                                        }
                                                        value_199 = *((uint8 *)calloc_4 + value_144 + value_191 + 7752);
                                                        i = value_199 & 0xF;
                                                        value_200 = value_199 >> 4;
                                                        if ((value_199 & 0xF) != 0) {
                                                            value_201 = *(uint8 *)(value_200 + (int)value_139 + value_494);
                                                            if (value_179 < (int)i) {
                                                                value_480 = *((uint8 *)calloc_4 + value_144 + value_191 + 7752) >> 4;
                                                                stbi__grow_buffer_unsafe(calloc_4);
                                                                calloc_4 = calloc_10;
                                                                value_200 = value_480;
                                                                value_141 = value_496;
                                                                value_179 = *((uint32 *)calloc_10 + 4617);
                                                            }
                                                            value_182 = 0;
                                                            value_202 = value_179 - i;
                                                            if (value_179 >= (int)i) {
                                                                value_203 = *((uint32 *)calloc_4 + 4616);
                                                                value_204 = *(uint32 *)(value_497 + 4 * i);
                                                                value_205 = __ROL4__(value_203, i);
                                                                *((uint32 *)calloc_4 + 4616) = value_205 & ~value_204;
                                                                value_206 = 0;
                                                                *((uint32 *)calloc_4 + 4617) = value_202;
                                                                if (value_203 >= 0)
                                                                    value_206 = *(uint32 *)(value_478 + 4 * i);
                                                                value_181 = value_204 & value_205;
                                                                value_179 = value_202;
                                                                value_182 = value_206 + value_181;
                                                            }
                                                            i = (uint32)value_491;
                                                            LOW32(value_139) = value_200 + value_139 + 1;
                                                            *(uint16 *)(value_141 + 2 * value_201) = value_182 << value_491;
                                                            value_178 = value_482;
                                                        LABEL_427:
                                                            if ((int)value_139 > *((uint32 *)calloc_4 + 4622))
                                                                goto LABEL_358;
                                                            continue;
                                                        }
                                                        break;
                                                    }
                                                    if (value_199 > 0xEFu) {
                                                        i = (uint32)value_491;
                                                        LOW32(value_139) = value_139 + 16;
                                                        goto LABEL_427;
                                                    }
                                                    value_143 = 1 << value_200;
                                                    *((uint32 *)calloc_4 + 4625) = 1 << value_200;
                                                    if (value_199 >= 0x10u) {
                                                        value_207 = value_199 >> 4;
                                                        if (value_179 < value_200) {
                                                            i = (int64)calloc_10;
                                                            stbi__grow_buffer_unsafe(calloc_10);
                                                            value_179 = AT(uint32, i, 18468);
                                                        }
                                                        value_208 = 0;
                                                        value_135 = value_179 < (int)value_207;
                                                        value_209 = value_179 - value_207;
                                                        if (!value_135) {
                                                            pointer_38 = calloc_10;
                                                            value_210 = __ROL4__(*((uint32 *)calloc_10 + 4616), value_207);
                                                            value_211 = *(uint32 *)(value_497 + 4 * value_207);
                                                            value_212 = value_210 & ~value_211;
                                                            value_208 = value_211 & value_210;
                                                            *((uint32 *)calloc_10 + 4616) = value_212;
                                                            *((uint32 *)pointer_38 + 4617) = value_209;
                                                        }
                                                        calloc_4 = calloc_10;
                                                        value_143 = *((uint32 *)calloc_10 + 4625) + value_208;
                                                    }
                                                LABEL_378:
                                                    *((uint32 *)calloc_4 + 4625) = value_143 - 1;
                                                LABEL_358:
                                                    value_138 = *((uint32 *)calloc_4 + 4635);
                                                    *((uint32 *)calloc_4 + 4635) = value_138 - 1;
                                                    if (value_138 > 1) {
                                                    LABEL_356:
                                                        LOW32(value_487) = value_487 + 1;
                                                        if ((uint32)value_487 == (uint32)value_488)
                                                            goto LABEL_349;
                                                        continue;
                                                    }
                                                    break;
                                                }
                                                if (*((int *)calloc_4 + 4617) <= 23) {
                                                    stbi__grow_buffer_unsafe(calloc_4);
                                                    calloc_4 = calloc_10;
                                                }
                                                value_136 = *((uint8 *)calloc_4 + 18472);
                                                if ((value_136 & 0xF8) == 0xD0) {
                                                    calloc_4[2308] = 0;
                                                    *((uint32 *)calloc_4 + 4619) = 0;
                                                    *((uint32 *)calloc_4 + 4598) = 0;
                                                    *((uint32 *)calloc_4 + 4574) = 0;
                                                    *((uint32 *)calloc_4 + 4550) = 0;
                                                    *((uint32 *)calloc_4 + 4526) = 0;
                                                    *((uint8 *)calloc_4 + 18472) = -1;
                                                    value_137 = *((uint32 *)calloc_4 + 4634);
                                                    if (!value_137)
                                                        value_137 = 0x7FFFFFFF;
                                                    *((uint32 *)calloc_4 + 4635) = value_137;
                                                    *((uint32 *)calloc_4 + 4625) = 0;
                                                    goto LABEL_356;
                                                }
                                            LABEL_502:
                                                if (value_136 == -1) {
                                                    while (2) {
                                                        i = *calloc_4;
                                                        if (!*(uint64 *)(*calloc_4 + 16))
                                                            goto LABEL_529;
                                                        value_233 = (*(int64(**)(uint64, double, double, double, double))(i + 32))(
                                                            AT(uint64, i, 40), *(double *)&wide_5, *(double *)vector_2.m128i_i64,
                                                            *(double *)vector_3.m128i_i64, *(double *)vector_4.m128i_i64);
                                                        calloc_4 = calloc_10;
                                                        if (!value_233)
                                                            goto LABEL_504;
                                                        if (AT(uint32, i, 48)) {
                                                        LABEL_529:
                                                            if (AT(uint64, i, 192) >= AT(uint64, i, 200))
                                                                break;
                                                        LABEL_504:
                                                            value_224 = *calloc_4;
                                                            text_4 = *(char **)(*calloc_4 + 192);
                                                            if ((uint64)text_4 >= *(uint64 *)(*calloc_4 + 200)) {
                                                                if (AT(uint32, value_224, 48)) {
                                                                    text_5 = (char *)(value_224 + 56);
                                                                    value_226 = (*(int64(**)(uint64, int64, uint64))(value_224 + 16))(
                                                                        AT(uint64, value_224, 40), value_224 + 56,
                                                                        AT(uint32, value_224, 52));
                                                                    AT(uint32, value_224, 184) +=
                                                                        AT(uint32, value_224, 192) - AT(uint32, value_224, 208);
                                                                    if (value_226) {
                                                                        value_227 = value_226;
                                                                        value_225 = *text_5;
                                                                        text_6 = &text_5[value_227];
                                                                    } else {
                                                                        AT(uint32, value_224, 48) = 0;
                                                                        text_6 = (char *)(value_224 + 57);
                                                                        AT(uint8, value_224, 56) = 0;
                                                                        value_225 = 0;
                                                                    }
                                                                    calloc_4 = calloc_10;
                                                                    AT(uint64, value_224, 200) = text_6;
                                                                    AT(uint64, value_224, 192) = value_224 + 57;
                                                                } else {
                                                                    value_225 = 0;
                                                                }
                                                            } else {
                                                                AT(uint64, value_224, 192) = text_4 + 1;
                                                                value_225 = *text_4;
                                                            }
                                                        LABEL_514:
                                                            if (value_225 != -1)
                                                                continue;
                                                            i = *calloc_4;
                                                            if (*(uint64 *)(*calloc_4 + 16)) {
                                                                value_228 = (*(int64(**)(uint64))(i + 32))(AT(uint64, i, 40));
                                                                calloc_4 = calloc_10;
                                                                if (value_228) {
                                                                    if (!AT(uint32, i, 48))
                                                                        break;
                                                                    goto LABEL_518;
                                                                }
                                                            } else {
                                                            LABEL_518:
                                                                if (AT(uint64, i, 192) >= AT(uint64, i, 200))
                                                                    break;
                                                            }
                                                            value_229 = *calloc_4;
                                                            text_7 = *(char **)(*calloc_4 + 192);
                                                            if ((uint64)text_7 < *(uint64 *)(*calloc_4 + 200)) {
                                                                AT(uint64, value_229, 192) = text_7 + 1;
                                                                value_225 = *text_7;
                                                            } else if (AT(uint32, value_229, 48)) {
                                                                i = value_229 + 56;
                                                                value_230 = (*(int64(**)(uint64, int64, uint64))(value_229 + 16))(
                                                                    AT(uint64, value_229, 40), value_229 + 56, AT(uint32, value_229, 52));
                                                                AT(uint32, value_229, 184) +=
                                                                    AT(uint32, value_229, 192) - AT(uint32, value_229, 208);
                                                                if (value_230) {
                                                                    value_231 = value_230;
                                                                    value_225 = *(uint8 *)i;
                                                                    value_232 = i + value_231;
                                                                } else {
                                                                    AT(uint32, value_229, 48) = 0;
                                                                    value_232 = value_229 + 57;
                                                                    AT(uint8, value_229, 56) = 0;
                                                                    value_225 = 0;
                                                                }
                                                                calloc_4 = calloc_10;
                                                                AT(uint64, value_229, 200) = value_232;
                                                                AT(uint64, value_229, 192) = value_229 + 57;
                                                            } else {
                                                                value_225 = 0;
                                                            }
                                                            if ((uint8)(value_225 - 1) <= 0xFDu)
                                                                goto LABEL_531;
                                                            goto LABEL_514;
                                                        }
                                                        break;
                                                    }
                                                    value_225 = -1;
                                                LABEL_531:
                                                    *((uint8 *)calloc_4 + 18472) = value_225;
                                                }
                                                stbi_get_marker_3 = stbi__get_marker(calloc_4);
                                                calloc_4 = calloc_10;
                                                value_86 = 1;
                                                if ((stbi_get_marker_3 & 0xF8) == 0xD0) {
                                                LABEL_239:
                                                    stbi_get_marker_3 = stbi__get_marker(calloc_4);
                                                    calloc_4 = calloc_10;
                                                }
                                            }
                                        }
                                        goto LABEL_583;
                                    }
                                }
                                value_60 = 4293961008LL;
                            LABEL_535:
                                *(&pointer_1bd4d0 + 536745409) = (uint8 *)((char *)&pointer_1bd4d0 + value_60);
                                return 0;
                            }
                            pointer_43 = (uint8 *)pointer_5;
                            calloc_6 = (int *)calloc(1u, 0x3660u);
                            if (!calloc_6) {
                            LABEL_583:
                                value_60 = 4293961142LL;
                                goto LABEL_535;
                            }
                            calloc_7 = calloc_6;
                            if (!(uint32)stbi__gif_header(pointer_1, calloc_6, pointer_104, 0))
                                goto LABEL_579;
                            if ((uint32)*calloc_7 > 0x1FFFFFFF || (value_244 = calloc_7[1], value_245 = 4 * *calloc_7, value_244 < 0) ||
                                value_244 && 0x7FFFFFFFu / value_244 < value_245) {
                                value_246 = 4293959806LL;
                                goto LABEL_578;
                            }
                            calloc_8 = calloc(1u, value_244 * value_245);
                            *((uint64 *)calloc_7 + 1) = calloc_8;
                            if (!calloc_8) {
                                malloc_2 = 0;
                                *(&pointer_1bd4d0 + 536745409) = (uint8 *)((char *)&pointer_1bd4d0 + 4293961142LL);
                                goto LABEL_582;
                            }
                            pointer_45 = (uint8 *)pointer_5;
                            value_500 = (int64)calloc_7;
                            while (1) {
                            LABEL_608:
                                pointer_46 = (int64 *)*((uint64 *)pointer_1 + 24);
                                pointer_47 = (int64 *)*((uint64 *)pointer_1 + 25);
                                if (pointer_46 >= pointer_47) {
                                    if (!pointer_1[12])
                                        goto LABEL_789;
                                    pointer_49 = pointer_45;
                                    value_253 = (*((int64(**)(uint64, uint8 *, uint64, double, double, double, double))pointer_1 + 2))(
                                        *((uint64 *)pointer_1 + 5), pointer_45, (uint32)pointer_1[13], *(double *)vector_1.m128i_i64,
                                        *(double *)vector_2.m128i_i64, *(double *)vector_3.m128i_i64, *(double *)vector_4.m128i_i64);
                                    pointer_1[46] += pointer_1[48] - pointer_1[52];
                                    if (value_253) {
                                        value_252 = *pointer_49;
                                        pointer_48 = calloc_10;
                                        pointer_45 = pointer_49;
                                        pointer_47 = (int64 *)&pointer_49[value_253];
                                    } else {
                                        pointer_48 = calloc_10;
                                        pointer_1[12] = 0;
                                        *((uint8 *)pointer_1 + 56) = 0;
                                        value_252 = 0;
                                        pointer_45 = pointer_49;
                                        pointer_47 = pointer_48;
                                    }
                                    *((uint64 *)pointer_1 + 25) = pointer_47;
                                    *((uint64 *)pointer_1 + 24) = pointer_48;
                                } else {
                                    pointer_48 = (int64 *)((char *)pointer_46 + 1);
                                    *((uint64 *)pointer_1 + 24) = (char *)pointer_46 + 1;
                                    value_252 = *(uint8 *)pointer_46;
                                }
                                if (value_252 != 33) {
                                    if (value_252 == 59)
                                        goto LABEL_579;
                                    if (value_252 == 44) {
                                        calloc_9 = calloc_7;
                                        stbi_get16le_2 = stbi__get16le(pointer_1);
                                        LOW32(pointer_104) = stbi__get16le(pointer_1);
                                        stbi_get16le_3 = stbi__get16le(pointer_1);
                                        stbi_get16le_4 = stbi__get16le(pointer_1);
                                        value_265 = stbi_get16le_3 + stbi_get16le_2;
                                        if (stbi_get16le_3 + stbi_get16le_2 > *calloc_9 ||
                                            (value_266 = (uint32)pointer_104 + stbi_get16le_4, value_266 > AT(uint32, value_500, 4))) {
                                            value_267 = 4293961219LL;
                                            goto LABEL_678;
                                        }
                                        value_399 = 4 * *calloc_9;
                                        pointer_87 = (uint32 *)value_500;
                                        value_400 = 4 * stbi_get16le_2;
                                        value_401 = value_399 * value_266;
                                        value_402 = value_399 * (uint32)pointer_104;
                                        AT(uint32, value_500, 84) = value_399;
                                        pointer_87[15] = value_400;
                                        pointer_87[16] = value_402;
                                        pointer_87[17] = 4 * value_265;
                                        pointer_87[18] = value_401;
                                        if (stbi_get16le_3)
                                            value_401 = value_402;
                                        pointer_87[19] = value_400;
                                        pointer_87[20] = value_401;
                                        pointer_88 = (uint8 *)*((uint64 *)pointer_1 + 24);
                                        if ((uint64)pointer_88 < *((uint64 *)pointer_1 + 25)) {
                                            *((uint64 *)pointer_1 + 24) = pointer_88 + 1;
                                            value_403 = *pointer_88;
                                            goto LABEL_980;
                                        }
                                        if (!pointer_1[12]) {
                                            value_406 = value_500;
                                            pointer_90 = (int64 *)(value_500 + 48);
                                            AT(uint32, value_500, 56) = 0;
                                            AT(uint32, value_406, 52) = value_399;
                                            AT(uint32, value_406, 48) = 0;
                                            value_490 = (int64)pointer_90;
                                            goto LABEL_983;
                                        }
                                        value_404 = (*((int64(**)(uint64, uint8 *, uint64, double, double, double, double))pointer_1 + 2))(
                                            *((uint64 *)pointer_1 + 5), pointer_43, (uint32)pointer_1[13], *(double *)vector_1.m128i_i64,
                                            *(double *)vector_2.m128i_i64, *(double *)vector_3.m128i_i64, *(double *)vector_4.m128i_i64);
                                        pointer_1[46] += pointer_1[48] - pointer_1[52];
                                        if (value_404) {
                                            value_405 = value_404;
                                            value_403 = *pointer_43;
                                            pointer_89 = (int64 *)&pointer_43[value_405];
                                        } else {
                                            pointer_89 = calloc_10;
                                            pointer_1[12] = 0;
                                            *((uint8 *)pointer_1 + 56) = 0;
                                            value_403 = 0;
                                        }
                                        pointer_91 = calloc_10;
                                        value_407 = value_500;
                                        *((uint64 *)pointer_1 + 25) = pointer_89;
                                        *((uint64 *)pointer_1 + 24) = pointer_91;
                                        value_399 = AT(uint32, value_407, 84);
                                    LABEL_980:
                                        value_408 = value_500;
                                        value_409 = 8 * value_399;
                                        if ((value_403 & 0x40) == 0)
                                            value_409 = value_399;
                                        AT(uint32, value_500, 56) = value_403;
                                        AT(uint32, value_408, 52) = value_409;
                                        value_490 = value_408 + 48;
                                        AT(uint32, value_408, 48) = (value_403 << 25 >> 31) & 3;
                                        if ((value_403 & 0x80u) != 0) {
                                            pointer_92 = (int64 *)(value_500 + 13152);
                                            stbi__gif_parse_colortable(pointer_1, value_500 + 13152, 2 << (value_403 & 7));
                                        } else {
                                        LABEL_983:
                                            if (AT(char, value_500, 16) >= 0) {
                                                value_267 = 4293959842LL;
                                            LABEL_678:
                                                *(&pointer_1bd4d0 + 536745409) = (uint8 *)((char *)&pointer_1bd4d0 + value_267);
                                            LABEL_679:
                                                calloc_7 = (int *)value_500;
                                            LABEL_579:
                                                if (*((uint64 *)calloc_7 + 1))
                                                LABEL_580:
                                                    free();
                                            LABEL_581:
                                                malloc_2 = 0;
                                                goto LABEL_582;
                                            }
                                            pointer_92 = (int64 *)(value_500 + 12384);
                                        }
                                        value_410 = value_500;
                                        AT(uint64, value_500, 40) = pointer_92;
                                        value_411 = AT(uint32, value_410, 20);
                                        if ((int)value_411 >= 0 && AT(int, value_500, 28) < 0) {
                                            value_412 = 3 * value_411;
                                            LOW32(buffer_1[0]) = -16777216;
                                            value_413 = *(uint8 *)(value_500 + value_412 + 12386);
                                            LOW16(value_412) = *(uint16 *)(value_500 + value_412 + 12384);
                                            BYTE2(buffer_1[0]) = value_413;
                                            value_414 = AT(uint32, value_500, 4) * AT(uint32, value_500, 84);
                                            LOW16(buffer_1[0]) = value_412;
                                            if (value_414 > 0) {
                                                value_415 = value_500;
                                                value_416 = 0;
                                                do {
                                                    *(uint8 *)(AT(uint64, value_415, 8) + value_416) =
                                                        *((uint8 *)buffer_1 + (value_416 & 3));
                                                    ++value_416;
                                                } while (value_416 < AT(int, value_415, 4) * (int64)AT(int, value_415, 84));
                                            }
                                        }
                                        pointer_93 = (uint8 *)*((uint64 *)pointer_1 + 24);
                                        value_492 = 4293960435LL;
                                        if ((uint64)pointer_93 < *((uint64 *)pointer_1 + 25)) {
                                            *((uint64 *)pointer_1 + 24) = pointer_93 + 1;
                                            value_417 = *pointer_93;
                                            goto LABEL_999;
                                        }
                                        if (!pointer_1[12])
                                            goto LABEL_1000;
                                        value_418 = (*((int64(**)(uint64, uint8 *, uint64, double, double, double, double))pointer_1 + 2))(
                                            *((uint64 *)pointer_1 + 5), pointer_43, (uint32)pointer_1[13], *(double *)vector_1.m128i_i64,
                                            *(double *)vector_2.m128i_i64, *(double *)vector_3.m128i_i64, *(double *)vector_4.m128i_i64);
                                        pointer_1[46] += pointer_1[48] - pointer_1[52];
                                        if (value_418) {
                                            value_419 = value_418;
                                            value_417 = *pointer_43;
                                            pointer_94 = (int64 *)&pointer_43[value_419];
                                        } else {
                                            pointer_94 = calloc_10;
                                            pointer_1[12] = 0;
                                            *((uint8 *)pointer_1 + 56) = 0;
                                            value_417 = 0;
                                        }
                                        pointer_95 = calloc_10;
                                        *((uint64 *)pointer_1 + 25) = pointer_94;
                                        *((uint64 *)pointer_1 + 24) = pointer_95;
                                    LABEL_999:
                                        if ((uint8)(value_417 - 9) < 0xF9u) {
                                        LABEL_1000:
                                            value_492 += (int64)&pointer_1bd4d0;
                                        LABEL_1001:
                                            *(&pointer_1bd4d0 + 536745409) = (uint8 *)value_492;
                                            goto LABEL_679;
                                        }
                                        malloc_12 = (uint32)(1 << value_417);
                                        if (value_417 < 3u || value_500 + 4190 < value_500 + malloc_12 + 92 &&
                                                                  value_500 + 92 < value_500 + 2 * malloc_12 + 4190) {
                                        LABEL_1005:
                                            malloc_10 = malloc_12;
                                            text_13 = (char *)(value_500 + 92);
                                            text_14 = (char *)(value_500 + 4190);
                                            value_420 = 0;
                                            do {
                                                *(uint16 *)&text_14[2 * value_420] = 0;
                                                text_13[value_420] = value_420;
                                                ++value_420;
                                            } while (malloc_10 != value_420);
                                            goto LABEL_1007;
                                        }
                                        if (value_417 >= 5u) {
                                            vector_1 = (Vec128)stb_image_block_16c4c0;
                                            vector_2 = v_pbroadcastb((Vec128)(uint8)stb_image_byte_1bce1f);
                                            vector_4 = v_pbroadcastb((Vec128)(uint8)stb_image_byte_1bce20);
                                            value_457 = value_500;
                                            value_456 = (uint16)malloc_12 & 0xFFE0;
                                            value_458 = 0;
                                            vector_3.m128i_i64[0] = 0;
                                            do {
                                                vector_160 = v_paddb(vector_1, vector_2);
                                                *(uint128 *)(value_457 + 2 * value_458 + 4190) = 0u;
                                                *(uint128 *)(value_457 + 2 * value_458 + 4206) = 0u;
                                                *(uint128 *)(value_457 + 2 * value_458 + 4222) = 0u;
                                                *(uint128 *)(value_457 + 2 * value_458 + 4238) = 0u;
                                                *(Vec128 *)(value_457 + value_458 + 92) = vector_1;
                                                vector_1 = v_paddb(vector_1, vector_4);
                                                *(Vec128 *)(value_457 + value_458 + 108) = vector_160;
                                                value_458 += 32;
                                            } while (value_456 != value_458);
                                            if (!value_456)
                                                goto LABEL_1067;
                                        } else {
                                            value_456 = 0;
                                        LABEL_1067:
                                            vector_1.m128i_i64[0] = stb_image_long_16d218;
                                            vector_1.m128i_i64[1] = stb_image_long_16d218;
                                            vector_3 = v_pbroadcastb((Vec128)(uint8)stb_image_byte_1bce21);
                                            value_459 = value_500;
                                            value_460 = (uint16)malloc_12 & 0xFFF8;
                                            vector_2 = AS(Vec128, 0u);
                                            do {
                                                *(uint128 *)(value_459 + 2 * value_456 + 4190) = 0u;
                                                *(uint64 *)(value_459 + value_456 + 92) = vector_1.m128i_i64[0];
                                                value_456 += 8;
                                                vector_1 = v_paddb(vector_1, vector_3);
                                            } while (value_460 != value_456);
                                            if (!value_460)
                                                goto LABEL_1005;
                                        }
                                    LABEL_1007:
                                        value_421 = (int64)&pointer_1bd4d0;
                                        LOW8(value_422) = 1;
                                        value_423 = -1;
                                        value_424 = 0;
                                        LOW32(pointer_104) = 0;
                                        LOW32(value_495) = 0;
                                        value_425 = value_417 + 1;
                                        value_426 = (2 << value_417) - 1;
                                        LOW32(text_16) = value_425;
                                        LOW32(value_489) = value_426;
                                        LOW32(value_493) = malloc_12 + 1;
                                        LOW32(value_427) = malloc_12 + 2;
                                        LOW32(value_484) = malloc_12 + 2;
                                        value_492 = (int64)&pointer_1bd4d0 + 4293961060LL;
                                        while (2) {
                                            while (2) {
                                                value_428 = value_425;
                                                LOW8(value_497) = value_422;
                                                LOW32(value_498) = value_423;
                                                LOW32(value_494) = value_426;
                                                value_499 = (uint32)value_427;
                                                if (value_424 >= value_425) {
                                                    value_429 = value_495;
                                                } else {
                                                    pointer_96 = (int64 *)*((uint64 *)pointer_1 + 24);
                                                    pointer_97 = (int64 *)*((uint64 *)pointer_1 + 25);
                                                    value_429 = value_495;
                                                    do {
                                                        if (!value_429) {
                                                            if (pointer_96 >= pointer_97) {
                                                                if (!pointer_1[12])
                                                                    goto LABEL_1095;
                                                                value_433 =
                                                                    (*((int64(**)(uint64, uint8 *, uint64, double, double, double,
                                                                                  double))pointer_1 +
                                                                       2))(*((uint64 *)pointer_1 + 5), pointer_43, (uint32)pointer_1[13],
                                                                           *(double *)vector_1.m128i_i64, *(double *)vector_2.m128i_i64,
                                                                           *(double *)vector_3.m128i_i64, *(double *)vector_4.m128i_i64);
                                                                pointer_1[46] += pointer_1[48] - pointer_1[52];
                                                                if (value_433) {
                                                                    value_432 = *pointer_43;
                                                                    pointer_97 = (int64 *)&pointer_43[value_433];
                                                                } else {
                                                                    pointer_97 = calloc_10;
                                                                    pointer_1[12] = 0;
                                                                    *((uint8 *)pointer_1 + 56) = 0;
                                                                    value_432 = 0;
                                                                }
                                                                pointer_96 = calloc_10;
                                                                *((uint64 *)pointer_1 + 25) = pointer_97;
                                                                *((uint64 *)pointer_1 + 24) = pointer_96;
                                                            } else {
                                                                *((uint64 *)pointer_1 + 24) = (char *)pointer_96 + 1;
                                                                value_432 = *(uint8 *)pointer_96;
                                                                pointer_96 = (int64 *)((char *)pointer_96 + 1);
                                                            }
                                                            if (!value_432) {
                                                            LABEL_1095:
                                                                value_465 = AT(uint64, value_500, 8);
                                                                if ((int *)value_465 == pointer_1 || !value_465) {
                                                                    if (value_465)
                                                                        goto LABEL_580;
                                                                    goto LABEL_581;
                                                                }
                                                                value_466 = value_500;
                                                                malloc_2 = AT(uint64, value_500, 8);
                                                                *pointer_102 = *(uint32 *)value_500;
                                                                *pointer_101 = AT(uint32, value_466, 4);
                                                            LABEL_582:
                                                                free();
                                                                return malloc_2;
                                                            }
                                                            value_429 = value_432;
                                                        }
                                                        if (pointer_96 < pointer_97) {
                                                            *((uint64 *)pointer_1 + 24) = (char *)pointer_96 + 1;
                                                            value_430 = *(uint8 *)pointer_96;
                                                            pointer_96 = (int64 *)((char *)pointer_96 + 1);
                                                        } else if (pointer_1[12]) {
                                                            value_434 =
                                                                (*((int64(**)(uint64, uint8 *, uint64, double, double, double,
                                                                              double))pointer_1 +
                                                                   2))(*((uint64 *)pointer_1 + 5), pointer_43, (uint32)pointer_1[13],
                                                                       *(double *)vector_1.m128i_i64, *(double *)vector_2.m128i_i64,
                                                                       *(double *)vector_3.m128i_i64, *(double *)vector_4.m128i_i64);
                                                            pointer_1[46] += pointer_1[48] - pointer_1[52];
                                                            if (value_434) {
                                                                value_430 = *pointer_43;
                                                                pointer_97 = (int64 *)&pointer_43[value_434];
                                                            } else {
                                                                pointer_97 = calloc_10;
                                                                pointer_1[12] = 0;
                                                                *((uint8 *)pointer_1 + 56) = 0;
                                                                value_430 = 0;
                                                            }
                                                            pointer_96 = calloc_10;
                                                            *((uint64 *)pointer_1 + 25) = pointer_97;
                                                            *((uint64 *)pointer_1 + 24) = pointer_96;
                                                        } else {
                                                            value_430 = 0;
                                                        }
                                                        --value_429;
                                                        value_431 = value_430 << value_424;
                                                        value_424 += 8;
                                                        LOW32(pointer_104) = value_431 | (uint32)pointer_104;
                                                    } while (value_424 < value_428);
                                                }
                                                LOW32(value_495) = value_429;
                                                value_426 = value_489;
                                                value_425 = (int)text_16;
                                                value_424 -= value_428;
                                                value_422 = 0;
                                                value_423 = -1;
                                                value_435 = value_494 & (uint32)pointer_104;
                                                LOW32(pointer_104) = (int)pointer_104 >> value_428;
                                                value_427 = (uint32)value_484;
                                                if (value_435 == (uint32)malloc_12)
                                                    continue;
                                                break;
                                            }
                                            if (value_435 != (uint32)value_493) {
                                                if ((value_435 > (int)value_499) | value_497 & 1) {
                                                    text_15 = (char *)&pointer_1bd4d0 + 4293961060LL;
                                                    if (value_435 <= (int)value_499)
                                                        text_15 = (char *)&pointer_1bd4d0 + 4293959453LL;
                                                    value_492 = (int64)text_15;
                                                    goto LABEL_1001;
                                                }
                                                value_421 = 4096;
                                                value_436 = value_435;
                                                if (value_435 == (uint32)value_499) {
                                                    if ((int)value_498 < 0)
                                                        goto LABEL_1001;
                                                    LOW8(value_437) = value_498;
                                                    if ((uint32)value_498 >= (uint32)malloc_12) {
                                                        value_437 = value_498;
                                                        do
                                                            value_437 = *(uint16 *)(value_500 + 2LL * value_437 + 4190);
                                                        while ((uint32)malloc_12 <= value_437);
                                                    }
                                                    value_470 = value_437;
                                                    value_436 = value_498;
                                                    value_421 = 4095;
                                                }
                                                if ((int)value_436 >= (int)malloc_12) {
                                                    value_438 = value_500;
                                                    malloc_11 = malloc_12;
                                                    value_421 = (uint32)value_421;
                                                    do {
                                                        value_439 = *(uint8 *)(value_438 + value_436 + 92);
                                                        value_436 = *(uint16 *)(value_438 + 2LL * value_436 + 4190);
                                                        *(&value_468 + value_421--) = value_439;
                                                    } while (malloc_11 <= value_436);
                                                }
                                                value_170 = (int)value_498 < 0;
                                                *((uint8 *)buffer_1 + (int)value_421 - 1) = value_436;
                                                if (value_170 || (value_440 = value_499, value_441 = value_500, value_442 = (int)value_499,
                                                                  *(uint16 *)(value_500 + 2LL * (int)value_499 + 4190) = value_498,
                                                                  *(uint8 *)(value_441 + value_442 + 92) = value_436, value_440 > 4095)) {
                                                    value_426 = value_494;
                                                    LOW32(value_427) = value_499;
                                                } else {
                                                    LOW32(value_427) = value_499 + 1;
                                                    if ((int)value_499 < (int)value_494 || (uint32)value_499 == 4095)
                                                        value_426 = value_494;
                                                    else
                                                        value_426 = ~(-1 << ++value_428);
                                                }
                                                value_425 = value_428;
                                                LOW8(value_422) = 0;
                                                value_423 = value_435;
                                                if ((int)value_421 <= 4096) {
                                                    value_443 = (int)value_421 - 1LL;
                                                    do {
                                                        value_421 = value_500;
                                                        value_444 = AT(uint32, value_500, 80);
                                                        if (value_444 >= AT(uint32, value_500, 72))
                                                            break;
                                                        value_445 = *((uint8 *)buffer_1 + value_443);
                                                        value_446 = AT(uint32, value_500, 76);
                                                        if (AT(uint32, value_500, 28) != (uint32)value_445) {
                                                            value_447 = value_500;
                                                            value_448 = 3 * value_445;
                                                            value_449 = value_444 + value_446;
                                                            value_450 = AT(uint64, value_500, 40);
                                                            value_451 = AT(uint64, value_500, 8);
                                                            AT(uint8, value_451, value_449) = AT(uint8, value_450, value_448);
                                                            *(uint8 *)(value_451 + value_449 + 1) = *(uint8 *)(value_450 + value_448 + 1);
                                                            *(uint8 *)(value_451 + value_449 + 2) = *(uint8 *)(value_450 + value_448 + 2);
                                                            *(uint8 *)(value_451 + value_449 + 3) = -1;
                                                            value_446 = AT(uint32, value_447, 76);
                                                        }
                                                        pointer_98 = (uint32 *)value_500;
                                                        value_421 = (uint32)(value_446 + 4);
                                                        AT(uint32, value_500, 76) = value_421;
                                                        if ((int)value_421 >= pointer_98[17]) {
                                                            value_421 = (uint32)pointer_98[18];
                                                            pointer_98[19] = pointer_98[15];
                                                            value_452 = pointer_98[13] + pointer_98[20];
                                                            pointer_98[20] = value_452;
                                                            if (value_452 >= (int)value_421) {
                                                                value_453 = *(uint32 *)value_490;
                                                                do {
                                                                    if (value_453 <= 0)
                                                                        break;
                                                                    value_454 = pointer_98[21] << value_453--;
                                                                    pointer_98[13] = value_454;
                                                                    value_455 = pointer_98[16] + (value_454 >> 1);
                                                                    pointer_98[20] = value_455;
                                                                    pointer_98[12] = value_453;
                                                                } while (value_455 >= (int)value_421);
                                                            }
                                                        }
                                                        ++value_443;
                                                    } while ((uint32)value_443 != 4096);
                                                    LOW8(value_422) = 0;
                                                    value_423 = value_435;
                                                }
                                                continue;
                                            }
                                            break;
                                        }
                                        if ((uint32)value_495) {
                                            if ((value_495 & 0x80000000) != 0LL) {
                                                *((uint64 *)pointer_1 + 24) = *((uint64 *)pointer_1 + 25);
                                                goto LABEL_1084;
                                            }
                                            if (*((uint64 *)pointer_1 + 2)) {
                                                pointer_99 = (int64 *)*((uint64 *)pointer_1 + 25);
                                                value_461 = *((uint64 *)pointer_1 + 24);
                                                value_462 = (uint32)((uint32)pointer_99 - value_461);
                                                value_463 = (uint32)(value_495 - value_462);
                                                if ((int)value_495 > (int)value_462) {
                                                    *((uint64 *)pointer_1 + 24) = pointer_99;
                                                    goto LABEL_1082;
                                                }
                                            } else {
                                                value_461 = *((uint64 *)pointer_1 + 24);
                                            }
                                            value_427 = value_461 + (uint32)value_495;
                                            *((uint64 *)pointer_1 + 24) = value_427;
                                            goto LABEL_1084;
                                        }
                                        while (1) {
                                        LABEL_1084:
                                            value_462 = *((uint64 *)pointer_1 + 24);
                                            pointer_100 = (int64 *)*((uint64 *)pointer_1 + 25);
                                            if (value_462 >= (uint64)pointer_100) {
                                                if (!pointer_1[12])
                                                    goto LABEL_1095;
                                                value_464 = (*((int64(**)(uint64, uint8 *, uint64, uint64, int64, int64, double, double,
                                                                          double, double))pointer_1 +
                                                               2))(*((uint64 *)pointer_1 + 5), pointer_43, (uint32)pointer_1[13], value_427,
                                                                   value_421, value_422, *(double *)vector_1.m128i_i64,
                                                                   *(double *)vector_2.m128i_i64, *(double *)vector_3.m128i_i64,
                                                                   *(double *)vector_4.m128i_i64);
                                                pointer_1[46] += pointer_1[48] - pointer_1[52];
                                                if (value_464) {
                                                    LOW8(value_462) = *pointer_43;
                                                    pointer_100 = (int64 *)&pointer_43[value_464];
                                                } else {
                                                    pointer_100 = calloc_10;
                                                    pointer_1[12] = 0;
                                                    *((uint8 *)pointer_1 + 56) = 0;
                                                    LOW8(value_462) = 0;
                                                }
                                                pointer_99 = calloc_10;
                                                *((uint64 *)pointer_1 + 25) = pointer_100;
                                                *((uint64 *)pointer_1 + 24) = pointer_99;
                                            } else {
                                                pointer_99 = (int64 *)(value_462 + 1);
                                                *((uint64 *)pointer_1 + 24) = value_462 + 1;
                                                LOW8(value_462) = *(uint8 *)value_462;
                                            }
                                            if (!(uint8)value_462)
                                                goto LABEL_1095;
                                            value_462 = (uint8)value_462;
                                            if (*((uint64 *)pointer_1 + 2)) {
                                                value_463 = (uint32)(uint8)value_462 - ((uint32)pointer_100 - (uint32)pointer_99);
                                                if ((uint8)value_462 > (int)pointer_100 - (int)pointer_99)
                                                    break;
                                            }
                                            value_427 = (uint64)pointer_99 + (uint8)value_462;
                                            *((uint64 *)pointer_1 + 24) = value_427;
                                        }
                                        *((uint64 *)pointer_1 + 24) = pointer_100;
                                    LABEL_1082:
                                        (*((void (**)(uint64, int64, uint64, int64 *, int64, int64, double, double, double,
                                                      double))pointer_1 +
                                           3))(*((uint64 *)pointer_1 + 5), value_463, value_462, pointer_99, value_421, value_422,
                                               *(double *)vector_1.m128i_i64, *(double *)vector_2.m128i_i64, *(double *)vector_3.m128i_i64,
                                               *(double *)vector_4.m128i_i64);
                                        goto LABEL_1084;
                                    }
                                LABEL_789:
                                    value_246 = 4293959075LL;
                                LABEL_578:
                                    *(&pointer_1bd4d0 + 536745409) = (uint8 *)((char *)&pointer_1bd4d0 + value_246);
                                    goto LABEL_579;
                                }
                                if (pointer_48 >= pointer_47) {
                                    if (!pointer_1[12])
                                        goto LABEL_656;
                                    pointer_50 = pointer_45;
                                    value_255 = (*((int64(**)(uint64, uint8 *, uint64, double, double, double, double))pointer_1 + 2))(
                                        *((uint64 *)pointer_1 + 5), pointer_45, (uint32)pointer_1[13], *(double *)vector_1.m128i_i64,
                                        *(double *)vector_2.m128i_i64, *(double *)vector_3.m128i_i64, *(double *)vector_4.m128i_i64);
                                    pointer_1[46] += pointer_1[48] - pointer_1[52];
                                    if (value_255) {
                                        value_254 = *pointer_50;
                                        pointer_48 = calloc_10;
                                        pointer_45 = pointer_50;
                                        pointer_47 = (int64 *)&pointer_50[value_255];
                                    } else {
                                        pointer_48 = calloc_10;
                                        pointer_1[12] = 0;
                                        *((uint8 *)pointer_1 + 56) = 0;
                                        value_254 = 0;
                                        pointer_45 = pointer_50;
                                        pointer_47 = pointer_48;
                                    }
                                    *((uint64 *)pointer_1 + 25) = pointer_47;
                                    *((uint64 *)pointer_1 + 24) = pointer_48;
                                } else {
                                    *((uint64 *)pointer_1 + 24) = (char *)pointer_48 + 1;
                                    value_254 = *(uint8 *)pointer_48;
                                    pointer_48 = (int64 *)((char *)pointer_48 + 1);
                                }
                                if (value_254 == 0xF9) {
                                    if (pointer_48 < pointer_47) {
                                        pointer_51 = (int64 *)((char *)pointer_48 + 1);
                                        *((uint64 *)pointer_1 + 24) = (char *)pointer_48 + 1;
                                        value_256 = *(uint8 *)pointer_48;
                                        goto LABEL_631;
                                    }
                                    if (pointer_1[12]) {
                                        pointer_52 = pointer_45;
                                        value_257 = (*((int64(**)(uint64, uint8 *, uint64, double, double, double, double))pointer_1 + 2))(
                                            *((uint64 *)pointer_1 + 5), pointer_45, (uint32)pointer_1[13], *(double *)vector_1.m128i_i64,
                                            *(double *)vector_2.m128i_i64, *(double *)vector_3.m128i_i64, *(double *)vector_4.m128i_i64);
                                        pointer_1[46] += pointer_1[48] - pointer_1[52];
                                        if (value_257) {
                                            value_256 = *pointer_52;
                                            pointer_51 = calloc_10;
                                            pointer_45 = pointer_52;
                                            pointer_47 = (int64 *)&pointer_52[value_257];
                                        } else {
                                            pointer_51 = calloc_10;
                                            pointer_1[12] = 0;
                                            *((uint8 *)pointer_1 + 56) = 0;
                                            value_256 = 0;
                                            pointer_45 = pointer_52;
                                            pointer_47 = pointer_51;
                                        }
                                        *((uint64 *)pointer_1 + 25) = pointer_47;
                                        *((uint64 *)pointer_1 + 24) = pointer_51;
                                    LABEL_631:
                                        if (value_256 == 4) {
                                            if (pointer_51 >= pointer_47) {
                                                if (pointer_1[12]) {
                                                    value_259 =
                                                        (*((int64(**)(uint64, uint8 *, uint64, double, double, double, double))pointer_1 +
                                                           2))(*((uint64 *)pointer_1 + 5), pointer_45, (uint32)pointer_1[13],
                                                               *(double *)vector_1.m128i_i64, *(double *)vector_2.m128i_i64,
                                                               *(double *)vector_3.m128i_i64, *(double *)vector_4.m128i_i64);
                                                    pointer_1[46] += pointer_1[48] - pointer_1[52];
                                                    if (value_259) {
                                                        value_260 = value_259;
                                                        value_258 = *pointer_43;
                                                        pointer_53 = (int64 *)&pointer_43[value_260];
                                                    } else {
                                                        pointer_53 = calloc_10;
                                                        pointer_1[12] = 0;
                                                        *((uint8 *)pointer_1 + 56) = 0;
                                                        value_258 = 0;
                                                    }
                                                    calloc_7 = (int *)value_500;
                                                    pointer_54 = calloc_10;
                                                    *((uint64 *)pointer_1 + 25) = pointer_53;
                                                    *((uint64 *)pointer_1 + 24) = pointer_54;
                                                } else {
                                                    value_258 = 0;
                                                }
                                            } else {
                                                *((uint64 *)pointer_1 + 24) = (char *)pointer_51 + 1;
                                                value_258 = *(uint8 *)pointer_51;
                                            }
                                            calloc_7[8] = value_258;
                                            calloc_7[22] = 10 * stbi__get16le(pointer_1);
                                            pointer_48 = (int64 *)*((uint64 *)pointer_1 + 24);
                                            pointer_47 = (int64 *)*((uint64 *)pointer_1 + 25);
                                            if (pointer_48 >= pointer_47) {
                                                if (pointer_1[12]) {
                                                    value_262 =
                                                        (*((int64(**)(uint64, uint8 *, uint64, double, double, double, double))pointer_1 +
                                                           2))(*((uint64 *)pointer_1 + 5), pointer_43, (uint32)pointer_1[13],
                                                               *(double *)vector_1.m128i_i64, *(double *)vector_2.m128i_i64,
                                                               *(double *)vector_3.m128i_i64, *(double *)vector_4.m128i_i64);
                                                    pointer_1[46] += pointer_1[48] - pointer_1[52];
                                                    if (value_262) {
                                                        value_261 = *pointer_43;
                                                        pointer_47 = (int64 *)&pointer_43[value_262];
                                                    } else {
                                                        pointer_47 = calloc_10;
                                                        pointer_1[12] = 0;
                                                        *((uint8 *)pointer_1 + 56) = 0;
                                                        value_261 = 0;
                                                    }
                                                    pointer_48 = calloc_10;
                                                    calloc_7 = (int *)value_500;
                                                    pointer_45 = pointer_43;
                                                    *((uint64 *)pointer_1 + 25) = pointer_47;
                                                    *((uint64 *)pointer_1 + 24) = pointer_48;
                                                } else {
                                                    value_261 = 0;
                                                    pointer_45 = pointer_43;
                                                }
                                            } else {
                                                pointer_45 = pointer_43;
                                                *((uint64 *)pointer_1 + 24) = (char *)pointer_48 + 1;
                                                value_261 = *(uint8 *)pointer_48;
                                                pointer_48 = (int64 *)((char *)pointer_48 + 1);
                                            }
                                            calloc_7[7] = (calloc_7[8] & 1) == 0 ? -1 : value_261;
                                            if (pointer_48 >= pointer_47)
                                                goto LABEL_658;
                                            goto LABEL_657;
                                        }
                                        if (value_256) {
                                            if (*((uint64 *)pointer_1 + 2) && value_256 > (int)pointer_47 - (int)pointer_51) {
                                                *((uint64 *)pointer_1 + 24) = pointer_47;
                                                (*((void (**)(uint64, uint64, int64 *, uint64, uint8 *, double, double, double,
                                                              double))pointer_1 +
                                                   3))(*((uint64 *)pointer_1 + 5),
                                                       (uint32)value_256 - ((uint32)pointer_47 - (uint32)pointer_51), pointer_51, value_256,
                                                       pointer_45, *(double *)vector_1.m128i_i64, *(double *)vector_2.m128i_i64,
                                                       *(double *)vector_3.m128i_i64, *(double *)vector_4.m128i_i64);
                                                pointer_45 = pointer_43;
                                            } else {
                                                *((uint64 *)pointer_1 + 24) = (char *)pointer_51 + value_256;
                                            }
                                        }
                                    }
                                } else {
                                LABEL_656:
                                    while (pointer_48 < pointer_47) {
                                        while (1) {
                                        LABEL_657:
                                            *((uint64 *)pointer_1 + 24) = (char *)pointer_48 + 1;
                                            value_263 = *(uint8 *)pointer_48;
                                            pointer_55 = (int64 *)((char *)pointer_48 + 1);
                                        LABEL_663:
                                            if (!value_263)
                                                goto LABEL_608;
                                            if (!*((uint64 *)pointer_1 + 2) || value_263 <= (int)pointer_47 - (int)pointer_55)
                                                break;
                                            *((uint64 *)pointer_1 + 24) = pointer_47;
                                            (*((void (**)(uint64, uint64, uint64, int64 *, uint8 *, double, double, double,
                                                          double))pointer_1 +
                                               3))(*((uint64 *)pointer_1 + 5),
                                                   (uint32)value_263 - ((uint32)pointer_47 - (uint32)pointer_55), value_263, pointer_55,
                                                   pointer_45, *(double *)vector_1.m128i_i64, *(double *)vector_2.m128i_i64,
                                                   *(double *)vector_3.m128i_i64, *(double *)vector_4.m128i_i64);
                                            pointer_48 = (int64 *)*((uint64 *)pointer_1 + 24);
                                            pointer_47 = (int64 *)*((uint64 *)pointer_1 + 25);
                                            pointer_45 = pointer_43;
                                            if (pointer_48 >= pointer_47)
                                                goto LABEL_658;
                                        }
                                        pointer_48 = (int64 *)((char *)pointer_55 + value_263);
                                        *((uint64 *)pointer_1 + 24) = pointer_48;
                                    }
                                LABEL_658:
                                    if (pointer_1[12]) {
                                        pointer_56 = pointer_45;
                                        value_264 = (*((int64(**)(uint64, uint8 *, uint64, double, double, double, double))pointer_1 + 2))(
                                            *((uint64 *)pointer_1 + 5), pointer_45, (uint32)pointer_1[13], *(double *)vector_1.m128i_i64,
                                            *(double *)vector_2.m128i_i64, *(double *)vector_3.m128i_i64, *(double *)vector_4.m128i_i64);
                                        pointer_1[46] += pointer_1[48] - pointer_1[52];
                                        if (value_264) {
                                            value_263 = *pointer_56;
                                            pointer_55 = calloc_10;
                                            pointer_45 = pointer_56;
                                            pointer_47 = (int64 *)&pointer_56[value_264];
                                        } else {
                                            pointer_55 = calloc_10;
                                            pointer_1[12] = 0;
                                            *((uint8 *)pointer_1 + 56) = 0;
                                            value_263 = 0;
                                            pointer_45 = pointer_56;
                                            pointer_47 = pointer_55;
                                        }
                                        *((uint64 *)pointer_1 + 25) = pointer_47;
                                        *((uint64 *)pointer_1 + 24) = pointer_55;
                                        goto LABEL_663;
                                    }
                                }
                            }
                        }
                        if (pointer_1[12]) {
                            value_85 = (*((int64(**)(uint64, int64 *, uint64, double, double, double, double))pointer_1 + 2))(
                                *((uint64 *)pointer_1 + 5), pointer_5, (uint32)pointer_1[13], *(double *)vector_1.m128i_i64,
                                *(double *)vector_2.m128i_i64, *(double *)vector_3.m128i_i64, *(double *)vector_4.m128i_i64);
                            pointer_11 = (int64 *)*((uint64 *)pointer_1 + 26);
                            pointer_1[46] += pointer_1[48] - (uint32)pointer_11;
                            if (value_85) {
                                value_84 = *(uint8 *)pointer_5;
                            } else {
                                pointer_1[12] = 0;
                                *((uint8 *)pointer_1 + 56) = 0;
                                value_84 = 0;
                            }
                            goto LABEL_570;
                        }
                    }
                LABEL_226:
                    *((uint64 *)pointer_1 + 24) = pointer_11;
                    *((uint64 *)pointer_1 + 25) = *((uint64 *)pointer_1 + 27);
                    goto LABEL_227;
                }
            }
            LOW32(vector_161.m256_f32[7]) = 255;
            if (!stbi__bmp_parse_header(pointer_1, (int *)&vector_161))
                return 0;
            if ((uint32)(pointer_1[1] - 4097) < 0xFFFFF000 || (uint32)(*pointer_1 - 4097) <= 0xFFFFEFFF) {
                value_60 = 4293960115LL;
                goto LABEL_535;
            }
            amount_1 = vector_161.m256_f32[2];
            value_70 = LOW32(vector_161.m256_f32[1]) - (LOW32(vector_161.m256_f32[2]) + value_475);
            if (LOW_INT32(vector_161.m256_f32[1]) < LOW32(vector_161.m256_f32[2]) + value_475)
                goto LABEL_212;
            amount_2 = vector_161.m256_f32[6];
            amount_3 = vector_161.m256_f32[7];
            amount_4 = vector_161.m256_f32[0];
            *(float *)&value_495 = vector_161.m256_f32[4];
            *(float *)&value_494 = vector_161.m256_f32[3];
            *(float *)&value_490 = vector_161.m256_f32[5];
            if (LOW32(vector_161.m256_f32[2]) == 12) {
                if (LOW_INT32(vector_161.m256_f32[0]) <= 23) {
                    value_71 = (uint32)(value_70 / 3);
                    goto LABEL_202;
                }
            } else if (LOW_INT32(vector_161.m256_f32[0]) <= 15) {
                value_71 = (uint32)(value_70 >> 2);
            LABEL_202:
                if ((uint32)value_71) {
                    value_78 = 0;
                    goto LABEL_204;
                }
            }
            if ((uint32)(LOW32(vector_161.m256_f32[2]) + value_475 - 1025) > 0xFFFFFBFF) {
                if (value_70 >= 1025) {
                    value_60 = 4293959741LL;
                    goto LABEL_535;
                }
                amount_5 = vector_161.m256_f32[6];
                LOW32(value_497) = LOW32(vector_161.m256_f32[1]) - (LOW32(vector_161.m256_f32[2]) + value_475);
                stbi__skip(pointer_1, value_70);
                value_71 = 0;
                value_78 = 1;
                if (LOW32(amount_4) == 24) {
                    amount_2 = amount_5;
                    if (amount_5 == -1.7014118e38) {
                        value_70 = value_497;
                        amount_9 = amount_3;
                        value_79 = 3;
                        LOW32(value_498) = 24;
                        goto LABEL_205;
                    }
                    value_70 = value_497;
                } else {
                    value_70 = value_497;
                    amount_2 = amount_5;
                }
            LABEL_204:
                *(float *)&value_498 = amount_4;
                amount_9 = amount_3;
                value_79 = ((LOW32(amount_2) | 0x400000000uLL) - 1) >> 32;
            LABEL_205:
                pointer_1[2] = value_79;
                value_80 = *pointer_1;
                if ((uint32)*pointer_1 > 0x1FFFFFFF || (value_81 = pointer_1[1], value_82 = 4 * value_80, value_81 < 0) ||
                    value_81 && 0x7FFFFFFFu / value_81 < value_82) {
                    value_83 = 4293959806LL;
                LABEL_210:
                    *(&pointer_1bd4d0 + 536745409) = (uint8 *)((char *)&pointer_1bd4d0 + value_83);
                    return 0;
                }
                value_250 = value_78;
                *(float *)&value_493 = amount_2;
                value_492 = value_71;
                *(float *)&value_499 = amount_1;
                LOW32(value_497) = value_70;
                malloc_12 = malloc(value_81 * value_82);
                if (!malloc_12) {
                    value_83 = 4293961142LL;
                    goto LABEL_210;
                }
                if ((int)value_498 <= 15) {
                    value_251 = value_492;
                    if ((((int)value_492 < 257) & (uint8)~value_250) == 0) {
                        free();
                        value_83 = 4293961337LL;
                        goto LABEL_210;
                    }
                    memset();
                    text_9 = (char *)value_500;
                    value_268 = (uint32)value_499;
                    if (value_251 > 0) {
                        value_269 = (uint32)value_492;
                        pointer_57 = (int64 *)*((uint64 *)pointer_1 + 24);
                        pointer_58 = (int64 *)*((uint64 *)pointer_1 + 25);
                        for (kk = 0; value_269 != kk; ++kk) {
                            if (pointer_57 >= pointer_58) {
                                if (pointer_1[12]) {
                                    value_271 =
                                        (*((int64(**)(uint64, char *, uint64, int64 *, int64, double, double, double, double))pointer_1 +
                                           2))(*((uint64 *)pointer_1 + 5), text_9, (uint32)pointer_1[13], pointer_57, value_268,
                                               *(double *)vector_1.m128i_i64, *(double *)vector_2.m128i_i64, *(double *)vector_3.m128i_i64,
                                               *(double *)vector_4.m128i_i64);
                                    pointer_1[46] += pointer_1[48] - pointer_1[52];
                                    if (value_271) {
                                        value_270 = *text_9;
                                        pointer_57 = calloc_10;
                                        pointer_58 = (int64 *)&text_9[value_271];
                                    } else {
                                        pointer_57 = calloc_10;
                                        pointer_1[12] = 0;
                                        *((uint8 *)pointer_1 + 56) = 0;
                                        value_270 = 0;
                                        pointer_58 = pointer_57;
                                    }
                                    value_268 = (uint32)value_499;
                                    *((uint64 *)pointer_1 + 25) = pointer_58;
                                    *((uint64 *)pointer_1 + 24) = pointer_57;
                                } else {
                                    value_270 = 0;
                                }
                            } else {
                                *((uint64 *)pointer_1 + 24) = (char *)pointer_57 + 1;
                                value_270 = *(uint8 *)pointer_57;
                                pointer_57 = (int64 *)((char *)pointer_57 + 1);
                            }
                            *((uint8 *)buffer_1 + 4 * kk + 2) = value_270;
                            if (pointer_57 >= pointer_58) {
                                if (pointer_1[12]) {
                                    value_273 =
                                        (*((int64(**)(uint64, char *, uint64, int64 *, int64, double, double, double, double))pointer_1 +
                                           2))(*((uint64 *)pointer_1 + 5), text_9, (uint32)pointer_1[13], pointer_57, value_268,
                                               *(double *)vector_1.m128i_i64, *(double *)vector_2.m128i_i64, *(double *)vector_3.m128i_i64,
                                               *(double *)vector_4.m128i_i64);
                                    pointer_1[46] += pointer_1[48] - pointer_1[52];
                                    if (value_273) {
                                        value_272 = *text_9;
                                        pointer_57 = calloc_10;
                                        pointer_58 = (int64 *)&text_9[value_273];
                                    } else {
                                        pointer_57 = calloc_10;
                                        pointer_1[12] = 0;
                                        *((uint8 *)pointer_1 + 56) = 0;
                                        value_272 = 0;
                                        pointer_58 = pointer_57;
                                    }
                                    value_268 = (uint32)value_499;
                                    *((uint64 *)pointer_1 + 25) = pointer_58;
                                    *((uint64 *)pointer_1 + 24) = pointer_57;
                                } else {
                                    value_272 = 0;
                                }
                            } else {
                                *((uint64 *)pointer_1 + 24) = (char *)pointer_57 + 1;
                                value_272 = *(uint8 *)pointer_57;
                                pointer_57 = (int64 *)((char *)pointer_57 + 1);
                            }
                            *((uint8 *)buffer_1 + 4 * kk + 1) = value_272;
                            if (pointer_57 >= pointer_58) {
                                if (pointer_1[12]) {
                                    value_275 =
                                        (*((int64(**)(uint64, char *, uint64, int64 *, int64, double, double, double, double))pointer_1 +
                                           2))(*((uint64 *)pointer_1 + 5), text_9, (uint32)pointer_1[13], pointer_57, value_268,
                                               *(double *)vector_1.m128i_i64, *(double *)vector_2.m128i_i64, *(double *)vector_3.m128i_i64,
                                               *(double *)vector_4.m128i_i64);
                                    pointer_1[46] += pointer_1[48] - pointer_1[52];
                                    if (value_275) {
                                        value_274 = *text_9;
                                        pointer_57 = calloc_10;
                                        pointer_58 = (int64 *)&text_9[value_275];
                                    } else {
                                        pointer_57 = calloc_10;
                                        pointer_1[12] = 0;
                                        *((uint8 *)pointer_1 + 56) = 0;
                                        value_274 = 0;
                                        pointer_58 = pointer_57;
                                    }
                                    value_268 = (uint32)value_499;
                                    *((uint64 *)pointer_1 + 25) = pointer_58;
                                    *((uint64 *)pointer_1 + 24) = pointer_57;
                                } else {
                                    value_274 = 0;
                                }
                            } else {
                                *((uint64 *)pointer_1 + 24) = (char *)pointer_57 + 1;
                                value_274 = *(uint8 *)pointer_57;
                                pointer_57 = (int64 *)((char *)pointer_57 + 1);
                            }
                            *((uint8 *)buffer_1 + 4 * kk) = value_274;
                            if ((uint32)value_268 == 12)
                                goto LABEL_684;
                            if (pointer_57 < pointer_58) {
                                pointer_57 = (int64 *)((char *)pointer_57 + 1);
                            } else {
                                if (!pointer_1[12])
                                    goto LABEL_684;
                                value_276 = (*((int64(**)(uint64, char *, uint64, double, double, double, double))pointer_1 + 2))(
                                    *((uint64 *)pointer_1 + 5), text_9, (uint32)pointer_1[13], *(double *)vector_1.m128i_i64,
                                    *(double *)vector_2.m128i_i64, *(double *)vector_3.m128i_i64, *(double *)vector_4.m128i_i64);
                                pointer_1[46] += pointer_1[48] - pointer_1[52];
                                pointer_57 = calloc_10;
                                if (value_276) {
                                    pointer_58 = (int64 *)&text_9[value_276];
                                } else {
                                    pointer_1[12] = 0;
                                    *((uint8 *)pointer_1 + 56) = 0;
                                    pointer_58 = pointer_57;
                                }
                                value_268 = (uint32)value_499;
                                *((uint64 *)pointer_1 + 25) = pointer_58;
                            }
                            *((uint64 *)pointer_1 + 24) = pointer_57;
                        LABEL_684:
                            *((uint8 *)buffer_1 + 4 * kk + 3) = -1;
                        }
                    }
                    stbi__skip(pointer_1, (((uint32)value_268 == 12) | 0xFFFFFFFC) * value_492 + value_497);
                    if ((uint32)value_498 == 1) {
                        value_329 = pointer_1[1];
                        if (value_329 > 0) {
                            pointer_82 = (uint8 *)value_500;
                            value_382 = 0;
                            value_383 = 0;
                            value_384 = (uint32)(*pointer_1 + 7) >> 3;
                            value_494 = malloc_12 + 3;
                            LOW32(value_498) = -value_384 & 3;
                            value_495 = (uint32)value_498;
                            do {
                                pointer_83 = (int64 *)*((uint64 *)pointer_1 + 24);
                                pointer_84 = (int64 *)*((uint64 *)pointer_1 + 25);
                                LOW32(value_499) = value_383;
                                if (pointer_83 >= pointer_84) {
                                    if (pointer_1[12]) {
                                        pointer_85 = pointer_82;
                                        value_386 = (*((int64(**)(uint64, uint8 *, uint64, double, double, double, double))pointer_1 + 2))(
                                            *((uint64 *)pointer_1 + 5), pointer_82, (uint32)pointer_1[13], *(double *)vector_1.m128i_i64,
                                            *(double *)vector_2.m128i_i64, *(double *)vector_3.m128i_i64, *(double *)vector_4.m128i_i64);
                                        pointer_1[46] += pointer_1[48] - pointer_1[52];
                                        if (value_386) {
                                            LOW8(value_385) = *pointer_85;
                                            pointer_83 = calloc_10;
                                            pointer_82 = pointer_85;
                                            pointer_84 = (int64 *)&pointer_85[value_386];
                                        } else {
                                            pointer_83 = calloc_10;
                                            pointer_1[12] = 0;
                                            *((uint8 *)pointer_1 + 56) = 0;
                                            LOW8(value_385) = 0;
                                            pointer_82 = pointer_85;
                                            pointer_84 = pointer_83;
                                        }
                                        *((uint64 *)pointer_1 + 25) = pointer_84;
                                        *((uint64 *)pointer_1 + 24) = pointer_83;
                                    } else {
                                        LOW8(value_385) = 0;
                                    }
                                } else {
                                    *((uint64 *)pointer_1 + 24) = (char *)pointer_83 + 1;
                                    LOW8(value_385) = *(uint8 *)pointer_83;
                                    pointer_83 = (int64 *)((char *)pointer_83 + 1);
                                }
                                value_387 = *pointer_1;
                                if (*pointer_1 > 0) {
                                    value_385 = (uint8)value_385;
                                    value_388 = 7;
                                    value_389 = 0;
                                    LOW32(value_277) = value_382 + 4;
                                    value_390 = value_494 + value_382;
                                    do {
                                        value_382 = value_277;
                                        value_391 = (value_385 >> value_388) & 1;
                                        *(uint8 *)(value_390 + 4 * value_389 - 3) = *((uint8 *)buffer_1 + 4 * value_391);
                                        value_392 = *((uint8 *)buffer_1 + 4 * value_391 + 1);
                                        value_277 = *((uint8 *)buffer_1 + 4 * value_391 + 2);
                                        *(uint8 *)(value_390 + 4 * value_389 - 2) = value_392;
                                        *(uint8 *)(value_390 + 4 * value_389 - 1) = value_277;
                                        *(uint8 *)(value_390 + 4 * value_389) = -1;
                                        if ((uint32)value_389 + 1 == value_387)
                                            break;
                                        if (value_388 > 0) {
                                            --value_388;
                                        } else {
                                            if (pointer_83 >= pointer_84) {
                                                if (pointer_1[12]) {
                                                    pointer_86 = pointer_82;
                                                    value_393 =
                                                        (*((int64(**)(uint64, uint8 *, uint64, double, double, double, double))pointer_1 +
                                                           2))(*((uint64 *)pointer_1 + 5), pointer_82, (uint32)pointer_1[13],
                                                               *(double *)vector_1.m128i_i64, *(double *)vector_2.m128i_i64,
                                                               *(double *)vector_3.m128i_i64, *(double *)vector_4.m128i_i64);
                                                    pointer_1[46] += pointer_1[48] - pointer_1[52];
                                                    if (value_393) {
                                                        LOW8(value_385) = *pointer_86;
                                                        pointer_83 = calloc_10;
                                                        pointer_82 = pointer_86;
                                                        pointer_84 = (int64 *)&pointer_86[value_393];
                                                    } else {
                                                        pointer_83 = calloc_10;
                                                        pointer_1[12] = 0;
                                                        *((uint8 *)pointer_1 + 56) = 0;
                                                        LOW8(value_385) = 0;
                                                        pointer_82 = pointer_86;
                                                        pointer_84 = pointer_83;
                                                    }
                                                    *((uint64 *)pointer_1 + 25) = pointer_84;
                                                    *((uint64 *)pointer_1 + 24) = pointer_83;
                                                    value_387 = *pointer_1;
                                                } else {
                                                    LOW8(value_385) = 0;
                                                }
                                            } else {
                                                *((uint64 *)pointer_1 + 24) = (char *)pointer_83 + 1;
                                                LOW8(value_385) = *(uint8 *)pointer_83;
                                                pointer_83 = (int64 *)((char *)pointer_83 + 1);
                                            }
                                            value_385 = (uint8)value_385;
                                            value_388 = 7;
                                        }
                                        value_277 = (uint32)(value_382 + 4);
                                        ++value_389;
                                    } while ((int)value_389 < value_387);
                                }
                                value_394 = value_499;
                                if ((uint32)value_498) {
                                    if (*((uint64 *)pointer_1 + 2) &&
                                        (value_395 = (uint32)((uint32)pointer_84 - (uint32)pointer_83),
                                         value_396 = (uint32)(value_498 - value_395), (int)value_498 > (int)value_395)) {
                                        *((uint64 *)pointer_1 + 24) = pointer_84;
                                        (*((void (**)(uint64, int64, int64, int64 *, int64, double, double, double, double))pointer_1 + 3))(
                                            *((uint64 *)pointer_1 + 5), value_396, value_395, pointer_83, value_277,
                                            *(double *)vector_1.m128i_i64, *(double *)vector_2.m128i_i64, *(double *)vector_3.m128i_i64,
                                            *(double *)vector_4.m128i_i64);
                                        pointer_82 = (uint8 *)value_500;
                                    } else {
                                        *((uint64 *)pointer_1 + 24) = (char *)pointer_83 + value_495;
                                    }
                                }
                                value_329 = pointer_1[1];
                                value_383 = value_394 + 1;
                            } while (value_394 + 1 < value_329);
                        }
                    } else {
                        if ((uint32)value_498 == 8) {
                            value_278 = *pointer_1;
                        } else {
                            if ((uint32)value_498 != 4) {
                                free();
                                value_83 = 4293960427LL;
                                goto LABEL_210;
                            }
                            value_278 = (uint32)(*pointer_1 + 1) >> 1;
                        }
                        value_329 = pointer_1[1];
                        if (value_329 > 0) {
                            pointer_76 = (uint8 *)value_500;
                            value_360 = value_498;
                            value_361 = 0;
                            value_362 = 0;
                            LOW32(value_499) = -value_278 & 3;
                            value_497 = (uint32)value_499;
                            value_490 = malloc_12 + 7;
                            while (1) {
                                value_363 = *pointer_1;
                                if (*pointer_1 > 0) {
                                    LOW32(value_495) = value_362;
                                    pointer_77 = (int64 *)*((uint64 *)pointer_1 + 24);
                                    text_12 = (char *)(value_490 + value_361);
                                    pointer_78 = (int64 *)*((uint64 *)pointer_1 + 25);
                                    LOW32(value_494) = value_361;
                                    value_364 = 0;
                                    value_365 = 0;
                                    pointer_79 = pointer_77;
                                    do {
                                        if (pointer_79 >= pointer_78) {
                                            if (pointer_1[12]) {
                                                value_372 = value_365;
                                                pointer_80 = pointer_76;
                                                value_373 =
                                                    (*((int64(**)(uint64, uint8 *, uint64, double, double, double, double))pointer_1 + 2))(
                                                        *((uint64 *)pointer_1 + 5), pointer_76, (uint32)pointer_1[13],
                                                        *(double *)vector_1.m128i_i64, *(double *)vector_2.m128i_i64,
                                                        *(double *)vector_3.m128i_i64, *(double *)vector_4.m128i_i64);
                                                pointer_1[46] += pointer_1[48] - pointer_1[52];
                                                if (value_373) {
                                                    value_371 = *pointer_80;
                                                    pointer_79 = calloc_10;
                                                    pointer_76 = pointer_80;
                                                    pointer_78 = (int64 *)&pointer_80[value_373];
                                                } else {
                                                    pointer_79 = calloc_10;
                                                    pointer_1[12] = 0;
                                                    *((uint8 *)pointer_1 + 56) = 0;
                                                    value_371 = 0;
                                                    pointer_76 = pointer_80;
                                                    pointer_78 = pointer_79;
                                                }
                                                *((uint64 *)pointer_1 + 25) = pointer_78;
                                                *((uint64 *)pointer_1 + 24) = pointer_79;
                                                value_365 = value_372;
                                                value_360 = value_498;
                                                pointer_77 = pointer_79;
                                                value_363 = *pointer_1;
                                            } else {
                                                value_371 = 0;
                                            }
                                        } else {
                                            pointer_77 = (int64 *)((char *)pointer_79 + 1);
                                            *((uint64 *)pointer_1 + 24) = (char *)pointer_79 + 1;
                                            value_371 = *(uint8 *)pointer_79;
                                            pointer_79 = (int64 *)((char *)pointer_79 + 1);
                                        }
                                        value_374 = value_371 >> 4;
                                        if (value_360 != 4)
                                            value_374 = value_371;
                                        text_12[4 * value_364 - 7] = *((uint8 *)buffer_1 + 4 * value_374);
                                        value_375 = *((uint8 *)buffer_1 + 4 * value_374 + 1);
                                        value_376 = *((uint8 *)buffer_1 + 4 * value_374 + 2);
                                        text_12[4 * value_364 - 6] = value_375;
                                        text_12[4 * value_364 - 5] = value_376;
                                        text_12[4 * value_364 - 4] = -1;
                                        if ((uint32)value_364 + 1 == value_363) {
                                            value_361 = value_494 - value_365 + 4;
                                            goto LABEL_923;
                                        }
                                        value_367 = value_371 & 0xF;
                                        if (value_360 != 4)
                                            value_367 = 0;
                                        if (value_360 == 8) {
                                            if (pointer_77 < pointer_78) {
                                                *((uint64 *)pointer_1 + 24) = (char *)pointer_77 + 1;
                                                value_366 = *(uint8 *)pointer_77;
                                                pointer_77 = (int64 *)((char *)pointer_77 + 1);
                                            } else if (pointer_1[12]) {
                                                value_377 = value_365;
                                                pointer_81 = pointer_76;
                                                value_378 =
                                                    (*((int64(**)(uint64, uint8 *, uint64, double, double, double, double))pointer_1 + 2))(
                                                        *((uint64 *)pointer_1 + 5), pointer_76, (uint32)pointer_1[13],
                                                        *(double *)vector_1.m128i_i64, *(double *)vector_2.m128i_i64,
                                                        *(double *)vector_3.m128i_i64, *(double *)vector_4.m128i_i64);
                                                pointer_1[46] += pointer_1[48] - pointer_1[52];
                                                if (value_378) {
                                                    value_366 = *pointer_81;
                                                    pointer_77 = calloc_10;
                                                    pointer_76 = pointer_81;
                                                    pointer_78 = (int64 *)&pointer_81[value_378];
                                                } else {
                                                    pointer_77 = calloc_10;
                                                    pointer_1[12] = 0;
                                                    *((uint8 *)pointer_1 + 56) = 0;
                                                    value_366 = 0;
                                                    pointer_76 = pointer_81;
                                                    pointer_78 = pointer_77;
                                                }
                                                *((uint64 *)pointer_1 + 25) = pointer_78;
                                                *((uint64 *)pointer_1 + 24) = pointer_77;
                                                value_365 = value_377;
                                                value_360 = value_498;
                                                value_363 = *pointer_1;
                                            } else {
                                                value_366 = 0;
                                            }
                                            value_367 = value_366;
                                            pointer_79 = pointer_77;
                                        }
                                        value_365 -= 8;
                                        value_368 = *((uint8 *)buffer_1 + 4 * value_367);
                                        value_369 = *((uint8 *)buffer_1 + 4 * value_367 + 1);
                                        value_370 = *((uint8 *)buffer_1 + 4 * value_367 + 2);
                                        text_12[4 * value_364 - 3] = value_368;
                                        text_12[4 * value_364 - 2] = value_369;
                                        text_12[4 * value_364 - 1] = value_370;
                                        text_12[4 * value_364] = -1;
                                        value_364 += 2;
                                    } while ((int)value_364 < value_363);
                                    value_361 = value_494 - value_365;
                                LABEL_923:
                                    value_362 = value_495;
                                }
                                if (!(uint32)value_499)
                                    goto LABEL_894;
                                if (!*((uint64 *)pointer_1 + 2))
                                    break;
                                value_379 = *((uint64 *)pointer_1 + 24);
                                value_380 = *((uint64 *)pointer_1 + 25) - value_379;
                                value_381 = (uint32)(value_499 - value_380);
                                if ((int)value_499 <= value_380)
                                    goto LABEL_929;
                                *((uint64 *)pointer_1 + 24) = *((uint64 *)pointer_1 + 25);
                                (*((void (**)(uint64, int64))pointer_1 + 3))(*((uint64 *)pointer_1 + 5), value_381);
                                pointer_76 = (uint8 *)value_500;
                            LABEL_894:
                                value_329 = pointer_1[1];
                                if (++value_362 >= value_329)
                                    goto LABEL_961;
                            }
                            value_379 = *((uint64 *)pointer_1 + 24);
                        LABEL_929:
                            *((uint64 *)pointer_1 + 24) = value_497 + value_379;
                            goto LABEL_894;
                        }
                    }
                LABEL_961:
                    amount_7 = amount_9;
                LABEL_962:
                    value_397 = *pointer_1;
                    malloc_9 = malloc_12;
                    if (amount_7 == 0.0 && 4 * value_397 * value_329 - 1 >= 0) {
                        value_398 = (uint32)(4 * value_397 * value_329 - 4) + 7LL;
                        do {
                            *(uint8 *)(malloc_9 + value_398 - 4) = -1;
                            value_398 -= 4LL;
                        } while (value_398 > 3);
                    }
                    stbi__vertical_flip(malloc_9, value_397, value_329);
                    *pointer_102 = *pointer_1;
                    *pointer_101 = pointer_1[1];
                    if (pointer_104)
                        *pointer_104 = pointer_1[2];
                    return malloc_12;
                }
                if ((uint32)value_498 == 16) {
                    value_486 = (2 * (uint8)value_80) & 2;
                } else if ((uint32)value_498 == 32) {
                    value_314 = value_493;
                    value_486 = 0;
                    if ((int)value_499 < 56)
                        value_314 = 0;
                    LOW32(value_489) = value_314;
                    if ((uint32)value_490 == 255 && (uint32)value_495 == 65280 && (uint32)value_494 == 16711680) {
                        if (!(uint32)value_489 || (uint32)value_489 == -16777216) {
                            value_477 = 0;
                            value_486 = 0;
                            value_315 = -((uint32)value_489 == 0);
                            value_483 = value_315;
                            LOW8(value_315) = 1;
                            LOW32(value_484) = value_315;
                            goto LABEL_798;
                        }
                    } else {
                        LOW32(value_493) = value_489;
                    }
                } else {
                    value_486 = 0;
                    if ((uint32)value_498 == 24) {
                        value_483 = 0;
                        LOW32(value_484) = 0;
                        value_477 = 0;
                        value_486 = value_80 & 3;
                        LOW32(value_489) = value_493;
                    LABEL_798:
                        LOW32(value_497) = 0;
                        LOW32(value_492) = 0;
                        LOW32(text_16) = 0;
                        LOW32(value_480) = 0;
                        value_316 = 0;
                        value_317 = 0;
                        LOW32(value_499) = 0;
                        stbi_bitcount = 0;
                    LABEL_825:
                        if (!value_81) {
                            amount_7 = amount_9;
                            value_329 = 0;
                            goto LABEL_962;
                        }
                        pointer_67 = (uint8 *)value_500;
                        *(float *)&value_326 = 0.0;
                        LOW32(value_485) = 8 - value_316;
                        LOW32(value_487) = 8 - value_317;
                        LOW32(value_496) = -(int)value_492;
                        LOW32(value_493) = -(int)value_497;
                        value_327 = value_316;
                        amount_7 = amount_9;
                        value_478 = value_327;
                        value_491 = value_317;
                        LOW32(value_473) = -(int)value_480;
                        LOW32(value_488) = -(int)text_16;
                        LOW32(value_481) = 8 - value_499;
                        value_482 = (uint32)value_499;
                        pointer_103 = &pointer_1bd4d0 + 536745320;
                        value_476 = (int64)(&pointer_1bd4d0 + 536745326);
                        value_474 = stbi_bitcount;
                        value_479 = 8 - stbi_bitcount;
                        value_472 = malloc_12 + 3;
                        value_471 = (uint32)value_486;
                        value_499 = 0;
                        while (1) {
                            value_330 = *pointer_1;
                            amount_9 = *(float *)&value_326;
                            if ((uint8)value_477) {
                                if (value_330 > 0) {
                                    value_331 = value_472 + (int)value_499;
                                    value_332 = 0;
                                    do {
                                        stbi_get16le_5 = stbi__get16le(pointer_1);
                                        if ((uint32)value_498 != 16)
                                            stbi_get16le_5 |= (uint32)stbi__get16le(pointer_1) << 16;
                                        pointer_68 = pointer_103;
                                        value_333 = value_491;
                                        value_334 = ((uint32)value_494 & stbi_get16le_5) >> value_497;
                                        if ((int)value_497 < 0)
                                            value_334 = ((uint32)value_494 & stbi_get16le_5) << value_493;
                                        value_335 = *((uint32 *)pointer_103 + value_478) * (value_334 >> value_485);
                                        value_336 = ((uint32)value_495 & stbi_get16le_5) >> value_492;
                                        if ((int)value_492 < 0)
                                            value_336 = ((uint32)value_495 & stbi_get16le_5) << value_496;
                                        value_337 = *((uint32 *)pointer_103 + value_491) * (value_336 >> value_487);
                                        value_338 = ((uint32)value_490 & stbi_get16le_5) >> (char)text_16;
                                        value_339 = value_476;
                                        if ((int)text_16 < 0)
                                            value_338 = ((uint32)value_490 & stbi_get16le_5) << value_488;
                                        *(uint8 *)(value_331 + 4 * value_332 - 3) = value_335 >> *(uint8 *)(value_476 + 4 * value_478);
                                        value_340 = value_337 >> *(uint8 *)(value_339 + 4 * value_333);
                                        value_341 = value_481;
                                        *(uint8 *)(value_331 + 4 * value_332 - 2) = value_340;
                                        *(uint8 *)(value_331 + 4 * value_332 - 1) =
                                            (int)(*((uint32 *)pointer_68 + value_482) * (value_338 >> value_341)) >>
                                            *(uint8 *)(value_339 + 4 * value_482);
                                        if ((uint32)value_489) {
                                            value_342 = value_489 & stbi_get16le_5;
                                            value_343 = value_342 >> value_480;
                                            if ((int)value_480 < 0)
                                                value_343 = value_342 << value_473;
                                            value_344 = (int)(*((uint32 *)pointer_68 + value_474) * (value_343 >> value_479)) >>
                                                        *(uint8 *)(value_339 + 4 * value_474);
                                        } else {
                                            value_344 = 255;
                                        }
                                        *(uint8 *)(value_331 + 4 * value_332) = value_344;
                                        LOW32(amount_7) |= value_344;
                                        pointer_67 = (uint8 *)value_500;
                                        ++value_332;
                                        value_499 = (uint32)(value_499 + 4);
                                    } while ((int)value_332 < *pointer_1);
                                }
                            } else if (value_330 > 0) {
                                value_345 = value_472 + (int)value_499;
                                pointer_69 = (int64 *)*((uint64 *)pointer_1 + 24);
                                pointer_70 = (int64 *)*((uint64 *)pointer_1 + 25);
                                value_346 = 0;
                                pointer_71 = pointer_69;
                                value_347 = value_345;
                                do {
                                    if (pointer_71 >= pointer_70) {
                                        if (pointer_1[12]) {
                                            pointer_72 = pointer_67;
                                            value_351 = (*((int64(**)(uint64, uint8 *, uint64, double, double, double, double))pointer_1 +
                                                           2))(*((uint64 *)pointer_1 + 5), pointer_67, (uint32)pointer_1[13],
                                                               *(double *)vector_1.m128i_i64, *(double *)vector_2.m128i_i64,
                                                               *(double *)vector_3.m128i_i64, *(double *)vector_4.m128i_i64);
                                            pointer_1[46] += pointer_1[48] - pointer_1[52];
                                            if (value_351) {
                                                value_350 = *pointer_72;
                                                pointer_71 = calloc_10;
                                                pointer_67 = pointer_72;
                                                pointer_70 = (int64 *)&pointer_72[value_351];
                                            } else {
                                                pointer_71 = calloc_10;
                                                pointer_1[12] = 0;
                                                *((uint8 *)pointer_1 + 56) = 0;
                                                value_350 = 0;
                                                pointer_67 = pointer_72;
                                                pointer_70 = pointer_71;
                                            }
                                            value_345 = value_347;
                                            pointer_69 = pointer_71;
                                            *((uint64 *)pointer_1 + 25) = pointer_70;
                                            *((uint64 *)pointer_1 + 24) = pointer_71;
                                        } else {
                                            value_350 = 0;
                                        }
                                    } else {
                                        pointer_69 = (int64 *)((char *)pointer_71 + 1);
                                        *((uint64 *)pointer_1 + 24) = (char *)pointer_71 + 1;
                                        value_350 = *(uint8 *)pointer_71;
                                        pointer_71 = (int64 *)((char *)pointer_71 + 1);
                                    }
                                    *(uint8 *)(value_345 + 4 * value_346 - 1) = value_350;
                                    if (pointer_71 >= pointer_70) {
                                        if (pointer_1[12]) {
                                            pointer_73 = pointer_67;
                                            value_353 = (*((int64(**)(uint64, uint8 *, uint64, double, double, double, double))pointer_1 +
                                                           2))(*((uint64 *)pointer_1 + 5), pointer_67, (uint32)pointer_1[13],
                                                               *(double *)vector_1.m128i_i64, *(double *)vector_2.m128i_i64,
                                                               *(double *)vector_3.m128i_i64, *(double *)vector_4.m128i_i64);
                                            pointer_1[46] += pointer_1[48] - pointer_1[52];
                                            if (value_353) {
                                                value_352 = *pointer_73;
                                                pointer_71 = calloc_10;
                                                pointer_67 = pointer_73;
                                                pointer_70 = (int64 *)&pointer_73[value_353];
                                            } else {
                                                pointer_71 = calloc_10;
                                                pointer_1[12] = 0;
                                                *((uint8 *)pointer_1 + 56) = 0;
                                                value_352 = 0;
                                                pointer_67 = pointer_73;
                                                pointer_70 = pointer_71;
                                            }
                                            value_345 = value_347;
                                            pointer_69 = pointer_71;
                                            *((uint64 *)pointer_1 + 25) = pointer_70;
                                            *((uint64 *)pointer_1 + 24) = pointer_71;
                                        } else {
                                            value_352 = 0;
                                        }
                                    } else {
                                        pointer_69 = (int64 *)((char *)pointer_71 + 1);
                                        *((uint64 *)pointer_1 + 24) = (char *)pointer_71 + 1;
                                        value_352 = *(uint8 *)pointer_71;
                                        pointer_71 = (int64 *)((char *)pointer_71 + 1);
                                    }
                                    *(uint8 *)(value_345 + 4 * value_346 - 2) = value_352;
                                    if (pointer_71 >= pointer_70) {
                                        if (pointer_1[12]) {
                                            pointer_74 = pointer_67;
                                            value_355 = (*((int64(**)(uint64, uint8 *, uint64, double, double, double, double))pointer_1 +
                                                           2))(*((uint64 *)pointer_1 + 5), pointer_67, (uint32)pointer_1[13],
                                                               *(double *)vector_1.m128i_i64, *(double *)vector_2.m128i_i64,
                                                               *(double *)vector_3.m128i_i64, *(double *)vector_4.m128i_i64);
                                            pointer_1[46] += pointer_1[48] - pointer_1[52];
                                            if (value_355) {
                                                value_354 = *pointer_74;
                                                pointer_71 = calloc_10;
                                                pointer_67 = pointer_74;
                                                pointer_70 = (int64 *)&pointer_74[value_355];
                                            } else {
                                                pointer_71 = calloc_10;
                                                pointer_1[12] = 0;
                                                *((uint8 *)pointer_1 + 56) = 0;
                                                value_354 = 0;
                                                pointer_67 = pointer_74;
                                                pointer_70 = pointer_71;
                                            }
                                            value_345 = value_347;
                                            pointer_69 = pointer_71;
                                            *((uint64 *)pointer_1 + 25) = pointer_70;
                                            *((uint64 *)pointer_1 + 24) = pointer_71;
                                        } else {
                                            value_354 = 0;
                                        }
                                    } else {
                                        pointer_69 = (int64 *)((char *)pointer_71 + 1);
                                        *((uint64 *)pointer_1 + 24) = (char *)pointer_71 + 1;
                                        value_354 = *(uint8 *)pointer_71;
                                        pointer_71 = (int64 *)((char *)pointer_71 + 1);
                                    }
                                    value_34 = (uint8)value_484 == 0;
                                    *(uint8 *)(value_345 + 4 * value_346 - 3) = value_354;
                                    value_349 = -1;
                                    if (!value_34) {
                                        if (pointer_69 < pointer_70) {
                                            *((uint64 *)pointer_1 + 24) = (char *)pointer_69 + 1;
                                            value_348 = *(uint8 *)pointer_69;
                                            pointer_69 = (int64 *)((char *)pointer_69 + 1);
                                        } else if (pointer_1[12]) {
                                            pointer_75 = pointer_67;
                                            value_356 = (*((int64(**)(uint64, uint8 *, uint64, double, double, double, double))pointer_1 +
                                                           2))(*((uint64 *)pointer_1 + 5), pointer_67, (uint32)pointer_1[13],
                                                               *(double *)vector_1.m128i_i64, *(double *)vector_2.m128i_i64,
                                                               *(double *)vector_3.m128i_i64, *(double *)vector_4.m128i_i64);
                                            pointer_1[46] += pointer_1[48] - pointer_1[52];
                                            if (value_356) {
                                                value_348 = *pointer_75;
                                                pointer_69 = calloc_10;
                                                pointer_67 = pointer_75;
                                                pointer_70 = (int64 *)&pointer_75[value_356];
                                            } else {
                                                pointer_69 = calloc_10;
                                                pointer_1[12] = 0;
                                                *((uint8 *)pointer_1 + 56) = 0;
                                                value_348 = 0;
                                                pointer_67 = pointer_75;
                                                pointer_70 = pointer_69;
                                            }
                                            value_345 = value_347;
                                            *((uint64 *)pointer_1 + 25) = pointer_70;
                                            *((uint64 *)pointer_1 + 24) = pointer_69;
                                        } else {
                                            value_348 = 0;
                                        }
                                        value_349 = value_483 | value_348;
                                        pointer_71 = pointer_69;
                                    }
                                    *(uint8 *)(value_345 + 4 * value_346) = value_349;
                                    LOW32(amount_7) |= value_349;
                                    ++value_346;
                                    value_499 = (uint32)(value_499 + 4);
                                } while ((int)value_346 < *pointer_1);
                            }
                            amount_8 = amount_9;
                            if (!value_486)
                                goto LABEL_829;
                            if (*((uint64 *)pointer_1 + 2)) {
                                value_357 = *((uint64 *)pointer_1 + 25);
                                value_328 = *((uint64 *)pointer_1 + 24);
                                value_358 = (uint32)(value_357 - value_328);
                                value_359 = (uint32)(value_486 - value_358);
                                if (value_486 > (int)value_358) {
                                    *((uint64 *)pointer_1 + 24) = value_357;
                                    (*((void (**)(uint64, int64, int64, int64, uint8 *, double, double, double, double))pointer_1 + 3))(
                                        *((uint64 *)pointer_1 + 5), value_359, value_358, value_357, pointer_67,
                                        *(double *)vector_1.m128i_i64, *(double *)vector_2.m128i_i64, *(double *)vector_3.m128i_i64,
                                        *(double *)vector_4.m128i_i64);
                                    pointer_67 = (uint8 *)value_500;
                                    goto LABEL_829;
                                }
                            } else {
                                value_328 = *((uint64 *)pointer_1 + 24);
                            }
                            *((uint64 *)pointer_1 + 24) = value_471 + value_328;
                        LABEL_829:
                            value_329 = pointer_1[1];
                            value_326 = LOW32(amount_8) + 1;
                            if (value_326 >= value_329)
                                goto LABEL_962;
                        }
                    }
                }
                if (!(uint32)value_494)
                    goto LABEL_888;
                if (!(uint32)value_495)
                    goto LABEL_888;
                if (!(uint32)value_490)
                    goto LABEL_888;
                value_321 = value_494;
                LOW32(value_497) = stbi__high_bit(value_494);
                stbi_bitcount_2 = stbi__bitcount(value_321);
                value_322 = value_495;
                value_316 = stbi_bitcount_2;
                LOW32(value_492) = stbi__high_bit(value_495);
                stbi_bitcount_3 = stbi__bitcount(value_322);
                value_323 = value_490;
                value_317 = stbi_bitcount_3;
                LOW32(text_16) = stbi__high_bit(value_490);
                stbi_bitcount_4 = stbi__bitcount(value_323);
                value_324 = value_493;
                LOW32(value_499) = stbi_bitcount_4;
                LOW32(value_480) = stbi__high_bit(value_493);
                stbi_bitcount = stbi__bitcount(value_324);
                if (value_316 > 8 || value_317 > 8 || (uint32)value_499 > 8 || stbi_bitcount >= 9) {
                LABEL_888:
                    free();
                    value_83 = 4293961421LL;
                    goto LABEL_210;
                }
                LOW32(value_497) = value_497 - 7;
                LOW32(value_492) = value_492 - 7;
                LOW32(text_16) = (uint32)text_16 - 7;
                LOW32(value_480) = value_480 - 7;
                LOW8(value_325) = 1;
                value_483 = 0;
                LOW32(value_484) = 0;
                value_477 = value_325;
                LOW32(value_489) = value_493;
                goto LABEL_825;
            }
        LABEL_212:
            value_60 = 4293961208LL;
            goto LABEL_535;
        }
        ++pointer_8;
        --value_2;
    } while (value_2);
    *((uint128 *)pointer_1 + 12) = *((uint128 *)pointer_1 + 13);
    buffer_1[0] = pointer_1;
    if (!(uint32)stbi__parse_png_file(buffer_1, 0, 4)) {
        malloc_2 = 0;
        goto LABEL_37;
    }
    if (buffer_2[0] < 9) {
        *(uint32 *)arg_1 = 8;
        pointer_9 = (int *)buffer_1[0];
        malloc_2 = value_469;
        value_5 = *(uint32 *)(buffer_1[0] + 12LL);
        if (value_5 == 4)
            goto LABEL_35;
        if (value_469) {
            text_1 = (char *)&pointer_1bd4d0 + 4293961142LL;
            value_6 = *(uint32 *)buffer_1[0];
            calloc_10 = (int64 *)*(uint32 *)buffer_1[0];
            if (value_6 <= 0x1FFFFFFF) {
                pointer_10 = (int64 *)*(uint32 *)(buffer_1[0] + 4LL);
                if ((int)pointer_10 >= 0) {
                    if (*(uint32 *)(buffer_1[0] + 4LL)) {
                        if (0x7FFFFFFF / (uint32)pointer_10 >= 4 * (int)calloc_10) {
                            LOW32(value_498) = 4 * (uint32)calloc_10;
                            value_499 = (uint64)pointer_10;
                            malloc_3 = malloc((uint32)((uint32)pointer_10 * 4 * (uint32)calloc_10));
                            if (malloc_3) {
                                malloc_4 = (int64 *)malloc_3;
                                value_7 = 8 * value_5 + 4;
                                if (value_7 <= 0x1C) {
                                    value_8 = 269488128;
                                    if (_bittest(&value_8, value_7)) {
                                        LOW32(value_494) = 8 * value_5 + 4;
                                        value_9 = -1;
                                        vector_7.m128i_i32[0] = stb_image_int_16c5c8;
                                        vector_7.m128i_i32[1] = stb_image_int_16c5c8;
                                        vector_7.m128i_i32[2] = stb_image_int_16c5c8;
                                        vector_7.m128i_i32[3] = stb_image_int_16c5c8;
                                        vector_8 = v_pbroadcastw((Vec128)(uint16)stb_image_short_1bce1c);
                                        vector_9.m256i_i64[0] = stb_image_long_16d030;
                                        vector_9.m256i_i64[1] = stb_image_long_16d030;
                                        vector_9.m256i_i64[2] = stb_image_long_16d030;
                                        vector_9.m256i_i64[3] = stb_image_long_16d030;
                                        vector_10.m256i_i64[0] = stb_image_long_16d030;
                                        vector_10.m256i_i64[1] = stb_image_long_16d030;
                                        vector_10.m256i_i64[2] = stb_image_long_16d030;
                                        vector_10.m256i_i64[3] = stb_image_long_16d030;
                                        vector_11.m256i_i64[0] = stb_image_long_16d290;
                                        vector_11.m256i_i64[1] = stb_image_long_16d290;
                                        vector_11.m256i_i64[2] = stb_image_long_16d290;
                                        vector_11.m256i_i64[3] = stb_image_long_16d290;
                                        vector_12.m256i_i64[0] = stb_image_long_16d290;
                                        vector_12.m256i_i64[1] = stb_image_long_16d290;
                                        vector_12.m256i_i64[2] = stb_image_long_16d290;
                                        vector_12.m256i_i64[3] = stb_image_long_16d290;
                                        vector_13 = (Vec128)stb_image_block_16c2a0;
                                        vector_14 = (Vec128)stb_image_block_16b750;
                                        *(uint128 *)vector_15.m256i_i8 = stb_image_block_16c2a0;
                                        *(uint128 *)&vector_15.m256i_u64[2] = stb_image_block_16c2a0;
                                        wide_1 = stb_image_block_16b750;
                                        wide_2 = stb_image_block_16b750;
                                        vector_16 = v_pbroadcastb((Vec128)(uint8)stb_image_byte_1bce1e);
                                        vector_17 = v_pcmpeqd(vector_5, vector_5);
                                        vector_18 = v256_pcmpeqd(vector_6, vector_6);
                                        value_500 = (int64)malloc_4;
                                        malloc_12 = malloc_2;
                                        value_10 = (uint32)calloc_10 - 1;
                                        LOW32(value_492) = (uint32)calloc_10 - 1;
                                        if ((int)calloc_10 - 2 < -1)
                                            value_9 = (uint32)calloc_10 - 2;
                                        value_490 = (uint32)((uint32)calloc_10 - value_9 - 2);
                                        LOW32(value_495) = (uint32)calloc_10 * value_5;
                                        value_11 = (value_490 + 1) & 0x1FFFFFFF0LL;
                                        value_497 = value_490 + 1;
                                        value_12 = (value_490 + 1) & 0xFFFFFFFFFFFFFFE0LL;
                                        value_484 = (value_490 + 1) & 0x1FFFFFF80LL;
                                        value_493 = 3 * value_11;
                                        value_481 = 3 * value_12;
                                        value_482 = 2 * value_12;
                                        value_485 = 2 * value_11;
                                        value_491 = 4 * value_12;
                                        value_476 = 4 * value_484;
                                        value_496 = malloc_2 + 96;
                                        value_487 = (int64)(malloc_4 + 48);
                                        LOW32(value_488) = value_10 - value_12;
                                        value_13 = value_12;
                                        value_14 = 0;
                                        LOW32(pointer_103) = value_10 - value_484;
                                        value_15 = 0;
                                        value_478 = (value_490 + 1) & 0xFFFFFFFFFFFFFFE0LL;
                                        LOW32(text_16) = (uint32)calloc_10 - 1 - value_11;
                                        value_489 = 4 * value_11;
                                        value_16 = 0;
                                        while (1) {
                                            pointer_14 = (uint128 *)(malloc_2 + value_16);
                                            text_2 = (char *)(value_500 + value_14);
                                            pointer_15 = (uint8 *)(value_500 + (uint32)(4 * value_15 * (uint32)calloc_10));
                                            pointer_16 = (uint8 *)(malloc_2 + (uint32)(value_5 * value_15 * (uint32)calloc_10));
                                            if ((uint32)value_494 == 20) {
                                                if ((uint32)calloc_10) {
                                                    if ((uint32)value_490 < 0xF) {
                                                        value_21 = value_492;
                                                        goto LABEL_77;
                                                    }
                                                    if ((uint32)value_490 >= 0x1F) {
                                                        value_28 = 0;
                                                        do {
                                                            vector_63 = *(Vec256 *)&pointer_14[value_28 / 8];
                                                            vector_64 = *(Vec256 *)&pointer_14[value_28 / 8 + 2];
                                                            vector_65 = v256_pshufb(vector_63, vector_10);
                                                            vector_66 = v256_pblendd(v256_pshufb(vector_63, vector_12),
                                                                                     v256_pshufb(vector_64, vector_11), 204);
                                                            vector_67 = v256_permq(
                                                                v256_pblendd(vector_65, v256_pshufb(vector_64, vector_9), 204), 216);
                                                            vector_68 = v256_permq(vector_66, 216);
                                                            vector_69 = v256_punpcklbw(vector_67, vector_68);
                                                            vector_70 = v256_punpcklbw(vector_67, vector_67);
                                                            vector_71 = v256_punpckhbw(vector_67, vector_67);
                                                            vector_72 = v256_punpckhbw(vector_67, vector_68);
                                                            vector_73 = v256_punpcklwd(vector_70, vector_69);
                                                            vector_74 = v256_punpckhwd(vector_70, vector_69);
                                                            vector_75 = v256_punpcklwd(vector_71, vector_72);
                                                            vector_76 = v256_punpckhwd(vector_71, vector_72);
                                                            *(uint128 *)&text_2[4 * value_28 + 32] = *(uint128 *)vector_75.m256i_i8;
                                                            *(uint128 *)&text_2[4 * value_28 + 48] = *(uint128 *)vector_76.m256i_i8;
                                                            vector_12.m256i_i64[0] = stb_image_long_16d290;
                                                            vector_12.m256i_i64[1] = stb_image_long_16d290;
                                                            vector_12.m256i_i64[2] = stb_image_long_16d290;
                                                            vector_12.m256i_i64[3] = stb_image_long_16d290;
                                                            *(uint128 *)&text_2[4 * value_28] = *(uint128 *)vector_73.m256i_i8;
                                                            *(uint128 *)&text_2[4 * value_28 + 16] = *(uint128 *)vector_74.m256i_i8;
                                                            *(Vec256 *)&text_2[4 * value_28 + 96] =
                                                                v256_perm2i128(vector_75, vector_76, 49);
                                                            *(Vec256 *)&text_2[4 * value_28 + 64] =
                                                                v256_perm2i128(vector_73, vector_74, 49);
                                                            value_28 += 32LL;
                                                        } while (value_13 != value_28);
                                                        vector_14 = (Vec128)stb_image_block_16b750;
                                                        wide_1 = stb_image_block_16b750;
                                                        wide_2 = stb_image_block_16b750;
                                                        if (value_497 == value_13)
                                                            goto LABEL_39;
                                                        value_24 = value_13;
                                                        if ((value_497 & 0x10) == 0) {
                                                            pointer_16 += value_482;
                                                            pointer_15 += value_491;
                                                            value_21 = value_488;
                                                        LABEL_77:
                                                            value_29 = 0;
                                                            do {
                                                                *(uint32 *)&pointer_15[2 * value_29] =
                                                                    v_pshufb((Vec128) * (uint16 *)&pointer_16[value_29], vector_7)
                                                                        .m128i_u32[0];
                                                                value_29 += 2;
                                                                --value_21;
                                                            } while (value_21 >= 0);
                                                            goto LABEL_39;
                                                        }
                                                    } else {
                                                        value_24 = 0;
                                                    }
                                                    pointer_15 += value_489;
                                                    pointer_16 += value_485;
                                                    do {
                                                        vector_36 = *(Vec128 *)((char *)pointer_14 + 2 * value_24);
                                                        vector_37 = *(Vec128 *)((char *)pointer_14 + 2 * value_24 + 16);
                                                        vector_38 = v_packuswb((Vec128)(*(uint128 *)&vector_36 & *(uint128 *)&vector_8),
                                                                               (Vec128)(*(uint128 *)&vector_37 & *(uint128 *)&vector_8));
                                                        vector_39 = v_punpcklbw(vector_38, vector_38);
                                                        vector_40 = v_punpckhbw(vector_38, vector_38);
                                                        *(Vec128 *)&text_2[4 * value_24 + 32] = v_punpcklwd(vector_40, vector_37);
                                                        *(Vec128 *)&text_2[4 * value_24 + 48] = v_punpckhwd(vector_40, vector_37);
                                                        *(Vec128 *)&text_2[4 * value_24] = v_punpcklwd(vector_39, vector_36);
                                                        *(Vec128 *)&text_2[4 * value_24 + 16] = v_punpckhwd(vector_39, vector_36);
                                                        value_24 += 16LL;
                                                    } while (value_11 != value_24);
                                                    vector_14 = (Vec128)stb_image_block_16b750;
                                                    wide_1 = stb_image_block_16b750;
                                                    wide_2 = stb_image_block_16b750;
                                                    value_21 = (int)text_16;
                                                    if (value_497 == value_11)
                                                        goto LABEL_39;
                                                    goto LABEL_77;
                                                }
                                            } else if ((uint32)value_494 == 28) {
                                                if ((uint32)calloc_10) {
                                                    if ((uint32)value_490 < 0xF) {
                                                        value_20 = value_492;
                                                        goto LABEL_70;
                                                    }
                                                    if ((uint32)value_490 >= 0x1F) {
                                                        value_26 = 0;
                                                        *(uint128 *)vector_41.m256i_i8 = wide_1;
                                                        *(uint128 *)&vector_41.m256i_u64[2] = wide_2;
                                                        do {
                                                            *(uint128 *)vector_42.m256i_i8 = *pointer_14;
                                                            *(uint128 *)vector_43.m256i_i8 = pointer_14[1];
                                                            *(uint128 *)vector_44.m256i_i8 = pointer_14[2];
                                                            *(uint128 *)&vector_42.m256i_u64[2] = pointer_14[3];
                                                            *(uint128 *)&vector_43.m256i_u64[2] = pointer_14[4];
                                                            *(uint128 *)&vector_44.m256i_u64[2] = pointer_14[5];
                                                            pointer_14 += 6;
                                                            vector_45 = v256_pshufb(vector_42, vector_15);
                                                            vector_46 = v256_pshufb(vector_44, vector_15);
                                                            vector_47 = v256_pshufb(vector_43, vector_15);
                                                            vector_48 = v256_palignr(vector_45, vector_46, 11);
                                                            vector_49 = v256_palignr(vector_47, vector_45, 11);
                                                            vector_50 = v256_palignr(vector_46, vector_47, 11);
                                                            vector_51 = v256_palignr(vector_50, vector_48, 11);
                                                            vector_52 = v256_palignr(vector_48, vector_49, 11);
                                                            vector_53 = v256_pblendvb(vector_50, vector_49, vector_41);
                                                            vector_54 = v256_palignr(vector_52, vector_52, 10);
                                                            vector_55 = v256_punpcklbw(vector_51, vector_18);
                                                            vector_56 = v256_punpckhbw(vector_51, vector_18);
                                                            vector_57 = v256_punpcklbw(vector_54, vector_49);
                                                            vector_58 = v256_punpckhbw(vector_54, vector_53);
                                                            vector_59 = v256_punpcklwd(vector_57, vector_55);
                                                            vector_60 = v256_punpckhwd(vector_57, vector_55);
                                                            vector_61 = v256_punpcklwd(vector_58, vector_56);
                                                            vector_62 = v256_punpckhwd(vector_58, vector_56);
                                                            *(uint128 *)&text_2[4 * value_26 + 32] = *(uint128 *)vector_61.m256i_i8;
                                                            *(uint128 *)&text_2[4 * value_26 + 48] = *(uint128 *)vector_62.m256i_i8;
                                                            *(uint128 *)&text_2[4 * value_26] = *(uint128 *)vector_59.m256i_i8;
                                                            *(uint128 *)&text_2[4 * value_26 + 16] = *(uint128 *)vector_60.m256i_i8;
                                                            *(Vec256 *)&text_2[4 * value_26 + 96] =
                                                                v256_perm2i128(vector_61, vector_62, 49);
                                                            *(Vec256 *)&text_2[4 * value_26 + 64] =
                                                                v256_perm2i128(vector_59, vector_60, 49);
                                                            value_26 += 32;
                                                        } while (value_13 != value_26);
                                                        wide_1 = *(uint128 *)vector_41.m256i_i8;
                                                        wide_2 = *(uint128 *)&vector_41.m256i_u64[2];
                                                        vector_12.m256i_i64[0] = stb_image_long_16d290;
                                                        vector_12.m256i_i64[1] = stb_image_long_16d290;
                                                        vector_12.m256i_i64[2] = stb_image_long_16d290;
                                                        vector_12.m256i_i64[3] = stb_image_long_16d290;
                                                        vector_14 = (Vec128)stb_image_block_16b750;
                                                        vector_8 = v_pbroadcastw((Vec128)(uint16)stb_image_short_1bce1c);
                                                        if (value_497 == value_13)
                                                            goto LABEL_39;
                                                        value_23 = value_13;
                                                        if ((value_497 & 0x10) == 0) {
                                                            pointer_16 += value_481;
                                                            pointer_15 += value_491;
                                                            value_20 = value_488;
                                                            do {
                                                            LABEL_70:
                                                                *pointer_15 = *pointer_16;
                                                                pointer_15[1] = pointer_16[1];
                                                                value_27 = pointer_16[2];
                                                                pointer_16 += 3;
                                                                pointer_15[2] = value_27;
                                                                pointer_15[3] = -1;
                                                                pointer_15 += 4;
                                                                --value_20;
                                                            } while (value_20 >= 0);
                                                            goto LABEL_39;
                                                        }
                                                    } else {
                                                        value_23 = 0;
                                                    }
                                                    pointer_15 += value_489;
                                                    pointer_16 += value_493;
                                                    pointer_17 = (Vec128 *)(malloc_2 + value_16 + 3 * value_23);
                                                    do {
                                                        vector_19 = *pointer_17;
                                                        vector_20 = pointer_17[1];
                                                        vector_21 = pointer_17[2];
                                                        pointer_17 += 3;
                                                        vector_22 = v_pshufb(vector_19, vector_13);
                                                        vector_23 = v_pshufb(vector_21, vector_13);
                                                        vector_24 = v_pshufb(vector_20, vector_13);
                                                        vector_25 = v_palignr(vector_22, vector_23, 11);
                                                        vector_26 = v_palignr(vector_24, vector_22, 11);
                                                        vector_27 = v_palignr(vector_23, vector_24, 11);
                                                        vector_28 = v_palignr(vector_27, vector_25, 11);
                                                        vector_29 = v_palignr(vector_25, vector_26, 11);
                                                        vector_30 = v_pblendvb(vector_27, vector_26, vector_14);
                                                        vector_31 = v_palignr(vector_29, vector_29, 10);
                                                        vector_32 = v_punpcklbw(vector_31, vector_26);
                                                        vector_33 = v_punpckhbw(vector_31, vector_30);
                                                        vector_34 = v_punpcklbw(vector_28, vector_17);
                                                        vector_35 = v_punpckhbw(vector_28, vector_17);
                                                        *(Vec128 *)&text_2[4 * value_23] = v_punpcklwd(vector_32, vector_34);
                                                        vector_14 = (Vec128)stb_image_block_16b750;
                                                        *(Vec128 *)&text_2[4 * value_23 + 48] = v_punpckhwd(vector_33, vector_35);
                                                        *(Vec128 *)&text_2[4 * value_23 + 32] = v_punpcklwd(vector_33, vector_35);
                                                        *(Vec128 *)&text_2[4 * value_23 + 16] = v_punpckhwd(vector_32, vector_34);
                                                        value_23 += 16LL;
                                                    } while (value_11 != value_23);
                                                    wide_1 = stb_image_block_16b750;
                                                    wide_2 = stb_image_block_16b750;
                                                    value_20 = (int)text_16;
                                                    if (value_497 == value_11)
                                                        goto LABEL_39;
                                                    goto LABEL_70;
                                                }
                                            } else if ((uint32)calloc_10) {
                                                if ((uint32)value_490 < 0xF) {
                                                    value_22 = value_492;
                                                    goto LABEL_89;
                                                }
                                                if ((uint32)value_490 >= 0x7F) {
                                                    value_30 = value_487 + value_14;
                                                    value_31 = 0;
                                                    value_32 = value_496 + value_16;
                                                    value_33 = value_484;
                                                    do {
                                                        vector_77 = *(Vec256 *)(value_32 + value_31 - 96);
                                                        vector_78 = *(Vec256 *)(value_32 + value_31 - 64);
                                                        vector_79 = *(Vec256 *)(value_32 + value_31 - 32);
                                                        vector_80 = AT(Vec256, value_32, value_31);
                                                        vector_81 = v256_punpcklbw(vector_77, vector_77);
                                                        vector_82 = v256_punpcklbw(vector_77, vector_18);
                                                        vector_83 = v256_punpckhbw(vector_77, vector_77);
                                                        vector_84 = v256_punpckhbw(vector_77, vector_18);
                                                        vector_85 = v256_punpcklwd(vector_81, vector_82);
                                                        vector_86 = v256_punpckhwd(vector_81, vector_82);
                                                        vector_87 = v256_punpcklwd(vector_83, vector_84);
                                                        vector_88 = v256_punpckhwd(vector_83, vector_84);
                                                        wide_3 = *(uint128 *)vector_87.m256i_i8;
                                                        wide_4 = *(uint128 *)vector_88.m256i_i8;
                                                        vector_89 = v256_perm2i128(vector_87, vector_88, 49);
                                                        vector_90 = v256_punpcklbw(vector_78, vector_18);
                                                        *(uint128 *)(value_30 + 4 * value_31 - 352) = wide_3;
                                                        *(uint128 *)(value_30 + 4 * value_31 - 352 + 16) = wide_4;
                                                        *(uint128 *)(value_30 + 4 * value_31 - 384) = *(uint128 *)vector_85.m256i_i8;
                                                        *(uint128 *)(value_30 + 4 * value_31 - 384 + 16) = *(uint128 *)vector_86.m256i_i8;
                                                        *(Vec256 *)(value_30 + 4 * value_31 - 288) = vector_89;
                                                        *(Vec256 *)(value_30 + 4 * value_31 - 320) =
                                                            v256_perm2i128(vector_85, vector_86, 49);
                                                        vector_91 = v256_punpcklbw(vector_78, vector_78);
                                                        vector_92 = v256_punpckhbw(vector_78, vector_78);
                                                        vector_93 = v256_punpckhbw(vector_78, vector_18);
                                                        vector_94 = v256_punpcklwd(vector_91, vector_90);
                                                        vector_95 = v256_punpckhwd(vector_91, vector_90);
                                                        vector_96 = v256_punpcklwd(vector_92, vector_93);
                                                        vector_97 = v256_punpckhwd(vector_92, vector_93);
                                                        *(uint128 *)vector_85.m256i_i8 = *(uint128 *)vector_96.m256i_i8;
                                                        *(uint128 *)&vector_85.m256i_u64[2] = *(uint128 *)vector_97.m256i_i8;
                                                        vector_98 = v256_perm2i128(vector_96, vector_97, 49);
                                                        vector_99 = v256_punpckhbw(vector_79, vector_18);
                                                        *(uint128 *)(value_30 + 4 * value_31 - 256) = *(uint128 *)vector_94.m256i_i8;
                                                        *(uint128 *)(value_30 + 4 * value_31 - 256 + 16) = *(uint128 *)vector_95.m256i_i8;
                                                        vector_100 = v256_punpcklbw(vector_79, vector_18);
                                                        *(Vec256 *)(value_30 + 4 * value_31 - 224) = vector_85;
                                                        *(Vec256 *)(value_30 + 4 * value_31 - 160) = vector_98;
                                                        *(Vec256 *)(value_30 + 4 * value_31 - 192) =
                                                            v256_perm2i128(vector_94, vector_95, 49);
                                                        vector_101 = v256_punpcklbw(vector_79, vector_79);
                                                        vector_102 = v256_punpckhbw(vector_79, vector_79);
                                                        vector_103 = v256_punpcklwd(vector_101, vector_100);
                                                        vector_104 = v256_punpckhwd(vector_101, vector_100);
                                                        vector_105 = v256_punpcklwd(vector_102, vector_99);
                                                        vector_106 = v256_punpckhwd(vector_102, vector_99);
                                                        *(uint128 *)vector_85.m256i_i8 = *(uint128 *)vector_105.m256i_i8;
                                                        *(uint128 *)&vector_85.m256i_u64[2] = *(uint128 *)vector_106.m256i_i8;
                                                        vector_107 = v256_perm2i128(vector_105, vector_106, 49);
                                                        vector_108 = v256_punpcklbw(vector_80, vector_18);
                                                        *(uint128 *)(value_30 + 4 * value_31 - 128) = *(uint128 *)vector_103.m256i_i8;
                                                        *(uint128 *)(value_30 + 4 * value_31 - 128 + 16) = *(uint128 *)vector_104.m256i_i8;
                                                        vector_109 = v256_punpckhbw(vector_80, vector_18);
                                                        *(Vec256 *)(value_30 + 4 * value_31 - 96) = vector_85;
                                                        *(Vec256 *)(value_30 + 4 * value_31 - 32) = vector_107;
                                                        *(Vec256 *)(value_30 + 4 * value_31 - 64) =
                                                            v256_perm2i128(vector_103, vector_104, 49);
                                                        vector_110 = v256_punpcklbw(vector_80, vector_80);
                                                        vector_111 = v256_punpckhbw(vector_80, vector_80);
                                                        vector_112 = v256_punpcklwd(vector_110, vector_108);
                                                        vector_113 = v256_punpcklwd(vector_111, vector_109);
                                                        vector_114 = v256_punpckhwd(vector_111, vector_109);
                                                        vector_115 = v256_punpckhwd(vector_110, vector_108);
                                                        *(uint128 *)(value_30 + 4 * value_31 + 32) = *(uint128 *)vector_113.m256i_i8;
                                                        *(uint128 *)(value_30 + 4 * value_31 + 48) = *(uint128 *)vector_114.m256i_i8;
                                                        *(uint128 *)(value_30 + 4 * value_31) = *(uint128 *)vector_112.m256i_i8;
                                                        *(uint128 *)(value_30 + 4 * value_31 + 16) = *(uint128 *)vector_115.m256i_i8;
                                                        *(Vec256 *)(value_30 + 4 * value_31 + 96) =
                                                            v256_perm2i128(vector_113, vector_114, 49);
                                                        *(Vec256 *)(value_30 + 4 * value_31 + 64) =
                                                            v256_perm2i128(vector_112, vector_115, 49);
                                                        value_31 += 128;
                                                    } while (value_33 != value_31);
                                                    vector_9.m256i_i64[0] = stb_image_long_16d030;
                                                    vector_9.m256i_i64[1] = stb_image_long_16d030;
                                                    vector_9.m256i_i64[2] = stb_image_long_16d030;
                                                    vector_9.m256i_i64[3] = stb_image_long_16d030;
                                                    vector_10.m256i_i64[0] = stb_image_long_16d030;
                                                    vector_10.m256i_i64[1] = stb_image_long_16d030;
                                                    vector_10.m256i_i64[2] = stb_image_long_16d030;
                                                    vector_10.m256i_i64[3] = stb_image_long_16d030;
                                                    vector_11.m256i_i64[0] = stb_image_long_16d290;
                                                    vector_11.m256i_i64[1] = stb_image_long_16d290;
                                                    vector_11.m256i_i64[2] = stb_image_long_16d290;
                                                    vector_11.m256i_i64[3] = stb_image_long_16d290;
                                                    vector_12.m256i_i64[0] = stb_image_long_16d290;
                                                    vector_12.m256i_i64[1] = stb_image_long_16d290;
                                                    vector_12.m256i_i64[2] = stb_image_long_16d290;
                                                    vector_12.m256i_i64[3] = stb_image_long_16d290;
                                                    vector_14 = (Vec128)stb_image_block_16b750;
                                                    wide_1 = stb_image_block_16b750;
                                                    wide_2 = stb_image_block_16b750;
                                                    malloc_2 = malloc_12;
                                                    value_34 = value_497 == value_33;
                                                    value_13 = value_478;
                                                    if (value_34)
                                                        goto LABEL_39;
                                                    value_25 = value_484;
                                                    if ((value_497 & 0x70) == 0) {
                                                        pointer_16 += value_484;
                                                        pointer_15 += value_476;
                                                        value_22 = (int)pointer_103;
                                                    LABEL_89:
                                                        value_35 = 0;
                                                        do {
                                                            *(uint32 *)&pointer_15[4 * value_35] =
                                                                v_pshufb(v_pinsrb(vector_16, (Vec128)(uint8)pointer_16[value_35], 0),
                                                                         vector_7)
                                                                    .m128i_u32[0];
                                                            ++value_35;
                                                            --value_22;
                                                        } while (value_22 >= 0);
                                                        goto LABEL_39;
                                                    }
                                                } else {
                                                    value_25 = 0;
                                                }
                                                pointer_15 += value_489;
                                                pointer_16 += value_11;
                                                do {
                                                    vector_116 = *(Vec128 *)((char *)pointer_14 + value_25);
                                                    vector_117 = v_punpcklbw(vector_116, vector_116);
                                                    vector_118 = v_punpcklbw(vector_116, vector_17);
                                                    vector_119 = v_punpckhbw(vector_116, vector_116);
                                                    vector_120 = v_punpckhbw(vector_116, vector_17);
                                                    *(Vec128 *)&text_2[4 * value_25 + 48] = v_punpckhwd(vector_119, vector_120);
                                                    *(Vec128 *)&text_2[4 * value_25 + 32] = v_punpcklwd(vector_119, vector_120);
                                                    *(Vec128 *)&text_2[4 * value_25 + 16] = v_punpckhwd(vector_117, vector_118);
                                                    *(Vec128 *)&text_2[4 * value_25] = v_punpcklwd(vector_117, vector_118);
                                                    value_25 += 16;
                                                } while (value_11 != value_25);
                                                vector_14 = (Vec128)stb_image_block_16b750;
                                                wide_1 = stb_image_block_16b750;
                                                wide_2 = stb_image_block_16b750;
                                                value_22 = (int)text_16;
                                                if (value_497 == value_11)
                                                    goto LABEL_39;
                                                goto LABEL_89;
                                            }
                                        LABEL_39:
                                            value_16 += value_495;
                                            value_14 += value_498;
                                            if (++value_15 == value_499) {
                                                malloc_6 = value_500;
                                                goto LABEL_565;
                                            }
                                        }
                                    }
                                }
                            LABEL_600:
                                free();
                                text_1 = (char *)&pointer_1bd4d0 + 4293960299LL;
                            }
                        }
                    } else {
                        malloc_6 = malloc(0);
                        if (malloc_6)
                            goto LABEL_565;
                    }
                }
            }
        LABEL_167:
            free();
            *(&pointer_1bd4d0 + 536745409) = text_1;
        }
    LABEL_168:
        pointer_9[3] = 4;
        return 0;
    }
    if (buffer_2[0] != 16) {
        *(&pointer_1bd4d0 + 536745409) = (uint8 *)((char *)&pointer_1bd4d0 + 4293961316LL);
        return 0;
    }
    *(uint32 *)arg_1 = 16;
    pointer_9 = (int *)buffer_1[0];
    malloc_2 = value_469;
    value_19 = *(uint32 *)(buffer_1[0] + 12LL);
    if ((uint32)value_19 == 4)
        goto LABEL_35;
    if (!value_469)
        goto LABEL_168;
    pointer_20 = (int64 *)*(uint32 *)buffer_1[0];
    malloc_12 = value_469;
    text_1 = (char *)&pointer_1bd4d0 + 4293961142LL;
    calloc_10 = pointer_20;
    if ((uint32)pointer_20 > 0x1FFFFFFF)
        goto LABEL_167;
    value_39 = *(uint32 *)(buffer_1[0] + 4LL);
    if ((int)value_39 < 0)
        goto LABEL_167;
    value_40 = 4 * (uint32)calloc_10;
    if (*(uint32 *)(buffer_1[0] + 4LL)) {
        if (0x7FFFFFFF / (uint32)value_39 < value_40 || (uint32)value_39 * value_40 > 0x3FFFFFFF)
            goto LABEL_167;
    }
    LOW32(value_499) = 4 * (uint32)calloc_10;
    malloc_5 = malloc((uint32)(8 * value_39 * (uint32)calloc_10));
    if (!malloc_5)
        goto LABEL_167;
    malloc_6 = malloc_5;
    if (!value_39)
        goto LABEL_565;
    value_41 = 8 * value_19 + 4;
    if (value_41 > 0x1C)
        goto LABEL_600;
    value_42 = 269488128;
    LOW32(value_498) = 8 * value_19 + 4;
    if (!_bittest(&value_42, value_41))
        goto LABEL_600;
    value_43 = -1;
    vector_122 = (Vec256)stb_image_block_186820;
    vector_123 = (Vec256)stb_image_block_186700;
    vector_124.m128i_i64[0] = stb_image_long_16d1b8;
    vector_124.m128i_i64[1] = stb_image_long_16d1b8;
    vector_125 = (Vec256)stb_image_block_186720;
    vector_126.m256i_i64[0] = stb_image_long_16d2e8;
    vector_126.m256i_i64[1] = stb_image_long_16d2e8;
    vector_126.m256i_i64[2] = stb_image_long_16d2e8;
    vector_126.m256i_i64[3] = stb_image_long_16d2e8;
    vector_127 = v_pbroadcastb((Vec128)(uint8)stb_image_byte_1bce1e);
    vector_128 = v_pcmpeqd(vector_121, vector_121);
    value_494 = value_19;
    value_500 = malloc_6;
    LOW32(value_497) = (uint32)calloc_10 - 1;
    if ((int)calloc_10 - 2 < -1)
        value_43 = (uint32)calloc_10 - 2;
    value_44 = 0;
    value_45 = 0;
    value_490 = (uint32)((uint32)calloc_10 - value_43 - 2);
    LOW32(value_495) = (uint32)calloc_10 * value_19;
    value_488 = malloc_6 + 192;
    value_46 = (value_490 + 1) & 0x1FFFFFFF8LL;
    value_492 = value_490 + 1;
    value_485 = (value_490 + 1) & 0xFFFFFFFFFFFFFFE0LL;
    LOW32(value_478) = (uint32)calloc_10 - 1 - ((value_490 + 1) & 0xFFFFFFE0);
    LOW32(text_16) = (uint32)calloc_10 - 1 - ((value_490 + 1) & 0xFFFFFFF8);
    value_493 = 4 * value_46;
    value_47 = 0;
    value_489 = 8 * value_46;
    value_496 = 8 * value_485;
    value_487 = 2 * value_485;
    value_484 = 6 * value_46;
    value_491 = malloc_12 + 48;
    while (2) {
        text_3 = (char *)(value_500 + 2LL * value_44);
        vector_129.m128i_i64[1] = value_500 + 2LL * (uint32)(4 * value_47 * (uint32)calloc_10);
        pointer_21 = (Vec128 *)(malloc_12 + 2LL * value_45);
        value_48 = malloc_12 + 2LL * (uint32)(value_494 * value_47 * (uint32)calloc_10);
        if ((uint32)value_498 == 20) {
            value_49 = value_499;
            if (!(uint32)calloc_10)
                goto LABEL_113;
            if ((uint32)value_490 >= 7) {
                vector_129.m128i_i64[1] += value_489;
                value_48 += value_493;
                vector_129.m128i_i64[0] = 0;
                do {
                    vector_144 = *(Vec256 *)&pointer_21->m128i_i8[4 * vector_129.m128i_i64[0]];
                    vector_145 = v256_pshufb(vector_144, vector_122);
                    vector_146.m256i_i64[0] = v_pshufb(*(Vec128 *)vector_144.m256i_i8, vector_124).m128i_u64[0];
                    vector_146.m256i_i64[1] = vector_146.m256i_i64[0];
                    vector_146.m256i_i64[2] = vector_146.m256i_i64[0];
                    vector_146.m256i_i64[3] = vector_146.m256i_i64[0];
                    *(Vec256 *)&text_3[8 * vector_129.m128i_i64[0] + 32] =
                        v256_pblendd(v256_pshufb(v256_permq(v256_pshufb(vector_144, vector_126), 170), vector_125),
                                     v256_pshufb(v256_permq(vector_145, 238), vector_123), 170);
                    *(Vec256 *)&text_3[8 * vector_129.m128i_i64[0]] =
                        v256_pblendd(v256_pshufb(vector_146, vector_125), v256_pshufb(v256_permq(vector_145, 68), vector_123), 170);
                    vector_129.m128i_i64[0] += 8;
                } while (value_46 != vector_129.m128i_i64[0]);
                value_51 = (int)text_16;
                if (value_492 == value_46)
                    goto LABEL_113;
            } else {
                value_51 = value_497;
            }
            vector_129.m128i_i64[0] = 0;
            do {
                *(uint64 *)(vector_129.m128i_i64[1] + 2 * vector_129.m128i_i64[0]) =
                    v_pshuflw((Vec128) * (uint32 *)(value_48 + vector_129.m128i_i64[0]), 64).m128i_u64[0];
                vector_129.m128i_i64[0] += 4;
                --value_51;
            } while (value_51 >= 0);
            goto LABEL_113;
        }
        if ((uint32)value_498 != 28) {
            value_49 = value_499;
            if (!(uint32)calloc_10)
                goto LABEL_113;
            if ((uint32)value_490 >= 0x1F) {
                vector_129.m128i_i64[1] += value_496;
                value_48 += value_487;
                value_55 = 0;
                value_56 = value_491 + 2LL * value_45;
                value_57 = value_488 + 2LL * value_44;
                vector_129.m128i_i64[0] = value_485;
                do {
                    *(uint128 *)vector_147.m256i_i8 = *(uint128 *)(value_56 + 2 * value_55 - 48);
                    *(uint128 *)&vector_147.m256i_u64[2] = *(uint128 *)vector_147.m256i_i8;
                    *(uint128 *)vector_148.m256i_i8 = *(uint128 *)(value_56 + 2 * value_55 - 16);
                    *(uint128 *)&vector_148.m256i_u64[2] = *(uint128 *)vector_148.m256i_i8;
                    *(uint128 *)vector_149.m256i_i8 = *(uint128 *)vector_147.m256i_i8;
                    *(Vec128 *)&vector_149.m256i_u64[2] = vector_128;
                    vector_150 = v256_pblendd(v256_pshufb(v256_permq(vector_147, 136), vector_125),
                                              v256_pshufb(v256_permq(vector_149, 136), vector_123), 170);
                    *(uint128 *)vector_151.m256i_i8 = *(uint128 *)(value_56 + 2 * value_55 - 32);
                    *(uint128 *)&vector_151.m256i_u64[2] = *(uint128 *)vector_151.m256i_i8;
                    vector_152 = v256_pblendd(v256_pshufb(v256_permq(vector_147, 221), vector_125),
                                              v256_pshufb(v256_permq(vector_149, 221), vector_123), 170);
                    *(uint128 *)vector_147.m256i_i8 = *(uint128 *)(value_56 + 2 * value_55);
                    *(uint128 *)&vector_147.m256i_u64[2] = *(uint128 *)vector_147.m256i_i8;
                    *(Vec256 *)(value_57 + 8 * value_55 - 160) = vector_152;
                    *(Vec256 *)(value_57 + 8 * value_55 - 192) = vector_150;
                    *(uint128 *)vector_152.m256i_i8 = *(uint128 *)vector_151.m256i_i8;
                    *(Vec128 *)&vector_152.m256i_u64[2] = vector_128;
                    vector_153 = v256_permq(vector_152, 136);
                    *(Vec256 *)(value_57 + 8 * value_55 - 96) = v256_pblendd(v256_pshufb(v256_permq(vector_151, 221), vector_125),
                                                                             v256_pshufb(v256_permq(vector_152, 221), vector_123), 170);
                    *(uint128 *)vector_152.m256i_i8 = *(uint128 *)vector_148.m256i_i8;
                    *(Vec128 *)&vector_152.m256i_u64[2] = vector_128;
                    *(Vec256 *)(value_57 + 8 * value_55 - 128) =
                        v256_pblendd(v256_pshufb(v256_permq(vector_151, 136), vector_125), v256_pshufb(vector_153, vector_123), 170);
                    vector_154 = v256_pshufb(v256_permq(vector_152, 136), vector_123);
                    *(Vec256 *)(value_57 + 8 * value_55 - 32) = v256_pblendd(v256_pshufb(v256_permq(vector_148, 221), vector_125),
                                                                             v256_pshufb(v256_permq(vector_152, 221), vector_123), 170);
                    *(uint128 *)vector_152.m256i_i8 = *(uint128 *)vector_147.m256i_i8;
                    *(Vec128 *)&vector_152.m256i_u64[2] = vector_128;
                    *(Vec256 *)(value_57 + 8 * value_55 - 64) =
                        v256_pblendd(v256_pshufb(v256_permq(vector_148, 136), vector_125), vector_154, 170);
                    *(Vec256 *)(value_57 + 8 * value_55 + 32) = v256_pblendd(v256_pshufb(v256_permq(vector_147, 221), vector_125),
                                                                             v256_pshufb(v256_permq(vector_152, 221), vector_123), 170);
                    *(Vec256 *)(value_57 + 8 * value_55) = v256_pblendd(v256_pshufb(v256_permq(vector_147, 136), vector_125),
                                                                        v256_pshufb(v256_permq(vector_152, 136), vector_123), 170);
                    value_55 += 32;
                } while (vector_129.m128i_i64[0] != value_55);
                value_52 = value_478;
                if (value_492 == vector_129.m128i_i64[0])
                    goto LABEL_113;
            } else {
                value_52 = value_497;
            }
            vector_129.m128i_i64[0] = 0;
            do {
                *(uint64 *)(vector_129.m128i_i64[1] + 4 * vector_129.m128i_i64[0]) =
                    v_pshuflw(v_pinsrw(vector_127, (Vec128) * (uint16 *)(value_48 + vector_129.m128i_i64[0]), 0), 64).m128i_u64[0];
                vector_129.m128i_i64[0] += 2;
                --value_52;
            } while (value_52 >= 0);
            goto LABEL_113;
        }
        value_49 = value_499;
        if ((uint32)calloc_10) {
            if ((uint32)value_490 < 7) {
                value_50 = value_497;
                goto LABEL_128;
            }
            vector_129.m128i_i64[1] += value_489;
            value_48 += value_484;
            value_53 = 0;
            do {
                vector_130 = pointer_21[1];
                vector_131 = *pointer_21;
                vector_132 = pointer_21[2];
                pointer_21 += 3;
                vector_129.m128i_i64[0] = vector_130.m128i_u32[0];
                value_54 = vector_131.m128i_u16[5];
                vector_133 = v_pinsrw(v_pshufd(vector_131, 255), vector_129, 2);
                vector_129.m128i_i64[0] = vector_130.m128i_u16[1];
                vector_134 = v_pinsrw(v_pblendw(vector_133, vector_128, 8), vector_129, 4);
                vector_129.m128i_i64[0] = vector_130.m128i_u16[2];
                vector_135 = v_pinsrw(vector_134, vector_129, 5);
                vector_129.m128i_i64[0] = vector_130.m128i_u16[3];
                vector_136 = v_pinsrw(vector_135, vector_129, 6);
                vector_129.m128i_i64[0] = vector_132.m128i_u16[5];
                vector_137 = v_pinsrw(v_pblendw(v_pshufd(vector_132, 89), vector_128, 8), vector_129, 4);
                vector_129.m128i_i64[0] = vector_132.m128i_u16[6];
                vector_138 = v_pinsrw(vector_137, vector_129, 5);
                vector_129.m128i_i64[0] = vector_132.m128i_u16[7];
                vector_139 = v_pinsrw(vector_138, vector_129, 6);
                vector_129.m128i_i64[0] = vector_130.m128i_u16[7];
                vector_140 = v_pinsrw(v_pblendw(v_pshufd(vector_130, 238), vector_128, 8), vector_129, 4);
                vector_129.m128i_i64[0] = vector_132.m128i_u32[0];
                vector_141 = v_pinsrw(vector_140, vector_129, 5);
                vector_129.m128i_i64[0] = vector_132.m128i_u16[1];
                vector_142 = v_pinsrw(vector_141, vector_129, 6);
                vector_129.m128i_i64[0] = vector_131.m128i_u16[3];
                vector_143 = v_pinsrw(v_pblendw(vector_131, vector_128, 8), vector_129, 4);
                vector_129.m128i_i64[0] = vector_131.m128i_u16[4];
                *(Vec128 *)&text_3[8 * value_53 + 32] = v_pblendw(vector_142, vector_128, 128);
                *(Vec128 *)&text_3[8 * value_53 + 48] = v_pblendw(vector_139, vector_128, 128);
                *(Vec128 *)&text_3[8 * value_53 + 16] = v_pblendw(vector_136, vector_128, 128);
                *(Vec128 *)&text_3[8 * value_53] =
                    v_pblendw(v_pinsrw(v_pinsrw(vector_143, vector_129, 5), *(Vec128 *)(&value_1 - 4), 6), vector_128, 128);
                value_53 += 8;
            } while (value_46 != value_53);
            value_50 = (int)text_16;
            if (value_492 != value_46) {
                do {
                LABEL_128:
                    *(uint32 *)vector_129.m128i_i64[1] = *(uint32 *)value_48;
                    vector_129.m128i_i16[0] = AT(uint16, value_48, 4);
                    value_48 += 6LL;
                    *(uint16 *)(vector_129.m128i_i64[1] + 4) = vector_129.m128i_i16[0];
                    *(uint16 *)(vector_129.m128i_i64[1] + 6) = -1;
                    vector_129.m128i_i64[1] += 8;
                    --value_50;
                } while (value_50 >= 0);
            }
        }
    LABEL_113:
        value_45 += value_495;
        ++value_47;
        value_44 += value_49;
        if (value_47 != value_39)
            continue;
        break;
    }
    malloc_6 = value_500;
LABEL_565:
    free();
    malloc_2 = malloc_6;
    pointer_9[3] = 4;
LABEL_35:
    *pointer_102 = *pointer_9;
    *pointer_101 = pointer_9[1];
    if (pointer_104)
        *pointer_104 = pointer_9[2];
LABEL_37:
    free();
    free();
    free();
    return malloc_2;
}

// Swaps picture rows to flip it upside down.
int64 stbi__vertical_flip(int64 arg_1, int arg_2, int arg_3) {
    int64 result, value_2, value_3, value_4, value_5, value_6, value_7;
    uint64 value_1;

    result = (uint32)(arg_3 >> 1);
    if ((int)result > 0) {
        value_5 = (uint32)result;
        value_7 = 0;
        value_6 = 4LL * arg_2;
        do {
            if (arg_2) {
                value_1 = 4LL * arg_2;
                value_2 = arg_1 + value_7 * value_6;
                value_3 = arg_1 + value_6 * (arg_3 + ~(uint32)value_7);
                do {
                    value_4 = 2048;
                    if (value_1 < 0x800)
                        value_4 = value_1;
                    memcpy_import();
                    memcpy_import();
                    memcpy_import();
                    value_2 += value_4;
                    value_3 += value_4;
                    value_1 -= value_4;
                } while (value_1);
            }
            result = ++value_7;
        } while (value_7 != value_5);
    }
    return result;
}

// Returns the position of the highest set bit.
int64 stbi__high_bit(uint32 arg_1) {
    int value_1, value_3, value_5, value_6, value_8;
    uint32 value_2, value_4, value_7, value_9;

    if (!arg_1)
        return 0xFFFFFFFFLL;
    value_1 = 0;
    value_2 = HIGH16(arg_1);
    if (arg_1 < (uint32)0x10000LL)
        value_2 = arg_1;
    LOW8(value_1) = arg_1 >= (uint32)0x10000LL;
    value_3 = 16 * value_1;
    value_4 = value_2 >> 8;
    value_5 = value_3 + 8;
    if (value_2 < 0x100) {
        value_4 = value_2;
        value_5 = value_3;
    }
    value_6 = value_5 + 4;
    value_7 = value_4 >> 4;
    if (value_4 < 0x10) {
        value_7 = value_4;
        value_6 = value_5;
    }
    value_8 = value_6 + 2;
    value_9 = value_7 >> 2;
    if (value_7 < 4) {
        value_9 = value_7;
        value_8 = value_6;
    }
    return value_8 - ((uint32)(value_9 < 2) - 1);
}

// Counts the set bits of a value.
int64 stbi__bitcount(uint32 arg_1) {
    uint32 value_1;

    value_1 = (((arg_1 & 0x55555555) + ((arg_1 >> 1) & 0x55555555)) & 0x33333333) +
              ((((arg_1 & 0x55555555) + ((arg_1 >> 1) & 0x55555555)) >> 2) & 0x33333333);
    return (uint8)(((value_1 + (value_1 >> 4)) & 0xF) + ((uint16)((value_1 + (value_1 >> 4)) & 0xF0F) >> 8) +
                   ((((value_1 + (value_1 >> 4)) & 0xF0F0F0F) + (((value_1 + (value_1 >> 4)) & 0xF0F0F0F) >> 8)) >> 16));
}

// Performs the inverse cosine transform of a JPEG block with vector instructions.
int64 stbi__idct_simd(uint64 *pointer_1, int arg_1, Vec128 *pointer_2) {
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_12,
        vector_13, vector_14;
    Vec128 vector_15, vector_16, vector_17, vector_18, vector_19, vector_20, vector_21, vector_22, vector_23, vector_24, vector_25,
        vector_26, vector_27, vector_28;
    Vec128 vector_29, vector_30, vector_31, vector_32, vector_33, vector_34, vector_35, vector_36, vector_37, vector_38, vector_39,
        vector_40, vector_41, vector_42;
    Vec128 vector_43, vector_44, vector_45, vector_46, vector_47, vector_48, vector_49, vector_50, vector_51, vector_52, vector_53,
        vector_54, vector_55, vector_56;
    Vec128 vector_57, vector_58, vector_59, vector_60, vector_61, vector_62, vector_63, vector_64, vector_65, vector_66, vector_67,
        vector_68, vector_69, vector_70;
    Vec128 vector_71, vector_72, vector_73, vector_74, vector_75, vector_76, vector_77, vector_78, vector_79, vector_80, vector_81,
        vector_82, vector_83, vector_84;
    Vec128 vector_85, vector_86, vector_87, vector_88, vector_89, vector_90, vector_91, vector_92, vector_93, vector_94, vector_95,
        vector_96, vector_97, vector_98;
    Vec128 vector_99, vector_100, vector_101, vector_102, vector_103, vector_104, vector_105, vector_106, vector_107, vector_108,
        vector_109, vector_110, vector_111, vector_112;
    Vec128 vector_113, vector_114, vector_115, vector_116, vector_117, vector_118, vector_119, vector_120, vector_121, vector_122,
        vector_123, vector_124, vector_125, vector_126;
    Vec128 vector_127, vector_128, vector_129, vector_130, vector_131, vector_132, vector_133, vector_134, vector_135, vector_136,
        vector_137, vector_138, vector_139, vector_140;
    Vec128 vector_141, vector_142, vector_143, vector_144, vector_145, vector_146, vector_147, vector_148, vector_149, vector_150,
        vector_151, vector_152, vector_153, vector_154;
    Vec128 vector_155, vector_156, vector_157, vector_158, vector_159, vector_160, vector_161, vector_162, vector_163, vector_164,
        vector_165, vector_166, vector_167, vector_168;
    Vec128 vector_169, vector_170, vector_171, vector_172, vector_173, vector_174, vector_175, vector_176, vector_177, vector_178,
        vector_179, vector_180, vector_181, vector_182;
    Vec128 vector_183, vector_184, vector_185, vector_186, vector_187, vector_188, vector_189, vector_190, vector_191, vector_192,
        vector_193, vector_194, vector_195, vector_196;
    Vec128 vector_197;
    int64 result;
    char *text_1;
    char *text_2;
    char *text_3;
    char *text_4;
    char *text_5;

    vector_1 = pointer_2[2];
    vector_2 = pointer_2[6];
    vector_3 = pointer_2[4];
    vector_4 = pointer_2[3];
    vector_5 = pointer_2[7];
    vector_6 = pointer_2[1];
    vector_7 = pointer_2[5];
    vector_8.m128i_i32[0] = stb_image_int_16c67c;
    vector_8.m128i_i32[1] = stb_image_int_16c67c;
    vector_8.m128i_i32[2] = stb_image_int_16c67c;
    vector_8.m128i_i32[3] = stb_image_int_16c67c;
    result = arg_1;
    vector_9 = v_punpcklwd(vector_1, vector_2);
    vector_10 = v_punpckhwd(vector_1, vector_2);
    vector_2.m128i_i32[0] = stb_image_int_16c840;
    vector_2.m128i_i32[1] = stb_image_int_16c840;
    vector_2.m128i_i32[2] = stb_image_int_16c840;
    vector_2.m128i_i32[3] = stb_image_int_16c840;
    vector_11 = v_paddw(vector_3, *pointer_2);
    vector_12 = v_psubw(*pointer_2, vector_3);
    vector_13 = v_punpcklwd(vector_5, vector_4);
    vector_197 = vector_8;
    vector_184 = vector_9;
    vector_186 = vector_10;
    vector_188 = vector_12;
    vector_14 = v_punpckhwd(vector_5, vector_4);
    vector_15 = v_punpcklwd(vector_7, vector_6);
    vector_16 = v_paddw(vector_7, vector_4);
    vector_17 = v_pmaddwd(vector_13, vector_2);
    vector_18 = vector_2;
    vector_196 = vector_2;
    vector_19 = v_punpckhwd(vector_7, vector_6);
    vector_7.m128i_i32[0] = stb_image_int_16c7a4;
    vector_7.m128i_i32[1] = stb_image_int_16c7a4;
    vector_7.m128i_i32[2] = stb_image_int_16c7a4;
    vector_7.m128i_i32[3] = stb_image_int_16c7a4;
    vector_20 = v_paddw(vector_5, vector_6);
    vector_21 = v_punpcklwd(vector_20, vector_16);
    vector_22 = v_punpckhwd(vector_20, vector_16);
    vector_23 = v_pmaddwd(vector_21, vector_7);
    vector_190 = vector_7;
    vector_24 = v_pmaddwd(vector_22, vector_7);
    vector_25 = v_paddd(vector_23, vector_17);
    vector_17.m128i_i32[0] = stb_image_int_16c560;
    vector_17.m128i_i32[1] = stb_image_int_16c560;
    vector_17.m128i_i32[2] = stb_image_int_16c560;
    vector_17.m128i_i32[3] = stb_image_int_16c560;
    vector_180 = v_paddd(v_pmaddwd(vector_15, vector_8), vector_23);
    vector_26 = v_paddd(vector_24, v_pmaddwd(vector_8, vector_19));
    vector_27 = v_pmaddwd(vector_18, vector_14);
    vector_18.m128i_i32[0] = stb_image_int_16c678;
    vector_18.m128i_i32[1] = stb_image_int_16c678;
    vector_18.m128i_i32[2] = stb_image_int_16c678;
    vector_18.m128i_i32[3] = stb_image_int_16c678;
    vector_28 = v_paddd(vector_24, vector_27);
    vector_24.m128i_i32[0] = stb_image_int_16c940;
    vector_24.m128i_i32[1] = stb_image_int_16c940;
    vector_24.m128i_i32[2] = stb_image_int_16c940;
    vector_24.m128i_i32[3] = stb_image_int_16c940;
    vector_194 = vector_17;
    vector_29 = v_pmaddwd(vector_18, vector_13);
    vector_30 = v_pmaddwd(vector_15, vector_17);
    vector_31 = v_pmaddwd(vector_21, vector_24);
    vector_32 = v_pmaddwd(vector_22, vector_24);
    vector_195 = vector_24;
    vector_33 = v_paddd(vector_31, vector_29);
    vector_34 = v_paddd(vector_31, vector_30);
    vector_31.m128i_i32[0] = stb_image_int_16c7e4;
    vector_31.m128i_i32[1] = stb_image_int_16c7e4;
    vector_31.m128i_i32[2] = stb_image_int_16c7e4;
    vector_31.m128i_i32[3] = stb_image_int_16c7e4;
    vector_35 = v_paddd(vector_32, v_pmaddwd(vector_18, vector_14));
    vector_182 = vector_33;
    vector_36 = v_paddd(vector_32, v_pmaddwd(vector_19, vector_17));
    vector_37 = v_psrad(v_punpcklwd((Vec128)0, vector_11), 4);
    vector_38 = v_pmaddwd(vector_31, vector_184);
    vector_193 = v_psubd(vector_37, vector_38);
    vector_32.m128i_i32[0] = stb_image_int_16c5cc;
    vector_32.m128i_i32[1] = stb_image_int_16c5cc;
    vector_32.m128i_i32[2] = stb_image_int_16c5cc;
    vector_32.m128i_i32[3] = stb_image_int_16c5cc;
    vector_39 = v_paddd(vector_38, v_paddd(vector_37, vector_32));
    vector_40 = v_psrad(v_punpckhwd((Vec128)0, vector_11), 4);
    vector_41 = v_pmaddwd(vector_31, vector_186);
    vector_42 = v_psubd(vector_40, vector_41);
    vector_43 = v_paddd(v_paddd(vector_40, vector_32), vector_41);
    vector_44 = v_paddd(vector_34, vector_39);
    vector_45 = v_psubd(vector_39, vector_34);
    vector_192 = vector_42;
    vector_46 = v_paddd(vector_36, vector_43);
    vector_47 = v_psubd(vector_43, vector_36);
    vector_48 = v_psrad(vector_44, 10);
    vector_44.m128i_i32[0] = stb_image_int_16c720;
    vector_44.m128i_i32[1] = stb_image_int_16c720;
    vector_44.m128i_i32[2] = stb_image_int_16c720;
    vector_44.m128i_i32[3] = stb_image_int_16c720;
    vector_49 = v_packssdw(vector_48, v_psrad(vector_46, 10));
    vector_50 = v_packssdw(v_psrad(vector_45, 10), v_psrad(vector_47, 10));
    vector_51 = v_pmaddwd(vector_44, vector_184);
    vector_52 = v_psrad(v_punpcklwd((Vec128)0, vector_188), 4);
    vector_53 = v_psubd(vector_52, vector_51);
    vector_54 = v_paddd(vector_51, v_paddd(vector_52, vector_32));
    vector_55 = v_pmaddwd(vector_44, vector_186);
    vector_56 = v_paddd(vector_53, vector_32);
    vector_57 = v_psrad(v_punpckhwd((Vec128)0, vector_188), 4);
    vector_58 = v_psubd(vector_57, vector_55);
    vector_59 = v_paddd(vector_55, v_paddd(vector_57, vector_32));
    vector_60 = v_paddd(vector_25, vector_54);
    vector_61 = v_psubd(vector_54, vector_25);
    vector_62 = v_paddd(vector_58, vector_32);
    vector_63 = v_paddd(vector_28, vector_59);
    vector_64 = v_psubd(vector_59, vector_28);
    vector_65 = v_paddd(vector_26, vector_62);
    vector_66 = v_packssdw(v_psrad(vector_60, 10), v_psrad(vector_63, 10));
    vector_67 = v_packssdw(v_psrad(vector_61, 10), v_psrad(vector_64, 10));
    vector_68 = v_paddd(vector_180, vector_56);
    vector_69 = v_packssdw(v_psrad(v_psubd(vector_56, vector_180), 10), v_psrad(v_psubd(vector_62, vector_26), 10));
    vector_70 = v_paddd(vector_32, vector_193);
    vector_71 = v_paddd(vector_32, vector_192);
    vector_72 = v_packssdw(v_psrad(vector_68, 10), v_psrad(vector_65, 10));
    vector_73 = v_paddd(vector_35, vector_71);
    vector_74 = v_punpcklwd(vector_66, vector_69);
    vector_75 = v_punpckhwd(vector_66, vector_69);
    vector_76 = v_punpcklwd(vector_72, vector_67);
    vector_77 = v_punpckhwd(vector_72, vector_67);
    vector_78 = v_packssdw(v_psrad(v_psubd(vector_70, vector_182), 10), v_psrad(v_psubd(vector_71, vector_35), 10));
    vector_79 = v_packssdw(v_psrad(v_paddd(vector_182, vector_70), 10), v_psrad(vector_73, 10));
    vector_80 = v_punpcklwd(vector_49, vector_78);
    vector_81 = v_punpckhwd(vector_49, vector_78);
    vector_82 = v_punpckhwd(vector_79, vector_50);
    vector_83 = v_punpcklwd(vector_79, vector_50);
    vector_84 = v_punpcklwd(vector_80, vector_76);
    vector_85 = v_punpckhwd(vector_80, vector_76);
    vector_86 = v_punpcklwd(vector_74, vector_83);
    vector_87 = v_punpckhwd(vector_74, vector_83);
    vector_88 = v_punpcklwd(vector_81, vector_77);
    vector_89 = v_punpcklwd(vector_75, vector_82);
    vector_90 = v_punpckhwd(vector_81, vector_77);
    vector_91 = v_punpckhwd(vector_75, vector_82);
    vector_92 = v_punpcklwd(vector_84, vector_86);
    vector_93 = v_punpckhwd(vector_84, vector_86);
    vector_94 = v_punpcklwd(vector_85, vector_87);
    vector_95 = v_punpckhwd(vector_85, vector_87);
    vector_96 = v_punpcklwd(vector_90, vector_91);
    vector_97 = v_punpckhwd(vector_90, vector_91);
    vector_98 = v_punpcklwd(vector_88, vector_89);
    vector_99 = v_punpckhwd(vector_88, vector_89);
    vector_100 = v_punpcklwd(vector_94, vector_96);
    vector_101 = v_punpckhwd(vector_94, vector_96);
    vector_102 = v_pmaddwd(vector_31, vector_101);
    vector_187 = v_pmaddwd(vector_44, vector_100);
    vector_103 = v_pmaddwd(vector_44, vector_101);
    vector_104 = v_paddw(vector_92, vector_98);
    vector_105 = v_psubw(vector_92, vector_98);
    vector_106 = v_punpckhwd(vector_97, vector_95);
    vector_107 = v_pmaddwd(vector_31, vector_100);
    vector_108 = v_punpckhwd(vector_99, vector_93);
    vector_109 = v_psrad(v_punpckhwd((Vec128)0, vector_105), 4);
    vector_189 = vector_103;
    vector_181 = v_punpcklwd((Vec128)0, vector_104);
    vector_183 = v_punpckhwd((Vec128)0, vector_104);
    vector_110 = v_punpcklwd((Vec128)0, vector_105);
    vector_111 = v_punpcklwd(vector_97, vector_95);
    vector_112 = v_paddw(vector_99, vector_95);
    vector_185 = vector_110;
    vector_113 = v_pmaddwd(vector_111, vector_18);
    vector_114 = v_pmaddwd(vector_106, vector_18);
    vector_115 = v_pmaddwd(vector_111, vector_196);
    vector_116 = v_pmaddwd(vector_106, vector_196);
    vector_117 = v_punpcklwd(vector_99, vector_93);
    vector_118 = v_paddw(vector_97, vector_93);
    vector_119 = v_pmaddwd(vector_108, vector_197);
    vector_120 = v_pmaddwd(vector_108, vector_194);
    vector_121 = v_punpcklwd(vector_118, vector_112);
    vector_122 = v_punpckhwd(vector_118, vector_112);
    vector_123 = v_pmaddwd(vector_121, vector_195);
    vector_124 = v_pmaddwd(vector_122, vector_195);
    vector_125 = v_pmaddwd(vector_121, vector_190);
    vector_126 = v_pmaddwd(vector_122, vector_190);
    vector_127 = v_paddd(vector_125, v_pmaddwd(vector_117, vector_197));
    vector_128 = v_paddd(vector_125, vector_115);
    vector_129 = v_paddd(vector_126, vector_119);
    vector_130 = v_paddd(vector_126, vector_116);
    vector_131 = v_paddd(vector_123, v_pmaddwd(vector_117, vector_194));
    vector_132 = v_paddd(vector_124, vector_120);
    vector_133 = v_paddd(vector_123, vector_113);
    vector_113.m128i_i32[0] = stb_image_int_16c564;
    vector_113.m128i_i32[1] = stb_image_int_16c564;
    vector_113.m128i_i32[2] = stb_image_int_16c564;
    vector_113.m128i_i32[3] = stb_image_int_16c564;
    vector_191 = vector_133;
    vector_134 = v_paddd(vector_124, vector_114);
    vector_135 = v_psrad(vector_181, 4);
    vector_136 = v_psubd(vector_135, vector_107);
    vector_137 = v_paddd(vector_107, v_paddd(vector_135, vector_113));
    vector_138 = v_paddd(vector_113, vector_136);
    vector_139 = v_psrad(vector_183, 4);
    vector_140 = v_psubd(vector_139, vector_102);
    vector_141 = v_paddd(vector_102, v_paddd(vector_139, vector_113));
    vector_142 = v_paddd(vector_137, vector_131);
    vector_143 = v_psubd(vector_137, vector_131);
    vector_144 = v_paddd(vector_141, vector_132);
    vector_145 = v_psubd(vector_141, vector_132);
    vector_146 = v_packssdw(v_psrad(vector_142, 17), v_psrad(vector_144, 17));
    vector_147 = v_packssdw(v_psrad(vector_143, 17), v_psrad(vector_145, 17));
    vector_148 = v_psrad(vector_185, 4);
    vector_149 = v_psubd(vector_148, vector_187);
    vector_150 = v_paddd(v_paddd(vector_148, vector_113), vector_187);
    vector_151 = v_paddd(vector_150, vector_128);
    vector_152 = v_psrad(v_psubd(vector_150, vector_128), 17);
    vector_153 = v_psubd(vector_109, vector_189);
    vector_154 = v_paddd(v_paddd(vector_109, vector_113), vector_189);
    vector_155 = v_paddd(vector_154, vector_130);
    vector_156 = v_psubd(vector_154, vector_130);
    vector_157 = v_packuswb(vector_146, v_packssdw(v_psrad(vector_151, 17), v_psrad(vector_155, 17)));
    vector_158 = v_packuswb(v_packssdw(vector_152, v_psrad(vector_156, 17)), vector_147);
    vector_159 = v_paddd(vector_113, vector_149);
    vector_160 = v_paddd(vector_153, vector_113);
    vector_161 = v_paddd(vector_127, vector_159);
    vector_162 = v_psubd(vector_159, vector_127);
    vector_163 = v_paddd(vector_129, vector_160);
    vector_164 = v_packssdw(v_psrad(vector_162, 17), v_psrad(v_psubd(vector_160, vector_129), 17));
    vector_165 = v_paddd(vector_140, vector_113);
    vector_166 =
        v_packuswb(v_packssdw(v_psrad(v_psubd(vector_138, vector_191), 17), v_psrad(v_psubd(vector_165, vector_134), 17)), vector_164);
    vector_167 = v_packuswb(v_packssdw(v_psrad(vector_161, 17), v_psrad(vector_163, 17)),
                            v_packssdw(v_psrad(v_paddd(vector_191, vector_138), 17), v_psrad(v_paddd(vector_134, vector_165), 17)));
    vector_168 = v_punpcklbw(vector_157, vector_166);
    vector_169 = v_punpckhbw(vector_157, vector_166);
    vector_170 = v_punpcklbw(vector_167, vector_158);
    vector_171 = v_punpckhbw(vector_167, vector_158);
    vector_172 = v_punpcklbw(vector_168, vector_170);
    vector_173 = v_punpckhbw(vector_168, vector_170);
    vector_174 = v_punpcklbw(vector_169, vector_171);
    vector_175 = v_punpckhbw(vector_169, vector_171);
    vector_176 = v_punpcklbw(vector_172, vector_174);
    vector_177 = v_punpckhbw(vector_172, vector_174);
    *pointer_1 = vector_176.m128i_i64[0];
    *(uint64 *)((char *)pointer_1 + arg_1) = vector_176.m128i_i64[1];
    text_1 = (char *)pointer_1 + arg_1;
    vector_178 = v_punpcklbw(vector_173, vector_175);
    vector_179 = v_punpckhbw(vector_173, vector_175);
    *(uint64 *)&text_1[arg_1] = vector_177.m128i_i64[0];
    text_2 = &text_1[arg_1];
    *(uint64 *)&text_2[arg_1] = vector_177.m128i_i64[1];
    text_3 = &text_2[arg_1];
    *(uint64 *)&text_3[arg_1] = vector_178.m128i_i64[0];
    text_4 = &text_3[arg_1];
    *(uint64 *)&text_4[arg_1] = vector_178.m128i_i64[1];
    text_5 = &text_4[arg_1];
    *(uint64 *)&text_5[arg_1] = vector_179.m128i_i64[0];
    *(uint64 *)&text_5[arg_1 + arg_1] = vector_179.m128i_i64[1];
    return result;
}

// Converts a row of YCbCr samples to RGBA.
void stbi__YCbCr_to_RGB_simd(Vec128 *pointer_1, int64 arg_1, int64 arg_2, int64 arg_3, int arg_4, int arg_5) {
    int64 value_1, value_2, value_3, value_4;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_12,
        vector_13, vector_14;
    Vec128 vector_15;
    int128 wide_1, wide_2;
    int value_5, value_6, value_7, value_8, value_10, value_11, value_12, value_13;
    int value_9;
    int8 *pointer_2;

    LOW32(value_1) = 0;
    if (arg_5 == 4 && arg_4 >= 8) {
        vector_1 = v_pbroadcastb((Vec128)(uint8)stb_image_byte_1bce22);
        vector_2 = v_pbroadcastw((Vec128)(uint16)stb_image_short_1bce24);
        vector_3 = v_pbroadcastw((Vec128)(uint16)stb_image_short_1bce26);
        vector_4 = v_pbroadcastw((Vec128)(uint16)stb_image_short_1bce28);
        vector_5 = v_pbroadcastw((Vec128)(uint16)stb_image_short_1bce2a);
        vector_6 = v_pbroadcastw((Vec128)(uint16)stb_image_short_1bce2c);
        value_1 = 0;
        do {
            wide_1 = AT(uint64, arg_2, value_1);
            wide_2 = AT(uint64, arg_3, value_1);
            vector_7 = (Vec128)AT(uint64, arg_1, value_1);
            value_2 = value_1;
            value_1 += 8;
            vector_8 = v_punpcklbw((Vec128)0LL, (Vec128)(wide_1 ^ *(uint128 *)&vector_1));
            vector_9 = v_punpcklbw((Vec128)0LL, (Vec128)(wide_2 ^ *(uint128 *)&vector_1));
            vector_10 = v_psrlw(v_punpcklbw(vector_1, vector_7), 4);
            vector_11 = v_paddw(v_pmulhw(vector_8, vector_3), vector_10);
            vector_12 = v_packuswb(v_psraw(v_paddw(v_pmulhw(vector_9, vector_2), vector_10), 4),
                                   v_psraw(v_paddw(v_pmulhw(vector_8, vector_4), vector_10), 4));
            vector_13 = v_packuswb(v_psraw(v_paddw(vector_11, v_pmulhw(vector_9, vector_5)), 4), vector_6);
            vector_14 = v_punpcklbw(vector_12, vector_13);
            vector_15 = v_punpckhbw(vector_12, vector_13);
            *pointer_1 = v_punpcklwd(vector_14, vector_15);
            pointer_1[1] = v_punpckhwd(vector_14, vector_15);
            pointer_1 += 2;
        } while (value_2 + 15 < (uint64)(uint32)arg_4);
    }
    if ((int)value_1 < arg_4) {
        value_3 = arg_5;
        value_4 = (uint32)value_1;
        pointer_2 = &pointer_1->m128i_i8[3];
        do {
            value_5 = AT(uint8, arg_3, value_4) - 128;
            value_6 = AT(uint8, arg_2, value_4) - 128;
            value_7 = AT(uint8, arg_1, value_4) << 20;
            value_8 = 1470208 * value_5 + value_7 + 0x80000;
            value_9 = -748800 * value_5 + value_7 + 0x80000 + ((-360960 * value_6) & 0xFFFF0000);
            value_10 = 1858048 * value_6 + value_7 + 0x80000;
            value_11 = (value_8 >> 20) & ~(value_8 >> 31);
            if (value_11 >= 255)
                LOW8(value_11) = -1;
            value_12 = (value_9 >> 20) & ~(value_9 >> 31);
            *(pointer_2 - 3) = value_11;
            if (value_12 >= 255)
                LOW8(value_12) = -1;
            value_13 = (value_10 >> 20) & ~(value_10 >> 31);
            *(pointer_2 - 2) = value_12;
            if (value_13 >= 255)
                LOW8(value_13) = -1;
            ++value_4;
            *(pointer_2 - 1) = value_13;
            *pointer_2 = -1;
            pointer_2 += value_3;
        } while (arg_4 != value_4);
    }
}

// Returns the input row unchanged for unscaled chroma.
int64 resample_row_1(int64 arg_1, int64 arg_2) {
    return arg_2;
}

// Decodes one baseline JPEG coefficient block.
int64 stbi__jpeg_decode_block(int64 calloc_2, uint128 *pointer_1, int64 arg_1, int64 arg_2, int64 arg_3, int arg_4) {
    uint32 value_1, value_7, value_10, value_24, value_31, value_43, value_45, value_47;
    int64 value_2, value_17, value_20, value_21, value_22, value_32, value_37, value_40, value_41, value_46, value_48, value_49, value_55,
        value_56;
    int value_3, value_4, value_6, value_8, value_9, value_11, value_12, value_13, value_14, value_15, value_16, value_18, value_23,
        value_27;
    int value_28, value_34, value_35, value_36, value_38, value_39, value_44, value_50, value_51, value_52, value_53, value_54, value_57;
    bool value_5;
    int64 value_19;
    int value_25;
    uint16 value_26;
    int16 value_29, value_30, value_33;
    char value_42;
    char *text_1;
    uint16 *pointer_2;
    uint8 **pointer_3;
    uint8 **pointer_4;
    uint16 *a5a;

    if (AT(int, calloc_2, 18468) <= 15) {
        stbi__grow_buffer_unsafe((int64 *)calloc_2);
        if (AT(int, calloc_2, 18468) <= 15)
            stbi__grow_buffer_unsafe((int64 *)calloc_2);
    }
    value_1 = AT(uint32, calloc_2, 18464);
    value_2 = *(uint8 *)(arg_1 + (value_1 >> 23));
    if (value_2 == 255) {
        value_21 = 0;
        do
            value_22 = value_21++;
        while (HIGH16(value_1) >= *(uint32 *)(arg_1 + 4 * value_22 + 1580));
        value_23 = AT(uint32, calloc_2, 18468);
        if ((uint32)value_21 != 8) {
            text_1 = (char *)&pointer_1bd4d0 + 4293961043LL;
            if (value_23 < (int)value_21 + 9)
                goto LABEL_26;
            value_24 = *(uint32 *)(arg_1 + 4 * value_21 + 1648) +
                       (*((uint32 *)&pointer_1bd4d0 + value_21 + 1073490673) & (value_1 >> (23 - value_21)));
            if (value_24 > 0xFF)
                goto LABEL_26;
            AT(uint32, calloc_2, 18468) = value_23 - value_21 - 9;
            value_2 = value_24;
            AT(uint32, calloc_2, 18464) = value_1 << (value_21 + 9);
            goto LABEL_7;
        }
    LABEL_23:
        AT(uint32, calloc_2, 18468) = value_23 - 16;
    LABEL_24:
        value_20 = 4293961043LL;
        goto LABEL_25;
    }
    value_3 = *(uint8 *)(arg_1 + value_2 + 1280);
    value_4 = AT(uint32, calloc_2, 18468);
    value_5 = value_4 < value_3;
    value_6 = value_4 - value_3;
    if (value_5)
        goto LABEL_24;
    AT(uint32, calloc_2, 18464) = value_1 << value_3;
    AT(uint32, calloc_2, 18468) = value_6;
LABEL_7:
    value_7 = *(uint8 *)(arg_1 + value_2 + 1024);
    text_1 = (char *)&pointer_1bd4d0 + 4293961043LL;
    if (value_7 > 0xF) {
    LABEL_26:
        *(&pointer_1bd4d0 + 536745409) = text_1;
        return 0;
    }
    value_57 = arg_4;
    value_8 = 0;
    pointer_1[6] = 0u;
    pointer_1[7] = 0u;
    pointer_1[4] = 0u;
    pointer_1[5] = 0u;
    pointer_1[2] = 0u;
    pointer_1[3] = 0u;
    *pointer_1 = 0u;
    pointer_1[1] = 0u;
    if (value_7) {
        value_9 = AT(uint32, calloc_2, 18468);
        if (value_9 < (int)value_7) {
            stbi__grow_buffer_unsafe((int64 *)calloc_2);
            value_9 = AT(uint32, calloc_2, 18468);
        }
        value_5 = value_9 < (int)value_7;
        value_10 = value_9 - value_7;
        if (!value_5) {
            value_11 = AT(uint32, calloc_2, 18464);
            value_12 = 0;
            value_13 = __ROL4__(value_11, value_7);
            value_14 = *((uint32 *)&pointer_1bd4d0 + value_7 + 1073490664);
            value_15 = value_13 & ~value_14;
            value_16 = value_14 & value_13;
            AT(uint32, calloc_2, 18464) = value_15;
            AT(uint32, calloc_2, 18468) = value_10;
            if (value_11 >= 0)
                value_12 = *((uint32 *)&pointer_1bd4d0 + value_7 + 1073490684);
            value_8 = value_16 + value_12;
        }
    }
    value_17 = 96LL * value_57;
    value_18 = *(uint32 *)(calloc_2 + value_17 + 18104);
    if ((value_8 ^ value_18) >= 0) {
        value_19 = (value_8 ^ 0x7FFFFFFF) < value_18;
        if ((value_8 & value_18) < 0)
            LOW8(value_19) = (int)(0x80000000 - value_8) > value_18;
        if (value_19) {
            value_20 = 4293961439LL;
        LABEL_25:
            text_1 = (char *)&pointer_1bd4d0 + value_20;
            goto LABEL_26;
        }
    }
    value_25 = value_8 + value_18;
    pointer_2 = a5a;
    *(uint32 *)(calloc_2 + value_17 + 18104) = value_25;
    value_26 = *a5a;
    if (*a5a) {
        if (value_25 < 0) {
            if (value_25 < -(uint16)(0x8000u / value_26))
                goto LABEL_33;
        } else if (value_25 > 0x7FFFu / value_26) {
        LABEL_33:
            value_20 = 4293960061LL;
            goto LABEL_25;
        }
    }
    value_27 = 1;
    value_56 = arg_3;
    pointer_3 = &pointer_1bd4d0 + 536745332;
    *(uint16 *)pointer_1 = value_25 * value_26;
    pointer_4 = &pointer_1bd4d0 + 536745182;
    value_28 = AT(uint32, calloc_2, 18468);
    while (1) {
        if (value_28 <= 15)
            stbi__grow_buffer_unsafe((int64 *)calloc_2);
        value_31 = AT(uint32, calloc_2, 18464);
        value_32 = value_31 >> 23;
        value_33 = *(uint16 *)(arg_3 + 2 * value_32);
        if (!value_33)
            break;
        value_34 = AT(uint32, calloc_2, 18468);
        value_35 = value_33 & 0xF;
        value_5 = value_34 < value_35;
        value_28 = value_34 - value_35;
        if (value_5)
            goto LABEL_63;
        AT(uint32, calloc_2, 18464) = value_31 << value_35;
        AT(uint32, calloc_2, 18468) = value_28;
        value_36 = ((uint8)value_33 >> 4) + value_27;
        value_27 = value_36 + 1;
        *((uint16 *)pointer_1 + *((uint8 *)pointer_4 + value_36)) = pointer_2[*((uint8 *)pointer_4 + value_36)] * ((uint32)value_33 >> 8);
    LABEL_38:
        if (value_27 >= 64)
            return 1;
    }
    if (AT(int, calloc_2, 18468) <= 15) {
        stbi__grow_buffer_unsafe((int64 *)calloc_2);
        value_31 = AT(uint32, calloc_2, 18464);
        value_32 = value_31 >> 23;
    }
    value_37 = AT(uint8, arg_2, value_32);
    if (value_37 == 255) {
        value_40 = 0;
        do
            value_41 = value_40++;
        while (HIGH16(value_31) >= *(uint32 *)(arg_2 + 4 * value_41 + 1580));
        value_23 = AT(uint32, calloc_2, 18468);
        if ((uint32)value_40 == 8)
            goto LABEL_23;
        value_42 = value_40 + 9;
        if (value_23 < (int)value_40 + 9 ||
            (value_43 = *(uint32 *)(arg_2 + 4 * value_40 + 1648) + (*((uint32 *)pointer_3 + value_40 + 9) & (value_31 >> (23 - value_40))),
             value_43 > 0xFF)) {
        LABEL_63:
            text_1 = (char *)&pointer_1bd4d0 + 4293961043LL;
            goto LABEL_26;
        }
        value_44 = value_23 - value_40;
        value_28 = value_23 - value_40 - 9;
        value_37 = value_43;
        AT(uint32, calloc_2, 18468) = value_44 - 9;
        AT(uint32, calloc_2, 18464) = value_31 << value_42;
    } else {
        value_38 = *(uint8 *)(arg_2 + value_37 + 1280);
        value_39 = AT(uint32, calloc_2, 18468);
        value_5 = value_39 < value_38;
        value_28 = value_39 - value_38;
        if (value_5)
            goto LABEL_63;
        AT(uint32, calloc_2, 18464) = value_31 << value_38;
        AT(uint32, calloc_2, 18468) = value_28;
    }
    value_45 = *(uint8 *)(arg_2 + value_37 + 1024);
    value_46 = *(uint8 *)(arg_2 + value_37 + 1024) & 0xF;
    if ((*(uint8 *)(arg_2 + value_37 + 1024) & 0xF) != 0) {
        value_47 = value_45 >> 4;
        value_48 = (int)(value_47 + value_27);
        value_49 = *((uint8 *)pointer_4 + value_48);
        if (value_28 < (int)value_46) {
            value_55 = *((uint8 *)pointer_4 + value_48);
            stbi__grow_buffer_unsafe((int64 *)calloc_2);
            value_49 = value_55;
            value_28 = AT(uint32, calloc_2, 18468);
        }
        value_30 = 0;
        value_50 = value_28 - value_46;
        if (value_28 >= (int)value_46) {
            value_51 = AT(uint32, calloc_2, 18464);
            value_52 = *((uint32 *)pointer_3 + value_46);
            value_53 = __ROL4__(value_51, value_46);
            AT(uint32, calloc_2, 18464) = value_53 & ~value_52;
            LOW16(value_54) = 0;
            AT(uint32, calloc_2, 18468) = value_50;
            if (value_51 >= 0)
                value_54 = *((uint32 *)&pointer_1bd4d0 + value_46 + 1073490684);
            value_29 = value_52 & value_53;
            value_28 = value_50;
            value_30 = value_54 + value_29;
        }
        pointer_2 = a5a;
        value_27 += value_47 + 1;
        arg_3 = value_56;
        *((uint16 *)pointer_1 + value_49) = a5a[value_49] * value_30;
        goto LABEL_38;
    }
    if (value_45 == 240) {
        arg_3 = value_56;
        pointer_2 = a5a;
        value_27 += 16;
        goto LABEL_38;
    }
    return 1;
}

// Refills the JPEG bit buffer, noting markers.
int64 stbi__grow_buffer_unsafe(int64 *calloc_2) {
    uint8 value_1;
    int value_2, value_4, value_7;
    int64 result, value_3, value_5, value_6, value_8;
    uint8 *pointer_1;
    uint8 *pointer_2;
    uint8 *pointer_3;
    uint8 *pointer_4;
    uint8 *pointer_5;
    uint8 *pointer_6;

    while (1) {
        if (*((uint32 *)calloc_2 + 4619))
            goto LABEL_2;
        value_3 = *calloc_2;
        pointer_1 = *(uint8 **)(*calloc_2 + 192);
        if ((uint64)pointer_1 >= *(uint64 *)(*calloc_2 + 200))
            break;
        AT(uint64, value_3, 192) = pointer_1 + 1;
        value_1 = *pointer_1;
        if (value_1 == 0xFF)
            goto LABEL_13;
    LABEL_3:
        value_2 = *((uint32 *)calloc_2 + 4617);
        *((uint32 *)calloc_2 + 4616) |= value_1 << (24 - value_2);
        result = (uint32)(value_2 + 8);
        *((uint32 *)calloc_2 + 4617) = result;
        if (value_2 >= 17)
            return result;
    }
    if (!AT(uint32, value_3, 48)) {
    LABEL_2:
        value_1 = 0;
        goto LABEL_3;
    }
    pointer_2 = (uint8 *)(value_3 + 56);
    value_4 = (*(int64(**)(uint64, int64, uint64))(value_3 + 16))(AT(uint64, value_3, 40), value_3 + 56, AT(uint32, value_3, 52));
    AT(uint32, value_3, 184) += AT(uint32, value_3, 192) - AT(uint32, value_3, 208);
    if (value_4) {
        value_5 = value_4;
        value_1 = *pointer_2;
        pointer_3 = &pointer_2[value_5];
    } else {
        AT(uint32, value_3, 48) = 0;
        pointer_3 = (uint8 *)(value_3 + 57);
        AT(uint8, value_3, 56) = 0;
        value_1 = 0;
    }
    AT(uint64, value_3, 200) = pointer_3;
    AT(uint64, value_3, 192) = value_3 + 57;
    if (value_1 != 0xFF)
        goto LABEL_3;
LABEL_13:
    value_6 = *calloc_2;
    pointer_4 = *(uint8 **)(*calloc_2 + 192);
    if ((uint64)pointer_4 < *(uint64 *)(*calloc_2 + 200)) {
    LABEL_14:
        AT(uint64, value_6, 192) = pointer_4 + 1;
        result = *pointer_4;
        goto LABEL_21;
    }
    if (!AT(uint32, value_6, 48)) {
        result = 0;
        goto LABEL_21;
    }
LABEL_17:
    pointer_5 = (uint8 *)(value_6 + 56);
    value_7 = (*(int64(**)(uint64, int64, uint64))(value_6 + 16))(AT(uint64, value_6, 40), value_6 + 56, AT(uint32, value_6, 52));
    AT(uint32, value_6, 184) += AT(uint32, value_6, 192) - AT(uint32, value_6, 208);
    if (value_7) {
        value_8 = value_7;
        result = *pointer_5;
        pointer_6 = &pointer_5[value_8];
    } else {
        AT(uint32, value_6, 48) = 0;
        pointer_6 = (uint8 *)(value_6 + 57);
        AT(uint8, value_6, 56) = 0;
        result = 0;
    }
    AT(uint64, value_6, 200) = pointer_6;
    AT(uint64, value_6, 192) = value_6 + 57;
LABEL_21:
    while ((uint8)result == 0xFF) {
        value_6 = *calloc_2;
        pointer_4 = *(uint8 **)(*calloc_2 + 192);
        if ((uint64)pointer_4 < *(uint64 *)(*calloc_2 + 200))
            goto LABEL_14;
        result = 0;
        if (AT(uint32, value_6, 48))
            goto LABEL_17;
    }
    if (!(uint8)result) {
        value_1 = -1;
        goto LABEL_3;
    }
    *((uint8 *)calloc_2 + 18472) = result;
    *((uint32 *)calloc_2 + 4619) = 1;
    return result;
}

// Probably: decodes coefficients of a progressive JPEG block.
int64 stbi__jpeg_decode_block_prog_dc(uint32 *calloc_2, uint16 *pointer_1, int64 arg_1, int arg_2) {
    int64 value_1, result, value_3, value_7, value_9, value_24, value_27, value_28;
    int value_2, value_4, value_5, value_6, value_10, value_11, value_13, value_15, value_16, value_18, value_19, value_20, value_21,
        value_22;
    int value_23, value_25, value_29, value_32, value_33, value_34;
    uint32 value_8, value_14, value_17, value_31;
    bool value_12;
    int64 value_26;
    char value_30;

    if (calloc_2[4622])
        goto LABEL_2;
    if ((int)calloc_2[4617] <= 15) {
        value_2 = arg_2;
        value_3 = arg_1;
        stbi__grow_buffer_unsafe((int64 *)calloc_2);
        arg_1 = value_3;
        arg_2 = value_2;
    }
    value_4 = calloc_2[4617];
    if (!calloc_2[4623]) {
        if (value_4 <= 15) {
            value_6 = arg_2;
            value_7 = arg_1;
            stbi__grow_buffer_unsafe((int64 *)calloc_2);
            arg_1 = value_7;
            arg_2 = value_6;
        }
        value_8 = calloc_2[4616];
        value_9 = *(uint8 *)(arg_1 + (value_8 >> 23));
        if (value_9 == 255) {
            value_27 = 0;
            do
                value_28 = value_27++;
            while (HIGH16(value_8) >= *(uint32 *)(arg_1 + 4 * value_28 + 1580));
            value_29 = calloc_2[4617];
            if ((uint32)value_27 == 8) {
                calloc_2[4617] = value_29 - 16;
                goto LABEL_2;
            }
            value_30 = value_27 + 9;
            if (value_29 < (int)value_27 + 9)
                goto LABEL_2;
            value_31 = *(uint32 *)(arg_1 + 4 * value_27 + 1648) +
                       (*((uint32 *)&pointer_1bd4d0 + value_27 + 1073490673) & (value_8 >> (23 - value_27)));
            if (value_31 > 0xFF)
                goto LABEL_2;
            value_32 = value_29 - value_27;
            value_9 = value_31;
            value_13 = value_32 - 9;
            calloc_2[4617] = value_13;
            calloc_2[4616] = value_8 << value_30;
        } else {
            value_10 = *(uint8 *)(arg_1 + value_9 + 1280);
            value_11 = calloc_2[4617];
            value_12 = value_11 < value_10;
            value_13 = value_11 - value_10;
            if (value_12)
                goto LABEL_2;
            calloc_2[4616] = value_8 << value_10;
            calloc_2[4617] = value_13;
        }
        value_14 = *(uint8 *)(arg_1 + value_9 + 1024);
        if (value_14 < 0x10) {
            value_15 = 0;
            if (*(uint8 *)(arg_1 + value_9 + 1024)) {
                if (value_13 < (int)value_14) {
                    value_16 = arg_2;
                    stbi__grow_buffer_unsafe((int64 *)calloc_2);
                    value_13 = calloc_2[4617];
                    arg_2 = value_16;
                }
                value_12 = value_13 < (int)value_14;
                value_17 = value_13 - value_14;
                if (!value_12) {
                    value_18 = calloc_2[4616];
                    value_19 = 0;
                    value_20 = __ROL4__(value_18, value_14);
                    value_21 = *((uint32 *)&pointer_1bd4d0 + value_14 + 1073490664);
                    value_22 = value_20 & ~value_21;
                    value_23 = value_21 & value_20;
                    calloc_2[4616] = value_22;
                    calloc_2[4617] = value_17;
                    if (value_18 >= 0)
                        value_19 = *((uint32 *)&pointer_1bd4d0 + value_14 + 1073490684);
                    value_15 = value_23 + value_19;
                }
            }
            value_24 = 24LL * arg_2;
            value_25 = calloc_2[value_24 + 4526];
            if ((value_15 ^ value_25) >= 0) {
                value_26 = (value_15 ^ 0x7FFFFFFF) < value_25;
                if ((value_15 & value_25) < 0)
                    LOW8(value_26) = (int)(0x80000000 - value_15) > value_25;
                if (value_26) {
                    value_1 = 4293961439LL;
                    goto LABEL_3;
                }
            }
            value_33 = value_15 + value_25;
            calloc_2[value_24 + 4526] = value_33;
            value_34 = calloc_2[4624];
            if ((value_33 ^ (1 << value_34)) < 0) {
                if (value_34 == 31) {
                    if (value_33 <= 0)
                        goto LABEL_45;
                } else if (value_33 >= (int)-(0x8000u >> value_34)) {
                LABEL_45:
                    *pointer_1 = value_33 << value_34;
                    return 1;
                }
            } else if ((int)(0x7FFFu >> value_34) >= value_33) {
                goto LABEL_45;
            }
        }
    LABEL_2:
        value_1 = 4293960061LL;
    LABEL_3:
        *(&pointer_1bd4d0 + 536745409) = (uint8 *)((char *)&pointer_1bd4d0 + value_1);
        return 0;
    }
    if (value_4 <= 0) {
        stbi__grow_buffer_unsafe((int64 *)calloc_2);
        value_4 = calloc_2[4617];
        if (value_4 <= 0)
            return 1;
    }
    value_5 = calloc_2[4616];
    calloc_2[4616] = 2 * value_5;
    calloc_2[4617] = value_4 - 1;
    result = 1;
    if (value_5 < 0)
        *pointer_1 += 1 << *((uint8 *)calloc_2 + 18496);
    return result;
}

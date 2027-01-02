// ============================================================================
//  Stb Truetype
//  stb_truetype by Sean Barrett: reads fonts.
//
//  In this file:
//    Stb Truetype                                 35
// ============================================================================

#include "functions.h"

// ============================================================================
//  Stb Truetype
// ============================================================================

// Counts the fonts in a font file or collection.
int64 stbtt_GetNumberOfFonts(int64 whole_file) {
    int stbtt_isfont;
    int64 result;
    uint32 value_1;

    stbtt_isfont = stbtt__isfont((uint8 *)whole_file);
    result = 1;
    if (!stbtt_isfont) {
        result = 0;
        if (*(uint8 *)whole_file == 116 && AT(uint8, whole_file, 1) == 116 && AT(uint8, whole_file, 2) == 99 &&
            AT(uint8, whole_file, 3) == 102) {
            value_1 = swap_bytes32(AT(uint32, whole_file, 4));
            if (value_1 == (uint32)0x20000LL || value_1 == (uint32)0x10000LL)
                return swap_bytes32(AT(uint32, whole_file, 8));
        }
    }
    return result;
}

// Checks the font file signature.
int64 stbtt__isfont(uint8 *whole_file) {
    uint32 value_1;
    int value_2;
    int64 result;

    value_1 = *whole_file;
    if (value_1 <= 0x4E) {
        if (*whole_file) {
            if (value_1 == 49 && !whole_file[1]) {
            LABEL_14:
                if (!whole_file[2] && !whole_file[3])
                    return 1;
            }
        } else if (whole_file[1] == 1) {
            goto LABEL_14;
        }
        return 0;
    }
    if (value_1 == 79) {
        if (whole_file[1] != 84)
            return 0;
        if (whole_file[2] != 84)
            return 0;
        result = 1;
        if (whole_file[3] != 79)
            return 0;
    } else {
        if (value_1 != 116)
            return 0;
        value_2 = whole_file[1];
        if (value_2 == 114) {
            if (whole_file[2] != 117)
                return 0;
            result = 1;
            if (whole_file[3] != 101)
                return 0;
        } else {
            if (value_2 != 121)
                return 0;
            if (whole_file[2] != 112)
                return 0;
            result = 1;
            if (whole_file[3] != 49)
                return 0;
        }
    }
    return result;
}

// Finds a table by its four-letter tag.
int64 stbtt__find_table(int64 whole_file, uint32 arg_1, char *text_1) {
    uint16 value_1;
    int64 result, value_2;
    uint32 i;

    value_1 = __ROL2__(*(uint16 *)(whole_file + arg_1 + 4), 8);
    result = 0;
    if (value_1) {
        value_2 = value_1;
        for (i = arg_1 + 12; AT(uint8, whole_file, i) != *text_1 || *(uint8 *)(whole_file + i + 1) != text_1[1] ||
                             *(uint8 *)(whole_file + i + 2) != text_1[2] || *(uint8 *)(whole_file + i + 3) != text_1[3];
             i += 16) {
            if (!--value_2)
                return result;
        }
        return swap_bytes32(*(uint32 *)(whole_file + i + 8));
    }
    return result;
}

// Moves the read position of a buffer. Careful: this C does not know where the original gets xmm0_8 from; the
// ELF uses the exact code.
double stbtt__buf_seek(int64 malloc_2, int arg_1) {
    int value_1;
    double result;

    // Never set in the original either: leftovers of the registers.
    result = 0;
    value_1 = AT(uint32, malloc_2, 8) + arg_1;
    if (value_1 < 0 || AT(uint32, malloc_2, 12) < value_1)
        stbtt__buf_seek_assert_fail();
    AT(uint32, malloc_2, 8) = value_1;
    return result;
}

// Raises the assertion of a bad seek.
void __noreturn stbtt__buf_seek_assert_fail(void) {
    call_abort();
}

// Reads a CFF index and returns its range.
int64 stbtt__cff_get_index(int64 *malloc_2) {
    int64 value_1, value_6, value_7, value_9, value_14, value_15, result;
    int value_2, value_3, value_4, value_5, value_10, value_11, value_12, value_13, value_17;
    uint8 value_8, value_16;

    value_1 = *((uint32 *)malloc_2 + 2);
    value_2 = *((uint32 *)malloc_2 + 3);
    value_3 = 0;
    value_4 = 2;
    value_5 = *((uint32 *)malloc_2 + 2);
    do {
        if (value_5 >= value_2) {
            value_8 = 0;
        } else {
            value_6 = *malloc_2;
            value_7 = value_5++;
            *((uint32 *)malloc_2 + 2) = value_5;
            value_8 = AT(uint8, value_6, value_7);
        }
        value_3 = (value_3 << 8) | value_8;
        --value_4;
    } while (value_4);
    if (value_3) {
        if (value_5 >= value_2 || (value_9 = *malloc_2, *((uint32 *)malloc_2 + 2) = value_5 + 1, value_10 = AT(uint8, value_9, value_5),
                                   (uint8)(value_10 - 1) >= 4u))
            call_abort();
        stbtt__buf_seek(malloc_2, value_10 * value_3);
        value_11 = *((uint32 *)malloc_2 + 2);
        value_12 = *((uint32 *)malloc_2 + 3);
        value_13 = 0;
        do {
            if (value_11 >= value_12) {
                value_16 = 0;
            } else {
                value_14 = *malloc_2;
                value_15 = value_11++;
                *((uint32 *)malloc_2 + 2) = value_11;
                value_16 = AT(uint8, value_14, value_15);
            }
            value_13 = (value_13 << 8) | value_16;
            --value_10;
        } while (value_10);
        stbtt__buf_seek(malloc_2, value_13 - 1);
        value_5 = *((uint32 *)malloc_2 + 2);
    }
    if ((int)(value_1 | (value_5 - value_1)) < 0)
        return 0;
    value_17 = *((uint32 *)malloc_2 + 3);
    result = 0;
    if (value_17 >= (int)value_1 && value_17 >= value_5)
        return value_1 + *malloc_2;
    return result;
}

// Returns one entry of a CFF index.
int64 stbtt__cff_index_get(int64 arg_1, uint64 arg_2, int arg_3) {
    uint64 value_1;
    int value_2, value_3, value_4, value_9, value_10, value_11, value_14, value_15, value_18, value_19, value_21;
    int64 value_5, value_7, value_12, value_16, result;
    uint8 value_6, value_8, value_13, value_17;
    bool value_20;

    if ((arg_2 & 0x8000000000000000LL) != 0LL)
        goto LABEL_30;
    value_1 = HIGH32(arg_2);
    value_2 = 0;
    value_3 = 2;
    value_4 = 0;
    do {
        if (value_2 >= (int)value_1) {
            value_6 = 0;
        } else {
            value_5 = value_2++;
            value_6 = AT(uint8, arg_1, value_5);
        }
        value_4 = (value_4 << 8) | value_6;
        --value_3;
    } while (value_3);
    if (value_2 >= (int)value_1) {
        value_8 = 0;
    } else {
        value_7 = value_2++;
        value_8 = AT(uint8, arg_1, value_7);
    }
    if (arg_3 < 0 || value_4 <= arg_3)
        call_abort();
    if ((uint8)(value_8 - 1) >= 4u)
        call_abort();
    value_9 = value_2 + value_8 * arg_3;
    if (value_9 > (uint32)value_1)
    LABEL_30:
        call_abort();
    value_10 = 0;
    value_11 = value_8;
    do {
        if (value_9 >= (int)value_1) {
            value_13 = 0;
        } else {
            value_12 = value_9++;
            value_13 = AT(uint8, arg_1, value_12);
        }
        value_10 = (value_10 << 8) | value_13;
        --value_11;
    } while (value_11);
    value_14 = 0;
    value_15 = value_8;
    do {
        if (value_9 >= (int)value_1) {
            value_17 = 0;
        } else {
            value_16 = value_9++;
            value_17 = AT(uint8, arg_1, value_16);
        }
        value_14 = (value_14 << 8) | value_17;
        --value_15;
    } while (value_15);
    value_18 = value_8 * (value_4 + 1) + value_10 + 2;
    value_19 = value_14 - value_10;
    if ((value_18 | value_19) < 0)
        return 0;
    result = 0;
    value_20 = (int)value_1 < value_18;
    value_21 = value_1 - value_18;
    if (!value_20 && value_21 >= value_19)
        return (uint32)value_18 + arg_1;
    return result;
}

// Reads the integer operands of a CFF dictionary key.
int64 stbtt__dict_get_ints(int64 *malloc_2, int arg_1, int64 arg_2, int64 arg_3) {
    int64 result, value_3, value_4, value_8, value_9, value_10, value_11, value_15;
    int value_1, value_2, value_6, value_7, value_12;
    uint8 value_5, value_13;
    uint64 value_14, value_16;

    result = *((uint32 *)malloc_2 + 3);
    if ((int)result < 0)
        call_abort();
    *((uint32 *)malloc_2 + 2) = 0;
    if ((uint32)result) {
        value_1 = arg_2;
        value_2 = 0;
        while (1) {
            if (value_2 >= (int)result) {
                LOW32(value_11) = value_2;
                value_6 = value_2;
            LABEL_24:
                value_12 = 0;
            } else {
                value_3 = *malloc_2;
                value_4 = value_2;
                value_5 = *(uint8 *)(*malloc_2 + value_2);
                value_6 = value_2;
                while (value_5 >= 0x1Cu) {
                    if (value_5 == 30) {
                        stbtt__buf_seek(malloc_2, 1);
                        value_6 = *((uint32 *)malloc_2 + 2);
                        result = *((uint32 *)malloc_2 + 3);
                        value_7 = result;
                        if (value_6 > (int)result)
                            value_7 = *((uint32 *)malloc_2 + 2);
                        if (value_6 < (int)result) {
                            value_8 = value_6;
                            value_9 = *malloc_2;
                            value_10 = value_7 - 1LL;
                            do {
                                value_6 = value_8 + 1;
                                *((uint32 *)malloc_2 + 2) = value_8 + 1;
                                if ((~AT(uint8, value_9, value_8) & 0xF) == 0)
                                    break;
                                if ((AT(uint8, value_9, value_8) & 0xF0) == 0xF0)
                                    break;
                            } while (value_10 != value_8++);
                        }
                    } else {
                        stbtt__cff_int(malloc_2);
                        value_6 = *((uint32 *)malloc_2 + 2);
                        result = *((uint32 *)malloc_2 + 3);
                    }
                    if (value_6 >= (int)result) {
                        LOW32(value_11) = value_6;
                        goto LABEL_24;
                    }
                    value_3 = *malloc_2;
                    value_4 = value_6;
                    value_5 = *(uint8 *)(*malloc_2 + value_6);
                }
                value_11 = value_6 + 1LL;
                *((uint32 *)malloc_2 + 2) = value_11;
                value_12 = AT(uint8, value_3, value_4);
                if (value_12 == 12) {
                    if ((int)value_11 >= (int)result) {
                        value_13 = 0;
                    } else {
                        *((uint32 *)malloc_2 + 2) = value_6 + 2;
                        value_13 = AT(uint8, value_3, value_11);
                        LOW32(value_11) = value_6 + 2;
                    }
                    value_12 = value_13 | 0x100;
                }
            }
            if (value_12 == arg_1)
                break;
            value_2 = value_11;
            if ((int)value_11 >= (int)result)
                return result;
        }
        if ((value_2 | (value_6 - value_2)) >= 0 && (int)result >= value_2 && (int)result >= value_6) {
            result = *malloc_2 + (uint32)value_2;
            value_15 = result;
            value_16 = (uint64)(uint32)(value_6 - value_2) << 32;
            if (value_1 > 0 && value_6 != value_2) {
                value_14 = 1;
                do {
                    result = stbtt__cff_int(&value_15);
                    *(uint32 *)(arg_3 + 4 * value_14 - 4) = result;
                    if (value_14 >= (uint32)value_1)
                        break;
                    ++value_14;
                    result = HIGH32(value_16);
                } while ((int)value_16 < HIGH_INT32(value_16));
            }
        }
    }
    return result;
}

// Finds the local subroutines of a font dictionary.
int64 stbtt__get_subrs(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int value_1;
    int64 result, value_2, malloc_2, value_4, value_5;
    uint64 value_3;
    int64 buffer_1[2];
    int64 buffer_2[2];
    uint32 buffer_3[7];

    malloc_2 = arg_1;
    value_4 = arg_2;
    buffer_1[0] = arg_3;
    buffer_1[1] = arg_4;
    buffer_3[0] = 0;
    value_5 = 0;
    stbtt__dict_get_ints(buffer_1, 18, 2, &value_5);
    value_1 = HIGH32(value_5);
    result = 0;
    if (!HIGH32(value_5) || !(uint32)value_5)
        return result;
    if ((int)(HIGH32(value_5) | value_5) < 0) {
        value_2 = 0;
    } else {
        value_2 = 0;
        if (HIGH_INT32(arg_2) >= HIGH_INT32(value_5)) {
            value_3 = 0;
            if (HIGH32(arg_2) - HIGH32(value_5) >= (int)value_5) {
                value_2 = HIGH32(value_5) + arg_1;
                value_3 = (uint64)(uint32)value_5 << 32;
            }
            goto LABEL_9;
        }
    }
    value_3 = 0;
LABEL_9:
    buffer_2[0] = value_2;
    buffer_2[1] = value_3;
    stbtt__dict_get_ints(buffer_2, 19, 1, buffer_3);
    if (!buffer_3[0])
        return 0;
    if (value_1 + buffer_3[0] < 0 || value_1 + buffer_3[0] > HIGH_INT32(arg_2))
        call_abort();
    LOW32(value_4) = value_1 + buffer_3[0];
    return stbtt__cff_get_index(&malloc_2);
}

// Decodes one CFF integer.
int64 stbtt__cff_int(int64 *pointer_1) {
    int64 value_1, value_3, value_4, result, value_10, value_13;
    int value_2, value_5, value_6, value_7, value_8, value_9, value_12;
    uint8 value_11, value_14;

    value_1 = *((int *)pointer_1 + 2);
    value_2 = *((uint32 *)pointer_1 + 3);
    if ((int)value_1 >= value_2)
        goto LABEL_26;
    value_3 = *pointer_1;
    value_4 = value_1 + 1;
    *((uint32 *)pointer_1 + 2) = value_1 + 1;
    value_5 = AT(uint8, value_3, value_1);
    if ((uint8)(value_5 - 32) <= 0xD6u)
        return (uint32)(value_5 - 139);
    if ((uint8)(value_5 + 9) <= 3u) {
        value_6 = value_5 << 8;
        value_7 = 0;
        if ((int)value_4 < value_2) {
            *((uint32 *)pointer_1 + 2) = value_1 + 2;
            value_7 = AT(uint8, value_3, value_4);
        }
        return (uint32)(value_6 + value_7 - 63124);
    }
    if ((uint8)(value_5 + 5) > 3u) {
        if (value_5 == 28) {
            LOW32(result) = 0;
            value_12 = 2;
            do {
                if ((int)value_4 >= value_2) {
                    value_14 = 0;
                } else {
                    value_13 = (int)value_4;
                    LOW32(value_4) = value_4 + 1;
                    *((uint32 *)pointer_1 + 2) = value_4;
                    value_14 = AT(uint8, value_3, value_13);
                }
                result = (uint32)value_14 | ((uint32)result << 8);
                --value_12;
            } while (value_12);
            return result;
        }
        if (value_5 == 29) {
            LOW32(result) = 0;
            value_9 = 4;
            do {
                if ((int)value_4 >= value_2) {
                    value_11 = 0;
                } else {
                    value_10 = (int)value_4;
                    LOW32(value_4) = value_4 + 1;
                    *((uint32 *)pointer_1 + 2) = value_4;
                    value_11 = AT(uint8, value_3, value_10);
                }
                result = (uint32)value_11 | ((uint32)result << 8);
                --value_9;
            } while (value_9);
            return result;
        }
    LABEL_26:
        call_abort();
    }
    value_8 = 0;
    if ((int)value_4 < value_2) {
        *((uint32 *)pointer_1 + 2) = value_1 + 2;
        value_8 = *(uint8 *)(value_3 + value_1 + 1);
    }
    return 64148 - (value_8 | (uint32)(value_5 << 8));
}

// Turns a glyph outline into a bitmap. Careful: this C does not know where the original gets rdx, xmm4_8 from;
// the ELF uses the exact code.
char rasterize_glyph_bitmap(int arg_1, int64 arg_2, int64 arg_3, double amount_1, double amount_2, double amount_3) {
    int64 value_1, value_2, value_3, value_5, value_6, value_7, value_8, value_9, value_10, value_11, value_17, value_18, value_20,
        value_21;
    int64 value_27, value_28, value_30, value_35, value_38, value_39, stbtt_GetGlyphShape_3, value_41, value_42, value_43, value_44,
        value_45, value_46, value_47;
    int64 value_50;
    uint64 value_4, value_40;
    double amount_4, amount_7, amount_8, amount_9, amount_13, amount_18, amount_21;
    float amount_5, amount_6, amount_10, amount_11, amount_12, amount_14, amount_15, amount_16, amount_17, i, amount_19, amount_20,
        amount_22, amount_23;
    float amount_24, amount_25, amount_26, amount_27, amount_28;
    Vec128 vector_1, vector_2, vector_3;
    uint32 stbtt_FindGlyphIndex_2, value_34, stbtt_GetGlyphShape_4;
    int stbtt_GetGlyphShape_2, value_12, value_13, value_14, value_15, value_16, value_19, value_22, value_24, value_25, value_26, value_29,
        value_32, value_33;
    int value_37, value_49;
    int32 value_23, value_31;
    BOOL value_36;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, operator_new_5, wide_6;
    uint32 value_48;
    uint32 *operator_new_2;
    uint32 *u64_array;
    uint32 *pointer_1;
    uint32 *pointer_2;
    uint8 *pointer_3;
    uint32 *operator_new_3;
    uint32 *operator_new_4;
    uint32 *pointer_4;

    // Never set in the original either: leftovers of the registers.
    value_6 = 0;
    amount_18 = 0;
    value_43 = arg_3;
    value_1 = *(uint64 *)(block_367ab8 + 8LL * arg_1);
    value_2 = AT(int, arg_2, 32);
    value_3 = AT(uint16, arg_2, 28) + 2 * value_2;
    value_40 = AT(uint16, arg_2, 30) + (int64)(2 * (int)value_2);
    value_44 = value_3;
    value_4 = value_3 * value_40;
    wide_6 = 0;
    value_41 = 0;
    value_47 = arg_2;
    value_45 = value_2;
    if (value_3 * value_40) {
        vector_allocate_u32((int64 *)&wide_6, value_4);
        value_5 = *((uint64 *)&wide_6 + 1);
        memset();
        LOW32(value_2) = value_45;
        arg_2 = value_47;
        *((uint64 *)&wide_6 + 1) = value_5 + 4 * value_4;
    }
    *(uint64 *)&amount_4 = AT(uint32, arg_2, 12);
    amount_5 = AT(float, value_1, 216);
    amount_6 = AT(float, arg_2, 12) * amount_5;
    *(float *)&amount_21 = amount_6;
    HIGH32(amount_21) = 0;
    amount_7 = 0.0;
    if (AT(uint8, value_1, 224)) {
        *(float *)&amount_4 = *(float *)&amount_4 * (float)(amount_5 * *(float *)&stb_truetype_int_16c730);
        amount_7 = amount_4;
    }
    value_37 = LOW32(amount_7);
    amount_22 = amount_6;
    vector_1 = AS(Vec128, 0);
    vector_1.m128_f32[0] = (float)(int)value_2;
    mm_storel_ps((double *)&value_38, mm_sub_ps(mm_moveldup_ps(vector_1), (Vec128)AT(uint64, arg_2, 16)));
    stbtt_FindGlyphIndex_2 = stbtt_FindGlyphIndex(value_1 + 48, (int)AT(float, arg_2, 8));
    wide_1 = 0;
    wide_2 = 0;
    wide_3 = 0;
    wide_4 = 0;
    value_42 = 0;
    stbtt_GetGlyphShape_2 = ((int64 (*)())stbtt_GetGlyphShape)(value_1 + 48, stbtt_FindGlyphIndex_2, &value_42);
    amount_26 = 0.0;
    amount_27 = 0.0;
    operator_new_2 = (uint32 *)operator_new(4);
    *operator_new_2 = -1;
    operator_new_3 = operator_new_2;
    pointer_4 = operator_new_2 + 1;
    *(uint64 *)&amount_8 = AT(uint32, value_1, 220);
    operator_new_4 = operator_new_2 + 1;
    if (*(float *)&amount_8 > *(float *)&int_16c598) {
        *(float *)&value_50 = *(float *)&amount_8 / AT(float, value_1, 216);
        u64_array = (uint32 *)allocate_u64_array(&wide_2, 1u);
        pointer_1 = &u64_array[2 * value_6];
        *u64_array = value_50;
        u64_array[1] = -1;
        pointer_2 = u64_array + 2;
        value_8 = *((uint64 *)&wide_1 + 1);
        value_7 = wide_1;
        if (*((uint64 *)&wide_1 + 1) != (uint64)wide_1) {
            do {
                value_9 = *(uint64 *)(value_8 - 8);
                value_8 -= 8;
                *((uint64 *)u64_array - 1) = value_9;
                u64_array -= 2;
            } while (value_8 != value_7);
            value_8 = wide_1;
        }
        *(uint64 *)&wide_1 = u64_array;
        *((uint64 *)&wide_1 + 1) = pointer_2;
        *(uint64 *)&wide_2 = pointer_1;
        if (value_8)
            operator_delete();
        *((uint64 *)&wide_1 + 1) = pointer_2;
        *(uint64 *)&amount_8 = AT(uint32, value_1, 220);
    }
    amount_9 = 0.0;
    value_48 = 0;
    value_36 = *(float *)&amount_8 > 0.0;
    *(uint64 *)&wide_5 = &amount_26;
    *((uint64 *)&wide_5 + 1) = &amount_27;
    *(uint64 *)&operator_new_5 = &operator_new_3;
    *((uint64 *)&operator_new_5 + 1) = &value_36;
    value_49 = 0;
    stbtt_GetGlyphShape_4 = stbtt_GetGlyphShape_2;
    if (stbtt_GetGlyphShape_2 > 0) {
        value_46 = value_42;
        stbtt_GetGlyphShape_3 = stbtt_GetGlyphShape_4;
        value_49 = 0;
        value_10 = 0;
        value_48 = 0;
        do {
            value_39 = value_10;
            value_11 = 14 * value_10;
            *(float *)&value_50 = (float)AT(int16, value_46, value_11);
            vector_2 = AS(Vec128, 0);
            vector_2.m128_f32[0] = (float)*(int16 *)(value_46 + value_11 + 2);
            vector_3 = mm_xor_ps(vector_2, (Vec128)block_16c1e0);
            value_12 = *(int16 *)(value_46 + value_11 + 4);
            value_13 = *(int16 *)(value_46 + value_11 + 6);
            value_14 = *(int16 *)(value_46 + value_11 + 8);
            value_15 = *(int16 *)(value_46 + value_11 + 10);
            amount_28 = amount_26;
            amount_24 = amount_27;
            value_16 = *(uint8 *)(value_46 + value_11 + 12);
            if (value_16 == 2) {
                add_outline_segment((uint32 **)&wide_5, AS_DOUBLE((uint64)(uint32)value_50), *(double *)vector_3.m128_u64);
            } else if (value_16 == 1) {
                add_outline_segment((uint32 **)&wide_5, AS_DOUBLE(value_49), AS_DOUBLE(value_48));
                amount_26 = *(float *)&value_50;
                amount_27 = vector_3.m128_f32[0];
                value_48 = vector_3.m128_i32[0];
                value_49 = value_50;
            }
            amount_25 = (float)value_12;
            HIGH32(value_17) = 0;
            *(float *)&value_17 = (float)value_13;
            amount_23 = (float)value_14;
            HIGH32(value_18) = 0;
            *(float *)&value_18 = (float)value_15;
            *(uint64 *)&amount_9 = value_17 ^ block_16c1e0;
            amount_20 = *(float *)&amount_9;
            *(uint64 *)&amount_8 = value_18 ^ block_16c1e0;
            amount_19 = *(float *)&amount_8;
            pointer_3 = (uint8 *)(value_46 + value_11 + 12);
            value_19 = 1;
            value_20 = value_39;
            do {
                if ((uint8)(*pointer_3 - 3) >= 2u)
                    break;
                HIGH32(amount_9) = 0;
                *(float *)&amount_9 = (float)value_19 * *(float *)&int_16c8d8;
                amount_10 = *(float *)&int_16c594 - *(float *)&amount_9;
                HIGH32(amount_7) = 0;
                *(float *)&amount_7 = amount_10 * amount_10;
                if (*pointer_3 == 3) {
                    amount_11 = (float)(amount_10 + amount_10) * *(float *)&amount_9;
                    HIGH32(amount_8) = 0;
                    *(float *)&amount_8 = (float)(*(float *)&amount_7 * amount_28) + (float)(amount_11 * amount_25);
                    amount_12 = *(float *)&amount_9 * *(float *)&amount_9;
                    HIGH32(amount_13) = 0;
                    *(float *)&amount_13 = (float)(amount_12 * *(float *)&value_50) + *(float *)&amount_8;
                    *(float *)&amount_7 = (float)(*(float *)&amount_7 * amount_24) + (float)(amount_11 * amount_20);
                    *(float *)&amount_9 = (float)(amount_12 * vector_3.m128_f32[0]) + *(float *)&amount_7;
                } else {
                    amount_14 = *(float *)&amount_7 * amount_10;
                    amount_15 = amount_10 * *(float *)&int_16c910;
                    amount_16 = (float)(amount_10 * (float)(amount_10 * *(float *)&int_16c910)) * *(float *)&amount_9;
                    amount_17 = (float)(amount_15 * *(float *)&amount_9) * *(float *)&amount_9;
                    HIGH32(amount_8) = 0;
                    *(float *)&amount_8 = (float)(*(float *)&amount_9 * *(float *)&amount_9) * *(float *)&amount_9;
                    HIGH32(amount_13) = 0;
                    *(float *)&amount_13 =
                        (float)(*(float *)&amount_8 * *(float *)&value_50) +
                        (float)((float)(amount_17 * amount_23) + (float)((float)(amount_14 * amount_28) + (float)(amount_16 * amount_25)));
                    *(float *)&amount_7 = (float)(amount_14 * amount_24) + (float)(amount_16 * amount_20);
                    *(float *)&amount_8 =
                        (float)(*(float *)&amount_8 * vector_3.m128_f32[0]) + (float)((float)(amount_17 * amount_19) + *(float *)&amount_7);
                    amount_9 = amount_8;
                }
                add_outline_segment((uint32 **)&wide_5, amount_13, amount_9);
                ++value_19;
            } while (value_19 != 9);
            value_10 = value_20 + 1;
        } while (value_10 != stbtt_GetGlyphShape_3);
    }
    if (stbtt_GetGlyphShape_4) {
        *(uint64 *)&amount_9 = value_48;
        add_outline_segment((uint32 **)&wide_5, AS_DOUBLE(value_49), AS_DOUBLE(value_48));
    }
    free();
    wide_5 = block_16bc10;
    operator_new_5 = 0;
    rasterize_edges_coverage(&operator_new_3, &amount_21, &wide_5, value_44, value_40, (int64 *)&wide_6, 0.0, amount_9, amount_8, amount_7,
                             amount_18);
    if (*((uint64 *)&wide_2 + 1)) {
        *(uint64 *)&wide_3 = *((uint64 *)&wide_2 + 1);
        operator_delete();
    }
    if ((uint64)wide_1) {
        *((uint64 *)&wide_1 + 1) = wide_1;
        operator_delete();
    }
    if (operator_new_3) {
        operator_new_4 = operator_new_3;
        operator_delete();
    }
    value_21 = value_47;
    value_22 = AT(uint32, value_47, 32);
    value_50 = value_22 + (uint32)AT(uint16, value_47, 30);
    LOW32(amount_28) = -value_22;
    if ((int)value_50 > -value_22) {
        value_23 = AT(uint16, value_47, 28) + value_22;
        vector_3.m128_i32[0] = value_23 - 1;
        value_24 = value_50 - 1;
        value_25 = LOW32(amount_28);
        do {
            for (i = amount_28; LOW_INT32(i) < value_23; value_21 = value_47) {
                value_26 = AT(uint32, value_21, 36);
                value_27 = wide_6;
                value_28 = 0;
                value_29 = value_45;
                value_30 = value_44;
                do {
                    value_31 = LOW32(i) + (value_28 & 3);
                    if (value_31 >= value_23)
                        value_31 = vector_3.m128_i32[0];
                    value_32 = value_25 + ((uint32)value_28 >> 2);
                    if (value_32 >= (int)value_50)
                        value_32 = value_24;
                    value_33 = *(uint32 *)(value_27 + 4 * value_30 * (value_29 + value_32) + 4LL * (value_29 + value_31));
                    if (value_26) {
                        value_34 = BYTE1(value_33);
                        if (BYTE2(value_33) > (uint32)BYTE1(value_33))
                            value_34 = BYTE2(value_33);
                        if (value_34 <= (uint8)value_33)
                            value_34 = (uint8)value_33;
                        value_33 = (value_34 << 24) | value_33 & 0xFFFFFF;
                    }
                    *((uint32 *)&operator_new_3 + value_28++) = value_33;
                } while (value_28 != 16);
                value_35 = value_43;
                encode_bc_texture_block(&operator_new_3, value_43);
                LOW32(i) += 4;
                value_43 = value_35 + 16;
            }
            value_25 += 4;
        } while (value_25 < (int)value_50);
    }
    if ((uint64)wide_6) {
        *((uint64 *)&wide_6 + 1) = wide_6;
        operator_delete();
    }
    return 1;
}

// Maps a character code to a glyph number.
int64 stbtt_FindGlyphIndex(int64 arg_1, int arg_2) {
    int64 value_1, value_2, value_3, result, value_8, value_12, value_16, value_21, value_26, value_27;
    int16 value_4, value_10, value_29, value_30;
    int value_5, value_6, value_7, value_15, value_22, value_24;
    uint32 value_9, value_13, value_14, value_17, value_18, value_19, value_25;
    uint64 value_11;
    uint32 value_20;
    uint16 value_23, value_28, value_31, value_32;

    value_1 = AT(uint64, arg_1, 8);
    value_2 = AT(uint32, arg_1, 64);
    value_3 = value_1 + value_2;
    value_4 = __ROL2__(AT(uint16, value_1, value_2), 8);
    switch (value_4) {
    case 0:
        result = 0;
        if ((uint16)__ROL2__(AT(uint16, value_3, 2), 8) - 6 > arg_2)
            return *(uint8 *)(value_3 + arg_2 + 6);
        return result;
    case 2:
        call_abort();
    case 4:
        result = 0;
        if (arg_2 <= 0xFFFF) {
            value_10 = __ROL2__(*(uint16 *)(value_1 + value_2 + 10), 8);
            value_11 = (*(uint8 *)(value_1 + value_2 + 12) << 8) | (uint64)(*(uint8 *)(value_1 + value_2 + 13) & 0xFE);
            value_12 = value_1 + (uint32)(value_2 + 14);
            value_13 = (uint16)__ROL2__(AT(uint16, value_3, 6), 8);
            if ((uint16)__ROL2__(AT(uint16, value_12, value_11), 8) > arg_2)
                LOW32(value_11) = 0;
            value_14 = value_2 + value_11 + 12;
            if (value_10) {
                LOW16(value_15) = __ROL2__(AT(uint16, value_3, 8), 8);
                do {
                    value_15 = (uint16)value_15 >> 1;
                    value_16 = value_15 & 0xFFFFFFFE;
                    if ((uint16)__ROL2__(*(uint16 *)(value_16 + value_1 + value_14), 8) >= arg_2)
                        LOW32(value_16) = 0;
                    value_17 = value_14 + value_16;
                    value_14 = value_17;
                    --value_10;
                } while (value_10);
            } else {
                value_17 = value_14;
            }
            value_21 = (value_17 - (uint32)value_2 + 131060) & 0x1FFFE;
            value_22 = (uint16)__ROL2__(*(uint16 *)(value_21 + value_3 + (value_13 & 0xFFFFFFFE) + 14 + 2), 8);
            value_23 = 0;
            value_24 = arg_2 - value_22;
            if (arg_2 >= value_22 && (uint16)__ROL2__(AT(uint16, value_12, value_21), 8) >= arg_2) {
                value_25 = value_13 >> 1;
                value_26 = value_3 + 14;
                value_27 = 6LL * value_25;
                value_28 = __ROL2__(*(uint16 *)(value_21 + value_26 + value_27 + 2), 8);
                value_29 = __ROL2__(*(uint16 *)(value_21 + value_26 + 4LL * value_25 + 2), 8);
                if (value_28) {
                    value_30 = __ROL2__(*(uint16 *)(value_21 + 2 * value_24 + value_27 + value_2 + value_28 + value_1 + 16), 8);
                    value_31 = value_30 + value_29;
                    value_32 = 0;
                    if (value_30)
                        return value_31;
                    return value_32;
                } else {
                    return (uint16)(arg_2 + value_29);
                }
            }
            return value_23;
        }
        return result;
    case 6:
        value_18 = (uint16)__ROL2__(AT(uint16, value_3, 6), 8);
        result = 0;
        if (arg_2 >= value_18 && value_18 + (uint16)__ROL2__(AT(uint16, value_3, 8), 8) > arg_2)
            return (uint16)__ROL2__(*(uint16 *)(value_3 + 2 * (arg_2 - value_18) + 10), 8);
        return result;
    default:
        if ((value_4 & 0xFFFE) != 0xC)
            call_abort();
        value_5 = swap_bytes32(AT(uint32, value_3, 12));
        if (value_5 <= 0)
            return 0;
        value_6 = 0;
        break;
    }
    while (1) {
        value_7 = value_6 + ((value_5 - value_6) >> 1);
        value_8 = 12LL * value_7;
        value_9 = swap_bytes32(*(uint32 *)(value_3 + value_8 + 16));
        if (arg_2 >= value_9)
            break;
        value_5 = value_6 + ((value_5 - value_6) >> 1);
    LABEL_11:
        if (value_6 >= value_5)
            return 0;
    }
    if (swap_bytes32(*(uint32 *)(value_3 + value_8 + 20)) < arg_2) {
        value_6 = value_7 + 1;
        goto LABEL_11;
    }
    value_19 = 0;
    value_20 = swap_bytes32(*(uint32 *)(value_3 + value_8 + 24));
    if (value_4 == 12)
        value_19 = arg_2 - value_9;
    return value_20 + value_19;
}

// Returns where a glyph's data starts.
int64 stbtt__GetGlyfOffset(int64 arg_1, int64 arg_2) {
    int64 result, value_2;
    int value_1, value_3, value_4;
    uint32 value_5;
    bool value_6;

    if (AT(uint32, arg_1, 84))
        stbtt__GetGlyfOffset_assert_fail();
    result = 0xFFFFFFFFLL;
    if (AT(uint32, arg_1, 20) > (int)arg_2) {
        value_1 = AT(uint32, arg_1, 68);
        if (value_1 <= 1) {
            value_2 = AT(uint64, arg_1, 8) + AT(int, arg_1, 24);
            if (value_1) {
                value_3 = swap_bytes32(*(uint32 *)(value_2 + 4LL * (int)arg_2));
                value_4 = swap_bytes32(*(uint32 *)(value_2 + 4LL * (int)arg_2 + 4));
            } else {
                value_3 = (*(uint8 *)(value_2 + 2LL * (int)arg_2) << 9) + 2 * *(uint8 *)(value_2 + 2LL * (int)arg_2 + 1);
                value_4 = (*(uint8 *)(value_2 + 2LL * (int)arg_2 + 2) << 9) + 2 * *(uint8 *)(value_2 + 2LL * (int)arg_2 + 3);
            }
            value_5 = value_3 + AT(uint32, arg_1, 32);
            value_6 = value_3 == value_4;
            result = 0xFFFFFFFFLL;
            if (!value_6)
                return value_5;
        }
    }
    return result;
}

// Raises the assertion for a CFF font.
void __noreturn stbtt__GetGlyfOffset_assert_fail(void) {
    call_abort();
}

// Interprets a CFF glyph program. Careful: this C does not know where the original gets rdx from; the ELF uses
// the exact code.
uint64 stbtt__run_charstring(uint64 *pointer_1, uint32 arg_1, int64 arg_2, vec_f4 vector_1_in, vec_f4 vector_2_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2 = {.f4 = vector_2_in};
    int64 value_1, stbtt_get_subrs, value_2, value_5, value_6, value_8, value_9, value_10, value_11, value_13, value_15, value_18, value_19,
        value_21;
    int64 value_25, value_29, value_33, value_36, value_44, value_46, value_47, value_48, stbtt_cff_index_get, value_49, stbtt_get_subrs_2,
        value_52, value_56, stbtt_cff_index_get_2;
    int64 value_66, value_67, value_74, value_75, value_76;
    uint64 value_3, value_4, value_14, i, value_38, j, value_60, value_68, value_69, value_70, value_71, value_72;
    Vec128 vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_12, vector_13, vector_14,
        vector_15;
    uint8 value_7, value_26, value_30, value_34, value_37, value_45, value_57;
    float amount_1, amount_2, amount_3, amount_4, amount_5, amount_6, amount_7, amount_8, amount_9, amount_10, amount_11, amount_12,
        amount_13;
    int value_12, value_17, value_20, value_22, value_23, value_24, value_27, value_28, value_31, value_32, value_35, value_39, value_40,
        value_41;
    int value_42, value_43, value_50, value_51, value_53, value_54, value_55, value_58, value_59, value_63, value_64, value_65, value_78;
    int32 value_16, value_61, value_62, value_77;
    uint32 value_73;
    uint8 *pointer_2;
    int64 *pointer_3;
    Vec128 buffer_1[10];
    int64 *pointer_4;
    uint64 buffer_2[3];
    float buffer_3[39];
    uint64 *pointer_5;

    // Never set in the original either: leftovers of the registers.
    value_49 = 0;
    value_1 = arg_1;
    stbtt_get_subrs = pointer_1[15];
    value_67 = pointer_1[16];
    value_2 = pointer_1[11];
    pointer_5 = pointer_1;
    value_3 = pointer_1[12];
    value_74 = value_1;
    vector_3.m128_u64[0] = stbtt__cff_index_get(value_2, value_3, value_1);
    vector_15 = vector_3;
    value_4 = HIGH32(vector_3.m128_u64[1]);
    vector_3.m128_u64[0] = 0;
    if (vector_3.m128_i32[2] < vector_3.m128_i32[3]) {
        value_66 = (uint32)(value_74 + 1);
        pointer_4 = pointer_5 + 14;
        value_78 = 1;
        value_75 = 0;
        value_76 = 0;
        LOW32(value_5) = 0;
        value_77 = 0;
        while (1) {
            value_6 = vector_3.m128_i32[2] + 1LL;
            vector_15.m128_i32[2] = vector_3.m128_i32[2] + 1;
            value_7 = *(uint8 *)(vector_15.m128_u64[0] + vector_3.m128_i32[2]);
            switch (value_7) {
            case 1u:
            case 3u:
            case 0x12u:
            case 0x17u:
                value_75 = (uint32)((int)value_5 / 2 + value_75);
                goto LABEL_99;
            case 4u:
                if ((int)value_5 <= 0)
                    goto LABEL_154;
                vector_2.m128_u64[0] = *((uint32 *)&value_68 + (uint32)(value_5 - 1));
                vector_1 = AS(Vec128, 0);
                goto LABEL_58;
            case 5u:
                if ((int)value_5 < 2)
                    goto LABEL_154;
                value_14 = (uint32)value_5;
                for (i = 1; i < value_14; i += 2LL) {
                    vector_2 = mm_add_ps((Vec128)AT(uint64, arg_2, 16), (Vec128) * (uint64 *)((char *)&value_67 + 4 * i + 4));
                    mm_storel_ps((double *)(arg_2 + 16), vector_2);
                    vector_1 = mm_movehdup_ps(vector_2);
                    LOW32(value_5) = 0;
                    stbtt__csctx_v(arg_2, 2, (int)vector_2.m128_f32[0], (int)vector_1.m128_f32[0], 0, 0);
                }
                goto LABEL_100;
            case 6u:
                vector_3.m128_u64[0] = 0;
                if ((int)value_5 <= 0)
                    return vector_3.m128_u64[0];
                goto LABEL_142;
            case 7u:
                vector_3.m128_u64[0] = 0;
                if ((int)value_5 <= 0)
                    return vector_3.m128_u64[0];
                while (vector_3.m128_i32[0] < (int)value_5) {
                    vector_2 = (Vec128)AT(uint64, arg_2, 16);
                    vector_10 = mm_add_ps(mm_insert_ps(vector_1, (Vec128) * ((uint32 *)&value_68 + vector_3.m128_i32[0]), 29), vector_2);
                    vector_3.m128_i32[2] = (int)vector_10.m128_f32[0];
                    mm_storel_ps((double *)(arg_2 + 16), vector_10);
                    vector_1 = mm_movehdup_ps(vector_10);
                    value_62 = vector_3.m128_i32[0];
                    stbtt__csctx_v(arg_2, 2, vector_3.m128_u32[2], (int)vector_1.m128_f32[0], 0, 0);
                    vector_3.m128_i32[0] = value_62 + 1;
                LABEL_142:
                    if (vector_3.m128_i32[0] >= (int)value_5)
                        break;
                    vector_2 = mm_add_ps((Vec128) * ((uint32 *)&value_68 + vector_3.m128_i32[0]), (Vec128)AT(uint64, arg_2, 16));
                    mm_storel_ps((double *)(arg_2 + 16), vector_2);
                    vector_1 = mm_movehdup_ps(vector_2);
                    value_61 = vector_3.m128_i32[0];
                    stbtt__csctx_v(arg_2, 2, (int)vector_2.m128_f32[0], (int)vector_1.m128_f32[0], 0, 0);
                    vector_3.m128_i32[0] = value_61 + 1;
                }
                goto LABEL_99;
            case 8u:
                if ((int)value_5 < 6)
                    goto LABEL_154;
                value_38 = (uint32)value_5;
                for (j = 5; j < value_38; j += 6LL) {
                    vector_1 = (Vec128) * ((uint32 *)&buffer_2[1] + j + 1);
                    vector_2.m128_u64[0] = *((uint32 *)&buffer_2[2] + j);
                    stbtt__csctx_rccurve_to(arg_2, AS(vec_f4, vector_1.m128_f32[0]), AS(vec_f4, vector_2.m128_f32[0]),
                                            AS(vec_f4, *((float *)&buffer_2[2] + j + 1)), AS(vec_f4, *((float *)&value_67 + j)),
                                            AS(vec_f4, *((float *)&value_67 + j + 1)), AS(vec_f4, *((float *)&value_68 + j)));
                }
                goto LABEL_99;
            case 0xAu:
                vector_14.m128_i32[0] = 1;
                if (value_77)
                    goto LABEL_124;
                value_20 = *((uint32 *)pointer_5 + 41);
                if (!value_20)
                    goto LABEL_124;
                if (value_20 < 0)
                    goto LABEL_157;
                pointer_2 = (uint8 *)pointer_5[19];
                if (*pointer_2) {
                    stbtt_get_subrs = 0;
                    value_21 = 0;
                    if (*pointer_2 != 3)
                        goto LABEL_123;
                    value_22 = 0;
                    value_23 = 1;
                    value_24 = 2;
                    do {
                        if (value_23 >= value_20) {
                            value_26 = 0;
                        } else {
                            value_25 = value_23++;
                            value_26 = pointer_2[value_25];
                        }
                        value_22 = (value_22 << 8) | value_26;
                        --value_24;
                    } while (value_24);
                    value_27 = 0;
                    value_28 = 2;
                    do {
                        if (value_23 >= value_20) {
                            value_30 = 0;
                        } else {
                            value_29 = value_23++;
                            value_30 = pointer_2[value_29];
                        }
                        value_27 = (value_27 << 8) | value_30;
                        --value_28;
                    } while (value_28);
                    if (value_22 <= 0) {
                    LABEL_87:
                        stbtt_get_subrs = 0;
                        value_21 = 0;
                        goto LABEL_123;
                    }
                    value_31 = 0;
                    while (1) {
                        value_32 = value_27;
                        value_27 = 0;
                        if (value_23 >= value_20) {
                            value_34 = 0;
                        } else {
                            value_33 = value_23++;
                            value_34 = pointer_2[value_33];
                        }
                        value_35 = 2;
                        do {
                            if (value_23 >= value_20) {
                                value_37 = 0;
                            } else {
                                value_36 = value_23++;
                                value_37 = pointer_2[value_36];
                            }
                            value_27 = (value_27 << 8) | value_37;
                            --value_35;
                        } while (value_35);
                        if (value_32 <= (int)value_74 && value_27 > (int)value_74)
                            break;
                        if (++value_31 == value_22)
                            goto LABEL_87;
                    }
                } else {
                    if ((uint32)value_66 > value_20)
                        goto LABEL_157;
                    if ((uint32)value_66 >= value_20)
                        value_34 = 0;
                    else
                        value_34 = pointer_2[value_66];
                }
                value_47 = pointer_5[9];
                value_48 = pointer_5[10];
                stbtt_cff_index_get = stbtt__cff_index_get(pointer_5[17], pointer_5[18], value_34);
                stbtt_get_subrs = stbtt__get_subrs(value_47, value_48, stbtt_cff_index_get, value_49);
            LABEL_123:
                value_67 = value_21;
            LABEL_124:
                vector_3.m128_u64[0] = 0;
                if ((int)value_5 <= 0 || (int)value_76 > 9)
                    return vector_3.m128_u64[0];
                value_5 = (uint32)(value_5 - 1);
                value_50 = (int)*((float *)&value_68 + value_5);
                value_51 = value_76;
                vector_1 = vector_15;
                buffer_1[(int)value_76] = vector_15;
                pointer_3 = &value_67;
                stbtt_get_subrs_2 = stbtt_get_subrs;
                if (value_7 != 10) {
                    stbtt_get_subrs_2 = pointer_5[13];
                    pointer_3 = pointer_4;
                }
                value_52 = *pointer_3;
                if (*pointer_3 < 0)
                    goto LABEL_157;
                value_76 = (uint32)(value_51 + 1);
                value_53 = 0;
                value_54 = 2;
                value_55 = 0;
                do {
                    if (value_53 >= HIGH_INT32(value_52)) {
                        value_57 = 0;
                    } else {
                        value_56 = value_53++;
                        value_57 = AT(uint8, stbtt_get_subrs_2, value_56);
                    }
                    value_55 = (value_55 << 8) | value_57;
                    --value_54;
                } while (value_54);
                value_58 = ((value_55 >= 1240) << 10) | 0x6B;
                if (value_55 >= 33900)
                    value_58 = 0x8000;
                value_59 = value_50 + value_58;
                if (value_59 < 0) {
                    stbtt_cff_index_get_2 = 0;
                    value_60 = 0;
                } else {
                    stbtt_cff_index_get_2 = 0;
                    value_60 = 0;
                    if (value_59 < value_55) {
                        stbtt_cff_index_get_2 =
                            stbtt__cff_index_get(stbtt_get_subrs_2, value_52 & 0x7FFFFFFF00000000LL | (uint32)value_53, value_59);
                    }
                }
                vector_15.m128_u64[0] = stbtt_cff_index_get_2;
                vector_15.m128_u64[1] = value_60;
                if (!HIGH32(value_60)) {
                LABEL_154:
                    vector_3.m128_u64[0] = 0;
                    return vector_3.m128_u64[0];
                }
                vector_15.m128_i32[2] = 0;
                value_77 = vector_14.m128_i32[0];
            LABEL_100:
                vector_3.m128_i32[2] = vector_15.m128_i32[2];
                LOW32(value_4) = vector_15.m128_i32[3];
                if (vector_15.m128_i32[2] >= vector_15.m128_i32[3])
                    goto LABEL_154;
                break;
            case 0xBu:
                if ((int)value_76 <= 0)
                    goto LABEL_154;
                value_76 = (uint32)(value_76 - 1);
                vector_1 = buffer_1[value_76];
                vector_15 = vector_1;
                goto LABEL_100;
            case 0xCu:
                vector_3.m128_u64[0] = 0;
                if ((int)value_6 >= (int)value_4)
                    return vector_3.m128_u64[0];
                vector_15.m128_i32[2] = vector_3.m128_i32[2] + 2;
                switch (*(uint8 *)(vector_15.m128_u64[0] + value_6)) {
                case '"':
                    if ((int)value_5 < 7)
                        return vector_3.m128_u64[0];
                    vector_13 = (Vec128)(uint32)value_69;
                    vector_12.m128_i32[0] = HIGH32(value_70);
                    vector_11.m128_i32[0] = value_70;
                    vector_14.m128_i32[0] = value_71;
                    stbtt__csctx_rccurve_to(arg_2, AS(vec_f4, *(float *)&value_68), AS(vec_f4, 0.0), AS(vec_f4, *((float *)&value_68 + 1)),
                                            AS(vec_f4, *(float *)&value_69), AS(vec_f4, *((float *)&value_69 + 1)), AS(vec_f4, 0.0));
                    LOW32(amount_3) = vector_13.m128_i32[0] ^ block_16c1e0;
                    vector_2.m128_u64[0] = 0;
                    amount_4 = 0.0;
                    value_15 = arg_2;
                    vector_1 = (Vec128)vector_11.m128_u32[0];
                    value_16 = vector_12.m128_i32[0];
                    amount_5 = vector_14.m128_f32[0];
                    break;
                case '#':
                    if ((int)value_5 < 13)
                        return vector_3.m128_u64[0];
                    vector_11.m128_i32[0] = HIGH32(value_71);
                    vector_14.m128_i32[0] = value_71;
                    vector_13.m128_i32[0] = HIGH32(value_72);
                    vector_12.m128_i32[0] = value_72;
                    LOW32(buffer_2[0]) = value_73;
                    amount_13 = buffer_3[0];
                    stbtt__csctx_rccurve_to(arg_2, AS(vec_f4, *(float *)&value_68), AS(vec_f4, *((float *)&value_68 + 1)),
                                            AS(vec_f4, *(float *)&value_69), AS(vec_f4, *((float *)&value_69 + 1)),
                                            AS(vec_f4, *(float *)&value_70), AS(vec_f4, *((float *)&value_70 + 1)));
                    value_15 = arg_2;
                    vector_1 = (Vec128)vector_14.m128_u32[0];
                    vector_2.m128_u64[0] = vector_11.m128_u32[0];
                    value_16 = vector_12.m128_i32[0];
                    amount_3 = vector_13.m128_f32[0];
                    amount_5 = *(float *)buffer_2;
                    amount_4 = amount_13;
                    break;
                case '$':
                    if ((int)value_5 < 9)
                        return vector_3.m128_u64[0];
                    *(uint128 *)buffer_2 = HIGH32(value_68);
                    amount_13 = *((float *)&value_69 + 1);
                    vector_14.m128_i32[0] = HIGH32(value_70);
                    vector_13.m128_i32[0] = HIGH32(value_71);
                    vector_11.m128_i32[0] = value_71;
                    vector_12.m128_i32[0] = value_72;
                    stbtt__csctx_rccurve_to(arg_2, AS(vec_f4, *(float *)&value_68), AS(vec_f4, *((float *)&value_68 + 1)),
                                            AS(vec_f4, *(float *)&value_69), AS(vec_f4, *((float *)&value_69 + 1)),
                                            AS(vec_f4, *(float *)&value_70), AS(vec_f4, 0.0));
                    amount_3 = vector_13.m128_f32[0];
                    LOW32(amount_4) = AS_UINT32((float)(*(float *)buffer_2 + amount_13) + vector_13.m128_f32[0]) ^ block_16c1e0;
                    vector_2.m128_u64[0] = 0;
                    value_15 = arg_2;
                    vector_1 = (Vec128)vector_14.m128_u32[0];
                    value_16 = vector_11.m128_i32[0];
                    amount_5 = vector_12.m128_f32[0];
                    break;
                case '%':
                    if ((int)value_5 < 11)
                        return vector_3.m128_u64[0];
                    vector_11 = (Vec128)value_71;
                    vector_14 = (Vec128)value_72;
                    vector_5 =
                        mm_add_ps(mm_add_ps(mm_add_ps(mm_add_ps((Vec128)value_68, (Vec128)value_69), (Vec128)value_70), (Vec128)value_71),
                                  (Vec128)value_72);
                    vector_6 = mm_and_ps(vector_5, (Vec128)block_16bde0);
                    vector_7 = (Vec128)mm_shuffle_epi32((Vec128)vector_6, 245);
                    vector_8 = (Vec128)value_73;
                    if (vector_6.m128_f32[0] <= vector_7.m128_f32[0])
                        vector_8 = mm_xor_ps(vector_5, (Vec128)block_16c1e0);
                    vector_13 = vector_8;
                    vector_9 = mm_cmplt_ss(vector_7, vector_6);
                    vector_12 = mm_or_ps(mm_andnot_ps(vector_9, (Vec128)value_73),
                                         mm_and_ps(mm_xor_ps(mm_movehdup_ps(vector_5), (Vec128)block_16c1e0), vector_9));
                    stbtt__csctx_rccurve_to(arg_2, AS(vec_f4, *(float *)&value_68),
                                            AS(vec_f4, mm_movehdup_ps((Vec128)value_68).m128_f32[0]), AS(vec_f4, *(float *)&value_69),
                                            AS(vec_f4, mm_movehdup_ps((Vec128)value_69).m128_f32[0]), AS(vec_f4, *(float *)&value_70),
                                            AS(vec_f4, mm_movehdup_ps((Vec128)value_70).m128_f32[0]));
                    vector_1 = vector_11;
                    vector_2.m128_u64[0] = mm_movehdup_ps(vector_11).m128_u64[0];
                    value_16 = vector_14.m128_i32[0];
                    LOW32(amount_3) = mm_movehdup_ps(vector_14).m128_u32[0];
                    value_15 = arg_2;
                    amount_5 = vector_13.m128_f32[0];
                    amount_4 = vector_12.m128_f32[0];
                    break;
                default:
                    return vector_3.m128_u64[0];
                }
                goto LABEL_40;
            case 0xEu:
                stbtt__csctx_close_shape((float *)arg_2, *(double *)vector_1.m128_u64, *(double *)vector_2.m128_u64);
                vector_3.m128_u64[0] = 1;
                return vector_3.m128_u64[0];
            case 0x13u:
            case 0x14u:
                if (value_78)
                    value_8 = (uint32)((int)value_5 / 2 + value_75);
                else
                    value_8 = value_75;
                value_39 = value_8 + 7;
                value_75 = value_8;
                value_40 = value_8 + 14;
                if (value_39 >= 0)
                    value_40 = value_39;
                value_41 = value_6 + (value_40 >> 3);
                if (value_41 < 0 || (int)value_4 < value_41)
                    goto LABEL_157;
                vector_15.m128_i32[2] = value_41;
                goto LABEL_98;
            case 0x15u:
                if ((int)value_5 < 2)
                    goto LABEL_154;
                vector_1 = (Vec128) * ((uint32 *)&value_68 + (uint32)(value_5 - 2));
                vector_2.m128_u64[0] = *((uint32 *)&value_68 + (uint32)(value_5 - 1));
                goto LABEL_58;
            case 0x16u:
                if ((int)value_5 <= 0)
                    goto LABEL_154;
                vector_1 = (Vec128) * ((uint32 *)&value_68 + (uint32)(value_5 - 1));
                vector_2.m128_u64[0] = 0;
            LABEL_58:
                stbtt__csctx_rline_to(arg_2, AS(vec_f4, *(double *)vector_1.m128_u64), *(double *)vector_2.m128_u64);
            LABEL_98:
                value_78 = 0;
                goto LABEL_99;
            case 0x18u:
                vector_3.m128_u64[0] = 0;
                if ((int)value_5 < 8)
                    return vector_3.m128_u64[0];
                vector_14.m128_u64[0] = stbtt_get_subrs;
                value_13 = -6;
                do {
                    stbtt__csctx_rccurve_to(arg_2, AS(vec_f4, *((float *)&value_71 + value_13)),
                                            AS(vec_f4, *((float *)&value_71 + value_13 + 1)), AS(vec_f4, *((float *)&value_72 + value_13)),
                                            AS(vec_f4, *((float *)&value_72 + value_13 + 1)), AS(vec_f4, buffer_3[value_13 - 1]),
                                            AS(vec_f4, buffer_3[value_13]));
                    value_13 += 6;
                } while (value_13 < (uint32)(value_5 - 2) - 11LL);
                stbtt_get_subrs = vector_14.m128_u64[0];
                vector_3.m128_u64[0] = 0;
                if ((int)value_13 + 7 >= (int)value_5)
                    return vector_3.m128_u64[0];
                vector_2 = mm_add_ps((Vec128)AT(uint64, arg_2, 16), (Vec128) * (uint64 *)((char *)&value_71 + 4 * value_13));
                mm_storel_ps((double *)(arg_2 + 16), vector_2);
                vector_1 = mm_movehdup_ps(vector_2);
                LOW32(value_5) = 0;
                stbtt__csctx_v(arg_2, 2, (int)vector_2.m128_f32[0], (int)vector_1.m128_f32[0], 0, 0);
                goto LABEL_100;
            case 0x19u:
                vector_3.m128_u64[0] = 0;
                if ((int)value_5 < 8)
                    return vector_3.m128_u64[0];
                vector_14.m128_u64[0] = stbtt_get_subrs;
                value_18 = 2;
                do {
                    value_19 = value_18;
                    vector_4 = mm_add_ps((Vec128)AT(uint64, arg_2, 16), (Vec128) * (uint64 *)((char *)&value_67 + 4 * value_18));
                    mm_storel_ps((double *)(arg_2 + 16), vector_4);
                    stbtt__csctx_v(arg_2, 2, (int)vector_4.m128_f32[0], (int)mm_movehdup_ps(vector_4).m128_f32[0], 0, 0);
                    value_18 += 2;
                } while (value_19 + 1 < (uint64)(uint32)(value_5 - 6));
                stbtt_get_subrs = vector_14.m128_u64[0];
                vector_3.m128_u64[0] = 0;
                if ((int)value_18 + 3 >= (int)value_5)
                    return vector_3.m128_u64[0];
                vector_1 = (Vec128) * ((uint32 *)&value_67 + value_18);
                vector_2.m128_u64[0] = *((uint32 *)&value_67 + value_18 + 1);
                value_16 = *((uint32 *)&value_68 + ((uint32)value_18 & 0xFFFFFFFE));
                amount_3 = *((float *)&value_68 + (uint32)(value_18 + 1));
                amount_5 = *((float *)&value_68 + (((uint32)value_18 + 2) & 0xFFFFFFFE));
                amount_4 = *((float *)&value_68 + (uint32)(value_18 + 3));
                value_15 = arg_2;
            LABEL_40:
                stbtt__csctx_rccurve_to(value_15, AS(vec_f4, vector_1.m128_f32[0]), AS(vec_f4, vector_2.m128_f32[0]),
                                        AS(vec_f4, *(float *)&value_16), AS(vec_f4, amount_3), AS(vec_f4, amount_5), AS(vec_f4, amount_4));
                goto LABEL_99;
            case 0x1Au:
            case 0x1Bu:
                if ((int)value_5 < 4)
                    goto LABEL_154;
                value_9 = value_5 & 1;
                if ((int)value_9 + 3 < (uint32)value_5) {
                    vector_2 = AS(Vec128, 0);
                    if ((value_5 & 1) != 0)
                        vector_2 = (Vec128)(uint32)value_68;
                    do {
                        value_10 = (uint32)(value_9 + 3);
                        if (value_7 == 27) {
                            amount_1 = 0.0;
                            value_11 = arg_2;
                            vector_1 = (Vec128) * ((uint32 *)&value_68 + value_9);
                            amount_2 = *((float *)&value_68 + value_10);
                        } else {
                            amount_2 = 0.0;
                            value_11 = arg_2;
                            vector_1 = vector_2;
                            vector_2.m128_i32[0] = *((uint32 *)&value_68 + value_9);
                            amount_1 = *((float *)&value_68 + value_10);
                        }
                        stbtt__csctx_rccurve_to(value_11, AS(vec_f4, vector_1.m128_f32[0]), AS(vec_f4, vector_2.m128_f32[0]),
                                                AS(vec_f4, *((float *)&value_68 + value_9 + 1)),
                                                AS(vec_f4, *((float *)&value_69 + value_9)), AS(vec_f4, amount_2), AS(vec_f4, amount_1));
                        value_9 += 4;
                        vector_2 = AS(Vec128, 0);
                    } while ((int)value_9 + 3 < (int)value_5);
                }
                LOW32(value_5) = 0;
                goto LABEL_100;
            case 0x1Du:
                vector_14.m128_i32[0] = value_77;
                goto LABEL_124;
            case 0x1Eu:
                value_12 = 0;
                vector_3.m128_u64[0] = 0;
                if ((int)value_5 < 4)
                    return vector_3.m128_u64[0];
                goto LABEL_146;
            case 0x1Fu:
                value_17 = 0;
                vector_3.m128_u64[0] = 0;
                if ((int)value_5 < 4)
                    return vector_3.m128_u64[0];
                while (1) {
                    value_64 = value_17 + 3;
                    if (value_17 + 3 >= (int)value_5)
                        break;
                    vector_1 = (Vec128) * ((uint32 *)&value_68 + value_17);
                    amount_10 = *((float *)&value_68 + value_17 + 1);
                    amount_11 = *((float *)&value_69 + value_17);
                    value_65 = value_5 - value_17;
                    value_12 = value_17 + 4;
                    amount_12 = 0.0;
                    if (value_65 == 5)
                        amount_12 = *((float *)&value_68 + value_12);
                    vector_2.m128_u64[0] = 0;
                    stbtt__csctx_rccurve_to(arg_2, AS(vec_f4, vector_1.m128_f32[0]), AS(vec_f4, 0.0), AS(vec_f4, amount_10),
                                            AS(vec_f4, amount_11), AS(vec_f4, amount_12), AS(vec_f4, *((float *)&value_68 + value_64)));
                LABEL_146:
                    if (value_12 + 3 >= (int)value_5)
                        break;
                    vector_2.m128_u64[0] = *((uint32 *)&value_68 + value_12);
                    amount_6 = *((float *)&value_68 + value_12 + 1);
                    amount_7 = *((float *)&value_69 + value_12);
                    amount_8 = *((float *)&value_68 + value_12 + 3);
                    value_63 = value_5 - value_12;
                    value_17 = value_12 + 4;
                    amount_9 = 0.0;
                    if (value_63 == 5)
                        amount_9 = *((float *)&value_68 + value_17);
                    vector_1 = AS(Vec128, 0);
                    stbtt__csctx_rccurve_to(arg_2, AS(vec_f4, 0.0), AS(vec_f4, vector_2.m128_f32[0]), AS(vec_f4, amount_6),
                                            AS(vec_f4, amount_7), AS(vec_f4, amount_8), AS(vec_f4, amount_9));
                }
            LABEL_99:
                LOW32(value_5) = 0;
                goto LABEL_100;
            default:
                vector_3.m128_u64[0] = 0;
                if (value_7 <= 0x1Fu && value_7 != 28)
                    return vector_3.m128_u64[0];
                if (value_7 == 0xFF) {
                    value_42 = 0;
                    value_43 = 4;
                    do {
                        if ((int)value_6 >= (int)value_4) {
                            value_45 = 0;
                        } else {
                            value_44 = (int)value_6;
                            LOW32(value_6) = value_6 + 1;
                            value_45 = *(uint8 *)(vector_15.m128_u64[0] + value_44);
                        }
                        value_42 = (value_42 << 8) | value_45;
                        --value_43;
                    } while (value_43);
                    vector_15.m128_i32[2] = value_6;
                    vector_1 = AS(Vec128, 0);
                    vector_1.m128_f32[0] = (float)value_42 * *(float *)&int_16c570;
                } else {
                    if (vector_3.m128_i32[2] < 0 || (int)value_4 < vector_3.m128_i32[2])
                    LABEL_157:
                        call_abort();
                    vector_15.m128_i32[2] = vector_3.m128_i32[2];
                    vector_1 = AS(Vec128, 0);
                    vector_1.m128_f32[0] = (float)(int16)stbtt__cff_int((int64 *)&vector_15);
                    vector_3.m128_u64[0] = 0;
                }
                if ((int)value_5 > 47)
                    return vector_3.m128_u64[0];
                value_46 = (int)value_5;
                LOW32(value_5) = value_5 + 1;
                *((uint32 *)&value_68 + value_46) = vector_1.m128_i32[0];
                goto LABEL_100;
            }
        }
    }
    return vector_3.m128_u64[0];
}

// Adds a relative line to the outline.
int64 stbtt__csctx_rline_to(int64 arg_1, vec_f4 vector_1_in, double amount_1) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2;

    stbtt__csctx_close_shape((float *)arg_1, *(double *)vector_1.m128_u64, amount_1);
    vector_2 = mm_add_ps(mm_insert_ps(vector_1, (Vec128)LOW32(amount_1), 16), (Vec128)AT(uint64, arg_1, 16));
    AT(Vec128, arg_1, 8) = mm_movedup_pd((Vec128)vector_2);
    return stbtt__csctx_v(arg_1, 1, (int)vector_2.m128_f32[0], (int)mm_movehdup_ps(vector_2).m128_f32[0], 0, 0);
}

// Adds a relative cubic curve to the outline.
int64 stbtt__csctx_rccurve_to(int64 arg_1, vec_f4 vector_1_in, vec_f4 vector_2_in, vec_f4 vector_3_in, vec_f4 vector_4_in,
                              vec_f4 vector_5_in, vec_f4 vector_6_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2 = {.f4 = vector_2_in};
    Vec128 vector_3 = {.f4 = vector_3_in};
    Vec128 vector_4 = {.f4 = vector_4_in};
    Vec128 vector_5 = {.f4 = vector_5_in};
    Vec128 vector_6 = {.f4 = vector_6_in};
    Vec128 vector_7, vector_8;

    vector_7 = mm_add_ps(mm_insert_ps(vector_1, vector_2, 16), (Vec128)AT(uint64, arg_1, 16));
    vector_8 = mm_add_ps(mm_insert_ps(vector_5, vector_6, 16), mm_add_ps(mm_insert_ps(vector_3, vector_4, 16), vector_7));
    mm_storel_ps((double *)(arg_1 + 16), vector_8);
    return stbtt__csctx_v(arg_1, 4, (int)vector_8.m128_f32[0], (int)mm_movehdup_ps(vector_8).m128_f32[0], (int)vector_7.m128_f32[0],
                          (int)mm_movehdup_ps(vector_7).m128_f32[0]);
}

extern _UNKNOWN inside_75be7;

// Closes the current contour if it is open. Careful: it goes on inside of another function, and this C does not
// show what it hands over; the ELF uses the exact code.
int64 stbtt__csctx_close_shape(float *pointer_1, double amount_1, double amount_2) {
    float amount_3, amount_4;

    amount_3 = pointer_1[2];
    amount_4 = pointer_1[3];
    if (amount_3 == pointer_1[4] && amount_4 == pointer_1[5])
        continue_at(inside_75be7);
    return stbtt__csctx_close_shape_line((int)pointer_1, amount_3, amount_4);
}

// Adds the closing line back to the first point.
int64 stbtt__csctx_close_shape_line(int arg_1, float amount_1, float amount_2) {
    return stbtt__csctx_v(*(int64 *)&arg_1, 2, (int)amount_1, (int)amount_2, 0, 0);
}

// Records one vertex or tracks bounds.
int64 stbtt__csctx_v(int64 arg_1, char arg_2, uint32 arg_3, uint32 arg_4, uint32 arg_5, uint32 arg_6) {
    int16 value_1, value_2, a5a, a6a;
    int64 result, value_3;

    value_1 = arg_6;
    value_2 = arg_5;
    if (*(uint32 *)arg_1) {
        stbtt__track_vertex((uint32 *)arg_1, (uint16)arg_3, (uint16)arg_4);
        if (arg_2 == 4) {
            stbtt__track_vertex((uint32 *)arg_1, value_2, value_1);
            stbtt__track_vertex((uint32 *)arg_1, a5a, a6a);
        }
    } else {
        result = AT(uint64, arg_1, 40);
        value_3 = 14LL * AT(int, arg_1, 48);
        *(uint8 *)(result + value_3 + 12) = arg_2;
        AT(uint16, result, value_3) = arg_3;
        *(uint16 *)(result + value_3 + 2) = arg_4;
        *(uint16 *)(result + value_3 + 4) = arg_5;
        *(uint16 *)(result + value_3 + 6) = arg_6;
        *(uint16 *)(result + value_3 + 8) = a5a;
        *(uint16 *)(result + value_3 + 10) = a6a;
    }
    ++AT(uint32, arg_1, 48);
    return result;
}

// Widens the bounding box to a point. Careful: this C does not know where the original gets xmm0_8 from; the ELF
// uses the exact code.
double stbtt__track_vertex(uint32 *pointer_1, int arg_1, int arg_2) {
    double result;

    // Never set in the original either: leftovers of the registers.
    result = 0;
    if (pointer_1[7] < arg_1 || !pointer_1[1])
        pointer_1[7] = arg_1;
    if (pointer_1[9] < arg_2 || !pointer_1[1])
        pointer_1[9] = arg_2;
    if (pointer_1[6] > arg_1 || !pointer_1[1])
        pointer_1[6] = arg_1;
    if (pointer_1[8] > arg_2 || !pointer_1[1])
        pointer_1[8] = arg_2;
    pointer_1[1] = 1;
    return result;
}

// Returns the vertex list of a glyph outline.
int64 stbtt_GetGlyphShape(int64 arg_1, uint32 arg_2, uint64 *pointer_1, double amount_1, vec_f4 vector_1_in, int64 arg_3, int64 arg_4,
                          int64 arg_5) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    int64 value_1, value_4, value_5, value_6, value_7, value_13, value_14, value_16, value_17, value_18, value_23, value_29, value_31,
        value_32;
    int64 value_38, value_45, value_51, value_53, value_62, value_64, value_69, value_72, value_73, value_74, value_75, value_76, value_80;
    uint32 value_2, value_3, value_55, value_60, stbtt_close_shape, value_71;
    uint64 malloc_2, value_9, malloc_3, value_21, value_22, value_30, value_49, value_50, value_52, value_61, value_65, value_66, malloc_4,
        value_78;
    uint64 value_79;
    int stbtt_GetGlyfOffset, value_10, value_11, value_12, value_15, value_24, value_26, value_27, value_28, value_33, value_35, value_36,
        value_37, value_39;
    int value_40, value_41, value_42, value_43, value_44, value_56, value_57, value_58, value_67, value_68, stbtt_GetGlyphShape_2,
        stbtt_GetGlyphShape_3, value_77;
    int16 value_8, value_47, value_48, value_54, value_59, value_63;
    char value_19, value_20, value_25, value_34, value_46, value_70;
    Vec128 vector_2, vector_15;
    Vec128 vector_3, vector_4, inserted, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_12, vector_13,
        vector_14, vector_16;
    Vec128 vector_17, vector_18, vector_19;
    int128 wide_1, wide_2, wide_3, wide_4;
    uint16 *pointer_2;
    uint16 *pointer_3;
    char *text_1;
    uint8 *pointer_4;
    uint16 *pointer_5;
    uint8 *pointer_6;
    uint16 *pointer_7;
    uint8 *pointer_8;
    uint128 buffer_1[2];
    uint64 *pointer_9;
    uint16 *pointer_10;
    uint8 *pointer_11;

    // Never set in the original either: leftovers of the registers.
    value_4 = 0;
    value_5 = 0;
    value_6 = 0;
    value_1 = arg_1;
    if (AT(uint32, arg_1, 84)) {
        wide_1 = 0;
        wide_3 = 0;
        wide_2 = 0;
        value_2 = 0;
        value_75 = 0;
        LOW32(wide_1) = 1;
        value_76 = 0;
        wide_4 = 0;
        ((int64 (*)())memset)(buffer_1, 0, sizeof(buffer_1));
        if ((uint32)((int64 (*)(int64, uint64, int128 *, int64, int64, int64))stbtt__run_charstring)(arg_1, arg_2, &wide_1, arg_3, arg_4,
                                                                                                     arg_5) &&
            (value_3 = value_75, malloc_2 = malloc(14LL * (int)value_75), *pointer_1 = malloc_2, *((uint64 *)&wide_4 + 1) = malloc_2,
             (uint32)((uint64 (*)())stbtt__run_charstring)(arg_1, arg_2, buffer_1, value_4, value_5, value_6, wide_1,
                                                           *((uint64 *)&wide_1 + 1), wide_2, *((uint64 *)&wide_2 + 1), wide_3,
                                                           *((uint64 *)&wide_3 + 1)))) {
            value_2 = value_3;
            if ((uint32)value_76 != value_3)
                call_abort();
        } else {
            *pointer_1 = 0;
        }
        return value_2;
    }
    value_7 = AT(uint64, arg_1, 8);
    stbtt_GetGlyfOffset = stbtt__GetGlyfOffset(arg_1, arg_2);
    *pointer_1 = 0;
    value_2 = 0;
    if (stbtt_GetGlyfOffset < 0)
        return value_2;
    pointer_2 = (uint16 *)(value_7 + (uint32)stbtt_GetGlyfOffset);
    value_8 = __ROL2__(*pointer_2, 8);
    pointer_9 = pointer_1;
    if (value_8 > 0) {
        value_9 = 2 * (uint32)(uint16)value_8;
        value_10 = LOW8(pointer_2[value_9 / 2 + 5]);
        vector_19.m128_u64[0] = HIGH8(pointer_2[value_9 / 2 + 5]);
        value_11 = LOW8(pointer_2[value_9 / 2 + 4]) << 8;
        pointer_11 = (uint8 *)HIGH8(pointer_2[value_9 / 2 + 4]);
        vector_16.m128_u64[0] = (uint32)(value_11 + (uint32)pointer_11);
        pointer_3 = pointer_2;
        malloc_3 = malloc((uint32)(14 * (vector_16.m128_i32[0] + value_9) + 14));
        if (!malloc_3)
            return value_2;
        pointer_10 = pointer_3 + 5;
        text_1 = (char *)&pointer_3[value_9 / 2 + 6] + vector_19.m128_u64[0] + (uint32)(value_10 << 8);
        value_12 = (uint16)value_9;
        value_13 = 2LL * (uint16)value_9;
        vector_19.m128_u64[0] = malloc_3;
        value_14 = 16 * (uint32)(uint16)value_9 - value_13 + malloc_3 + 12;
        value_15 = (int)pointer_11;
        value_16 = (uint32)(value_11 + (uint32)pointer_11);
        value_17 = (uint32)(16 * (value_11 + (uint32)pointer_11 + 1)) - (2 * value_16 + 2);
        value_18 = 0;
        value_19 = 0;
        value_20 = 0;
        value_21 = value_9;
        do {
            if (value_20) {
                --value_20;
            } else {
                value_19 = *text_1;
                if ((*text_1 & 8) != 0) {
                    value_20 = text_1[1];
                    text_1 += 2;
                } else {
                    ++text_1;
                    value_20 = 0;
                }
            }
            AT(uint8, value_14, value_18) = value_19;
            value_18 += 14;
        } while (value_17 != value_18);
        value_22 = vector_19.m128_u64[0] + 16 * (uint32)(uint16)value_9 - value_13;
        value_23 = 0;
        value_24 = 0;
        do {
            value_25 = *(uint8 *)(value_22 + value_23 + 12);
            if ((value_25 & 2) != 0) {
                value_27 = (uint8)*text_1++;
                value_28 = -value_27;
                if ((value_25 & 0x10) != 0)
                    value_28 = value_27;
                value_24 += value_28;
            } else if ((value_25 & 0x10) == 0) {
                value_26 = *(uint16 *)text_1;
                LOW16(value_26) = __ROL2__(value_26, 8);
                value_24 += value_26;
                text_1 += 2;
            }
            AT(uint16, value_22, value_23) = value_24;
            value_23 += 14;
        } while ((uint32)(16 * (value_11 + value_15 + 1)) - (2 * value_16 + 2) != value_23);
        value_29 = vector_19.m128_u64[0];
        value_30 = vector_19.m128_u64[0] + (uint32)(16 * value_12) - value_13 + 12;
        value_31 = (uint32)(16 * (value_11 + value_15 + 1)) - (2 * value_16 + 2);
        value_32 = 0;
        value_33 = 0;
        do {
            value_34 = AT(uint8, value_30, value_32);
            if ((value_34 & 4) != 0) {
                value_36 = (uint8)*text_1++;
                value_37 = -value_36;
                if ((value_34 & 0x20) != 0)
                    value_37 = value_36;
                value_33 += value_37;
                value_29 = vector_19.m128_u64[0];
            } else if ((value_34 & 0x20) == 0) {
                value_35 = *(uint16 *)text_1;
                LOW16(value_35) = __ROL2__(value_35, 8);
                value_33 += value_35;
                text_1 += 2;
            }
            *(uint16 *)(value_30 + value_32 - 10) = value_33;
            value_32 += 14;
        } while (value_31 != value_32);
        value_38 = 0;
        value_39 = 0;
        pointer_4 = 0;
        value_40 = 0;
        vector_18.m128_u64[0] = 0;
        vector_17.m128_u64[0] = 0;
        value_41 = 0;
        value_42 = 0;
        value_79 = 0;
        value_80 = 0;
        value_43 = 0;
        value_44 = 0;
        value_78 = value_21;
        do {
            pointer_11 = pointer_4;
            value_45 = 14LL * (value_39 + (int)value_21);
            value_46 = *(uint8 *)(value_29 + value_45 + 12);
            value_47 = AT(uint16, value_29, value_45);
            value_48 = *(uint16 *)(value_29 + value_45 + 2);
            value_49 = (uint32)value_47;
            value_50 = (uint32)value_48;
            if (value_40 == value_39) {
                if (value_39)
                    LOW32(value_38) = stbtt__close_shape(vector_19.m128_i64[0], value_38, value_44, value_43, value_42, value_41);
                value_51 = (int)pointer_11;
                value_44 = 0;
                if ((value_46 & 1) != 0) {
                    value_43 = 0;
                    value_42 = value_49;
                    value_41 = value_50;
                    value_49 = vector_17.m128_u64[0];
                    value_50 = vector_18.m128_u64[0];
                    value_29 = vector_19.m128_u64[0];
                } else {
                    value_29 = vector_19.m128_u64[0];
                    if (value_39 >= (uint16)__ROL2__(pointer_10[(int)pointer_11], 8)) {
                        value_43 = 0;
                        value_42 = value_49;
                        value_41 = value_50;
                        value_49 = vector_17.m128_u64[0];
                        value_50 = vector_18.m128_u64[0];
                    } else {
                        value_52 = vector_19.m128_u64[0] + value_45;
                        value_42 = AT(int16, value_52, 14);
                        if ((AT(uint8, value_52, 26) & 1) != 0) {
                            value_41 = AT(int16, value_52, 16);
                            ++value_39;
                        } else {
                            value_42 = ((int)value_49 + value_42) >> 1;
                            value_41 = ((int)value_50 + AT(int16, value_52, 16)) >> 1;
                        }
                        value_43 = 1;
                    }
                }
                value_64 = (int)value_38;
                value_38 = (uint32)(value_38 + 1);
                value_64 *= 14;
                *(uint8 *)(value_29 + value_64 + 12) = 1;
                AT(uint16, value_29, value_64) = value_42;
                *(uint16 *)(value_29 + value_64 + 2) = value_41;
                *(uint32 *)(value_29 + value_64 + 4) = 0;
                value_40 = (uint16)__ROL2__(pointer_10[value_51], 8) + 1;
                pointer_4 = (uint8 *)(uint32)(value_51 + 1);
                vector_17.m128_u64[0] = value_49;
                vector_18.m128_u64[0] = value_50;
                LOW32(value_21) = value_78;
            } else {
                if ((value_46 & 1) != 0) {
                    value_62 = 14LL * (int)value_38;
                    value_29 = vector_19.m128_u64[0];
                    pointer_5 = (uint16 *)(vector_19.m128_u64[0] + value_62);
                    pointer_6 = (uint8 *)(vector_19.m128_u64[0] + value_62 + 12);
                    LOW32(value_21) = value_78;
                    if (value_44) {
                        *pointer_6 = 3;
                        *pointer_5 = value_47;
                        *((uint16 *)pointer_6 - 5) = value_48;
                        *(uint16 *)(value_29 + value_62 + 4) = value_80;
                        value_63 = value_79;
                    } else {
                        *pointer_6 = 2;
                        *pointer_5 = value_47;
                        *((uint16 *)pointer_6 - 5) = value_48;
                        *(uint16 *)(value_29 + value_62 + 4) = 0;
                        value_63 = 0;
                    }
                    *(uint16 *)(value_29 + value_62 + 6) = value_63;
                    value_38 = (uint32)(value_38 + 1);
                    value_44 = 0;
                } else {
                    LOW32(value_21) = value_78;
                    if (value_44) {
                        value_53 = (int)value_38;
                        value_38 = (uint32)(value_38 + 1);
                        value_53 *= 14;
                        value_54 = value_80;
                        value_55 = (uint32)(value_80 + value_49) >> 1;
                        value_77 = value_41;
                        value_56 = value_42;
                        value_57 = value_43;
                        value_58 = value_78;
                        value_59 = value_79;
                        value_60 = (uint32)(value_50 + value_79) >> 1;
                        value_61 = vector_19.m128_u64[0];
                        *(uint8 *)(vector_19.m128_u64[0] + value_53 + 12) = 3;
                        AT(uint16, value_61, value_53) = value_55;
                        *(uint16 *)(value_61 + value_53 + 2) = value_60;
                        value_29 = value_61;
                        *(uint16 *)(value_61 + value_53 + 4) = value_54;
                        *(uint16 *)(value_61 + value_53 + 6) = value_59;
                        LOW32(value_21) = value_58;
                        value_43 = value_57;
                        value_42 = value_56;
                        value_41 = value_77;
                        value_44 = 1;
                        value_80 = value_49;
                        value_79 = value_50;
                    } else {
                        value_44 = 1;
                        value_80 = (uint32)value_47;
                        value_79 = (uint32)value_48;
                        value_29 = vector_19.m128_u64[0];
                    }
                }
                pointer_4 = pointer_11;
            }
        } while (value_39++ < vector_16.m128_i32[0]);
        stbtt_close_shape = stbtt__close_shape(value_29, value_38, value_44, value_43, value_42, value_41);
        value_65 = vector_19.m128_u64[0];
        value_2 = stbtt_close_shape;
    LABEL_83:
        *pointer_9 = value_65;
        return value_2;
    }
    if (value_8 >= 0) {
        value_2 = 0;
        value_65 = 0;
        goto LABEL_83;
    }
    pointer_7 = pointer_2 + 5;
    value_66 = 0;
    value_67 = 0;
    value_80 = arg_1;
    while (1) {
        *(uint64 *)&wide_1 = 0;
        value_68 = *((uint8 *)pointer_7 + 1);
        if ((value_68 & 2) == 0)
            call_abort();
        vector_2 = mm_cvtsi32_si128(*((uint8 *)pointer_7 + 4));
        if ((value_68 & 1) != 0) {
            vector_1 = (Vec128)mm_unpacklo_epi8(mm_insert_epi8(mm_cvtsi32_si128(*((uint8 *)pointer_7 + 5)), *((uint8 *)pointer_7 + 7), 1),
                                                mm_insert_epi8(vector_2, *((uint8 *)pointer_7 + 6), 1));
            vector_3 = mm_cvtepi32_ps(mm_cvtepi16_epi32((Vec128)vector_1));
            value_69 = 4;
        } else {
            vector_3 = mm_cvtepi32_ps(mm_cvtepi8_epi32(mm_insert_epi8(vector_2, *((uint8 *)pointer_7 + 5), 1)));
            value_69 = 3;
        }
        pointer_8 = (uint8 *)&pointer_7[value_69];
        vector_19 = vector_3;
        if ((value_68 & 8) != 0) {
            vector_5 = AS(Vec128, 0);
            vector_5.m128_f32[0] = (float)(int16)__ROL2__(*(uint16 *)pointer_8, 8) * *(float *)&stb_truetype_int_16c6f0;
            pointer_11 = pointer_8 + 2;
            vector_4 = AS(Vec128, 0);
            vector_4.m128_f32[0] = vector_5.m128_f32[0];
            inserted = mm_insert_ps(vector_1, vector_5, 29);
        } else if ((value_68 & 0x40) != 0) {
            vector_6 = AS(Vec128, 0);
            vector_6.m128_f32[0] = (float)(int16)__ROL2__(*(uint16 *)pointer_8, 8) * *(float *)&stb_truetype_int_16c6f0;
            vector_7 = AS(Vec128, 0);
            vector_7.m128_f32[0] = (float)(int16)__ROL2__(*((uint16 *)pointer_8 + 1), 8) * *(float *)&stb_truetype_int_16c6f0;
            inserted = mm_insert_ps((Vec128)(uint32)stb_truetype_int_16c6f0, vector_7, 29);
            pointer_11 = pointer_8 + 4;
            vector_4 = mm_blend_ps(vector_6, (Vec128)(*(int128 *)0x16C010LL), 14);
        } else if ((value_68 & 0x80u) != 0) {
            vector_4 = mm_mul_ps(mm_cvtepi32_ps(mm_cvtepi16_epi32(
                                     mm_or_si128(mm_insert_epi8(mm_cvtsi32_si128(pointer_8[1]), pointer_8[5], 2),
                                                 mm_slli_epi16(mm_insert_epi16(mm_cvtsi32_si128(*pointer_8), pointer_8[4], 1), 8u)))),
                                 (Vec128)stb_truetype_block_16bd60);
            inserted = mm_mul_ps(
                mm_cvtepi32_ps(mm_cvtepi16_epi32(mm_or_si128(mm_insert_epi16(mm_cvtsi32_si128(pointer_8[3]), pointer_8[7], 1),
                                                             mm_insert_epi16(mm_cvtsi32_si128(pointer_8[2] << 8), pointer_8[6] << 8, 1)))),
                (Vec128)stb_truetype_block_16bd60);
            pointer_11 = pointer_8 + 8;
        } else {
            pointer_11 = pointer_8;
            vector_4 = (Vec128)(uint32)int_16c594;
            inserted = (Vec128)block_16c170;
        }
        value_70 = *(uint8 *)pointer_7;
        value_71 = (uint16)__ROL2__(pointer_7[1], 8);
        vector_17 = inserted;
        vector_18 = vector_4;
        vector_1 = mm_sqrt_ps(mm_add_ps(mm_mul_ps(vector_4, vector_4), mm_mul_ps(inserted, inserted)));
        vector_8 = (Vec128)mm_slli_epi32(mm_shuffle_epi32(mm_cvtsi32_si128((value_70 & 0x18) == 8), 80), 0x1Fu);
        vector_16 = mm_blendv_ps((Vec128)block_16b8d0, vector_1, vector_8);
        stbtt_GetGlyphShape_2 =
            ((int64 (*)())stbtt_GetGlyphShape)(value_1, value_71, (uint64 *)&wide_1, *(double *)vector_8.m128_u64, vector_1);
        if (stbtt_GetGlyphShape_2 > 0)
            break;
        value_2 = value_67;
        value_65 = value_66;
    LABEL_82:
        pointer_7 = pointer_11;
        if ((value_68 & 0x20) == 0)
            goto LABEL_83;
    }
    stbtt_GetGlyphShape_3 = stbtt_GetGlyphShape_2;
    LOW32(value_78) = value_68;
    vector_9 = (Vec128)mm_movedup_pd((Vec128)mm_mul_ps(vector_19, vector_16));
    value_72 = wide_1;
    vector_10 = mm_shuffle_ps(vector_18, vector_17, 0);
    vector_1 = mm_shuffle_ps(vector_10, vector_10, 216);
    vector_11 = mm_shuffle_ps(vector_18, vector_17, 85);
    vector_12 = mm_shuffle_ps(vector_11, vector_11, 216);
    value_73 = 14LL * (uint32)stbtt_GetGlyphShape_2;
    value_74 = 0;
    do {
        vector_13 = mm_cvtepi32_ps(
            mm_cvtepi16_epi32(mm_insert_epi16(mm_cvtsi32_si128(AT(uint16, value_72, value_74)), *(uint16 *)(value_72 + value_74 + 4), 1)));
        vector_14 = mm_cvtepi32_ps(mm_cvtepi16_epi32(
            mm_insert_epi16(mm_cvtsi32_si128(*(uint16 *)(value_72 + value_74 + 2)), *(uint16 *)(value_72 + value_74 + 6), 1)));
        vector_15 = mm_cvttps_epi32(mm_add_ps(mm_add_ps(mm_mul_ps(mm_unpacklo_ps(vector_14, vector_14), vector_12),
                                                        mm_mul_ps(mm_unpacklo_ps(vector_13, vector_13), vector_1)),
                                              vector_9));
        AT(uint64, value_72, value_74) = mm_packs_epi32(vector_15, vector_15).m128i_u64[0];
        value_74 += 14;
    } while (value_73 != value_74);
    value_2 = value_67 + stbtt_GetGlyphShape_3;
    malloc_4 = malloc(14LL * (int)value_2);
    if (malloc_4) {
        vector_19.m128_u64[0] = malloc_4;
        if (value_67 > 0 && value_66) {
            vector_18.m128_u64[0] = value_66;
            memcpy_import();
            memcpy_import();
        } else {
            memcpy_import();
            if (!value_66) {
            LABEL_81:
                free();
                value_65 = vector_19.m128_u64[0];
                value_66 = vector_19.m128_u64[0];
                value_67 = value_2;
                value_1 = value_80;
                LOW8(value_68) = value_78;
                goto LABEL_82;
            }
        }
        free();
        goto LABEL_81;
    }
    if (value_66)
        free();
    free();
    return 0;
}

// Probably: adds edge data when a new outline point differs from the last.
uint32 *add_outline_segment(uint32 **pointer_1, double amount_1, double amount_2) {
    float amount_3, amount_4;
    int value_1, value_15, value_16;
    uint64 value_2, value_3, value_5, value_8, value_9;
    int64 value_4, value_6, value_7, array_28b, value_10, value_11, value_12, value_13, value_14;
    int128 wide_1;
    int16 value_17, value_18;
    uint32 *result;
    float *pointer_2;
    uint32 *pointer_3;

    // Never set in the original either: leftovers of the registers.
    value_15 = 0;
    value_16 = 0;
    value_17 = 0;
    value_18 = 0;
    result = *pointer_1;
    pointer_2 = (float *)pointer_1[1];
    amount_3 = *(float *)*pointer_1;
    amount_4 = *pointer_2;
    if (amount_3 == *(float *)&amount_1 && amount_4 == *(float *)&amount_2)
        goto LABEL_19;
    pointer_3 = pointer_1[2];
    value_1 = *pointer_1[3];
    value_2 = *((uint64 *)pointer_3 + 7);
    value_3 = *((uint64 *)pointer_3 + 8);
    if (value_2 < value_3) {
        *(float *)value_2 = amount_3;
        AT(float, value_2, 4) = amount_4;
        AT(uint32, value_2, 8) = LOW32(amount_1);
        AT(uint32, value_2, 12) = LOW32(amount_2);
        AT(uint64, value_2, 16) = 0x100000000LL;
        AT(uint32, value_2, 24) = value_1;
        value_4 = value_2 + 28;
    LABEL_18:
        *((uint64 *)pointer_3 + 7) = value_4;
        result = *pointer_1;
        pointer_2 = (float *)pointer_1[1];
    LABEL_19:
        *result = LOW32(amount_1);
        *pointer_2 = *(float *)&amount_2;
        return result;
    }
    value_5 = 0x924924924924924LL;
    value_6 = *((uint64 *)pointer_3 + 6);
    value_7 = 0x6DB6DB6DB6DB6DB7LL * ((int64)(value_2 - value_6) >> 2);
    value_8 = value_7 + 1;
    if ((uint64)(value_7 + 1) <= 0x924924924924924LL) {
        value_9 = 0x6DB6DB6DB6DB6DB7LL * ((int64)(value_3 - value_6) >> 2);
        if (2 * value_9 > value_8)
            value_8 = 2 * value_9;
        if (value_9 < 0x492492492492492LL)
            value_5 = value_8;
        if (value_5) {
            array_28b = allocate_array_28b((int64)(pointer_3 + 16), value_5);
        } else {
            array_28b = 0;
            value_10 = 0;
        }
        value_11 = array_28b + 28 * value_7;
        value_12 = 27 * value_10 + array_28b + value_10;
        value_4 = value_11 + 28;
        *(float *)value_11 = amount_3;
        AT(float, value_11, 4) = amount_4;
        AT(uint32, value_11, 8) = LOW32(amount_1);
        AT(uint32, value_11, 12) = LOW32(amount_2);
        AT(uint64, value_11, 16) = 0x100000000LL;
        AT(uint32, value_11, 24) = value_1;
        value_13 = *((uint64 *)pointer_3 + 6);
        value_14 = *((uint64 *)pointer_3 + 7);
        if (value_14 != value_13) {
            do {
                wide_1 = *(uint128 *)(value_14 - 28);
                *(uint128 *)(value_11 - 16) = *(uint128 *)(value_14 - 16);
                *(uint128 *)(value_11 - 28) = wide_1;
                value_11 -= 28;
                value_14 -= 28;
            } while (value_14 != value_13);
            value_14 = *((uint64 *)pointer_3 + 6);
        }
        *((uint64 *)pointer_3 + 6) = value_11;
        *((uint64 *)pointer_3 + 7) = value_4;
        *((uint64 *)pointer_3 + 8) = value_12;
        if (value_14)
            operator_delete();
        goto LABEL_18;
    }
    throw_vector_length_error_28b();
    return (uint32 *)stbtt__close_shape((int64)(pointer_3 + 12), 0x924924924924924LL, value_15, value_16, value_17, value_18);
}

// Finishes a contour with the closing vertices.
int64 stbtt__close_shape(int64 arg_1, int64 arg_2, int arg_3, int arg_4, int16 arg_5, int16 arg_6) {
    int value_1, a5a, a6a, value_6, value_7;
    int16 value_2;
    int64 value_3, value_4, value_5;
    int16 *pointer_1;
    uint8 *pointer_2;

    value_1 = arg_2;
    if (arg_4) {
        value_2 = a6a;
        if (arg_3) {
            value_1 = arg_2 + 1;
            value_3 = 14LL * (int)arg_2;
            *(uint8 *)(arg_1 + value_3 + 12) = 3;
            AT(uint16, arg_1, value_3) = (uint32)(value_6 + a5a) >> 1;
            *(uint16 *)(arg_1 + value_3 + 2) = (uint32)(value_7 + a6a) >> 1;
            *(uint16 *)(arg_1 + value_3 + 4) = value_6;
            *(uint16 *)(arg_1 + value_3 + 6) = value_7;
        }
        arg_2 = value_1;
        value_4 = 14LL * value_1;
        *(uint8 *)(arg_1 + value_4 + 12) = 3;
        AT(uint16, arg_1, value_4) = arg_5;
        *(uint16 *)(arg_1 + value_4 + 2) = arg_6;
        *(uint16 *)(arg_1 + value_4 + 4) = a5a;
    } else {
        arg_2 = (int)arg_2;
        value_5 = 14LL * (int)arg_2;
        pointer_1 = (int16 *)(arg_1 + value_5);
        pointer_2 = (uint8 *)(arg_1 + value_5 + 12);
        if (arg_3) {
            *pointer_2 = 3;
            *pointer_1 = arg_5;
            *(uint16 *)(arg_1 + value_5 + 2) = arg_6;
            *(uint16 *)(arg_1 + value_5 + 4) = value_6;
            value_2 = value_7;
        } else {
            *pointer_2 = 2;
            *pointer_1 = arg_5;
            *(uint16 *)(arg_1 + value_5 + 2) = arg_6;
            *(uint16 *)(arg_1 + value_5 + 4) = 0;
            value_2 = 0;
        }
    }
    *(uint16 *)(arg_1 + 14 * arg_2 + 6) = value_2;
    return (uint32)(value_1 + 1);
}

// Reads a font file's tables and prepares the font information.
#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/modhost/stb_truetype.s.
char stbtt_InitFont(int arg_1, uint8 *_RSI) {
    uint32 value_1, value_4, value_6, value_7, value_11, value_14, value_17, value_20, value_23, value_26, value_33, value_35, value_36,
        value_37;
    uint32 value_39, value_42, value_45, value_56, value_57, value_59, value_60, value_61, value_68, value_69, value_70, value_85, value_89,
        value_102;
    uint32 value_103, value_107, value_109, value_110, value_111, value_112, value_113, value_114;
    int64 value_2, value_8, value_10, value_13, value_16, value_19, value_22, value_25, value_28, value_30, value_32, value_38,
        stbtt_cff_get_index, value_41;
    int64 value_43, stbtt_cff_get_index_3, stbtt_get_subrs, value_48, value_51, stbtt_cff_get_index_4, value_52, value_54, value_58,
        value_71, stbtt_cff_get_index_5;
    int64 value_72, stbtt_cff_get_index_6, value_73, stbtt_get_subrs_2, value_74, stbtt_cff_get_index_7, value_75, value_76, value_77,
        operator_new_2, stbtt_get_subrs_3, value_82, value_83, value_87;
    int64 operator_new_3, value_90, value_91, value_93, value_94, value_95, value_96, stbtt_cff_get_index_8, value_97, value_98,
        stbtt_cff_get_index_9, stbtt_get_subrs_4, stbtt_cff_get_index_10;
    int64 value_108;
    int value_3, value_5, value_9, value_12, value_15, value_18, value_21, value_24, value_27, value_29, value_31, value_34, value_40,
        value_44;
    int value_49, value_62, value_65, value_66, value_67, value_81, value_84, value_86, value_92, value_99, value_100, value_101, value_105,
        value_106;
    uint64 value_46, value_47, value_50, value_63, value_64, value_78, value_79, value_80, value_88, value_104;
    bool value_53;
    char value_55;
    float amount_1, amount_2, amount_3, amount_4, amount_5;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;
    uint8 *pointer_1;
    uint8 *pointer_2;
    uint8 *stbtt_cff_get_index_2;
    uint8 *pointer_3;
    uint64 *pointer_4;
    uint8 *pointer_5;
    uint8 *stbtt_cff_index_get;
    uint8 *pointer_6;
    float buffer_1[3];
    uint8 *pointer_7;
    uint8 *pointer_8;
    uint8 *pointer_9;

    // Never set in the original either: leftovers of the registers.
    value_46 = 0;
    value_48 = 0;
    value_1 = *_RSI;
    value_2 = 0xFFFFFFFFLL;
    if (value_1 <= 0x4E) {
        if (*_RSI) {
            if (value_1 != 49)
                goto LABEL_31;
            if (!_RSI[1]) {
            LABEL_15:
                if (!_RSI[2] && !_RSI[3]) {
                    value_2 = 0;
                    goto LABEL_31;
                }
            }
        } else if (_RSI[1] == 1) {
            goto LABEL_15;
        }
    LABEL_30:
        value_2 = 0xFFFFFFFFLL;
        goto LABEL_31;
    }
    if (value_1 == 79) {
        if (_RSI[1] != 84)
            goto LABEL_30;
        if (_RSI[2] != 84)
            goto LABEL_30;
        value_2 = 0;
        if (_RSI[3] != 79)
            goto LABEL_30;
    } else {
        if (value_1 != 116)
            goto LABEL_31;
        value_3 = _RSI[1];
        switch (value_3) {
        case 'r':
            if (_RSI[2] != 117)
                goto LABEL_30;
            value_2 = 0;
            if (_RSI[3] != 101)
                goto LABEL_30;
            break;
        case 't':
            if (_RSI[2] == 99 && _RSI[3] == 102) {
                value_4 = swap_bytes32(*((uint32 *)_RSI + 1));
                if ((value_4 == (uint32)0x20000LL || value_4 == (uint32)0x10000LL) && (int)swap_bytes32(*((uint32 *)_RSI + 2)) > 0)
                    value_2 = swap_bytes32(*((uint32 *)_RSI + 3));
            }
            break;
        case 'y':
            if (_RSI[2] != 112)
                goto LABEL_30;
            value_2 = 0;
            if (_RSI[3] != 49)
                goto LABEL_30;
            break;
        }
    }
LABEL_31:
    value_5 = value_2 + 12;
    value_6 = 0;
    value_93 = value_2;
    value_108 = (uint32)value_2;
    __asm { movbe   ax, [rsi+rax+4] }
    value_7 = _AX;
    if (_AX) {
        value_8 = _AX;
        value_9 = value_2 + 12;
        value_10 = _AX;
        do {
            if (_RSI[value_9] == 99 && _RSI[value_9 + 1] == 109 && _RSI[value_9 + 2] == 97 && _RSI[value_9 + 3] == 112) {
                value_11 = swap_bytes32(*(uint32 *)&_RSI[value_9 + 8]);
                goto LABEL_40;
            }
            value_9 += 16;
            --value_10;
        } while (value_10);
        value_11 = 0;
    LABEL_40:
        value_12 = value_2 + 12;
        value_13 = _AX;
        do {
            if (_RSI[value_12] == 108 && _RSI[value_12 + 1] == 111 && _RSI[value_12 + 2] == 99 && _RSI[value_12 + 3] == 97) {
                value_14 = swap_bytes32(*(uint32 *)&_RSI[value_12 + 8]);
                goto LABEL_48;
            }
            value_12 += 16;
            --value_13;
        } while (value_13);
        value_14 = 0;
    LABEL_48:
        value_15 = value_2 + 12;
        value_16 = _AX;
        do {
            if (_RSI[value_15] == 104 && _RSI[value_15 + 1] == 101 && _RSI[value_15 + 2] == 97 && _RSI[value_15 + 3] == 100) {
                value_17 = swap_bytes32(*(uint32 *)&_RSI[value_15 + 8]);
                goto LABEL_56;
            }
            value_15 += 16;
            --value_16;
        } while (value_16);
        value_17 = 0;
    LABEL_56:
        value_18 = value_2 + 12;
        value_19 = _AX;
        do {
            if (_RSI[value_18] == 103 && _RSI[value_18 + 1] == 108 && _RSI[value_18 + 2] == 121 && _RSI[value_18 + 3] == 102) {
                value_20 = swap_bytes32(*(uint32 *)&_RSI[value_18 + 8]);
                goto LABEL_64;
            }
            value_18 += 16;
            --value_19;
        } while (value_19);
        value_20 = 0;
    LABEL_64:
        value_21 = value_2 + 12;
        value_22 = _AX;
        do {
            if (_RSI[value_21] == 104 && _RSI[value_21 + 1] == 104 && _RSI[value_21 + 2] == 101 && _RSI[value_21 + 3] == 97) {
                value_23 = swap_bytes32(*(uint32 *)&_RSI[value_21 + 8]);
                goto LABEL_72;
            }
            value_21 += 16;
            --value_22;
        } while (value_22);
        value_23 = 0;
    LABEL_72:
        value_24 = value_2 + 12;
        value_25 = _AX;
        do {
            if (_RSI[value_24] == 104 && _RSI[value_24 + 1] == 109 && _RSI[value_24 + 2] == 116 && _RSI[value_24 + 3] == 120) {
                value_26 = swap_bytes32(*(uint32 *)&_RSI[value_24 + 8]);
                goto LABEL_80;
            }
            value_24 += 16;
            --value_25;
        } while (value_25);
        value_26 = 0;
    LABEL_80:
        value_27 = value_5;
        value_28 = _AX;
        do {
            if (_RSI[value_27] == 118 && _RSI[value_27 + 1] == 104 && _RSI[value_27 + 2] == 101 && _RSI[value_27 + 3] == 97) {
                value_109 = swap_bytes32(*(uint32 *)&_RSI[value_27 + 8]);
                goto LABEL_88;
            }
            value_27 += 16;
            --value_28;
        } while (value_28);
        value_109 = 0;
    LABEL_88:
        value_29 = value_5;
        value_30 = _AX;
        do {
            if (_RSI[value_29] == 118 && _RSI[value_29 + 1] == 109 && _RSI[value_29 + 2] == 116 && _RSI[value_29 + 3] == 120) {
                value_110 = swap_bytes32(*(uint32 *)&_RSI[value_29 + 8]);
                goto LABEL_96;
            }
            value_29 += 16;
            --value_30;
        } while (value_30);
        value_110 = 0;
    LABEL_96:
        value_31 = value_5;
        value_32 = _AX;
        do {
            if (_RSI[value_31] == 107 && _RSI[value_31 + 1] == 101 && _RSI[value_31 + 2] == 114 && _RSI[value_31 + 3] == 110) {
                value_111 = swap_bytes32(*(uint32 *)&_RSI[value_31 + 8]);
                goto LABEL_104;
            }
            value_31 += 16;
            --value_32;
        } while (value_32);
        value_111 = 0;
    LABEL_104:
        value_33 = value_23;
        value_34 = value_5;
        value_6 = 0;
        while (_RSI[value_34] != 71 || _RSI[value_34 + 1] != 80 || _RSI[value_34 + 2] != 79 || _RSI[value_34 + 3] != 83) {
            value_34 += 16;
            if (!--value_8)
                goto LABEL_111;
        }
        value_6 = swap_bytes32(*(uint32 *)&_RSI[value_34 + 8]);
    LABEL_111:
        value_35 = value_26;
        value_36 = value_14;
    } else {
        value_111 = 0;
        value_109 = 0;
        value_33 = 0;
        value_17 = 0;
        value_11 = 0;
        value_36 = 0;
        value_20 = 0;
        value_35 = 0;
        value_110 = 0;
    }
    LOW8(_RAX) = 0;
    if (!value_11 || !value_17 || !value_33 || !value_35)
        return (char)_RAX;
    value_105 = arg_1;
    if (!value_20) {
        value_99 = 2;
        value_100 = 0;
        value_101 = 0;
        value_102 = 0;
        if (!value_7)
            goto LABEL_165;
        value_43 = value_7;
        value_44 = value_5;
        while (_RSI[value_44] != 67 || _RSI[value_44 + 1] != 70 || _RSI[value_44 + 2] != 70 || _RSI[value_44 + 3] != 32) {
            value_44 += 16;
            if (!--value_43)
                goto LABEL_165;
        }
        value_45 = swap_bytes32(*(uint32 *)&_RSI[value_44 + 8]);
        if (!value_45)
            goto LABEL_165;
        pointer_9 = _RSI;
        value_112 = value_6;
        value_107 = value_36;
        value_114 = value_33;
        value_113 = value_35;
        pointer_7 = &_RSI[value_45];
        value_104 = 0x2000000000000000LL;
        pointer_6 = pointer_7;
        LOW32(value_104) = pointer_7[2];
        stbtt__cff_get_index_125900((int64 *)&pointer_7);
        stbtt_cff_get_index_2 = (uint8 *)stbtt__cff_get_index_125900((int64 *)&pointer_7);
        stbtt_cff_index_get = stbtt__cff_index_get_125a80(stbtt_cff_get_index_2, value_46, 0);
        stbtt__cff_get_index_125900((int64 *)&pointer_7);
        stbtt_cff_get_index_3 = stbtt__cff_get_index_125900((int64 *)&pointer_7);
        stbtt_cff_get_index_9 = stbtt_cff_get_index_3;
        stbtt__dict_get_ints_125c30((int64 *)&stbtt_cff_index_get, 17, 1u, &value_100);
        stbtt__dict_get_ints_125c30((int64 *)&stbtt_cff_index_get, 262, 1u, &value_99);
        stbtt__dict_get_ints_125c30((int64 *)&stbtt_cff_index_get, 292, 1u, &value_101);
        stbtt__dict_get_ints_125c30((int64 *)&stbtt_cff_index_get, 293, 1u, &value_102);
        value_47 = value_104;
        stbtt_get_subrs = stbtt__get_subrs_125e50(pointer_7, value_104, stbtt_cff_index_get, value_90);
        if (value_99 != 2 || (value_49 = value_100) == 0) {
        LABEL_165:
            LOW8(_RAX) = 0;
            return (char)_RAX;
        }
        value_50 = HIGH32(value_47);
        if (value_101) {
            value_51 = value_102;
            if (!value_102)
                goto LABEL_165;
            LOW32(stbtt_cff_get_index_10) = value_100;
            value_96 = value_48;
            stbtt_get_subrs_4 = stbtt_get_subrs;
            if (value_101 < 0 || value_101 > (int)value_50)
                goto LABEL_191;
            LOW32(value_104) = value_101;
            stbtt_cff_get_index_4 = stbtt__cff_get_index_125900((int64 *)&pointer_7);
            LOW32(value_50) = HIGH32(value_104);
            stbtt_cff_get_index_8 = stbtt_cff_get_index_4;
            value_52 = (uint32)(HIGH32(value_104) - value_51);
            LOW8(stbtt_cff_get_index_4) = HIGH_INT32(value_104) < (int)value_51;
            value_53 = (int)(value_51 | (HIGH32(value_104) - value_51)) < 0;
            pointer_3 = &pointer_7[value_51];
            value_54 = value_52 << 32;
            value_55 = stbtt_cff_get_index_4 | value_53;
            if (value_55)
                value_54 = 0;
            value_98 = value_54;
            value_49 = stbtt_cff_get_index_10;
            if (value_55)
                pointer_3 = 0;
        } else {
            stbtt_get_subrs_4 = stbtt_get_subrs;
            value_96 = value_48;
            pointer_3 = 0;
            stbtt_cff_get_index_8 = 0;
            value_97 = 0;
            value_98 = 0;
        }
        pointer_8 = pointer_3;
        if (value_49 >= 0 && (int)value_50 >= value_49) {
            LOW32(value_104) = value_49;
            stbtt_cff_get_index_10 = stbtt__cff_get_index_125900((int64 *)&pointer_7);
            _RAX = value_108;
            _RSI = pointer_9;
            LOW32(value_108) = value_17;
            value_37 = 0;
            value_36 = value_107;
            value_33 = value_114;
            value_35 = value_113;
            stbtt_cff_get_index = stbtt_cff_get_index_9;
            pointer_1 = pointer_8;
            value_38 = 0x2000000000000000LL;
            __asm { movbe   ax, [rsi+rax+4] }
            value_7 = (uint16)_RAX;
            _RAX = pointer_6;
            goto LABEL_119;
        }
    LABEL_191:
        call_abort();
    }
    value_112 = value_6;
    LOW32(value_108) = value_17;
    value_37 = value_20;
    _RAX = 0;
    value_38 = 0;
    pointer_1 = 0;
    value_94 = 0;
    stbtt_cff_get_index_10 = 0;
    stbtt_get_subrs_4 = 0;
    value_95 = 0;
    stbtt_cff_get_index = 0;
    value_96 = 0;
    stbtt_cff_get_index_8 = 0;
    value_97 = 0;
    value_98 = 0;
    if (!value_36)
        return (char)_RAX;
LABEL_119:
    stbtt_cff_get_index_9 = stbtt_cff_get_index;
    value_106 = 0xFFFF;
    value_91 = value_38;
    if (value_7) {
        pointer_2 = pointer_1;
        value_39 = value_37;
        value_40 = value_108;
        value_41 = value_7;
        while (_RSI[value_5] != 109 || _RSI[value_5 + 1] != 97 || _RSI[value_5 + 2] != 120 || _RSI[value_5 + 3] != 112) {
            value_5 += 16;
            if (!--value_41)
                goto LABEL_148;
        }
        value_42 = swap_bytes32(*(uint32 *)&_RSI[value_5 + 8]);
        _RCX = value_42;
        if (value_42) {
            __asm { movbe   cx, [rsi+rcx+4] }
            value_106 = _CX;
        }
    } else {
        pointer_2 = pointer_1;
        value_39 = value_37;
        value_40 = value_108;
    }
LABEL_148:
    _RCX = value_11;
    value_56 = 0;
    __asm { movbe   cx, [rsi+rcx+2] }
    if (!_CX) goto LABEL_165;
    value_57 = value_112;
    pointer_6 = _RAX;
    value_113 = value_35;
    LOW32(_RAX) = value_11 + 4;
    value_114 = value_33;
    value_58 = _CX;
    value_59 = 0;
    do {
        _RAX = (uint8 *)(uint32)_RAX;
        _R8W = __builtin_bswap16(*(uint16 *)((char *)&rax + _RSI * 1 + 0));
        if (!_R8) {
        LABEL_150:
            value_56 = value_11 + swap_bytes32(*(uint32 *)&_RSI[(uint32)_RAX + 4]);
            goto LABEL_151;
        }
        if (_R8 == 3) {
            __asm { movbe   r8w, [rsi+rax+2] }
            if (_R8) {
                if (_R8 == 10 || _R8 == 1)
                    goto LABEL_150;
            }
            else {
                value_59 = value_11 + swap_bytes32(*(uint32 *)&_RSI[(uint32)_RAX + 4]);
            }
        }
    LABEL_151:
        LOW32(_RAX) = (uint32)_RAX + 8;
        --value_58;
    } while (value_58);
    if (!value_56) {
        value_56 = value_59;
        if (!value_59)
            goto LABEL_165;
    }
    _RAX = value_40;
    amount_1 = *(float *)&int_16c594;
    value_103 = value_39;
    __asm
        {
    movbe   bx, [rsi+rax+32h]
    movbe   ax, [rsi+rax+12h]
        }
    amount_2 = (float)_AX;
    if (*((uint8 *)&pointer_1bd4d0 + 4293963232LL) == 1) {
        value_60 = value_114;
        value_61 = value_113;
        value_62 = value_105;
        pointer_4 = (uint64 *)*(&pointer_1bd4d0 + 536745403);
    } else {
        pointer_9 = _RSI;
        value_89 = value_36;
        pointer_8 = pointer_2;
        buffer_1[0] = (float)_AX;
        operator_new_3 = operator_new(24);
        amount_1 = *(float *)&int_16c594;
        pointer_2 = pointer_8;
        value_57 = value_112;
        value_62 = value_105;
        _RSI = pointer_9;
        value_60 = value_114;
        value_61 = value_113;
        value_36 = value_89;
        pointer_4 = (uint64 *)operator_new_3;
        AT(uint64, operator_new_3, 16) = 0;
        *((uint8 *)&pointer_1bd4d0 + 4293963232LL) = 1;
        *(uint128 *)operator_new_3 = 0u;
        amount_2 = buffer_1[0];
        *(&pointer_1bd4d0 + 536745403) = (uint8 *)operator_new_3;
    }
    amount_4 = amount_1 / amount_2;
    amount_3 = amount_1 / amount_2;
    value_63 = pointer_4[1];
    value_64 = pointer_4[2];
    if (value_63 >= value_64) {
        value_78 = *pointer_4;
        value_92 = _BX;
        *(uint64 *)buffer_1 = pointer_4;
        value_79 = 0xD37A6F4DE9BD37A7LL * ((int64)(value_63 - value_78) >> 3) + 1;
        if (value_79 > 0x1642C8590B21642LL)
            throw_length_error_127580();
        pointer_8 = pointer_2;
        value_80 = 0xD37A6F4DE9BD37A7LL * ((int64)(value_64 - value_78) >> 3);
        if (2 * value_80 > value_79)
            value_79 = 2 * value_80;
        if (value_80 >= 0xB21642C8590B21LL)
            value_79 = 0x1642C8590B21642LL;
        if (value_79) {
            amount_5 = amount_4;
            value_107 = value_36;
            value_112 = value_57;
            pointer_9 = _RSI;
            if (value_79 > 0x1642C8590B21642LL) {
                throw_bad_array_new_length();
                BUG();
            }
            operator_new_2 = operator_new(184 * value_79);
            amount_3 = amount_5;
            _RSI = pointer_9;
            value_62 = value_105;
            value_81 = value_93;
            value_57 = value_112;
            value_36 = value_107;
            value_60 = value_114;
            stbtt_get_subrs_3 = stbtt_get_subrs_4;
        } else {
            value_81 = value_93;
            stbtt_get_subrs_3 = stbtt_get_subrs_4;
            operator_new_2 = 0;
        }
        value_82 = 8 * ((int64)(value_63 - value_78) >> 3);
        AT(uint32, operator_new_2, value_82) = value_62;
        *(uint64 *)(operator_new_2 + value_82 + 4) = 0;
        *(uint32 *)(operator_new_2 + value_82 + 12) = 0;
        *(uint64 *)(operator_new_2 + value_82 + 16) = _RSI;
        *(uint32 *)(operator_new_2 + value_82 + 24) = value_81;
        value_83 = operator_new_2 + value_82;
        value_77 = operator_new_2 + value_82 + 184;
        *(uint32 *)(operator_new_2 + value_82 + 28) = value_106;
        value_84 = value_108;
        *(uint32 *)(operator_new_2 + value_82 + 32) = value_36;
        *(uint32 *)(operator_new_2 + value_82 + 36) = value_84;
        *(uint32 *)(operator_new_2 + value_82 + 40) = value_103;
        value_85 = value_113;
        *(uint32 *)(operator_new_2 + value_82 + 44) = value_60;
        *(uint32 *)(operator_new_2 + value_82 + 48) = value_85;
        *(uint32 *)(operator_new_2 + value_82 + 52) = value_109;
        *(uint32 *)(operator_new_2 + value_82 + 56) = value_110;
        *(uint32 *)(operator_new_2 + value_82 + 60) = value_111;
        value_86 = value_92;
        *(uint32 *)(operator_new_2 + value_82 + 64) = value_57;
        *(uint32 *)(operator_new_2 + value_82 + 68) = -1;
        *(uint32 *)(operator_new_2 + value_82 + 72) = value_56;
        *(uint32 *)(operator_new_2 + value_82 + 76) = value_86;
        *(uint64 *)(operator_new_2 + value_82 + 80) = pointer_6;
        *(uint64 *)(operator_new_2 + value_82 + 88) = value_91;
        *(uint64 *)(operator_new_2 + value_82 + 96) = stbtt_cff_get_index_10;
        *(uint64 *)(operator_new_2 + value_82 + 104) = value_95;
        *(uint64 *)(operator_new_2 + value_82 + 112) = stbtt_cff_get_index_9;
        *(uint64 *)(operator_new_2 + value_82 + 120) = value_94;
        value_87 = value_96;
        *(uint64 *)(operator_new_2 + value_82 + 128) = stbtt_get_subrs_3;
        *(uint64 *)(operator_new_2 + value_82 + 136) = value_87;
        *(uint64 *)(operator_new_2 + value_82 + 144) = stbtt_cff_get_index_8;
        *(uint64 *)(operator_new_2 + value_82 + 152) = value_97;
        *(uint64 *)(operator_new_2 + value_82 + 160) = pointer_8;
        *(uint64 *)(operator_new_2 + value_82 + 168) = value_98;
        *(float *)(operator_new_2 + value_82 + 176) = amount_3;
        *(uint32 *)(operator_new_2 + value_82 + 180) = 0;
        value_88 = operator_new_2 + 184 * value_79;
        if (value_63 == value_78) {
            pointer_4 = *(uint64 **)buffer_1;
        } else {
            pointer_4 = *(uint64 **)buffer_1;
            do {
                wide_1 = *(uint128 *)(value_63 - 32 + 16);
                *(uint128 *)(value_83 - 32) = *(uint128 *)(value_63 - 32);
                *(uint128 *)(value_83 - 32 + 16) = wide_1;
                wide_2 = *(uint128 *)(value_63 - 56 + 16);
                *(uint128 *)(value_83 - 56) = *(uint128 *)(value_63 - 56);
                *(uint128 *)(value_83 - 56 + 16) = wide_2;
                wide_4 = *(uint128 *)(value_63 - 184 + 16);
                wide_3 = *(uint128 *)(value_63 - 184);
                wide_6 = *(uint128 *)(value_63 - 152 + 16);
                wide_5 = *(uint128 *)(value_63 - 152);
                wide_8 = *(uint128 *)(value_63 - 120 + 16);
                wide_7 = *(uint128 *)(value_63 - 120);
                wide_10 = *(uint128 *)(value_63 - 88 + 16);
                wide_9 = *(uint128 *)(value_63 - 88);
                value_63 -= 184LL;
                *(uint128 *)(value_83 - 88) = wide_9;
                *(uint128 *)(value_83 - 88 + 16) = wide_10;
                *(uint128 *)(value_83 - 120) = wide_7;
                *(uint128 *)(value_83 - 120 + 16) = wide_8;
                *(uint128 *)(value_83 - 152) = wide_5;
                *(uint128 *)(value_83 - 152 + 16) = wide_6;
                *(uint128 *)(value_83 - 184) = wide_3;
                *(uint128 *)(value_83 - 184 + 16) = wide_4;
                value_83 -= 184;
            } while (value_63 != value_78);
            value_63 = *pointer_4;
        }
        *pointer_4 = value_83;
        pointer_4[1] = value_77;
        pointer_4[2] = value_88;
        if (value_63)
            operator_delete();
    } else {
        value_65 = value_93;
        value_66 = value_106;
        *(uint32 *)value_63 = value_62;
        AT(uint64, value_63, 4) = 0;
        AT(uint32, value_63, 12) = 0;
        AT(uint64, value_63, 16) = _RSI;
        value_67 = value_108;
        AT(uint32, value_63, 24) = value_65;
        AT(uint32, value_63, 28) = value_66;
        value_68 = value_103;
        AT(uint32, value_63, 32) = value_36;
        AT(uint32, value_63, 36) = value_67;
        value_69 = value_111;
        AT(uint32, value_63, 40) = value_68;
        AT(uint32, value_63, 44) = value_60;
        AT(uint32, value_63, 48) = value_61;
        value_70 = value_110;
        AT(uint32, value_63, 52) = value_109;
        AT(uint32, value_63, 56) = value_70;
        pointer_5 = pointer_6;
        AT(uint32, value_63, 60) = value_69;
        AT(uint32, value_63, 64) = value_57;
        AT(uint32, value_63, 68) = -1;
        AT(uint32, value_63, 72) = value_56;
        AT(uint32, value_63, 76) = _BX;
        value_71 = value_91;
        AT(uint64, value_63, 80) = pointer_5;
        stbtt_cff_get_index_5 = stbtt_cff_get_index_10;
        AT(uint64, value_63, 88) = value_71;
        value_72 = value_95;
        AT(uint64, value_63, 96) = stbtt_cff_get_index_5;
        stbtt_cff_get_index_6 = stbtt_cff_get_index_9;
        AT(uint64, value_63, 104) = value_72;
        value_73 = value_94;
        AT(uint64, value_63, 112) = stbtt_cff_get_index_6;
        stbtt_get_subrs_2 = stbtt_get_subrs_4;
        AT(uint64, value_63, 120) = value_73;
        value_74 = value_96;
        AT(uint64, value_63, 128) = stbtt_get_subrs_2;
        stbtt_cff_get_index_7 = stbtt_cff_get_index_8;
        AT(uint64, value_63, 136) = value_74;
        value_75 = value_97;
        AT(uint64, value_63, 144) = stbtt_cff_get_index_7;
        value_76 = value_98;
        AT(uint64, value_63, 152) = value_75;
        AT(uint64, value_63, 160) = pointer_2;
        AT(uint64, value_63, 168) = value_76;
        AT(float, value_63, 176) = amount_4;
        AT(uint32, value_63, 180) = 0;
        value_77 = value_63 + 184;
    }
    LOW8(_RAX) = 1;
    pointer_4[1] = value_77;
    return (char)_RAX;
}
#endif

// Reads a glyph's outline and produces its vertices.
#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/modhost/stb_truetype.s.
int64 stbtt_GetGlyphShape_124490(int64 arg_1, int64 arg_2, int64 *pointer_1, int64 arg_3, int64 arg_4, int64 arg_5, double amount_1,
                                 double amount_2) {
    Vec128 vector_1, vector_2, vector_3, vector_5, vector_6, vector_7, vector_8, vector_12, vector_13, vector_14, vector_29, vector_30,
        vector_31, vector_32;
    Vec128 vector_33, vector_34, vector_36, vector_37, vector_38, vector_39, vector_40;
    uint64 malloc_2, malloc_3, malloc_4, value_25, value_44, value_74, malloc_5, stbtt_GetGlyphShape_4, value_94, malloc_6, malloc_7;
    uint32 value_1, value_7, value_45, value_56, value_82, value_84, stbtt_GetGlyphShape_2, stbtt_GetGlyphShape_3, value_98;
    int value_2, value_5, value_10, value_11, value_16, value_19, value_23, value_24, value_28, value_29, value_30, value_35, value_36,
        value_37;
    int value_38, value_40, value_41, value_42, value_43, value_55, value_57, value_67, value_76, value_104;
    int64 value_3, value_4, value_8, value_9, value_12, value_15, value_17, value_18, value_20, value_21, value_22, value_26, value_27,
        value_31;
    int64 value_32, value_33, value_34, value_39, value_48, value_53, value_58, value_59, value_62, value_63, value_66, value_68, value_71,
        value_79;
    int64 value_80, value_83, value_85, value_86, value_87, value_88, value_89, value_90, value_91, value_92, value_93, value_96, value_99,
        value_102;
    int64 value_103, value_105, value_106;
    bool value_6, value_75;
    char value_13, value_47, value_51;
    uint8 value_14;
    int16 value_46, value_49, value_50, value_64, value_65, value_69, value_70, value_72, value_73, value_77, value_78, value_81, value_100,
        value_101;
    int32 value_52, value_54, value_60, value_61, value_95, value_97;
    Vec128 vector_4, vector_9, vector_10, vector_11, vector_35;
    Vec256 vector_15, vector_16, vector_17, vector_18, vector_19, vector_20, vector_21, vector_22, vector_25, vector_26;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11, wide_12, wide_13;
    Vec256 vector_23, vector_24, vector_27, vector_28;
    uint8 *pointer_2;
    uint8 *pointer_3;
    uint8 *pointer_4;
    uint16 *pointer_5;
    uint8 *pointer_6;
    uint16 *pointer_7;
    uint8 *pointer_8;
    uint8 *pointer_9;
    uint16 *pointer_10;
    uint16 *pointer_11;
    uint16 *pointer_12;
    int64 buffer_1[5];
    int64 *pointer_13;
    uint8 *pointer_14;

    // Never set in the original either: leftovers of the registers.
    memset_zero(vector_1);
    memset_zero(vector_15);
    memset_zero(vector_16);
    memset_zero(vector_17);
    if (AT(uint32, arg_1, 84)) {
        memset(buffer_1, 0, sizeof(buffer_1));
        value_102 = 0;
        wide_12 = 0u;
        wide_13 = 0u;
        LOW32(buffer_1[0]) = 1;
        wide_10 = 0u;
        wide_11 = 0u;
        if ((uint32)stbtt__run_charstring_1260f0((uint64 *)arg_1, arg_2, buffer_1)) {
            malloc_2 = malloc(14LL * SDWORD2(wide_13));
            *pointer_1 = malloc_2;
            *(uint64 *)&wide_12 = malloc_2;
            if ((uint32)stbtt__run_charstring_1260f0((uint64 *)arg_1, arg_2, &wide_10)) {
                value_1 = DWORD2(wide_12);
                if (DWORD2(wide_12) != DWORD2(wide_13))
                    call_abort();
                return value_1;
            }
        }
    LABEL_10:
        *pointer_1 = 0;
        return 0;
    }
    if (AT(uint32, arg_1, 20) <= (int)arg_2)
        goto LABEL_10;
    value_2 = AT(uint32, arg_1, 68);
    if (value_2 > 1)
        goto LABEL_10;
    value_3 = AT(uint64, arg_1, 8);
    value_4 = value_3 + AT(int, arg_1, 24);
    if (value_2) {
        value_5 = swap_bytes32(*(uint32 *)(value_4 + 4LL * (int)arg_2));
        if (value_5 == swap_bytes32(*(uint32 *)(value_4 + 4LL * (int)arg_2 + 4)))
            goto LABEL_10;
    } else {
        value_5 = (*(uint8 *)(value_4 + 2LL * (int)arg_2) << 9) + 2 * *(uint8 *)(value_4 + 2LL * (int)arg_2 + 1);
        if (value_5 == (*(uint8 *)(value_4 + 2LL * (int)arg_2 + 2) << 9) + 2 * *(uint8 *)(value_4 + 2LL * (int)arg_2 + 3))
            goto LABEL_10;
    }
    value_1 = 0;
    value_6 = AT(uint32, arg_1, 32) + value_5 < 0;
    value_7 = AT(uint32, arg_1, 32) + value_5;
    *pointer_1 = 0;
    if (value_6)
        return value_1;
    _R8 = value_3 + value_7;
    _AX = __builtin_bswap16(*(uint16 *)((char *)&rcx + _RAX * 1 + 0));
    if (_AX > 0) {
        value_8 = _R8;
        value_9 = 2 * (uint32)(uint16)_AX;
        pointer_2 = (uint8 *)*(uint8 *)(_R8 + value_9 + 9);
        value_10 = *(uint8 *)(_R8 + value_9 + 10);
        vector_40.m128_u64[0] = *(uint8 *)(_R8 + value_9 + 11);
        value_11 = *(uint8 *)(_R8 + value_9 + 8);
        pointer_14 = pointer_2;
        value_106 = (uint32)(value_11 << 8);
        vector_36.m128_u64[0] = (uint32)((uint32)pointer_2 + value_106);
        malloc_3 = malloc((uint32)(14 * ((uint32)pointer_2 + value_106 + value_9) + 14));
        if (!malloc_3)
            return value_1;
        value_12 = value_8 + value_9 + 10;
        malloc_7 = malloc_3;
        pointer_3 = pointer_14;
        pointer_13 = pointer_1;
        value_13 = 0;
        value_14 = 0;
        value_15 = value_9;
        value_103 = value_8 + 10;
        malloc_4 = malloc_3;
        _R13 = (char *)(value_12 + vector_40.m128_u64[0] + (uint32)(value_10 << 8) + 2);
        value_16 = (uint16)value_9;
        value_17 = 2LL * (uint16)value_9;
        value_18 = 16 * (uint32)(uint16)value_9 - value_17 + malloc_3 + 12;
        value_19 = value_106;
        value_20 = (uint32)(value_106 + (uint32)pointer_14);
        value_21 = (uint32)(16 * (value_106 + (uint32)pointer_14 + 1)) - (2 * value_20 + 2);
        value_22 = 0;
        do {
            if (value_14) {
                --value_14;
            } else {
                value_13 = *_R13;
                if ((*_R13 & 8) != 0) {
                    value_14 = _R13[1];
                    _R13 += 2;
                } else {
                    ++_R13;
                    value_14 = 0;
                }
            }
            AT(uint8, value_18, value_22) = value_13;
            value_22 += 14;
        } while (value_21 != value_22);
        value_23 = value_19;
        value_24 = 0;
        value_105 = value_15;
        value_25 = malloc_7 + (uint32)(16 * value_16) - value_17;
        value_26 = (uint32)(16 * (value_19 + (uint32)pointer_3 + 1)) - (2 * value_20 + 2);
        value_27 = 0;
        do {
            _R11D = *(uint8 *)(value_25 + value_27 + 12);
            if ((_R11D & 2) != 0) {
                value_28 = (uint8)*_R13;
                pointer_4 = pointer_3;
                ++_R13;
                value_29 = -value_28;
                if ((_R11D & 0x10) != 0)
                    value_29 = value_28;
                value_15 = value_105;
                value_24 += value_29;
                pointer_3 = pointer_4;
            } else if ((_R11D & 0x10) == 0) {
                __asm { movbe   r11w, [r13+0] }
                _R13 += 2;
                value_24 += _R11D;
            }
            AT(uint16, value_25, value_27) = value_24;
            value_27 += 14;
        } while (value_26 != value_27);
        value_30 = 0;
        value_31 = (uint32)(16 * value_16) - value_17;
        value_32 = (uint32)(16 * (value_23 + (uint32)pointer_3 + 1)) - (2 * value_20 + 2);
        value_33 = 0;
        value_34 = value_31 + malloc_7 + 12;
        do {
            _R8D = AT(uint8, value_34, value_33);
            if ((_R8D & 4) != 0) {
                value_35 = (uint8)*_R13++;
                value_36 = -value_35;
                if ((_R8D & 0x20) != 0)
                    value_36 = value_35;
                value_30 += value_36;
            } else if ((_R8D & 0x20) == 0) {
                __asm { movbe   r8w, [r13+0] }
                _R13 += 2;
                value_30 += _R8D;
            }
            *(uint16 *)(value_34 + value_33 - 10) = value_30;
            value_33 += 14;
        } while (value_32 != value_33);
        value_37 = 0;
        value_38 = 0;
        value_39 = 0;
        value_40 = 0;
        value_41 = 0;
        vector_37.m128_i32[0] = 0;
        LOW32(pointer_14) = 0;
        vector_40.m128_u64[0] = 0;
        value_106 = 0;
        value_42 = 0;
        vector_38.m128_u64[0] = 0;
        vector_39.m128_u64[0] = 0;
        do {
            value_48 = 14LL * (value_38 + (int)value_15);
            value_49 = AT(uint16, malloc_4, value_48);
            value_50 = *(uint16 *)(malloc_4 + value_48 + 2);
            value_51 = *(uint8 *)(malloc_4 + value_48 + 12);
            value_45 = value_49;
            value_44 = (uint32)value_50;
            if (value_42 == value_38) {
                if (value_38) {
                    if (value_40) {
                        if (value_41) {
                            value_52 = vector_39.m128_i32[0];
                            value_53 = value_37;
                            value_54 = vector_38.m128_i32[0];
                            value_55 = value_39;
                            ++value_37;
                            value_53 *= 14;
                            *(uint8 *)(malloc_4 + value_53 + 12) = 3;
                            value_56 = value_39 + value_52;
                            LOW32(value_39) = vector_40.m128_i32[0];
                            AT(uint16, malloc_4, value_53) = value_56 >> 1;
                            *(uint16 *)(malloc_4 + value_53 + 2) = (uint32)(value_39 + value_54) >> 1;
                            *(uint16 *)(malloc_4 + value_53 + 4) = value_52;
                            value_15 = value_105;
                            *(uint16 *)(malloc_4 + value_53 + 6) = value_54;
                        } else {
                            value_55 = value_39;
                            LOW16(value_39) = vector_40.m128_i16[0];
                        }
                        value_66 = value_37;
                        value_67 = value_55;
                        value_71 = 14LL * value_37;
                        value_72 = (int16)pointer_14;
                        *(uint8 *)(malloc_4 + value_71 + 12) = 3;
                        AT(uint16, malloc_4, value_71) = value_72;
                        *(uint16 *)(malloc_4 + value_71 + 2) = vector_37.m128_i16[0];
                        *(uint16 *)(malloc_4 + value_71 + 4) = value_55;
                        value_70 = value_39;
                    } else {
                        value_66 = value_37;
                        value_67 = value_39;
                        value_68 = 14LL * value_37;
                        pointer_7 = (uint16 *)(malloc_7 + value_68);
                        pointer_8 = (uint8 *)(malloc_7 + value_68 + 12);
                        if (value_41) {
                            value_69 = (int16)pointer_14;
                            *pointer_8 = 3;
                            *pointer_7 = value_69;
                            *((uint16 *)pointer_8 - 5) = vector_37.m128_i16[0];
                            *(uint16 *)(malloc_4 + value_68 + 4) = vector_39.m128_i16[0];
                            value_70 = vector_38.m128_i16[0];
                        } else {
                            value_73 = (int16)pointer_14;
                            *pointer_8 = 2;
                            *pointer_7 = value_73;
                            *((uint16 *)pointer_8 - 5) = vector_37.m128_i16[0];
                            value_70 = 0;
                            *(uint16 *)(malloc_4 + value_68 + 4) = 0;
                        }
                        value_15 = value_105;
                    }
                    ++value_37;
                    LOW32(value_39) = value_67;
                    *(uint16 *)(malloc_4 + 14 * value_66 + 6) = value_70;
                }
                _RDX = value_103;
                value_57 = 0;
                value_106 = (int)value_106;
                if ((value_51 & 1) != 0)
                    goto LABEL_41;
                _RAX = value_106;
                __asm { movbe   ax, [rdx+rax*2] }
                if (value_38 >= (uint16)_RAX) {
                LABEL_41:
                    value_43 = value_44;
                    value_44 = vector_40.m128_u64[0];
                    value_40 = 0;
                    LOW32(pointer_14) = value_45;
                    value_45 = value_39;
                }
                else {
                    value_74 = malloc_7 + value_48;
                    value_75 = (AT(uint8, value_74, 26) & 1) == 0;
                    LOW32(pointer_14) = AT(int16, value_74, 14);
                    if (value_75) {
                        value_76 = (int)(value_45 + (uint32)pointer_14) >> 1;
                        value_43 = ((int)value_44 + AT(int16, value_74, 16)) >> 1;
                    } else {
                        value_43 = AT(uint16, value_74, 16);
                        ++value_38;
                        value_76 = (uint16)pointer_14;
                    }
                    LOW32(pointer_14) = value_76;
                    value_40 = 1;
                }
                _RAX = value_37++;
                vector_37.m128_i32[0] = value_43;
                value_39 = value_45;
                vector_40.m128_u64[0] = value_44;
                _RAX *= 14;
                value_46 = (int16)pointer_14;
                *(uint8 *)(malloc_4 + _RAX + 12) = 1;
                AT(uint16, malloc_4, _RAX) = value_46;
                _RCX = value_106;
                *(uint16 *)(malloc_4 + _RAX + 2) = value_43;
                *(uint32 *)(malloc_4 + _RAX + 4) = 0;
                __asm { movbe   ax, [rdx+rcx*2] }
                value_106 = (uint32)(_RCX + 1);
                value_47 = 1;
                value_42 = (uint16)_RAX + 1;
            } else if ((value_51 & 1) != 0) {
                value_63 = 14LL * value_37;
                pointer_5 = (uint16 *)(malloc_7 + value_63);
                pointer_6 = (uint8 *)(malloc_7 + value_63 + 12);
                if (value_41) {
                    value_64 = vector_39.m128_i16[0];
                    *pointer_6 = 3;
                    *pointer_5 = value_49;
                    *((uint16 *)pointer_6 - 5) = value_50;
                    *(uint16 *)(malloc_4 + value_63 + 4) = value_64;
                    value_65 = vector_38.m128_i16[0];
                } else {
                    value_65 = 0;
                    *pointer_6 = 2;
                    *pointer_5 = value_49;
                    *((uint16 *)pointer_6 - 5) = value_50;
                    *(uint16 *)(malloc_4 + value_63 + 4) = 0;
                }
                *(uint16 *)(malloc_4 + value_63 + 6) = value_65;
                ++value_37;
                value_57 = 0;
                value_47 = 1;
            } else {
                value_57 = 1;
                if (value_41) {
                    value_104 = value_40;
                    value_58 = value_39;
                    value_59 = value_15;
                    value_60 = vector_38.m128_i32[0];
                    value_61 = vector_39.m128_i32[0];
                    value_62 = value_37++;
                    value_62 *= 14;
                    *(uint8 *)(malloc_4 + value_62 + 12) = 3;
                    AT(uint16, malloc_4, value_62) = (uint32)(value_61 + value_49) >> 1;
                    *(uint16 *)(malloc_4 + value_62 + 2) = (uint32)(value_60 + value_44) >> 1;
                    *(uint16 *)(malloc_4 + value_62 + 4) = value_61;
                    value_15 = value_59;
                    value_39 = value_58;
                    value_40 = value_104;
                    *(uint16 *)(malloc_4 + value_62 + 6) = value_60;
                }
                value_47 = 0;
                vector_39.m128_u64[0] = (uint32)value_49;
                vector_38.m128_u64[0] = value_44;
            }
            value_41 = value_57;
        } while (value_38++ < vector_36.m128_i32[0]);
        if (value_40) {
            if (value_47) {
                value_77 = value_39;
                value_78 = vector_37.m128_i16[0];
                LOW16(value_39) = vector_40.m128_i16[0];
            } else {
                value_95 = vector_39.m128_i32[0];
                value_96 = value_37;
                value_97 = vector_38.m128_i32[0];
                value_77 = value_39;
                ++value_37;
                value_96 *= 14;
                *(uint8 *)(malloc_4 + value_96 + 12) = 3;
                value_98 = value_39 + value_95;
                LOW32(value_39) = vector_40.m128_i32[0];
                AT(uint16, malloc_4, value_96) = value_98 >> 1;
                *(uint16 *)(malloc_4 + value_96 + 2) = (uint32)(value_39 + value_97) >> 1;
                *(uint16 *)(malloc_4 + value_96 + 4) = value_95;
                *(uint16 *)(malloc_4 + value_96 + 6) = value_97;
                value_78 = vector_37.m128_i16[0];
            }
            value_79 = value_37;
            value_99 = 14LL * value_37;
            value_100 = (int16)pointer_14;
            *(uint8 *)(malloc_4 + value_99 + 12) = 3;
            AT(uint16, malloc_4, value_99) = value_100;
            *(uint16 *)(malloc_4 + value_99 + 2) = value_78;
            *(uint16 *)(malloc_4 + value_99 + 4) = value_77;
        } else {
            value_79 = value_37;
            value_80 = 14LL * value_37;
            pointer_9 = (uint8 *)(malloc_7 + value_80 + 12);
            pointer_10 = (uint16 *)(value_80 + malloc_7);
            if (value_47) {
                value_81 = (int16)pointer_14;
                *pointer_9 = 2;
                LOW16(value_39) = 0;
                *pointer_10 = value_81;
                *((uint16 *)pointer_9 - 5) = vector_37.m128_i16[0];
                *(uint16 *)(malloc_4 + value_80 + 4) = 0;
            } else {
                value_101 = (int16)pointer_14;
                *pointer_9 = 3;
                *pointer_10 = value_101;
                *((uint16 *)pointer_9 - 5) = vector_37.m128_i16[0];
                *(uint16 *)(malloc_4 + value_80 + 4) = vector_39.m128_i16[0];
                LOW16(value_39) = vector_38.m128_i16[0];
            }
        }
        value_1 = value_37 + 1;
        *(uint16 *)(malloc_4 + 14 * value_79 + 6) = value_39;
    LABEL_112:
        *pointer_13 = malloc_4;
        return value_1;
    }
    pointer_13 = pointer_1;
    if (_AX >= 0) {
        value_1 = 0;
        malloc_4 = 0;
        goto LABEL_112;
    }
    vector_2.m128_i32[0] = stb_truetype_int_16c6f0;
    vector_2.m128_i32[1] = stb_truetype_int_16c6f0;
    vector_2.m128_i32[2] = stb_truetype_int_16c6f0;
    vector_2.m128_i32[3] = stb_truetype_int_16c6f0;
    vector_3.m128_i32[0] = int_16c594;
    vector_3.m128_i32[1] = int_16c594;
    vector_3.m128_i32[2] = int_16c594;
    vector_3.m128_i32[3] = int_16c594;
    _R8 = (uint8 *)(_R8 + 10);
    malloc_5 = 0;
    value_82 = 0;
    vector_39 = vector_2;
    vector_38 = vector_3;
    while (1) {
        buffer_1[0] = 0;
        _RCX = _R8[1];
        if ((_RCX & 2) == 0)
            call_abort();
        vector_4 = (Vec128)_R8[4];
        if ((_RCX & 1) != 0) {
            value_83 = 8;
            vector_5 = (Vec128)v_pmovsxwd(v_punpcklbw(v_pinsrb((Vec128)_R8[5], (Vec128)_R8[7], 1), v_pinsrb(vector_4, (Vec128)_R8[6], 1)));
        } else {
            value_83 = 6;
            vector_5 = (Vec128)v_pmovsxbd(v_pinsrb(vector_4, (Vec128)_R8[5], 1));
        }
        _R9 = &_R8[value_83];
        value_84 = value_82;
        LOW32(value_106) = _R8[1];
        vector_37 = v_cvtdq2ps(vector_5);
        if ((_RCX & 8) != 0) {
            _AX = __builtin_bswap16(*(uint16 *)((char *)&r9 + 0));
            _R9 += 2;
            pointer_14 = _R9;
            vector_6 = vector_1;
            vector_6.m128_f32[0] = (float)_AX * *(float *)&stb_truetype_int_16c6f0;
            vector_7 = v_blendps(vector_6, (Vec128)(*(int128 *)0x16C010LL), 14);
            vector_6.m128_f32[1] = vector_6.m128_f32[0];
            vector_6.m128_i32[0] = 0;
            vector_40 = vector_7;
            vector_36 = (Vec128)vector_6.m128_u64[0];
        } else if ((_RCX & 0x40) != 0) {
            _AX = __builtin_bswap16(*(uint16 *)((char *)&r9 + 0));
            vector_8 = vector_1;
            vector_8.m128_f32[0] = (float)_AX;
            __asm { movbe   ax, [r9+2] }
            _R9 += 4;
            pointer_14 = _R9;
            vector_8.m128_f32[0] = vector_8.m128_f32[0] * *(float *)&stb_truetype_int_16c6f0;
            vector_7.m128_f32[1] = (float)_AX * *(float *)&stb_truetype_int_16c6f0;
            vector_7.m128_i32[0] = 0;
            vector_36 = (Vec128)vector_7.m128_u64[0];
            vector_6 = v_blendps(vector_8, (Vec128)(*(int128 *)0x16C010LL), 14);
            vector_40 = vector_6;
        } else {
            if ((_RCX & 0x80u) != 0LL) {
                value_85 = _R9[4];
                _RCX = _R9[2] << 8;
                value_86 = _R9[6] << 8;
                vector_9.m128i_i64[0] = _R9[7];
                vector_10 = (Vec128)(*(uint128 *)&PUT_DOWN(v_psllw(v_pinsrw((Vec128)*_R9, *(Vec128 *)(&_R8 - 1), 1), 8)) |
                                     *(uint128 *)&PUT_DOWN(v_pinsrb((Vec128)_R9[1], (Vec128)_R9[5], 2)));
                vector_11 = v_pinsrw((Vec128)(uint32)_RCX, *(Vec128 *)(&_RCX - 1), 1);
                vector_9.m128i_i64[1] = _R9[3];
                _R9 += 8;
                pointer_14 = _R9;
                vector_6 = v_mulps(v_cvtdq2ps((Vec128)v_pmovsxwd(vector_10)), vector_39);
                vector_40 = vector_6;
                vector_7 = v_mulps(
                    v_cvtdq2ps((Vec128)v_pmovsxwd(
                        (Vec128)(*(uint128 *)&vector_11 | *(uint128 *)&PUT_DOWN(v_pinsrw((Vec128)vector_9.m128i_u32[2], vector_9, 1))))),
                    vector_39);
            } else {
                vector_6.m128_u64[0] = (uint32)int_16c594;
                vector_7.m128_u64[0] = (*(int64 *)0x16D0A8LL);
                vector_7.m128_u64[1] = (*(int64 *)0x16D0A8LL);
                pointer_14 = _R9;
                vector_40 = (Vec128)(uint32)int_16c594;
            }
            vector_36 = vector_7;
        }
        __asm { movbe   cx, [r8+2] }
        LOW8(pointer_1) = (*_R8 & 0x18) == 8;
        stbtt_GetGlyphShape_2 = stbtt_GetGlyphShape_124490(arg_1, (uint16)_RCX, buffer_1, _RCX, _R8, _R9, *(double *)vector_6.m128_u64,
                                                           *(double *)vector_7.m128_u64);
        if ((int)stbtt_GetGlyphShape_2 > 0)
            break;
        value_82 = value_84;
        value_1 = value_84;
        malloc_4 = malloc_5;
    LABEL_79:
        _R8 = pointer_14;
        if ((value_106 & 0x20) == 0)
            goto LABEL_112;
    }
    vector_12 = vector_36;
    vector_13 = vector_40;
    value_87 = buffer_1[0];
    stbtt_GetGlyphShape_3 = stbtt_GetGlyphShape_2;
    stbtt_GetGlyphShape_4 = stbtt_GetGlyphShape_2;
    vector_14.m128_u64[0] = v_mulps(v_blendvps(vector_38, v_sqrtps(v_fmadd231ps(v_mulps(vector_36, vector_36), vector_40, vector_40)),
                                               (Vec128)v_pslld(v_pbroadcastb((Vec128)(uint32)pointer_1), 31)),
                                    vector_37)
                                .m128_u64[0];
    if (stbtt_GetGlyphShape_2 >= 9) {
        LOW32(value_89) = vector_40.m128_i32[1];
        HIGH32(value_89) = vector_40.m128_i32[1];
        LOW32(value_90) = vector_36.m128_i32[1];
        HIGH32(value_90) = vector_36.m128_i32[1];
        LOW32(value_91) = vector_14.m128_i32[1];
        HIGH32(value_91) = vector_14.m128_i32[1];
        LOW32(vector_15.m256_f32[0]) = vector_40.m128_i32[0];
        LOW32(vector_15.m256_f32[1]) = vector_40.m128_i32[0];
        LOW32(vector_15.m256_f32[2]) = vector_40.m128_i32[0];
        LOW32(vector_15.m256_f32[3]) = vector_40.m128_i32[0];
        LOW32(vector_15.m256_f32[4]) = vector_40.m128_i32[0];
        LOW32(vector_15.m256_f32[5]) = vector_40.m128_i32[0];
        LOW32(vector_15.m256_f32[6]) = vector_40.m128_i32[0];
        LOW32(vector_15.m256_f32[7]) = vector_40.m128_i32[0];
        LOW32(vector_16.m256_f32[0]) = vector_14.m128_i32[0];
        LOW32(vector_16.m256_f32[1]) = vector_14.m128_i32[0];
        LOW32(vector_16.m256_f32[2]) = vector_14.m128_i32[0];
        LOW32(vector_16.m256_f32[3]) = vector_14.m128_i32[0];
        LOW32(vector_16.m256_f32[4]) = vector_14.m128_i32[0];
        LOW32(vector_16.m256_f32[5]) = vector_14.m128_i32[0];
        LOW32(vector_16.m256_f32[6]) = vector_14.m128_i32[0];
        LOW32(vector_16.m256_f32[7]) = vector_14.m128_i32[0];
        LOW32(vector_17.m256_f32[0]) = vector_36.m128_i32[0];
        LOW32(vector_17.m256_f32[1]) = vector_36.m128_i32[0];
        LOW32(vector_17.m256_f32[2]) = vector_36.m128_i32[0];
        LOW32(vector_17.m256_f32[3]) = vector_36.m128_i32[0];
        LOW32(vector_17.m256_f32[4]) = vector_36.m128_i32[0];
        LOW32(vector_17.m256_f32[5]) = vector_36.m128_i32[0];
        LOW32(vector_17.m256_f32[6]) = vector_36.m128_i32[0];
        LOW32(vector_17.m256_f32[7]) = vector_36.m128_i32[0];
        value_92 = stbtt_GetGlyphShape_2 & 7;
        *(uint64 *)vector_18.m256_f32 = value_89;
        *(uint64 *)&vector_18.m256_f32[2] = value_89;
        *(uint64 *)&vector_18.m256_f32[4] = value_89;
        *(uint64 *)&vector_18.m256_f32[6] = value_89;
        *(uint64 *)vector_19.m256_f32 = value_90;
        *(uint64 *)&vector_19.m256_f32[2] = value_90;
        *(uint64 *)&vector_19.m256_f32[4] = value_90;
        *(uint64 *)&vector_19.m256_f32[6] = value_90;
        *(uint64 *)vector_20.m256_f32 = value_91;
        *(uint64 *)&vector_20.m256_f32[2] = value_91;
        *(uint64 *)&vector_20.m256_f32[4] = value_91;
        *(uint64 *)&vector_20.m256_f32[6] = value_91;
        if ((stbtt_GetGlyphShape_2 & 7) == 0)
            value_92 = 8;
        value_88 = stbtt_GetGlyphShape_2 - value_92;
        pointer_11 = (uint16 *)(buffer_1[0] + 104);
        value_93 = value_88;
        do {
            vector_21 = v256_cvtdq2ps(
                v256_pmovsxwd(v_pinsrw(v_pinsrw(v_pinsrw(v_pinsrw(v_pinsrw(v_pinsrw(v_pinsrw((Vec128)(uint16) * (pointer_11 - 52),
                                                                                             (Vec128)(uint16) * (pointer_11 - 45), 1),
                                                                                    (Vec128)(uint16) * (pointer_11 - 38), 2),
                                                                           (Vec128)(uint16) * (pointer_11 - 31), 3),
                                                                  (Vec128)(uint16) * (pointer_11 - 24), 4),
                                                         (Vec128)(uint16) * (pointer_11 - 17), 5),
                                                (Vec128)(uint16) * (pointer_11 - 10), 6),
                                       (Vec128)(uint16) * (pointer_11 - 3), 7)));
            vector_22 = v256_cvtdq2ps(
                v256_pmovsxwd(v_pinsrw(v_pinsrw(v_pinsrw(v_pinsrw(v_pinsrw(v_pinsrw(v_pinsrw((Vec128)(uint16) * (pointer_11 - 51),
                                                                                             (Vec128)(uint16) * (pointer_11 - 44), 1),
                                                                                    (Vec128)(uint16) * (pointer_11 - 37), 2),
                                                                           (Vec128)(uint16) * (pointer_11 - 30), 3),
                                                                  (Vec128)(uint16) * (pointer_11 - 23), 4),
                                                         (Vec128)(uint16) * (pointer_11 - 16), 5),
                                                (Vec128)(uint16) * (pointer_11 - 9), 6),
                                       (Vec128)(uint16) * (pointer_11 - 2), 7)));
            vector_23 = v256_cvttps2dq(v256_addps(v256_fmadd231ps(v256_mulps(vector_22, vector_18), vector_15, vector_21), vector_16));
            wide_1 = *(uint128 *)vector_23.m256i_i8;
            vector_24 = v256_cvttps2dq(v256_addps(v256_fmadd231ps(v256_mulps(vector_22, vector_19), vector_17, vector_21), vector_20));
            wide_2 = *(uint128 *)vector_24.m256i_i8;
            wide_3 = *(uint128 *)&vector_23.m256i_u64[2];
            wide_4 = *(uint128 *)&vector_24.m256i_u64[2];
            *(pointer_11 - 52) = wide_1;
            *(pointer_11 - 45) = WORD2(wide_1);
            *(pointer_11 - 38) = WORD4(wide_1);
            *(pointer_11 - 31) = WORD6(wide_1);
            *(pointer_11 - 24) = wide_3;
            *(pointer_11 - 17) = WORD2(wide_3);
            *(pointer_11 - 10) = WORD4(wide_3);
            *(pointer_11 - 3) = WORD6(wide_3);
            *(pointer_11 - 51) = wide_2;
            *(pointer_11 - 44) = WORD2(wide_2);
            *(pointer_11 - 37) = WORD4(wide_2);
            *(pointer_11 - 30) = WORD6(wide_2);
            *(pointer_11 - 23) = wide_4;
            *(pointer_11 - 16) = WORD2(wide_4);
            *(pointer_11 - 9) = WORD4(wide_4);
            *(pointer_11 - 2) = WORD6(wide_4);
            vector_25 = v256_cvtdq2ps(
                v256_pmovsxwd(v_pinsrw(v_pinsrw(v_pinsrw(v_pinsrw(v_pinsrw(v_pinsrw(v_pinsrw((Vec128)(uint16) * (pointer_11 - 49),
                                                                                             (Vec128)(uint16) * (pointer_11 - 42), 1),
                                                                                    (Vec128)(uint16) * (pointer_11 - 35), 2),
                                                                           (Vec128)(uint16) * (pointer_11 - 28), 3),
                                                                  (Vec128)(uint16) * (pointer_11 - 21), 4),
                                                         (Vec128)(uint16) * (pointer_11 - 14), 5),
                                                (Vec128)(uint16) * (pointer_11 - 7), 6),
                                       (Vec128)(uint16)*pointer_11, 7)));
            vector_26 = v256_cvtdq2ps(
                v256_pmovsxwd(v_pinsrw(v_pinsrw(v_pinsrw(v_pinsrw(v_pinsrw(v_pinsrw(v_pinsrw((Vec128)(uint16) * (pointer_11 - 50),
                                                                                             (Vec128)(uint16) * (pointer_11 - 43), 1),
                                                                                    (Vec128)(uint16) * (pointer_11 - 36), 2),
                                                                           (Vec128)(uint16) * (pointer_11 - 29), 3),
                                                                  (Vec128)(uint16) * (pointer_11 - 22), 4),
                                                         (Vec128)(uint16) * (pointer_11 - 15), 5),
                                                (Vec128)(uint16) * (pointer_11 - 8), 6),
                                       (Vec128)(uint16) * (pointer_11 - 1), 7)));
            vector_27 = v256_cvttps2dq(v256_addps(v256_fmadd231ps(v256_mulps(vector_25, vector_18), vector_15, vector_26), vector_16));
            wide_5 = *(uint128 *)vector_27.m256i_i8;
            vector_28 = v256_cvttps2dq(v256_addps(v256_fmadd231ps(v256_mulps(vector_25, vector_19), vector_17, vector_26), vector_20));
            wide_6 = *(uint128 *)vector_28.m256i_i8;
            wide_7 = *(uint128 *)&vector_27.m256i_u64[2];
            wide_8 = *(uint128 *)&vector_27.m256i_u64[2];
            wide_9 = *(uint128 *)&vector_28.m256i_u64[2];
            *(uint128 *)vector_25.m256_f32 = *(uint128 *)&vector_28.m256i_u64[2];
            *(pointer_11 - 50) = wide_5;
            *(pointer_11 - 43) = WORD2(wide_5);
            *(pointer_11 - 36) = WORD4(wide_5);
            *(pointer_11 - 29) = WORD6(wide_5);
            *(pointer_11 - 22) = wide_8;
            *(pointer_11 - 15) = WORD2(wide_7);
            *(pointer_11 - 8) = WORD4(wide_7);
            *(pointer_11 - 1) = WORD6(wide_7);
            *(pointer_11 - 49) = wide_6;
            *(pointer_11 - 42) = WORD2(wide_6);
            *(pointer_11 - 35) = WORD4(wide_6);
            *(pointer_11 - 28) = WORD6(wide_6);
            *(pointer_11 - 21) = LOW16(vector_25.m256_f32[0]);
            *(pointer_11 - 14) = WORD2(wide_9);
            *(pointer_11 - 7) = WORD4(wide_9);
            *pointer_11 = WORD6(wide_9);
            pointer_11 += 56;
            value_93 -= 8;
        } while (value_93);
    } else {
        value_88 = 0;
    }
    vector_29 = v_shufps(vector_13, vector_12, 85);
    vector_30 = v_shufps(vector_13, vector_12, 0);
    LOW32(pointer_1) = value_84;
    vector_14.m128_u64[1] = vector_14.m128_u64[0];
    vector_36.m128_u64[0] = stbtt_GetGlyphShape_4;
    vector_40.m128_u64[0] = value_87;
    value_94 = stbtt_GetGlyphShape_4 - value_88;
    vector_31 = v_shufps(vector_29, vector_29, 216);
    vector_32 = v_shufps(vector_30, vector_30, 216);
    pointer_12 = (uint16 *)(value_87 + 14 * value_88);
    do {
        vector_33 = v_cvtdq2ps((Vec128)v_pmovsxwd(v_pinsrw((Vec128)pointer_12[1], (Vec128)pointer_12[3], 1)));
        vector_34 = v_cvtdq2ps((Vec128)v_pmovsxwd(v_pinsrw((Vec128)*pointer_12, (Vec128)pointer_12[2], 1)));
        vector_35 = (Vec128)v_cvttps2dq(v_addps(vector_14, v_fmadd231ps(v_mulps(vector_31, v_shufps(vector_33, vector_33, 80)), vector_32,
                                                                        v_shufps(vector_34, vector_34, 80))));
        *(uint64 *)pointer_12 = v_packssdw(vector_35, vector_35).m128i_u64[0];
        pointer_12 += 7;
        --value_94;
    } while (value_94);
    value_1 = value_84 + stbtt_GetGlyphShape_3;
    malloc_6 = malloc(14LL * (int)value_1);
    if (malloc_6) {
        malloc_4 = malloc_6;
        if ((int)pointer_1 > 0 && malloc_5) {
            LOW32(pointer_1) = 14 * (uint32)pointer_1;
            memcpy_import();
            memcpy_import();
        } else {
            memcpy_import();
            if (!malloc_5) {
            LABEL_107:
                free();
                malloc_5 = malloc_4;
                value_82 = value_1;
                goto LABEL_79;
            }
        }
        free();
        goto LABEL_107;
    }
    if (malloc_5)
        free();
    free();
    return 0;
}
#endif

// Reads an index structure from a CFF buffer and returns its range.
int64 stbtt__cff_get_index_125900(int64 *pointer_1) {
    int64 value_1, value_5, value_6, value_7, value_8, value_12, result;
    int value_2, value_3, value_4, value_9, value_10, value_11;
    uint8 value_13;

    value_1 = *((uint32 *)pointer_1 + 2);
    value_2 = *((uint32 *)pointer_1 + 3);
    value_3 = 0;
    value_4 = value_1;
    if ((int)value_1 < value_2 && (value_5 = *pointer_1, value_4 = value_1 + 1, *((uint32 *)pointer_1 + 2) = value_1 + 1,
                                   value_3 = *(uint8 *)(value_5 + (int)value_1) << 8, (int)value_1 + 1 < value_2)) {
        value_6 = *pointer_1;
        value_7 = value_4;
        value_4 = value_1 + 2;
        *((uint32 *)pointer_1 + 2) = value_1 + 2;
        value_3 |= AT(uint8, value_6, value_7);
        if (!value_3)
            goto LABEL_19;
    } else if (!value_3) {
        goto LABEL_19;
    }
    if (value_4 >= value_2)
        goto LABEL_25;
    value_8 = *pointer_1;
    *((uint32 *)pointer_1 + 2) = value_4 + 1;
    value_9 = AT(uint8, value_8, value_4);
    if ((uint8)(value_9 - 1) >= 4u)
        goto LABEL_25;
    value_10 = value_9 * value_3 + value_4 + 1;
    if (value_10 < 0 || value_2 < value_10)
        goto LABEL_25;
    value_11 = 0;
    *((uint32 *)pointer_1 + 2) = value_10;
    do {
        if (value_10 < value_2) {
            value_12 = value_10++;
            *((uint32 *)pointer_1 + 2) = value_10;
            value_13 = AT(uint8, value_8, value_12);
        } else {
            value_13 = 0;
        }
        value_11 = (value_11 << 8) | value_13;
        --value_9;
    } while (value_9);
    value_4 = value_10 + value_11 - 1;
    if (value_4 < 0 || value_2 < value_4)
    LABEL_25:
        call_abort();
    *((uint32 *)pointer_1 + 2) = value_4;
LABEL_19:
    if ((int)(value_1 | (value_4 - value_1)) < 0)
        return 0;
    result = 0;
    if (value_2 >= (int)value_1 && value_2 >= value_4)
        return *pointer_1 + value_1;
    return result;
}

// Returns one item of a CFF index.
uint8 *stbtt__cff_index_get_125a80(uint8 *pointer_1, uint64 arg_1, uint32 arg_2) {
    uint64 value_1;
    int value_2, value_3, value_4, value_9, value_10, value_11, value_14, value_15, value_18, value_19, value_21;
    int64 value_5, value_7, value_12, value_16;
    uint32 value_6;
    uint8 value_8, value_13, value_17;
    bool value_20;
    uint8 *result;

    if ((arg_1 & 0x8000000000000000LL) != 0LL)
        goto LABEL_28;
    value_1 = HIGH32(arg_1);
    value_2 = 0;
    value_3 = 0;
    value_4 = 0;
    if ((int)value_1 > 0) {
        value_3 = 1;
        value_4 = *pointer_1 << 8;
    }
    if (value_3 < (int)value_1) {
        value_5 = (uint32)value_3++;
        value_2 = pointer_1[value_5];
    }
    value_6 = value_2 | value_4;
    if (value_3 >= (int)value_1) {
        value_8 = 0;
    } else {
        value_7 = (uint32)value_3++;
        value_8 = pointer_1[value_7];
    }
    if (value_6 <= arg_2 || (uint8)(value_8 - 1) >= 4u || (value_9 = value_3 + value_8 * arg_2, value_9 > (uint32)value_1))
    LABEL_28:
        call_abort();
    value_10 = 0;
    value_11 = value_8;
    do {
        if (value_9 < (int)value_1) {
            value_12 = value_9++;
            value_13 = pointer_1[value_12];
        } else {
            value_13 = 0;
        }
        value_10 = (value_10 << 8) | value_13;
        --value_11;
    } while (value_11);
    value_14 = 0;
    value_15 = value_8;
    do {
        if (value_9 < (int)value_1) {
            value_16 = value_9++;
            value_17 = pointer_1[value_16];
        } else {
            value_17 = 0;
        }
        value_14 = (value_14 << 8) | value_17;
        --value_15;
    } while (value_15);
    value_18 = value_14 - value_10;
    value_19 = value_8 * (value_6 + 1) + value_10 + 2;
    if ((value_19 | value_18) < 0)
        return 0;
    result = 0;
    value_20 = (int)value_1 < value_19;
    value_21 = value_1 - value_19;
    if (!value_20 && value_21 >= value_18)
        return &pointer_1[value_19];
    return result;
}

// Finds a key in a CFF dictionary and reads its integers.
int64 stbtt__dict_get_ints_125c30(int64 *pointer_1, int arg_1, uint32 arg_2, int64 arg_3) {
    int64 result, value_3, value_4, value_6, value_10;
    int value_1, value_2, value_7;
    uint8 value_5, value_8;
    uint64 value_9, value_11;

    result = *((uint32 *)pointer_1 + 3);
    if ((int)result < 0)
    LABEL_38:
        call_abort();
    *((uint32 *)pointer_1 + 2) = 0;
    if ((uint32)result) {
        value_1 = 0;
        while (value_1 >= (int)result) {
            LOW32(value_6) = value_1;
            value_2 = value_1;
            if (!arg_1)
                goto LABEL_29;
        LABEL_25:
            value_1 = value_6;
            if ((int)value_6 >= (int)result)
                return result;
        }
        value_2 = value_1;
        while (1) {
            value_3 = *pointer_1;
            value_4 = value_2;
            value_5 = *(uint8 *)(*pointer_1 + value_2);
            if (value_5 < 0x1Cu)
                break;
            if (value_5 == 30) {
                if (value_2 <= -2)
                    goto LABEL_38;
                *((uint32 *)pointer_1 + 2) = value_2 + 1;
                if (value_2 + 1LL == (int)result) {
                    ++value_2;
                } else {
                    ++value_2;
                    do {
                        *((uint32 *)pointer_1 + 2) = ++value_2;
                        if ((~*(uint8 *)(value_3 + value_4 + 1) & 0xF) == 0)
                            break;
                        if ((*(uint8 *)(value_3 + value_4 + 1) & 0xF0) == 0xF0)
                            break;
                    } while ((int)result - 2LL != value_4++);
                }
            } else {
                stbtt__cff_int_125f70(pointer_1);
                value_2 = *((uint32 *)pointer_1 + 2);
                result = *((uint32 *)pointer_1 + 3);
            }
            if (value_2 >= (int)result) {
                LOW32(value_6) = value_2;
                value_7 = 0;
            LABEL_24:
                if (value_7 == arg_1)
                    goto LABEL_29;
                goto LABEL_25;
            }
        }
        value_6 = value_2 + 1LL;
        *((uint32 *)pointer_1 + 2) = value_2 + 1;
        value_7 = AT(uint8, value_3, value_2);
        if (value_7 != 12)
            goto LABEL_24;
        if ((int)value_6 >= (int)result) {
            value_8 = 0;
        } else {
            *((uint32 *)pointer_1 + 2) = value_2 + 2;
            value_8 = AT(uint8, value_3, value_6);
            LOW32(value_6) = value_2 + 2;
        }
        if ((value_8 | 0x100) != arg_1)
            goto LABEL_25;
    LABEL_29:
        if ((value_1 | (value_2 - value_1)) >= 0 && (int)result >= value_1 && (int)result >= value_2) {
            result = *pointer_1 + (uint32)value_1;
            value_10 = result;
            value_11 = (uint64)(uint32)(value_2 - value_1) << 32;
            if ((int)arg_2 > 0 && value_2 != value_1) {
                value_9 = 1;
                do {
                    result = stbtt__cff_int_125f70(&value_10);
                    *(uint32 *)(arg_3 + 4 * value_9 - 4) = result;
                    if (value_9 >= arg_2)
                        break;
                    result = HIGH32(value_11);
                    ++value_9;
                } while ((int)value_11 < HIGH_INT32(value_11));
            }
        }
    }
    return result;
}

// Locates the local subroutine index of a CFF font dictionary.
int64 stbtt__get_subrs_125e50(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int value_1;
    int64 result, value_2, value_4, value_5, value_6;
    uint64 value_3;
    int64 buffer_1[2];
    int64 buffer_2[2];
    uint32 buffer_3[7];

    buffer_1[0] = arg_3;
    value_4 = arg_1;
    buffer_1[1] = arg_4;
    value_5 = arg_2;
    buffer_3[0] = 0;
    value_6 = 0;
    stbtt__dict_get_ints_125c30(buffer_1, 18, 2u, &value_6);
    value_1 = HIGH32(value_6);
    result = 0;
    if (!HIGH32(value_6) || !(uint32)value_6)
        return result;
    if ((int)(HIGH32(value_6) | value_6) < 0) {
        value_2 = 0;
    } else {
        value_2 = 0;
        if (HIGH_INT32(arg_2) >= HIGH_INT32(value_6)) {
            value_3 = 0;
            if (HIGH32(arg_2) - HIGH32(value_6) >= (int)value_6) {
                value_2 = HIGH32(value_6) + arg_1;
                value_3 = (uint64)(uint32)value_6 << 32;
            }
            goto LABEL_9;
        }
    }
    value_3 = 0;
LABEL_9:
    buffer_2[0] = value_2;
    buffer_2[1] = value_3;
    stbtt__dict_get_ints_125c30(buffer_2, 19, 1u, buffer_3);
    if (!buffer_3[0])
        return 0;
    if (value_1 + buffer_3[0] < 0 || value_1 + buffer_3[0] > HIGH_INT32(arg_2))
        call_abort();
    LOW32(value_5) = value_1 + buffer_3[0];
    return stbtt__cff_get_index_125900(&value_4);
}

// Decodes one variable-length integer from a CFF buffer.
int64 stbtt__cff_int_125f70(int64 *pointer_1) {
    int64 value_1, value_3, value_4, result, value_13, value_16;
    int value_2, value_5, value_6, value_7, value_8, value_9, value_10, value_11, value_12, value_14, value_15, value_17, value_18;

    value_1 = *((int *)pointer_1 + 2);
    value_2 = *((uint32 *)pointer_1 + 3);
    if ((int)value_1 >= value_2)
        goto LABEL_28;
    value_3 = *pointer_1;
    value_4 = value_1 + 1;
    *((uint32 *)pointer_1 + 2) = value_1 + 1;
    value_5 = AT(uint8, value_3, value_1);
    if ((uint8)(value_5 - 32) <= 0xD6u)
        return (uint32)(value_5 - 139);
    if ((uint8)(value_5 + 9) <= 3u) {
        value_6 = value_5 << 8;
        value_7 = 0;
        if ((int)value_4 < value_2) {
            *((uint32 *)pointer_1 + 2) = value_1 + 2;
            value_7 = AT(uint8, value_3, value_4);
        }
        return (uint32)(value_6 + value_7 - 63124);
    }
    if ((uint8)(value_5 + 5) <= 3u) {
        value_8 = 0;
        if ((int)value_4 < value_2) {
            *((uint32 *)pointer_1 + 2) = value_1 + 2;
            value_8 = *(uint8 *)(value_3 + value_1 + 1);
        }
        return 64148 - (value_8 | (uint32)(value_5 << 8));
    }
    if (value_5 != 29) {
        if (value_5 == 28) {
            LOW32(result) = 0;
            if ((int)value_4 >= value_2)
                return (uint32)result;
            *((uint32 *)pointer_1 + 2) = value_1 + 2;
            LOW32(result) = *(uint8 *)(value_3 + value_1 + 1) << 8;
            if ((int)value_1 + 2 >= value_2)
                return (uint32)result;
            *((uint32 *)pointer_1 + 2) = value_1 + 3;
            return *(uint8 *)(value_3 + (int)value_1 + 2) | (uint32)result;
        }
    LABEL_28:
        call_abort();
    }
    value_9 = 0;
    value_10 = 0;
    if ((int)value_4 < value_2) {
        value_11 = value_1 + 2;
        *((uint32 *)pointer_1 + 2) = value_11;
        value_12 = AT(uint8, value_3, value_4);
        LOW32(value_4) = value_11;
        value_10 = value_12 << 8;
    }
    if ((int)value_4 < value_2) {
        value_13 = (int)value_4;
        LOW32(value_4) = value_4 + 1;
        *((uint32 *)pointer_1 + 2) = value_4;
        value_9 = AT(uint8, value_3, value_13);
    }
    value_14 = value_9 | value_10;
    value_15 = 0;
    if ((int)value_4 >= value_2) {
        value_17 = 0;
    } else {
        value_16 = (int)value_4;
        LOW32(value_4) = value_4 + 1;
        *((uint32 *)pointer_1 + 2) = value_4;
        value_17 = AT(uint8, value_3, value_16) << 8;
    }
    value_18 = value_17 | (value_14 << 16);
    if ((int)value_4 < value_2) {
        *((uint32 *)pointer_1 + 2) = value_4 + 1;
        value_15 = *(uint8 *)(value_3 + (int)value_4);
    }
    return value_15 | (uint32)value_18;
}

// Interprets a Type 2 charstring into glyph outline operations. Careful: this C does not know where the original
// gets rdx from; the ELF uses the exact code.
int64 stbtt__run_charstring_1260f0(uint64 *pointer_1, uint32 arg_1, int64 arg_2) {
    int64 value_1, value_2, value_3, value_5, value_7, value_9, value_10, value_12, value_14, value_18, value_19, value_20, value_22,
        value_24;
    int64 value_25, value_26, value_29, value_30, value_33, value_37, value_39, value_44, value_45, value_48, value_49, value_50, value_51,
        value_53;
    int64 value_57, value_60, value_61, stbtt_get_subrs, value_64, value_65, value_67, value_71, value_81, value_82, value_88, value_89,
        value_93, value_94;
    int64 value_100, value_101;
    uint32 value_4, value_11, value_62, value_69, value_72, value_75;
    int128 stbtt_cff_index_get, wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11,
        stbtt_cff_index_get_4;
    int value_6, value_13, value_15, value_17, value_21, value_23, value_28, value_31, value_32, value_34, value_35, value_36, value_38,
        value_40;
    int value_42, value_43, value_54, value_55, value_56, value_66, value_68, value_70, value_73, value_76, value_78, value_79, value_80,
        value_85;
    int value_86, value_87, value_90, value_91, value_92, value_102, value_103;
    uint8 value_8, value_46, value_47, value_52, value_58, value_59;
    float amount_1, amount_2, amount_3, amount_4, amount_5, amount_6, amount_7, amount_8, amount_9, amount_10, stbtt_cff_int, amount_13,
        amount_14, amount_15;
    float amount_16, amount_17, amount_18, amount_19, amount_20, amount_21, amount_22, amount_23, amount_24, amount_25, amount_26,
        amount_27, amount_28;
    Vec128 vector_1, vector_3, vector_5, vector_7, vector_8, vector_9, vector_10;
    Vec128 vector_2, vector_4, vector_6;
    uint64 value_16, value_41, value_63, value_74, value_77, value_83, value_84, value_95, value_96, value_97, value_98, value_99;
    bool value_27;
    double amount_11, amount_12;
    uint8 *pointer_2;
    uint8 *pointer_3;
    uint8 *stbtt_cff_index_get_2;
    uint8 *pointer_4;
    int64 *pointer_5;
    uint8 *stbtt_cff_index_get_3;
    uint128 buffer_1[10];
    int64 *pointer_6;
    float buffer_2[37];
    uint64 *pointer_7;
    uint8 *pointer_8;

    // Never set in the original either: leftovers of the registers.
    value_65 = 0;
    value_1 = arg_1;
    value_2 = pointer_1[16];
    value_3 = pointer_1[15];
    pointer_7 = pointer_1;
    value_94 = value_2;
    pointer_8 = (uint8 *)value_3;
    *(uint64 *)&stbtt_cff_index_get = stbtt__cff_index_get_125a80((uint8 *)pointer_1[11], pointer_1[12], value_1);
    stbtt_cff_index_get_4 = stbtt_cff_index_get;
    value_4 = 0;
    *(uint64 *)&stbtt_cff_index_get = HIGH32(*((uint64 *)&stbtt_cff_index_get + 1));
    if (SDWORD2(stbtt_cff_index_get) >= HIGH_INT32(stbtt_cff_index_get))
        return value_4;
    LOW32(wide_1) = int_16c7a0;
    DWORD1(wide_1) = int_16c7a0;
    DWORD2(wide_1) = int_16c7a0;
    HIGH32(wide_1) = int_16c7a0;
    LOW32(wide_2) = int_16c9d8;
    DWORD1(wide_2) = int_16c9d8;
    DWORD2(wide_2) = int_16c9d8;
    HIGH32(wide_2) = int_16c9d8;
    LOW32(wide_3) = int_16c7a0;
    DWORD1(wide_3) = int_16c7a0;
    DWORD2(wide_3) = int_16c7a0;
    HIGH32(wide_3) = int_16c7a0;
    LOW32(value_5) = 0;
    value_103 = 1;
    value_102 = 0;
    value_93 = (uint32)(value_1 + 1);
    pointer_6 = pointer_7 + 14;
    value_100 = 0;
    wide_7 = wide_1;
    wide_6 = wide_2;
    wide_8 = wide_3;
    value_101 = 0;
LABEL_5:
    value_7 = SDWORD2(stbtt_cff_index_get) + 1LL;
    DWORD2(stbtt_cff_index_get_4) = DWORD2(stbtt_cff_index_get) + 1;
    value_8 = *(uint8 *)(stbtt_cff_index_get_4 + SDWORD2(stbtt_cff_index_get));
    switch (value_8) {
    case 1u:
    case 3u:
    case 0x12u:
    case 0x17u:
        value_6 = value_5;
        LOW32(value_5) = 0;
        value_100 = (uint32)(value_6 / 2 + value_100);
        goto LABEL_4;
    case 4u:
        if ((int)value_5 <= 0)
            return 0;
        value_30 = (uint32)(value_5 - 1);
        amount_12 = 0.0;
        goto LABEL_100;
    case 5u:
        if ((int)value_5 < 2)
            return 0;
        value_16 = 1;
        while (1) {
            vector_3 = v_addps((Vec128) * (uint64 *)((char *)&value_94 + 4 * value_16 + 4), (Vec128)AT(uint64, arg_2, 16));
            AT(uint64, arg_2, 16) = vector_3.m128_u64[0];
            vector_4 = (Vec128)v_cvttps2dq(vector_3);
            if (*(uint32 *)arg_2)
                break;
            value_17 = AT(uint32, arg_2, 48);
            value_18 = AT(uint64, arg_2, 40);
            value_19 = 14LL * value_17;
            *(uint8 *)(value_18 + value_19 + 12) = 2;
            AT(uint32, value_18, value_19) = v_pshuflw(vector_4, 232).m128i_u32[0];
            *(uint64 *)(value_18 + value_19 + 4) = 0;
        LABEL_39:
            value_16 += 2LL;
            AT(uint32, arg_2, 48) = value_17 + 1;
            if (value_16 >= (uint32)value_5) {
                LOW32(value_5) = 0;
                goto LABEL_4;
            }
        }
        if (AT(uint32, arg_2, 28) < vector_4.m128i_i32[0] || !AT(uint32, arg_2, 4))
            AT(uint32, arg_2, 28) = vector_4.m128i_i32[0];
        if (AT(uint32, arg_2, 36) >= vector_4.m128i_i32[1] && AT(uint32, arg_2, 4)) {
            if (AT(uint32, arg_2, 24) > vector_4.m128i_i32[0])
                goto LABEL_52;
        } else {
            AT(uint32, arg_2, 36) = vector_4.m128i_i32[1];
            if (AT(uint32, arg_2, 24) > vector_4.m128i_i32[0])
                goto LABEL_52;
        }
        if (AT(uint32, arg_2, 4)) {
            if (AT(uint32, arg_2, 32) > vector_4.m128i_i32[1])
                goto LABEL_54;
            goto LABEL_53;
        }
    LABEL_52:
        AT(uint32, arg_2, 24) = vector_4.m128i_i32[0];
        if (AT(uint32, arg_2, 32) > vector_4.m128i_i32[1])
            goto LABEL_54;
    LABEL_53:
        if (AT(uint32, arg_2, 4)) {
        LABEL_55:
            AT(uint32, arg_2, 4) = 1;
            value_17 = AT(uint32, arg_2, 48);
            goto LABEL_39;
        }
    LABEL_54:
        AT(uint32, arg_2, 32) = vector_4.m128i_i32[1];
        goto LABEL_55;
    case 6u:
        value_4 = 0;
        if ((int)value_5 > 0)
            goto LABEL_197;
        return value_4;
    case 7u:
        value_4 = 0;
        if ((int)value_5 <= 0)
            return value_4;
        while (1) {
            HIGH32(value_83) = *((uint32 *)&value_95 + (int)value_4);
            LOW32(value_83) = 0;
            value_84 = v_addps((Vec128)AT(uint64, arg_2, 16), (Vec128)value_83).m128_u64[0];
            AT(uint64, arg_2, 16) = value_84;
            value_85 = (int)*(float *)&value_84;
            value_86 = (int)*((float *)&value_84 + 1);
            if (*(uint32 *)arg_2) {
                if (AT(uint32, arg_2, 28) < value_85 || !AT(uint32, arg_2, 4))
                    AT(uint32, arg_2, 28) = value_85;
                if (AT(uint32, arg_2, 36) < value_86 || !AT(uint32, arg_2, 4))
                    AT(uint32, arg_2, 36) = value_86;
                if (AT(uint32, arg_2, 24) > value_85 || !AT(uint32, arg_2, 4))
                    AT(uint32, arg_2, 24) = value_85;
                if (AT(uint32, arg_2, 32) > value_86 || !AT(uint32, arg_2, 4))
                    AT(uint32, arg_2, 32) = value_86;
                AT(uint32, arg_2, 4) = 1;
                value_87 = AT(uint32, arg_2, 48);
            } else {
                value_87 = AT(uint32, arg_2, 48);
                value_88 = AT(uint64, arg_2, 40);
                value_89 = 14LL * value_87;
                *(uint8 *)(value_88 + value_89 + 12) = 2;
                AT(uint16, value_88, value_89) = value_85;
                *(uint16 *)(value_88 + value_89 + 2) = value_86;
                *(uint64 *)(value_88 + value_89 + 4) = 0;
            }
            ++value_4;
            AT(uint32, arg_2, 48) = value_87 + 1;
            if ((int)value_4 >= (int)value_5)
                goto LABEL_195;
        LABEL_197:
            value_77 = v_addps((Vec128)AT(uint64, arg_2, 16), (Vec128) * ((uint32 *)&value_95 + (int)value_4)).m128_u64[0];
            AT(uint64, arg_2, 16) = value_77;
            value_78 = (int)*(float *)&value_77;
            value_79 = (int)*((float *)&value_77 + 1);
            if (*(uint32 *)arg_2) {
                if (AT(uint32, arg_2, 28) < value_78 || !AT(uint32, arg_2, 4))
                    AT(uint32, arg_2, 28) = value_78;
                if (AT(uint32, arg_2, 36) < value_79 || !AT(uint32, arg_2, 4))
                    AT(uint32, arg_2, 36) = value_79;
                if (AT(uint32, arg_2, 24) > value_78 || !AT(uint32, arg_2, 4))
                    AT(uint32, arg_2, 24) = value_78;
                if (AT(uint32, arg_2, 32) > value_79 || !AT(uint32, arg_2, 4))
                    AT(uint32, arg_2, 32) = value_79;
                AT(uint32, arg_2, 4) = 1;
                value_80 = AT(uint32, arg_2, 48);
            } else {
                value_80 = AT(uint32, arg_2, 48);
                value_81 = AT(uint64, arg_2, 40);
                value_82 = 14LL * value_80;
                *(uint8 *)(value_81 + value_82 + 12) = 2;
                AT(uint16, value_81, value_82) = value_78;
                *(uint16 *)(value_81 + value_82 + 2) = value_79;
                *(uint64 *)(value_81 + value_82 + 4) = 0;
            }
            ++value_4;
            AT(uint32, arg_2, 48) = value_80 + 1;
            if ((int)value_4 >= (int)value_5)
                goto LABEL_195;
        }
    case 8u:
        if ((int)value_5 < 6)
            return 0;
        value_41 = 5;
        do {
            stbtt__csctx_rccurve_to_127310(arg_2, *((float *)&pointer_6 + value_41 + 1), *((float *)&value_93 + value_41),
                                           *((float *)&value_93 + value_41 + 1), *((float *)&value_94 + value_41),
                                           *((float *)&value_94 + value_41 + 1), *((float *)&value_95 + value_41));
            value_41 += 6LL;
        } while (value_41 < (uint32)value_5);
        LOW32(value_5) = 0;
        goto LABEL_4;
    case 0xAu:
        value_28 = 1;
        if (value_102)
            goto LABEL_180;
        value_31 = *((uint32 *)pointer_7 + 41);
        if (!value_31)
            goto LABEL_180;
        if (value_31 < 0)
            goto LABEL_241;
        pointer_2 = (uint8 *)pointer_7[19];
        value_32 = *pointer_2;
        if (*pointer_2) {
            pointer_8 = 0;
            value_33 = 0;
            if (value_32 != 3)
                goto LABEL_179;
            value_34 = 0;
            value_35 = 1;
            value_36 = 0;
            if (value_31 != 1) {
                value_35 = 2;
                value_36 = pointer_2[1] << 8;
            }
            if (value_35 < (uint32)value_31) {
                value_37 = (uint32)value_35++;
                value_34 = pointer_2[value_37];
            }
            value_38 = 0;
            if (value_35 >= (uint32)value_31) {
                value_40 = 0;
            } else {
                value_39 = (uint32)value_35++;
                value_40 = pointer_2[value_39] << 8;
            }
            if (value_35 < (uint32)value_31) {
                value_53 = (uint32)value_35++;
                value_38 = pointer_2[value_53];
            }
            value_54 = value_36 | value_34;
            if (value_54) {
                value_55 = value_40 | value_38;
                while (1) {
                    value_56 = value_55;
                    if (value_35 >= value_31)
                        break;
                    value_57 = value_35++;
                    value_52 = pointer_2[value_57];
                    if (value_35 >= value_31)
                        goto LABEL_167;
                    value_60 = value_35++;
                    value_58 = pointer_2[value_60];
                    if (value_35 < value_31) {
                    LABEL_171:
                        value_61 = value_35++;
                        value_59 = pointer_2[value_61];
                        goto LABEL_172;
                    }
                LABEL_168:
                    value_59 = 0;
                LABEL_172:
                    value_55 = (value_58 << 8) | value_59;
                    if (value_56 <= (int)value_1 && value_55 > (int)value_1)
                        goto LABEL_177;
                    --value_54;
                    value_28 = 1;
                    if (!value_54)
                        goto LABEL_175;
                }
                value_52 = 0;
            LABEL_167:
                value_58 = 0;
                if (value_35 < value_31)
                    goto LABEL_171;
                goto LABEL_168;
            }
        LABEL_175:
            stbtt_get_subrs = 0;
            value_33 = 0;
        } else {
            if ((uint32)value_93 > value_31)
                goto LABEL_241;
            if ((uint32)value_93 >= value_31)
                value_52 = 0;
            else
                value_52 = pointer_2[value_93];
        LABEL_177:
            value_62 = value_52;
            pointer_3 = (uint8 *)pointer_7[17];
            value_63 = pointer_7[18];
            value_64 = pointer_7[9];
            pointer_8 = (uint8 *)pointer_7[10];
            stbtt_cff_index_get_2 = stbtt__cff_index_get_125a80(pointer_3, value_63, value_62);
            stbtt_get_subrs = stbtt__get_subrs_125e50(value_64, pointer_8, stbtt_cff_index_get_2, value_65);
            value_28 = 1;
        }
        pointer_8 = (uint8 *)stbtt_get_subrs;
    LABEL_179:
        value_94 = value_33;
    LABEL_180:
        value_4 = 0;
        if ((int)value_5 <= 0 || (int)value_101 > 9)
            return value_4;
        value_5 = (uint32)(value_5 - 1);
        pointer_4 = pointer_8;
        value_66 = (int)*((float *)&value_95 + value_5);
        buffer_1[(int)value_101] = stbtt_cff_index_get_4;
        pointer_5 = &value_94;
        if (value_8 != 10) {
            pointer_4 = (uint8 *)pointer_7[13];
            pointer_5 = pointer_6;
        }
        value_67 = *pointer_5;
        if (*pointer_5 < 0)
            goto LABEL_241;
        value_68 = 0;
        value_69 = 0;
        value_70 = 0;
        if (HIGH32(value_67)) {
            value_69 = 1;
            value_70 = *pointer_4 << 8;
        }
        if (value_69 < HIGH32(value_67)) {
            value_71 = value_69++;
            value_68 = pointer_4[value_71];
        }
        value_72 = value_70 | value_68;
        value_73 = ((value_72 >= 0x4D8) << 10) | 0x6B;
        if (value_72 >= 0x846C)
            value_73 = 0x8000;
        value_74 = 0;
        value_75 = value_66 + value_73;
        stbtt_cff_index_get_3 = 0;
        if (value_75 < value_72) {
            value_76 = value_28;
            stbtt_cff_index_get_3 = stbtt__cff_index_get_125a80(pointer_4, value_67 & 0x7FFFFFFF00000000LL | value_69, value_75);
            value_28 = value_76;
        }
        *(uint64 *)&stbtt_cff_index_get_4 = stbtt_cff_index_get_3;
        *((uint64 *)&stbtt_cff_index_get_4 + 1) = value_74;
        if (HIGH32(value_74)) {
            DWORD2(stbtt_cff_index_get_4) = 0;
            value_102 = value_28;
            value_101 = (uint32)(value_101 + 1);
            goto LABEL_4;
        }
        return 0;
    case 0xBu:
        if ((int)value_101 <= 0)
            return 0;
        value_101 = (uint32)(value_101 - 1);
        stbtt_cff_index_get_4 = buffer_1[value_101];
        goto LABEL_4;
    case 0xCu:
        value_4 = 0;
        if ((int)value_7 >= (int)stbtt_cff_index_get)
            return value_4;
        DWORD2(stbtt_cff_index_get_4) = DWORD2(stbtt_cff_index_get) + 2;
        switch (AT(uint8, stbtt_cff_index_get_4, value_7)) {
        case '"':
            if ((int)value_5 < 7)
                return value_4;
            LOW32(wide_9) = value_97;
            wide_10 = (uint32)value_96;
            vector_10.m128_i32[0] = HIGH32(value_97);
            LOW32(wide_11) = value_98;
            stbtt__csctx_rccurve_to_127310(arg_2, *(float *)&value_95, 0.0, *((float *)&value_95 + 1), *(float *)&value_96,
                                           *((float *)&value_96 + 1), 0.0);
            amount_5 = vector_10.m128_f32[0];
            amount_6 = *(float *)&wide_11;
            amount_7 = 0.0;
            amount_8 = 0.0;
            value_20 = arg_2;
            LOW32(amount_9) = wide_10 ^ wide_7;
            amount_10 = *(float *)&wide_9;
            break;
        case '#':
            if ((int)value_5 < 13)
                return value_4;
            LOW32(wide_9) = HIGH32(value_98);
            vector_10.m128_i32[0] = value_99;
            LOW32(wide_11) = value_98;
            LOW32(wide_10) = HIGH32(value_99);
            amount_27 = amount_26;
            amount_28 = buffer_2[0];
            stbtt__csctx_rccurve_to_127310(arg_2, *(float *)&value_95, *((float *)&value_95 + 1), *(float *)&value_96,
                                           *((float *)&value_96 + 1), *(float *)&value_97, *((float *)&value_97 + 1));
            amount_10 = *(float *)&wide_11;
            amount_7 = *(float *)&wide_9;
            amount_5 = vector_10.m128_f32[0];
            amount_9 = *(float *)&wide_10;
            amount_6 = amount_27;
            amount_8 = amount_28;
            value_20 = arg_2;
            break;
        case '$':
            if ((int)value_5 < 9)
                return value_4;
            LOW32(wide_11) = HIGH32(value_97);
            amount_27 = *((float *)&value_95 + 1);
            amount_28 = *((float *)&value_96 + 1);
            LOW32(wide_10) = HIGH32(value_98);
            LOW32(wide_9) = value_98;
            vector_10.m128_i32[0] = value_99;
            stbtt__csctx_rccurve_to_127310(arg_2, *(float *)&value_95, *((float *)&value_95 + 1), *(float *)&value_96,
                                           *((float *)&value_96 + 1), *(float *)&value_97, 0.0);
            amount_9 = *(float *)&wide_10;
            amount_5 = *(float *)&wide_9;
            amount_6 = vector_10.m128_f32[0];
            amount_7 = 0.0;
            value_20 = arg_2;
            LOW32(amount_8) = AS_UINT32((float)(amount_28 + amount_27) + *(float *)&wide_10) ^ wide_7;
            amount_10 = *(float *)&wide_11;
            break;
        case '%':
            if ((int)value_5 < 11)
                return value_4;
            wide_11 = value_99;
            wide_9 = value_98;
            wide_4 = LOW32(amount_26);
            vector_7 = v_addps(v_addps(v_addps(v_addps((Vec128)value_95, (Vec128)value_96), (Vec128)value_97), (Vec128)value_98),
                               (Vec128)value_99);
            vector_8 = (Vec128)(*(uint128 *)&vector_7 & wide_6);
            vector_9 = v_shufps(vector_8, vector_8, 245);
            if (AS_FLOAT(vector_7.m128_i32[0] & wide_6) <= vector_9.m128_f32[0])
                wide_4 = *(uint128 *)&vector_7 ^ wide_8;
            LOW32(wide_5) = vector_7.m128_i32[1];
            *(uint64 *)((char *)&wide_5 + 4) = JOIN64(vector_7.m128_u32[3], vector_7.m128_u32[1]);
            HIGH32(wide_5) = vector_7.m128_i32[3];
            wide_10 = wide_4;
            vector_10 = v_blendvps((Vec128)LOW32(amount_26), (Vec128)(wide_5 ^ wide_8), v_cmpltss(vector_9, vector_8));
            stbtt__csctx_rccurve_to_127310(arg_2, *(float *)&value_95, *((float *)&value_95 + 1), *(float *)&value_96,
                                           *((float *)&value_96 + 1), *(float *)&value_97, *((float *)&value_97 + 1));
            amount_10 = *(float *)&wide_9;
            amount_5 = *(float *)&wide_11;
            amount_6 = *(float *)&wide_10;
            amount_8 = vector_10.m128_f32[0];
            value_20 = arg_2;
            amount_7 = *((float *)&wide_9 + 1);
            amount_9 = *((float *)&wide_11 + 1);
            break;
        default:
            return value_4;
        }
        goto LABEL_120;
    case 0xEu:
        stbtt__csctx_close_shape_1274c0(arg_2);
        return 1;
    case 0x13u:
    case 0x14u:
        if (value_103)
            value_9 = (uint32)((int)value_5 / 2 + value_100);
        else
            value_9 = value_100;
        value_42 = value_9 + 7;
        value_100 = value_9;
        value_43 = value_9 + 14;
        if (value_42 >= 0)
            value_43 = value_42;
        DWORD2(stbtt_cff_index_get) = value_7 + (value_43 >> 3);
        if (SDWORD2(stbtt_cff_index_get) < 0 || (int)stbtt_cff_index_get < SDWORD2(stbtt_cff_index_get))
            goto LABEL_241;
        DWORD2(stbtt_cff_index_get_4) = DWORD2(stbtt_cff_index_get);
        goto LABEL_127;
    case 0x15u:
        if ((int)value_5 < 2)
            return 0;
        value_29 = (uint32)(value_5 - 2);
        value_30 = (uint32)(value_5 - 1);
        *(uint64 *)&amount_12 = *((uint32 *)&value_95 + value_29);
    LABEL_100:
        *(uint64 *)&amount_11 = *((uint32 *)&value_95 + value_30);
        goto LABEL_101;
    case 0x16u:
        if ((int)value_5 <= 0)
            return 0;
        amount_11 = 0.0;
        *(uint64 *)&amount_12 = *((uint32 *)&value_95 + (uint32)(value_5 - 1));
    LABEL_101:
        stbtt__csctx_rline_to_127230(arg_2, AS(vec_f4, amount_12), amount_11);
    LABEL_127:
        value_103 = 0;
        LOW32(value_5) = 0;
        goto LABEL_4;
    case 0x18u:
        value_4 = 0;
        if ((int)value_5 < 8)
            return value_4;
        *(uint64 *)&wide_11 = value_1;
        value_14 = -6;
        do {
            stbtt__csctx_rccurve_to_127310(arg_2, *((float *)&value_98 + value_14), *((float *)&value_98 + value_14 + 1),
                                           *((float *)&value_99 + value_14), *((float *)&value_99 + value_14 + 1), buffer_2[value_14 - 1],
                                           buffer_2[value_14]);
            value_14 += 6;
        } while (value_14 < (uint32)(value_5 - 2) - 11LL);
        value_1 = wide_11;
        if ((int)value_14 + 7 >= (int)value_5)
            return value_4;
        vector_1 = v_addps((Vec128) * (uint64 *)((char *)&value_98 + 4 * value_14), (Vec128)AT(uint64, arg_2, 16));
        AT(uint64, arg_2, 16) = vector_1.m128_u64[0];
        vector_2 = (Vec128)v_cvttps2dq(vector_1);
        if (*(uint32 *)arg_2) {
            if (AT(uint32, arg_2, 28) < vector_2.m128i_i32[0] || !AT(uint32, arg_2, 4))
                AT(uint32, arg_2, 28) = vector_2.m128i_i32[0];
            if (AT(uint32, arg_2, 36) < vector_2.m128i_i32[1] || !AT(uint32, arg_2, 4))
                AT(uint32, arg_2, 36) = vector_2.m128i_i32[1];
            if (AT(uint32, arg_2, 24) > vector_2.m128i_i32[0] || !AT(uint32, arg_2, 4))
                AT(uint32, arg_2, 24) = vector_2.m128i_i32[0];
            if (AT(uint32, arg_2, 32) > vector_2.m128i_i32[1] || !AT(uint32, arg_2, 4))
                AT(uint32, arg_2, 32) = vector_2.m128i_i32[1];
            AT(uint32, arg_2, 4) = 1;
            value_15 = AT(uint32, arg_2, 48);
        } else {
            value_15 = AT(uint32, arg_2, 48);
            value_48 = AT(uint64, arg_2, 40);
            value_49 = 14LL * value_15;
            *(uint8 *)(value_48 + value_49 + 12) = 2;
            AT(uint32, value_48, value_49) = v_pshuflw(vector_2, 232).m128i_u32[0];
            *(uint64 *)(value_48 + value_49 + 4) = 0;
        }
        LOW32(value_5) = 0;
        AT(uint32, arg_2, 48) = value_15 + 1;
        goto LABEL_4;
    case 0x19u:
        value_4 = 0;
        if ((int)value_5 < 8)
            return value_4;
        value_22 = 2;
        while (1) {
            vector_5 = v_addps((Vec128) * (uint64 *)((char *)&value_94 + 4 * value_22), (Vec128)AT(uint64, arg_2, 16));
            AT(uint64, arg_2, 16) = vector_5.m128_u64[0];
            vector_6 = (Vec128)v_cvttps2dq(vector_5);
            if (*(uint32 *)arg_2)
                break;
            value_23 = AT(uint32, arg_2, 48);
            value_24 = AT(uint64, arg_2, 40);
            value_25 = 14LL * value_23;
            *(uint8 *)(value_24 + value_25 + 12) = 2;
            AT(uint32, value_24, value_25) = v_pshuflw(vector_6, 232).m128i_u32[0];
            *(uint64 *)(value_24 + value_25 + 4) = 0;
        LABEL_65:
            AT(uint32, arg_2, 48) = value_23 + 1;
            value_26 = value_22 + 2;
            value_27 = value_22 + 1 < (uint64)(uint32)(value_5 - 6);
            value_22 += 2;
            if (!value_27) {
                if ((int)value_26 + 3 >= (int)value_5)
                    return value_4;
                amount_10 = *((float *)&value_94 + value_26);
                amount_7 = *((float *)&value_94 + value_26 + 1);
                value_20 = arg_2;
                amount_8 = *((float *)&value_95 + (uint32)(value_26 + 3));
                amount_5 = *((float *)&value_95 + ((uint32)value_26 & 0xFFFFFFFE));
                amount_9 = *((float *)&value_95 + (uint32)(value_26 + 1));
                amount_6 = *((float *)&value_95 + (((uint32)value_26 + 2) & 0xFFFFFFFE));
            LABEL_120:
                stbtt__csctx_rccurve_to_127310(value_20, amount_10, amount_7, amount_5, amount_9, amount_6, amount_8);
            LABEL_195:
                LOW32(value_5) = 0;
            LABEL_4:
                DWORD2(stbtt_cff_index_get) = DWORD2(stbtt_cff_index_get_4);
                LOW32(stbtt_cff_index_get) = HIGH32(stbtt_cff_index_get_4);
                if (SDWORD2(stbtt_cff_index_get_4) >= HIGH_INT32(stbtt_cff_index_get_4))
                    return 0;
                goto LABEL_5;
            }
        }
        if (AT(uint32, arg_2, 28) < vector_6.m128i_i32[0] || !AT(uint32, arg_2, 4))
            AT(uint32, arg_2, 28) = vector_6.m128i_i32[0];
        if (AT(uint32, arg_2, 36) >= vector_6.m128i_i32[1] && AT(uint32, arg_2, 4)) {
            if (AT(uint32, arg_2, 24) > vector_6.m128i_i32[0])
                goto LABEL_78;
        } else {
            AT(uint32, arg_2, 36) = vector_6.m128i_i32[1];
            if (AT(uint32, arg_2, 24) > vector_6.m128i_i32[0])
                goto LABEL_78;
        }
        if (AT(uint32, arg_2, 4)) {
            if (AT(uint32, arg_2, 32) > vector_6.m128i_i32[1])
                goto LABEL_80;
            goto LABEL_79;
        }
    LABEL_78:
        AT(uint32, arg_2, 24) = vector_6.m128i_i32[0];
        if (AT(uint32, arg_2, 32) > vector_6.m128i_i32[1])
            goto LABEL_80;
    LABEL_79:
        if (AT(uint32, arg_2, 4)) {
        LABEL_81:
            AT(uint32, arg_2, 4) = 1;
            value_23 = AT(uint32, arg_2, 48);
            goto LABEL_65;
        }
    LABEL_80:
        AT(uint32, arg_2, 32) = vector_6.m128i_i32[1];
        goto LABEL_81;
    case 0x1Au:
    case 0x1Bu:
        if ((int)value_5 < 4)
            return 0;
        value_10 = value_5 & 1;
        value_11 = value_10 + 3;
        if ((int)value_10 + 3 < (uint32)value_5) {
            amount_1 = 0.0;
            if ((value_5 & 1) != 0)
                amount_1 = *(float *)&value_95;
            if (value_8 == 27) {
                amount_2 = 0.0;
                value_12 = arg_2;
                amount_3 = *((float *)&value_95 + value_10);
                amount_4 = *((float *)&value_95 + value_11);
            } else {
                amount_3 = amount_1;
                amount_4 = 0.0;
                value_12 = arg_2;
                amount_1 = *((float *)&value_95 + value_10);
                amount_2 = *((float *)&value_95 + value_11);
            }
            stbtt__csctx_rccurve_to_127310(value_12, amount_3, amount_1, *((float *)&value_95 + value_10 + 1),
                                           *((float *)&value_96 + value_10), amount_4, amount_2);
            if ((int)value_10 + 7 < (uint32)value_5) {
                do {
                    value_45 = (uint32)(value_10 + 7);
                    if (value_8 == 27) {
                        amount_15 = 0.0;
                        amount_16 = 0.0;
                        value_44 = arg_2;
                        amount_13 = *((float *)&value_97 + value_10);
                        amount_14 = *((float *)&value_95 + value_45);
                    } else {
                        amount_13 = 0.0;
                        amount_14 = 0.0;
                        value_44 = arg_2;
                        amount_15 = *((float *)&value_97 + value_10);
                        amount_16 = *((float *)&value_95 + value_45);
                    }
                    stbtt__csctx_rccurve_to_127310(value_44, amount_13, amount_15, *((float *)&value_97 + value_10 + 1),
                                                   *((float *)&value_98 + value_10), amount_14, amount_16);
                    value_10 += 4;
                } while ((int)value_10 + 7 < (int)value_5);
            }
        }
        goto LABEL_195;
    case 0x1Du:
        value_28 = value_102;
        goto LABEL_180;
    case 0x1Eu:
        value_13 = 0;
        value_4 = 0;
        if ((int)value_5 < 4)
            return value_4;
        goto LABEL_230;
    case 0x1Fu:
        value_21 = 0;
        value_4 = 0;
        if ((int)value_5 < 4)
            return value_4;
        while (1) {
            value_91 = value_21 + 3;
            if (value_21 + 3 >= (int)value_5)
                break;
            amount_22 = 0.0;
            amount_23 = *((float *)&value_95 + value_21);
            amount_24 = *((float *)&value_95 + value_21 + 1);
            amount_25 = *((float *)&value_96 + value_21);
            value_92 = value_5 - value_21;
            value_13 = value_21 + 4;
            if (value_92 == 5)
                amount_22 = *((float *)&value_95 + value_13);
            stbtt__csctx_rccurve_to_127310(arg_2, amount_23, 0.0, amount_24, amount_25, amount_22, *((float *)&value_95 + value_91));
        LABEL_230:
            if (value_13 + 3 >= (int)value_5)
                break;
            amount_17 = 0.0;
            amount_18 = *((float *)&value_95 + value_13 + 3);
            amount_19 = *((float *)&value_95 + value_13);
            amount_20 = *((float *)&value_95 + value_13 + 1);
            amount_21 = *((float *)&value_96 + value_13);
            value_90 = value_5 - value_13;
            value_21 = value_13 + 4;
            if (value_90 == 5)
                amount_17 = *((float *)&value_95 + value_21);
            stbtt__csctx_rccurve_to_127310(arg_2, 0.0, amount_19, amount_20, amount_21, amount_18, amount_17);
        }
        goto LABEL_195;
    default:
        value_4 = 0;
        if (value_8 <= 0x1Fu && value_8 != 28)
            return value_4;
        if (value_8 != 0xFF) {
            if (SDWORD2(stbtt_cff_index_get) < 0 || (int)stbtt_cff_index_get < SDWORD2(stbtt_cff_index_get))
            LABEL_241:
                call_abort();
            DWORD2(stbtt_cff_index_get_4) = DWORD2(stbtt_cff_index_get);
            stbtt_cff_int = (float)(int16)stbtt__cff_int_125f70((int64 *)&stbtt_cff_index_get_4);
            if ((int)value_5 > 47)
                return value_4;
        LABEL_155:
            value_51 = (int)value_5;
            LOW32(value_5) = value_5 + 1;
            *((float *)&value_95 + value_51) = stbtt_cff_int;
            goto LABEL_4;
        }
        if ((int)value_7 >= (int)stbtt_cff_index_get) {
            value_46 = 0;
        } else {
            value_46 = AT(uint8, stbtt_cff_index_get_4, value_7);
            LOW32(value_7) = DWORD2(stbtt_cff_index_get) + 2;
            if (DWORD2(stbtt_cff_index_get) + 2 < (int)stbtt_cff_index_get) {
                *((uint64 *)&stbtt_cff_index_get + 1) = (int)value_7;
                LOW32(value_7) = value_7 + 1;
                BYTE8(stbtt_cff_index_get) = *(uint8 *)(stbtt_cff_index_get_4 + *((uint64 *)&stbtt_cff_index_get + 1));
                if ((int)value_7 >= (int)stbtt_cff_index_get) {
                LABEL_138:
                    value_47 = 0;
                    if ((int)value_7 >= (int)stbtt_cff_index_get) {
                    LABEL_139:
                        LOW8(stbtt_cff_index_get) = 0;
                        goto LABEL_154;
                    }
                LABEL_153:
                    *(uint64 *)&stbtt_cff_index_get = (int)value_7;
                    LOW32(value_7) = value_7 + 1;
                    LOW8(stbtt_cff_index_get) = AT(uint8, stbtt_cff_index_get_4, stbtt_cff_index_get);
                LABEL_154:
                    DWORD2(stbtt_cff_index_get_4) = value_7;
                    stbtt_cff_int =
                        (float)((((value_46 << 16) | (BYTE8(stbtt_cff_index_get) << 8) | value_47) << 8) | (uint8)stbtt_cff_index_get) *
                        *(float *)&int_16c570;
                    if ((int)value_5 > 47)
                        return value_4;
                    goto LABEL_155;
                }
            LABEL_152:
                value_50 = (int)value_7;
                LOW32(value_7) = value_7 + 1;
                value_47 = AT(uint8, stbtt_cff_index_get_4, value_50);
                if ((int)value_7 >= (int)stbtt_cff_index_get)
                    goto LABEL_139;
                goto LABEL_153;
            }
        }
        BYTE8(stbtt_cff_index_get) = 0;
        if ((int)value_7 >= (int)stbtt_cff_index_get)
            goto LABEL_138;
        goto LABEL_152;
    }
}

// Adds a relative line to the outline and updates its bounds.
int64 stbtt__csctx_rline_to_127230(int64 arg_1, vec_f4 vector_1_in, float amount_1) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    int128 wide_1;
    int value_1, value_2;
    int64 result, value_3, value_4;

    stbtt__csctx_close_shape_1274c0(arg_1);
    vector_1.m128_f32[1] = amount_1;
    *(uint64 *)&wide_1 = v_addps((Vec128)AT(uint64, arg_1, 16), vector_1).m128_u64[0];
    *((uint64 *)&wide_1 + 1) = wide_1;
    value_1 = (int)*(float *)&wide_1;
    AT(uint128, arg_1, 8) = wide_1;
    result = (uint32)(int)*((float *)&wide_1 + 1);
    if (!*(uint32 *)arg_1) {
        value_2 = AT(uint32, arg_1, 48);
        value_3 = AT(uint64, arg_1, 40);
        value_4 = 14LL * value_2;
        *(uint8 *)(value_3 + value_4 + 12) = 1;
        AT(uint16, value_3, value_4) = value_1;
        *(uint16 *)(value_3 + value_4 + 2) = result;
        *(uint64 *)(value_3 + value_4 + 4) = 0;
        goto LABEL_19;
    }
    if (AT(uint32, arg_1, 28) >= value_1 && AT(uint32, arg_1, 4)) {
        if (AT(uint32, arg_1, 36) < (int)result)
            goto LABEL_10;
    } else {
        AT(uint32, arg_1, 28) = value_1;
        if (AT(uint32, arg_1, 36) < (int)result)
            goto LABEL_10;
    }
    if (AT(uint32, arg_1, 4)) {
        if (AT(uint32, arg_1, 24) > value_1)
            goto LABEL_14;
        goto LABEL_11;
    }
LABEL_10:
    AT(uint32, arg_1, 36) = result;
    if (AT(uint32, arg_1, 24) > value_1)
        goto LABEL_14;
LABEL_11:
    if (AT(uint32, arg_1, 4)) {
        if (AT(uint32, arg_1, 32) > (int)result)
            goto LABEL_16;
        goto LABEL_15;
    }
LABEL_14:
    AT(uint32, arg_1, 24) = value_1;
    if (AT(uint32, arg_1, 32) > (int)result) {
    LABEL_16:
        AT(uint32, arg_1, 32) = result;
        goto LABEL_17;
    }
LABEL_15:
    if (!AT(uint32, arg_1, 4))
        goto LABEL_16;
LABEL_17:
    AT(uint32, arg_1, 4) = 1;
    value_2 = AT(uint32, arg_1, 48);
LABEL_19:
    AT(uint32, arg_1, 48) = value_2 + 1;
    return result;
}

// Adds a relative cubic curve to the outline and updates bounds.
int64 stbtt__csctx_rccurve_to_127310(int64 arg_1, float amount_1, float amount_2, float amount_3, float amount_4, float amount_5,
                                     float amount_6) {
    float amount_7, amount_8, amount_9, amount_10;
    int value_1, value_2, value_3, value_4, value_5, value_6, value_7, value_8, value_9, value_10;
    int64 result, value_11, value_12;

    amount_7 = amount_1 + AT(float, arg_1, 16);
    amount_8 = amount_2 + AT(float, arg_1, 20);
    value_1 = (int)amount_7;
    value_2 = (int)amount_8;
    amount_9 = (float)(amount_7 + amount_3) + amount_5;
    amount_10 = (float)(amount_8 + amount_4) + amount_6;
    value_3 = (int)(float)(amount_7 + amount_3);
    result = (uint32)(int)(float)(amount_8 + amount_4);
    AT(float, arg_1, 16) = amount_9;
    AT(float, arg_1, 20) = amount_10;
    value_4 = (int)amount_9;
    value_5 = (int)amount_10;
    if (!*(uint32 *)arg_1) {
        value_10 = AT(uint32, arg_1, 48);
        value_11 = AT(uint64, arg_1, 40);
        value_12 = 14LL * value_10;
        *(uint8 *)(value_11 + value_12 + 12) = 4;
        AT(uint16, value_11, value_12) = value_4;
        *(uint16 *)(value_11 + value_12 + 2) = value_5;
        *(uint16 *)(value_11 + value_12 + 4) = value_1;
        *(uint16 *)(value_11 + value_12 + 6) = value_2;
        *(uint16 *)(value_11 + value_12 + 8) = value_3;
        *(uint16 *)(value_11 + value_12 + 10) = result;
        goto LABEL_25;
    }
    value_6 = AT(uint32, arg_1, 28);
    if (value_6 < value_4 || !AT(uint32, arg_1, 4)) {
        value_6 = (int)amount_9;
        AT(uint32, arg_1, 28) = value_4;
    }
    value_7 = AT(uint32, arg_1, 36);
    if (value_7 < value_5 || !AT(uint32, arg_1, 4)) {
        value_7 = (int)amount_10;
        AT(uint32, arg_1, 36) = value_5;
    }
    value_8 = AT(uint32, arg_1, 24);
    if (value_8 > value_4 || !AT(uint32, arg_1, 4)) {
        value_8 = (int)amount_9;
        AT(uint32, arg_1, 24) = value_4;
    }
    value_9 = AT(uint32, arg_1, 32);
    if (value_9 > value_5 || !AT(uint32, arg_1, 4)) {
        value_9 = (int)amount_10;
        AT(uint32, arg_1, 32) = value_5;
    }
    AT(uint32, arg_1, 4) = 1;
    if (value_6 < value_1) {
        value_6 = (int)amount_7;
        AT(uint32, arg_1, 28) = value_1;
        if (value_7 >= value_2) {
        LABEL_16:
            if (value_8 <= value_1)
                goto LABEL_17;
            goto LABEL_28;
        }
    } else if (value_7 >= value_2) {
        goto LABEL_16;
    }
    value_7 = (int)amount_8;
    AT(uint32, arg_1, 36) = value_2;
    if (value_8 <= value_1) {
    LABEL_17:
        if (value_9 <= value_2)
            goto LABEL_18;
        goto LABEL_29;
    }
LABEL_28:
    value_8 = (int)amount_7;
    AT(uint32, arg_1, 24) = value_1;
    if (value_9 <= value_2) {
    LABEL_18:
        if (value_6 >= value_3)
            goto LABEL_19;
        goto LABEL_30;
    }
LABEL_29:
    value_9 = (int)amount_8;
    AT(uint32, arg_1, 32) = value_2;
    if (value_6 >= value_3) {
    LABEL_19:
        if (value_7 >= (int)result)
            goto LABEL_20;
        goto LABEL_31;
    }
LABEL_30:
    AT(uint32, arg_1, 28) = value_3;
    if (value_7 >= (int)result) {
    LABEL_20:
        if (value_8 <= value_3)
            goto LABEL_21;
    LABEL_32:
        AT(uint32, arg_1, 24) = value_3;
        if (value_9 <= (int)result)
            goto LABEL_23;
        goto LABEL_22;
    }
LABEL_31:
    AT(uint32, arg_1, 36) = result;
    if (value_8 > value_3)
        goto LABEL_32;
LABEL_21:
    if (value_9 > (int)result)
    LABEL_22:
        AT(uint32, arg_1, 32) = result;
LABEL_23:
    AT(uint32, arg_1, 4) = 1;
    value_10 = AT(uint32, arg_1, 48);
LABEL_25:
    AT(uint32, arg_1, 48) = value_10 + 1;
    return result;
}

// Closes the current contour with a line back to its start.
void stbtt__csctx_close_shape_1274c0(int64 arg_1) {
    float amount_1, amount_2;
    int value_1, value_2, value_3;
    int64 value_4, value_5;

    amount_1 = AT(float, arg_1, 8);
    amount_2 = AT(float, arg_1, 12);
    if (amount_1 != AT(float, arg_1, 16) || amount_2 != AT(float, arg_1, 20)) {
        value_1 = (int)amount_1;
        value_2 = (int)amount_2;
        if (!*(uint32 *)arg_1) {
            value_3 = AT(uint32, arg_1, 48);
            value_4 = AT(uint64, arg_1, 40);
            value_5 = 14LL * value_3;
            *(uint8 *)(value_4 + value_5 + 12) = 2;
            AT(uint16, value_4, value_5) = value_1;
            *(uint16 *)(value_4 + value_5 + 2) = value_2;
            *(uint64 *)(value_4 + value_5 + 4) = 0;
            goto LABEL_21;
        }
        if (AT(uint32, arg_1, 28) >= value_1 && AT(uint32, arg_1, 4)) {
            if (AT(uint32, arg_1, 36) < value_2)
                goto LABEL_12;
        } else {
            AT(uint32, arg_1, 28) = value_1;
            if (AT(uint32, arg_1, 36) < value_2)
                goto LABEL_12;
        }
        if (AT(uint32, arg_1, 4)) {
            if (AT(uint32, arg_1, 24) > value_1)
                goto LABEL_16;
            goto LABEL_13;
        }
    LABEL_12:
        AT(uint32, arg_1, 36) = value_2;
        if (AT(uint32, arg_1, 24) > value_1)
            goto LABEL_16;
    LABEL_13:
        if (AT(uint32, arg_1, 4)) {
            if (AT(uint32, arg_1, 32) > value_2)
                goto LABEL_18;
        LABEL_17:
            if (AT(uint32, arg_1, 4)) {
            LABEL_19:
                AT(uint32, arg_1, 4) = 1;
                value_3 = AT(uint32, arg_1, 48);
            LABEL_21:
                AT(uint32, arg_1, 48) = value_3 + 1;
                return;
            }
        LABEL_18:
            AT(uint32, arg_1, 32) = value_2;
            goto LABEL_19;
        }
    LABEL_16:
        AT(uint32, arg_1, 24) = value_1;
        if (AT(uint32, arg_1, 32) > value_2)
            goto LABEL_18;
        goto LABEL_17;
    }
}

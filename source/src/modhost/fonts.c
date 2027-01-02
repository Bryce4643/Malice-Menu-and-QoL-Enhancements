// ============================================================================
//  Fonts
//  The fonts of the overlay and of the game.
//
//  In this file:
//    Fonts                                        197
// ============================================================================

#include "functions.h"

// ============================================================================
//  Fonts
// ============================================================================

// Adds a font with its size and spacing to a list of at most 128.
int64 register_overlay_font(int64 arg_1, int arg_2, float amount_1, float amount_2) {
    int64 value_1, result, value_2;

    value_1 = fonts_int_20ec20;
    result = 0;
    if (fonts_int_20ec20 != 128) {
        result = (uint32)++fonts_int_20ec20;
        value_2 = 3 * value_1;
        *((uint64 *)&fonts_data_20ec30 + value_2) = arg_1;
        *((uint32 *)&fonts_data_20ec30 + 2 * value_2 + 2) = arg_2;
        *((float *)&fonts_data_20ec30 + 2 * value_2 + 3) = amount_1;
        *((float *)&fonts_data_20ec30 + 2 * value_2 + 4) = amount_2;
    }
    return result;
}

// Tells whether an id names a registered font.
bool is_registered_font_id(int arg_1) {
    return arg_1 > 0 && fonts_int_20ec20 >= arg_1;
}

// Returns the spacing value of a registered font.
float get_font_line_spacing(int arg_1, double amount_1) {
    float *buffer_1;

    buffer_1 = (float *)((char *)&fonts_data_20ec30 + 24 * (uint32)(arg_1 - 1));
    if (fonts_int_20ec20 < arg_1)
        buffer_1 = 0;
    if (arg_1 <= 0)
        buffer_1 = 0;
    return buffer_1[3];
}

// Returns the sum of size and spacing of a registered font.
float get_font_line_height(int arg_1, double amount_1) {
    float *pointer_1;

    pointer_1 = (float *)((char *)&fonts_data_20ec30 + 24 * (uint32)(arg_1 - 1));
    if (fonts_int_20ec20 < arg_1)
        pointer_1 = 0;
    if (arg_1 <= 0)
        pointer_1 = 0;
    return pointer_1[3] + pointer_1[4];
}

// Asks a registered font for the size and advance of one character.
bool get_font_glyph_metrics(int arg_1, int builtin_glyph_index, int64 arg_2, vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    int value_1, value_2, map_codepoint_to_glyph_2, value_3, value_4, value_5;
    Vec128 vector_2, vector_3, vector_4, vector_5, vector_6;
    float amount_1;
    Vec128 vector_7;

    value_1 = fonts_int_20ec20;
    vector_1.m128_f32[0] = (float)(vector_1.m128_f32[0] * *(float *)&int_16c7a8) + *(float *)&int_16c700;
    vector_2 = mm_cvtepi32_ps(mm_cvttps_epi32(vector_1));
    vector_2.m128_f32[0] = vector_2.m128_f32[0] * *(float *)&int_16c6b0;
    *(uint128 *)arg_2 = 0;
    AT(uint64, arg_2, 16) = 0;
    if (arg_1 > 0 && value_1 >= arg_1 &&
        (**((uint8(***)(uint64, uint64, int64)) & fonts_data_20ec30 + 3 * (uint32)(arg_1 - 1)))(
            *((uint32 *)&fonts_data_20ec30 + 6 * (uint32)(arg_1 - 1) + 2), (uint32)builtin_glyph_index, arg_2)) {
        value_2 = AT(uint32, arg_2, 12);
    } else {
        map_codepoint_to_glyph_2 = map_codepoint_to_glyph(builtin_glyph_index);
        get_builtin_glyph_metrics(&amount_1, map_codepoint_to_glyph_2);
        vector_3 = vector_2;
        vector_3.m128_f32[0] = vector_2.m128_f32[0] / (float)vector_7.m128i_i32[3];
        vector_4 = mm_mul_ps(mm_shuffle_ps(vector_3, vector_3, 0), mm_cvtepi32_ps(mm_sub_epi32((Vec128)0LL, mm_loadl_epi64(&vector_7))));
        vector_5 = mm_cmplt_ps(vector_4, (Vec128)block_16c010);
        vector_6 = (Vec128)mm_cvttps_epi32(
            mm_add_ps(mm_or_ps(mm_and_ps(vector_5, (Vec128)block_16bdd0), mm_andnot_ps(vector_5, (Vec128)block_16c210)), vector_4));
        if (map_codepoint_to_glyph_2)
            value_2 = (int)(float)((float)((float)value_4 * vector_3.m128_f32[0]) +
                                   data_16d108[(float)((float)value_4 * vector_3.m128_f32[0]) < 0.0]);
        else
            value_2 = 0;
        value_3 = (int)(float)((float)(vector_3.m128_f32[0] * (float)value_5) +
                               data_16d108[(float)(vector_3.m128_f32[0] * (float)value_5) < 0.0]);
        *(float *)arg_2 = amount_1 * vector_3.m128_f32[0];
        mm_storel_ps((double *)(arg_2 + 4), vector_6);
        AT(uint32, arg_2, 12) = value_2;
        AT(uint32, arg_2, 16) = value_3;
        AT(uint32, arg_2, 20) = map_codepoint_to_glyph_2 + 1;
    }
    return value_2 > 0;
}

// Draws one character of a registered font through the picture cache.
int64 draw_font_glyph(int arg_1, int arg_2, int64 arg_3, vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    int64 result, value_6, value_7, value_10;
    int value_1, value_2, value_3;
    Vec128 vector_2;
    uint32 value_4, value_5;
    float amount_1;
    int128 wide_1;
    int16 value_8, value_9;
    char (*current_rasterize_builtin_glyph)(int64, int64, int64);
    uint32 *pointer_1;

    result = 0;
    if (arg_1 > 0 && fonts_int_20ec20 >= arg_1) {
        value_1 = AT(uint32, arg_3, 12);
        result = 0;
        if (value_1 > 0 && (uint32)value_1 <= 0x400) {
            value_2 = AT(uint32, arg_3, 16);
            if ((uint32)(value_2 - 1025) >= 0xFFFFFC00) {
                value_3 = AT(uint32, arg_3, 20);
                if (value_3) {
                    value_7 = 2147483649LL;
                    amount_1 = (float)(value_3 - 1);
                    vector_2.m128_u64[0] = 0;
                    value_4 = 2 * value_1;
                    if (value_4 >= 0x400)
                        LOW16(value_4) = 1024;
                    wide_1 = 0;
                    value_8 = value_4;
                    value_5 = 2 * value_2;
                    if (value_5 >= 0x400)
                        LOW16(value_5) = 1024;
                    value_9 = value_5;
                    value_10 = 1;
                    current_rasterize_builtin_glyph = rasterize_builtin_glyph;
                    value_6 = 0;
                } else {
                    pointer_1 = (uint32 *)((char *)&fonts_data_20ec30 + 24 * (uint32)(arg_1 - 1));
                    value_7 = (uint32)-arg_1;
                    vector_1.m128_f32[0] = (float)(vector_1.m128_f32[0] * *(float *)&int_16c7a8) + *(float *)&int_16c700;
                    amount_1 = (float)arg_2;
                    *(float *)&wide_1 = mm_cvtepi32_ps(mm_cvttps_epi32(vector_1)).m128_f32[0] * *(float *)&int_16c6b0;
                    vector_2 = mm_cvtepi32_ps((Vec128)AT(uint64, arg_3, 4));
                    mm_storel_ps((double *)((char *)&wide_1 + 4), vector_2);
                    HIGH32(wide_1) = 0;
                    value_8 = value_1;
                    value_9 = value_2;
                    value_10 = 1;
                    current_rasterize_builtin_glyph = *(char (**)(int64, int64, int64))(*(uint64 *)pointer_1 + 8LL);
                    value_6 = pointer_1[2];
                }
                return ((char (*)())draw_cached_picture)(&value_7, current_rasterize_builtin_glyph, value_6, *(double *)vector_2.m128_u64);
            }
        }
    }
    return result;
}

// Draws a character of the built-in font at a wanted size through the cache.
int64 draw_builtin_glyph(int arg_1, int arg_2, int arg_3, int64 arg_4) {
    int16 value_1, value_2, value_4, value_5;
    int64 value_3, value_6;
    float amount_1;
    int128 wide_1;

    value_3 = 2147483649LL;
    amount_1 = (float)arg_1;
    wide_1 = 0;
    value_1 = 2 * arg_2;
    value_2 = 1024;
    if ((uint32)(2 * arg_2) >= 0x400)
        value_1 = 1024;
    if (arg_2 <= 0)
        value_1 = 1;
    value_4 = value_1;
    if ((uint32)(2 * arg_3) < 0x400)
        value_2 = 2 * arg_3;
    if (arg_3 <= 0)
        value_2 = 1;
    value_5 = value_2;
    value_6 = 1;
    return ((char (*)())draw_cached_picture)(&value_3, rasterize_builtin_glyph, 0, arg_4);
}

// Renders a built-in glyph into pixels and compresses them block by block.
#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/modhost/fonts.s.
char rasterize_builtin_glyph(int64 arg_1, int64 arg_2, int64 arg_3) {
    int value_1, value_2, value_3, value_4, value_5, value_6, i, value_8, value_9, value_10, value_11, value_13, value_14, value_16;
    int value_17, value_20;
    int64 value_7, j, value_15, value_18, value_19;
    uint32 value_12, utf8_codepoint;
    float amount_1, amount_2;
    uint32 buffer_1[17];
    uint8 buffer_2[4];

    value_19 = arg_2;
    utf8_codepoint = (int)AT(float, arg_2, 8);
    get_builtin_glyph_metrics(buffer_2, utf8_codepoint);
    if (arg_3) {
        value_1 = AT(uint16, value_19, 30);
        value_2 = AT(uint32, value_19, 32);
        value_3 = value_2;
        value_18 = (uint32)(value_2 + value_1);
        value_20 = -value_2;
        if ((int)value_18 > -value_2) {
            value_4 = AT(uint16, value_19, 28);
            amount_1 = (float)value_13 / (float)value_4;
            amount_2 = (float)value_14 / (float)value_1;
            value_5 = value_4 + value_3;
            value_16 = value_4 + value_3 - 1;
            value_17 = value_18 - 1;
            value_6 = value_20;
            do {
                for (i = value_20; i < value_5; arg_3 = value_7 + 16) {
                    value_15 = arg_3;
                    for (j = 0; j != 16; ++j) {
                        value_8 = i + (j & 3);
                        if (value_8 >= value_5)
                            value_8 = value_16;
                        value_9 = value_6 + ((uint32)j >> 2);
                        if (value_9 >= (int)value_18)
                            value_9 = value_17;
                        value_10 = AT(uint32, value_19, 36);
                        value_11 =
                            16843009 * (int)(float)((float)(render_symbol_glyph_coverage(
                                                                utf8_codepoint, (float)((float)value_8 + *(float *)&int_16c700) * amount_1,
                                                                (float)((float)value_9 + *(float *)&int_16c700) * amount_2) *
                                                            *(float *)&int_16c898) +
                                                    *(float *)&int_16c700);
                        if (value_10) {
                            value_12 = BYTE1(value_11);
                            if (BYTE2(value_11) > (uint32)BYTE1(value_11))
                                value_12 = BYTE2(value_11);
                            if (value_12 <= (uint8)value_11)
                                value_12 = (uint8)value_11;
                            value_11 = (value_12 << 24) | value_11 & 0xFFFFFF;
                        }
                        buffer_1[j] = value_11;
                    }
                    value_7 = value_15;
                    encode_bc_texture_block(buffer_1, value_15);
                    i += 4;
                }
                value_6 += 4;
            } while (value_6 < (int)value_18);
        }
    }
    return 1;
}
#endif

// Adds up the advances of all characters of a text in a registered font.
float measure_font_text_width(uint32 arg_1, int64 arg_2, float amount_1) {
    uint32 builtin_glyph_index;
    float amount_2, value_1;
    float buffer_1[6];
    uint8 *pointer_1;

    amount_2 = amount_1;
    pointer_1 = (uint8 *)arg_2;
    buffer_1[5] = 0.0;
    builtin_glyph_index = next_builtin_glyph_index(&pointer_1);
    if (!builtin_glyph_index)
        return 0.0;
    value_1 = 0.0;
    do {
        get_font_glyph_metrics(arg_1, builtin_glyph_index, buffer_1, AS(vec_f4, amount_2));
        value_1 = value_1 + buffer_1[0];
        builtin_glyph_index = next_builtin_glyph_index(&pointer_1);
    } while (builtin_glyph_index);
    return value_1;
}

// Clears the list of registered fonts.
int64 reset_font_list(void) {
    int64 result;

    result = memset();
    fonts_int_20ec20 = 0;
    return result;
}

// Returns the coverage of one pixel of a built-in glyph, computed for drawn symbols.
#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/modhost/fonts.s.
char get_builtin_font_pixel(int utf8_codepoint, int arg_1, int arg_2) {
    int value_1;

    if (utf8_codepoint >= 211) {
        return (int)(float)((float)(render_symbol_glyph_coverage((float)arg_1 + *(float *)&int_16c700, (float)arg_2 + *(float *)&int_16c700,
                                                                 *(float *)&int_16c594) *
                                    *(float *)&int_16c898) +
                            *(float *)&int_16c700);
    } else {
        memcpy_import();
        LOW8(value_1) = -1;
    }
    return value_1;
}
#endif

// Returns true for glyph indices below 211, which have bitmap data.
bool is_atlas_glyph_index(int arg_1) {
    return arg_1 < 211;
}

// Computes the coverage of a pixel for symbol glyphs from shapes.
#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/modhost/fonts.s.
vec_f4 render_symbol_glyph_coverage(int utf8_codepoint, vec_f4 vector_1_in, vec_f4 vector_2_in, float amount_1) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2 = {.f4 = vector_2_in};
    int value_1, value_2, value_3, value_4, value_5, value_7;
    Vec128 result, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_12, vector_13,
        vector_14;
    float amount_2, amount_3, amount_4, amount_5, fminf_2, fmaxf_2, amount_6, amount_7, builtin_font_pixel, amount_8;
    uint64 value_6;
    int32 value_8;
    int64 value_9;

    if (utf8_codepoint > 210) {
        value_1 = 29;
        if (utf8_codepoint == 226)
            value_1 = 18;
    } else {
        value_1 = fonts_data_184140[utf8_codepoint];
    }
    result = 0;
    if (vector_1.m128_f32[0] >= 0.0 && vector_2.m128_f32[0] >= 0.0 && vector_2.m128_f32[0] <= *(float *)&fonts_int_16c7bc) {
        amount_2 = (float)value_1;
        if (vector_1.m128_f32[0] <= (float)value_1) {
            if (utf8_codepoint >= 211) {
                value_6 = (uint32)(utf8_codepoint - 211);
                vector_2.m128_f32[0] = vector_2.m128_f32[0] + *(float *)&fonts_int_16c748;
                vector_1.m128_f32[0] = vector_1.m128_f32[0] + (float)(amount_2 * *(float *)&int_16c744);
                value_7 = fonts_data_184220[4 * value_6 + 2];
                value_8 = vector_1.m128_i32[0];
                switch (fonts_data_184220[4 * value_6 + 2]) {
                case 0u:
                    LOW32(amount_4) = vector_1.m128_i32[0] & block_16bde0;
                    LOW32(amount_5) = vector_2.m128_i32[0] & block_16bde0;
                    vector_3 = (Vec128)(uint32)fonts_int_16c6b4;
                    vector_3.m128_f32[0] =
                        (float)((float)(*(float *)&fonts_int_16c6b4 * amount_4) + (float)(amount_5 * *(float *)&fonts_int_16c6b4)) /
                        *(float *)&fonts_int_16c914;
                    vector_4 = (Vec128)(uint32)int_16c594;
                    vector_4.m128_f32[0] = fminf(*(float *)&int_16c594, vector_3.m128_f32[0]);
                    vector_3.m128_f32[0] =
                        mm_andnot_ps(mm_cmplt_ss(vector_3, (Vec128)0LL), vector_4).m128_f32[0] * *(float *)&fonts_int_16c68c;
                    fminf_2 = fsqrt((float)((float)(amount_4 + vector_3.m128_f32[0]) * (float)(amount_4 + vector_3.m128_f32[0])) +
                                    (float)((float)(vector_3.m128_f32[0] + amount_5) * (float)(vector_3.m128_f32[0] + amount_5)));
                    goto LABEL_29;
                case 1u:
                    fmaxf_2 =
                        fsqrt((float)(vector_1.m128_f32[0] * vector_1.m128_f32[0]) + (float)(vector_2.m128_f32[0] * vector_2.m128_f32[0])) +
                        *(float *)&fonts_int_16c9a4;
                    goto LABEL_27;
                case 2u:
                    fmaxf_2 = fmaxf(AS_FLOAT(vector_1.m128_i32[0] & block_16bde0), AS_FLOAT(vector_2.m128_i32[0] & block_16bde0)) +
                              *(float *)&fonts_int_16c874;
                    goto LABEL_27;
                case 3u:
                case 4u:
                    goto LABEL_16;
                case 7u:
                    vector_5 = mm_add_ps(mm_shuffle_ps(vector_1, vector_1, 0), (Vec128)fonts_block_16b8e0);
                    vector_6 = mm_add_ps(mm_shuffle_ps(vector_2, vector_2, 0), (Vec128)fonts_block_16b150);
                    vector_7 = mm_div_ps(
                        mm_add_ps(mm_mul_ps((Vec128)fonts_block_16ba80, vector_5), mm_mul_ps((Vec128)fonts_block_16bbd0, vector_6)),
                        (Vec128)fonts_block_16c020);
                    vector_8 = mm_and_ps(mm_cmpnlt_ps(vector_7, (Vec128)0LL), mm_min_ps((Vec128)block_16b8d0, vector_7));
                    vector_9 = mm_add_ps(mm_mul_ps((Vec128)fonts_block_16c320, vector_8), vector_5);
                    vector_10 = mm_add_ps(mm_mul_ps(vector_8, (Vec128)fonts_block_16b880), vector_6);
                    vector_11 = mm_sqrt_ps(mm_add_ps(mm_mul_ps(vector_9, vector_9), mm_mul_ps(vector_10, vector_10)));
                    fminf_2 = fminf(vector_11.m128_f32[0], mm_shuffle_ps(vector_11, vector_11, 85).m128_f32[0]);
                    goto LABEL_29;
                case 8u:
                    vector_2.m128_f32[0] = vector_2.m128_f32[0] + *(float *)&int_16c684;
                    vector_12 = mm_add_ps(mm_and_ps(mm_unpacklo_ps(vector_1, vector_2), (Vec128)block_16bde0), (Vec128)fonts_block_16b630);
                    fmaxf_2 = AS_FLOAT(AS_UINT32(fmaxf(vector_12.m128_f32[0], mm_shuffle_ps(vector_12, vector_12, 85).m128_f32[0]) +
                                                 *(float *)&int_16c688) &
                                       block_16bde0) +
                              *(float *)&fonts_int_16c64c;
                    goto LABEL_30;
                default:
                    value_8 = vector_2.m128_i32[0];
                LABEL_16:
                    if (value_7 != 3) {
                        if (value_7 == 4) {
                            vector_2.m128_i32[0] ^= block_16c1e0;
                        } else {
                            if ((utf8_codepoint & 0x7FFFFFFE) != 0xDC)
                                vector_1.m128_i32[0] ^= block_16c1e0;
                            vector_2.m128_i32[0] = vector_1.m128_i32[0];
                        }
                    }
                    fmaxf_2 = fmaxf(*(float *)&fonts_int_16c650 + vector_2.m128_f32[0],
                                    (float)(AS_FLOAT(value_8 & block_16bde0) * *(float *)&fonts_int_16c690) +
                                        (float)((float)(vector_2.m128_f32[0] + *(float *)&fonts_int_16c5d0) * *(float *)&fonts_int_16c89c));
                LABEL_27:
                    value_9 = 57431;
                    if (_bittest64(&value_9, value_6)) {
                        LOW32(fminf_2) = AS_UINT32(fmaxf_2 + *(float *)&fonts_int_16ca48) & block_16bde0;
                    LABEL_29:
                        fmaxf_2 = fminf_2 + *(float *)&fonts_int_16c9dc;
                    }
                LABEL_30:
                    vector_13 = (Vec128)(uint32)int_16c700;
                    vector_13.m128_f32[0] = *(float *)&int_16c700 - (float)(fmaxf_2 / amount_1);
                    vector_14 = (Vec128)(uint32)int_16c594;
                    vector_14.m128_f32[0] = fminf(*(float *)&int_16c594, vector_13.m128_f32[0]);
                    result = mm_andnot_ps(mm_cmplt_ss(vector_13, (Vec128)0LL), vector_14);
                    break;
                }
            } else {
                vector_1.m128_f32[0] = fmaxf(vector_1.m128_f32[0] + *(float *)&int_16c744, 0.0);
                vector_2.m128_f32[0] = fmaxf(vector_2.m128_f32[0] + *(float *)&int_16c744, 0.0);
                value_2 = (int)vector_1.m128_f32[0];
                value_3 = (int)vector_2.m128_f32[0];
                value_4 = (int)vector_1.m128_f32[0] + 1;
                if (value_4 >= value_1)
                    value_4 = (int)vector_1.m128_f32[0];
                value_5 = value_3 + (value_3 < 39);
                amount_6 = vector_1.m128_f32[0] - mm_cvtepi32_ps(mm_cvttps_epi32(vector_1)).m128_f32[0];
                amount_3 = vector_2.m128_f32[0] - mm_cvtepi32_ps(mm_cvttps_epi32(vector_2)).m128_f32[0];
                builtin_font_pixel = (float)(uint8)get_builtin_font_pixel(utf8_codepoint, value_2, value_3);
                amount_7 = *(float *)&int_16c594 - amount_6;
                amount_8 = (float)(*(float *)&int_16c594 - amount_3) *
                           (float)((float)(builtin_font_pixel * amount_7) +
                                   (float)((float)(uint8)get_builtin_font_pixel(utf8_codepoint, value_4, value_3) * amount_6));
                result = 0;
                result.m128_f32[0] = (float)(uint8)get_builtin_font_pixel(utf8_codepoint, value_2, value_5);
                result.m128_f32[0] =
                    (float)((float)((float)((float)(result.m128_f32[0] * amount_7) +
                                            (float)((float)(uint8)get_builtin_font_pixel(utf8_codepoint, value_4, value_5) * amount_6)) *
                                    amount_3) +
                            amount_8) /
                    *(float *)&int_16c898;
            }
        }
    }
    return result;
}
#endif

// Fills the width, advance and box of a built-in glyph index.
int64 get_builtin_glyph_metrics(int64 arg_1, int utf8_codepoint) {
    int64 result;
    float amount_1;
    int value_1;

    result = arg_1;
    AT(uint128, arg_1, 12) = *(int128 *)((char *)&fonts_block_183f70 + 12);
    *(uint128 *)arg_1 = fonts_block_183f70;
    if (utf8_codepoint > 210) {
        value_1 = 29;
        if (utf8_codepoint == 226)
            value_1 = 18;
        amount_1 = (float)(value_1 - 4);
    } else {
        amount_1 = (float)fonts_data_183f90[utf8_codepoint] * *(float *)&fonts_int_16c918;
        value_1 = fonts_data_184140[utf8_codepoint];
    }
    *(float *)arg_1 = amount_1;
    AT(uint32, arg_1, 4) = value_1;
    return result;
}

// Returns the glyph whose cell in the font atlas contains a texture coordinate.
int64 find_builtin_glyph_at_texel(float amount_1, float amount_2, double amount_3, double amount_4) {
    float amount_5, amount_6, amount_7, amount_8;
    int64 result;
    uint16 *pointer_1;

    amount_5 = (float)(amount_1 * *(float *)&int_16c654) + *(float *)&int_16c700;
    amount_6 = (float)(amount_2 * *(float *)&int_16c654) + *(float *)&int_16c700;
    pointer_1 = (uint16 *)&fonts_data_16d4e0;
    result = 0;
    while (1) {
        amount_7 = (float)*pointer_1;
        if (amount_5 >= amount_7) {
            amount_8 = (float)(40 * fonts_data_16d690[result]);
            if ((float)(amount_7 + (float)fonts_data_184140[result]) > amount_5 && amount_6 >= amount_8 &&
                (float)(amount_8 + *(float *)&fonts_int_16c7bc) > amount_6)
                break;
        }
        ++result;
        ++pointer_1;
        if (result == 211)
            return 0xFFFFFFFFLL;
    }
    return result;
}

// Decodes the next UTF-8 character of a string and returns its glyph index.
int64 next_builtin_glyph_index(uint8 **pointer_1) {
    uint8 value_1;
    int64 result;
    uint32 value_2;
    int value_3;
    uint8 *pointer_2;

    pointer_2 = *pointer_1;
    value_1 = **pointer_1;
    result = 0;
    if (value_1) {
        while (1) {
            value_2 = value_1;
            ++pointer_2;
            if (value_1 >= 0xC0u) {
                value_3 = 1 - ((value_1 < 0xE0u) - 1);
                if ((uint8)value_2 >= 0xF0u)
                    value_3 = 3;
                value_2 &= 0x3Fu >> value_3;
                do {
                    if ((*pointer_2 & 0xC0) != 0x80)
                        break;
                    value_2 = *pointer_2++ & 0x3F | (value_2 << 6);
                    --value_3;
                } while (value_3);
            }
            if (value_2 == 9)
                break;
            if ((value_2 & 0xFFFFFFF0) != 0xFE00 && value_2 - 8203 >= 5 && value_2 - 768 >= 0x70 && value_2 >= 0x20 &&
                value_2 - 127 >= 0x21 && value_2 != 65279 && value_2 != 8288) {
                result = value_2;
                goto LABEL_20;
            }
            value_1 = *pointer_2;
            if (!*pointer_2)
                goto LABEL_20;
        }
        result = 9;
    }
LABEL_20:
    *pointer_1 = pointer_2;
    return result;
}

// Maps a Unicode code point to the index of the built-in font.
int64 map_codepoint_to_glyph(int arg_1) {
    int64 result;
    int value_1, value_2;

    result = 0;
    if (arg_1 != 9 && arg_1 != 160 && (uint32)(arg_1 - 0x2000) >= 0xB && arg_1 != 8239 && arg_1 != 12288) {
        value_1 = 8211;
        if (arg_1 != 8722)
            value_1 = arg_1;
        value_2 = 45;
        if (arg_1 != 8209)
            value_2 = value_1;
        result = (uint32)(value_2 - 32);
        if ((uint32)result >= 0x5F) {
            for (result = 98; result != 214; result += 4) {
                if (value_2 == (uint16)a0123456789Abcd[result - 3]) {
                    result -= 3;
                    return result;
                }
                if (value_2 == (uint16)a0123456789Abcd[result - 2]) {
                    result -= 2;
                    return result;
                }
                if (value_2 == (uint16)a0123456789Abcd[result - 1])
                    return --result;
                if (value_2 == (uint16)a0123456789Abcd[result])
                    return result;
            }
            switch (value_2) {
            case 9632:
                result = 216;
                break;
            case 9633:
                result = 215;
                break;
            case 9634:
            case 9635:
            case 9636:
            case 9637:
            case 9638:
            case 9639:
            case 9640:
            case 9641:
            case 9642:
            case 9643:
            case 9644:
            case 9645:
            case 9646:
            case 9647:
            case 9648:
            case 9649:
            case 9652:
            case 9653:
            case 9655:
            case 9656:
            case 9657:
            case 9659:
            case 9661:
            case 9662:
            case 9663:
            case 9665:
            case 9666:
            case 9667:
            case 9669:
            case 9670:
            case 9671:
            case 9672:
            case 9673:
            case 9674:
            case 9676:
            case 9677:
            case 9678:
            LABEL_25:
                result = 226;
                break;
            case 9650:
                result = 218;
                break;
            case 9651:
                result = 217;
                break;
            case 9654:
                result = 222;
                break;
            case 9658:
                result = 223;
                break;
            case 9660:
                result = 219;
                break;
            case 9664:
                result = 220;
                break;
            case 9668:
                result = 221;
                break;
            case 9675:
                result = 213;
                break;
            case 9679:
                result = 214;
                break;
            default:
                switch (value_2) {
                case 10003:
                    result = 224;
                    break;
                case 10004:
                    result = 225;
                    break;
                case 10005:
                    result = 211;
                    break;
                case 10006:
                    result = 212;
                    break;
                default:
                    goto LABEL_25;
                }
                break;
            }
        }
    }
    return result;
}

// Converts a wanted pixel size into a scale factor.
float scale_pixel_size_to_font(float amount_1, float amount_2) {
    return (float)((float)(amount_1 * *(float *)&int_16c878) / *(float *)&int_16c658) / amount_2;
}

// Converts a font height into a text size with fixed factors.
float convert_height_to_text_size(float amount_1) {
    return (float)((float)(amount_1 * *(float *)&int_16c658) / *(float *)&int_16c824) / *(float *)&int_16c878;
}

// Converts a text size into a font height with fixed factors.
float convert_text_size_to_height(float amount_1) {
    return (float)((float)(amount_1 * *(float *)&int_16c878) * *(float *)&int_16c7a8) / *(float *)&int_16c658;
}

// Fills the screen and texture rectangle of a glyph and returns its advance.
float compute_glyph_quad(int arg_1, Vec128 *pointer_1, vec_f4 vector_1_in, float amount_1) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9;
    float amount_2;
    int value_1;

    vector_2 = vector_1;
    if (arg_1 > 210) {
        value_1 = 29;
        if (arg_1 == 226)
            value_1 = 18;
        amount_2 = (float)(value_1 - 4);
    } else {
        amount_2 = (float)fonts_data_183f90[arg_1] * *(float *)&fonts_int_16c918;
        value_1 = fonts_data_184140[arg_1];
    }
    vector_2.m128_f32[0] = vector_1.m128_f32[0] * *(float *)&int_16c878;
    vector_3 = vector_2;
    vector_3.m128_f32[0] = (float)(vector_2.m128_f32[0] / *(float *)&int_16c658) / amount_1;
    vector_4 = AS(Vec128, 0);
    vector_4.m128_f32[0] = (float)value_1;
    vector_5 = mm_mul_ps(mm_unpacklo_ps(vector_2, vector_2), (Vec128)fonts_block_16c3f0);
    vector_6 = mm_div_ps(mm_movelh_ps(vector_5, vector_5), (Vec128)fonts_block_16bc60);
    vector_6.m128_u64[0] = mm_mul_ps(mm_unpacklo_ps((Vec128)fonts_block_16bc60, vector_4), mm_unpacklo_ps(vector_3, vector_3)).m128_u64[0];
    *pointer_1 = vector_6;
    pointer_1[1] = AS(Vec128, 0);
    if (arg_1 <= 210) {
        vector_7 = AS(Vec128, 0);
        vector_7.m128_f32[0] = (float)fonts_data_16d4e0[arg_1];
        vector_8 = AS(Vec128, 0);
        vector_8.m128_f32[0] = (float)(40 * fonts_data_16d690[arg_1]);
        vector_9 = (Vec128)fonts_block_16c400;
        vector_9.m128_f32[0] = vector_7.m128_f32[0];
        pointer_1[1] = mm_mul_ps(mm_movelh_ps(mm_unpacklo_ps(vector_7, vector_8), mm_add_ps(vector_9, mm_unpacklo_ps(vector_4, vector_8))),
                                 (Vec128)block_16c160);
    }
    return vector_3.m128_f32[0] * amount_2;
}

// Returns the width of a UTF-8 text in the built-in font at a size.
float measure_builtin_text_width(int64 arg_1, float amount_1, float amount_2) {
    int utf8_codepoint, value_2;
    float amount_3, amount_4, value_3;
    bool value_1;
    uint8 *pointer_1;

    value_3 = amount_2;
    amount_4 = amount_1;
    pointer_1 = (uint8 *)arg_1;
    utf8_codepoint = next_utf8_codepoint(&pointer_1);
    if (utf8_codepoint < 0)
        return 0.0;
    amount_4 = (float)((float)(amount_4 * *(float *)&int_16c878) / *(float *)&int_16c658) / value_3;
    value_3 = 0.0;
    do {
        if ((uint32)utf8_codepoint < 0xD3) {
            amount_3 = (float)fonts_data_183f90[utf8_codepoint] * *(float *)&fonts_int_16c918;
        } else {
            value_1 = utf8_codepoint == 226;
            value_2 = 25;
            if (value_1)
                value_2 = 14;
            amount_3 = (float)value_2;
        }
        value_3 = value_3 + (float)(amount_3 * amount_4);
        utf8_codepoint = next_utf8_codepoint(&pointer_1);
    } while (utf8_codepoint >= 0);
    return value_3;
}

// Probably: takes text items of one kind and computes the box of the whole run.
uint64 layout_emoji_glyph_run(float **pointer_1, uint64 arg_1, int64 arg_2, int64 arg_3, double amount_1) {
    uint64 result, joined_run_items, joined_run_items_2, value_1, joined_run_items_3, joined_run_items_4, joined_run_items_5, value_2,
        value_3;
    float joined_run_items_6, amount_2, amount_3, amount_4, amount_5, amount_6, amount_7, amount_8, amount_9;
    int64 value_4;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_12,
        vector_13, vector_14;
    Vec128 vector_15, vector_16, vector_17;
    int value_5;
    float *pointer_2;
    uint8 *pointer_3;
    uint8 *pointer_4;
    float *pointer_5;

    if (arg_1 < 4)
        return 0;
    pointer_2 = *pointer_1;
    if (*(uint8 *)*pointer_1 || pointer_2[6] != 0.0)
        return 0;
    joined_run_items = count_joined_run_items(pointer_1, arg_1, arg_2, 0);
    if (joined_run_items <= 3) {
        value_1 = arg_2;
        joined_run_items_3 = joined_run_items;
        joined_run_items_2 = count_joined_run_items(pointer_1, arg_1, value_1, 1);
        joined_run_items = joined_run_items_3;
    } else {
        joined_run_items_2 = 0;
    }
    joined_run_items_4 = joined_run_items_2;
    if (joined_run_items > joined_run_items_2)
        joined_run_items_4 = joined_run_items;
    if (joined_run_items_4 < 4)
        return 0;
    joined_run_items_5 = joined_run_items;
    value_2 = 2 - joined_run_items_4;
    result = 0;
LABEL_15:
    value_3 = joined_run_items_4--;
    if ((joined_run_items_4 & 0x8000000000000000LL) != 0LL)
        joined_run_items_6 = (float)(int)((joined_run_items_4 >> 1) | joined_run_items_4 & 1) +
                             (float)(int)((joined_run_items_4 >> 1) | joined_run_items_4 & 1);
    else
        joined_run_items_6 = (float)(int)joined_run_items_4;
    value_4 = 1;
    while (value_2 + value_4 != 1) {
        vector_1 = AS(Vec128, 0);
        if (value_4 < 0)
            amount_2 = (float)(int)(((uint64)value_4 >> 1) | value_4 & 1) + (float)(int)(((uint64)value_4 >> 1) | value_4 & 1);
        else
            amount_2 = (float)(int)value_4;
        vector_1.m128_f32[0] = amount_2 / joined_run_items_6;
        pointer_3 = (uint8 *)pointer_1[joined_run_items_4];
        pointer_4 = (uint8 *)pointer_1[value_4];
        vector_2 = AS(Vec128, 0);
        vector_2.m128_f32[0] = (float)pointer_4[28];
        vector_3.m128_f32[0] = (float)((float)((float)pointer_3[28] - (float)*((uint8 *)pointer_2 + 28)) * vector_1.m128_f32[0]) +
                               (float)*((uint8 *)pointer_2 + 28);
        amount_3 = vector_3.m128_f32[0] - vector_2.m128_f32[0];
        vector_4 = vector_2;
        vector_4.m128_f32[0] = vector_2.m128_f32[0] - vector_3.m128_f32[0];
        vector_5 = mm_cmplt_ss(vector_2, vector_3);
        if (*(float *)&int_16ca14 >= AS_FLOAT(mm_andnot_ps(vector_5, vector_4).m128_u32[0] | LOW32(amount_3) & vector_5.m128_i32[0])) {
            vector_6 = AS(Vec128, 0);
            vector_6.m128_f32[0] = (float)pointer_4[29];
            vector_7.m128_f32[0] = (float)((float)((float)pointer_3[29] - (float)*((uint8 *)pointer_2 + 29)) * vector_1.m128_f32[0]) +
                                   (float)*((uint8 *)pointer_2 + 29);
            amount_4 = vector_7.m128_f32[0] - vector_6.m128_f32[0];
            vector_8 = vector_6;
            vector_8.m128_f32[0] = vector_6.m128_f32[0] - vector_7.m128_f32[0];
            vector_9 = mm_cmplt_ss(vector_6, vector_7);
            if (*(float *)&int_16ca14 >= AS_FLOAT(mm_andnot_ps(vector_9, vector_8).m128_u32[0] | LOW32(amount_4) & vector_9.m128_i32[0])) {
                vector_10 = AS(Vec128, 0);
                vector_10.m128_f32[0] = (float)pointer_4[30];
                vector_11.m128_f32[0] = (float)((float)((float)pointer_3[30] - (float)*((uint8 *)pointer_2 + 30)) * vector_1.m128_f32[0]) +
                                        (float)*((uint8 *)pointer_2 + 30);
                amount_5 = vector_11.m128_f32[0] - vector_10.m128_f32[0];
                vector_12 = vector_10;
                vector_12.m128_f32[0] = vector_10.m128_f32[0] - vector_11.m128_f32[0];
                vector_13 = mm_cmplt_ss(vector_10, vector_11);
                if (*(float *)&int_16ca14 >=
                    AS_FLOAT(mm_andnot_ps(vector_13, vector_12).m128_u32[0] | LOW32(amount_5) & vector_13.m128_i32[0])) {
                    value_5 = *((uint8 *)pointer_2 + 31);
                    amount_6 = (float)((float)pointer_3[31] - (float)value_5) * vector_1.m128_f32[0];
                    vector_1.m128_f32[0] = (float)pointer_4[31];
                    vector_14.m128_f32[0] = amount_6 + (float)value_5;
                    amount_7 = vector_14.m128_f32[0] - vector_1.m128_f32[0];
                    vector_15 = vector_1;
                    vector_15.m128_f32[0] = vector_1.m128_f32[0] - vector_14.m128_f32[0];
                    vector_16 = mm_cmplt_ss(vector_1, vector_14);
                    ++value_4;
                    if (*(float *)&int_16ca14 >=
                        AS_FLOAT(mm_andnot_ps(vector_16, vector_15).m128_u32[0] | LOW32(amount_7) & vector_16.m128_i32[0]))
                        continue;
                }
            }
        }
        ++value_2;
        if (joined_run_items_4 <= 3)
            return result;
        goto LABEL_15;
    }
    pointer_5 = pointer_1[joined_run_items_4];
    AT(uint8, arg_3, 24) = joined_run_items_2 > joined_run_items_5;
    vector_17 = (Vec128) * ((uint64 *)pointer_2 + 1);
    *(uint64 *)arg_3 = vector_17.m128_u64[0];
    if (joined_run_items_2 <= joined_run_items_5) {
        amount_8 = (float)(pointer_5[2] + pointer_5[4]) - vector_17.m128_f32[0];
        amount_9 = pointer_2[5];
    } else {
        amount_8 = pointer_2[4];
        amount_9 = (float)(pointer_5[3] + pointer_5[5]) - mm_shuffle_ps(vector_17, vector_17, 85).m128_f32[0];
    }
    AT(float, arg_3, 8) = amount_8;
    AT(float, arg_3, 12) = amount_9;
    AT(float, arg_3, 16) = pointer_2[7];
    AT(float, arg_3, 20) = pointer_5[7];
    return value_3;
}

// Counts following items that lie on the same line as the first.
uint64 count_joined_run_items(uint64 *pointer_1, uint64 arg_1, uint64 arg_2, int arg_3) {
    uint64 value_1, result;
    int value_2;
    float amount_1, amount_2, amount_3, amount_4, amount_5, amount_6, amount_7, amount_8, amount_9, amount_10, amount_11, amount_12,
        amount_13;
    int64 value_3, value_4;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_12,
        vector_13, vector_14;
    Vec128 vector_15, vector_16, vector_17;
    uint32 *pointer_2;
    uint32 *pointer_3;

    value_1 = HIGH32(arg_2);
    value_2 = arg_2;
    if (arg_3) {
        value_2 = HIGH32(arg_2);
        LOW32(value_1) = arg_2;
    }
    result = 1;
    if (arg_1 >= 2) {
        amount_1 = (float)value_2;
        amount_2 = (float)(int)value_1;
        result = 1;
        while (1) {
            value_3 = pointer_1[result];
            if (*(uint8 *)value_3)
                break;
            value_4 = pointer_1[result - 1];
            if (AT(uint8, value_3, 1) != AT(uint8, value_4, 1) || AT(float, value_3, 24) != 0.0)
                break;
            amount_3 = AT(float, value_4, 8);
            amount_4 = AT(float, value_4, 12);
            amount_5 = amount_3;
            if (!(uint8)arg_3)
                amount_5 = AT(float, value_4, 12);
            vector_1 = (Vec128)AT(uint32, value_3, 8);
            vector_2 = (Vec128)AT(uint32, value_3, 12);
            vector_3 = vector_1;
            if (!(uint8)arg_3)
                vector_3 = (Vec128)AT(uint32, value_3, 12);
            vector_4.m128_f32[0] = amount_5 * amount_2;
            vector_3.m128_f32[0] = vector_3.m128_f32[0] * amount_2;
            amount_6 = vector_4.m128_f32[0] - vector_3.m128_f32[0];
            vector_5 = vector_3;
            vector_5.m128_f32[0] = vector_3.m128_f32[0] - vector_4.m128_f32[0];
            vector_6 = mm_cmplt_ss(vector_3, vector_4);
            if (AS_FLOAT(mm_andnot_ps(vector_6, vector_5).m128_u32[0] | LOW32(amount_6) & vector_6.m128_i32[0]) > *(float *)&int_16c65c)
                break;
            amount_7 = AT(float, value_4, 16);
            amount_8 = AT(float, value_4, 20);
            pointer_2 = (uint32 *)(value_3 + 16);
            pointer_3 = (uint32 *)(value_3 + 20);
            amount_9 = amount_7;
            if (!(uint8)arg_3)
                amount_9 = amount_8;
            vector_7.m128_f32[0] = amount_9 * amount_2;
            if ((uint8)arg_3)
                pointer_3 = pointer_2;
            vector_8 = (Vec128)*pointer_3;
            vector_8.m128_f32[0] = vector_8.m128_f32[0] * amount_2;
            amount_10 = vector_7.m128_f32[0] - vector_8.m128_f32[0];
            vector_9 = vector_8;
            vector_9.m128_f32[0] = vector_8.m128_f32[0] - vector_7.m128_f32[0];
            vector_10 = mm_cmplt_ss(vector_8, vector_7);
            if (AS_FLOAT(mm_andnot_ps(vector_10, vector_9).m128_u32[0] | LOW32(amount_10) & vector_10.m128_i32[0]) > *(float *)&int_16c65c)
                break;
            if (!(uint8)arg_3) {
                amount_4 = amount_3;
                amount_8 = amount_7;
                vector_2 = vector_1;
            }
            amount_11 = amount_4 * amount_1;
            vector_2.m128_f32[0] = vector_2.m128_f32[0] * amount_1;
            if (amount_11 >= vector_2.m128_f32[0])
                break;
            vector_11.m128_f32[0] = amount_8 * amount_1;
            vector_12.m128_f32[0] = amount_11 + vector_11.m128_f32[0];
            amount_12 = vector_12.m128_f32[0] - vector_2.m128_f32[0];
            vector_13 = vector_2;
            vector_13.m128_f32[0] = vector_2.m128_f32[0] - vector_12.m128_f32[0];
            vector_14 = mm_cmplt_ss(vector_2, vector_12);
            if (AS_FLOAT(mm_andnot_ps(vector_14, vector_13).m128_u32[0] | LOW32(amount_12) & vector_14.m128_i32[0]) > *(float *)&int_16c87c)
                break;
            if (result >= 2) {
                vector_15 = (Vec128) * (uint32 *)(*pointer_1 + 4LL * (uint8)arg_3 + 16);
                vector_15.m128_f32[0] = vector_15.m128_f32[0] * amount_1;
                amount_13 = vector_11.m128_f32[0] - vector_15.m128_f32[0];
                vector_16 = vector_15;
                vector_16.m128_f32[0] = vector_15.m128_f32[0] - vector_11.m128_f32[0];
                vector_17 = mm_cmplt_ss(vector_15, vector_11);
                if (AS_FLOAT(mm_andnot_ps(vector_17, vector_16).m128_u32[0] | LOW32(amount_13) & vector_17.m128_i32[0]) >
                    *(float *)&int_16c87c)
                    break;
            }
            if (arg_1 == ++result)
                return arg_1;
        }
    }
    return result;
}

extern _UNKNOWN inside_460e5;

// Starts a search in a sorted glyph table if it is not empty. Careful: it goes on inside of another function,
// and this C does not show what it hands over; the ELF uses the exact code.
int64 find_font_glyph_entry(int64 arg_1) {
    uint32 value_1;
    int64 value_2;
    uint32 *pointer_1;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    pointer_1 = *(uint32 **)(arg_1 + 32);
    value_2 = AT(uint64, arg_1, 40) - (uint64)pointer_1;
    if (!value_2)
        continue_at(inside_460e5);
    return (int64)search_glyph_entry(arg_1, value_1, value_2, pointer_1);
}

// Binary searches 28-byte entries for a key. Careful: this C does not know where the original gets rax from; the
// ELF uses the exact code.
uint32 *search_glyph_entry(int64 arg_1, uint32 arg_2, int64 arg_3, uint32 *pointer_1) {
    int64 value_1, value_3;
    uint64 value_2;
    uint32 *pointer_2;
    uint32 *result;

    // Never set in the original either: leftovers of the registers.
    pointer_2 = 0;
    value_1 = 0x6DB6DB6DB6DB6DB7LL * (arg_3 >> 2);
    value_2 = value_1;
    do {
        value_2 >>= 1;
        value_3 = 28 * value_2;
        if (pointer_1[7 * value_2] < arg_2) {
            value_2 = value_1 + ~value_2;
            pointer_1 = (uint32 *)((char *)pointer_1 + value_3 + 28);
        }
        value_1 = value_2;
    } while (value_2);
    if (pointer_1 == pointer_2)
        return 0;
    result = 0;
    if (*pointer_1 == arg_2)
        return pointer_1;
    return result;
}

// Reads a movie file of the game and reports why it cannot be used.
#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/modhost/fonts.s.
int64 *read_game_movie(int64 *pointer_1, int64 (*pointer_2)(int64, int64, int64, uint64), int64 arg_1, uint64 arg_2, char *text_1,
                       int64 *pointer_3, void (*arg_3)(void)) {
    uint64 value_1, value_7, value_8, value_9, value_11, value_12, value_15, value_25, value_34;
    int64 operator_new_2, string_replace, string_append_cstring_2, value_3, value_4, string_append_cstring_3, value_6, operator_new_3,
        value_14, value_16, value_18, value_19, value_23, value_24;
    int64 value_27, value_28, value_29, value_30, value_35;
    uint8 value_10, value_31;
    int value_17, value_20, value_21, value_33;
    bool value_22;
    uint32 value_26;
    int128 wide_1, wide_2, wide_3, wide_4;
    char value_32;
    int64 (*value_2)(int64, int64, int64, uint64);
    char *text_2;
    int64 *value_5;
    void *pointer_4;
    void (*value_13)(void);
    char *text_3;
    int64 *pointer_5;
    char *text_4;
    void *pointer_6;
    int64 buffer_1[2];
    char *text_5;
    char *text_6;
    uint64 *pointer_7;
    char *text_7;
    int64 *pointer_8;
    int64 (*value_36)(int64, int64, int64, uint64);
    int64 *pointer_9;

    pointer_8 = pointer_3;
    value_1 = arg_2;
    value_2 = pointer_2;
    pointer_9 = pointer_1;
    value_34 = arg_2;
    text_7 = text_1;
    string_assign_from_cstring((int64 *)&wide_1, text_1);
    string_push_back(&wide_1, 0);
    text_6 = text_5;
    wide_4 = wide_1;
    operator_new_2 = operator_new((int64)0x10080LL);
    memset();
    pointer_7 = &value_34;
    if (value_1 >= 0x80) {
        value_6 = 0;
        value_35 = arg_1;
        value_36 = pointer_2;
        while (1) {
            pointer_4 = (void *)(value_1 - value_6);
            if (pointer_4 >= 0x10080LL)
                pointer_4 = 0x10080LL;
            if ((void *)value_2(arg_1, value_6, operator_new_2, (uint32)pointer_4) != pointer_4)
                break;
            value_7 = (uint64)0x10000LL;
            if ((uint32)pointer_4 < 0x80) {
            LABEL_30:
                value_13 = arg_3;
            } else {
                value_8 = value_34 - value_6;
                operator_new_3 = operator_new_2;
                value_9 = 0;
                while (1) {
                    if (!(AT(uint16, operator_new_2, value_9) ^ 0x4647 | *(uint8 *)(operator_new_2 + value_9 + 2) ^ 0x58)) {
                        value_10 = *(uint8 *)(operator_new_2 + value_9 + 3);
                        if (value_10 >= 5u && value_10 <= 0x40u) {
                            value_11 = *(uint32 *)(operator_new_2 + value_9 + 4);
                            if ((uint32)value_11 >= 0x80 && (uint32)value_11 <= 0x1000000 && value_8 >= value_11)
                                break;
                        }
                    }
                    if (value_9 <= 0xFFEF) {
                        value_12 = value_9 + 144;
                        value_8 -= 16LL;
                        value_9 += 16LL;
                        operator_new_3 += 16;
                        if (value_12 <= (uint64)pointer_4)
                            continue;
                    }
                    arg_1 = value_35;
                    value_2 = value_36;
                    goto LABEL_30;
                }
                value_14 = (uint8)wide_4 >> 1;
                text_3 = text_6;
                if ((wide_4 & 1) != 0)
                    value_14 = *((uint64 *)&wide_4 + 1);
                else
                    text_3 = (char *)&wide_4 + 1;
                value_13 = arg_3;
                if (!value_14) {
                LABEL_52:
                    pointer_5 = pointer_8;
                    value_25 = pointer_8[1] - *pointer_8;
                    if (value_11 <= value_25) {
                        if (value_11 < value_25)
                            pointer_8[1] = value_11 + *pointer_8;
                    } else {
                        vector_append_zero_bytes(pointer_8, value_11 - value_25);
                        pointer_5 = pointer_8;
                    }
                    value_6 += value_9;
                    text_4 = 0;
                    value_26 = value_11;
                    while (1) {
                        pointer_6 = 0x10000LL;
                        if (value_26 < (uint32)0x10000LL)
                            pointer_6 = (void *)value_26;
                        value_27 = *pointer_5;
                        text_7 = text_4;
                        if ((void *)value_36(value_35, value_6, (int64)&text_4[value_27], (uint32)pointer_6) != pointer_6)
                            goto LABEL_64;
                        if (arg_3)
                            arg_3();
                        text_4 = (char *)0x10000LL + (uint64)text_7;
                        value_26 -= 0x10000;
                        value_6 += (int64)0x10000LL;
                        pointer_5 = pointer_8;
                        if ((uint8 *)((char *)0x10000LL + (uint64)text_7) >= (uint8 *)value_11) {
                            value_5 = pointer_9;
                            string_assign_from_cstring(pointer_9, &data_15b0c2);
                            goto LABEL_65;
                        }
                    }
                }
                if (value_14 <= 128) {
                    value_15 = operator_new_2 + value_9;
                    value_16 = value_9 + operator_new_2 - value_14 + 129;
                    if (operator_new_2 + value_9 != value_16) {
                        value_17 = *text_3;
                        value_18 = 0;
                        value_33 = value_17;
                    LABEL_42:
                        while (*(uint8 *)(value_9 + operator_new_2 + value_18) != value_17) {
                            value_24 = value_18 + value_15 + 1;
                            ++value_18;
                            if (value_16 == value_24)
                                goto LABEL_51;
                        }
                        value_19 = 1;
                        while (value_14 != value_19) {
                            value_20 = *(uint8 *)(operator_new_3 + value_18 + value_19);
                            value_21 = text_3[value_19++];
                            value_22 = value_20 == value_21;
                            value_13 = arg_3;
                            if (!value_22) {
                                value_23 = value_18 + value_15 + 1;
                                ++value_18;
                                value_17 = value_33;
                                if (value_16 != value_23)
                                    goto LABEL_42;
                                goto LABEL_51;
                            }
                        }
                        if (value_18 != 128)
                            goto LABEL_52;
                    }
                }
            LABEL_51:
                value_7 = ((uint32)value_9 + (uint32)value_11 + 15) & 0xFFFFFFF0;
                arg_1 = value_35;
                value_2 = value_36;
            }
            if (value_13)
                value_13();
            value_6 += value_7;
            value_1 = value_34;
            if (value_6 + 128 > value_34)
                goto LABEL_2;
        }
    LABEL_64:
        value_28 = value_6;
        value_5 = pointer_9;
        make_read_failure_message(pointer_9, &pointer_7, value_28);
    } else {
    LABEL_2:
        string_assign_from_cstring(buffer_1, text_7);
        string_replace = string_replace_with_cstring(buffer_1, 0, aItHasNoMovie);
        wide_3 = *(uint128 *)string_replace;
        value_30 = AT(uint64, string_replace, 16);
        AT(uint64, string_replace, 16) = 0;
        *(uint128 *)string_replace = 0;
        string_append_cstring_2 = string_append_cstring(&wide_3, aInIts);
        wide_2 = *(uint128 *)string_append_cstring_2;
        value_29 = AT(uint64, string_append_cstring_2, 16);
        AT(uint64, string_append_cstring_2, 16) = 0;
        *(uint128 *)string_append_cstring_2 = 0;
        string_construct_from_cstring(&value_31, value_34);
        value_3 = value_31 >> 1;
        if ((value_31 & 1) != 0)
            else text_2 = &value_32;
        value_4 = ((int64 (*)(int128 *, char *, int64))inside_370bc)(&wide_2, text_2, value_3);
        wide_1 = *(uint128 *)value_4;
        text_5 = *(char **)(value_4 + 16);
        AT(uint64, value_4, 16) = 0;
        *(uint128 *)value_4 = 0;
        string_append_cstring_3 = string_append_cstring(&wide_1, aBytes);
        value_5 = pointer_9;
        *(uint128 *)pointer_9 = *(uint128 *)string_append_cstring_3;
        value_5[2] = AT(uint64, string_append_cstring_3, 16);
        AT(uint64, string_append_cstring_3, 16) = 0;
        *(uint128 *)string_append_cstring_3 = 0;
        if ((wide_1 & 1) != 0)
            operator_delete();
        if ((value_31 & 1) != 0)
            operator_delete();
        if ((wide_2 & 1) != 0)
            operator_delete();
        if ((wide_3 & 1) != 0)
            operator_delete();
        if ((buffer_1[0] & 1) != 0)
            operator_delete();
    }
LABEL_65:
    operator_delete();
    if ((wide_4 & 1) != 0)
        operator_delete();
    return value_5;
}
#endif

// Builds the message saying a file cannot be read at a position.
#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/modhost/fonts.s.
int64 make_read_failure_message(int64 arg_1, uint64 **pointer_1, int64 arg_2) {
    int64 string_replace, string_append_cstring_2, value_1, value_2, string_append_cstring_3, value_3, value_4, value_5;
    int128 wide_1, wide_2, wide_3;
    uint8 value_6;
    char value_7;
    char *text_1;
    uint8 buffer_1[16];

    string_construct_from_cstring(buffer_1, arg_2);
    string_replace = string_replace_with_cstring(buffer_1, 0, aItCannotBeRead);
    wide_3 = *(uint128 *)string_replace;
    value_5 = AT(uint64, string_replace, 16);
    AT(uint64, string_replace, 16) = 0;
    *(uint128 *)string_replace = 0;
    string_append_cstring_2 = string_append_cstring(&wide_3, aOf);
    wide_2 = *(uint128 *)string_append_cstring_2;
    value_4 = AT(uint64, string_append_cstring_2, 16);
    AT(uint64, string_append_cstring_2, 16) = 0;
    *(uint128 *)string_append_cstring_2 = 0;
    string_construct_from_cstring(&value_6, **pointer_1);
    value_1 = value_6 >> 1;
    if ((value_6 & 1) != 0)
        else text_1 = &value_7;
    value_2 = ((int64 (*)(int128 *, char *, int64))inside_370bc)(&wide_2, text_1, value_1);
    wide_1 = *(uint128 *)value_2;
    value_3 = AT(uint64, value_2, 16);
    AT(uint64, value_2, 16) = 0;
    *(uint128 *)value_2 = 0;
    string_append_cstring_3 = string_append_cstring(&wide_1, aBytes);
    *(uint128 *)arg_1 = *(uint128 *)string_append_cstring_3;
    AT(uint64, arg_1, 16) = AT(uint64, string_append_cstring_3, 16);
    AT(uint64, string_append_cstring_3, 16) = 0;
    *(uint128 *)string_append_cstring_3 = 0;
    if ((wide_1 & 1) != 0)
        operator_delete();
    if ((value_6 & 1) != 0)
        operator_delete();
    if ((wide_2 & 1) != 0)
        operator_delete();
    if ((wide_3 & 1) != 0)
        operator_delete();
    if ((buffer_1[0] & 1) != 0)
        operator_delete();
    return arg_1;
}
#endif

// Parses a GFX or SWF movie and takes its letters and icons. Careful: this C does not know where the original
// gets xmm4_8, xmm5_8 from; the ELF uses the exact code.
int64 *load_fonts_and_icons_from_movie(int64 *pointer_1, int64 arg_1, int64 arg_2, int64 *pointer_2,
                                       void (*pointer_3)(double, double, double, double, double, double, double, double), double amount_1,
                                       vec_f4 vector_1_in, vec_f4 vector_2_in, vec_f4 vector_3_in, double amount_2, double amount_3,
                                       vec_f4 vector_4_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2 = {.f4 = vector_2_in};
    Vec128 vector_3 = {.f4 = vector_3_in};
    Vec128 vector_4 = {.f4 = vector_4_in};
    int64 value_2, string_rfind_char_2, value_4, value_7, value_8, value_10, value_23, value_28, value_37, value_40, value_49, value_50,
        value_52, value_54;
    int64 value_55, value_57, k, value_59, value_60, value_65, value_66, value_69, value_70, value_71;
    double amount_4, amount_5, amount_6, amount_7;
    uint16 value_3, swf_u16_4;
    Vec128 vector_5, vector_6, vector_8, vector_9, vector_10, vector_11, vector_12, vector_13, vector_14, vector_15, vector_16, vector_17,
        vector_19, vector_20;
    uint32 i, value_22, value_67;
    Vec128 vector_7, vector_18;
    bool value_5;
    uint64 value_6, value_9, value_13, value_14, value_17, value_18, value_19, value_20, value_21, value_24, value_27, value_29, value_30,
        value_36;
    uint64 value_41, value_42, value_44, value_53, value_56, value_62, value_64, value_68, value_72, value_73;
    int value_11, value_12, value_15, value_16, value_26, value_31, value_33, value_34, value_39, swf_u16_2, value_43, value_45, value_47,
        swf_u16_3;
    int value_48;
    char value_25, value_35, value_38, value_58, value_61, value_74;
    uint8 value_32, value_46;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8;
    int64 *value_1;
    uint64 *pointer_4;
    uint64 *pointer_5;
    uint64 *pointer_6;
    uint64 *pointer_7;
    uint64 *pointer_8;
    int64 *pointer_9;
    uint8 *pointer_10;
    uint8 *pointer_11;
    uint8 *pointer_12;
    char *text_1;
    int64 *pointer_13;
    int64 *swf_u16;
    uint32 *pointer_14;
    uint32 *j;
    int64 *pointer_15;
    int64 *pointer_16;
    void (*value_51)(double, double, double, double, double, double, double, double);
    int64 *pointer_17;
    uint32 *operator_new_2;
    uint64 *pointer_18;
    char *text_2;
    uint64 buffer_1[3];
    void (*value_63)(double, double, double, double, double, double, double, double);
    uint64 *pointer_19;
    int64 *pointer_20;
    char *text_3;
    uint128 buffer_2[3];
    uint8 buffer_3[24];
    int64 *pointer_21;

    // Never set in the original either: leftovers of the registers.
    amount_4 = 0;
    amount_5 = 0;
    value_1 = pointer_1;
    wide_2 = 0;
    value_60 = 0;
    value_2 = arg_1 + 48;
    if (!(uint8)walk_movie_tags(*pointer_2, pointer_2[1] - *pointer_2, arg_1 + 48, &wide_2)) {
        ((void (*)(int64 *, char *, int128 *, double, double, double, double, double, double, double))inside_376f4)(
            pointer_1, aIcons, &wide_2, 0.0, *(double *)vector_1.m128_u64, *(double *)vector_2.m128_u64, *(double *)vector_3.m128_u64,
            amount_4, amount_5, *(double *)vector_4.m128_u64);
        goto LABEL_39;
    }
    value_70 = arg_2;
    value_63 = pointer_3;
    pointer_20 = pointer_1;
    pointer_4 = *(uint64 **)(arg_1 + 96);
    value_69 = arg_1;
    pointer_5 = (uint64 *)(arg_1 + 104);
    if (pointer_4 != (uint64 *)(arg_1 + 104)) {
        pointer_21 = (int64 *)(value_69 + 144);
        do {
            string_rfind_char_2 = string_rfind_char((uint8 *)pointer_4 + 32, 46, -1);
            basic_string_init_substring((uint64 *)buffer_2, (uint8 *)pointer_4 + 32, string_rfind_char_2 + 1, 0xFFFFFFFFFFFFFFFFLL);
            ((int64 (*)())memset)((char *)&buffer_2[1] + 8, 0, 24);
            wide_7 = fonts_block_16b7c0;
            value_3 = *((uint16 *)pointer_4 + 28);
            wide_8 = block_16c4f0;
            value_73 = 0;
            wide_3 = block_16bc10;
            wide_4 = 0;
            collect_shapes_of_character(value_2, value_3, &wide_8, &wide_3, (uint64 *)&buffer_2[1] + 1, 0);
            value_4 = *((uint64 *)&buffer_2[1] + 1);
            vector_5 = (Vec128)wide_7;
            if (*((uint64 *)&buffer_2[1] + 1) != *(uint64 *)&buffer_2[2]) {
                pointer_6 = (uint64 *)*((uint64 *)&buffer_2[1] + 1);
                do {
                    vector_2 = (Vec128) * (uint64 *)((char *)pointer_6 + 12);
                    vector_3 = (Vec128) * (uint64 *)((char *)pointer_6 + 20);
                    vector_6 = (Vec128) * (uint64 *)((char *)pointer_6 + 28);
                    for (i = 0; i != 4; ++i) {
                        vector_7 = (Vec128)mm_add_ps(
                            mm_add_ps(mm_mul_ps(mm_moveldup_ps((Vec128) * (uint32 *)(*pointer_6 + 8LL * (i & 1) + 72)), vector_2),
                                      mm_mul_ps(mm_moveldup_ps((Vec128) * (uint32 *)(*pointer_6 + 8LL * (i >= 2) + 76)), vector_3)),
                            vector_6);
                        vector_4 = (Vec128)mm_movedup_pd(vector_7);
                        vector_8.m128_u64[1] = vector_5.m128_u64[1];
                        *(double *)vector_8.m128_u64 = vector_7.m128d_f64[0];
                        vector_5 =
                            mm_blendv_ps(vector_5, vector_4, mm_cmplt_ps(vector_8, (Vec128)mm_unpacklo_pd((Vec128)vector_5, vector_7)));
                        wide_7 = (int128)AS(long, vector_5);
                    }
                    pointer_6 += 9;
                } while (pointer_6 != *(uint64 **)&buffer_2[2]);
            }
            vector_9 = mm_cmplt_ps(vector_5, (Vec128)mm_unpackhi_pd((Vec128)vector_5, (Vec128)vector_5));
            vector_1 = mm_unpacklo_ps(vector_9, vector_9);
            if (mm_movemask_pd((Vec128)vector_1) == 3) {
                vector_push_back_shape(pointer_21, buffer_2);
                value_4 = *((uint64 *)&buffer_2[1] + 1);
            }
            if (value_4) {
                *(uint64 *)&buffer_2[2] = value_4;
                operator_delete();
            }
            if ((buffer_2[0] & 1) != 0)
                operator_delete();
            pointer_7 = (uint64 *)pointer_4[1];
            if (pointer_7) {
                do {
                    pointer_8 = pointer_7;
                    pointer_7 = (uint64 *)*pointer_7;
                } while (pointer_7);
            } else {
                do {
                    pointer_8 = (uint64 *)pointer_4[2];
                    value_5 = *pointer_8 == (uint64)pointer_4;
                    pointer_4 = pointer_8;
                } while (!value_5);
            }
            pointer_4 = pointer_8;
        } while (pointer_8 != pointer_5);
    }
    pointer_9 = (int64 *)value_69;
    pointer_10 = *(uint8 **)(value_69 + 144);
    pointer_11 = *(uint8 **)(value_69 + 152);
    _BitScanReverse64(&value_6, (pointer_11 - pointer_10) >> 6);
    value_7 = (2 * ((uint32)value_6 ^ 0x3F)) ^ 0x7ELL;
    pointer_12 = 0;
    if (pointer_11 != pointer_10)
        pointer_12 = (uint8 *)value_7;
    sort_named_records(pointer_10, pointer_11, pointer_12, 1);
    move_assign_vector(pointer_9, value_70);
    value_8 = *pointer_9;
    value_9 = pointer_9[1] - *pointer_9;
    if (value_9 >= 0xC &&
        (!(*(uint16 *)value_8 ^ 0x4647 | AT(uint8, value_8, 2) ^ 0x58) || !(*(uint16 *)value_8 ^ 0x5746 | AT(uint8, value_8, 2) ^ 0x53))) {
        value_10 = 0;
        value_11 = 0;
        while (1) {
            value_12 = value_11;
            value_13 = value_10 + 64;
            value_14 = (uint64)(value_10 + 64) >> 3;
            if (value_14 >= value_9)
                break;
            value_15 = (AT(uint8, value_8, value_14) >> (value_10 ^ 7)) & 1;
            value_11 = value_15 + 2 * value_12;
            if ((uint32)++value_10 == 5) {
                if (value_11 <= 0) {
                    value_13 = 69;
                } else {
                    value_16 = -(8 * value_12 + 4 * value_15);
                    value_13 = 69;
                    do {
                        if (value_13 >> 3 >= value_9)
                            break;
                        ++value_13;
                    } while (value_16 + (uint32)value_13 != 69);
                }
                break;
            }
        }
        value_17 = (value_13 + 7) >> 3;
        value_18 = value_17 + 6;
        text_3 = aFontsALetterTh;
        if (value_17 + 6 > value_9) {
        LABEL_37:
            value_1 = pointer_20;
            pointer_13 = pointer_20;
            text_1 = text_3;
            goto LABEL_38;
        }
        value_19 = value_17 + 4;
        pointer_19 = pointer_9 + 3;
        value_71 = value_8;
        value_72 = value_9;
        while (1) {
            value_20 = AT(uint8, value_8, value_19) & 0x3F;
            if (value_20 == 63) {
                value_21 = value_19 + 6;
                if (value_19 + 6 > value_9)
                    goto LABEL_37;
                value_20 = AT(uint8, value_8, value_18) | (uint64)(*(uint8 *)(value_8 + value_19 + 3) << 8) |
                           (*(uint8 *)(value_8 + value_19 + 4) << 16) | (*(uint8 *)(value_8 + value_19 + 5) << 24);
            } else {
                value_21 = value_18;
            }
            if (value_20 > value_9 - value_21)
                goto LABEL_37;
            value_22 = AT(uint16, value_8, value_19);
            if ((value_22 & 0xFFFFFFC0) != 0x12C0) {
                if (value_22 < 0x40)
                    goto LABEL_141;
                goto LABEL_131;
            }
            value_67 = AT(uint16, value_8, value_19);
            value_62 = value_21;
            wide_5 = 0;
            wide_4 = 0;
            wide_3 = 0;
            value_23 = 0;
            value_65 = 0;
            value_68 = value_8 + value_21;
            *(uint64 *)&wide_8 = value_8 + value_21;
            value_70 = value_20;
            *((uint64 *)&wide_8 + 1) = value_20;
            value_73 = 0;
            value_74 = 1;
            read_swf_u16(&wide_8);
            value_24 = (value_73 + 7) & 0xFFFFFFFFFFFFFFF8LL;
            value_73 = value_24;
            value_25 = 0;
            while (value_24 >> 3 < *((uint64 *)&wide_8 + 1)) {
                value_26 = *(uint8 *)(wide_8 + (value_24 >> 3));
                value_25 = _bittest(&value_26, (uint8)value_23 ^ 7) | (2 * value_25);
                value_73 = ++value_24;
                if ((uint32)++value_23 == 8)
                    goto LABEL_56;
            }
            value_74 = 0;
            value_25 = 0;
        LABEL_56:
            value_27 = (value_24 + 7) & 0xFFFFFFFFFFFFFFF8LL;
            value_28 = 0;
            while (1) {
                value_29 = value_27 + value_28;
                if ((value_27 + value_28) >> 3 >= *((uint64 *)&wide_8 + 1))
                    break;
                if ((uint32)++value_28 == 8) {
                    value_29 = value_27 + 8;
                    goto LABEL_61;
                }
            }
            value_74 = 0;
        LABEL_61:
            value_30 = (value_29 + 7) & 0xFFFFFFFFFFFFFFF8LL;
            value_73 = value_30;
            value_31 = 0;
            value_32 = 0;
            do {
                if (value_30 >> 3 >= *((uint64 *)&wide_8 + 1))
                    goto LABEL_75;
                value_33 = *(uint8 *)(wide_8 + (value_30 >> 3));
                value_32 = _bittest(&value_33, (uint8)value_31++ ^ 7) + 2 * value_32;
                value_73 = ++value_30;
            } while (value_31 != 8);
            if (value_32 && value_74) {
                value_34 = 0;
                value_35 = 1;
            LABEL_67:
                value_36 = (value_73 + 7) & 0xFFFFFFFFFFFFFFF8LL;
                value_73 = value_36;
                value_37 = 0;
                value_38 = 0;
                while (value_36 >> 3 < *((uint64 *)&wide_8 + 1)) {
                    value_39 = *(uint8 *)(wide_8 + (value_36 >> 3));
                    value_38 = (2 * value_38) | _bittest(&value_39, (uint8)value_37 ^ 7);
                    value_73 = ++value_36;
                    if ((uint32)++value_37 == 8) {
                        if (value_38) {
                            string_push_back(&wide_3, value_38);
                            value_35 = value_74;
                        }
                        if (++value_34 < (uint32)value_32 && value_35)
                            goto LABEL_67;
                        goto LABEL_76;
                    }
                }
            LABEL_75:
                value_74 = 0;
            }
        LABEL_76:
            swf_u16 = (int64 *)(uint16)read_swf_u16(&wide_8);
            value_64 = value_73 + 7;
            value_73 = (value_73 + 7) & 0xFFFFFFFFFFFFFFF8LL;
            wide_6 = 0;
            value_66 = 0;
            vector_allocate_u32((int64 *)&wide_6, (uint64)swf_u16 + 1);
            value_40 = *((uint64 *)&wide_6 + 1);
            pointer_21 = swf_u16;
            memset();
            pointer_14 = (uint32 *)(value_40 + 4LL * ((uint64)swf_u16 + 1));
            *((uint64 *)&wide_6 + 1) = pointer_14;
            for (j = (uint32 *)wide_6; j != pointer_14; ++j) {
                swf_u16_2 = (uint16)read_swf_u16(&wide_8);
                if ((value_25 & 8) != 0)
                    swf_u16_2 |= (uint32)read_swf_u16(&wide_8) << 16;
                *j = swf_u16_2;
            }
            if (!value_74)
                break;
            pointer_15 = pointer_21;
            value_41 = value_64 >> 3;
            value_42 = 8 * ((value_64 >> 3) + *(uint32 *)(wide_6 + 4LL * (uint64)pointer_21));
            *(uint64 *)&wide_8 = value_68;
            *((uint64 *)&wide_8 + 1) = value_70;
            value_73 = value_42;
            value_74 = 1;
            vector_resize_28b((int64 *)&wide_5, pointer_21);
            pointer_9 = (int64 *)value_69;
            if (pointer_15) {
                value_43 = value_68 + value_41;
                pointer_16 = 0;
                do {
                    if ((value_25 & 4) != 0) {
                        swf_u16_3 = (uint16)read_swf_u16(&wide_8);
                    } else {
                        value_44 = (value_73 + 7) & 0xFFFFFFFFFFFFFFF8LL;
                        value_73 = value_44;
                        value_45 = 0;
                        value_46 = 0;
                        while (value_44 >> 3 < *((uint64 *)&wide_8 + 1)) {
                            value_47 = *(uint8 *)(wide_8 + (value_44 >> 3));
                            value_46 = _bittest(&value_47, (uint8)value_45++ ^ 7) + 2 * value_46;
                            value_73 = ++value_44;
                            if (value_45 == 8)
                                goto LABEL_91;
                        }
                        value_74 = 0;
                        value_46 = 0;
                    LABEL_91:
                        swf_u16_3 = value_46;
                    }
                    value_48 = *(uint32 *)(wide_6 + 4LL * (uint64)pointer_16) + value_43 - *(uint32 *)pointer_9;
                    value_49 = wide_5;
                    value_50 = 28LL * (uint64)pointer_16;
                    AT(uint32, wide_5, value_50) = swf_u16_3;
                    *(uint32 *)(value_49 + value_50 + 4) = value_48;
                    pointer_16 = (int64 *)((char *)pointer_16 + 1);
                    *(uint128 *)(value_49 + value_50 + 8) = 0;
                    *(uint32 *)(value_49 + value_50 + 24) = 0;
                } while (pointer_16 != pointer_21);
            }
            if (value_25 < 0) {
                swf_u16_4 = read_swf_u16(&wide_8);
                vector_1.m128_u64[0] = (uint32)fonts_int_16c5dc;
                *((float *)&wide_4 + 2) = (float)swf_u16_4 / *(float *)&fonts_int_16c5dc;
                *((float *)&wide_4 + 3) = (float)(uint16)read_swf_u16(&wide_8) / *(float *)&fonts_int_16c5dc;
                read_swf_u16(&wide_8);
                value_59 = *((uint64 *)&wide_5 + 1);
                for (k = wide_5; k != value_59; k += 28)
                    AT(float, k, 8) = (float)(int16)read_swf_u16(&wide_8);
            }
            if (!value_74) {
                value_58 = 0;
                value_8 = value_71;
                value_9 = value_72;
                goto LABEL_124;
            }
            value_51 = value_63;
            value_52 = value_70;
            if (!(uint16)pointer_21) {
            LABEL_114:
                wide_1 = wide_5;
                value_56 = 0x6DB6DB6DB6DB6DB7LL * ((int64)(*((uint64 *)&wide_5 + 1) - wide_5) >> 2);
                if ((int64)(*((uint64 *)&wide_5 + 1) - wide_5) <= 3584) {
                    stable_sort_28b_records((char *)wide_5, *((char **)&wide_5 + 1),
                                            0x6DB6DB6DB6DB6DB7LL * ((int64)(*((uint64 *)&wide_5 + 1) - wide_5) >> 2), 0, 0);
                    value_58 = 1;
                } else {
                    get_temporary_sort_buffer(buffer_2, 0x6DB6DB6DB6DB6DB7LL * ((int64)(*((uint64 *)&wide_5 + 1) - wide_5) >> 2));
                    value_57 = *(uint64 *)&buffer_2[0];
                    stable_sort_28b_records((char *)wide_1, *((char **)&wide_1 + 1), value_56, *(int128 **)&buffer_2[0],
                                            *((int64 *)&buffer_2[0] + 1));
                    value_58 = 1;
                    if (value_57)
                        operator_delete();
                }
                goto LABEL_123;
            }
            pointer_17 = 0;
            while (1) {
                amount_6 = 0.0;
                ((int64 (*)())memset)(buffer_3, 0, sizeof(buffer_3));
                wide_7 = 0;
                ((int64 (*)())memset)(buffer_2, 0, sizeof(buffer_2));
                value_53 = value_41 + *(uint32 *)(wide_6 + 4LL * (uint64)pointer_17);
                buffer_1[0] = value_68;
                buffer_1[1] = value_52;
                buffer_1[2] = 8 * value_53;
                value_61 = 1;
                operator_new_2 = (uint32 *)operator_new(4);
                *operator_new_2 = -1;
                *(uint64 *)&buffer_2[0] = operator_new_2;
                *(uint64 *)&buffer_2[1] = operator_new_2 + 1;
                *((uint64 *)&buffer_2[0] + 1) = operator_new_2 + 1;
                read_swf_shape(buffer_1, 1u, 0, buffer_2, 0.0);
                if (!value_61)
                    break;
                value_54 = wide_7;
                *(uint64 *)&amount_7 = (uint32)int_16c700;
                if ((uint64)wide_7 != *((uint64 *)&wide_7 + 1)) {
                    vector_2 = (Vec128)mm_loaddup_pd((const double *)wide_7);
                    pointer_18 = (uint64 *)wide_7;
                    do {
                        value_55 = *((int *)pointer_18 + 6);
                        vector_12 = AS(Vec128, 0);
                        if (*((uint32 *)pointer_18 + 6) &&
                            (int)value_55 <= (int)((*(uint64 *)&buffer_2[2] - *((uint64 *)&buffer_2[1] + 1)) >> 3)) {
                            vector_12 = (Vec128) * (uint32 *)(*((uint64 *)&buffer_2[1] + 1) + 8 * value_55 - 8);
                            vector_12.m128_f32[0] = vector_12.m128_f32[0] * *(float *)&int_16c700;
                        }
                        vector_13 = (Vec128)*pointer_18;
                        vector_14 = (Vec128)pointer_18[1];
                        vector_15 = (Vec128)mm_movedup_pd((Vec128)vector_13);
                        vector_16 = (Vec128)mm_movedup_pd((Vec128)vector_14);
                        vector_17 = mm_shuffle_ps(vector_12, vector_12, 0);
                        vector_18 = (Vec128)mm_sub_ps(vector_13, vector_17);
                        vector_10 = mm_add_ps(vector_15, vector_17);
                        vector_4.m128_u64[1] = vector_10.m128_u64[1];
                        *(double *)vector_4.m128_u64 = vector_18.m128d_f64[0];
                        vector_19 = mm_sub_ps(vector_14, vector_17);
                        vector_3 = mm_add_ps(vector_17, vector_16);
                        vector_11.m128_u64[1] = vector_3.m128_u64[1];
                        vector_11.m128_u64[0] = vector_19.m128_u64[0];
                        vector_10.m128_u64[0] = vector_2.m128_u64[0];
                        vector_20 =
                            mm_blendv_ps(vector_2, vector_4, mm_cmplt_ps((Vec128)mm_blend_pd(vector_18, (Vec128)vector_2, 2), vector_10));
                        vector_3.m128_u64[0] = vector_20.m128_u64[0];
                        vector_1 = mm_cmplt_ps(mm_blend_ps(vector_19, vector_20, 12), vector_3);
                        amount_6 = *(double *)vector_1.m128_u64;
                        vector_2 = mm_blendv_ps(vector_20, vector_11, vector_1);
                        pointer_18 = (uint64 *)((char *)pointer_18 + 28);
                    } while (pointer_18 != *((uint64 **)&wide_7 + 1));
                    *(Vec128 *)&buffer_3[8] = vector_2;
                    *(Vec128 *)(wide_5 + 28LL * (uint64)pointer_17 + 12) = vector_2;
                }
                if (value_51) {
                    value_51(amount_6, *(double *)vector_1.m128_u64, *(double *)vector_2.m128_u64, *(double *)vector_3.m128_u64,
                             *(double *)vector_10.m128_u64, *(double *)vector_11.m128_u64, *(double *)vector_4.m128_u64, amount_7);
                    value_54 = wide_7;
                }
                if (value_54) {
                    *((uint64 *)&wide_7 + 1) = value_54;
                    operator_delete();
                }
                if (*((uint64 *)&buffer_2[1] + 1)) {
                    *(uint64 *)&buffer_2[2] = *((uint64 *)&buffer_2[1] + 1);
                    operator_delete();
                }
                if (*(uint64 *)&buffer_2[0]) {
                    *((uint64 *)&buffer_2[0] + 1) = *(uint64 *)&buffer_2[0];
                    operator_delete();
                }
                pointer_17 = (int64 *)((char *)pointer_17 + 1);
                value_52 = value_70;
                if (pointer_17 == pointer_21)
                    goto LABEL_114;
            }
            if ((uint64)wide_7) {
                *((uint64 *)&wide_7 + 1) = wide_7;
                operator_delete();
            }
            value_8 = value_71;
            value_9 = value_72;
            if (*((uint64 *)&buffer_2[1] + 1)) {
                *(uint64 *)&buffer_2[2] = *((uint64 *)&buffer_2[1] + 1);
                operator_delete();
            }
            if (*(uint64 *)&buffer_2[0]) {
                *((uint64 *)&buffer_2[0] + 1) = *(uint64 *)&buffer_2[0];
                operator_delete();
            }
            value_58 = 0;
        LABEL_124:
            if ((uint64)wide_6) {
                *((uint64 *)&wide_6 + 1) = wide_6;
                operator_delete();
            }
            vector_push_back_named_record(pointer_19, &wide_3);
            if ((uint64)wide_5) {
                *((uint64 *)&wide_5 + 1) = wide_5;
                operator_delete();
            }
            if ((wide_3 & 1) != 0)
                operator_delete();
            value_21 = value_62;
            value_20 = value_70;
            if (((value_67 >= 0x40) & (uint8)value_58) == 0) {
                if (!value_58)
                    goto LABEL_37;
            LABEL_141:
                text_2 = (char *)&data_15b0c2;
                if (pointer_9[3] == pointer_9[4])
                    text_2 = aFontsALetterTh;
                text_3 = text_2;
                goto LABEL_37;
            }
        LABEL_131:
            value_19 = value_20 + value_21;
            value_18 = value_20 + value_21 + 2;
            if (value_18 > value_9)
                goto LABEL_37;
        }
        value_58 = 0;
        pointer_9 = (int64 *)value_69;
    LABEL_123:
        value_8 = value_71;
        value_9 = value_72;
        goto LABEL_124;
    }
    text_1 = aFontsNotAnUnco;
    value_1 = pointer_20;
    pointer_13 = pointer_20;
LABEL_38:
    string_assign_from_cstring(pointer_13, text_1);
LABEL_39:
    if ((wide_2 & 1) != 0)
        operator_delete();
    return value_1;
}

// Checks a movie header and walks its tags, reporting broken ones.
int64 walk_movie_tags(int64 arg_1, uint64 arg_2, int64 arg_3, int64 arg_4) {
    int64 value_1;
    int value_2, value_3, value_6, value_7;
    uint64 value_4, value_5;
    char walk_font_tags_2;
    uint8 *pointer_1;
    char *text_1;
    uint8 buffer_1[17];

    if (arg_2 < 0xC || *(uint16 *)arg_1 ^ 0x4647 | AT(uint8, arg_1, 2) ^ 0x58 && *(uint16 *)arg_1 ^ 0x5746 | AT(uint8, arg_1, 2) ^ 0x53) {
        if (arg_4)
            string_assign_cstring(arg_4, aNotAnUncompres);
        LOW32(pointer_1) = 0;
    } else {
        value_1 = 0;
        value_2 = 0;
        while (1) {
            value_3 = value_2;
            value_4 = value_1 + 64;
            value_5 = (uint64)(value_1 + 64) >> 3;
            if (value_5 >= arg_2)
                break;
            value_6 = (AT(uint8, arg_1, value_5) >> (value_1 ^ 7)) & 1;
            value_2 = value_6 + 2 * value_3;
            if ((uint32)++value_1 == 5) {
                if (value_2 <= 0) {
                    value_4 = 69;
                } else {
                    value_7 = -(8 * value_3 + 4 * value_6);
                    value_4 = 69;
                    do {
                        if (value_4 >> 3 >= arg_2)
                            break;
                        ++value_4;
                    } while (value_7 + (uint32)value_4 != 69);
                }
                break;
            }
        }
        pointer_1 = buffer_1;
        buffer_1[0] = 0;
        walk_font_tags_2 = walk_font_tags(arg_1, arg_2, ((value_4 + 7) >> 3) + 4, buffer_1, arg_3);
        LOW8(pointer_1) = walk_font_tags_2 & (buffer_1[0] == 0);
        if (arg_4 && !(uint8)pointer_1) {
            text_1 = aAShapeOrFontTh;
            if (!buffer_1[0])
                text_1 = aTheMovieSTagsR;
            string_assign_cstring(arg_4, text_1);
        }
    }
    return (uint32)pointer_1;
}

// Follows a movie character and its children recursively and gathers its shapes.
double collect_shapes_of_character(int64 arg_1, uint16 arg_2, int64 arg_3, uint128 *pointer_1, uint64 *pointer_2, int arg_4) {
    int64 value_1, value_2, value_3, value_4, value_6, value_8, value_11, value_12, array_72b, value_17, value_18, value_19, value_20,
        value_21;
    uint16 value_5, value_7;
    int128 collect_shapes, wide_1, wide_2, wide_3, wide_4, wide_5;
    uint64 value_9, value_10, value_13, value_14, value_15, value_16;
    double result;
    int value_22;
    uint64 *pointer_3;
    int64 *pointer_4;
    int64 *pointer_5;
    uint16 *pointer_6;
    uint16 *pointer_7;
    uint64 *pointer_8;
    char *text_1;
    char *text_2;
    char *text_3;
    uint8 buffer_1[24];
    uint128 *pointer_9;
    uint8 buffer_2[26];

    if (arg_4 <= 8) {
        pointer_3 = pointer_2;
        value_1 = AT(uint64, arg_1, 8);
        if (!value_1)
            goto LABEL_9;
        value_2 = arg_1 + 8;
        do {
            pointer_4 = (int64 *)(value_1 + 8);
            if (AT(uint16, value_1, 32) >= arg_2) {
                pointer_4 = (int64 *)value_1;
                value_2 = value_1;
            }
            value_1 = *pointer_4;
        } while (*pointer_4);
        if (value_2 != arg_1 + 8 && AT(uint16, value_2, 32) <= arg_2) {
            value_8 = value_2 + 40;
            *(uint64 *)&buffer_2[18] = AT(uint64, arg_3, 16);
            *(uint128 *)&buffer_2[2] = *(uint128 *)arg_3;
            wide_1 = *pointer_1;
            wide_5 = pointer_1[1];
            wide_4 = wide_1;
            value_9 = pointer_2[1];
            value_10 = pointer_2[2];
            if (value_9 >= value_10) {
                value_13 = 0x38E38E38E38E38ELL;
                value_14 = 0x8E38E38E38E38E39LL * ((int64)(value_9 - *pointer_2) >> 3);
                value_15 = value_14 + 1;
                if (value_14 + 1 > 0x38E38E38E38E38ELL) {
                    throw_vector_length_error_72b();
                    __debugbreak();
                }
                value_16 = 0x8E38E38E38E38E39LL * ((int64)(value_10 - *pointer_2) >> 3);
                if (2 * value_16 > value_15)
                    value_15 = 2 * value_16;
                if (value_16 < 0x1C71C71C71C71C7LL)
                    value_13 = value_15;
                if (value_13) {
                    array_72b = allocate_array_72b((int64)(pointer_2 + 2), value_13);
                } else {
                    array_72b = 0;
                    value_17 = 0;
                }
                text_2 = (char *)(array_72b + 72 * value_14);
                value_18 = array_72b + 72 * value_17;
                *(uint64 *)text_2 = value_8;
                *((uint16 *)text_2 + 4) = arg_2;
                wide_3 = *(uint128 *)buffer_2;
                AT(uint128, text_2, 20) = *(uint128 *)&buffer_2[10];
                AT(uint128, text_2, 10) = wide_3;
                collect_shapes = wide_4;
                AT(uint128, text_2, 52) = wide_5;
                AT(uint128, text_2, 36) = collect_shapes;
                text_1 = text_2 + 72;
                value_19 = *pointer_3;
                value_20 = pointer_3[1];
                if (value_20 != *pointer_3) {
                    do {
                        text_3 = text_2;
                        text_2 -= 72;
                        copy_memory(text_2, (const void *)(value_20 - 72), 0x40u);
                        *((uint32 *)text_3 - 2) = *(uint32 *)(value_20 - 8);
                        value_20 -= 72;
                    } while (value_20 != value_19);
                    value_20 = *pointer_3;
                }
                *pointer_3 = text_2;
                pointer_3[1] = text_1;
                pointer_3[2] = value_18;
                if (value_20)
                    operator_delete();
            } else {
                *(uint64 *)value_9 = value_8;
                AT(uint16, value_9, 8) = arg_2;
                value_11 = *(uint64 *)&buffer_2[10];
                value_12 = *(uint64 *)&buffer_2[18];
                AT(uint128, value_9, 10) = *(uint128 *)buffer_2;
                AT(uint64, value_9, 20) = value_11;
                AT(uint64, value_9, 28) = value_12;
                *(uint64 *)&collect_shapes = wide_4;
                wide_2 = wide_5;
                AT(uint128, value_9, 36) = wide_4;
                AT(uint128, value_9, 52) = wide_2;
                text_1 = (char *)(value_9 + 72);
            }
            pointer_3[1] = text_1;
        } else {
        LABEL_9:
            value_3 = AT(uint64, arg_1, 32);
            if (value_3) {
                value_4 = arg_1 + 32;
                do {
                    pointer_5 = (int64 *)(value_3 + 8);
                    if (AT(uint16, value_3, 32) >= arg_2) {
                        pointer_5 = (int64 *)value_3;
                        value_4 = value_3;
                    }
                    value_3 = *pointer_5;
                } while (*pointer_5);
                pointer_9 = pointer_1;
                value_22 = arg_4;
                value_21 = arg_1;
                if (value_4 != arg_1 + 32 && AT(uint16, value_4, 32) <= arg_2) {
                    pointer_6 = *(uint16 **)(value_4 + 40);
                    pointer_7 = *(uint16 **)(value_4 + 48);
                    if (pointer_6 != pointer_7) {
                        ++value_22;
                        do {
                            pointer_8 = pointer_3;
                            value_5 = *pointer_6;
                            value_6 = arg_3;
                            multiply_affine_matrices(buffer_1, (int64)(pointer_6 + 2), (uint64 *)arg_3);
                            apply_color_transform(&wide_4, pointer_6 + 14, pointer_9);
                            value_7 = value_5;
                            pointer_3 = pointer_8;
                            *(double *)&collect_shapes =
                                collect_shapes_of_character(value_21, value_7, buffer_1, &wide_4, pointer_8, value_22);
                            arg_3 = value_6;
                            pointer_6 += 30;
                        } while (pointer_6 != pointer_7);
                    }
                }
            }
        }
    }
    *(uint64 *)&result = collect_shapes;
    return result;
}

// Appends a shape record to a growing list.
int64 vector_push_back_shape(int64 *pointer_1, int64 arg_1) {
    uint64 value_1, value_2, value_5, value_7, value_11, value_12;
    int64 result, value_3, value_4, value_6, array_64b, value_8, value_9, value_10, value_14, value_15;
    int value_13;
    int64 *pointer_2;
    uint64 buffer_1[2];
    int64 *pointer_3;

    value_1 = pointer_1[1];
    value_2 = pointer_1[2];
    if (value_1 < value_2) {
        AT(uint64, value_1, 16) = AT(uint64, arg_1, 16);
        *(uint128 *)value_1 = *(uint128 *)arg_1;
        *(uint128 *)arg_1 = 0;
        result = 0;
        AT(uint64, arg_1, 16) = 0;
        AT(uint64, value_1, 40) = 0;
        AT(uint128, value_1, 24) = 0;
        AT(uint128, value_1, 24) = AT(uint128, arg_1, 24);
        AT(uint64, value_1, 40) = AT(uint64, arg_1, 40);
        AT(uint64, arg_1, 40) = 0;
        AT(uint128, arg_1, 24) = 0;
        AT(uint128, value_1, 48) = AT(uint128, arg_1, 48);
        value_3 = value_1 + 64;
    LABEL_12:
        pointer_1[1] = value_3;
        return result;
    }
    value_4 = (int64)(value_1 - *pointer_1) >> 6;
    value_5 = (uint64)(value_4 + 1) >> 58;
    if (!value_5) {
        value_6 = value_2 - *pointer_1;
        value_7 = value_6 >> 5;
        if (value_6 >> 5 <= (uint64)(value_4 + 1))
            value_7 = value_4 + 1;
        pointer_2 = pointer_1 + 2;
        if ((uint64)value_6 >= 0x7FFFFFFFFFFFFFC0LL)
            value_7 = 0x3FFFFFFFFFFFFFFLL;
        pointer_3 = pointer_1 + 2;
        if (value_7) {
            array_64b = allocate_array_64b(pointer_2, value_7);
        } else {
            array_64b = 0;
            value_8 = 0;
        }
        buffer_1[0] = array_64b;
        value_9 = value_4 << 6;
        value_14 = array_64b + value_9;
        buffer_1[1] = array_64b + value_9;
        value_15 = array_64b + (value_8 << 6);
        *(uint64 *)(array_64b + value_9 + 16) = AT(uint64, arg_1, 16);
        AT(uint128, array_64b, value_9) = *(uint128 *)arg_1;
        *(uint128 *)arg_1 = 0;
        AT(uint64, arg_1, 16) = 0;
        *(uint64 *)(array_64b + value_9 + 40) = 0;
        *(uint128 *)(array_64b + value_9 + 24) = 0;
        *(uint128 *)(array_64b + value_9 + 24) = AT(uint128, arg_1, 24);
        *(uint64 *)(array_64b + value_9 + 40) = AT(uint64, arg_1, 40);
        AT(uint64, arg_1, 40) = 0;
        AT(uint128, arg_1, 24) = 0;
        *(uint128 *)(array_64b + value_9 + 48) = AT(uint128, arg_1, 48);
        value_14 += 64;
        relocate_records_64b_checked(pointer_1, buffer_1);
        value_3 = pointer_1[1];
        result = destroy_split_buffer_64b(buffer_1);
        goto LABEL_12;
    }
    throw_vector_length_error_64b();
    if ((int)value_5 <= 0)
        return 0;
    value_10 = *pointer_1;
    value_11 = pointer_1[1];
    value_12 = pointer_1[2];
    LOW32(result) = 0;
    while (value_12 >> 3 < value_11) {
        value_13 = *(uint8 *)(value_10 + (value_12 >> 3));
        result = (uint32)_bittest(&value_13, ~(uint8)value_12++ & 7) + 2 * (uint32)result;
        pointer_1[2] = value_12;
        LOW32(value_5) = value_5 - 1;
        if (!(uint32)value_5)
            return result;
    }
    *((uint8 *)pointer_1 + 24) = 0;
    return 0;
}

// Returns the index of an entry whose name matches, or -1.
int64 find_icon_by_name(int64 arg_1, int64 arg_2) {
    uint32 value_1;
    int64 value_2, value_3, value_4, value_5, value_6;

    value_1 = -1;
    if (arg_2) {
        value_2 = AT(uint64, arg_1, 24);
        value_3 = AT(uint64, arg_1, 32) - value_2;
        if (value_3) {
            value_4 = 0x6DB6DB6DB6DB6DB7LL * (value_3 >> 3);
            value_5 = value_2 + 16;
            value_6 = 0;
            while ((uint32)strstr()) {
                ++value_6;
                value_5 += 56;
                if (value_4 == value_6)
                    return value_1;
            }
            return (uint32)value_6;
        }
    }
    return value_1;
}

// Turns a shape's records into outlines and computes their bounds. Careful: this C does not know where the
// original gets rdx from; the ELF uses the exact code.
int64 *build_shape_outline(int64 *pointer_1, int64 *pointer_2, int64 arg_1, int64 arg_2) {
    int64 value_1, value_2, value_3, value_4, value_5, value_6, value_7, value_9, value_10, value_11;
    int value_8;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_9, vector_10, vector_11, vector_12, vector_13;
    Vec128 vector_8;
    char value_12;
    uint32 *u32_array;
    uint64 *pointer_3;
    uint64 buffer_1[3];

    // Never set in the original either: leftovers of the registers.
    value_5 = 0;
    *((uint128 *)pointer_1 + 4) = 0;
    *((uint128 *)pointer_1 + 3) = 0;
    *((uint128 *)pointer_1 + 2) = 0;
    *((uint128 *)pointer_1 + 1) = 0;
    *(uint128 *)pointer_1 = 0;
    pointer_1[10] = 0;
    value_1 = pointer_2[1] - *pointer_2;
    value_2 = AT(uint32, arg_1, 4);
    buffer_1[0] = *pointer_2;
    buffer_1[1] = value_1;
    buffer_1[2] = 8 * value_2;
    value_12 = 1;
    u32_array = (uint32 *)allocate_u32_array((int64)(pointer_1 + 2), 1u);
    value_3 = *pointer_1;
    value_4 = pointer_1[1];
    value_6 = (int64)&u32_array[value_5];
    *u32_array = -1;
    value_7 = (int64)(u32_array + 1);
    while (value_4 != value_3) {
        value_8 = *(uint32 *)(value_4 - 4);
        value_4 -= 4;
        *--u32_array = value_8;
    }
    *pointer_1 = (int64)u32_array;
    pointer_1[1] = value_7;
    pointer_1[2] = value_6;
    if (value_3)
        operator_delete();
    pointer_1[1] = value_7;
    read_swf_shape(buffer_1, 1u, 0, pointer_1, 0.0);
    pointer_3 = (uint64 *)pointer_1[6];
    value_9 = pointer_1[7];
    if (pointer_3 != (uint64 *)value_9) {
        vector_1 = (Vec128)mm_loaddup_pd((const double *)pointer_3);
        value_10 = pointer_1[3];
        do {
            value_11 = *((int *)pointer_3 + 6);
            vector_2 = AS(Vec128, 0);
            if (*((uint32 *)pointer_3 + 6) && (int)value_11 <= (int)((uint64)(pointer_1[4] - value_10) >> 3)) {
                vector_2 = (Vec128) * (uint32 *)(value_10 + 8 * value_11 - 8);
                vector_2.m128_f32[0] = vector_2.m128_f32[0] * *(float *)&int_16c700;
            }
            vector_3 = (Vec128)*pointer_3;
            vector_4 = (Vec128)pointer_3[1];
            vector_5 = (Vec128)mm_movedup_pd((Vec128)vector_3);
            vector_6 = (Vec128)mm_movedup_pd((Vec128)vector_4);
            vector_7 = mm_shuffle_ps(vector_2, vector_2, 0);
            vector_8 = (Vec128)mm_sub_ps(vector_3, vector_7);
            vector_9 = mm_add_ps(vector_5, vector_7);
            vector_10.m128_u64[1] = vector_9.m128_u64[1];
            *(double *)vector_10.m128_u64 = vector_8.m128d_f64[0];
            vector_11 = mm_sub_ps(vector_4, vector_7);
            vector_12 = mm_add_ps(vector_7, vector_6);
            vector_6.m128_u64[1] = vector_12.m128_u64[1];
            vector_6.m128_u64[0] = vector_11.m128_u64[0];
            vector_9.m128_u64[0] = vector_1.m128_u64[0];
            vector_13 = mm_blendv_ps(vector_1, vector_10, mm_cmplt_ps((Vec128)mm_blend_pd(vector_8, (Vec128)vector_1, 2), vector_9));
            vector_12.m128_u64[0] = vector_13.m128_u64[0];
            vector_1 = mm_blendv_ps(vector_13, vector_6, mm_cmplt_ps(mm_blend_ps(vector_11, vector_13, 12), vector_12));
            pointer_3 = (uint64 *)((char *)pointer_3 + 28);
        } while (pointer_3 != (uint64 *)value_9);
        AT(Vec128, pointer_1, 9) = vector_1;
    }
    return pointer_1;
}

// Decodes the bit-packed edges of a movie shape into points. Careful: this C does not know where the original
// gets rcx from; the ELF uses the exact code.
char read_swf_shape(int64 arg_1, uint32 arg_2, char arg_3, uint64 *pointer_1, double amount_1) {
    int64 value_1, array_28b, value_6, array_28b_2, value_8, value_9, value_10, value_11, value_12, value_15, value_16, value_18, value_19,
        value_20;
    int64 value_21, value_22, value_28, value_29, value_30;
    int value_2, value_3, value_4, value_5, value_13, value_24, swf_signed_bits_3;
    uint32 swf_signed_bits, swf_signed_bits_2, swf_signed_bits_4, value_31, swf_signed_bits_5, value_32;
    Vec128 inserted, vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11,
        vector_13, vector_15;
    Vec128 vector_16, vector_17, vector_18;
    float amount_2, hypotf_2, amount_3;
    uint64 value_7, value_14, value_17;
    int128 wide_1, wide_2;
    char value_23;
    int32 value_25, value_26, value_27, value_33, value_34, value_35;
    Vec128 vector_12, vector_14;
    uint64 *pointer_2;
    Vec128 *pointer_3;
    Vec128 *pointer_4;
    int64 *pointer_5;

    value_1 = arg_1;
    value_32 = ((int64 (*)(int64, int64, double))inside_47920)(arg_1, 4, amount_1);
    LOW32(array_28b) = ((int64 (*)(int64, int64))inside_47920)(arg_1, 4);
    value_31 = array_28b;
    if (!AT(uint8, arg_1, 24))
        return array_28b;
    pointer_5 = pointer_1 + 6;
    pointer_2 = pointer_1 + 8;
    vector_18 = AS(Vec128, 0);
    LOW32(value_30) = 0;
    LOW32(value_29) = 0;
    value_34 = 0;
    value_35 = 0;
    value_33 = 0;
    while (1) {
        while (!(uint32)((int64 (*)(int64, int64))inside_47920)(value_1, 1)) {
            LOW32(array_28b) = ((int64 (*)(int64, int64))inside_47920)(value_1, 5);
            if (!(uint32)array_28b)
                return array_28b;
            value_23 = array_28b;
            if ((array_28b & 1) != 0) {
                value_24 = ((int64 (*)(int64, int64))inside_47920)(value_1, 5);
                swf_signed_bits_5 = read_swf_signed_bits(value_1, value_24);
                LOW32(array_28b) = read_swf_signed_bits(value_1, value_24);
                vector_18 = mm_cvtepi32_ps(mm_insert_epi32(mm_cvtsi32_si128(swf_signed_bits_5), array_28b, 1));
            }
            if ((value_23 & 2) != 0) {
                LOW32(array_28b) = ((int64 (*)(int64, uint64))inside_47920)(value_1, value_32);
                value_25 = array_28b + value_30;
                if (!(uint32)array_28b)
                    value_25 = 0;
                value_34 = value_25;
            }
            if ((value_23 & 4) != 0) {
                LOW32(array_28b) = ((int64 (*)(int64, uint64))inside_47920)(value_1, value_32);
                value_26 = array_28b + value_30;
                if (!(uint32)array_28b)
                    value_26 = 0;
                value_35 = value_26;
            }
            if ((value_23 & 8) != 0) {
                LOW32(array_28b) = ((int64 (*)(int64, uint64))inside_47920)(value_1, value_31);
                value_27 = array_28b + value_29;
                if (!(uint32)array_28b)
                    value_27 = 0;
                value_33 = value_27;
            }
            if ((value_23 & 0x10) != 0) {
                if (!arg_3) {
                    AT(uint8, value_1, 24) = 0;
                    return array_28b;
                }
                value_30 = (pointer_1[1] - *pointer_1) >> 2;
                value_29 = (pointer_1[4] - pointer_1[3]) >> 3;
                parse_swf_fill_styles(value_1, arg_2, (int **)pointer_1);
                value_32 = ((int64 (*)(int64, int64))inside_47920)(value_1, 4);
                LOW32(array_28b) = ((int64 (*)(int64, int64))inside_47920)(value_1, 4);
                value_31 = array_28b;
                value_33 = 0;
                value_35 = 0;
                value_34 = 0;
            }
            if (!AT(uint8, value_1, 24))
                return array_28b;
        }
        value_2 = ((int64 (*)(int64, int64))inside_47920)(value_1, 1);
        value_3 = ((int64 (*)(int64, int64))inside_47920)(value_1, 4) + 2;
        if (!value_2) {
            swf_signed_bits_4 = read_swf_signed_bits(value_1, value_3);
            swf_signed_bits_3 = read_swf_signed_bits(value_1, value_3);
            swf_signed_bits_2 = read_swf_signed_bits(value_1, value_3);
            vector_15 = mm_add_ps(mm_cvtepi32_ps(mm_insert_epi32(mm_cvtsi32_si128(swf_signed_bits_4), swf_signed_bits_3, 1)), vector_18);
            vector_17 = mm_add_ps(
                mm_cvtepi32_ps(mm_insert_epi32(mm_cvtsi32_si128(swf_signed_bits_2), read_swf_signed_bits(value_1, value_3), 1)), vector_15);
            vector_2 = mm_sub_ps(vector_15, vector_18);
            hypotf_2 = hypotf(vector_2.m128_f32[0], mm_movehdup_ps(vector_2).m128_f32[0]);
            vector_3 = mm_sub_ps(vector_17, vector_15);
            vector_1 = vector_17;
            value_4 = (int)(float)((float)(hypotf(vector_3.m128_f32[0], mm_movehdup_ps(vector_3).m128_f32[0]) + hypotf_2) /
                                   *(float *)&fonts_int_16c7bc);
            if (value_4 >= 16)
                value_4 = 16;
            if (value_4 < 3)
                value_4 = 2;
            amount_2 = (float)value_4;
            pointer_3 = (Vec128 *)pointer_1[7];
            value_5 = 1;
            vector_4 = vector_18;
            do {
                inserted = AS(Vec128, 0);
                vector_5 = vector_4;
                inserted.m128_f32[0] = (float)value_5 / amount_2;
                vector_6 = (Vec128)(uint32)int_16c594;
                vector_6.m128_f32[0] = *(float *)&int_16c594 - inserted.m128_f32[0];
                vector_7 = vector_6;
                vector_7.m128_f32[0] = vector_6.m128_f32[0] * vector_6.m128_f32[0];
                vector_6.m128_f32[0] = (float)(vector_6.m128_f32[0] + vector_6.m128_f32[0]) * inserted.m128_f32[0];
                inserted.m128_f32[0] = inserted.m128_f32[0] * inserted.m128_f32[0];
                vector_4 =
                    mm_add_ps(mm_mul_ps(mm_moveldup_ps(inserted), vector_1),
                              mm_add_ps(mm_mul_ps(mm_moveldup_ps(vector_7), vector_18), mm_mul_ps(mm_moveldup_ps(vector_6), vector_15)));
                if ((uint64)pointer_3 >= *pointer_2) {
                    value_6 = 0x6DB6DB6DB6DB6DB7LL * (((int64)pointer_3 - *pointer_5) >> 2);
                    value_7 = value_6 + 1;
                    if ((uint64)(value_6 + 1) > 0x924924924924924LL)
                        goto LABEL_73;
                    if (0xDB6DB6DB6DB6DB6ELL * ((*pointer_2 - *pointer_5) >> 2) > value_7)
                        value_7 = 0xDB6DB6DB6DB6DB6ELL * ((*pointer_2 - *pointer_5) >> 2);
                    if ((uint64)(0x6DB6DB6DB6DB6DB7LL * ((*pointer_2 - *pointer_5) >> 2)) >= 0x492492492492492LL)
                        value_7 = 0x924924924924924LL;
                    vector_16 = vector_4;
                    if (value_7) {
                        array_28b_2 = allocate_array_28b((int64)(pointer_1 + 8), value_7);
                        vector_4 = vector_16;
                    } else {
                        array_28b_2 = 0;
                        value_8 = 0;
                    }
                    value_9 = 28 * value_6;
                    value_10 = array_28b_2 + value_9;
                    AT(Vec128, array_28b_2, value_9) = mm_movelh_ps(vector_5, vector_4);
                    *(uint32 *)(array_28b_2 + value_9 + 16) = value_34;
                    *(uint32 *)(array_28b_2 + value_9 + 20) = value_35;
                    *(uint32 *)(array_28b_2 + value_9 + 24) = value_33;
                    value_11 = pointer_1[6];
                    value_12 = pointer_1[7];
                    if (value_12 != value_11) {
                        do {
                            wide_1 = *(uint128 *)(value_12 - 28);
                            *(uint128 *)(value_10 - 16) = *(uint128 *)(value_12 - 16);
                            *(uint128 *)(value_10 - 28) = wide_1;
                            value_10 -= 28;
                            value_12 -= 28;
                        } while (value_12 != value_11);
                        value_12 = *pointer_5;
                    }
                    pointer_3 = (Vec128 *)(array_28b_2 + value_9 + 28);
                    pointer_1[6] = value_10;
                    pointer_1[7] = pointer_3;
                    pointer_1[8] = 27 * value_8 + array_28b_2 + value_8;
                    if (value_12) {
                        operator_delete();
                        vector_4 = vector_16;
                    }
                    vector_1 = vector_17;
                    amount_2 = (float)value_4;
                } else {
                    *pointer_3 = mm_movelh_ps(vector_5, vector_4);
                    pointer_3[1].m128_i32[0] = value_34;
                    pointer_3[1].m128_i32[1] = value_35;
                    pointer_3[1].m128_i32[2] = value_33;
                    pointer_3 = (Vec128 *)((char *)pointer_3 + 28);
                }
                pointer_1[7] = pointer_3;
                LOW8(array_28b) = value_5 + 1;
            } while (value_5++ != value_4);
            value_1 = arg_1;
            goto LABEL_49;
        }
        if ((uint32)((int64 (*)(int64, int64))inside_47920)(value_1, 1)) {
            swf_signed_bits = read_swf_signed_bits(value_1, value_3);
            inserted = (Vec128)mm_insert_epi32(mm_cvtsi32_si128(swf_signed_bits), read_swf_signed_bits(value_1, value_3), 1);
            vector_1 = mm_add_ps(mm_cvtepi32_ps((Vec128)inserted), vector_18);
        } else {
            value_13 = ((int64 (*)(int64, int64))inside_47920)(value_1, 1);
            inserted = AS(Vec128, 0);
            inserted.m128_f32[0] = (float)(int)read_swf_signed_bits(value_1, value_3);
            if (value_13) {
                vector_8 = mm_movehdup_ps(vector_18);
                vector_8.m128_f32[0] = vector_8.m128_f32[0] + inserted.m128_f32[0];
                vector_1 = mm_insert_ps(vector_18, vector_8, 16);
            } else {
                vector_1 = vector_18;
                vector_1.m128_f32[0] = vector_18.m128_f32[0] + inserted.m128_f32[0];
            }
        }
        pointer_4 = (Vec128 *)pointer_1[7];
        value_14 = pointer_1[8];
        if ((uint64)pointer_4 >= value_14)
            break;
        *pointer_4 = mm_movelh_ps(vector_18, vector_1);
        pointer_4[1].m128_i32[0] = value_34;
        pointer_4[1].m128_i32[1] = value_35;
        LOW8(array_28b) = value_33;
        pointer_4[1].m128_i32[2] = value_33;
        value_15 = (int64)&pointer_4[1].m128_i64[1] + 4;
    LABEL_48:
        pointer_1[7] = value_15;
    LABEL_49:
        vector_18 = vector_1;
        if (!AT(uint8, value_1, 24))
            return array_28b;
    }
    value_16 = 0x6DB6DB6DB6DB6DB7LL * (((int64)pointer_4 - *pointer_5) >> 2);
    value_7 = value_16 + 1;
    if ((uint64)(value_16 + 1) <= 0x924924924924924LL) {
        value_17 = 0x6DB6DB6DB6DB6DB7LL * ((int64)(value_14 - *pointer_5) >> 2);
        if (2 * value_17 > value_7)
            value_7 = 2 * value_17;
        if (value_17 >= 0x492492492492492LL)
            value_7 = 0x924924924924924LL;
        if (value_7) {
            array_28b = allocate_array_28b((int64)(pointer_1 + 8), value_7);
        } else {
            array_28b = 0;
            value_18 = 0;
        }
        value_19 = 28 * value_16;
        value_20 = array_28b + value_19;
        AT(Vec128, array_28b, value_19) = mm_movelh_ps(vector_18, vector_1);
        *(uint32 *)(array_28b + value_19 + 16) = value_34;
        *(uint32 *)(array_28b + value_19 + 20) = value_35;
        *(uint32 *)(array_28b + value_19 + 24) = value_33;
        value_21 = pointer_1[6];
        value_22 = pointer_1[7];
        if (value_22 != value_21) {
            do {
                wide_2 = *(uint128 *)(value_22 - 28);
                *(uint128 *)(value_20 - 16) = *(uint128 *)(value_22 - 16);
                *(uint128 *)(value_20 - 28) = wide_2;
                value_20 -= 28;
                value_22 -= 28;
            } while (value_22 != value_21);
            value_22 = *pointer_5;
        }
        value_15 = array_28b + value_19 + 28;
        pointer_1[6] = value_20;
        pointer_1[7] = value_15;
        pointer_1[8] = 27 * value_18 + array_28b + value_18;
        if (value_22)
            LOW8(array_28b) = operator_delete();
        goto LABEL_48;
    }
LABEL_73:
    throw_vector_length_error_28b();
    amount_3 = inserted.m128_f32[0];
    array_28b = find_font_glyph_entry(pointer_5[3] + 56LL * (int)value_7);
    if (array_28b) {
        vector_9 = inserted;
        vector_9.m128_f32[0] = inserted.m128_f32[0] / *(float *)&fonts_int_16c5dc;
        vector_10 = (Vec128)AT(uint64, array_28b, 12);
        vector_11 = mm_moveldup_ps(vector_9);
        vector_12 = mm_cvttps_epi32(mm_round_ps(mm_mul_ps(vector_11, vector_10), 9));
        vector_13 = (Vec128)AT(uint32, array_28b, 20);
        vector_14 = AS(Vec128, 0);
        if (vector_13.m128_f32[0] > vector_10.m128_f32[0])
            vector_14 = mm_sub_epi32(
                mm_cvttps_epi32(mm_round_ps(mm_mul_ps(vector_11, mm_insert_ps(vector_13, (Vec128)AT(uint32, array_28b, 24), 16)), 10)),
                vector_12);
        *(float *)value_28 = (float)(amount_3 / *(float *)&fonts_int_16c5dc) * AT(float, array_28b, 8);
        AT(Vec128, value_28, 4) = mm_unpacklo_epi64(vector_12, vector_14);
        AT(uint32, value_28, 20) = 0;
    }
    LOW8(array_28b) = array_28b != 0;
    return array_28b;
}

// Rasterizes one shape into a picture of the wanted size.
int64 render_icon_picture(int64 arg_1, int arg_2, int64 arg_3, int64 arg_4) {
    int64 font_glyph_entry, value_1, operator_new_2, result, value_2, value_3, value_4, value_5, value_6, value_7;
    Vec128 vector_1, vector_2;
    float amount_1, amount_2, amount_3, amount_5;
    double amount_4;
    int value_8, value_10;
    uint32 value_9;
    uint64 buffer_1[3];
    int64 buffer_2[3];
    uint64 buffer_3[3];

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    init_coverage_bitmap(&value_7, arg_3);
    font_glyph_entry = find_font_glyph_entry(AT(uint64, arg_1, 24) + 56LL * arg_2);
    if (font_glyph_entry) {
        amount_5 = AT(float, arg_3, 12);
        vector_1 = AS(Vec128, 0);
        vector_1.m128_f32[0] = (float)value_8;
        vector_2 = vector_1;
        build_shape_outline(buffer_2, (int64 *)arg_1, font_glyph_entry, value_1);
        operator_new_2 = operator_new(72);
        buffer_1[0] = operator_new_2;
        buffer_1[2] = operator_new_2 + 72;
        *(uint64 *)operator_new_2 = buffer_2;
        AT(uint16, operator_new_2, 8) = 0;
        AT(uint128, operator_new_2, 12) = block_16c4f0;
        AT(uint64, operator_new_2, 28) = 0;
        AT(uint128, operator_new_2, 36) = block_16bc10;
        amount_1 = amount_5 / *(float *)&fonts_int_16c5dc;
        AT(uint128, operator_new_2, 52) = 0;
        buffer_1[1] = operator_new_2 + 72;
        amount_2 = amount_1;
        value_2 = 0;
        amount_3 = amount_1;
        mm_storel_ps(&amount_4, mm_sub_ps(mm_moveldup_ps(vector_2), (Vec128)AT(uint64, arg_3, 16)));
        transform_and_collect_edges(buffer_1, &amount_2, value_9, value_10, buffer_3);
        operator_delete();
        if (value_5) {
            value_6 = value_5;
            operator_delete();
        }
        if (value_3) {
            value_4 = value_3;
            operator_delete();
        }
        if (buffer_2[0]) {
            buffer_2[1] = buffer_2[0];
            operator_delete();
        }
    }
    result = downsample_coverage_to_alpha(&value_7, arg_4);
    if (buffer_3[0]) {
        buffer_3[1] = buffer_3[0];
        return operator_delete();
    }
    return result;
}

// Computes a supersampled drawing size and allocates the coverage buffer.
int64 init_coverage_bitmap(int64 arg_1, int64 arg_2) {
    int64 value_1, value_2, result, value_3, value_5;
    uint64 value_4;

    *(uint64 *)arg_1 = arg_2;
    value_1 = AT(int, arg_2, 32);
    AT(uint32, arg_1, 8) = value_1;
    value_2 = AT(uint16, arg_2, 28) + 2 * value_1;
    result = 2 * value_1;
    AT(uint32, arg_1, 12) = value_2;
    value_3 = AT(uint16, arg_2, 30) + (int64)(int)result;
    AT(uint32, arg_1, 16) = value_3;
    value_4 = value_2 * value_3;
    AT(uint128, arg_1, 24) = 0;
    AT(uint64, arg_1, 40) = 0;
    if (value_4) {
        vector_allocate_u32((int64 *)(arg_1 + 24), value_4);
        value_5 = AT(uint64, arg_1, 32);
        memset();
        result = value_5 + 4 * value_4;
        AT(uint64, arg_1, 32) = result;
    }
    return result;
}

// Probably: transforms each shape's edges by its matrix and collects them for drawing.
uint64 *transform_and_collect_edges(int64 arg_1, int64 arg_2, uint32 arg_3, int arg_4, uint64 *pointer_1) {
    uint32 value_1, value_6, value_8, value_9;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_8, vector_9, vector_10;
    Vec128 vector_5, vector_6, vector_7, vector_11, vector_12, inserted, vector_13, vector_14;
    double amount_1, amount_2;
    int epi32, value_7;
    int64 value_2, i, value_3, value_4, value_5, value_10, value_11, value_12, value_13, value_14, value_15;
    int128 wide_1;
    float amount_3, amount_4;
    uint64 value_16, value_17;
    uint64 *result;
    uint64 *pointer_2;
    uint64 *pointer_3;
    uint64 *pointer_4;
    uint64 buffer_1[6];

    wide_1 = 0;
    value_14 = 0;
    result = *(uint64 **)arg_1;
    pointer_3 = *(uint64 **)(arg_1 + 8);
    if (*(uint64 **)arg_1 != pointer_3) {
        value_13 = (int)arg_3;
        inserted = mm_insert_epi32(mm_cvtsi32_si128(arg_3), arg_4, 1);
        do {
            pointer_2 = (uint64 *)*result;
            pointer_4 = result;
            multiply_affine_matrices(&value_16, (int64)result + 12, (uint64 *)arg_2);
            value_1 = 0;
            vector_1 = (Vec128)fonts_block_16bec0;
            vector_2 = (Vec128)fonts_block_16b9d0;
            do {
                vector_3 = vector_2;
                vector_4 = mm_add_ps(mm_add_ps(mm_mul_ps(mm_moveldup_ps((Vec128)LOW32(pointer_2[(value_1 & 1) + 9])), (Vec128)value_16),
                                               mm_mul_ps(mm_moveldup_ps((Vec128)HIGH32(pointer_2[(value_1 >= 2) + 9])), (Vec128)value_17)),
                                     (Vec128)buffer_1[0]);
                vector_1 = mm_min_ps(vector_4, vector_1);
                vector_2 = mm_max_ps(vector_4, vector_3);
                ++value_1;
            } while (value_1 != 4);
            vector_5 = mm_max_epi32(mm_cvttps_epi32(mm_round_ps(vector_1, 9)), (Vec128)block_16b300);
            vector_6 = mm_min_epi32(mm_sub_epi32(mm_cvttps_epi32(mm_round_ps(vector_2, 10)), (Vec128)-1LL), inserted);
            if (mm_movemask_pd((Vec128)mm_cvtepi32_epi64(mm_xor_si128(mm_cmpgt_epi32(vector_5, vector_6), (Vec128)-1LL))) == 3) {
                vector_14 = mm_add_epi32(vector_5, (Vec128)-1LL);
                vector_13 = mm_sub_epi32(vector_6, vector_14);
                vector_7 = mm_cvtepi32_epi64(vector_13);
                value_10 = vector_7.m128i_i64[0];
                LOW32(amount_2) = 0;
                vector_assign_u32_value((int64 *)&wide_1, vector_7.m128i_i64[0] * mm_extract_epi64(vector_7, 1), (int *)&amount_2);
                *(float *)&amount_2 = (float)(*((float *)&value_16 + 1) * 0.0) + *(float *)&value_16;
                *((float *)&amount_2 + 1) = (float)(*(float *)&value_16 * 0.0) + *((float *)&value_16 + 1);
                amount_3 = (float)(*((float *)&value_17 + 1) * 0.0) + *(float *)&value_17;
                amount_4 = (float)(*(float *)&value_17 * 0.0) + *((float *)&value_17 + 1);
                vector_8 = (Vec128)LOW32(buffer_1[0]);
                *(uint64 *)&amount_1 = HIGH32(buffer_1[0]);
                vector_9 = (Vec128)HIGH32(buffer_1[0]);
                vector_9.m128_f32[0] = (float)(*((float *)buffer_1 + 1) * 0.0) + *(float *)buffer_1;
                vector_8.m128_f32[0] = (float)(*(float *)buffer_1 * 0.0) + *((float *)buffer_1 + 1);
                vector_10 = mm_sub_ps(mm_insert_ps(vector_9, vector_8, 16), mm_cvtepi32_ps(vector_14));
                mm_storel_ps((double *)&value_15, vector_10);
                vector_11 = mm_load_si128(&vector_13);
                epi32 = mm_extract_epi32(vector_11, 1);
                vector_13.m128i_i32[0] = mm_cvtsi128_si32(vector_11);
                rasterize_edges_coverage(pointer_2, &amount_2, (uint64)pointer_4 + 36, vector_13.m128i_u32[0], (uint32)epi32,
                                         (int64 *)&wide_1, *(double *)vector_11.m128i_i64, *(double *)vector_8.m128_u64, amount_1,
                                         *(double *)vector_10.m128_u64, 0.0);
                vector_12 = mm_load_si128(&vector_14);
                if (epi32 > 0) {
                    value_11 = wide_1;
                    value_12 = (uint32)mm_extract_epi32(vector_12, 1);
                    vector_14.m128i_i64[0] = (uint32)mm_cvtsi128_si32(vector_12);
                    value_2 = vector_13.m128i_u32[0];
                    for (i = 0; i != epi32; ++i) {
                        if (vector_13.m128i_i32[0] > 0) {
                            value_3 = value_11 + 4 * value_10 * i;
                            value_4 = *pointer_1 + 4 * value_13 * (i + value_12) + 4 * vector_14.m128i_i64[0];
                            value_5 = 0;
                            do {
                                value_6 = *(uint32 *)(value_3 + 4 * value_5);
                                value_7 = 0;
                                value_8 = -8;
                                do {
                                    value_8 += 8;
                                    value_9 = (uint8)(value_6 >> value_8) +
                                              ((16843010 * (uint64)(((uint32) ~*(uint32 *)(value_3 + 4 * value_5) >> 24) *
                                                                        (uint8)(*(uint32 *)(value_4 + 4 * value_5) >> value_8) +
                                                                    127)) >>
                                               32);
                                    if (value_9 >= 0xFF)
                                        value_9 = 255;
                                    value_7 |= value_9 << value_8;
                                } while (value_8 < 0x18);
                                if (!value_6)
                                    value_7 = *(uint32 *)(value_4 + 4 * value_5);
                                *(uint32 *)(value_4 + 4 * value_5++) = value_7;
                            } while (value_5 != value_2);
                        }
                    }
                }
            }
            result = pointer_4 + 9;
        } while (pointer_4 + 9 != pointer_3);
        if ((uint64)wide_1) {
            *((uint64 *)&wide_1 + 1) = wide_1;
            return (uint64 *)operator_delete();
        }
    }
    return result;
}

// Averages the supersampled coverage buffer into the final picture rows.
int64 downsample_coverage_to_alpha(int64 *pointer_1, int64 arg_1) {
    int value_1, value_3, value_4, value_5, value_6, value_10, value_11, value_16;
    int64 result, value_7, value_8, j, value_13, value_14, value_15, value_17;
    int value_2, i, value_9;
    uint32 value_12, value_18;
    uint32 buffer_1[18];
    int64 *pointer_2;

    value_14 = arg_1;
    pointer_2 = pointer_1;
    value_1 = *(uint32 *)(*pointer_1 + 32);
    value_15 = *pointer_1;
    result = value_1 + (uint32)AT(uint16, value_15, 30);
    value_17 = result;
    value_18 = -value_1;
    if ((int)result > -value_1) {
        value_2 = AT(uint16, value_15, 28) + value_1;
        value_16 = value_2 - 1;
        value_3 = value_17 - 1;
        value_4 = value_18;
        do {
            result = value_18;
            for (i = value_18; i < value_2; value_14 = value_13 + 16) {
                value_5 = AT(uint32, value_15, 36);
                value_6 = *((uint32 *)pointer_2 + 2);
                value_7 = *((int *)pointer_2 + 3);
                value_8 = pointer_2[3];
                for (j = 0; j != 16; ++j) {
                    value_9 = i + (j & 3);
                    if (value_9 >= value_2)
                        value_9 = value_16;
                    value_10 = value_4 + ((uint32)j >> 2);
                    if (value_10 >= (int)value_17)
                        value_10 = value_3;
                    value_11 = *(uint32 *)(value_8 + 4 * value_7 * (value_6 + value_10) + 4LL * (value_6 + value_9));
                    if (value_5) {
                        value_12 = BYTE1(value_11);
                        if (BYTE2(value_11) > (uint32)BYTE1(value_11))
                            value_12 = BYTE2(value_11);
                        if (value_12 <= (uint8)value_11)
                            value_12 = (uint8)value_11;
                        value_11 = (value_12 << 24) | value_11 & 0xFFFFFF;
                    }
                    buffer_1[j] = value_11;
                }
                value_13 = value_14;
                result = encode_bc_texture_block(buffer_1, value_14);
                i += 4;
            }
            value_4 += 4;
        } while (value_4 < (int)value_17);
    }
    return result;
}

// Probably: lays out glyphs of a movie font and renders them into a picture of a given size. Careful: this C
// does not know where the original gets rdx from; the ELF uses the exact code.
int64 render_text_line_picture(int64 arg_1, uint64 *pointer_1, int arg_2, void (*arg_3)(void), vec_f4 vector_1_in, vec_f4 si128_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 si128 = {.f4 = si128_in};
    int64 value_1, value_2, value_4, value_5, value_6, u32_array, value_8, value_10, value_11, value_12, value_17, value_18, value_19,
        glyph_run_array;
    int64 value_21, value_22, value_23, value_24, value_26, length_error_glyphs, value_28, value_30, value_31, u32_array_2, value_32,
        value_33, value_35, value_40;
    int64 value_41, value_42, glyph_run_array_2, value_44, value_45, value_46, value_48, value_49, value_50, value_51, value_53, value_55,
        value_56, value_60;
    int64 length_error_glyphs_2, value_68, value_69, value_70, value_72, value_73;
    uint64 value_3, value_7, value_13, value_14, value_15, value_16, value_20, value_25, value_27, value_29, value_36, value_37, value_39,
        value_43;
    uint64 value_47, value_52;
    int value_9, value_34, value_54, value_57, value_58, value_59, value_61, value_62, value_63, value_64, value_65, value_67;
    uint16 value_38;
    Vec128 vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_12;
    bool value_66;
    int128 wide_1;
    uint64 *pointer_2;
    uint32 *pointer_3;
    uint32 *pointer_4;
    uint32 *pointer_5;
    int64 *pointer_6;
    int64 *pointer_7;
    uint32 *pointer_8;
    uint32 *pointer_9;
    uint32 *pointer_10;
    uint32 *pointer_11;
    uint64 *pointer_12;
    uint64 *pointer_13;
    uint32 *pointer_14;
    uint32 *pointer_15;
    uint32 *pointer_16;
    uint32 *pointer_17;
    uint32 *pointer_18;
    uint32 *buffer_1[2];
    uint64 *pointer_19;
    uint64 *pointer_20;
    void (*value_71)(void);
    int64 *pointer_21;
    int64 *pointer_22;

    // Never set in the original either: leftovers of the registers.
    value_13 = 0;
    value_36 = 0;
    value_71 = arg_3;
    pointer_2 = pointer_1;
    value_1 = arg_1;
    *(uint64 *)arg_1 = pointer_1;
    AT(uint32, arg_1, 8) = arg_2;
    AT(uint32, arg_1, 20) = mm_cvtsi128_si32(vector_1);
    AT(uint32, arg_1, 24) = mm_cvtsi128_si32(si128);
    if (pointer_1[4] == pointer_1[3]) {
    LABEL_39:
        pointer_8 = *(uint32 **)(value_1 + 64);
        value_26 = (AT(uint64, value_1, 40) - AT(uint64, value_1, 32)) >> 3;
        value_27 = AT(uint64, value_1, 72);
        if ((uint64)pointer_8 >= value_27) {
            length_error_glyphs = value_1 + 56;
            pointer_10 = *(uint32 **)(value_1 + 56);
            value_28 = pointer_8 - pointer_10;
            value_29 = 0x3FFFFFFFFFFFFFFFLL;
            if ((uint64)(value_28 + 1) > 0x3FFFFFFFFFFFFFFFLL)
                goto LABEL_120;
            value_30 = value_27 - (uint64)pointer_10;
            value_31 = value_30 >> 1;
            if (value_30 >> 1 <= (uint64)(value_28 + 1))
                value_31 = value_28 + 1;
            if ((uint64)value_30 < 0x7FFFFFFFFFFFFFFCLL)
                value_29 = value_31;
            if (value_29) {
                u32_array_2 = allocate_u32_array(value_1 + 72, value_29);
                pointer_10 = *(uint32 **)(value_1 + 56);
                pointer_8 = *(uint32 **)(value_1 + 64);
            } else {
                u32_array_2 = 0;
                value_32 = 0;
            }
            pointer_11 = (uint32 *)(u32_array_2 + 4 * value_28);
            value_33 = u32_array_2 + 4 * value_32;
            *pointer_11 = value_26;
            pointer_9 = pointer_11 + 1;
            while (pointer_8 != pointer_10) {
                value_34 = *--pointer_8;
                *--pointer_11 = value_34;
            }
            AT(uint64, value_1, 56) = pointer_11;
            AT(uint64, value_1, 64) = pointer_9;
            AT(uint64, value_1, 72) = value_33;
            if (pointer_10)
                operator_delete();
        } else {
            *pointer_8 = value_26;
            pointer_9 = pointer_8 + 1;
        }
        pointer_22 = (int64 *)(value_1 + 32);
        AT(uint64, value_1, 64) = pointer_9;
        value_35 = pointer_2[18];
        value_73 = pointer_2[19];
        if (value_35 != value_73) {
            pointer_21 = (int64 *)(value_1 + 48);
            do {
                if (AT(int, value_1, 8) >= 0 || AT(float, value_1, 24) > *(float *)&int_16c598)
                    break;
                scale_font_metrics(value_35, AT(float, value_1, 20), *(double *)si128.m128i_i64);
                value_37 = HIGH32(value_36);
                value_38 = 0;
                if (HIGH_INT32(value_36) < 1025 && (int)value_36 < 1025)
                    value_38 = value_36;
                else
                    LOW16(value_37) = 0;
                pointer_12 = *(uint64 **)(value_1 + 40);
                value_39 = AT(uint64, value_1, 48);
                if ((uint64)pointer_12 >= value_39) {
                    value_41 = ((int64)pointer_12 - *pointer_22) >> 3;
                    if ((uint64)(value_41 + 1) > 0x1FFFFFFFFFFFFFFFLL)
                        goto LABEL_119;
                    value_42 = value_39 - *pointer_22;
                    value_43 = value_42 >> 2;
                    if (value_42 >> 2 <= (uint64)(value_41 + 1))
                        value_43 = value_41 + 1;
                    if ((uint64)value_42 >= 0x7FFFFFFFFFFFFFF8LL)
                        value_43 = 0x1FFFFFFFFFFFFFFFLL;
                    if (value_43) {
                        glyph_run_array_2 = allocate_glyph_run_array(pointer_21, value_43);
                    } else {
                        glyph_run_array_2 = 0;
                        value_44 = 0;
                    }
                    pointer_13 = (uint64 *)(glyph_run_array_2 + 8 * value_41);
                    *pointer_13 = ((uint64)(uint16)value_37 << 48) | ((uint64)value_38 << 32);
                    value_45 = AT(uint64, value_1, 32);
                    value_46 = AT(uint64, value_1, 40);
                    if (value_46 != value_45) {
                        do {
                            value_47 = *(uint64 *)(value_46 - 8);
                            value_46 -= 8;
                            *--pointer_13 = value_47;
                        } while (value_46 != value_45);
                        value_46 = *pointer_22;
                    }
                    value_40 = glyph_run_array_2 + 8 * value_41 + 8;
                    AT(uint64, value_1, 32) = pointer_13;
                    AT(uint64, value_1, 40) = value_40;
                    AT(uint64, value_1, 48) = glyph_run_array_2 + 8 * value_44;
                    if (value_46)
                        operator_delete();
                } else {
                    *pointer_12 = ((uint64)(uint16)value_37 << 48) | ((uint64)value_38 << 32);
                    value_40 = (int64)(pointer_12 + 1);
                }
                AT(uint64, value_1, 40) = value_40;
                value_35 += 64;
            } while (value_35 != value_73);
        }
        if (value_71)
            value_71();
        vector_2.m128i_i64[0] = 0;
        value_48 = AT(uint64, value_1, 40) - AT(uint64, value_1, 32);
        wide_1 = 0;
        value_70 = 0;
        if (value_48) {
            vector_allocate_u32((int64 *)&wide_1, value_48 >> 3);
            value_49 = *((uint64 *)&wide_1 + 1);
            memset();
            pointer_14 = (uint32 *)(value_49 + (value_48 >> 1));
            pointer_15 = (uint32 *)wide_1;
            value_50 = (int64)((int64)pointer_14 - wide_1) >> 2;
            *((uint64 *)&wide_1 + 1) = pointer_14;
            if (pointer_14 != (uint32 *)wide_1) {
                value_51 = (value_50 == 0) + value_50;
                value_52 = (value_51 + 3) & 0xFFFFFFFFFFFFFFFCLL;
                vector_3 = mm_shuffle_epi32((Vec128)(uint64)(value_51 - 1), 68);
                si128 = mm_load_si128((const Vec128 *)&block_16bd40);
                vector_4 = mm_load_si128((const Vec128 *)&block_16b670);
                value_53 = 0;
                vector_5 = mm_load_si128((const Vec128 *)&block_16c1e0);
                vector_2 = mm_xor_si128(vector_3, vector_5);
                vector_6 = mm_load_si128((const Vec128 *)&block_16c190);
                do {
                    vector_7 = mm_xor_si128(vector_4, vector_5);
                    vector_8 = mm_cmpgt_epi32(vector_7, vector_2);
                    vector_9 = mm_or_si128(mm_shuffle_epi32(vector_8, 245),
                                           mm_and_si128(mm_shuffle_epi32(mm_cmpeq_epi32(vector_7, vector_2), 245), vector_8));
                    if ((~mm_cvtsi128_si32(vector_9) & 1) != 0)
                        pointer_15[value_53] = value_53;
                    if ((mm_extract_epi8(mm_xor_si128(vector_9, (Vec128)-1LL), 8) & 1) != 0)
                        pointer_15[value_53 + 1] = value_53 + 1;
                    vector_10 = mm_xor_si128(si128, vector_5);
                    vector_11 = mm_cmpgt_epi32(vector_10, vector_2);
                    vector_12 =
                        mm_xor_si128(mm_or_si128(mm_shuffle_epi32(vector_11, 245),
                                                 mm_and_si128(mm_shuffle_epi32(mm_cmpeq_epi32(vector_10, vector_2), 245), vector_11)),
                                     (Vec128)-1LL);
                    if ((mm_extract_epi8(vector_12, 0) & 1) != 0)
                        pointer_15[value_53 + 2] = value_53 + 2;
                    if ((mm_extract_epi8(vector_12, 8) & 1) != 0)
                        pointer_15[value_53 + 3] = value_53 + 3;
                    value_53 += 4;
                    vector_4 = mm_add_epi64(vector_4, vector_6);
                    si128 = mm_add_epi64(si128, vector_6);
                } while (value_52 != value_53);
            }
            value_72 = value_1;
            if (value_50 > 128) {
                get_temporary_index_buffer(buffer_1, value_50);
                pointer_16 = buffer_1[0];
                stable_sort_glyphs_by_code(pointer_15, pointer_14, &value_72, value_50, buffer_1[0], (int64)buffer_1[1]);
                if (pointer_16)
                    operator_delete();
            LABEL_96:
                AT(uint32, value_1, 12) = 2048;
                value_54 = 2048;
                while (1) {
                    pointer_17 = (uint32 *)*((uint64 *)&wide_1 + 1);
                    value_55 = wide_1;
                    if ((uint64)wide_1 == *((uint64 *)&wide_1 + 1))
                        break;
                    value_56 = *pointer_22;
                    value_57 = 0;
                    value_58 = 0;
                    pointer_18 = (uint32 *)wide_1;
                    value_59 = 0;
                    while (1) {
                        value_60 = *pointer_18;
                        value_61 = *(uint16 *)(value_56 + 8 * value_60 + 4);
                        if (value_61 + value_58 + 2 > value_54) {
                            value_62 = 0;
                            value_58 = 0;
                        } else {
                            value_62 = value_59;
                            value_59 = 0;
                        }
                        value_57 += value_59;
                        value_63 = value_61 + 2;
                        if (value_63 > value_54)
                            break;
                        value_64 = *(uint16 *)(value_56 + 8 * value_60 + 6);
                        if (value_57 + value_64 > 8190)
                            break;
                        *(uint16 *)(value_56 + 8 * value_60) = value_58 + 1;
                        value_65 = value_58 + value_63;
                        value_59 = value_64 + 2;
                        if (value_62 > value_59)
                            value_59 = value_62;
                        *(uint16 *)(value_56 + 8 * value_60 + 2) = value_57 + 1;
                        ++pointer_18;
                        value_58 = value_65;
                        if (pointer_18 == pointer_17) {
                            value_67 = value_59 + value_57;
                            goto LABEL_112;
                        }
                    }
                    AT(uint32, value_1, 16) = value_62 + value_57;
                    if (value_71) {
                        ((void (*)(double, double))value_71)(*(double *)vector_2.m128i_i64, *(double *)si128.m128i_i64);
                        value_54 = AT(uint32, value_1, 12);
                    }
                    AT(uint32, value_1, 12) = 2 * value_54;
                    value_66 = value_54 < 4097;
                    value_54 *= 2;
                    if (!value_66) {
                        value_55 = wide_1;
                        LOW32(value_1) = 0;
                        goto LABEL_113;
                    }
                }
                value_67 = 0;
            LABEL_112:
                AT(uint32, value_1, 16) = value_67;
                LOW8(value_1) = 1;
            LABEL_113:
                if (value_55) {
                    *((uint64 *)&wide_1 + 1) = value_55;
                    operator_delete();
                }
                return (uint32)value_1;
            }
        } else {
            value_72 = value_1;
            pointer_15 = 0;
            pointer_14 = 0;
            value_50 = 0;
        }
        stable_sort_glyphs_by_code(pointer_15, pointer_14, &value_72, value_50, 0, 0);
        goto LABEL_96;
    }
    pointer_20 = (uint64 *)(arg_1 + 56);
    pointer_21 = (int64 *)(arg_1 + 32);
    value_69 = arg_1 + 72;
    value_68 = arg_1 + 48;
    value_73 = 0;
    pointer_19 = pointer_1;
    while (1) {
        pointer_3 = *(uint32 **)(value_1 + 64);
        value_2 = (AT(uint64, value_1, 40) - AT(uint64, value_1, 32)) >> 3;
        value_3 = AT(uint64, value_1, 72);
        if ((uint64)pointer_3 >= value_3)
            break;
        *pointer_3 = value_2;
        value_4 = (int64)(pointer_3 + 1);
    LABEL_18:
        AT(uint64, value_1, 64) = value_4;
        value_10 = pointer_2[3];
        value_11 = *(uint64 *)(value_10 + 56 * value_73 + 32);
        pointer_22 = *(int64 **)(value_10 + 56 * value_73 + 40);
        if ((int64 *)value_11 != pointer_22) {
            while (1) {
                value_12 = AT(uint32, value_1, 8);
                if ((int)value_12 >= 0 && value_73 != value_12) {
                LABEL_37:
                    pointer_2 = pointer_19;
                    value_10 = pointer_19[3];
                    break;
                }
                si128.m128i_i64[0] = mm_cvtsi32_si128(AT(uint32, value_1, 24)).m128i_u64[0];
                compute_pixel_bounds_if_visible(value_11);
                value_14 = value_13;
                value_15 = HIGH32(value_13);
                pointer_6 = *(int64 **)(value_1 + 40);
                value_16 = AT(uint64, value_1, 48);
                if ((uint64)pointer_6 >= value_16) {
                    value_18 = ((int64)pointer_6 - *pointer_21) >> 3;
                    if ((uint64)(value_18 + 1) > 0x1FFFFFFFFFFFFFFFLL) {
                        throw_vector_length_error_glyphs();
                        goto LABEL_118;
                    }
                    value_19 = value_16 - *pointer_21;
                    value_20 = value_19 >> 2;
                    if (value_19 >> 2 <= (uint64)(value_18 + 1))
                        value_20 = value_18 + 1;
                    if ((uint64)value_19 >= 0x7FFFFFFFFFFFFFF8LL)
                        value_20 = 0x1FFFFFFFFFFFFFFFLL;
                    if (value_20) {
                        glyph_run_array = allocate_glyph_run_array(value_68, value_20);
                    } else {
                        glyph_run_array = 0;
                        value_21 = 0;
                    }
                    pointer_7 = (int64 *)(glyph_run_array + 8 * value_18);
                    *pointer_7 = (value_15 << 48) | (value_14 << 32) & 0xFFFF00000000LL;
                    value_22 = AT(uint64, value_1, 32);
                    value_23 = AT(uint64, value_1, 40);
                    if (value_23 != value_22) {
                        do {
                            value_24 = *(uint64 *)(value_23 - 8);
                            value_23 -= 8;
                            *--pointer_7 = value_24;
                        } while (value_23 != value_22);
                        value_23 = *pointer_21;
                    }
                    value_17 = glyph_run_array + 8 * value_18 + 8;
                    AT(uint64, value_1, 32) = pointer_7;
                    AT(uint64, value_1, 40) = value_17;
                    AT(uint64, value_1, 48) = glyph_run_array + 8 * value_21;
                    if (value_23)
                        operator_delete();
                } else {
                    *pointer_6 = (value_15 << 48) | (value_13 << 32) & 0xFFFF00000000LL;
                    value_17 = (int64)(pointer_6 + 1);
                }
                AT(uint64, value_1, 40) = value_17;
                value_11 += 28;
                if ((int64 *)value_11 == pointer_22)
                    goto LABEL_37;
            }
        }
        value_25 = 0x6DB6DB6DB6DB6DB7LL * ((pointer_2[4] - value_10) >> 3);
        if (++value_73 >= value_25)
            goto LABEL_39;
    }
    pointer_4 = (uint32 *)*pointer_20;
    value_5 = ((int64)pointer_3 - *pointer_20) >> 2;
    if ((uint64)(value_5 + 1) <= 0x3FFFFFFFFFFFFFFFLL) {
        value_6 = value_3 - (uint64)pointer_4;
        value_7 = value_6 >> 1;
        if (value_6 >> 1 <= (uint64)(value_5 + 1))
            value_7 = value_5 + 1;
        if ((uint64)value_6 >= 0x7FFFFFFFFFFFFFFCLL)
            value_7 = 0x3FFFFFFFFFFFFFFFLL;
        if (value_7) {
            u32_array = allocate_u32_array(value_69, value_7);
            pointer_4 = *(uint32 **)(value_1 + 56);
            pointer_3 = *(uint32 **)(value_1 + 64);
        } else {
            u32_array = 0;
            value_8 = 0;
        }
        pointer_5 = (uint32 *)(u32_array + 4 * value_5);
        *pointer_5 = value_2;
        while (pointer_3 != pointer_4) {
            value_9 = *--pointer_3;
            *--pointer_5 = value_9;
        }
        value_4 = u32_array + 4 * value_5 + 4;
        AT(uint64, value_1, 56) = pointer_5;
        AT(uint64, value_1, 64) = value_4;
        AT(uint64, value_1, 72) = u32_array + 4 * value_8;
        if (pointer_4)
            operator_delete();
        goto LABEL_18;
    }
LABEL_118:
    throw_vector_length_error_u32();
LABEL_119:
    length_error_glyphs = throw_vector_length_error_glyphs();
LABEL_120:
    length_error_glyphs_2 = length_error_glyphs;
    throw_vector_length_error_u32();
    return compute_pixel_bounds_if_visible(length_error_glyphs_2);
}

// Returns zero for empty bounds, otherwise computes the pixel bounds.
int64 compute_pixel_bounds_if_visible(int64 arg_1) {
    if (AT(float, arg_1, 12) >= AT(float, arg_1, 20))
        return 0;
    else
        return ((uint64 (*)())round_scaled_bounds)();
}

// Scales two bounds values and rounds them outward into a packed pair.
uint64 round_scaled_bounds(int64 arg_1, float amount_1, vec_f4 vector_1_in, double amount_2, vec_f4 vector_2_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2 = {.f4 = vector_2_in};
    float amount_3;
    int value_1;
    Vec128 vector_3;

    amount_3 = amount_1 / *(float *)&fonts_int_16c5dc;
    value_1 = (int)mm_round_ss(vector_1, vector_1, 10).m128_f32[0];
    vector_2.m128_f32[0] = vector_2.m128_f32[0] * amount_3;
    vector_3 = (Vec128)AT(uint32, arg_1, 16);
    vector_3.m128_f32[0] = vector_3.m128_f32[0] * amount_3;
    return ((uint64)(uint32)((int)mm_round_ss(vector_3, vector_3, 9).m128_f32[0] - value_1) << 32) |
           (uint32)((int)mm_round_ss((Vec128)0LL, vector_2, 9).m128_f32[0] - value_1);
}

// Scales two font metrics to the wanted size and rounds them.
uint64 scale_font_metrics(int64 arg_1, float amount_1, double amount_2) {
    float amount_3;
    Vec128 vector_1, vector_2;
    int64 value_1;

    amount_3 = (float)(amount_1 * *(float *)&int_16c7ac) / *(float *)&fonts_int_16c784;
    vector_1 = (Vec128)AT(uint32, arg_1, 48);
    vector_1.m128_f32[0] = vector_1.m128_f32[0] * amount_3;
    value_1 = (uint32)(int)mm_round_ss(vector_1, vector_1, 9).m128_f32[0];
    vector_2 = (Vec128)AT(uint32, arg_1, 52);
    vector_2.m128_f32[0] = vector_2.m128_f32[0] * amount_3;
    return ((uint64)(uint32)(int)mm_round_ss(vector_2, vector_2, 9).m128_f32[0] << 32) | value_1;
}

// Returns glyph metrics unless the index is negative.
int64 get_glyph_metrics_checked(int64 arg_1, int arg_2) {
    uint32 value_1;
    int64 value_2, result;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    if (arg_2 < 0)
        return 0;
    LOW8(result) = get_glyph_metrics(arg_1, arg_2, value_1, value_2);
    return result;
}

// Finds a glyph of a font and writes its box and advance.
char get_glyph_metrics(int64 arg_1, uint32 arg_2, uint32 arg_3, int64 arg_4) {
    int value_1, value_6, value_7;
    int64 value_2, value_3, font_glyph_entry, font_glyph_entry_2, value_4, value_5, pixel_bounds;
    float amount_1, amount_2;

    value_1 = AT(uint32, arg_1, 8);
    if (value_1 >= 0 && value_1 != arg_2)
        return 0;
    value_2 = *(uint64 *)(*(uint64 *)arg_1 + 24LL);
    value_3 = 56LL * arg_2;
    font_glyph_entry = find_font_glyph_entry(value_3 + value_2);
    if (!font_glyph_entry)
        return 0;
    font_glyph_entry_2 = font_glyph_entry;
    value_4 = *(uint32 *)(AT(uint64, arg_1, 56) + 4LL * arg_2);
    value_5 = AT(uint64, arg_1, 32) + 0x6DB6DB6DB6DB6DB8LL * ((font_glyph_entry - *(uint64 *)(value_2 + value_3 + 32)) >> 2);
    amount_2 = AT(float, arg_1, 20);
    pixel_bounds = compute_pixel_bounds_if_visible(font_glyph_entry);
    value_6 = AS_UINT32((float)(int)pixel_bounds) ^ block_16c1e0;
    amount_1 = (float)(amount_2 * AT(float, font_glyph_entry_2, 8)) / *(float *)&fonts_int_16c5dc;
    value_7 = AS_UINT32((float)HIGH_INT32(pixel_bounds)) ^ block_16c1e0;
    *(Vec128 *)arg_4 = mm_cvtepu16_epi32(*(__m64 *)(value_5 + 8 * value_4));
    AT(uint32, arg_4, 16) = value_6;
    AT(uint32, arg_4, 20) = value_7;
    AT(float, arg_4, 24) = amount_1;
    return 1;
}

// Looks up a character in a font's table and writes that glyph's box.
char find_character_glyph(uint64 *pointer_1, int64 arg_1, int64 arg_2) {
    uint64 value_1, value_2;
    int64 strlen_2, value_4, value_7;
    uint32 value_3;
    int value_5, value_6;
    uint8 *pointer_2;

    if (!arg_1)
        return 0;
    value_1 = *(uint32 *)(pointer_1[8] - 4LL);
    value_7 = pointer_1[4];
    value_2 = (pointer_1[5] - value_7) >> 3;
    if (value_2 <= value_1)
        return 0;
    pointer_2 = *(uint8 **)(*pointer_1 + 144LL);
    strlen_2 = strlen();
    while (1) {
        value_3 = *pointer_2;
        value_4 = (value_3 & 1) != 0 ? *((uint64 *)pointer_2 + 1) : value_3 >> 1;
        if (strlen_2 == value_4) {
            if (strlen_2 == -1) {
                throw_string_out_of_range();
                __debugbreak();
            }
            if (!(uint32)strncasecmp()) {
                value_5 = *(uint16 *)(value_7 + 8 * value_1 + 4);
                if (*(uint16 *)(value_7 + 8 * value_1 + 4))
                    break;
            }
        }
        ++value_1;
        pointer_2 += 64;
        if (value_1 >= value_2)
            return 0;
    }
    value_6 = *(uint16 *)(value_7 + 8 * value_1 + 6);
    *(uint64 *)arg_2 = mm_cvtepu16_epi32(mm_cvtsi32_si128(*(uint32 *)(value_7 + 8 * value_1))).m128i_u64[0];
    AT(uint32, arg_2, 8) = value_5;
    AT(uint32, arg_2, 12) = value_6;
    AT(uint64, arg_2, 16) = 0;
    AT(uint32, arg_2, 24) = 0;
    return 1;
}

// Draws a run of glyph shapes into a coverage buffer and downsamples it.
int64 render_text_to_bitmap(float *pointer_1, int64 arg_1, int64 arg_2) {
    int64 value_1, value_2, value_3, value_5, value_6, value_7, value_8, value_9, value_14, operator_new_2, result, value_16, value_17,
        value_18;
    int64 value_19, value_20, value_24;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_12,
        vector_13;
    float amount_1, amount_2, amount_3, amount_4, amount_5, amount_6, amount_7, amount_8, amount_9;
    uint64 value_4, value_10, value_13, scale_font_metrics_2, value_15, value_25, value_26;
    int value_11, value_12, value_21, value_23;
    uint32 value_22;
    int64 *pointer_2;
    int64 buffer_1[3];
    uint64 buffer_2[3];
    uint64 buffer_3[3];
    int64 *pointer_3;

    value_24 = arg_2;
    init_coverage_bitmap(&value_20, arg_1);
    value_1 = *((uint64 *)pointer_1 + 4);
    value_2 = *((uint64 *)pointer_1 + 5);
    if (value_2 != value_1) {
        vector_3 = (Vec128)AT(uint64, arg_1, 16);
        vector_1 = mm_div_ps(mm_cvtepi32_ps(mm_cvtepu16_epi32(mm_cvtsi32_si128(AT(uint32, arg_1, 28)))), vector_3);
        vector_2 = mm_movehdup_ps(vector_1);
        vector_8 = vector_1;
        amount_1 = (float)value_21 / vector_1.m128_f32[0];
        vector_1.m128_i32[0] = AT(uint32, arg_1, 8);
        amount_2 = AT(float, arg_1, 12);
        vector_10 = vector_2;
        amount_3 = (float)value_21 / vector_2.m128_f32[0];
        vector_4 = mm_movehdup_ps(vector_3);
        vector_3.m128_f32[0] = vector_3.m128_f32[0] + vector_1.m128_f32[0];
        amount_4 = vector_1.m128_f32[0] - amount_1;
        vector_3.m128_f32[0] = vector_3.m128_f32[0] + amount_1;
        amount_8 = amount_2 - amount_3;
        vector_4.m128_f32[0] = (float)(vector_4.m128_f32[0] + amount_2) + amount_3;
        value_3 = 0;
        value_4 = 0;
        vector_9 = vector_3;
        amount_9 = amount_4;
        vector_11 = vector_4;
        do {
            value_5 = *((uint64 *)pointer_1 + 7);
            value_6 = *((uint64 *)pointer_1 + 8) - value_5;
            value_7 = value_6 >> 2;
            if (value_6 >> 2 <= (uint64)(value_3 + 1))
                value_7 = value_3 + 1;
            value_8 = 1 - value_7;
            value_9 = value_7 - 1;
            --value_3;
            while (value_8 + value_3 != -1) {
                value_10 = *(uint32 *)(value_5 + 4 * value_3++ + 8);
                if (value_4 < value_10)
                    goto LABEL_10;
            }
            value_3 = value_9;
        LABEL_10:
            if (*(uint16 *)(value_1 + 8 * value_4 + 4)) {
                value_11 = *(uint16 *)(value_1 + 8 * value_4);
                if ((float)value_11 < vector_3.m128_f32[0]) {
                    value_12 = *(uint16 *)(value_1 + 8 * value_4 + 2);
                    if ((float)value_12 < vector_4.m128_f32[0] && amount_4 < (float)(value_11 + *(uint16 *)(value_1 + 8 * value_4 + 4)) &&
                        amount_8 < (float)(value_12 + *(uint16 *)(value_1 + 8 * value_4 + 6))) {
                        value_25 = *(uint32 *)(*((uint64 *)pointer_1 + 8) - 4LL);
                        if (value_4 >= value_25) {
                            value_15 = value_4 - *(uint32 *)(value_5 + value_6 - 4);
                            amount_5 = pointer_1[5];
                            vector_6 = (Vec128)LOW32(amount_5);
                            vector_6.m128_f32[0] = (float)(amount_5 * *(float *)&int_16c7ac) / *(float *)&fonts_int_16c784;
                            vector_12 = vector_6;
                            pointer_2 = *(int64 **)pointer_1;
                            value_26 = value_15;
                            pointer_3 = pointer_2;
                            scale_font_metrics_2 =
                                scale_font_metrics(pointer_2[18] + (value_15 << 6), amount_5, *(double *)vector_6.m128_u64);
                        } else {
                            value_13 = value_4 - *(uint32 *)(value_5 + 4 * value_3);
                            vector_5 = (Vec128) * ((uint32 *)pointer_1 + 5);
                            vector_5.m128_f32[0] = vector_5.m128_f32[0] / *(float *)&fonts_int_16c5dc;
                            vector_12 = vector_5;
                            pointer_3 = *(int64 **)pointer_1;
                            value_14 = pointer_3[3];
                            value_26 = value_13;
                            scale_font_metrics_2 =
                                compute_pixel_bounds_if_visible(*(uint64 *)(value_14 + 56 * value_3 + 32) + 28 * value_13);
                        }
                        amount_6 = vector_8.m128_f32[0] * vector_12.m128_f32[0];
                        vector_7 = AS(Vec128, 0);
                        vector_7.m128_f32[0] = (float)(value_11 - (int)scale_font_metrics_2) - amount_9;
                        vector_13 = mm_movelh_ps((Vec128)0LL,
                                                 mm_mul_ps(mm_shuffle_ps(vector_8, vector_8, 225), mm_insert_ps(vector_12, vector_7, 28)));
                        amount_7 = (float)((float)(value_12 - HIGH32(scale_font_metrics_2)) - amount_8) * vector_10.m128_f32[0];
                        if (value_4 >= value_25) {
                            transform_and_collect_edges(pointer_3[18] + (value_26 << 6) + 24, &amount_6, value_22, value_23, buffer_3);
                        } else {
                            build_shape_outline(buffer_1, pointer_3, *(uint64 *)(pointer_3[3] + 56 * value_3 + 32) + 28 * value_26,
                                                56 * value_3);
                            operator_new_2 = operator_new(72);
                            buffer_2[0] = operator_new_2;
                            buffer_2[2] = operator_new_2 + 72;
                            *(uint64 *)operator_new_2 = buffer_1;
                            AT(uint16, operator_new_2, 8) = 0;
                            AT(uint128, operator_new_2, 12) = block_16c4f0;
                            AT(uint64, operator_new_2, 28) = 0;
                            AT(uint128, operator_new_2, 36) = block_16bc10;
                            AT(uint128, operator_new_2, 52) = 0;
                            buffer_2[1] = operator_new_2 + 72;
                            transform_and_collect_edges(buffer_2, &amount_6, value_22, value_23, buffer_3);
                            operator_delete();
                            if (value_18) {
                                value_19 = value_18;
                                operator_delete();
                            }
                            if (value_16) {
                                value_17 = value_16;
                                operator_delete();
                            }
                            if (buffer_1[0]) {
                                buffer_1[1] = buffer_1[0];
                                operator_delete();
                            }
                        }
                        value_1 = *((uint64 *)pointer_1 + 4);
                        value_2 = *((uint64 *)pointer_1 + 5);
                        vector_3.m128_i32[0] = vector_9.m128_i32[0];
                        amount_4 = amount_9;
                        vector_4.m128_i32[0] = vector_11.m128_i32[0];
                    }
                }
            }
            ++value_4;
        } while (value_4 < (value_2 - value_1) >> 3);
    }
    result = downsample_coverage_to_alpha(&value_20, value_24);
    if (buffer_3[0]) {
        buffer_3[1] = buffer_3[0];
        return operator_delete();
    }
    return result;
}

// Reads movie tag headers one by one and passes each tag to the handler.
char walk_font_tags(int64 arg_1, uint64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5) {
    int64 value_1;
    uint64 value_2;
    uint32 value_3;
    char movie_tag, result;
    uint64 buffer_1[7];

    buffer_1[0] = arg_4;
    buffer_1[1] = arg_5;
    while (1) {
        value_1 = arg_3 + 2;
        if (arg_3 + 2 > arg_2)
            break;
        value_2 = AT(uint8, arg_1, arg_3) & 0x3F;
        if (value_2 == 63) {
            value_1 = arg_3 + 6;
            if (arg_3 + 6 > arg_2)
                return 0;
            value_2 = *(uint32 *)(arg_1 + arg_3 + 2);
        }
        if (value_2 > arg_2 - value_1)
            break;
        value_3 = AT(uint16, arg_1, arg_3);
        movie_tag = parse_movie_tag(buffer_1, value_3 >> 6, (uint16 *)(arg_1 + value_1), value_2);
        result = 1;
        if (movie_tag) {
            arg_3 = value_1 + value_2;
            if (value_3 > 0x3F)
                continue;
        }
        return result;
    }
    return 0;
}

// Parses one movie tag such as a shape, font or sprite into the collected tables.
char parse_movie_tag(int64 arg_1, int arg_2, uint16 *pointer_1, uint64 arg_3) {
    int value_1, value_2, value_3, value_5, value_6, value_7, value_18, value_20;
    uint64 value_4, value_17;
    char swf_font, value_19, value_24;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_9, vector_10, vector_11, vector_12, vector_13;
    int64 value_8, value_9, value_10, value_11, value_12, value_13, value_14, value_15, value_21, value_22, value_23;
    Vec128 vector_8;
    int128 wide_1, wide_3;
    uint16 swf_u16;
    uint32 swf_u16_2, value_16;
    int16 swf_u16_3;
    uint128 wide_2, wide_4;
    uint64 *pointer_2;
    uint16 *pointer_3;
    uint16 *buffer_1[2];
    uint8 buffer_2[72];
    uint16 *pointer_4;
    uint16 buffer_3[21];

    if (arg_2 == 2) {
        value_1 = 1;
        goto LABEL_6;
    }
    if (arg_2 == 32 || arg_2 == 22) {
        value_1 = (arg_2 == 22) ^ 3;
    LABEL_6:
        wide_4 = JOIN128(arg_3, pointer_1);
        value_23 = 0;
        value_24 = 1;
        buffer_3[0] = read_swf_u16(&wide_4);
        value_2 = 0;
        value_3 = 5;
        value_4 = value_23;
        while (1) {
            value_5 = value_2;
            if (value_4 >> 3 >= *((uint64 *)&wide_4 + 1))
                break;
            value_6 = (*(uint8 *)(wide_4 + (value_4 >> 3)) >> (~(uint8)value_4 & 7)) & 1;
            value_2 = value_6 + 2 * value_2;
            value_23 = ++value_4;
            if (!--value_3) {
                if (value_2 <= 0)
                    goto LABEL_15;
                value_7 = 4 * value_6 + 8 * value_5;
                while (value_4 >> 3 < *((uint64 *)&wide_4 + 1)) {
                    value_23 = ++value_4;
                    if (!--value_7)
                        goto LABEL_15;
                }
                break;
            }
        }
        value_24 = 0;
    LABEL_15:
        ((int64 (*)())memset)(buffer_2, 0, sizeof(buffer_2));
        wide_2 = 0;
        parse_swf_fill_styles(&wide_4, value_1, (int **)&wide_2);
        read_swf_shape(&wide_4, value_1, 1, &wide_2, 0.0);
        swf_font = value_24;
        if (value_24) {
            pointer_2 = *(uint64 **)&buffer_2[32];
            if (*(uint64 *)&buffer_2[32] != *(uint64 *)&buffer_2[40]) {
                vector_1 = (Vec128)mm_loaddup_pd(*(const double **)&buffer_2[32]);
                do {
                    value_8 = *((int *)pointer_2 + 6);
                    vector_2 = AS(Vec128, 0);
                    if (*((uint32 *)pointer_2 + 6) && (int)value_8 <= (int)((*(uint64 *)&buffer_2[16] - *(uint64 *)&buffer_2[8]) >> 3)) {
                        vector_2 = (Vec128) * (uint32 *)(*(uint64 *)&buffer_2[8] + 8 * value_8 - 8);
                        vector_2.m128_f32[0] = vector_2.m128_f32[0] * *(float *)&int_16c700;
                    }
                    vector_3 = (Vec128)*pointer_2;
                    vector_4 = (Vec128)pointer_2[1];
                    vector_5 = (Vec128)mm_movedup_pd((Vec128)vector_3);
                    vector_6 = (Vec128)mm_movedup_pd((Vec128)vector_4);
                    vector_7 = mm_shuffle_ps(vector_2, vector_2, 0);
                    vector_8 = (Vec128)mm_sub_ps(vector_3, vector_7);
                    vector_9 = mm_add_ps(vector_5, vector_7);
                    vector_10.m128_u64[1] = vector_9.m128_u64[1];
                    *(double *)vector_10.m128_u64 = vector_8.m128d_f64[0];
                    vector_11 = mm_sub_ps(vector_4, vector_7);
                    vector_12 = mm_add_ps(vector_7, vector_6);
                    vector_6.m128_u64[1] = vector_12.m128_u64[1];
                    vector_6.m128_u64[0] = vector_11.m128_u64[0];
                    vector_9.m128_u64[0] = vector_1.m128_u64[0];
                    vector_13 =
                        mm_blendv_ps(vector_1, vector_10, mm_cmplt_ps((Vec128)mm_blend_pd(vector_8, (Vec128)vector_1, 2), vector_9));
                    vector_12.m128_u64[0] = vector_13.m128_u64[0];
                    vector_1 = mm_blendv_ps(vector_13, vector_6, mm_cmplt_ps(mm_blend_ps(vector_11, vector_13, 12), vector_12));
                    pointer_2 = (uint64 *)((char *)pointer_2 + 28);
                } while (pointer_2 != *(uint64 **)&buffer_2[40]);
                *(Vec128 *)&buffer_2[56] = vector_1;
            }
            value_9 = AT(uint64, arg_1, 8);
            pointer_4 = buffer_3;
            map_insert_shape_by_id(buffer_1, value_9, buffer_3, &data_186d2c, &pointer_4);
            pointer_3 = buffer_1[0];
            value_10 = *((uint64 *)buffer_1[0] + 5);
            if (value_10) {
                *((uint64 *)buffer_1[0] + 6) = value_10;
                operator_delete();
            }
            AT(uint128, pointer_3, 20) = wide_2;
            *((uint64 *)pointer_3 + 7) = *(uint64 *)buffer_2;
            wide_1 = 0;
            wide_2 = 0;
            *(uint64 *)buffer_2 = 0;
            value_11 = *((uint64 *)pointer_3 + 8);
            if (value_11) {
                *((uint64 *)pointer_3 + 9) = value_11;
                operator_delete();
                wide_1 = 0;
            }
            *((uint128 *)pointer_3 + 4) = *(uint128 *)&buffer_2[8];
            *((uint64 *)pointer_3 + 10) = *(uint64 *)&buffer_2[24];
            *(uint128 *)&buffer_2[8] = wide_1;
            *(uint64 *)&buffer_2[24] = 0;
            value_12 = *((uint64 *)pointer_3 + 11);
            if (value_12) {
                *((uint64 *)pointer_3 + 12) = value_12;
                operator_delete();
            }
            AT(uint128, pointer_3, 44) = *(uint128 *)&buffer_2[32];
            *((uint64 *)pointer_3 + 13) = *(uint64 *)&buffer_2[48];
            ((int64 (*)())memset)(&buffer_2[32], 0, 24);
            *((uint128 *)pointer_3 + 7) = *(uint128 *)&buffer_2[56];
        } else {
            **(uint8 **)arg_1 = 1;
            if (*(uint64 *)&buffer_2[32]) {
                *(uint64 *)&buffer_2[40] = *(uint64 *)&buffer_2[32];
                operator_delete();
            }
        }
        if (*(uint64 *)&buffer_2[8]) {
            *(uint64 *)&buffer_2[16] = *(uint64 *)&buffer_2[8];
            operator_delete();
        }
        if ((uint64)wide_2) {
            *((uint64 *)&wide_2 + 1) = wide_2;
        LABEL_36:
            operator_delete();
        }
        return swf_font != 0;
    }
    if (arg_2 == 39 && arg_3 >= 4) {
        parse_swf_sprite(&wide_2, pointer_1, arg_3);
        value_13 = AT(uint64, arg_1, 8) + 24LL;
        LOW16(pointer_4) = *pointer_1;
        buffer_1[0] = &pointer_4;
        map_insert_font_by_id(&wide_4, value_13, (uint16 *)&pointer_4, &data_186d2c, buffer_1);
        value_14 = wide_4;
        value_15 = AT(uint64, wide_4, 40);
        if (value_15) {
            AT(uint64, wide_4, 48) = value_15;
            operator_delete();
        }
        AT(uint128, value_14, 40) = wide_2;
        AT(uint64, value_14, 56) = *(uint64 *)buffer_2;
        return 1;
    }
    if (arg_2 == 56 && arg_3 >= 2) {
        wide_2 = JOIN128(arg_3, pointer_1);
        *(uint64 *)buffer_2 = 0;
        buffer_2[8] = 1;
        swf_u16 = read_swf_u16(&wide_2);
        if (swf_u16 && buffer_2[8]) {
            swf_u16_2 = swf_u16;
            value_16 = 0;
            do {
                swf_u16_3 = read_swf_u16(&wide_2);
                wide_4 = 0;
                value_23 = 0;
                while (buffer_2[8]) {
                    value_17 = (*(uint64 *)buffer_2 + 7LL) & 0xFFFFFFFFFFFFFFF8LL;
                    *(uint64 *)buffer_2 = value_17;
                    value_18 = 0;
                    value_19 = 0;
                    do {
                        if (value_17 >> 3 >= *((uint64 *)&wide_2 + 1)) {
                            buffer_2[8] = 0;
                            goto LABEL_58;
                        }
                        value_20 = *(uint8 *)(wide_2 + (value_17 >> 3));
                        value_19 = (2 * value_19) | _bittest(&value_20, (uint8)value_18++ ^ 7);
                        *(uint64 *)buffer_2 = ++value_17;
                    } while (value_18 != 8);
                    if (!value_19)
                        break;
                    string_push_back(&wide_4, value_19);
                }
            LABEL_58:
                value_21 = AT(uint64, arg_1, 8) + 48LL;
                pointer_4 = (uint16 *)&wide_4;
                map_insert_name(buffer_1, value_21, &wide_4, &data_186d2c, &pointer_4, buffer_3);
                buffer_1[0][28] = swf_u16_3;
                if ((wide_4 & 1) != 0)
                    operator_delete();
                ++value_16;
            } while (value_16 < swf_u16_2 && buffer_2[8]);
        }
        return 1;
    }
    if (arg_2 == 75) {
        ((int64 (*)())memset)(buffer_2, 0, 20);
        wide_2 = 0;
        ((int64 (*)())memset)(&buffer_2[24], 0, 48);
        wide_3 = 0;
        value_22 = 0;
        swf_font = parse_swf_font(pointer_1, (uint64 *)arg_3, &wide_2);
        if (swf_font)
            vector_push_back_font((int64 *)(AT(uint64, arg_1, 8) + 72LL), &wide_2);
        else
            **(uint8 **)arg_1 = 1;
        if ((uint64)wide_3) {
            *((uint64 *)&wide_3 + 1) = wide_3;
            operator_delete();
        }
        if (*(uint64 *)&buffer_2[48]) {
            *(uint64 *)&buffer_2[56] = *(uint64 *)&buffer_2[48];
            operator_delete();
        }
        *(uint64 *)&wide_4 = &buffer_2[24];
        destroy_face_list((int64 **)&wide_4);
        if ((wide_2 & 1) != 0)
            goto LABEL_36;
        return swf_font != 0;
    }
    return 1;
}

// Aligns the bit reader and reads a 16-bit value.
int64 read_swf_u16(int64 arg_1) {
    int value_1;

    AT(uint64, arg_1, 16) = (AT(uint64, arg_1, 16) + 7LL) & 0xFFFFFFFFFFFFFFF8LL;
    value_1 = (uint8)((int64 (*)(int64, int64))inside_47920)(arg_1, 8);
    AT(uint64, arg_1, 16) = (AT(uint64, arg_1, 16) + 7LL) & 0xFFFFFFFFFFFFFFF8LL;
    return value_1 | ((uint32)((int64 (*)(int64, int64))inside_47920)(arg_1, 8) << 8);
}

// Reads a shape's fill and line style arrays including gradients.
int64 parse_swf_fill_styles(uint64 arg_1, int arg_2, int **pointer_1) {
    int swf_u16, value_2, value_6, value_7, value_10, value_11, value_12, value_13, value_16, value_17, value_26, value_27, value_28,
        value_31;
    int value_33, value_36, value_37, value_45, value_46;
    int64 value_1, value_18, value_19, u32_array, value_21, value_22, value_23, u32_array_2, value_25, value_29, result, value_38, value_39,
        u64_array;
    int64 value_41, value_42, value_47;
    uint64 value_3, value_20, value_24, value_30, value_40, value_43, value_44;
    char value_4;
    uint32 value_5, value_32;
    Vec128 vector_1, vector_2, vector_3, vector_4;
    uint8 value_8, value_14, value_34;
    int16 value_9, value_15, value_35;
    float amount_1;
    char *text_1;
    int *pointer_2;
    int *pointer_3;
    int *pointer_4;
    int *pointer_5;
    int *pointer_6;
    int *pointer_7;
    int *pointer_8;
    int *pointer_9;
    int *pointer_10;
    int *pointer_11;
    int *pointer_12;
    int *pointer_13;
    int *pointer_14;
    int *pointer_15;
    int *pointer_16;
    int *pointer_17;
    int *pointer_18;
    int *pointer_19;
    int **pointer_20;
    int **pointer_21;
    int **pointer_22;
    int **pointer_23;

    // Never set in the original either: leftovers of the registers.
    value_43 = 0;
    AT(uint64, arg_1, 16) = (AT(uint64, arg_1, 16) + 7LL) & 0xFFFFFFFFFFFFFFF8LL;
    swf_u16 = (uint8)((int64 (*)(uint64, int64))inside_47920)(arg_1, 8);
    value_46 = arg_2;
    if (arg_2 >= 2 && swf_u16 == 255)
        swf_u16 = (uint16)read_swf_u16(arg_1);
    value_44 = 0x7FFFFFFFFFFFFFFCLL;
    pointer_20 = pointer_1;
    if (swf_u16) {
        pointer_22 = pointer_1 + 2;
        value_1 = 0;
        LOW32(pointer_23) = swf_u16;
        while (1) {
            if (!AT(uint8, arg_1, 24))
                goto LABEL_75;
            value_47 = value_1;
            AT(uint64, arg_1, 16) = (AT(uint64, arg_1, 16) + 7LL) & 0xFFFFFFFFFFFFFFF8LL;
            value_2 = ((int64 (*)(uint64, int64))inside_47920)(arg_1, 8);
            if (!(uint8)value_2)
                break;
            if ((uint8)value_2 <= 0x13u) {
                text_1 = (char *)0xCFFFFLL + 1;
                if (_bittest((const int *)&text_1, (uint8)value_2)) {
                    read_swf_matrix(&vector_3, arg_1);
                    AT(uint64, arg_1, 16) = (AT(uint64, arg_1, 16) + 7LL) & 0xFFFFFFFFFFFFFFF8LL;
                    value_3 = 8;
                    value_4 = ((int64 (*)(uint64, int64))inside_47920)(arg_1, 8);
                    vector_3 = AS(Vec128, 0);
                    value_5 = value_4 & 0xF;
                    if ((value_4 & 0xF) != 0) {
                        value_45 = value_2;
                        vector_1 = vector_3;
                        LOW32(pointer_21) = value_4 & 0xF;
                        value_6 = (int)pointer_21;
                        do {
                            vector_4 = vector_1;
                            AT(uint64, arg_1, 16) = (AT(uint64, arg_1, 16) + 7LL) & 0xFFFFFFFFFFFFFFF8LL;
                            ((void (*)(uint64, int64))inside_47920)(arg_1, 8);
                            AT(uint64, arg_1, 16) = (AT(uint64, arg_1, 16) + 7LL) & 0xFFFFFFFFFFFFFFF8LL;
                            value_7 = ((int64 (*)(uint64, int64))inside_47920)(arg_1, 8);
                            AT(uint64, arg_1, 16) = (AT(uint64, arg_1, 16) + 7LL) & 0xFFFFFFFFFFFFFFF8LL;
                            value_8 = ((int64 (*)(uint64, int64))inside_47920)(arg_1, 8);
                            AT(uint64, arg_1, 16) = (AT(uint64, arg_1, 16) + 7LL) & 0xFFFFFFFFFFFFFFF8LL;
                            value_3 = 8;
                            value_9 = ((int64 (*)(uint64, int64))inside_47920)(arg_1, 8);
                            value_10 = 255;
                            if (value_46 >= 3) {
                                AT(uint64, arg_1, 16) = (AT(uint64, arg_1, 16) + 7LL) & 0xFFFFFFFFFFFFFFF8LL;
                                value_3 = 8;
                                value_10 = (uint8)((int64 (*)(uint64, int64))inside_47920)(arg_1, 8);
                            }
                            vector_2 = mm_add_epi32(mm_load_si128(&vector_4),
                                                    mm_shuffle_epi8(mm_cvtsi32_si128(value_10 | (uint16)(value_9 << 8) | (value_8 << 16) |
                                                                                     (uint32)(value_7 << 24)),
                                                                    (Vec128)fonts_block_16b700));
                            vector_1 = vector_2;
                            --value_6;
                        } while (value_6);
                        vector_3 = vector_2;
                        pointer_1 = pointer_20;
                        swf_u16 = (int)pointer_23;
                        value_5 = (uint32)pointer_21;
                        LOW8(value_2) = value_45;
                    }
                    if ((uint8)value_2 == 19)
                        read_swf_u16(arg_1);
                    value_11 = 0;
                    if (value_5) {
                        value_12 = 24;
                        value_3 = -1;
                        do {
                            value_11 |= (vector_3.m128i_i32[value_3 + 1] / value_5) << value_12;
                            value_12 -= 8;
                            ++value_3;
                        } while (value_3 < 3);
                    }
                    pointer_2 = pointer_1[1];
                    pointer_3 = pointer_1[2];
                    if (pointer_2 >= pointer_3) {
                        pointer_8 = *pointer_1;
                        value_18 = pointer_2 - *pointer_1;
                        if ((uint64)(value_18 + 1) > 0x3FFFFFFFFFFFFFFFLL)
                            goto LABEL_101;
                        value_19 = (char *)pointer_3 - (char *)pointer_8;
                        value_20 = value_19 >> 1;
                        if (value_19 >> 1 <= (uint64)(value_18 + 1))
                            value_20 = value_18 + 1;
                        if ((uint64)value_19 >= 0x7FFFFFFFFFFFFFFCLL)
                            value_20 = 0x3FFFFFFFFFFFFFFFLL;
                        if (value_20) {
                            u32_array = allocate_u32_array(pointer_22, value_20);
                            pointer_8 = *pointer_1;
                            pointer_2 = pointer_1[1];
                        } else {
                            u32_array = 0;
                            value_21 = 0;
                        }
                        pointer_12 = (int *)(u32_array + 4 * value_18);
                        *pointer_12 = value_11;
                        while (pointer_2 != pointer_8) {
                            value_26 = *--pointer_2;
                            *--pointer_12 = value_26;
                        }
                        pointer_4 = (int *)(u32_array + 4 * value_18 + 4);
                        *pointer_1 = pointer_12;
                        pointer_1[1] = pointer_4;
                        pointer_1[2] = (int *)(u32_array + 4 * value_21);
                        if (pointer_8)
                            operator_delete();
                        swf_u16 = (int)pointer_23;
                    } else {
                        *pointer_2 = value_11;
                        pointer_4 = pointer_2 + 1;
                    }
                    value_27 = value_47;
                    pointer_1[1] = pointer_4;
                    goto LABEL_62;
                }
            }
            if ((value_2 & 0xFC) == 0x40) {
                read_swf_u16(arg_1);
                value_3 = arg_1;
                read_swf_matrix(&vector_3, arg_1);
                pointer_10 = pointer_1[1];
                pointer_11 = pointer_1[2];
                if (pointer_10 < pointer_11) {
                    *pointer_10 = 0;
                    pointer_7 = pointer_10 + 1;
                    goto LABEL_61;
                }
                pointer_9 = *pointer_1;
                value_22 = pointer_10 - *pointer_1;
                if ((uint64)(value_22 + 1) > 0x3FFFFFFFFFFFFFFFLL)
                    goto LABEL_101;
                value_29 = (char *)pointer_11 - (char *)pointer_9;
                value_30 = value_29 >> 1;
                if (value_29 >> 1 <= (uint64)(value_22 + 1))
                    value_30 = value_22 + 1;
                if ((uint64)value_29 >= 0x7FFFFFFFFFFFFFFCLL)
                    value_30 = 0x3FFFFFFFFFFFFFFFLL;
                if (value_30) {
                    u32_array_2 = allocate_u32_array(pointer_22, value_30);
                    pointer_9 = *pointer_1;
                    pointer_10 = pointer_1[1];
                } else {
                    u32_array_2 = 0;
                    value_25 = 0;
                }
                pointer_13 = (int *)(u32_array_2 + 4 * value_22);
                *pointer_13 = 0;
                while (pointer_10 != pointer_9) {
                    value_31 = *--pointer_10;
                    *--pointer_13 = value_31;
                }
                goto LABEL_59;
            }
            AT(uint8, arg_1, 24) = 0;
            value_27 = value_47;
        LABEL_62:
            value_1 = (uint32)(value_27 + 1);
            if ((uint32)value_1 == swf_u16)
                goto LABEL_75;
        }
        AT(uint64, arg_1, 16) = (AT(uint64, arg_1, 16) + 7LL) & 0xFFFFFFFFFFFFFFF8LL;
        value_13 = ((int64 (*)(uint64, int64))inside_47920)(arg_1, 8);
        AT(uint64, arg_1, 16) = (AT(uint64, arg_1, 16) + 7LL) & 0xFFFFFFFFFFFFFFF8LL;
        value_14 = ((int64 (*)(uint64, int64))inside_47920)(arg_1, 8);
        AT(uint64, arg_1, 16) = (AT(uint64, arg_1, 16) + 7LL) & 0xFFFFFFFFFFFFFFF8LL;
        value_3 = 8;
        value_15 = ((int64 (*)(uint64, int64))inside_47920)(arg_1, 8);
        value_16 = 255;
        if (value_46 >= 3) {
            AT(uint64, arg_1, 16) = (AT(uint64, arg_1, 16) + 7LL) & 0xFFFFFFFFFFFFFFF8LL;
            value_3 = 8;
            value_16 = (uint8)((int64 (*)(uint64, int64))inside_47920)(arg_1, 8);
        }
        value_17 = value_16 | (value_13 << 24) | (value_14 << 16) | (uint16)(value_15 << 8);
        pointer_5 = pointer_1[1];
        pointer_6 = pointer_1[2];
        if (pointer_5 < pointer_6) {
            *pointer_5 = value_17;
            pointer_7 = pointer_5 + 1;
            swf_u16 = (int)pointer_23;
        LABEL_61:
            value_27 = value_47;
            pointer_1[1] = pointer_7;
            goto LABEL_62;
        }
        pointer_9 = *pointer_1;
        value_22 = pointer_5 - *pointer_1;
        if ((uint64)(value_22 + 1) > 0x3FFFFFFFFFFFFFFFLL)
            goto LABEL_101;
        value_23 = (char *)pointer_6 - (char *)pointer_9;
        value_24 = value_23 >> 1;
        if (value_23 >> 1 <= (uint64)(value_22 + 1))
            value_24 = value_22 + 1;
        if ((uint64)value_23 >= 0x7FFFFFFFFFFFFFFCLL)
            value_24 = 0x3FFFFFFFFFFFFFFFLL;
        if (value_24) {
            u32_array_2 = allocate_u32_array(pointer_22, value_24);
            pointer_9 = *pointer_1;
            pointer_5 = pointer_1[1];
        } else {
            u32_array_2 = 0;
            value_25 = 0;
        }
        pointer_13 = (int *)(u32_array_2 + 4 * value_22);
        *pointer_13 = value_17;
        if (pointer_5 == pointer_9) {
            swf_u16 = (int)pointer_23;
        } else {
            swf_u16 = (int)pointer_23;
            do {
                value_28 = *--pointer_5;
                *--pointer_13 = value_28;
            } while (pointer_5 != pointer_9);
        }
    LABEL_59:
        pointer_7 = (int *)(u32_array_2 + 4 * value_22 + 4);
        *pointer_1 = pointer_13;
        pointer_1[1] = pointer_7;
        pointer_1[2] = (int *)(u32_array_2 + 4 * value_25);
        if (pointer_9)
            operator_delete();
        goto LABEL_61;
    }
LABEL_75:
    AT(uint64, arg_1, 16) = (AT(uint64, arg_1, 16) + 7LL) & 0xFFFFFFFFFFFFFFF8LL;
    result = (uint8)((int64 (*)(uint64, int64))inside_47920)(arg_1, 8);
    if ((uint32)result == 255)
        result = (uint16)read_swf_u16(arg_1);
    if (!(uint32)result || !AT(uint8, arg_1, 24))
        return result;
    pointer_23 = pointer_1 + 3;
    pointer_21 = pointer_1 + 5;
    value_32 = 0;
    value_44 -= 4LL;
    LOW32(value_47) = result;
    while (1) {
        vector_4.m128i_i16[0] = read_swf_u16(arg_1);
        AT(uint64, arg_1, 16) = (AT(uint64, arg_1, 16) + 7LL) & 0xFFFFFFFFFFFFFFF8LL;
        value_33 = ((int64 (*)(uint64, int64))inside_47920)(arg_1, 8);
        AT(uint64, arg_1, 16) = (AT(uint64, arg_1, 16) + 7LL) & 0xFFFFFFFFFFFFFFF8LL;
        value_34 = ((int64 (*)(uint64, int64))inside_47920)(arg_1, 8);
        AT(uint64, arg_1, 16) = (AT(uint64, arg_1, 16) + 7LL) & 0xFFFFFFFFFFFFFFF8LL;
        value_3 = 8;
        value_35 = ((int64 (*)(uint64, int64))inside_47920)(arg_1, 8);
        value_36 = 255;
        if (value_46 >= 3) {
            AT(uint64, arg_1, 16) = (AT(uint64, arg_1, 16) + 7LL) & 0xFFFFFFFFFFFFFFF8LL;
            value_3 = 8;
            value_36 = (uint8)((int64 (*)(uint64, int64))inside_47920)(arg_1, 8);
        }
        amount_1 = (float)vector_4.m128i_u16[0];
        value_37 = value_36 | (value_33 << 24) | (value_34 << 16) | (uint16)(value_35 << 8);
        pointer_1 = pointer_20;
        pointer_14 = pointer_20[4];
        pointer_15 = pointer_20[5];
        if (pointer_14 >= pointer_15)
            break;
        *(float *)pointer_14 = amount_1;
        pointer_14[1] = value_37;
        pointer_16 = pointer_14 + 2;
    LABEL_97:
        pointer_1[4] = pointer_16;
        ++value_32;
        result = (uint32)value_47;
        if (value_32 >= (uint32)value_47 || !AT(uint8, arg_1, 24))
            return result;
    }
    value_38 = ((char *)pointer_14 - (char *)*pointer_23) >> 3;
    if ((uint64)(value_38 + 1) <= 0x1FFFFFFFFFFFFFFFLL) {
        value_39 = (char *)pointer_15 - (char *)*pointer_23;
        value_40 = value_39 >> 2;
        if (value_39 >> 2 <= (uint64)(value_38 + 1))
            value_40 = value_38 + 1;
        if (value_39 >= value_44)
            value_40 = 0x1FFFFFFFFFFFFFFFLL;
        if (value_40) {
            *(float *)vector_4.m128i_i32 = (float)vector_4.m128i_u16[0];
            u64_array = allocate_u64_array(pointer_21, value_40);
            amount_1 = *(float *)vector_4.m128i_i32;
        } else {
            u64_array = 0;
            value_41 = 0;
        }
        pointer_17 = (int *)(u64_array + 8 * value_38);
        *(float *)pointer_17 = amount_1;
        pointer_17[1] = value_37;
        pointer_18 = pointer_1[3];
        pointer_19 = pointer_1[4];
        if (pointer_19 != pointer_18) {
            do {
                value_42 = *((uint64 *)pointer_19 - 1);
                pointer_19 -= 2;
                *((uint64 *)pointer_17 - 1) = value_42;
                pointer_17 -= 2;
            } while (pointer_19 != pointer_18);
            pointer_19 = *pointer_23;
        }
        pointer_16 = (int *)(u64_array + 8 * value_38 + 8);
        pointer_1[3] = pointer_17;
        pointer_1[4] = pointer_16;
        pointer_1[5] = (int *)(u64_array + 8 * value_41);
        if (pointer_19)
            operator_delete();
        goto LABEL_97;
    }
    throw_vector_length_error_u64();
LABEL_101:
    throw_vector_length_error_u32();
    return parse_swf_sprite(pointer_1, value_3, value_43);
}

// Walks a sprite's inner tags and stores the placed characters.
int64 parse_swf_sprite(int64 arg_1, int64 arg_2, uint64 arg_3) {
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;
    uint64 value_1, value_2;
    int64 array_60b, value_3, value_4, value_5, value_6, value_8, value_9;
    bool value_7;
    int128 *pointer_1;
    uint64 *pointer_2;
    uint128 *pointer_3;
    int128 *pointer_4;
    uint128 *pointer_5;
    int128 *pointer_6;
    int128 *pointer_7;
    int128 *pointer_8;

    // Never set in the original either: leftovers of the registers.
    value_8 = 0;
    wide_10 = 0;
    pointer_8 = &wide_10;
    if (arg_3 <= 3) {
        *(uint128 *)arg_1 = 0;
        AT(uint64, arg_1, 16) = 0;
    LABEL_29:
        destroy_tree_if_set(&pointer_8, wide_10);
        return arg_1;
    }
    walk_sprite_tags(arg_2, arg_3, 4, &pointer_8);
    *(uint128 *)arg_1 = 0;
    AT(uint64, arg_1, 16) = 0;
    pointer_1 = pointer_8;
    if (pointer_8 == &wide_10)
        goto LABEL_29;
    pointer_2 = (uint64 *)(arg_1 + 16);
    pointer_3 = 0;
    value_9 = arg_1 + 16;
    while (!*((uint16 *)pointer_1 + 16)) {
    LABEL_24:
        pointer_6 = (int128 *)*((uint64 *)pointer_1 + 1);
        if (pointer_6) {
            do {
                pointer_7 = pointer_6;
                pointer_6 = *(int128 **)pointer_6;
            } while (pointer_6);
        } else {
            do {
                pointer_7 = (int128 *)*((uint64 *)pointer_1 + 2);
                value_7 = *(uint64 *)pointer_7 == (uint64)pointer_1;
                pointer_1 = pointer_7;
            } while (!value_7);
        }
        pointer_1 = pointer_7;
        if (pointer_7 == &wide_10)
            goto LABEL_29;
    }
    pointer_4 = pointer_1 + 2;
    if ((uint64)pointer_3 < *pointer_2) {
        wide_1 = *pointer_4;
        wide_2 = pointer_1[3];
        wide_3 = pointer_1[4];
        *(uint128 *)((char *)pointer_3 + 44) = *(int128 *)((char *)pointer_1 + 76);
        pointer_3[2] = wide_3;
        pointer_3[1] = wide_2;
        *pointer_3 = wide_1;
        pointer_3 = (uint128 *)((char *)pointer_3 + 60);
    LABEL_23:
        AT(uint64, arg_1, 8) = pointer_3;
        goto LABEL_24;
    }
    pointer_5 = *(uint128 **)arg_1;
    value_1 = 0xEEEEEEEEEEEEEEEFLL * (((int64)pointer_3 - *(uint64 *)arg_1) >> 2);
    value_2 = value_1 + 1;
    if (value_1 + 1 <= 0x444444444444444LL) {
        if (0xDDDDDDDDDDDDDDDELL * ((int64)(*pointer_2 - (uint64)pointer_5) >> 2) > value_2)
            value_2 = 0xDDDDDDDDDDDDDDDELL * ((int64)(*pointer_2 - (uint64)pointer_5) >> 2);
        if (0xEEEEEEEEEEEEEEEFLL * ((int64)(*pointer_2 - (uint64)pointer_5) >> 2) >= 0x222222222222222LL)
            value_2 = 0x444444444444444LL;
        if (value_2) {
            array_60b = allocate_array_60b(pointer_2, value_2);
            pointer_5 = *(uint128 **)arg_1;
            pointer_3 = *(uint128 **)(arg_1 + 8);
        } else {
            array_60b = 0;
            value_3 = 0;
        }
        value_4 = 60 * value_1;
        value_5 = array_60b + value_4;
        wide_4 = *pointer_4;
        wide_5 = pointer_1[3];
        wide_6 = pointer_1[4];
        *(uint128 *)(array_60b + value_4 + 44) = *(int128 *)((char *)pointer_1 + 76);
        *(uint128 *)(array_60b + value_4 + 32) = wide_6;
        *(uint128 *)(array_60b + value_4 + 16) = wide_5;
        AT(uint128, array_60b, value_4) = wide_4;
        if (pointer_3 == pointer_5) {
            value_6 = array_60b + value_4;
        } else {
            do {
                wide_7 = *(uint128 *)((char *)pointer_3 - 60);
                wide_8 = *(uint128 *)((char *)pointer_3 - 44);
                wide_9 = *(uint128 *)((char *)pointer_3 - 28);
                value_6 = value_5 - 60;
                *(uint128 *)(value_5 - 16) = *(pointer_3 - 1);
                *(uint128 *)(value_5 - 28) = wide_9;
                *(uint128 *)(value_5 - 44) = wide_8;
                *(uint128 *)(value_5 - 60) = wide_7;
                value_5 -= 60;
                pointer_3 = (uint128 *)((char *)pointer_3 - 60);
            } while (pointer_3 != pointer_5);
        }
        pointer_3 = (uint128 *)(array_60b + value_4 + 60);
        *(uint64 *)arg_1 = value_6;
        AT(uint64, arg_1, 8) = pointer_3;
        AT(uint64, arg_1, 16) = array_60b + 60 * value_3;
        if (pointer_5)
            operator_delete();
        pointer_2 = (uint64 *)value_9;
        goto LABEL_23;
    }
    throw_vector_length_error_60b();
    return parse_swf_font(arg_1, (uint64 *)value_2, value_8);
}

// Reads a movie font definition with its glyph shapes, codes and layout. Careful: this C does not know where the
// original gets rdx from; the ELF uses the exact code.
int64 parse_swf_font(int64 arg_1, uint64 *pointer_1, int64 arg_2) {
    uint64 value_1, value_5, value_8, value_14, value_18, value_19, swf_u16_2, value_22, value_28, value_30, value_32, value_36, value_42,
        value_49;
    uint64 swf_u16_13, value_50;
    int value_2, value_4, value_9, value_11, value_12, value_15, value_17, swf_u16_3, value_27, value_31, value_33, value_35, swf_u16_5,
        value_46;
    int64 value_3, value_6, value_7, value_20, value_21, value_23, value_24, value_25, value_26, value_29, value_37, value_38, value_39,
        u32_array_3;
    int64 value_40, value_43, value_44, vector_append_zero_u32_2, value_45, value_48, swf_u16_14;
    uint8 value_10, value_34;
    char value_13, value_16, value_47, value_51;
    uint16 swf_u16, swf_u16_8, swf_u16_9;
    uint32 swf_u16_4, value_41;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_9, vector_10, vector_11, vector_12, vector_13;
    Vec128 vector_8;
    float swf_u16_10;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5;
    uint32 *u32_array;
    uint32 *u32_array_2;
    uint32 *pointer_2;
    uint32 *pointer_3;
    uint64 *pointer_4;
    uint64 *pointer_5;
    uint32 *swf_u16_6;
    uint32 *pointer_6;
    uint32 *swf_u16_7;
    float *swf_u16_11;
    float *pointer_7;
    float *swf_u16_12;
    int64 *pointer_8;
    uint64 buffer_1[3];
    int64 *pointer_9;
    uint8 buffer_2[24];
    int64 *pointer_10;
    int64 *pointer_11;
    uint64 *pointer_12;
    uint64 *pointer_13;
    uint64 *pointer_14;

    // Never set in the original either: leftovers of the registers.
    value_24 = 0;
    pointer_10 = (int64 *)arg_1;
    pointer_11 = (int64 *)arg_1;
    pointer_13 = pointer_1;
    pointer_12 = pointer_1;
    value_50 = 0;
    value_51 = 1;
    read_swf_u16(&pointer_11);
    value_1 = (value_50 + 7) & 0xFFFFFFFFFFFFFFF8LL;
    value_50 = value_1;
    value_2 = 0;
    LOW32(value_3) = 0;
    while (value_1 >> 3 < (uint64)pointer_12) {
        value_4 = *((uint8 *)pointer_11 + (value_1 >> 3));
        LOW32(value_3) = _bittest(&value_4, (uint8)value_2++ ^ 7) + 2 * value_3;
        value_50 = ++value_1;
        if (value_2 == 8)
            goto LABEL_6;
    }
    value_51 = 0;
    LOW32(value_3) = 0;
LABEL_6:
    value_5 = (value_1 + 7) & 0xFFFFFFFFFFFFFFF8LL;
    value_6 = 0;
    pointer_14 = (uint64 *)arg_2;
    while (1) {
        value_7 = value_5 + value_6;
        if ((value_5 + value_6) >> 3 >= (uint64)pointer_12)
            break;
        if ((uint32)++value_6 == 8) {
            value_7 = value_6 + value_5;
            goto LABEL_11;
        }
    }
    value_51 = 0;
LABEL_11:
    value_8 = (value_7 + 7) & 0xFFFFFFFFFFFFFFF8LL;
    value_50 = value_8;
    value_9 = 0;
    value_10 = 0;
    do {
        if (value_8 >> 3 >= (uint64)pointer_12)
            goto LABEL_25;
        value_11 = *((uint8 *)pointer_11 + (value_8 >> 3));
        value_10 = _bittest(&value_11, (uint8)value_9++ ^ 7) + 2 * value_10;
        value_50 = ++value_8;
    } while (value_9 != 8);
    if (value_10 && value_51) {
        value_12 = 0;
        value_13 = 1;
    LABEL_17:
        value_14 = (value_50 + 7) & 0xFFFFFFFFFFFFFFF8LL;
        value_50 = value_14;
        value_15 = 0;
        value_16 = 0;
        while (value_14 >> 3 < (uint64)pointer_12) {
            value_17 = *((uint8 *)pointer_11 + (value_14 >> 3));
            value_16 = (2 * value_16) | _bittest(&value_17, (uint8)value_15++ ^ 7);
            value_50 = ++value_14;
            if (value_15 == 8) {
                if (value_16) {
                    string_push_back(pointer_14, value_16);
                    value_13 = value_51;
                }
                if (++value_12 < (uint32)value_10 && value_13)
                    goto LABEL_17;
                goto LABEL_26;
            }
        }
    LABEL_25:
        value_51 = 0;
    }
LABEL_26:
    swf_u16 = read_swf_u16(&pointer_11);
    value_18 = value_50 + 7;
    value_50 = (value_50 + 7) & 0xFFFFFFFFFFFFFFF8LL;
    swf_u16_14 = swf_u16;
    value_19 = (uint32)swf_u16 + 1;
    wide_1 = 0;
    value_48 = 0;
    vector_allocate_u32((int64 *)&wide_1, value_19);
    value_20 = *((uint64 *)&wide_1 + 1);
    value_21 = 0;
    memset();
    *((uint64 *)&wide_1 + 1) = value_20 + 4 * value_19;
    if (!value_51)
        goto LABEL_113;
    value_49 = value_18 >> 3;
    swf_u16_2 = (uint32)swf_u16_14;
    value_22 = 0;
    do {
        swf_u16_3 = (uint16)read_swf_u16(&pointer_11);
        if ((value_3 & 8) != 0)
            swf_u16_3 |= (uint32)read_swf_u16(&pointer_11) << 16;
        *(uint32 *)(wide_1 + 4 * value_22) = swf_u16_3;
        if (value_22 >= swf_u16_2)
            break;
        ++value_22;
    } while (value_51);
    if (!value_51)
        goto LABEL_113;
    swf_u16_13 = swf_u16_2;
    swf_u16_4 = swf_u16_14;
    if ((uint32)swf_u16_14) {
        pointer_9 = pointer_14 + 5;
        value_23 = 0;
        while (1) {
            ((int64 (*)())memset)(buffer_2, 0, sizeof(buffer_2));
            wide_5 = 0;
            wide_4 = 0;
            wide_3 = 0;
            wide_2 = 0;
            u32_array = (uint32 *)allocate_u32_array(&wide_3, 1u);
            u32_array_2 = u32_array;
            value_25 = *((uint64 *)&wide_2 + 1);
            value_26 = wide_2;
            *u32_array = -1;
            while (value_25 != value_26) {
                value_27 = *(uint32 *)(value_25 - 4);
                value_25 -= 4;
                *--u32_array = value_27;
            }
            pointer_2 = &u32_array_2[value_24];
            pointer_3 = u32_array_2 + 1;
            *(uint64 *)&wide_2 = u32_array;
            *((uint64 *)&wide_2 + 1) = pointer_3;
            *(uint64 *)&wide_3 = pointer_2;
            if (value_26)
                operator_delete();
            *((uint64 *)&wide_2 + 1) = pointer_3;
            value_28 = value_49 + *(uint32 *)(wide_1 + 4 * value_23);
            buffer_1[0] = pointer_10;
            buffer_1[1] = pointer_13;
            buffer_1[2] = 8 * value_28;
            value_47 = 1;
            read_swf_shape(buffer_1, 1u, 0, &wide_2, 0.0);
            if (!value_47)
                break;
            pointer_4 = (uint64 *)wide_5;
            if ((uint64)wide_5 != *((uint64 *)&wide_5 + 1)) {
                vector_1 = (Vec128)mm_loaddup_pd((const double *)wide_5);
                do {
                    value_29 = *((int *)pointer_4 + 6);
                    vector_2 = AS(Vec128, 0);
                    if (*((uint32 *)pointer_4 + 6) && (int)value_29 <= (int)(((uint64)wide_4 - *((uint64 *)&wide_3 + 1)) >> 3)) {
                        vector_2 = (Vec128) * (uint32 *)(*((uint64 *)&wide_3 + 1) + 8 * value_29 - 8);
                        vector_2.m128_f32[0] = vector_2.m128_f32[0] * *(float *)&int_16c700;
                    }
                    vector_3 = (Vec128)*pointer_4;
                    vector_4 = (Vec128)pointer_4[1];
                    vector_5 = (Vec128)mm_movedup_pd((Vec128)vector_3);
                    vector_6 = (Vec128)mm_movedup_pd((Vec128)vector_4);
                    vector_7 = mm_shuffle_ps(vector_2, vector_2, 0);
                    vector_8 = (Vec128)mm_sub_ps(vector_3, vector_7);
                    vector_9 = mm_add_ps(vector_5, vector_7);
                    vector_10.m128_u64[1] = vector_9.m128_u64[1];
                    *(double *)vector_10.m128_u64 = vector_8.m128d_f64[0];
                    vector_11 = mm_sub_ps(vector_4, vector_7);
                    vector_12 = mm_add_ps(vector_7, vector_6);
                    vector_6.m128_u64[1] = vector_12.m128_u64[1];
                    vector_6.m128_u64[0] = vector_11.m128_u64[0];
                    vector_9.m128_u64[0] = vector_1.m128_u64[0];
                    vector_13 =
                        mm_blendv_ps(vector_1, vector_10, mm_cmplt_ps((Vec128)mm_blend_pd(vector_8, (Vec128)vector_1, 2), vector_9));
                    vector_12.m128_u64[0] = vector_13.m128_u64[0];
                    vector_1 = mm_blendv_ps(vector_13, vector_6, mm_cmplt_ps(mm_blend_ps(vector_11, vector_13, 12), vector_12));
                    pointer_4 = (uint64 *)((char *)pointer_4 + 28);
                } while (pointer_4 != *((uint64 **)&wide_5 + 1));
                *(Vec128 *)&buffer_2[8] = vector_1;
            }
            value_21 = (int64)&wide_2;
            vector_push_back_glyph_font(pointer_9, &wide_2);
            if ((uint64)wide_5) {
                *((uint64 *)&wide_5 + 1) = wide_5;
                operator_delete();
            }
            if (*((uint64 *)&wide_3 + 1)) {
                *(uint64 *)&wide_4 = *((uint64 *)&wide_3 + 1);
                operator_delete();
            }
            if ((uint64)wide_2) {
                *((uint64 *)&wide_2 + 1) = wide_2;
                operator_delete();
            }
            if (++value_23 == swf_u16_13)
                goto LABEL_55;
        }
        if ((uint64)wide_5) {
            *((uint64 *)&wide_5 + 1) = wide_5;
            operator_delete();
        }
        if (*((uint64 *)&wide_3 + 1)) {
            *(uint64 *)&wide_4 = *((uint64 *)&wide_3 + 1);
            operator_delete();
        }
        if ((uint64)wide_2) {
            *((uint64 *)&wide_2 + 1) = wide_2;
            operator_delete();
        }
    LABEL_113:
        LOW32(value_3) = 0;
    LABEL_114:
        if ((uint64)wide_1) {
            *((uint64 *)&wide_1 + 1) = wide_1;
            operator_delete();
        }
        return (uint32)value_3;
    }
LABEL_55:
    value_30 = 8 * (*(uint32 *)(wide_1 + 4 * swf_u16_13) + value_49);
    pointer_11 = pointer_10;
    pointer_12 = pointer_13;
    value_50 = value_30;
    value_51 = 1;
    pointer_5 = pointer_14;
    if (!swf_u16_4) {
    LABEL_84:
        if ((value_3 & 0x80u) != 0LL) {
            swf_u16_8 = read_swf_u16(&pointer_11);
            *((float *)pointer_14 + 6) = (float)swf_u16_8;
            swf_u16_9 = read_swf_u16(&pointer_11);
            *((float *)pointer_14 + 7) = (float)swf_u16_9;
            pointer_5 = pointer_14;
            *((float *)pointer_5 + 8) = (float)(int16)read_swf_u16(&pointer_11);
            if (swf_u16_4) {
                if (value_51) {
                    pointer_13 = pointer_5 + 11;
                    pointer_10 = pointer_5 + 13;
                    value_41 = 0;
                    do {
                        swf_u16_10 = (float)(int16)read_swf_u16(&pointer_11);
                        swf_u16_11 = (float *)pointer_5[12];
                        value_42 = pointer_5[13];
                        if ((uint64)swf_u16_11 >= value_42) {
                            pointer_7 = (float *)*pointer_13;
                            value_43 = ((int64)swf_u16_11 - *pointer_13) >> 2;
                            if ((uint64)(value_43 + 1) > 0x3FFFFFFFFFFFFFFFLL)
                                goto LABEL_118;
                            value_44 = value_42 - (uint64)pointer_7;
                            value_21 = value_44 >> 1;
                            if (value_44 >> 1 <= (uint64)(value_43 + 1))
                                value_21 = value_43 + 1;
                            if ((uint64)value_44 >= 0x7FFFFFFFFFFFFFFCLL)
                                value_21 = 0x3FFFFFFFFFFFFFFFLL;
                            if (value_21) {
                                *(float *)&swf_u16_14 = swf_u16_10;
                                vector_append_zero_u32_2 = vector_append_zero_u32(pointer_10, value_21);
                                swf_u16_10 = *(float *)&swf_u16_14;
                                pointer_7 = (float *)pointer_14[11];
                                swf_u16_11 = (float *)pointer_14[12];
                            } else {
                                vector_append_zero_u32_2 = 0;
                                value_45 = 0;
                            }
                            swf_u16_12 = (float *)(vector_append_zero_u32_2 + 4 * value_43);
                            *swf_u16_12 = swf_u16_10;
                            while (swf_u16_11 != pointer_7) {
                                value_46 = *((uint32 *)swf_u16_11-- - 1);
                                *((uint32 *)swf_u16_12-- - 1) = value_46;
                            }
                            value_3 = vector_append_zero_u32_2 + 4 * value_43 + 4;
                            pointer_5 = pointer_14;
                            pointer_14[11] = swf_u16_12;
                            pointer_5[12] = value_3;
                            pointer_5[13] = vector_append_zero_u32_2 + 4 * value_45;
                            if (pointer_7)
                                operator_delete();
                        } else {
                            *swf_u16_11 = swf_u16_10;
                            value_3 = (int64)(swf_u16_11 + 1);
                        }
                        pointer_5[12] = value_3;
                        ++value_41;
                    } while (value_41 < swf_u16_4 && value_51);
                }
            }
        }
        LOW32(wide_2) = 0;
        vector_resize_u32(pointer_5 + 11, swf_u16_13);
        LOW8(value_3) = value_51 != 0;
        goto LABEL_114;
    }
    pointer_13 = pointer_14 + 8;
    pointer_10 = pointer_14 + 10;
    value_31 = 0;
    while (1) {
        if ((value_3 & 4) != 0) {
            swf_u16_5 = (uint16)read_swf_u16(&pointer_11);
        } else {
            value_32 = (value_50 + 7) & 0xFFFFFFFFFFFFFFF8LL;
            value_50 = value_32;
            value_21 = (int64)pointer_12;
            value_33 = 0;
            value_34 = 0;
            while (value_32 >> 3 < (uint64)pointer_12) {
                value_35 = *((uint8 *)pointer_11 + (value_32 >> 3));
                value_34 = _bittest(&value_35, (uint8)value_33++ ^ 7) + 2 * value_34;
                value_50 = ++value_32;
                if (value_33 == 8)
                    goto LABEL_64;
            }
            value_51 = 0;
            value_34 = 0;
        LABEL_64:
            swf_u16_5 = value_34;
        }
        swf_u16_6 = (uint32 *)pointer_5[9];
        value_36 = pointer_5[10];
        if ((uint64)swf_u16_6 >= value_36)
            break;
        *swf_u16_6 = swf_u16_5;
        value_37 = (int64)(swf_u16_6 + 1);
        swf_u16_4 = swf_u16_14;
    LABEL_82:
        pointer_5[9] = value_37;
        if (++value_31 >= swf_u16_4 || !value_51)
            goto LABEL_84;
    }
    pointer_6 = (uint32 *)*pointer_13;
    value_38 = ((int64)swf_u16_6 - *pointer_13) >> 2;
    if ((uint64)(value_38 + 1) <= 0x3FFFFFFFFFFFFFFFLL) {
        value_39 = value_36 - (uint64)pointer_6;
        value_21 = value_39 >> 1;
        if (value_39 >> 1 <= (uint64)(value_38 + 1))
            value_21 = value_38 + 1;
        if ((uint64)value_39 >= 0x7FFFFFFFFFFFFFFCLL)
            value_21 = 0x3FFFFFFFFFFFFFFFLL;
        if (value_21) {
            u32_array_3 = allocate_u32_array(pointer_10, value_21);
            pointer_6 = (uint32 *)pointer_14[8];
            swf_u16_6 = (uint32 *)pointer_14[9];
        } else {
            u32_array_3 = 0;
            value_40 = 0;
        }
        swf_u16_7 = (uint32 *)(u32_array_3 + 4 * value_38);
        *swf_u16_7 = swf_u16_5;
        if (swf_u16_6 == pointer_6) {
            swf_u16_4 = swf_u16_14;
        } else {
            swf_u16_4 = swf_u16_14;
            do {
                value_21 = (uint32) * --swf_u16_6;
                *--swf_u16_7 = value_21;
            } while (swf_u16_6 != pointer_6);
        }
        value_37 = u32_array_3 + 4 * value_38 + 4;
        pointer_5 = pointer_14;
        pointer_14[8] = swf_u16_7;
        pointer_5[9] = value_37;
        pointer_5[10] = u32_array_3 + 4 * value_40;
        if (pointer_6)
            operator_delete();
        goto LABEL_82;
    }
    throw_vector_length_error_u32();
LABEL_118:
    pointer_8 = pointer_13;
    throw_vector_length_error_int();
    return vector_push_back_font(pointer_8, value_21);
}

// Appends a 112-byte font record to a list, growing it.
int64 vector_push_back_font(int64 *pointer_1, int64 arg_1) {
    int64 value_1, result, value_4, value_6, value_9, array, value_10, array_2, array_3, value_11, value_12, value_13;
    uint64 value_2, value_3, value_5, value_7, value_8;
    int64 *pointer_2;
    int64 *pointer_3;

    value_1 = arg_1;
    value_2 = pointer_1[1];
    value_3 = pointer_1[2];
    pointer_2 = pointer_1 + 2;
    if (value_2 < value_3) {
        result = move_construct_font_record((int64)(pointer_1 + 2), value_2, arg_1);
        value_4 = value_2 + 112;
    LABEL_12:
        pointer_1[1] = value_4;
        return result;
    }
    value_5 = 0x249249249249249LL;
    value_6 = 0x6DB6DB6DB6DB6DB7LL * ((int64)(value_2 - *pointer_1) >> 4);
    value_7 = value_6 + 1;
    if ((uint64)(value_6 + 1) <= 0x249249249249249LL) {
        value_8 = 0x6DB6DB6DB6DB6DB7LL * ((int64)(value_3 - *pointer_1) >> 4);
        if (2 * value_8 > value_7)
            value_7 = 2 * value_8;
        if (value_8 < 0x124924924924924LL)
            value_5 = value_7;
        pointer_3 = pointer_1 + 2;
        if (value_5) {
            value_9 = value_1;
            array = allocate_array_112b(pointer_2, value_5);
            value_1 = value_9;
            array_2 = array;
        } else {
            array_2 = 0;
            value_10 = 0;
        }
        array_3 = array_2;
        value_11 = 112 * value_6 + array_2;
        value_13 = array_2 + 112 * value_10;
        move_construct_font_record(pointer_2, value_11, value_1);
        value_12 = value_11 + 112;
        relocate_font_records(pointer_1, &array_3);
        value_4 = pointer_1[1];
        result = destroy_split_buffer_fonts(&array_3);
        goto LABEL_12;
    }
    throw_vector_length_error_112b();
    return read_swf_matrix(pointer_1, 0x249249249249249LL);
}

// Reads a bit-packed movie transformation matrix.
int64 read_swf_matrix(int64 arg_1, int64 arg_2) {
    int value_1, value_2, value_3;
    uint32 swf_signed_bits;

    AT(uint64, arg_2, 16) = (AT(uint64, arg_2, 16) + 7LL) & 0xFFFFFFFFFFFFFFF8LL;
    *(uint128 *)arg_1 = block_16c4f0;
    if ((uint32)((int64 (*)(int64, int64))inside_47920)(arg_2, 1)) {
        value_1 = ((int64 (*)(int64, int64))inside_47920)(arg_2, 5);
        *(float *)arg_1 = (float)(int)read_swf_signed_bits(arg_2, value_1) * *(float *)&int_16c570;
        AT(float, arg_1, 12) = (float)(int)read_swf_signed_bits(arg_2, value_1) * *(float *)&int_16c570;
    }
    if ((uint32)((int64 (*)(int64, int64))inside_47920)(arg_2, 1)) {
        value_2 = ((int64 (*)(int64, int64))inside_47920)(arg_2, 5);
        swf_signed_bits = read_swf_signed_bits(arg_2, value_2);
        mm_storel_ps((double *)(arg_1 + 4),
                     mm_mul_ps(mm_cvtepi32_ps(mm_insert_epi32(mm_cvtsi32_si128(swf_signed_bits), read_swf_signed_bits(arg_2, value_2), 1)),
                               (Vec128)fonts_block_16b310));
    }
    value_3 = ((int64 (*)(int64, int64))inside_47920)(arg_2, 5);
    AT(float, arg_1, 16) = (float)(int)read_swf_signed_bits(arg_2, value_3);
    AT(float, arg_1, 20) = (float)(int)read_swf_signed_bits(arg_2, value_3);
    AT(uint64, arg_2, 16) = (AT(uint64, arg_2, 16) + 7LL) & 0xFFFFFFFFFFFFFFF8LL;
    return arg_1;
}

// Reads a number of bits and sign extends them.
int64 read_swf_signed_bits(int64 arg_1, int arg_2) {
    int64 result;
    int value_1;

    result = ((int64 (*)(int64))inside_47920)(arg_1);
    if (arg_2 && _bittest((const int *)&result, (uint8)(arg_2 - 1))) {
        value_1 = 0;
        if (arg_2 < 32)
            value_1 = -1 << arg_2;
        return value_1 | (uint32)result;
    }
    return result;
}

// Finds or inserts a tree map entry keyed by a 16-bit character id.
int64 map_insert_shape_by_id(int64 arg_1, int64 arg_2, uint16 *pointer_1, int64 arg_3, uint16 **pointer_2) {
    int64 value_1, operator_new_2, value_6;
    uint16 value_2, value_3;
    char value_4, value_5;
    int64 *pointer_3;
    int64 *pointer_4;
    int64 buffer_1[2];
    int64 ***pointer_5;

    value_1 = AT(uint64, arg_2, 8);
    pointer_3 = (int64 *)(arg_2 + 8);
    pointer_4 = (int64 *)(arg_2 + 8);
    if (value_1) {
        value_2 = *pointer_1;
        while (1) {
            while (1) {
                pointer_4 = (int64 *)value_1;
                value_3 = AT(uint16, value_1, 32);
                if (value_2 >= value_3)
                    break;
                value_1 = *pointer_4;
                pointer_3 = pointer_4;
                if (!*pointer_4)
                    goto LABEL_9;
            }
            if (value_2 <= value_3)
                break;
            value_1 = pointer_4[1];
            if (!value_1) {
                pointer_3 = pointer_4 + 1;
                goto LABEL_9;
            }
        }
        value_4 = 0;
    } else {
    LABEL_9:
        value_6 = arg_1;
        pointer_5 = (int64 ***)arg_2;
        operator_new_2 = operator_new(128);
        buffer_1[1] = arg_2 + 8;
        AT(uint16, operator_new_2, 32) = **pointer_2;
        AT(uint128, operator_new_2, 40) = 0;
        AT(uint128, operator_new_2, 56) = 0;
        AT(uint128, operator_new_2, 72) = 0;
        AT(uint128, operator_new_2, 88) = 0;
        AT(uint128, operator_new_2, 104) = 0;
        AT(uint64, operator_new_2, 120) = 0;
        value_5 = 1;
        tree_link_shape_node(pointer_5, pointer_4, pointer_3, operator_new_2);
        buffer_1[0] = 0;
        reset_tree_node_holder(buffer_1, 0);
        arg_1 = value_6;
        value_4 = 1;
        pointer_4 = (int64 *)operator_new_2;
    }
    *(uint64 *)arg_1 = pointer_4;
    AT(uint8, arg_1, 8) = value_4;
    return arg_1;
}

// Replaces a held node and destroys the old one's value.
int64 reset_tree_node_holder(int64 *pointer_1, int64 arg_1) {
    int64 value_1, result;

    value_1 = *pointer_1;
    *pointer_1 = arg_1;
    if (value_1) {
        if (*((uint8 *)pointer_1 + 16))
            destroy_shape_record((uint64 *)(value_1 + 32));
        return operator_delete();
    }
    return result;
}

// Frees the three lists owned by a shape record.
int64 destroy_shape_record(uint64 *pointer_1) {
    int64 value_1, result, value_2, value_3;

    value_1 = pointer_1[7];
    if (value_1) {
        pointer_1[8] = value_1;
        result = operator_delete();
    }
    value_2 = pointer_1[4];
    if (value_2) {
        pointer_1[5] = value_2;
        result = operator_delete();
    }
    value_3 = pointer_1[1];
    if (value_3) {
        pointer_1[2] = value_3;
        return operator_delete();
    }
    return result;
}

// Reads the tags inside a sprite and passes each to the placement reader.
char walk_sprite_tags(int64 arg_1, uint64 arg_2, int64 arg_3, int64 arg_4) {
    int64 value_1;
    uint64 value_2;
    uint32 value_3;
    bool swf_place_object;
    char result;
    int64 buffer_1[6];

    buffer_1[0] = arg_4;
    while (1) {
        value_1 = arg_3 + 2;
        if (arg_3 + 2 > arg_2)
            break;
        value_2 = AT(uint8, arg_1, arg_3) & 0x3F;
        if (value_2 == 63) {
            value_1 = arg_3 + 6;
            if (arg_3 + 6 > arg_2)
                return 0;
            value_2 = *(uint32 *)(arg_1 + arg_3 + 2);
        }
        if (value_2 > arg_2 - value_1)
            break;
        value_3 = AT(uint16, arg_1, arg_3);
        swf_place_object = parse_swf_place_object(buffer_1, value_3 >> 6, arg_1 + value_1, value_2);
        result = 1;
        if (swf_place_object) {
            arg_3 = value_1 + value_2;
            if (value_3 > 0x3F)
                continue;
        }
        return result;
    }
    return 0;
}

// Reads a place-object tag with matrix and colors and records the child.
bool parse_swf_place_object(int64 *pointer_1, int arg_1, int64 arg_2, uint64 arg_3) {
    uint64 value_1, value_4, value_8, value_14, value_15, value_16, value_24, value_25;
    char value_2, value_6, value_10, value_26;
    int value_3, value_5, value_7, value_9, value_11, value_18, value_20, value_21, value_22;
    int64 value_12, value_13, i, j, value_23;
    bool value_17, value_19, value_27;
    int128 wide_1, wide_2, wide_3;
    uint16 swf_u16_2;
    uint16 *swf_u16;

    if (arg_1 != 1 && (arg_1 == 70 || arg_1 == 26)) {
        value_23 = arg_2;
        value_24 = arg_3;
        value_26 = 1;
        value_25 = 0;
        value_1 = 0;
        value_2 = 0;
        while (value_1 >> 3 < arg_3) {
            value_3 = *(uint8 *)(arg_2 + (value_1 >> 3));
            value_2 = _bittest(&value_3, (uint8)value_1++ ^ 7) + 2 * value_2;
            value_25 = value_1;
            if (value_1 == 8) {
                value_1 = 8;
                goto LABEL_9;
            }
        }
        value_26 = 0;
        value_2 = 0;
    LABEL_9:
        if (arg_1 == 70) {
            value_4 = (value_1 + 7) & 0xFFFFFFFFFFFFFFF8LL;
            value_25 = value_4;
            value_5 = 0;
            value_6 = 0;
            while (value_4 >> 3 < arg_3) {
                value_7 = *(uint8 *)(arg_2 + (value_4 >> 3));
                value_6 = _bittest(&value_7, (uint8)value_5++ ^ 7) + 2 * value_6;
                value_25 = ++value_4;
                if (value_5 == 8)
                    goto LABEL_16;
            }
            value_26 = 0;
            value_6 = 0;
        LABEL_16:
            swf_u16_2 = read_swf_u16(&value_23);
            if (((value_6 & 8) != 0 || (value_2 & 2) != 0 && (value_6 & 0x10) != 0) && value_26) {
                value_8 = value_25;
                while (2) {
                    value_8 = (value_8 + 7) & 0xFFFFFFFFFFFFFFF8LL;
                    value_25 = value_8;
                    value_9 = 0;
                    value_10 = 0;
                    do {
                        if (value_8 >> 3 >= value_24) {
                            value_26 = 0;
                            goto LABEL_27;
                        }
                        value_11 = *(uint8 *)(value_23 + (value_8 >> 3));
                        value_10 = _bittest(&value_11, (uint8)value_9++ ^ 7) + 2 * value_10;
                        value_25 = ++value_8;
                    } while (value_9 != 8);
                    if (value_10)
                        continue;
                    break;
                }
            }
        } else {
            swf_u16_2 = read_swf_u16(&value_23);
        }
    LABEL_27:
        value_12 = *pointer_1;
        swf_u16 = &swf_u16_2;
        map_insert_placement_by_id(&wide_2, value_12, &swf_u16_2, &data_186d2c, &swf_u16);
        value_13 = wide_2;
        if ((value_2 & 2) != 0)
            AT(uint16, value_13, 32) = read_swf_u16(&value_23);
        if ((value_2 & 4) != 0) {
            read_swf_matrix(&wide_2, &value_23);
            AT(uint64, value_13, 52) = wide_3;
            AT(uint128, value_13, 36) = wide_2;
        }
        if ((value_2 & 8) != 0) {
            value_14 = value_25 + 7;
            value_15 = (value_25 + 7) & 0xFFFFFFFFFFFFFFF8LL;
            value_25 = value_15;
            wide_2 = block_16bc10;
            wide_3 = 0;
            value_16 = value_14 >> 3;
            if (value_16 >= value_24) {
                value_26 = 0;
                value_27 = 1;
            } else {
                value_15 |= 1u;
                value_17 = AT(char, value_23, value_16) < 0;
                value_25 = value_15;
                value_27 = !value_17;
            }
            if (value_16 >= value_24) {
                value_26 = 0;
                value_19 = 1;
            } else {
                value_18 = AT(uint8, value_23, value_16);
                value_25 = value_15 + 1;
                value_19 = !_bittest(&value_18, ~(uint8)value_15++ & 7);
            }
            value_20 = 0;
            value_21 = 4;
            while (value_15 >> 3 < value_24) {
                value_22 = *(uint8 *)(value_23 + (value_15 >> 3));
                value_20 = _bittest(&value_22, ~(uint8)value_15++ & 7) + 2 * value_20;
                value_25 = value_15;
                if (!--value_21)
                    goto LABEL_43;
            }
            value_26 = 0;
            value_20 = 0;
        LABEL_43:
            if (!value_19) {
                for (i = 0; i != 4; ++i)
                    *((uint32 *)&wide_2 + i) = read_swf_signed_bits(&value_23, value_20);
            }
            if (!value_27) {
                for (j = 0; j != 4; ++j)
                    *((uint32 *)&wide_3 + j) = read_swf_signed_bits(&value_23, value_20);
            }
            wide_1 = wide_2;
            AT(uint128, value_13, 76) = wide_3;
            AT(uint128, value_13, 60) = wide_1;
        }
    }
    return arg_1 != 1;
}

// Finds or inserts a tree map entry keyed by id for placed characters.
int64 map_insert_placement_by_id(int64 arg_1, int64 arg_2, uint16 *pointer_1, int64 arg_3, uint16 **pointer_2) {
    int64 value_1, operator_new_2;
    uint16 value_2, value_3;
    char value_4;
    int64 *pointer_3;
    int64 *pointer_4;

    value_1 = AT(uint64, arg_2, 8);
    if (value_1) {
        value_2 = *pointer_1;
        while (1) {
            while (1) {
                pointer_3 = (int64 *)value_1;
                value_3 = AT(uint16, value_1, 28);
                if (value_2 >= value_3)
                    break;
                value_1 = *pointer_3;
                pointer_4 = pointer_3;
                if (!*pointer_3)
                    goto LABEL_10;
            }
            if (value_2 <= value_3)
                break;
            value_1 = pointer_3[1];
            if (!value_1) {
                pointer_4 = pointer_3 + 1;
                goto LABEL_10;
            }
        }
        value_4 = 0;
    } else {
        pointer_4 = (int64 *)(arg_2 + 8);
        pointer_3 = (int64 *)(arg_2 + 8);
    LABEL_10:
        operator_new_2 = operator_new(96);
        AT(uint16, operator_new_2, 28) = **pointer_2;
        AT(uint32, operator_new_2, 32) = 0;
        AT(uint128, operator_new_2, 36) = block_16c4f0;
        AT(uint64, operator_new_2, 52) = 0;
        AT(uint128, operator_new_2, 60) = block_16bc10;
        AT(uint128, operator_new_2, 76) = 0;
        tree_link_placement_node((int64 ***)arg_2, pointer_3, pointer_4, operator_new_2);
        value_4 = 1;
        pointer_3 = (int64 *)operator_new_2;
    }
    *(uint64 *)arg_1 = pointer_3;
    AT(uint8, arg_1, 8) = value_4;
    return arg_1;
}

// Finds or inserts a tree map entry keyed by a 16-bit font id.
int64 map_insert_font_by_id(int64 arg_1, int64 arg_2, uint16 *pointer_1, int64 arg_3, uint16 **pointer_2) {
    int64 value_1, operator_new_2;
    uint16 value_2, value_3;
    char value_4;
    int64 *pointer_3;
    int64 *pointer_4;

    value_1 = AT(uint64, arg_2, 8);
    if (value_1) {
        value_2 = *pointer_1;
        while (1) {
            while (1) {
                pointer_3 = (int64 *)value_1;
                value_3 = AT(uint16, value_1, 32);
                if (value_2 >= value_3)
                    break;
                value_1 = *pointer_3;
                pointer_4 = pointer_3;
                if (!*pointer_3)
                    goto LABEL_10;
            }
            if (value_2 <= value_3)
                break;
            value_1 = pointer_3[1];
            if (!value_1) {
                pointer_4 = pointer_3 + 1;
                goto LABEL_10;
            }
        }
        value_4 = 0;
    } else {
        pointer_4 = (int64 *)(arg_2 + 8);
        pointer_3 = (int64 *)(arg_2 + 8);
    LABEL_10:
        operator_new_2 = operator_new(64);
        AT(uint16, operator_new_2, 32) = **pointer_2;
        AT(uint128, operator_new_2, 40) = 0;
        AT(uint64, operator_new_2, 56) = 0;
        tree_link_font_node((int64 ***)arg_2, pointer_3, pointer_4, operator_new_2);
        value_4 = 1;
        pointer_3 = (int64 *)operator_new_2;
    }
    *(uint64 *)arg_1 = pointer_3;
    AT(uint8, arg_1, 8) = value_4;
    return arg_1;
}

// Finds or inserts a tree map entry keyed by a string.
int64 map_insert_name(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6) {
    int64 value_1;
    char value_2;
    int64 *map_find_name_slot_2;
    int64 buffer_1[3];
    int64 buffer_2[7];

    buffer_2[1] = arg_6;
    map_find_name_slot_2 = map_find_name_slot(arg_2, buffer_2, arg_3);
    value_1 = *map_find_name_slot_2;
    if (*map_find_name_slot_2) {
        value_2 = 0;
    } else {
        create_name_map_node(buffer_1, arg_2, arg_4, (int64 *)arg_5);
        tree_link_name_node((int64 ***)arg_2, buffer_2[0], map_find_name_slot_2, buffer_1[0]);
        value_1 = buffer_1[0];
        value_2 = 1;
    }
    *(uint64 *)arg_1 = value_1;
    AT(uint8, arg_1, 8) = value_2;
    return arg_1;
}

// Walks a string-keyed tree to find where a key belongs.
uint64 *map_find_name_slot(int64 arg_1, uint64 *pointer_1, int64 arg_2) {
    int64 value_2, value_3;
    uint64 *value_1;
    uint64 *pointer_2;
    uint8 *pointer_3;

    value_1 = (uint64 *)(arg_1 + 8);
    value_2 = AT(uint64, arg_1, 8);
    if (value_2) {
        value_3 = arg_1 + 16;
        do {
            pointer_2 = (uint64 *)value_2;
            pointer_3 = (uint8 *)(value_2 + 32);
            if (compare_strings_less(value_3, (uint8 *)arg_2, (uint8 *)(value_2 + 32))) {
                value_2 = *pointer_2;
                value_1 = pointer_2;
            } else {
                if (!compare_strings_less(value_3, pointer_3, (uint8 *)arg_2))
                    break;
                value_1 = pointer_2 + 1;
                value_2 = pointer_2[1];
            }
        } while (value_2);
    } else {
        pointer_2 = (uint64 *)(arg_1 + 8);
    }
    *pointer_1 = pointer_2;
    return value_1;
}

// Allocates a tree node holding a copy of a string key.
int64 create_name_map_node(int64 arg_1, int64 arg_2, int64 arg_3, int64 *pointer_1) {
    int64 operator_new_2, value_1;
    uint64 *pointer_2;

    operator_new_2 = operator_new(64);
    *(uint64 *)arg_1 = operator_new_2;
    AT(uint64, arg_1, 8) = arg_2 + 8;
    pointer_2 = (uint64 *)(operator_new_2 + 32);
    value_1 = *pointer_1;
    if ((*(uint8 *)*pointer_1 & 1) != 0) {
        basic_string_init(pointer_2, AT(uint64, value_1, 16), AT(uint64, value_1, 8));
    } else {
        AT(uint64, operator_new_2, 48) = AT(uint64, value_1, 16);
        *(uint128 *)pointer_2 = *(uint128 *)value_1;
    }
    AT(uint16, operator_new_2, 56) = 0;
    AT(uint8, arg_1, 16) = 1;
    return arg_1;
}

// Appends an 88-byte record to a list, growing it when full.
int64 vector_push_back_glyph_font(int64 *pointer_1, int64 arg_1) {
    int64 value_1, result, value_4, value_6, value_9, array_88b, value_10, array_88b_2, array_88b_3, value_11, value_12, value_13;
    uint64 value_2, value_3, value_5, value_7, value_8;
    int64 *pointer_2;
    int64 *pointer_3;

    value_1 = arg_1;
    value_2 = pointer_1[1];
    value_3 = pointer_1[2];
    pointer_2 = pointer_1 + 2;
    if (value_2 >= value_3) {
        value_5 = 0x2E8BA2E8BA2E8BALL;
        value_6 = 0x2E8BA2E8BA2E8BA3LL * ((int64)(value_2 - *pointer_1) >> 3);
        value_7 = value_6 + 1;
        if ((uint64)(value_6 + 1) > 0x2E8BA2E8BA2E8BALL) {
            throw_vector_length_error_88b();
            __debugbreak();
        }
        value_8 = 0x2E8BA2E8BA2E8BA3LL * ((int64)(value_3 - *pointer_1) >> 3);
        if (2 * value_8 > value_7)
            value_7 = 2 * value_8;
        if (value_8 < 0x1745D1745D1745DLL)
            value_5 = value_7;
        pointer_3 = pointer_1 + 2;
        if (value_5) {
            value_9 = value_1;
            array_88b = allocate_array_88b(pointer_2, value_5);
            value_1 = value_9;
            array_88b_2 = array_88b;
        } else {
            array_88b_2 = 0;
            value_10 = 0;
        }
        array_88b_3 = array_88b_2;
        value_11 = 88 * value_6 + array_88b_2;
        value_13 = array_88b_2 + 88 * value_10;
        move_construct_record_88b(pointer_2, value_11, value_1);
        value_12 = value_11 + 88;
        relocate_records_88b(pointer_1, &array_88b_3);
        value_4 = pointer_1[1];
        result = destroy_split_buffer_88b(&array_88b_3);
    } else {
        result = move_construct_record_88b((int64)(pointer_1 + 2), value_2, arg_1);
        value_4 = value_2 + 88;
    }
    pointer_1[1] = value_4;
    return result;
}

// Moves an 88-byte font record into new storage.
int64 move_construct_record_88b(int64 arg_1, int64 arg_2, int64 arg_3) {
    int64 result;

    *(uint128 *)arg_2 = 0;
    result = 0;
    AT(uint64, arg_2, 16) = 0;
    *(uint128 *)arg_2 = *(uint128 *)arg_3;
    AT(uint64, arg_2, 16) = AT(uint64, arg_3, 16);
    AT(uint64, arg_3, 16) = 0;
    *(uint128 *)arg_3 = 0;
    AT(uint64, arg_2, 40) = 0;
    AT(uint128, arg_2, 24) = 0;
    AT(uint128, arg_2, 24) = AT(uint128, arg_3, 24);
    AT(uint64, arg_2, 40) = AT(uint64, arg_3, 40);
    AT(uint64, arg_3, 40) = 0;
    AT(uint128, arg_3, 24) = 0;
    AT(uint64, arg_2, 64) = 0;
    AT(uint128, arg_2, 48) = 0;
    AT(uint128, arg_2, 48) = AT(uint128, arg_3, 48);
    AT(uint64, arg_2, 64) = AT(uint64, arg_3, 64);
    AT(uint64, arg_3, 64) = 0;
    AT(uint128, arg_3, 48) = 0;
    AT(uint128, arg_2, 72) = AT(uint128, arg_3, 72);
    return result;
}

// Moves all 88-byte records into a new buffer and swaps pointers.
int64 relocate_records_88b(int64 *pointer_1, uint64 *pointer_2) {
    int64 value_1, value_2, value_3, value_4, value_5, value_6, result;

    value_1 = *pointer_1;
    value_2 = pointer_1[1];
    value_3 = pointer_2[1];
    if (value_2 != *pointer_1) {
        do {
            value_3 -= 88;
            value_2 -= 88;
            move_construct_record_88b((int64)(pointer_1 + 2), value_3, value_2);
        } while (value_2 != value_1);
    }
    pointer_2[1] = value_3;
    value_4 = *pointer_1;
    *pointer_1 = value_3;
    pointer_2[1] = value_4;
    value_5 = pointer_1[1];
    pointer_1[1] = pointer_2[2];
    pointer_2[2] = value_5;
    value_6 = pointer_1[2];
    pointer_1[2] = pointer_2[3];
    pointer_2[3] = value_6;
    result = pointer_2[1];
    *pointer_2 = result;
    return result;
}

// Destroys the records of a temporary buffer and frees it.
int64 destroy_split_buffer_88b(uint64 *pointer_1) {
    int64 result;

    result = destroy_buffer_items_88b(pointer_1);
    if (*pointer_1)
        return operator_delete();
    return result;
}

// Destroys 88-byte records from the end of a temporary buffer.
int64 destroy_buffer_items_88b(uint64 *pointer_1) {
    int64 value_1, i, value_2, result;
    int64 *pointer_2;

    value_1 = pointer_1[1];
    for (i = pointer_1[2]; i != value_1; i = pointer_1[2]) {
        value_2 = pointer_1[4];
        pointer_2 = (int64 *)(i - 88);
        pointer_1[2] = pointer_2;
        result = destroy_font_face_record(value_2, pointer_2);
    }
    return result;
}

// Frees the three lists of one 88-byte record.
int64 destroy_font_face_record(int64 arg_1, int64 *pointer_1) {
    int64 value_1, result, value_2;

    value_1 = pointer_1[6];
    if (value_1) {
        pointer_1[7] = value_1;
        result = operator_delete();
    }
    value_2 = pointer_1[3];
    if (value_2) {
        pointer_1[4] = value_2;
        result = operator_delete();
    }
    if (*pointer_1) {
        pointer_1[1] = *pointer_1;
        return operator_delete();
    }
    return result;
}

// Moves a 112-byte font record into new storage.
int64 move_construct_font_record(int64 arg_1, int64 arg_2, int64 arg_3) {
    int64 result;

    AT(uint64, arg_2, 16) = AT(uint64, arg_3, 16);
    *(uint128 *)arg_2 = *(uint128 *)arg_3;
    result = 0;
    AT(uint64, arg_3, 16) = 0;
    *(uint128 *)arg_3 = 0;
    AT(uint64, arg_2, 24) = AT(uint64, arg_3, 24);
    AT(uint32, arg_2, 32) = AT(uint32, arg_3, 32);
    AT(uint128, arg_2, 40) = 0;
    AT(uint64, arg_2, 56) = 0;
    AT(uint128, arg_2, 40) = AT(uint128, arg_3, 40);
    AT(uint64, arg_2, 56) = AT(uint64, arg_3, 56);
    AT(uint64, arg_3, 56) = 0;
    AT(uint128, arg_3, 40) = 0;
    AT(uint64, arg_2, 80) = 0;
    AT(uint128, arg_2, 64) = 0;
    AT(uint128, arg_2, 64) = AT(uint128, arg_3, 64);
    AT(uint64, arg_2, 80) = AT(uint64, arg_3, 80);
    AT(uint64, arg_3, 80) = 0;
    AT(uint128, arg_3, 64) = 0;
    AT(uint64, arg_2, 104) = 0;
    AT(uint128, arg_2, 88) = 0;
    AT(uint128, arg_2, 88) = AT(uint128, arg_3, 88);
    AT(uint64, arg_2, 104) = AT(uint64, arg_3, 104);
    AT(uint64, arg_3, 104) = 0;
    AT(uint128, arg_3, 88) = 0;
    return result;
}

// Moves all 112-byte records into a new buffer and swaps pointers.
int64 relocate_font_records(int64 *pointer_1, uint64 *pointer_2) {
    int64 value_1, value_2, value_3, value_4, value_5, value_6, result;

    value_1 = *pointer_1;
    value_2 = pointer_1[1];
    value_3 = pointer_2[1];
    if (value_2 != *pointer_1) {
        do {
            value_3 -= 112;
            value_2 -= 112;
            move_construct_font_record((int64)(pointer_1 + 2), value_3, value_2);
        } while (value_2 != value_1);
    }
    pointer_2[1] = value_3;
    value_4 = *pointer_1;
    *pointer_1 = value_3;
    pointer_2[1] = value_4;
    value_5 = pointer_1[1];
    pointer_1[1] = pointer_2[2];
    pointer_2[2] = value_5;
    value_6 = pointer_1[2];
    pointer_1[2] = pointer_2[3];
    pointer_2[3] = value_6;
    result = pointer_2[1];
    *pointer_2 = result;
    return result;
}

// Destroys the records of a temporary font buffer and frees it.
int64 destroy_split_buffer_fonts(uint64 *pointer_1) {
    int64 result;

    result = destroy_buffer_font_items(pointer_1);
    if (*pointer_1)
        return operator_delete();
    return result;
}

// Destroys 112-byte records from the end of a temporary buffer.
int64 destroy_buffer_font_items(uint64 *pointer_1) {
    int64 value_1, i, value_2, value_3, result;

    value_1 = pointer_1[1];
    for (i = pointer_1[2]; i != value_1; i = pointer_1[2]) {
        value_2 = pointer_1[4];
        value_3 = i - 112;
        pointer_1[2] = value_3;
        result = destroy_font_record(value_2, value_3);
    }
    return result;
}

// Frees a font record's lists, faces and name. Careful: this C does not know where the original gets rax from;
// the ELF uses the exact code.
int64 destroy_font_record(int64 arg_1, int64 arg_2) {
    int64 value_1, value_2, result;
    int64 *pointer_1;

    value_1 = AT(uint64, arg_2, 88);
    if (value_1) {
        AT(uint64, arg_2, 96) = value_1;
        operator_delete();
    }
    value_2 = AT(uint64, arg_2, 64);
    if (value_2) {
        AT(uint64, arg_2, 72) = value_2;
        operator_delete();
    }
    pointer_1 = (int64 *)(arg_2 + 40);
    result = destroy_face_list(&pointer_1);
    if ((*(uint8 *)arg_2 & 1) != 0)
        return operator_delete();
    return result;
}

// Destroys every face in a list and frees the list.
int64 destroy_face_list(int64 **pointer_1) {
    int64 value_1, result;
    int64 *pointer_2;
    int64 *i;

    pointer_2 = *pointer_1;
    value_1 = **pointer_1;
    if (value_1) {
        for (i = (int64 *)pointer_2[1]; i != (int64 *)value_1; destroy_font_face_record((int64)(pointer_2 + 2), i))
            i -= 11;
        pointer_2[1] = value_1;
        return operator_delete();
    }
    return result;
}

// Combines two 2D transformation matrices.
int64 multiply_affine_matrices(int64 arg_1, int64 arg_2, uint64 *pointer_1) {
    int64 result;
    Vec128 vector_1, vector_2, vector_3, vector_4;

    result = arg_1;
    vector_1 = (Vec128)*pointer_1;
    vector_2 = (Vec128)pointer_1[1];
    vector_3 = (Vec128)AT(uint32, arg_2, 20);
    vector_4 = (Vec128)AT(uint32, arg_2, 16);
    *(Vec128 *)arg_1 = mm_add_ps(
        mm_mul_ps(mm_shuffle_ps(*(Vec128 *)arg_2, (Vec128)AT(uint32, arg_2, 8), 0), (Vec128)mm_movedup_pd((Vec128)vector_1)),
        mm_mul_ps(mm_shuffle_ps(AT(Vec128, arg_2, 4), (Vec128)AT(uint32, arg_2, 12), 0), (Vec128)mm_movedup_pd((Vec128)vector_2)));
    mm_storel_ps((double *)(arg_1 + 16), mm_add_ps((Vec128)pointer_1[2], mm_add_ps(mm_mul_ps(mm_moveldup_ps(vector_4), vector_1),
                                                                                   mm_mul_ps(mm_moveldup_ps(vector_3), vector_2))));
    return result;
}

// Applies multiply and add terms to a color with 8-bit fixed point.
uint128 *apply_color_transform(uint128 *pointer_1, const Vec128 *pointer_2, const Vec128 *pointer_3) {
    Vec128 vector_1, vector_2, vector_3;
    uint128 *result;

    result = pointer_1;
    *pointer_1 = block_16bc10;
    pointer_1[1] = 0;
    vector_1 = mm_loadu_si128(pointer_3);
    vector_2 = mm_mullo_epi32(mm_loadu_si128(pointer_2), vector_1);
    *pointer_1 = AS(uint128, mm_srai_epi32(mm_add_epi32(mm_srli_epi32(mm_srai_epi32(vector_2, 0x1Fu), 0x18u), vector_2), 8u));
    vector_3 = mm_mullo_epi32(mm_loadu_si128(pointer_2 + 1), vector_1);
    pointer_1[1] =
        AS(uint128, mm_add_epi32(mm_loadu_si128(pointer_3 + 1),
                                 mm_srai_epi32(mm_add_epi32(mm_srli_epi32(mm_srai_epi32(vector_3, 0x1Fu), 0x18u), vector_3), 8u)));
    return result;
}

extern _UNKNOWN inside_4cb42;

// Moves 64-byte records to a new buffer unless the list is empty. Careful: it goes on inside of another
// function, and this C does not show what it hands over; the ELF uses the exact code.
int64 relocate_records_64b_checked(uint64 *pointer_1, int64 arg_1) {
    int64 value_1;

    value_1 = pointer_1[1];
    if (value_1 == *pointer_1)
        continue_at(inside_4cb42);
    return relocate_records_64b(pointer_1, (uint64 *)arg_1, value_1, AT(uint64, arg_1, 8));
}

// Moves all 64-byte records into a new buffer and swaps pointers. Careful: this C does not know where the
// original gets rax from; the ELF uses the exact code.
int64 relocate_records_64b(int64 *pointer_1, uint64 *pointer_2, int64 arg_1, int64 arg_2) {
    int64 value_1, value_2, value_3, value_4, value_5, result;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    do {
        value_2 = arg_2 - 64;
        *(uint64 *)(arg_2 - 48) = *(uint64 *)(arg_1 - 48);
        *(uint128 *)(arg_2 - 64) = *(uint128 *)(arg_1 - 64);
        *(uint128 *)(arg_1 - 64) = 0;
        *(uint64 *)(arg_1 - 48) = 0;
        *(uint64 *)(arg_2 - 24) = 0;
        *(uint128 *)(arg_2 - 40) = 0;
        *(uint128 *)(arg_2 - 40) = *(uint128 *)(arg_1 - 40);
        *(uint64 *)(arg_2 - 24) = *(uint64 *)(arg_1 - 24);
        *(uint64 *)(arg_1 - 24) = 0;
        *(uint128 *)(arg_1 - 40) = 0;
        *(uint128 *)(arg_2 - 16) = *(uint128 *)(arg_1 - 16);
        arg_2 -= 64;
        arg_1 -= 64;
    } while (arg_1 != value_1);
    pointer_2[1] = value_2;
    value_3 = *pointer_1;
    *pointer_1 = value_2;
    pointer_2[1] = value_3;
    value_4 = pointer_1[1];
    pointer_1[1] = pointer_2[2];
    pointer_2[2] = value_4;
    value_5 = pointer_1[2];
    pointer_1[2] = pointer_2[3];
    pointer_2[3] = value_5;
    result = pointer_2[1];
    *pointer_2 = result;
    return result;
}

// Destroys the records of a temporary buffer and frees it.
int64 destroy_split_buffer_64b(uint64 *pointer_1) {
    int64 result;

    result = destroy_buffer_items_64b(pointer_1);
    if (*pointer_1)
        return operator_delete();
    return result;
}

// Destroys 64-byte records from the end of a temporary buffer.
int64 destroy_buffer_items_64b(uint64 *pointer_1) {
    int64 value_1, i, value_2, value_3, result;

    value_1 = pointer_1[1];
    for (i = pointer_1[2]; i != value_1; i = pointer_1[2]) {
        value_2 = pointer_1[4];
        value_3 = i - 64;
        pointer_1[2] = value_3;
        result = destroy_named_shape_record(value_2, value_3);
    }
    return result;
}

// Frees a record's list and name string.
int64 destroy_named_shape_record(int64 arg_1, int64 arg_2) {
    int64 value_1, result;

    value_1 = AT(uint64, arg_2, 24);
    if (value_1) {
        AT(uint64, arg_2, 32) = value_1;
        result = operator_delete();
    }
    if ((*(uint8 *)arg_2 & 1) != 0)
        return operator_delete();
    return result;
}

// Introsort of 64-byte records ordered by their name strings.
uint8 **sort_named_records(uint8 *pointer_1, uint8 *pointer_2, uint8 *pointer_3, int arg_1) {
    int64 value_1, value_8, value_26, value_27, value_43, value_44, value_53, value_56, value_68, value_69, value_70, value_78, value_80,
        value_81;
    int64 value_82, value_83, value_84, value_90, value_100, value_101, value_102, value_108, value_110, value_114, value_116, value_117;
    uint64 value_2, value_3, value_5, value_7, value_10, value_12, value_14, value_17, value_19, value_21, value_24, value_28, value_29,
        value_31;
    uint64 value_33, value_34, value_36, value_38, value_40, value_42, value_45, value_47, value_48, value_50, value_52, value_54, value_58,
        value_60;
    uint64 value_63, value_64, value_65, value_67, value_71, value_73, value_75, value_76, value_79, value_85, value_87, value_91, value_92,
        value_93;
    uint64 value_96, value_97, value_98, value_104, value_106, value_109, value_111;
    uint32 value_4, value_9, value_13, value_16, value_20, value_23, value_46, value_49, value_59, value_72, value_86, value_105;
    int memcmp_2, memcmp_3, memcmp_4, memcmp_5, memcmp_6, memcmp_7, memcmp_8, memcmp_9, memcmp_10, memcmp_11, memcmp_12, memcmp_13,
        memcmp_14, memcmp_15;
    int memcmp_16, memcmp_17, memcmp_18, memcmp_19, memcmp_20, memcmp_21, memcmp_22, memcmp_23, memcmp_24;
    bool value_6, value_11, value_15, value_18, value_22, value_25, value_30, value_32, value_35, value_37, value_39, value_41, value_51,
        value_55;
    bool value_62, value_66, value_74, value_77, value_88, value_94, value_95, value_99, value_103, value_107, value_112;
    char insertion_sort_named_records_2, value_89, value_113;
    int64 value_57, value_115;
    uint8 value_61, value_118, value_119;
    int128 wide_1, wide_2, wide_3, wide_4;
    Vec128 vector_1, vector_2, vector_3;
    uint8 *pointer_4;
    uint8 *pointer_5;
    uint8 **result;
    uint8 *pointer_6;
    uint8 *pointer_7;
    uint8 *pointer_8;
    char *text_1;
    uint8 *pointer_9;
    uint8 *pointer_10;
    uint8 *pointer_11;
    uint8 *pointer_12;
    uint8 *pointer_13;
    uint8 *pointer_14;
    uint8 *pointer_15;
    uint8 *pointer_16;
    uint8 *pointer_17;
    uint8 *pointer_18;
    uint8 *pointer_19;
    uint8 *pointer_20;
    uint8 **pointer_21;
    int64 *pointer_22;
    uint8 *pointer_23;
    int64 *pointer_24;
    uint8 *pointer_25;
    uint8 *pointer_26;
    uint8 *pointer_27;
    int64 *pointer_28;
    uint8 **pointer_29;
    uint8 **pointer_30;
    uint8 *pointer_31;
    uint8 *pointer_32;
    uint8 *pointer_33;
    uint8 *pointer_34;
    uint8 *pointer_35;
    uint8 *pointer_36;
    uint8 *pointer_37;
    uint8 *pointer_38;
    uint128 *pointer_39;
    uint8 *pointer_40;
    uint8 *pointer_41;
    uint8 *pointer_42;
    uint8 *pointer_43;
    uint8 *pointer_44;
    uint8 *pointer_45;
    uint8 *pointer_46;
    uint8 *pointer_47;
    uint8 **pointer_48;
    uint8 **pointer_49;
    uint8 *pointer_50;
    int64 *pointer_51;
    uint8 buffer_1[14];
    int64 *pointer_52;
    uint8 *pointer_53;
    int64 *pointer_54;
    uint8 *pointer_55;
    char *text_2;
    uint8 *pointer_56;

    LOW32(value_117) = arg_1;
    pointer_4 = pointer_2;
    pointer_5 = pointer_1;
    result = (uint8 **)&text_2;
    text_2 = (char *)pointer_1;
    pointer_55 = pointer_2;
    while (2) {
        value_1 = (pointer_4 - pointer_5) >> 6;
        switch (value_1) {
        case 0LL:
        case 1LL:
            return result;
        case 2LL:
            pointer_55 = pointer_4 - 64;
            value_45 = *pointer_5 >> 1;
            if ((*pointer_5 & 1) != 0)
                value_45 = *((uint64 *)pointer_5 + 1);
            value_46 = *(pointer_4 - 64);
            if ((value_46 & 1) != 0)
                value_47 = *((uint64 *)pointer_4 - 7);
            else
                value_47 = value_46 >> 1;
            result = (uint8 **)memcmp();
            value_103 = (int)result < 0;
            if (!(uint32)result)
                value_103 = value_47 < value_45;
            if (value_103)
                return (uint8 **)swap_named_records(&text_2, (int64 *)&pointer_55);
            return result;
        case 3LL:
            pointer_55 = pointer_4 - 64;
            return (uint8 **)sort_three_named_records(pointer_5, pointer_5 + 64, pointer_4 - 64);
        case 4LL:
            pointer_55 = pointer_4 - 64;
            return (uint8 **)sort_four_named_records(pointer_5, pointer_5 + 64, pointer_5 + 128, pointer_4 - 64);
        case 5LL:
            pointer_55 = pointer_4 - 64;
            return (uint8 **)sort_five_named_records(pointer_5, pointer_5 + 64, pointer_5 + 128, pointer_5 + 192, pointer_4 - 64);
        default:
            value_116 = (pointer_4 - pointer_5) >> 6;
            if (value_1 <= 23) {
                if ((value_117 & 1) != 0) {
                    if (pointer_5 != pointer_4) {
                        result = (uint8 **)(pointer_5 + 64);
                        if (pointer_5 + 64 != pointer_4) {
                            pointer_56 = 0;
                            pointer_41 = pointer_5;
                            pointer_49 = (uint8 **)pointer_4;
                            do {
                                value_104 = *pointer_41 >> 1;
                                if ((*pointer_41 & 1) != 0)
                                    value_104 = *((uint64 *)pointer_41 + 1);
                                value_117 = (int64)result;
                                value_105 = pointer_41[64];
                                if ((value_105 & 1) != 0)
                                    value_106 = *((uint64 *)pointer_41 + 9);
                                else
                                    value_106 = value_105 >> 1;
                                memcmp_23 = memcmp();
                                value_107 = memcmp_23 < 0;
                                if (!memcmp_23)
                                    value_107 = value_106 < value_104;
                                if (value_107) {
                                    value_108 = value_117;
                                    pointer_53 = *(uint8 **)(value_117 + 16);
                                    wide_3 = *(uint128 *)value_117;
                                    *(uint128 *)value_117 = 0;
                                    AT(uint64, value_108, 16) = 0;
                                    vector_3 = AT(Vec128, pointer_41, 88);
                                    pointer_54 = (int64 *)*((uint64 *)pointer_41 + 13);
                                    *((uint64 *)pointer_41 + 13) = 0;
                                    AT(uint128, pointer_41, 88) = 0;
                                    wide_4 = *((uint128 *)pointer_41 + 7);
                                    if ((wide_3 & 1) != 0) {
                                        value_109 = *((uint64 *)&wide_3 + 1);
                                        pointer_42 = pointer_53;
                                    } else {
                                        value_109 = (uint8)wide_3 >> 1;
                                        pointer_42 = (uint8 *)&wide_3 + 1;
                                    }
                                    value_116 = (int64)pointer_42;
                                    pointer_43 = pointer_56;
                                    while (1) {
                                        pointer_44 = pointer_43;
                                        if ((pointer_43[(uint64)pointer_5 + 64] & 1) != 0)
                                            operator_delete();
                                        value_110 = (int64)&pointer_44[(uint64)pointer_5 + 64];
                                        AT(uint64, value_110, 16) = *(uint64 *)&pointer_44[(uint64)pointer_5 + 16];
                                        *(uint128 *)value_110 = *(uint128 *)&pointer_44[(uint64)pointer_5];
                                        *(uint16 *)(value_110 - 64) = 0;
                                        pointer_45 = &pointer_44[(uint64)pointer_5 + 24];
                                        move_assign_vector_in_sort((int64 *)&pointer_44[(uint64)pointer_5 + 88], pointer_45);
                                        *(uint128 *)&pointer_44[(uint64)pointer_5 + 112] = *(uint128 *)&pointer_44[(uint64)pointer_5 + 48];
                                        if (!pointer_44)
                                            break;
                                        value_111 = pointer_44[(uint64)pointer_5 - 64] >> 1;
                                        if ((pointer_44[(uint64)pointer_5 - 64] & 1) != 0)
                                            value_111 = *(uint64 *)&pointer_44[(uint64)pointer_5 - 56];
                                        memcmp_24 = memcmp();
                                        value_112 = value_109 < value_111;
                                        if (memcmp_24)
                                            value_112 = memcmp_24 < 0;
                                        pointer_43 = pointer_44 - 64;
                                        if (!value_112) {
                                            pointer_46 = &pointer_44[(uint64)pointer_5];
                                            goto LABEL_314;
                                        }
                                    }
                                    pointer_46 = pointer_5;
                                LABEL_314:
                                    pointer_4 = (uint8 *)pointer_49;
                                    if ((*pointer_46 & 1) != 0)
                                        operator_delete();
                                    *((uint64 *)pointer_46 + 2) = pointer_53;
                                    *(uint128 *)pointer_46 = wide_3;
                                    LOW16(wide_3) = 0;
                                    if (*(uint64 *)pointer_45) {
                                        *((uint64 *)pointer_46 + 4) = *(uint64 *)pointer_45;
                                        operator_delete();
                                        *(uint128 *)pointer_45 = 0;
                                        *(uint64 *)&pointer_44[(uint64)pointer_5 + 40] = 0;
                                    }
                                    *(uint64 *)pointer_45 = vector_3.m128_u64[0];
                                    *((uint64 *)pointer_46 + 4) = vector_3.m128_u64[1];
                                    *((uint64 *)pointer_46 + 5) = pointer_54;
                                    *(uint128 *)&pointer_44[(uint64)pointer_5 + 48] = wide_4;
                                }
                                pointer_41 = (uint8 *)value_117;
                                result = (uint8 **)(value_117 + 64);
                                pointer_56 += 64;
                            } while ((uint8 *)(value_117 + 64) != pointer_4);
                        }
                    }
                } else if (pointer_5 != pointer_4) {
                    result = (uint8 **)(pointer_5 + 64);
                    if (pointer_5 + 64 != pointer_4) {
                        pointer_20 = pointer_5 + 24;
                        pointer_49 = (uint8 **)pointer_4;
                        do {
                            value_48 = *pointer_5 >> 1;
                            if ((*pointer_5 & 1) != 0)
                                value_48 = *((uint64 *)pointer_5 + 1);
                            pointer_21 = result;
                            value_49 = pointer_5[64];
                            if ((value_49 & 1) != 0)
                                value_50 = *((uint64 *)pointer_5 + 9);
                            else
                                value_50 = value_49 >> 1;
                            memcmp_14 = memcmp();
                            value_51 = memcmp_14 < 0;
                            if (!memcmp_14)
                                value_51 = value_50 < value_48;
                            if (value_51) {
                                pointer_53 = pointer_21[2];
                                wide_3 = *(uint128 *)pointer_21;
                                *(uint128 *)pointer_21 = 0;
                                pointer_21[2] = 0;
                                vector_3 = AT(Vec128, pointer_5, 88);
                                pointer_54 = (int64 *)*((uint64 *)pointer_5 + 13);
                                *((uint64 *)pointer_5 + 13) = 0;
                                AT(uint128, pointer_5, 88) = 0;
                                wide_4 = *((uint128 *)pointer_5 + 7);
                                value_116 = (int64)pointer_21;
                                if ((wide_3 & 1) != 0)
                                    value_52 = *((uint64 *)&wide_3 + 1);
                                else
                                    value_52 = (uint8)wide_3 >> 1;
                                value_53 = (int64)pointer_20;
                                do {
                                    if ((AT(uint8, value_53, 40) & 1) != 0)
                                        operator_delete();
                                    AT(uint64, value_53, 56) = *(uint64 *)(value_53 - 24 + 16);
                                    AT(uint128, value_53, 40) = *(uint128 *)(value_53 - 24);
                                    *(uint16 *)(value_53 - 24) = 0;
                                    move_assign_vector_in_sort((int64 *)(value_53 + 64), value_53);
                                    AT(uint128, value_53, 88) = AT(uint128, value_53, 24);
                                    value_54 = *(uint8 *)(value_53 - 88) >> 1;
                                    if ((*(uint8 *)(value_53 - 88) & 1) != 0)
                                        value_54 = *(uint64 *)(value_53 - 80);
                                    memcmp_15 = memcmp();
                                    value_55 = value_52 < value_54;
                                    if (memcmp_15)
                                        value_55 = memcmp_15 < 0;
                                    value_53 -= 64;
                                } while (value_55);
                                if ((AT(uint8, value_53, 40) & 1) != 0)
                                    operator_delete();
                                AT(uint64, value_53, 56) = pointer_53;
                                AT(uint128, value_53, 40) = wide_3;
                                LOW16(wide_3) = 0;
                                value_56 = AT(uint64, value_53, 64);
                                if (value_56) {
                                    AT(uint64, value_53, 72) = value_56;
                                    operator_delete();
                                    AT(uint128, value_53, 64) = 0;
                                    AT(uint64, value_53, 80) = 0;
                                }
                                AT(Vec128, value_53, 64) = vector_3;
                                AT(uint64, value_53, 80) = pointer_54;
                                AT(uint128, value_53, 88) = wide_4;
                                pointer_21 = (uint8 **)value_116;
                            }
                            result = pointer_21 + 8;
                            pointer_20 += 64;
                            pointer_5 = (uint8 *)pointer_21;
                        } while (pointer_21 + 8 != pointer_49);
                    }
                }
                return result;
            }
            value_94 = pointer_3 == 0;
            pointer_6 = pointer_3 - 1;
            if (value_94) {
                result = (uint8 **)value_116;
                if (pointer_5 == pointer_4)
                    return result;
                pointer_49 = (uint8 **)pointer_4;
                value_57 = (uint64)(value_116 - 2) >> 1;
                pointer_56 = (uint8 *)value_57;
                do {
                    if ((int64)pointer_56 >= value_57) {
                        pointer_22 = (int64 *)&pointer_5[128 * value_57 + 64];
                        value_115 = value_57;
                        value_117 = 2 * value_57 + 1;
                        if (2 * value_57 + 2 >= value_116) {
                            value_61 = *(uint8 *)pointer_22;
                        } else {
                            value_58 = *((uint8 *)pointer_22 + 64) >> 1;
                            value_113 = *((uint8 *)pointer_22 + 64);
                            if ((value_113 & 1) != 0)
                                value_58 = pointer_22[9];
                            value_59 = *(uint8 *)pointer_22;
                            vector_2.m128_u64[0] = 2 * value_57 + 2;
                            if ((value_59 & 1) != 0)
                                value_60 = pointer_22[1];
                            else
                                value_60 = value_59 >> 1;
                            pointer_52 = pointer_22 + 8;
                            memcmp_16 = memcmp();
                            value_62 = memcmp_16 < 0;
                            if (!memcmp_16)
                                value_62 = value_60 < value_58;
                            if (value_62) {
                                LOW8(value_59) = value_113;
                                pointer_22 = pointer_52;
                            }
                            value_63 = value_117;
                            if (value_62)
                                value_63 = vector_2.m128_u64[0];
                            value_117 = value_63;
                            value_57 = value_115;
                            value_61 = value_59;
                        }
                        pointer_23 = &pointer_5[64 * value_57];
                        value_64 = *pointer_23 >> 1;
                        if ((*pointer_23 & 1) != 0)
                            value_64 = *((uint64 *)pointer_23 + 1);
                        vector_2.m128_u64[0] = value_57 << 6;
                        if ((value_61 & 1) != 0)
                            value_65 = pointer_22[1];
                        else
                            value_65 = value_61 >> 1;
                        memcmp_17 = memcmp();
                        value_66 = memcmp_17 < 0;
                        if (!memcmp_17)
                            value_66 = value_65 < value_64;
                        value_57 = value_115;
                        if (!value_66) {
                            pointer_53 = (uint8 *)*((uint64 *)pointer_23 + 2);
                            wide_3 = *(uint128 *)pointer_23;
                            *(uint128 *)pointer_23 = 0;
                            *((uint64 *)pointer_23 + 2) = 0;
                            value_67 = vector_2.m128_u64[0];
                            vector_3 = *(Vec128 *)&pointer_5[vector_2.m128_u64[0] + 24];
                            pointer_54 = *(int64 **)&pointer_5[vector_2.m128_u64[0] + 40];
                            *(uint64 *)&pointer_5[vector_2.m128_u64[0] + 40] = 0;
                            *(uint128 *)&pointer_5[value_67 + 24] = 0;
                            wide_4 = *(uint128 *)&pointer_5[value_67 + 48];
                            value_68 = value_117;
                            do {
                                value_69 = (int64)pointer_22;
                                if ((*pointer_23 & 1) != 0)
                                    operator_delete();
                                *((uint64 *)pointer_23 + 2) = pointer_22[2];
                                *(uint128 *)pointer_23 = *(uint128 *)pointer_22;
                                *(uint16 *)pointer_22 = 0;
                                vector_2.m128_u64[0] = (uint64)(pointer_22 + 3);
                                move_assign_vector_in_sort((int64 *)pointer_23 + 3, (int64)(pointer_22 + 3));
                                *((uint128 *)pointer_23 + 3) = *((uint128 *)pointer_22 + 3);
                                if ((int64)pointer_56 < value_68)
                                    break;
                                value_70 = 2 * value_68 + 1;
                                pointer_22 = (int64 *)&pointer_5[64 * value_70];
                                pointer_24 = (int64 *)(2 * value_68 + 2);
                                value_117 = value_69;
                                if ((int64)pointer_24 >= value_116) {
                                    LOW8(value_72) = *(uint8 *)pointer_22;
                                    value_68 = 2 * value_68 + 1;
                                } else {
                                    value_71 = *((uint8 *)pointer_22 + 64) >> 1;
                                    LOW32(pointer_50) = *((uint8 *)pointer_22 + 64);
                                    if (((uint8)pointer_50 & 1) != 0)
                                        value_71 = pointer_22[9];
                                    value_72 = *(uint8 *)pointer_22;
                                    value_114 = value_70;
                                    pointer_52 = pointer_24;
                                    if ((value_72 & 1) != 0)
                                        value_73 = pointer_22[1];
                                    else
                                        value_73 = value_72 >> 1;
                                    pointer_51 = pointer_22 + 8;
                                    memcmp_18 = memcmp();
                                    value_74 = memcmp_18 < 0;
                                    if (!memcmp_18)
                                        value_74 = value_73 < value_71;
                                    if (value_74) {
                                        LOW8(value_72) = (uint8)pointer_50;
                                        pointer_22 = pointer_51;
                                    }
                                    value_68 = value_114;
                                    if (value_74)
                                        value_68 = (int64)pointer_52;
                                }
                                value_75 = (uint8)wide_3 >> 1;
                                if ((wide_3 & 1) != 0)
                                    value_75 = *((uint64 *)&wide_3 + 1);
                                if ((value_72 & 1) != 0)
                                    value_76 = pointer_22[1];
                                else
                                    value_76 = (uint8)value_72 >> 1;
                                memcmp_19 = memcmp();
                                value_77 = value_76 < value_75;
                                if (memcmp_19)
                                    value_77 = memcmp_19 < 0;
                                value_69 = value_117;
                                pointer_23 = (uint8 *)value_117;
                            } while (!value_77);
                            if ((*(uint8 *)value_69 & 1) != 0)
                                operator_delete();
                            AT(uint64, value_69, 16) = pointer_53;
                            *(uint128 *)value_69 = wide_3;
                            value_78 = AT(uint64, value_69, 24);
                            if (value_78) {
                                AT(uint64, value_69, 32) = value_78;
                                operator_delete();
                                value_79 = vector_2.m128_u64[0];
                                *(uint128 *)vector_2.m128_u64[0] = 0;
                                AT(uint64, value_79, 16) = 0;
                            }
                            AT(Vec128, value_69, 24) = vector_3;
                            AT(uint64, value_69, 40) = pointer_54;
                            AT(uint128, value_69, 48) = wide_4;
                            value_57 = value_115;
                        }
                    }
                    value_94 = value_57-- == 0;
                } while (!value_94);
                result = pointer_49;
                value_80 = value_116;
                while (1) {
                    pointer_48 = result;
                    value_119 = *pointer_5;
                    value_118 = pointer_5[1];
                    value_81 = AT(uint64, pointer_5, 2);
                    *(uint64 *)&buffer_1[6] = *((uint64 *)pointer_5 + 1);
                    *(uint64 *)buffer_1 = value_81;
                    pointer_47 = (uint8 *)*((uint64 *)pointer_5 + 2);
                    pointer_52 = (int64 *)*((uint64 *)pointer_5 + 3);
                    *(uint128 *)pointer_5 = 0;
                    *((uint64 *)pointer_5 + 2) = 0;
                    pointer_51 = (int64 *)*((uint64 *)pointer_5 + 4);
                    pointer_50 = (uint8 *)*((uint64 *)pointer_5 + 5);
                    *((uint64 *)pointer_5 + 5) = 0;
                    AT(uint128, pointer_5, 24) = 0;
                    wide_2 = *((uint128 *)pointer_5 + 3);
                    value_117 = (uint64)(value_80 - 2) >> 1;
                    pointer_25 = pointer_5;
                    value_82 = 0;
                    value_116 = value_80;
                    do {
                        pointer_26 = &pointer_25[64 * value_82 + 64];
                        value_83 = 2 * value_82 + 2;
                        value_84 = 2 * value_82 + 1;
                        if (value_83 < value_80) {
                            pointer_56 = &pointer_25[64 * value_82 + 64];
                            pointer_27 = &pointer_25[64 * value_82];
                            value_85 = pointer_27[128] >> 1;
                            if ((pointer_27[128] & 1) != 0)
                                value_85 = *((uint64 *)pointer_27 + 17);
                            value_86 = pointer_27[64];
                            vector_2.m128_u64[0] = value_84;
                            if ((value_86 & 1) != 0)
                                value_87 = *((uint64 *)pointer_27 + 9);
                            else
                                value_87 = value_86 >> 1;
                            memcmp_20 = memcmp();
                            value_88 = memcmp_20 < 0;
                            if (!memcmp_20)
                                value_88 = value_87 < value_85;
                            if (value_88) {
                                pointer_26 = pointer_27 + 128;
                                value_84 = value_83;
                            } else {
                                pointer_26 = pointer_56;
                                value_84 = vector_2.m128_u64[0];
                            }
                        }
                        value_82 = value_84;
                        if ((*pointer_25 & 1) != 0)
                            operator_delete();
                        *((uint64 *)pointer_25 + 2) = *((uint64 *)pointer_26 + 2);
                        *(uint128 *)pointer_25 = *(uint128 *)pointer_26;
                        *(uint16 *)pointer_26 = 0;
                        pointer_28 = (int64 *)(pointer_26 + 24);
                        move_assign_vector_in_sort((int64 *)pointer_25 + 3, (int64)(pointer_26 + 24));
                        *((uint128 *)pointer_25 + 3) = *((uint128 *)pointer_26 + 3);
                        pointer_25 = pointer_26;
                        value_80 = value_116;
                    } while (value_82 <= value_117);
                    vector_2.m128_u64[0] = (uint64)(pointer_26 + 48);
                    pointer_29 = (uint8 **)pointer_26;
                    pointer_30 = pointer_48 - 8;
                    value_89 = *(uint8 *)pointer_29;
                    pointer_56 = (uint8 *)pointer_29;
                    pointer_49 = pointer_48 - 8;
                    if (pointer_29 == pointer_48 - 8) {
                        if ((value_89 & 1) != 0)
                            operator_delete();
                        pointer_40 = pointer_56;
                        *pointer_56 = value_119;
                        pointer_40[1] = value_118;
                        value_101 = *(uint64 *)&buffer_1[6];
                        AT(uint64, pointer_40, 2) = *(uint64 *)buffer_1;
                        *((uint64 *)pointer_40 + 1) = value_101;
                        *((uint64 *)pointer_40 + 2) = pointer_47;
                        value_102 = *((uint64 *)pointer_40 + 3);
                        if (value_102) {
                            *((uint64 *)pointer_40 + 4) = value_102;
                            operator_delete();
                        }
                        *((uint64 *)pointer_40 + 3) = pointer_52;
                        *((uint64 *)pointer_40 + 4) = pointer_51;
                        *((uint64 *)pointer_40 + 5) = pointer_50;
                        wide_1 = wide_2;
                        pointer_39 = (uint128 *)vector_2.m128_u64[0];
                    } else {
                        if ((value_89 & 1) != 0)
                            operator_delete();
                        pointer_31 = pointer_56;
                        *((uint64 *)pointer_56 + 2) = pointer_30[2];
                        *(uint128 *)pointer_31 = *(uint128 *)pointer_30;
                        *((uint16 *)pointer_48 - 32) = 0;
                        move_assign_vector_in_sort(pointer_28, (int64)(pointer_48 - 5));
                        *(uint128 *)vector_2.m128_u64[0] = *((uint128 *)pointer_48 - 1);
                        if ((*(uint8 *)(pointer_48 - 8) & 1) != 0)
                            operator_delete();
                        *((uint8 *)pointer_48 - 64) = value_119;
                        *((uint8 *)pointer_48 - 63) = value_118;
                        pointer_32 = *(uint8 **)&buffer_1[6];
                        *(uint8 **)((char *)pointer_48 - 62) = *(uint8 **)buffer_1;
                        *(pointer_48 - 7) = pointer_32;
                        *(pointer_48 - 6) = pointer_47;
                        pointer_33 = *(pointer_48 - 5);
                        if (pointer_33) {
                            *(pointer_48 - 4) = pointer_33;
                            operator_delete();
                        }
                        pointer_34 = pointer_56;
                        pointer_35 = pointer_56 + 64;
                        *(pointer_48 - 5) = (uint8 *)pointer_52;
                        *(pointer_48 - 4) = (uint8 *)pointer_51;
                        *(pointer_48 - 3) = pointer_50;
                        *((uint128 *)pointer_48 - 1) = wide_2;
                        value_90 = (pointer_35 - pointer_5) >> 6;
                        if (value_90 < 2)
                            goto LABEL_282;
                        value_91 = (uint64)(value_90 - 2) >> 1;
                        value_92 = *pointer_34 >> 1;
                        if ((*pointer_34 & 1) != 0)
                            value_92 = *((uint64 *)pointer_56 + 1);
                        value_117 = value_91 << 6;
                        value_93 = pointer_5[64 * value_91] >> 1;
                        if ((pointer_5[64 * value_91] & 1) != 0)
                            value_93 = *(uint64 *)&pointer_5[64 * value_91 + 8];
                        memcmp_21 = memcmp();
                        value_94 = value_93 < value_92;
                        pointer_36 = pointer_56;
                        value_95 = memcmp_21 < 0;
                        if (!memcmp_21)
                            value_95 = value_94;
                        if (!value_95)
                            goto LABEL_282;
                        pointer_37 = &pointer_5[value_117];
                        pointer_53 = (uint8 *)*((uint64 *)pointer_56 + 2);
                        wide_3 = *(uint128 *)pointer_56;
                        *(uint128 *)pointer_56 = 0;
                        *((uint64 *)pointer_36 + 2) = 0;
                        pointer_52 = (int64 *)*((uint64 *)pointer_36 + 3);
                        vector_3.m128_u64[0] = (uint64)pointer_52;
                        pointer_50 = (uint8 *)*((uint64 *)pointer_36 + 4);
                        vector_3.m128_u64[1] = (uint64)pointer_50;
                        pointer_51 = (int64 *)*((uint64 *)pointer_36 + 5);
                        pointer_54 = pointer_51;
                        pointer_28[2] = 0;
                        *(uint128 *)pointer_28 = 0;
                        wide_4 = *(uint128 *)vector_2.m128_u64[0];
                        value_96 = (uint8)wide_3 >> 1;
                        if ((wide_3 & 1) != 0)
                            value_96 = *((uint64 *)&wide_3 + 1);
                        vector_2.m128_u64[0] = value_96;
                        do {
                            pointer_38 = pointer_37;
                            if ((*pointer_36 & 1) != 0)
                                operator_delete();
                            *((uint64 *)pointer_36 + 2) = *((uint64 *)pointer_38 + 2);
                            *(uint128 *)pointer_36 = *(uint128 *)pointer_38;
                            *(uint16 *)pointer_38 = 0;
                            move_assign_vector_in_sort((int64 *)pointer_36 + 3, (int64)(pointer_38 + 24));
                            *((uint128 *)pointer_36 + 3) = *((uint128 *)pointer_38 + 3);
                            if (!value_91)
                                break;
                            value_91 = (value_91 - 1) >> 1;
                            value_97 = pointer_5[64 * value_91] >> 1;
                            if ((pointer_5[64 * value_91] & 1) != 0)
                                value_97 = *(uint64 *)&pointer_5[64 * value_91 + 8];
                            value_117 = (int64)&pointer_5[64 * value_91];
                            value_98 = vector_2.m128_u64[0];
                            memcmp_22 = memcmp();
                            value_99 = value_97 < value_98;
                            if (memcmp_22)
                                value_99 = memcmp_22 < 0;
                            pointer_37 = (uint8 *)value_117;
                            pointer_36 = pointer_38;
                        } while (value_99);
                        if ((*pointer_38 & 1) != 0)
                            operator_delete();
                        *((uint64 *)pointer_38 + 2) = pointer_53;
                        *(uint128 *)pointer_38 = wide_3;
                        value_100 = *((uint64 *)pointer_38 + 3);
                        if (value_100) {
                            *((uint64 *)pointer_38 + 4) = value_100;
                            operator_delete();
                        }
                        pointer_39 = pointer_38 + 48;
                        *((uint64 *)pointer_38 + 3) = pointer_52;
                        *((uint64 *)pointer_38 + 4) = pointer_50;
                        *((uint64 *)pointer_38 + 5) = pointer_51;
                        wide_1 = wide_4;
                    }
                    *pointer_39 = wide_1;
                LABEL_282:
                    value_80 = value_116 - 1;
                    result = pointer_49;
                    if (value_116 <= 2)
                        return result;
                }
            }
            pointer_56 = pointer_6;
            value_2 = (uint64)value_116 >> 1 << 6;
            pointer_7 = pointer_4 - 64;
            if ((uint64)value_116 < 0x81) {
                sort_three_named_records(&pointer_5[value_2], pointer_5, pointer_7);
            } else {
                sort_three_named_records(pointer_5, &pointer_5[value_2], pointer_7);
                pointer_8 = pointer_55;
                sort_three_named_records((uint8 *)text_2 + 64, (uint8 *)&text_2[value_2 - 64], pointer_55 - 128);
                sort_three_named_records((uint8 *)text_2 + 128, (uint8 *)&text_2[value_2 + 64], pointer_8 - 192);
                sort_three_named_records((uint8 *)&text_2[value_2 - 64], (uint8 *)&text_2[value_2], (uint8 *)&text_2[value_2 + 64]);
                *(uint64 *)&wide_3 = &text_2[value_2];
                swap_named_records_in_partition(&text_2, (int64 *)&wide_3);
            }
            text_1 = text_2;
            value_116 = (int64)text_2;
            if ((value_117 & 1) != 0) {
                pointer_9 = pointer_55;
            } else {
                value_3 = (uint8)*text_2 >> 1;
                if ((*text_2 & 1) != 0)
                    value_3 = *((uint64 *)text_2 + 1);
                value_4 = (uint8) * (text_2 - 64);
                if ((value_4 & 1) != 0)
                    value_5 = *((uint64 *)text_2 - 7);
                else
                    value_5 = value_4 >> 1;
                memcmp_2 = memcmp();
                value_6 = memcmp_2 < 0;
                if (!memcmp_2)
                    value_6 = value_5 < value_3;
                pointer_9 = pointer_55;
                if (!value_6) {
                    *(uint64 *)buffer_1 = pointer_55;
                    pointer_53 = (uint8 *)*((uint64 *)text_1 + 2);
                    wide_3 = *(uint128 *)text_1;
                    *(uint128 *)text_1 = 0;
                    *((uint64 *)text_1 + 2) = 0;
                    vector_2 = AT(Vec128, text_1, 24);
                    vector_3 = vector_2;
                    pointer_54 = (int64 *)*((uint64 *)text_1 + 5);
                    *((uint64 *)text_1 + 5) = 0;
                    AT(uint128, text_1, 24) = 0;
                    wide_4 = *((uint128 *)text_1 + 3);
                    value_28 = *(pointer_9 - 64) >> 1;
                    if ((*(pointer_9 - 64) & 1) != 0)
                        value_28 = *((uint64 *)pointer_9 - 7);
                    if ((wide_3 & 1) != 0)
                        value_29 = *((uint64 *)&wide_3 + 1);
                    else
                        value_29 = (uint8)wide_3 >> 1;
                    memcmp_8 = memcmp();
                    value_30 = value_29 < value_28;
                    if (memcmp_8)
                        value_30 = memcmp_8 < 0;
                    if (value_30) {
                        pointer_15 = (uint8 *)(value_116 + 64);
                        do {
                            *(uint64 *)&wide_2 = pointer_15;
                            value_31 = *pointer_15 >> 1;
                            if ((*pointer_15 & 1) != 0)
                                value_31 = *((uint64 *)pointer_15 + 1);
                            memcmp_9 = memcmp();
                            value_32 = value_29 < value_31;
                            if (memcmp_9)
                                value_32 = memcmp_9 < 0;
                            pointer_15 += 64;
                        } while (!value_32);
                        value_33 = (uint64)(pointer_15 - 64);
                    } else {
                        pointer_16 = (uint8 *)(value_116 + 64);
                        do {
                            value_33 = (uint64)pointer_16;
                            *(uint64 *)&wide_2 = pointer_16;
                            if (pointer_16 >= pointer_9)
                                break;
                            value_34 = *pointer_16 >> 1;
                            if ((*pointer_16 & 1) != 0)
                                value_34 = *((uint64 *)pointer_16 + 1);
                            memcmp_10 = memcmp();
                            value_35 = value_29 < value_34;
                            if (memcmp_10)
                                value_35 = memcmp_10 < 0;
                            pointer_16 = (uint8 *)(value_33 + 64);
                        } while (!value_35);
                    }
                    if (value_33 < (uint64)pointer_9) {
                        pointer_17 = pointer_9 - 64;
                        do {
                            *(uint64 *)buffer_1 = pointer_17;
                            value_36 = *pointer_17 >> 1;
                            if ((*pointer_17 & 1) != 0)
                                value_36 = *((uint64 *)pointer_17 + 1);
                            memcmp_11 = memcmp();
                            value_37 = value_29 < value_36;
                            if (memcmp_11)
                                value_37 = memcmp_11 < 0;
                            pointer_17 -= 64;
                        } while (value_37);
                        pointer_9 = pointer_17 + 64;
                    }
                    if (value_33 < (uint64)pointer_9) {
                        do {
                            swap_named_records((char **)&wide_2, (int64 *)buffer_1);
                            pointer_18 = (uint8 *)(wide_2 + 64);
                            do {
                                *(uint64 *)&wide_2 = pointer_18;
                                value_38 = *pointer_18 >> 1;
                                if ((*pointer_18 & 1) != 0)
                                    value_38 = *((uint64 *)pointer_18 + 1);
                                memcmp_12 = memcmp();
                                value_39 = value_29 < value_38;
                                if (memcmp_12)
                                    value_39 = memcmp_12 < 0;
                                pointer_18 += 64;
                            } while (!value_39);
                            value_33 = (uint64)(pointer_18 - 64);
                            pointer_19 = (uint8 *)(*(uint64 *)buffer_1 - 64LL);
                            do {
                                *(uint64 *)buffer_1 = pointer_19;
                                value_40 = *pointer_19 >> 1;
                                if ((*pointer_19 & 1) != 0)
                                    value_40 = *((uint64 *)pointer_19 + 1);
                                memcmp_13 = memcmp();
                                value_41 = value_29 < value_40;
                                if (memcmp_13)
                                    value_41 = memcmp_13 < 0;
                                pointer_19 -= 64;
                            } while (value_41);
                        } while (value_33 < (uint64)(pointer_19 + 64));
                    }
                    value_42 = value_33 - 64;
                    value_43 = value_116;
                    if (value_33 - 64 != value_116) {
                        if ((*(uint8 *)value_116 & 1) != 0)
                            operator_delete();
                        AT(uint64, value_43, 16) = AT(uint64, value_42, 16);
                        *(uint128 *)value_43 = *(uint128 *)value_42;
                        *(uint16 *)(value_33 - 64) = 0;
                        move_assign_vector_in_sort((int64 *)(value_43 + 24), value_33 - 40);
                        AT(uint128, value_43, 48) = *(uint128 *)(value_33 - 16);
                    }
                    if ((*(uint8 *)value_42 & 1) != 0)
                        operator_delete();
                    AT(uint64, value_42, 16) = pointer_53;
                    *(uint128 *)value_42 = wide_3;
                    LOW16(wide_3) = 0;
                    value_44 = *(uint64 *)(value_33 - 40);
                    if (value_44) {
                        *(uint64 *)(value_33 - 32) = value_44;
                        operator_delete();
                        *(uint128 *)(value_33 - 32) = 0;
                    }
                    mm_storel_ps((double *)(value_33 - 40), vector_2);
                    *(uint64 *)(value_33 - 32) = vector_3.m128_u64[1];
                    *(uint64 *)(value_33 - 24) = pointer_54;
                    result = (uint8 **)&wide_4;
                    *(uint128 *)(value_33 - 16) = wide_4;
                    pointer_5 = (uint8 *)wide_2;
                LABEL_132:
                    text_2 = (char *)pointer_5;
                    goto LABEL_133;
                }
            }
            vector_2.m128_u64[0] = (uint64)pointer_9;
            *(uint64 *)buffer_1 = pointer_9;
            pointer_53 = (uint8 *)*((uint64 *)text_1 + 2);
            wide_3 = *(uint128 *)text_1;
            *(uint128 *)text_1 = 0;
            *((uint64 *)text_1 + 2) = 0;
            pointer_52 = (int64 *)(text_1 + 24);
            vector_1 = AT(Vec128, text_1, 24);
            vector_3 = vector_1;
            pointer_54 = (int64 *)*((uint64 *)text_1 + 5);
            *((uint64 *)text_1 + 5) = 0;
            AT(uint128, text_1, 24) = 0;
            pointer_50 = (uint8 *)(text_1 + 48);
            wide_4 = *((uint128 *)text_1 + 3);
            value_7 = (uint8)wide_3 >> 1;
            if ((wide_3 & 1) != 0)
                value_7 = *((uint64 *)&wide_3 + 1);
            pointer_10 = (uint8 *)(text_1 + 64);
            value_8 = 0;
            do {
                *(uint64 *)&wide_2 = pointer_10;
                value_9 = *pointer_10;
                if ((value_9 & 1) != 0)
                    value_10 = *((uint64 *)pointer_10 + 1);
                else
                    value_10 = value_9 >> 1;
                memcmp_3 = memcmp();
                value_11 = value_10 < value_7;
                if (memcmp_3)
                    value_11 = memcmp_3 < 0;
                value_8 -= 64;
                pointer_10 += 64;
            } while (value_11);
            value_12 = value_116 - value_8;
            if (value_8 == -64) {
                pointer_11 = (uint8 *)(vector_2.m128_u64[0] - 64);
                while (value_12 < (uint64)(pointer_11 + 64)) {
                    *(uint64 *)buffer_1 = pointer_11;
                    value_16 = *pointer_11;
                    if ((value_16 & 1) != 0)
                        value_17 = *((uint64 *)pointer_11 + 1);
                    else
                        value_17 = value_16 >> 1;
                    memcmp_5 = memcmp();
                    value_18 = value_17 < value_7;
                    if (memcmp_5)
                        value_18 = memcmp_5 < 0;
                    pointer_11 -= 64;
                    if (value_18)
                        goto LABEL_44;
                }
                value_19 = (uint64)(pointer_11 + 64);
            } else {
                pointer_11 = (uint8 *)(vector_2.m128_u64[0] - 64);
                do {
                    *(uint64 *)buffer_1 = pointer_11;
                    value_13 = *pointer_11;
                    if ((value_13 & 1) != 0)
                        value_14 = *((uint64 *)pointer_11 + 1);
                    else
                        value_14 = value_13 >> 1;
                    memcmp_4 = memcmp();
                    value_15 = value_14 < value_7;
                    if (memcmp_4)
                        value_15 = memcmp_4 < 0;
                    pointer_11 -= 64;
                } while (!value_15);
            LABEL_44:
                value_19 = (uint64)(pointer_11 + 64);
            }
            pointer_5 = (uint8 *)value_12;
            vector_2.m128_u64[0] = value_19;
            if (value_12 < value_19) {
                pointer_51 = (int64 *)value_12;
                do {
                    swap_named_records((char **)&wide_2, (int64 *)buffer_1);
                    pointer_12 = (uint8 *)(wide_2 + 64);
                    do {
                        *(uint64 *)&wide_2 = pointer_12;
                        value_20 = *pointer_12;
                        if ((value_20 & 1) != 0)
                            value_21 = *((uint64 *)pointer_12 + 1);
                        else
                            value_21 = value_20 >> 1;
                        memcmp_6 = memcmp();
                        value_22 = value_21 < value_7;
                        if (memcmp_6)
                            value_22 = memcmp_6 < 0;
                        pointer_12 += 64;
                    } while (value_22);
                    pointer_5 = pointer_12 - 64;
                    pointer_13 = (uint8 *)(*(uint64 *)buffer_1 - 64LL);
                    do {
                        *(uint64 *)buffer_1 = pointer_13;
                        value_23 = *pointer_13;
                        if ((value_23 & 1) != 0)
                            value_24 = *((uint64 *)pointer_13 + 1);
                        else
                            value_24 = value_23 >> 1;
                        memcmp_7 = memcmp();
                        value_25 = value_24 < value_7;
                        if (memcmp_7)
                            value_25 = memcmp_7 < 0;
                        pointer_13 -= 64;
                    } while (!value_25);
                } while (pointer_5 < pointer_13 + 64);
                value_12 = (uint64)pointer_51;
            }
            pointer_14 = pointer_5 - 64;
            value_26 = value_116;
            if (pointer_5 - 64 != (uint8 *)value_116) {
                if ((*(uint8 *)value_116 & 1) != 0)
                    operator_delete();
                AT(uint64, value_26, 16) = *((uint64 *)pointer_14 + 2);
                *(uint128 *)value_26 = *(uint128 *)pointer_14;
                *((uint16 *)pointer_5 - 32) = 0;
                move_assign_vector_in_sort(pointer_52, (int64)(pointer_5 - 40));
                *(uint128 *)pointer_50 = *((uint128 *)pointer_5 - 1);
            }
            if ((*pointer_14 & 1) != 0)
                operator_delete();
            *((uint64 *)pointer_14 + 2) = pointer_53;
            *(uint128 *)pointer_14 = wide_3;
            LOW16(wide_3) = 0;
            value_27 = *((uint64 *)pointer_5 - 5);
            if (value_27) {
                *((uint64 *)pointer_5 - 4) = value_27;
                operator_delete();
                *((uint128 *)pointer_5 - 2) = 0;
            }
            mm_storel_ps((double *)pointer_5 - 5, vector_1);
            *((uint64 *)pointer_5 - 4) = vector_3.m128_u64[1];
            *((uint64 *)pointer_5 - 3) = pointer_54;
            *((uint128 *)pointer_5 - 1) = wide_4;
            if (value_12 < vector_2.m128_u64[0])
                goto LABEL_72;
            insertion_sort_named_records_2 = insertion_sort_named_records((uint8 *)text_2, pointer_5 - 64);
            result = (uint8 **)insertion_sort_named_records(pointer_5, pointer_55);
            if (!(uint8)result) {
                if (!insertion_sort_named_records_2) {
                LABEL_72:
                    pointer_3 = pointer_56;
                    result = sort_named_records((uint8 *)text_2, pointer_5 - 64, pointer_56, value_117 & 1);
                    text_2 = (char *)pointer_5;
                    LOW32(value_117) = 0;
                LABEL_134:
                    pointer_4 = pointer_55;
                    continue;
                }
                goto LABEL_132;
            }
            if (!insertion_sort_named_records_2) {
                pointer_55 = pointer_5 - 64;
                pointer_5 = (uint8 *)text_2;
            LABEL_133:
                pointer_3 = pointer_56;
                goto LABEL_134;
            }
            return result;
        }
    }
}

// Swaps two 64-byte records.
int64 swap_named_records(char **pointer_1, int64 *pointer_2) {
    int64 value_1, value_4, value_5, result, value_6;
    char value_2, value_3;
    int128 wide_1, wide_2;
    char *text_1;
    uint8 buffer_1[14];

    text_1 = *pointer_1;
    value_1 = *pointer_2;
    value_2 = **pointer_1;
    value_3 = (*pointer_1)[1];
    *(uint64 *)&buffer_1[6] = *((uint64 *)*pointer_1 + 1);
    *(uint64 *)buffer_1 = *(uint64 *)(*pointer_1 + 2);
    value_4 = *((uint64 *)*pointer_1 + 2);
    *(uint128 *)text_1 = 0;
    *((uint64 *)text_1 + 2) = 0;
    wide_2 = AT(uint128, text_1, 24);
    value_6 = *((uint64 *)text_1 + 5);
    AT(uint128, text_1, 24) = 0;
    *((uint64 *)text_1 + 5) = 0;
    wide_1 = *((uint128 *)text_1 + 3);
    *(uint128 *)text_1 = *(uint128 *)value_1;
    *((uint64 *)text_1 + 2) = AT(uint64, value_1, 16);
    *(uint16 *)value_1 = 0;
    move_assign_vector_in_sort((int64 *)text_1 + 3, value_1 + 24);
    *((uint128 *)text_1 + 3) = AT(uint128, value_1, 48);
    if ((*(uint8 *)value_1 & 1) != 0)
        operator_delete();
    *(uint8 *)value_1 = value_2;
    AT(uint8, value_1, 1) = value_3;
    AT(uint64, value_1, 2) = *(uint64 *)buffer_1;
    AT(uint64, value_1, 8) = *(uint64 *)&buffer_1[6];
    AT(uint64, value_1, 16) = value_4;
    value_5 = AT(uint64, value_1, 24);
    if (value_5) {
        AT(uint64, value_1, 32) = value_5;
        operator_delete();
    }
    AT(uint128, value_1, 24) = wide_2;
    result = value_6;
    AT(uint64, value_1, 40) = value_6;
    AT(uint128, value_1, 48) = wide_1;
    return result;
}

// Sorts five records by name with compares and swaps.
int64 sort_five_named_records(uint8 *pointer_1, uint8 *pointer_2, uint8 *pointer_3, uint8 *pointer_4, uint8 *pointer_5) {
    uint64 value_1, value_3, value_5, value_7, value_9, value_11, value_13, value_15;
    uint32 value_2, value_6, value_10, value_14;
    int64 result;
    bool value_4, value_8, value_12, value_16;
    char *text_1;
    uint8 *pointer_6;
    uint8 *pointer_7;
    char *text_2;
    char *text_3;
    char *buffer_1[6];

    text_1 = (char *)pointer_1;
    text_2 = (char *)pointer_2;
    text_3 = (char *)pointer_3;
    buffer_1[0] = (char *)pointer_4;
    pointer_6 = pointer_5;
    pointer_7 = pointer_1;
    sort_four_named_records(pointer_1, pointer_2, pointer_3, pointer_4);
    value_1 = *pointer_4 >> 1;
    if ((*pointer_4 & 1) != 0)
        value_1 = *((uint64 *)pointer_4 + 1);
    value_2 = *pointer_5;
    if ((value_2 & 1) != 0)
        value_3 = *((uint64 *)pointer_5 + 1);
    else
        value_3 = value_2 >> 1;
    result = memcmp();
    value_4 = (int)result < 0;
    if (!(uint32)result)
        value_4 = value_3 < value_1;
    if (value_4) {
        swap_named_records(buffer_1, (int64 *)&pointer_6);
        value_5 = *pointer_3 >> 1;
        if ((*pointer_3 & 1) != 0)
            value_5 = *((uint64 *)pointer_3 + 1);
        value_6 = (uint8)*buffer_1[0];
        if ((value_6 & 1) != 0)
            value_7 = *((uint64 *)buffer_1[0] + 1);
        else
            value_7 = value_6 >> 1;
        result = memcmp();
        value_8 = (int)result < 0;
        if (!(uint32)result)
            value_8 = value_7 < value_5;
        if (value_8) {
            swap_named_records(&text_3, (int64 *)buffer_1);
            value_9 = *pointer_2 >> 1;
            if ((*pointer_2 & 1) != 0)
                value_9 = *((uint64 *)pointer_2 + 1);
            value_10 = (uint8)*text_3;
            if ((value_10 & 1) != 0)
                value_11 = *((uint64 *)text_3 + 1);
            else
                value_11 = value_10 >> 1;
            result = memcmp();
            value_12 = (int)result < 0;
            if (!(uint32)result)
                value_12 = value_11 < value_9;
            if (value_12) {
                swap_named_records(&text_2, (int64 *)&text_3);
                value_13 = *pointer_7 >> 1;
                if ((*pointer_7 & 1) != 0)
                    value_13 = *((uint64 *)pointer_7 + 1);
                value_14 = (uint8)*text_2;
                if ((value_14 & 1) != 0)
                    value_15 = *((uint64 *)text_2 + 1);
                else
                    value_15 = value_14 >> 1;
                result = memcmp();
                value_16 = (int)result < 0;
                if (!(uint32)result)
                    value_16 = value_15 < value_13;
                if (value_16)
                    return swap_named_records(&text_1, (int64 *)&text_2);
            }
        }
    }
    return result;
}

// Sorts three records by name.
int64 sort_three_named_records(uint8 *pointer_1, uint8 *pointer_2, uint8 *pointer_3) {
    uint64 value_1, value_3, value_7, value_9, value_11, value_12, value_14;
    uint32 value_2, value_6, value_10, value_13;
    int memcmp_2;
    bool value_4, value_5, value_8, value_15, value_16;
    int64 result;
    char **pointer_4;
    int64 *pointer_5;
    char *text_1;
    char *text_2;
    int64 buffer_1[6];

    text_1 = (char *)pointer_1;
    text_2 = (char *)pointer_2;
    buffer_1[0] = (int64)pointer_3;
    value_1 = *pointer_1 >> 1;
    if ((*pointer_1 & 1) != 0)
        value_1 = *((uint64 *)pointer_1 + 1);
    value_2 = *pointer_2;
    if ((value_2 & 1) != 0)
        value_3 = *((uint64 *)pointer_2 + 1);
    else
        value_3 = value_2 >> 1;
    memcmp_2 = memcmp();
    value_4 = value_3 < value_1;
    value_5 = memcmp_2 < 0;
    if (!memcmp_2)
        value_5 = value_4;
    value_6 = *pointer_3;
    if ((value_6 & 1) != 0)
        value_7 = *((uint64 *)pointer_3 + 1);
    else
        value_7 = value_6 >> 1;
    result = memcmp();
    value_8 = (int)result < 0;
    if (!(uint32)result)
        value_8 = value_7 < value_3;
    if (value_5) {
        pointer_4 = &text_1;
        if (value_8) {
        LABEL_29:
            pointer_5 = buffer_1;
            return swap_named_records(pointer_4, pointer_5);
        }
        swap_named_records(&text_1, (int64 *)&text_2);
        value_9 = (uint8)*text_2 >> 1;
        if ((*text_2 & 1) != 0)
            value_9 = *((uint64 *)text_2 + 1);
        value_10 = *(uint8 *)buffer_1[0];
        if ((value_10 & 1) != 0)
            value_11 = *(uint64 *)(buffer_1[0] + 8);
        else
            value_11 = value_10 >> 1;
        result = memcmp();
        value_15 = (int)result < 0;
        if (!(uint32)result)
            value_15 = value_11 < value_9;
        if (value_15) {
            pointer_4 = &text_2;
            goto LABEL_29;
        }
    } else if (value_8) {
        swap_named_records(&text_2, buffer_1);
        value_12 = (uint8)*text_1 >> 1;
        if ((*text_1 & 1) != 0)
            value_12 = *((uint64 *)text_1 + 1);
        value_13 = (uint8)*text_2;
        if ((value_13 & 1) != 0)
            value_14 = *((uint64 *)text_2 + 1);
        else
            value_14 = value_13 >> 1;
        result = memcmp();
        value_16 = (int)result < 0;
        if (!(uint32)result)
            value_16 = value_14 < value_12;
        if (value_16) {
            pointer_4 = &text_1;
            pointer_5 = (int64 *)&text_2;
            return swap_named_records(pointer_4, pointer_5);
        }
    }
    return result;
}

// Second copy of the swap of two 64-byte records.
int64 swap_named_records_in_partition(char **pointer_1, int64 *pointer_2) {
    int64 value_1, value_4, value_5, result, value_6;
    char value_2, value_3;
    int128 wide_1, wide_2;
    char *text_1;
    uint8 buffer_1[14];

    text_1 = *pointer_1;
    value_1 = *pointer_2;
    value_2 = **pointer_1;
    value_3 = (*pointer_1)[1];
    *(uint64 *)&buffer_1[6] = *((uint64 *)*pointer_1 + 1);
    *(uint64 *)buffer_1 = *(uint64 *)(*pointer_1 + 2);
    value_4 = *((uint64 *)*pointer_1 + 2);
    *(uint128 *)text_1 = 0;
    *((uint64 *)text_1 + 2) = 0;
    wide_2 = AT(uint128, text_1, 24);
    value_6 = *((uint64 *)text_1 + 5);
    AT(uint128, text_1, 24) = 0;
    *((uint64 *)text_1 + 5) = 0;
    wide_1 = *((uint128 *)text_1 + 3);
    *(uint128 *)text_1 = *(uint128 *)value_1;
    *((uint64 *)text_1 + 2) = AT(uint64, value_1, 16);
    *(uint16 *)value_1 = 0;
    move_assign_vector_in_sort((int64 *)text_1 + 3, value_1 + 24);
    *((uint128 *)text_1 + 3) = AT(uint128, value_1, 48);
    if ((*(uint8 *)value_1 & 1) != 0)
        operator_delete();
    *(uint8 *)value_1 = value_2;
    AT(uint8, value_1, 1) = value_3;
    AT(uint64, value_1, 2) = *(uint64 *)buffer_1;
    AT(uint64, value_1, 8) = *(uint64 *)&buffer_1[6];
    AT(uint64, value_1, 16) = value_4;
    value_5 = AT(uint64, value_1, 24);
    if (value_5) {
        AT(uint64, value_1, 32) = value_5;
        operator_delete();
    }
    AT(uint128, value_1, 24) = wide_2;
    result = value_6;
    AT(uint64, value_1, 40) = value_6;
    AT(uint128, value_1, 48) = wide_1;
    return result;
}

// Tries an insertion sort on a short range and tells whether it finished.
int64 insertion_sort_named_records(uint8 *pointer_1, uint8 *pointer_2) {
    uint64 value_1, value_3, value_4, value_6, value_8, value_9;
    uint32 value_2, value_5;
    int memcmp_2, memcmp_3, memcmp_4, value_14;
    bool value_7, value_10, value_11;
    int128 wide_1, wide_2, wide_3;
    int64 value_12, value_13;
    uint8 *pointer_3;
    uint8 *pointer_4;
    uint8 *pointer_5;
    uint8 *pointer_6;
    uint8 *pointer_7;
    uint8 *pointer_8;
    uint64 *pointer_9;
    uint8 *pointer_10;
    char *text_1;
    uint8 *pointer_11;
    uint8 *pointer_12;
    uint8 *pointer_13;

    pointer_4 = pointer_2;
    pointer_5 = pointer_1;
    text_1 = (char *)pointer_1;
    pointer_11 = pointer_2;
    LOW8(pointer_3) = 1;
    switch ((pointer_2 - pointer_1) >> 6) {
    case 0LL:
    case 1LL:
        return (uint32)pointer_3;
    case 2LL:
        pointer_11 = pointer_2 - 64;
        value_1 = *pointer_1 >> 1;
        if ((*pointer_1 & 1) != 0)
            value_1 = *((uint64 *)pointer_1 + 1);
        value_2 = *(pointer_2 - 64);
        if ((value_2 & 1) != 0)
            value_3 = *((uint64 *)pointer_2 - 7);
        else
            value_3 = value_2 >> 1;
        memcmp_4 = memcmp();
        value_11 = memcmp_4 < 0;
        if (!memcmp_4)
            value_11 = value_3 < value_1;
        if (value_11)
            swap_named_records(&text_1, (int64 *)&pointer_11);
        return (uint32)pointer_3;
    case 3LL:
        sort_three_named_records(pointer_1, pointer_1 + 64, pointer_2 - 64);
        return (uint32)pointer_3;
    case 4LL:
        sort_four_named_records(pointer_1, pointer_1 + 64, pointer_1 + 128, pointer_2 - 64);
        return (uint32)pointer_3;
    case 5LL:
        sort_five_named_records(pointer_1, pointer_1 + 64, pointer_1 + 128, pointer_1 + 192, pointer_2 - 64);
        return (uint32)pointer_3;
    default:
        pointer_3 = pointer_1 + 128;
        sort_three_named_records(pointer_1, pointer_1 + 64, pointer_1 + 128);
        pointer_6 = pointer_1 + 192;
        if (pointer_1 + 192 == pointer_2) {
        LABEL_38:
            LOW8(pointer_3) = 1;
            return (uint32)pointer_3;
        }
        value_14 = 0;
        break;
    }
    while (1) {
        pointer_12 = pointer_5;
        value_4 = *pointer_3 >> 1;
        if ((*pointer_3 & 1) != 0)
            value_4 = *((uint64 *)pointer_3 + 1);
        value_5 = *pointer_6;
        pointer_13 = pointer_6;
        if ((value_5 & 1) != 0)
            value_6 = *((uint64 *)pointer_6 + 1);
        else
            value_6 = value_5 >> 1;
        memcmp_2 = memcmp();
        value_7 = memcmp_2 < 0;
        if (!memcmp_2)
            value_7 = value_6 < value_4;
        if (!value_7) {
            pointer_10 = pointer_12;
            goto LABEL_37;
        }
        pointer_7 = pointer_13;
        value_12 = *((uint64 *)pointer_13 + 2);
        wide_1 = *(uint128 *)pointer_13;
        *(uint128 *)pointer_13 = 0;
        *((uint64 *)pointer_7 + 2) = 0;
        wide_2 = AT(uint128, pointer_7, 24);
        value_13 = *((uint64 *)pointer_7 + 5);
        *((uint64 *)pointer_7 + 5) = 0;
        AT(uint128, pointer_7, 24) = 0;
        wide_3 = *((uint128 *)pointer_7 + 3);
        pointer_8 = pointer_12;
        do {
            pointer_3 = pointer_8;
            if ((pointer_8[192] & 1) != 0)
                operator_delete();
            *((uint64 *)pointer_3 + 26) = *((uint64 *)pointer_3 + 18);
            *((uint128 *)pointer_3 + 12) = *((uint128 *)pointer_3 + 8);
            *((uint16 *)pointer_3 + 64) = 0;
            pointer_9 = pointer_3 + 152;
            move_assign_vector_in_sort((int64 *)pointer_3 + 27, (int64)(pointer_3 + 152));
            *((uint128 *)pointer_3 + 15) = *((uint128 *)pointer_3 + 11);
            if (pointer_3 + 128 == (uint8 *)text_1)
                break;
            value_8 = pointer_3[64] >> 1;
            if ((pointer_3[64] & 1) != 0)
                value_8 = *((uint64 *)pointer_3 + 9);
            if ((wide_1 & 1) != 0)
                value_9 = *((uint64 *)&wide_1 + 1);
            else
                value_9 = (uint8)wide_1 >> 1;
            memcmp_3 = memcmp();
            value_10 = value_9 < value_8;
            if (memcmp_3)
                value_10 = memcmp_3 < 0;
            pointer_8 = pointer_3 - 64;
        } while (value_10);
        if ((pointer_3[128] & 1) != 0)
            operator_delete();
        *((uint64 *)pointer_3 + 18) = value_12;
        *((uint128 *)pointer_3 + 8) = wide_1;
        if (*pointer_9) {
            *((uint64 *)pointer_3 + 20) = *pointer_9;
            operator_delete();
            *(uint128 *)pointer_9 = 0;
            *((uint64 *)pointer_3 + 21) = 0;
        }
        AT(uint128, pointer_3, 152) = wide_2;
        *((uint64 *)pointer_3 + 21) = value_13;
        *((uint128 *)pointer_3 + 11) = wide_3;
        pointer_4 = pointer_11;
        pointer_10 = pointer_12;
        if (value_14 == 7)
            break;
        ++value_14;
    LABEL_37:
        pointer_3 = pointer_13;
        pointer_5 = pointer_10 + 64;
        pointer_6 = pointer_13 + 64;
        if (pointer_13 + 64 == pointer_4)
            goto LABEL_38;
    }
    LOW8(pointer_3) = pointer_13 + 64 == pointer_11;
    return (uint32)pointer_3;
}

// Sorts four records by name.
int64 sort_four_named_records(uint8 *pointer_1, uint8 *pointer_2, uint8 *pointer_3, uint8 *pointer_4) {
    uint64 value_1, value_3, value_5, value_7, value_9, value_11;
    uint32 value_2, value_6, value_10;
    int64 result;
    bool value_4, value_8, value_12;
    char *text_1;
    uint8 *pointer_5;
    char *text_2;
    char *buffer_1[6];

    text_1 = (char *)pointer_1;
    text_2 = (char *)pointer_2;
    buffer_1[0] = (char *)pointer_3;
    pointer_5 = pointer_4;
    sort_three_named_records(pointer_1, pointer_2, pointer_3);
    value_1 = *pointer_3 >> 1;
    if ((*pointer_3 & 1) != 0)
        value_1 = *((uint64 *)pointer_3 + 1);
    value_2 = *pointer_4;
    if ((value_2 & 1) != 0)
        value_3 = *((uint64 *)pointer_4 + 1);
    else
        value_3 = value_2 >> 1;
    result = memcmp();
    value_4 = (int)result < 0;
    if (!(uint32)result)
        value_4 = value_3 < value_1;
    if (value_4) {
        swap_named_records(buffer_1, (int64 *)&pointer_5);
        value_5 = *pointer_2 >> 1;
        if ((*pointer_2 & 1) != 0)
            value_5 = *((uint64 *)pointer_2 + 1);
        value_6 = (uint8)*buffer_1[0];
        if ((value_6 & 1) != 0)
            value_7 = *((uint64 *)buffer_1[0] + 1);
        else
            value_7 = value_6 >> 1;
        result = memcmp();
        value_8 = (int)result < 0;
        if (!(uint32)result)
            value_8 = value_7 < value_5;
        if (value_8) {
            swap_named_records(&text_2, (int64 *)buffer_1);
            value_9 = *pointer_1 >> 1;
            if ((*pointer_1 & 1) != 0)
                value_9 = *((uint64 *)pointer_1 + 1);
            value_10 = (uint8)*text_2;
            if ((value_10 & 1) != 0)
                value_11 = *((uint64 *)text_2 + 1);
            else
                value_11 = value_10 >> 1;
            result = memcmp();
            value_12 = (int)result < 0;
            if (!(uint32)result)
                value_12 = value_11 < value_9;
            if (value_12)
                return swap_named_records(&text_1, (int64 *)&text_2);
        }
    }
    return result;
}

// Appends a 56-byte named record to a list, growing it. Careful: this C does not know where the original gets
// rdx from; the ELF uses the exact code.
int64 vector_push_back_named_record(uint64 *pointer_1, int64 arg_1) {
    uint64 value_1, value_2, value_3, value_4, value_6, value_7;
    int64 result, value_5, array_56b, value_8, value_9, value_10, value_11;
    uint64 buffer_1[2];
    uint64 *pointer_2;

    // Never set in the original either: leftovers of the registers.
    value_8 = 0;
    value_1 = pointer_1[1];
    value_2 = pointer_1[2];
    if (value_1 < value_2) {
        AT(uint64, value_1, 16) = AT(uint64, arg_1, 16);
        *(uint128 *)value_1 = *(uint128 *)arg_1;
        result = 0;
        AT(uint64, arg_1, 16) = 0;
        *(uint128 *)arg_1 = 0;
        AT(uint64, value_1, 24) = AT(uint64, arg_1, 24);
        AT(uint128, value_1, 32) = 0;
        AT(uint64, value_1, 48) = 0;
        AT(uint128, value_1, 32) = AT(uint128, arg_1, 32);
        AT(uint64, value_1, 48) = AT(uint64, arg_1, 48);
        AT(uint64, arg_1, 48) = 0;
        AT(uint128, arg_1, 32) = 0;
        value_3 = value_1 + 56;
    LABEL_9:
        pointer_1[1] = value_3;
        return result;
    }
    value_4 = 0x492492492492492LL;
    value_5 = value_1 - *pointer_1;
    value_6 = 0x6DB6DB6DB6DB6DB7LL * (value_5 >> 3) + 1;
    if (value_6 <= 0x492492492492492LL) {
        value_7 = 0x6DB6DB6DB6DB6DB7LL * ((int64)(value_2 - *pointer_1) >> 3);
        if (2 * value_7 > value_6)
            value_6 = 2 * value_7;
        if (value_7 < 0x249249249249249LL)
            value_4 = value_6;
        pointer_2 = pointer_1 + 2;
        array_56b = allocate_array_56b((int64)(pointer_1 + 2), value_4);
        buffer_1[0] = array_56b;
        value_10 = array_56b + value_5;
        buffer_1[1] = array_56b + value_5;
        value_11 = array_56b + 56 * value_8;
        *(uint64 *)(array_56b + value_5 + 16) = AT(uint64, arg_1, 16);
        AT(uint128, array_56b, value_5) = *(uint128 *)arg_1;
        AT(uint64, arg_1, 16) = 0;
        *(uint128 *)arg_1 = 0;
        value_9 = 8 * (value_5 >> 3);
        *(uint64 *)(array_56b + value_9 + 24) = AT(uint64, arg_1, 24);
        *(uint128 *)(array_56b + value_9 + 32) = 0;
        *(uint64 *)(array_56b + value_9 + 48) = 0;
        *(uint128 *)(array_56b + value_9 + 32) = AT(uint128, arg_1, 32);
        *(uint64 *)(array_56b + value_9 + 48) = AT(uint64, arg_1, 48);
        AT(uint64, arg_1, 48) = 0;
        AT(uint128, arg_1, 32) = 0;
        value_10 += 56;
        relocate_records_56b_checked(pointer_1, buffer_1);
        value_3 = pointer_1[1];
        result = destroy_split_buffer_56b(buffer_1);
        goto LABEL_9;
    }
    throw_vector_length_error_56b();
    return vector_resize_28b(pointer_1, 0x492492492492492uLL);
}

// Merge sorts 28-byte records by their first integer.
void stable_sort_28b_records(char *text_1, char *text_2, uint64 arg_1, int128 *pointer_1, int64 arg_2) {
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7;
    int64 value_1, value_3, value_4, value_8, value_9, value_10, value_11, value_12;
    uint32 value_2;
    bool value_5;
    uint64 value_6, value_7, value_13;
    char *text_3;
    char *text_4;
    char *text_5;
    char *text_6;
    char *text_7;
    char *text_8;
    int128 *pointer_2;
    int128 *pointer_3;
    int128 *pointer_4;
    uint8 buffer_1[28];
    char *text_9;

    if (arg_1 >= 2) {
        text_3 = text_1;
        if (arg_1 == 2) {
            if (*((uint32 *)text_2 - 7) < *(uint32 *)text_1) {
                text_4 = text_2 - 28;
                *(uint128 *)&buffer_1[12] = AT(uint128, text_1, 12);
                *(uint128 *)buffer_1 = *(uint128 *)text_1;
                wide_1 = *(uint128 *)(text_2 - 28);
                AT(uint128, text_1, 12) = *((uint128 *)text_2 - 1);
                *(uint128 *)text_1 = wide_1;
                AT(uint128, text_4, 12) = *(uint128 *)&buffer_1[12];
                *(uint128 *)text_4 = *(uint128 *)buffer_1;
            }
        } else if ((int64)arg_1 > 128) {
            pointer_2 = pointer_1;
            value_6 = arg_1 >> 1;
            value_13 = arg_1 - (arg_1 >> 1);
            text_9 = &text_1[27 * (arg_1 >> 1) + (arg_1 >> 1)];
            if ((int64)arg_1 <= arg_2) {
                merge_sort_into_buffer(text_1, text_9, arg_1 >> 1, pointer_1);
                pointer_3 = (int128 *)((char *)pointer_2 + 27 * (arg_1 >> 1) + value_6);
                merge_sort_into_buffer(text_9, text_2, value_13, pointer_3);
                value_7 = (uint64)pointer_2 + 27 * arg_1 + arg_1;
                pointer_4 = pointer_3;
                while (pointer_4 != (int128 *)value_7) {
                    if (*(uint32 *)pointer_4 >= *(uint32 *)pointer_2) {
                        wide_4 = *pointer_2;
                        AT(uint128, text_3, 12) = *(int128 *)((char *)pointer_2 + 12);
                        *(uint128 *)text_3 = wide_4;
                        pointer_2 = (int128 *)((char *)pointer_2 + 28);
                    } else {
                        wide_3 = *pointer_4;
                        AT(uint128, text_3, 12) = *(int128 *)((char *)pointer_4 + 12);
                        *(uint128 *)text_3 = wide_3;
                        pointer_4 = (int128 *)((char *)pointer_4 + 28);
                    }
                    text_3 += 28;
                    if (pointer_2 == pointer_3) {
                        if (pointer_4 != (int128 *)value_7) {
                            value_8 = 0;
                            do {
                                value_9 = (int64)pointer_4 + value_8 + 28;
                                wide_5 = *(int128 *)((char *)pointer_4 + value_8);
                                *(uint128 *)&text_3[value_8 + 12] = *(int128 *)((char *)pointer_4 + value_8 + 12);
                                *(uint128 *)&text_3[value_8] = wide_5;
                                value_8 += 28;
                            } while (value_9 != value_7);
                        }
                        return;
                    }
                }
                if (pointer_2 != pointer_3) {
                    value_10 = 0;
                    do {
                        value_11 = (int64)pointer_2 + value_10 + 28;
                        wide_6 = *(int128 *)((char *)pointer_2 + value_10);
                        *(uint128 *)&text_3[value_10 + 12] = *(int128 *)((char *)pointer_2 + value_10 + 12);
                        *(uint128 *)&text_3[value_10] = wide_6;
                        value_10 += 28;
                    } while ((int128 *)value_11 != pointer_3);
                }
            } else {
                stable_sort_28b_records(text_1, text_9, arg_1 >> 1, pointer_1, arg_2);
                stable_sort_28b_records(text_9, text_2, value_13, pointer_2, arg_2);
                merge_if_right_run((int)text_1, (int)text_9, (int)text_2, value_6, value_13, (int)pointer_2);
            }
        } else if (text_1 != text_2) {
            text_5 = text_1 + 28;
            if (text_1 + 28 != text_2) {
                value_1 = 28;
                text_6 = text_1;
                do {
                    text_7 = text_5;
                    value_2 = *((uint32 *)text_6 + 7);
                    if (value_2 < *(uint32 *)text_6) {
                        value_12 = *((uint64 *)text_6 + 6);
                        wide_7 = *((uint128 *)text_6 + 2);
                        value_3 = value_1;
                        while (1) {
                            wide_2 = *(uint128 *)&text_3[value_3 - 28];
                            *(uint128 *)&text_3[value_3 + 12] = *(uint128 *)&text_3[value_3 - 16];
                            *(uint128 *)&text_3[value_3] = wide_2;
                            if (value_3 == 28)
                                break;
                            value_4 = value_3 - 28;
                            value_5 = value_2 < *(uint32 *)&text_3[value_3 - 56];
                            value_3 -= 28;
                            if (!value_5) {
                                text_8 = &text_3[value_4];
                                goto LABEL_16;
                            }
                        }
                        text_8 = text_3;
                    LABEL_16:
                        *(uint32 *)text_8 = value_2;
                        AT(uint128, text_8, 4) = wide_7;
                        AT(uint64, text_8, 20) = value_12;
                    }
                    text_5 = text_7 + 28;
                    value_1 += 28;
                    text_6 = text_7;
                } while (text_7 + 28 != text_2);
            }
        }
    }
}

// Sorts 28-byte records into a temporary buffer.
void merge_sort_into_buffer(char *text_1, char *text_2, uint64 arg_1, int128 *pointer_1) {
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11, wide_12, wide_13;
    int64 value_1, value_2, value_3, value_4, value_5;
    uint64 value_6;
    int128 *pointer_2;
    char *text_3;
    char *text_4;
    char *text_5;
    int128 *pointer_3;
    int128 *pointer_4;
    int128 *pointer_5;
    char *text_6;
    char *text_7;
    char *text_8;

    if (arg_1) {
        pointer_2 = pointer_1;
        text_3 = text_1;
        if (arg_1 == 2) {
            text_4 = text_2 - 28;
            if (*((uint32 *)text_2 - 7) >= *(uint32 *)text_1) {
                wide_9 = *(uint128 *)text_1;
                *(int128 *)((char *)pointer_1 + 12) = AT(uint128, text_1, 12);
                *pointer_1 = wide_9;
                wide_3 = *(uint128 *)text_4;
                wide_4 = AT(uint128, text_4, 12);
            } else {
                wide_2 = *(uint128 *)text_4;
                *(int128 *)((char *)pointer_1 + 12) = AT(uint128, text_4, 12);
                *pointer_1 = wide_2;
                wide_3 = *(uint128 *)text_1;
                wide_4 = AT(uint128, text_1, 12);
            }
            *(int128 *)((char *)pointer_1 + 40) = wide_4;
            *(int128 *)((char *)pointer_1 + 28) = wide_3;
        } else if (arg_1 == 1) {
            wide_1 = *(uint128 *)text_1;
            *(int128 *)((char *)pointer_1 + 12) = AT(uint128, text_1, 12);
            *pointer_1 = wide_1;
        } else if ((int64)arg_1 > 8) {
            value_6 = 28 * (arg_1 >> 1);
            text_6 = &text_1[value_6];
            stable_sort_28b_records(text_1, &text_1[value_6], arg_1 >> 1, pointer_1, arg_1 >> 1);
            stable_sort_28b_records(&text_1[value_6], text_2, arg_1 - (arg_1 >> 1), (int128 *)((char *)pointer_2 + value_6),
                                    arg_1 - (arg_1 >> 1));
            text_7 = &text_1[value_6];
            while (text_7 != text_2) {
                if (*(uint32 *)text_7 >= *(uint32 *)text_3) {
                    wide_11 = *(uint128 *)text_3;
                    *(int128 *)((char *)pointer_2 + 12) = AT(uint128, text_3, 12);
                    *pointer_2 = wide_11;
                    text_3 += 28;
                } else {
                    wide_10 = *(uint128 *)text_7;
                    *(int128 *)((char *)pointer_2 + 12) = AT(uint128, text_7, 12);
                    *pointer_2 = wide_10;
                    text_7 += 28;
                }
                pointer_2 = (int128 *)((char *)pointer_2 + 28);
                if (text_3 == text_6) {
                    if (text_7 != text_2) {
                        value_3 = 0;
                        do {
                            text_8 = &text_7[value_3 + 28];
                            wide_12 = *(uint128 *)&text_7[value_3];
                            *(int128 *)((char *)pointer_2 + value_3 + 12) = *(uint128 *)&text_7[value_3 + 12];
                            *(int128 *)((char *)pointer_2 + value_3) = wide_12;
                            value_3 += 28;
                        } while (text_8 != text_2);
                    }
                    return;
                }
            }
            if (text_3 != text_6) {
                value_4 = 0;
                do {
                    value_5 = (int64)&text_3[value_4 + 28];
                    wide_13 = *(uint128 *)&text_3[value_4];
                    *(int128 *)((char *)pointer_2 + value_4 + 12) = *(uint128 *)&text_3[value_4 + 12];
                    *(int128 *)((char *)pointer_2 + value_4) = wide_13;
                    value_4 += 28;
                } while ((char *)value_5 != text_6);
            }
        } else if (text_1 != text_2) {
            wide_5 = *(uint128 *)text_1;
            *(int128 *)((char *)pointer_1 + 12) = AT(uint128, text_1, 12);
            *pointer_1 = wide_5;
            text_5 = text_1 + 28;
            if (text_1 + 28 != text_2) {
                value_1 = 0;
                do {
                    pointer_3 = pointer_1;
                    pointer_1 = (int128 *)((char *)pointer_1 + 28);
                    pointer_4 = pointer_1;
                    if (*(uint32 *)text_5 < *(uint32 *)pointer_3) {
                        wide_6 = *pointer_3;
                        *(int128 *)((char *)pointer_1 + 12) = *(int128 *)((char *)pointer_3 + 12);
                        *pointer_1 = wide_6;
                        pointer_4 = pointer_2;
                        if (pointer_3 != pointer_2) {
                            value_2 = value_1;
                            while (1) {
                                pointer_4 = (int128 *)((char *)pointer_2 + value_2);
                                if (*(uint32 *)text_5 >= *(uint32 *)((char *)pointer_2 + value_2 - 28))
                                    break;
                                pointer_5 = (int128 *)((char *)pointer_2 + value_2 - 28);
                                wide_7 = *pointer_5;
                                *(int128 *)((char *)pointer_4 + 12) = *(int128 *)((char *)pointer_5 + 12);
                                *pointer_4 = wide_7;
                                value_2 -= 28;
                                if (!value_2) {
                                    pointer_4 = pointer_2;
                                    break;
                                }
                            }
                        }
                    }
                    wide_8 = *(uint128 *)text_5;
                    *(int128 *)((char *)pointer_4 + 12) = AT(uint128, text_5, 12);
                    *pointer_4 = wide_8;
                    text_5 += 28;
                    value_1 += 28;
                } while (text_5 != text_2);
            }
        }
    }
}

extern _UNKNOWN inside_4fd19;

// Starts an in-place merge when the second run is not empty. Careful: it goes on inside of another function, and
// this C does not show what it hands over; the ELF uses the exact code.
int64 merge_if_right_run(int arg_1, int arg_2, int arg_3, int arg_4, int64 arg_5, int arg_6) {
    if (!arg_5)
        continue_at(inside_4fd19);
    return (int64)merge_runs_in_place(*(int128 **)&arg_1, *(int128 **)&arg_2, *(int128 **)&arg_3, *(int64 *)&arg_4, arg_5,
                                      *(int64 *)&arg_6);
}

// Merges two sorted runs using a buffer or rotations.
int128 *merge_runs_in_place(int128 *pointer_1, int128 *pointer_2, int128 *pointer_3, int64 arg_1, int64 arg_2, int64 arg_3) {
    int64 value_1, value_2, value_3, value_4, value_5, value_7, value_9, value_10, value_11, value_13, value_14, value_16, value_17,
        value_19;
    int64 value_20, value_21, value_22, value_23, a5a;
    int64 value_6;
    uint64 value_8, value_12;
    int value_15;
    bool value_18;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8;
    int128 *result;
    int128 *pointer_4;
    char *text_1;
    char *text_2;
    char *text_3;
    int128 *pointer_5;
    int128 *pointer_6;
    int128 *pointer_7;
    int128 *pointer_8;
    int128 *pointer_9;
    int128 *pointer_10;
    uint128 *pointer_11;
    int128 *pointer_12;
    int128 *pointer_13;
    uint128 buffer_1[2];
    int128 *pointer_14;
    int128 *pointer_15;

    result = pointer_2;
    value_1 = a5a;
    while (arg_2 > value_1 && arg_1 > value_1) {
        if (!arg_1)
            return result;
        value_2 = 0;
        value_3 = -arg_1;
        while (*(uint32 *)result >= *(uint32 *)((char *)pointer_1 + value_2)) {
            value_2 += 28;
            if (!++value_3)
                return result;
        }
        value_4 = -value_3;
        pointer_4 = (int128 *)((char *)pointer_1 + value_2);
        value_20 = arg_3;
        pointer_14 = pointer_3;
        pointer_15 = (int128 *)((char *)pointer_1 + value_2);
        if (-value_3 >= arg_2) {
            if (value_3 == -1) {
                wide_6 = *(int128 *)((char *)pointer_1 + value_2);
                *(uint128 *)((char *)buffer_1 + 12) = *(int128 *)((char *)pointer_1 + value_2 + 12);
                buffer_1[0] = wide_6;
                wide_7 = *result;
                *(int128 *)((char *)pointer_1 + value_2 + 12) = *(int128 *)((char *)result + 12);
                *(int128 *)((char *)pointer_1 + value_2) = wide_7;
                *(int128 *)((char *)result + 12) = *(uint128 *)((char *)buffer_1 + 12);
                *result = buffer_1[0];
                return result;
            }
            value_10 = value_4 / 2;
            text_3 = (char *)pointer_1 + 27 * (value_4 / 2) + value_4 / 2 + value_2;
            if (pointer_3 == result) {
                text_1 = (char *)pointer_3;
            } else {
                value_11 = 0x6DB6DB6DB6DB6DB7LL * (((char *)pointer_3 - (char *)result) >> 2);
                text_1 = (char *)result;
                value_12 = value_11;
                do {
                    value_12 >>= 1;
                    value_13 = 28 * value_12;
                    if (*(uint32 *)&text_1[28 * value_12] < *(uint32 *)text_3) {
                        value_12 = value_11 + ~value_12;
                        text_1 += value_13 + 28;
                    }
                    value_11 = value_12;
                } while (value_12);
            }
            value_5 = 0x6DB6DB6DB6DB6DB7LL * ((text_1 - (char *)result) >> 2);
        } else {
            value_5 = arg_2 / 2;
            text_1 = (char *)result + 27 * (arg_2 / 2) + arg_2 / 2;
            if (pointer_4 == result) {
                text_2 = (char *)pointer_1 + value_2;
                text_3 = (char *)result;
            } else {
                value_6 = (char *)result - (char *)pointer_1;
                text_2 = (char *)pointer_1 + value_2;
                value_7 = 0x6DB6DB6DB6DB6DB7LL * ((value_6 - value_2) >> 2);
                text_3 = (char *)pointer_4;
                value_8 = value_7;
                do {
                    value_8 >>= 1;
                    value_9 = 28 * value_8;
                    if (*(uint32 *)text_1 >= *(uint32 *)&text_3[28 * value_8]) {
                        value_8 = value_7 + ~value_8;
                        text_3 += value_9 + 28;
                    }
                    value_7 = value_8;
                } while (value_8);
            }
            value_10 = 0x6DB6DB6DB6DB6DB7LL * ((text_3 - text_2) >> 2);
        }
        value_23 = value_5;
        value_22 = value_10;
        arg_1 = -(value_3 + value_10);
        value_21 = arg_2 - value_5;
        value_14 = arg_2;
        rotate_record_range((char **)buffer_1, text_3, (char *)result, text_1);
        if (value_23 + value_22 >= value_14 - (value_23 + value_22) - value_3) {
            pointer_6 = *(int128 **)&buffer_1[0];
            value_17 = value_20;
            merge_if_right_run(buffer_1[0], (int)text_1, (int)pointer_14, arg_1, value_21, value_20);
            text_1 = text_3;
            arg_3 = value_17;
            value_16 = value_23;
            arg_1 = value_22;
            pointer_3 = pointer_6;
            pointer_1 = pointer_15;
        } else {
            value_15 = (int)text_3;
            pointer_5 = *(int128 **)&buffer_1[0];
            arg_3 = value_20;
            merge_if_right_run((int)pointer_15, value_15, buffer_1[0], value_22, value_23, value_20);
            pointer_1 = pointer_5;
            pointer_3 = pointer_14;
            value_16 = value_21;
        }
        arg_2 = value_16;
        result = (int128 *)text_1;
        value_18 = value_16 == 0;
        value_1 = a5a;
        if (value_18)
            return result;
    }
    if (arg_1 <= arg_2) {
        if (pointer_1 != result) {
            value_19 = -arg_3;
            pointer_11 = (uint128 *)arg_3;
            pointer_12 = pointer_1;
            do {
                wide_3 = *pointer_12;
                *(uint128 *)((char *)pointer_11 + 12) = *(int128 *)((char *)pointer_12 + 12);
                *pointer_11 = wide_3;
                pointer_12 = (int128 *)((char *)pointer_12 + 28);
                pointer_11 = (uint128 *)((char *)pointer_11 + 28);
                value_19 -= 28;
            } while (pointer_12 != result);
            while (result != pointer_3) {
                if (*(uint32 *)result >= *(uint32 *)arg_3) {
                    wide_5 = *(uint128 *)arg_3;
                    *(int128 *)((char *)pointer_1 + 12) = AT(uint128, arg_3, 12);
                    *pointer_1 = wide_5;
                    arg_3 += 28;
                } else {
                    wide_4 = *result;
                    *(int128 *)((char *)pointer_1 + 12) = *(int128 *)((char *)result + 12);
                    *pointer_1 = wide_4;
                    result = (int128 *)((char *)result + 28);
                }
                pointer_1 = (int128 *)((char *)pointer_1 + 28);
                if (pointer_11 == (uint128 *)arg_3)
                    return result;
            }
            return (int128 *)memmove();
        }
    } else if (result != pointer_3) {
        pointer_7 = (int128 *)arg_3;
        pointer_8 = result;
        do {
            wide_1 = *pointer_8;
            *(int128 *)((char *)pointer_7 + 12) = *(int128 *)((char *)pointer_8 + 12);
            *pointer_7 = wide_1;
            pointer_8 = (int128 *)((char *)pointer_8 + 28);
            pointer_7 = (int128 *)((char *)pointer_7 + 28);
        } while (pointer_8 != pointer_3);
        pointer_9 = (int128 *)((char *)pointer_3 - 28);
        while (result != pointer_1) {
            if (*((uint32 *)pointer_7 - 7) < *((uint32 *)result - 7)) {
                result = (int128 *)((char *)result - 28);
                pointer_10 = result;
            } else {
                pointer_7 = (int128 *)((char *)pointer_7 - 28);
                pointer_10 = pointer_7;
            }
            wide_2 = *pointer_10;
            *(int128 *)((char *)pointer_9 + 12) = *(int128 *)((char *)pointer_10 + 12);
            *pointer_9 = wide_2;
            pointer_9 = (int128 *)((char *)pointer_9 - 28);
            if (pointer_7 == (int128 *)arg_3)
                return result;
        }
        result = 0;
        do {
            pointer_13 = (int128 *)((char *)result + (uint64)pointer_7 - 28);
            wide_8 = *pointer_13;
            *(int128 *)((char *)result + (uint64)pointer_9 + 12) = *(int128 *)((char *)pointer_13 + 12);
            *(int128 *)((char *)result + (uint64)pointer_9) = wide_8;
            result = (int128 *)((char *)result - 28);
        } while (pointer_13 != (int128 *)arg_3);
    }
    return result;
}

extern _UNKNOWN inside_4ffe6;

// Moves 56-byte records to a new buffer unless the list is empty. Careful: it goes on inside of another
// function, and this C does not show what it hands over; the ELF uses the exact code.
int64 relocate_records_56b_checked(uint64 *pointer_1, int64 arg_1) {
    int64 value_1;

    value_1 = pointer_1[1];
    if (value_1 == *pointer_1)
        continue_at(inside_4ffe6);
    return relocate_records_56b(pointer_1, (uint64 *)arg_1, AT(uint64, arg_1, 8), value_1);
}

// Moves all 56-byte records into a new buffer and swaps pointers. Careful: this C does not know where the
// original gets rax from; the ELF uses the exact code.
int64 relocate_records_56b(int64 *pointer_1, uint64 *pointer_2, int64 arg_1, int64 arg_2) {
    int64 value_1, value_2, value_3, value_4, value_5, result;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    do {
        value_2 = arg_1 - 56;
        *(uint64 *)(arg_1 - 40) = *(uint64 *)(arg_2 - 40);
        *(uint128 *)(arg_1 - 56) = *(uint128 *)(arg_2 - 56);
        *(uint64 *)(arg_2 - 40) = 0;
        *(uint128 *)(arg_2 - 56) = 0;
        *(uint64 *)(arg_1 - 32) = *(uint64 *)(arg_2 - 32);
        *(uint128 *)(arg_1 - 24) = 0;
        *(uint64 *)(arg_1 - 8) = 0;
        *(uint128 *)(arg_1 - 24) = *(uint128 *)(arg_2 - 24);
        *(uint64 *)(arg_1 - 8) = *(uint64 *)(arg_2 - 8);
        *(uint64 *)(arg_2 - 8) = 0;
        *(uint128 *)(arg_2 - 24) = 0;
        arg_1 -= 56;
        arg_2 -= 56;
    } while (arg_2 != value_1);
    pointer_2[1] = value_2;
    value_3 = *pointer_1;
    *pointer_1 = value_2;
    pointer_2[1] = value_3;
    value_4 = pointer_1[1];
    pointer_1[1] = pointer_2[2];
    pointer_2[2] = value_4;
    value_5 = pointer_1[2];
    pointer_1[2] = pointer_2[3];
    pointer_2[3] = value_5;
    result = pointer_2[1];
    *pointer_2 = result;
    return result;
}

// Destroys the records of a temporary buffer and frees it.
int64 destroy_split_buffer_56b(uint64 *pointer_1) {
    int64 result;

    result = destroy_buffer_items_56b(pointer_1);
    if (*pointer_1)
        return operator_delete();
    return result;
}

// Destroys 56-byte records from the end of a temporary buffer.
int64 destroy_buffer_items_56b(uint64 *pointer_1) {
    int64 value_1, i, value_2, value_3, result;

    value_1 = pointer_1[1];
    for (i = pointer_1[2]; i != value_1; i = pointer_1[2]) {
        value_2 = pointer_1[4];
        value_3 = i - 56;
        pointer_1[2] = value_3;
        result = destroy_icon_record(value_2, value_3);
    }
    return result;
}

// Frees a 56-byte record's list and name.
int64 destroy_icon_record(int64 arg_1, int64 arg_2) {
    int64 value_1, result;

    value_1 = AT(uint64, arg_2, 32);
    if (value_1) {
        AT(uint64, arg_2, 40) = value_1;
        result = operator_delete();
    }
    if ((*(uint8 *)arg_2 & 1) != 0)
        return operator_delete();
    return result;
}

// Fills the edges of a shape into the coverage buffer line by line.
int64 rasterize_edges_coverage(uint64 *pointer_1, const double *pointer_2, uint64 arg_1, uint32 arg_2, uint64 arg_3, int64 *pointer_3,
                               double amount_1, double amount_2, double amount_3, double amount_4, double amount_5) {
    Vec128 vector_1, vector_2, vector_3, vector_5, vector_6, vector_7, vector_9, vector_10, vector_12, vector_13;
    int64 value_1, array_20b, value_9, value_10, value_11, value_12, value_13, value_14, value_16, value_17, result, operator_new_2,
        value_21, value_22;
    int64 value_23, value_24, value_25, operator_new_3, operator_new_4, value_28, value_29, value_30;
    uint64 value_2, value_3, value_7, value_8, value_15, value_19, value_20, value_31, value_32;
    uint32 value_4, value_5, transform_shape_color_2, value_18, round_float_to_int_2, transform_shape_color_3, value_26,
        round_float_to_int_6, value_33, value_35;
    int value_6, round_float_to_int_3, round_float_to_int_4, round_float_to_int_7, round_float_to_int_8, value_27, value_34;
    uint8 round_float_to_int_5, round_float_to_int_9;
    double amount_6, fmaxf_2;
    Vec128 vector_4, vector_8, vector_11;
    float amount_7, amount_8;
    int128 wide_1, wide_2, wide_3;
    uint32 *pointer_4;
    uint32 *pointer_5;
    Vec128 *pointer_6;
    uint64 *pointer_7;
    uint32 *pointer_8;
    uint32 *pointer_9;
    uint64 *pointer_10;
    uint64 buffer_1[2];
    int128 *pointer_11;
    int64 *pointer_12;
    const double *pointer_13;
    uint64 *pointer_14;
    uint64 buffer_2[6];

    // Never set in the original either: leftovers of the registers.
    value_27 = 0;
    pointer_10 = 0;
    pointer_12 = pointer_3;
    value_34 = arg_3;
    value_35 = arg_2;
    value_31 = arg_1;
    pointer_13 = pointer_2;
    vector_1.m128_u64[0] = 0;
    wide_3 = 0;
    buffer_2[0] = 0;
    value_30 = 0;
    wide_1 = 0;
    value_1 = *pointer_1;
    pointer_14 = pointer_1;
    if (pointer_1[1] != value_1) {
        value_2 = 1;
        do {
            if (*(uint32 *)(value_1 + 4 * value_2 - 4)) {
                value_3 = wide_3;
                *((uint64 *)&wide_3 + 1) = wide_3;
                pointer_4 = (uint32 *)pointer_14[6];
                pointer_5 = (uint32 *)pointer_14[7];
                if (pointer_4 != pointer_5) {
                    do {
                        value_4 = pointer_4[4];
                        value_5 = pointer_4[5];
                        if ((value_5 == (uint32)value_2 || value_4 == (uint32)value_2) && value_4 != value_5) {
                            *(Vec128 *)&amount_2 = mm_loaddup_pd(pointer_13 + 1);
                            *(Vec128 *)&amount_3 = mm_loaddup_pd(pointer_13 + 2);
                            *(Vec128 *)&amount_4 =
                                mm_mul_ps(mm_shuffle_ps((Vec128)*pointer_4, (Vec128)pointer_4[2], 0), (Vec128)mm_loaddup_pd(pointer_13));
                            vector_1 = (Vec128)pointer_4[3];
                            vector_2 =
                                mm_add_ps(mm_add_ps(mm_mul_ps(mm_shuffle_ps((Vec128)pointer_4[1], vector_1, 0), *(Vec128 *)&amount_2),
                                                    *(Vec128 *)&amount_4),
                                          *(Vec128 *)&amount_3);
                            value_6 = 2 * (value_5 == (uint32)value_2) - 1;
                            if (value_3 >= buffer_2[0]) {
                                value_7 = 0xCCCCCCCCCCCCCCCDLL * ((int64)(value_3 - wide_3) >> 2);
                                value_8 = value_7 + 1;
                                if (value_7 + 1 > 0xCCCCCCCCCCCCCCCLL) {
                                    throw_vector_length_error_20b();
                                    return fill_coverage_from_edges((float **)&wide_3, value_8, value_27, pointer_10,
                                                                    *(double *)vector_1.m128_u64);
                                }
                                if (0x999999999999999ALL * ((int64)(buffer_2[0] - wide_3) >> 2) > value_8)
                                    value_8 = 0x999999999999999ALL * ((int64)(buffer_2[0] - wide_3) >> 2);
                                if (0xCCCCCCCCCCCCCCCDLL * ((int64)(buffer_2[0] - wide_3) >> 2) >= 0x666666666666666LL)
                                    value_8 = 0xCCCCCCCCCCCCCCCLL;
                                if (value_8) {
                                    vector_13 = vector_2;
                                    array_20b = allocate_array_20b(buffer_2, value_8);
                                    vector_2 = vector_13;
                                } else {
                                    array_20b = 0;
                                    value_9 = 0;
                                }
                                value_10 = 5 * value_7;
                                pointer_6 = (Vec128 *)(array_20b + 20 * value_7);
                                *pointer_6 = vector_2;
                                pointer_6[1].m128_i32[0] = value_6;
                                value_11 = *((uint64 *)&wide_3 + 1);
                                value_12 = wide_3;
                                if (*((uint64 *)&wide_3 + 1) != (uint64)wide_3) {
                                    do {
                                        pointer_6[-1].m128_i32[3] = *(uint32 *)(value_11 - 4);
                                        vector_1 = *(Vec128 *)(value_11 - 20);
                                        *(Vec128 *)((char *)pointer_6 - 20) = vector_1;
                                        pointer_6 = (Vec128 *)((char *)pointer_6 - 20);
                                        value_11 -= 20;
                                    } while (value_11 != value_12);
                                    value_11 = wide_3;
                                }
                                value_3 = array_20b + 20 * value_7 + 20;
                                *(uint64 *)&wide_3 = pointer_6;
                                *((uint64 *)&wide_3 + 1) = array_20b + 4 * value_10 + 20;
                                buffer_2[0] = array_20b + 20 * value_9;
                                if (value_11)
                                    operator_delete();
                            } else {
                                *(Vec128 *)value_3 = vector_2;
                                AT(uint32, value_3, 16) = value_6;
                                value_3 += 20LL;
                            }
                            *((uint64 *)&wide_3 + 1) = value_3;
                        }
                        pointer_4 += 7;
                    } while (pointer_4 != pointer_5);
                    if ((uint64)wide_3 != value_3) {
                        fill_coverage_from_edges((float **)&wide_3, value_35, value_34, &wide_1, *(double *)vector_1.m128_u64);
                        transform_shape_color_2 =
                            ((int64 (*)())transform_shape_color)(value_31, *(uint32 *)(*pointer_14 + 4 * value_2 - 4),
                                                                 *(double *)vector_1.m128_u64, amount_2, amount_3, amount_4);
                        HIGH32(amount_2) = 0;
                        *(float *)&amount_2 = (float)(uint8)transform_shape_color_2 / *(float *)&int_16c898;
                        value_13 = pointer_12[1];
                        *(uint64 *)&vector_11.m128d_f64[0] = *pointer_12;
                        value_14 = value_13 - *(uint64 *)&vector_11.m128d_f64[0];
                        if (value_14) {
                            *(float *)vector_8.m128d_f64 = (float)HIGH8(transform_shape_color_2);
                            vector_9.m128_f32[0] = (float)BYTE2(transform_shape_color_2);
                            vector_10.m128_f32[0] = (float)BYTE1(transform_shape_color_2);
                            value_15 = wide_1;
                            value_16 = (value_14 >> 2 == 0) + (value_14 >> 2);
                            value_17 = 0;
                            LOW32(wide_2) = LOW32(amount_2);
                            vector_7.m128_u64[0] = value_16;
                            value_32 = wide_1;
                            do {
                                *(uint64 *)&amount_3 = (uint32)int_16c594;
                                *(float *)&amount_3 =
                                    AS(float, fminf(AS(vec_f4, *(float *)&int_16c594), AS(vec_f4, *(float *)(value_15 + 4 * value_17))) *
                                                  *(float *)&amount_2);
                                vector_1.m128_u64[0] = 0;
                                if (*(float *)&amount_3 > 0.0) {
                                    value_18 = *(uint32 *)(*(uint64 *)&vector_11.m128d_f64[0] + 4 * value_17);
                                    vector_13.m128_f32[0] = *(float *)&int_16c594 - *(float *)&amount_3;
                                    vector_12.m128_i32[0] = LOW32(amount_3);
                                    round_float_to_int_2 =
                                        (uint32)round_float_to_int(
                                            (float)(*(float *)&amount_3 * *(float *)&int_16c898) +
                                            (float)((float)HIGH8(value_18) * (float)(*(float *)&int_16c594 - *(float *)&amount_3)))
                                        << 24;
                                    round_float_to_int_3 =
                                        round_float_to_int_2 |
                                        ((uint8)round_float_to_int((float)(*(float *)vector_8.m128d_f64 * vector_12.m128_f32[0]) +
                                                                   (float)((float)BYTE2(value_18) * vector_13.m128_f32[0]))
                                         << 16);
                                    round_float_to_int_4 =
                                        round_float_to_int_3 |
                                        (uint16)((uint16)round_float_to_int((float)(vector_9.m128_f32[0] * vector_12.m128_f32[0]) +
                                                                            (float)((float)BYTE1(value_18) * vector_13.m128_f32[0]))
                                                 << 8);
                                    value_19 = vector_12.m128_u32[0];
                                    *(float *)&value_19 = (float)(vector_12.m128_f32[0] * vector_10.m128_f32[0]) +
                                                          (float)((float)(uint8)value_18 * vector_13.m128_f32[0]);
                                    vector_1.m128_u64[0] = value_19;
                                    round_float_to_int_5 = round_float_to_int(*(float *)&value_19);
                                    value_16 = vector_7.m128_u64[0];
                                    *(uint64 *)&amount_2 = (uint32)wide_2;
                                    *(uint32 *)(*(uint64 *)&vector_11.m128d_f64[0] + 4 * value_17) =
                                        round_float_to_int_4 | round_float_to_int_5;
                                    value_15 = value_32;
                                }
                                ++value_17;
                            } while (value_16 != value_17);
                        }
                    }
                }
            }
            ++value_2;
            value_1 = *pointer_14;
        } while (value_2 <= (int64)(pointer_14[1] - *pointer_14) >> 2);
    }
    pointer_7 = pointer_14;
    result = pointer_14[3];
    if (pointer_14[4] != result) {
        amount_8 = fsqrt(AS_FLOAT(AS_UINT32((float)(*(float *)pointer_13 * *((float *)pointer_13 + 3)) -
                                            (float)(*((float *)pointer_13 + 2) * *((float *)pointer_13 + 1))) &
                                  block_16bde0));
        value_20 = 1;
        do {
            *((uint64 *)&wide_3 + 1) = wide_3;
            *(uint64 *)&amount_6 = *(uint32 *)(result + 8 * value_20 - 8);
            *(float *)&amount_6 = *(float *)&amount_6 * amount_8;
            *(uint64 *)&fmaxf_2 = (uint32)int_16c594;
            *(float *)&fmaxf_2 =
                AS(float, fmaxf(AS(vec_f4, *(float *)&int_16c594), AS(vec_f4, *(float *)&amount_6)) * *(float *)&int_16c700);
            value_33 = LOW32(fmaxf_2);
            pointer_11 = &wide_3;
            buffer_1[0] = &value_33;
            buffer_1[1] = &pointer_11;
            pointer_8 = (uint32 *)pointer_7[6];
            pointer_9 = (uint32 *)pointer_7[7];
            if (pointer_8 != pointer_9) {
                do {
                    if (pointer_8[6] == (uint32)value_20) {
                        *(Vec128 *)&amount_4 =
                            mm_mul_ps(mm_shuffle_ps((Vec128)*pointer_8, (Vec128)pointer_8[2], 0), (Vec128)mm_loaddup_pd(pointer_13));
                        vector_3 = mm_add_ps(mm_add_ps(mm_mul_ps(mm_shuffle_ps((Vec128)pointer_8[1], (Vec128)pointer_8[3], 0),
                                                                 (Vec128)mm_loaddup_pd(pointer_13 + 1)),
                                                       *(Vec128 *)&amount_4),
                                             (Vec128)mm_loaddup_pd(pointer_13 + 2));
                        vector_4 = mm_unpackhi_pd((Vec128)vector_3, (Vec128)vector_3);
                        vector_11 = vector_4;
                        *(float *)vector_4.m128d_f64 = *(float *)vector_4.m128d_f64 - vector_3.m128_f32[0];
                        vector_13 = vector_3;
                        *(Vec128 *)&amount_3 = mm_shuffle_ps(vector_3, vector_3, 255);
                        wide_2 = *(uint128 *)&amount_3;
                        vector_7 = mm_movehdup_ps(vector_3);
                        *(float *)&amount_3 = *(float *)&amount_3 - vector_7.m128_f32[0];
                        vector_8 = vector_4;
                        vector_12 = *(Vec128 *)&amount_3;
                        *(float *)vector_4.m128d_f64 = hypotf(*(float *)vector_4.m128d_f64, *(float *)&amount_3);
                        if (*(float *)vector_4.m128d_f64 > *(float *)&int_16c598) {
                            vector_12 = mm_xor_ps(vector_12, (Vec128)block_16c1e0);
                            vector_9 = (Vec128)value_33;
                            vector_10 = (Vec128)vector_4;
                            operator_new_2 = operator_new(32);
                            operator_new_3 = operator_new_2;
                            value_28 = operator_new_2 + 32;
                            *(Vec128 *)&amount_3 = mm_mul_ps(
                                mm_shuffle_ps(vector_9, vector_9, 0),
                                mm_div_ps((Vec128)mm_movedup_pd((Vec128)mm_insert_ps(vector_12, (Vec128)LOW32(vector_8.m128d_f64[0]), 28)),
                                          mm_shuffle_ps(vector_10, vector_10, 0)));
                            vector_5 = vector_13;
                            *(Vec128 *)operator_new_2 = mm_add_ps(vector_13, *(Vec128 *)&amount_3);
                            vector_6 = mm_sub_ps(mm_shuffle_ps(vector_5, vector_5, 78), *(Vec128 *)&amount_3);
                            AT(Vec128, operator_new_2, 16) = vector_6;
                            operator_new_4 = operator_new_2 + 32;
                            join_edge_segments(&pointer_11, &operator_new_3, *(double *)vector_6.m128_u64, *(double *)vector_5.m128_u64);
                            if (operator_new_3) {
                                operator_new_4 = operator_new_3;
                                operator_delete();
                            }
                        }
                        flatten_curves_to_edges(buffer_1, AS(vec_f4, *(double *)vector_13.m128_u64),
                                                AS(vec_f4, *(double *)vector_7.m128_u64));
                        amount_6 = vector_11.m128d_f64[0];
                        fmaxf_2 = *(double *)&wide_2;
                        flatten_curves_to_edges(buffer_1, AS(vec_f4, vector_11.m128d_f64[0]), AS(vec_f4, *(double *)&wide_2));
                    }
                    pointer_8 += 7;
                } while (pointer_8 != pointer_9);
                if ((uint64)wide_3 != *((uint64 *)&wide_3 + 1)) {
                    fill_coverage_from_edges((float **)&wide_3, value_35, value_34, &wide_1, amount_6);
                    transform_shape_color_3 = ((int64 (*)())transform_shape_color)(value_31, *(uint32 *)(pointer_14[3] + 8 * value_20 - 4),
                                                                                   amount_6, fmaxf_2, amount_3, amount_4);
                    amount_7 = (float)(uint8)transform_shape_color_3 / *(float *)&int_16c898;
                    value_21 = pointer_12[1];
                    *(uint64 *)&vector_11.m128d_f64[0] = *pointer_12;
                    value_22 = value_21 - *(uint64 *)&vector_11.m128d_f64[0];
                    if (value_22) {
                        *(float *)vector_8.m128d_f64 = (float)HIGH8(transform_shape_color_3);
                        vector_9.m128_f32[0] = (float)BYTE2(transform_shape_color_3);
                        vector_10.m128_f32[0] = (float)BYTE1(transform_shape_color_3);
                        value_23 = wide_1;
                        value_24 = (value_22 >> 2 == 0) + (value_22 >> 2);
                        value_25 = 0;
                        value_32 = value_20;
                        *(float *)&wide_2 = amount_7;
                        vector_7.m128_u64[0] = value_24;
                        value_29 = wide_1;
                        do {
                            *(uint64 *)&amount_3 = (uint32)int_16c594;
                            *(float *)&amount_3 =
                                AS(float,
                                   fminf(AS(vec_f4, *(float *)&int_16c594), AS(vec_f4, *(float *)(value_23 + 4 * value_25))) * amount_7);
                            if (*(float *)&amount_3 > 0.0) {
                                value_26 = *(uint32 *)(*(uint64 *)&vector_11.m128d_f64[0] + 4 * value_25);
                                vector_13.m128_f32[0] = *(float *)&int_16c594 - *(float *)&amount_3;
                                vector_12.m128_i32[0] = LOW32(amount_3);
                                round_float_to_int_6 =
                                    (uint32)round_float_to_int(
                                        (float)(*(float *)&amount_3 * *(float *)&int_16c898) +
                                        (float)((float)HIGH8(value_26) * (float)(*(float *)&int_16c594 - *(float *)&amount_3)))
                                    << 24;
                                round_float_to_int_7 =
                                    round_float_to_int_6 |
                                    ((uint8)round_float_to_int((float)(*(float *)vector_8.m128d_f64 * vector_12.m128_f32[0]) +
                                                               (float)((float)BYTE2(value_26) * vector_13.m128_f32[0]))
                                     << 16);
                                round_float_to_int_8 =
                                    round_float_to_int_7 |
                                    (uint16)((uint16)round_float_to_int((float)(vector_9.m128_f32[0] * vector_12.m128_f32[0]) +
                                                                        (float)((float)BYTE1(value_26) * vector_13.m128_f32[0]))
                                             << 8);
                                round_float_to_int_9 = round_float_to_int((float)(vector_12.m128_f32[0] * vector_10.m128_f32[0]) +
                                                                          (float)((float)(uint8)value_26 * vector_13.m128_f32[0]));
                                value_24 = vector_7.m128_u64[0];
                                amount_7 = *(float *)&wide_2;
                                value_20 = value_32;
                                *(uint32 *)(*(uint64 *)&vector_11.m128d_f64[0] + 4 * value_25) =
                                    round_float_to_int_8 | round_float_to_int_9;
                                value_23 = value_29;
                            }
                            ++value_25;
                        } while (value_24 != value_25);
                    }
                }
            }
            ++value_20;
            pointer_7 = pointer_14;
            result = pointer_14[3];
        } while (value_20 <= (pointer_14[4] - result) >> 3);
    }
    if ((uint64)wide_1) {
        *((uint64 *)&wide_1 + 1) = wide_1;
        result = operator_delete();
    }
    if ((uint64)wide_3) {
        *((uint64 *)&wide_3 + 1) = wide_3;
        return operator_delete();
    }
    return result;
}

// Collects edge crossings per sample line, sorts them and fills the covered spans.
#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/modhost/fonts.s.
int64 fill_coverage_from_edges(float **pointer_1, int arg_1, int arg_2, uint64 *pointer_2, double amount_1) {
    int64 value_1, result, value_2, value_7, edge_array, value_9, value_10, value_11, value_12, value_13, value_15, value_16, value_18,
        value_19;
    int64 value_21, value_22, fmaxf_4, value_23, value_24, value_25, value_26;
    float amount_2, amount_3, fmaxf_2, amount_4, fminf_2, fmaxf_3, fmaxf_5, fminf_3, amount_5, fmaxf_6, amount_6;
    uint64 value_3, value_8, value_14, value_17, value_28;
    Vec128 vector_1;
    int value_4, value_5, value_20, value_27;
    bool value_6;
    int128 wide_1;
    char value_29;
    uint32 value_30;
    float *pointer_3;
    float *pointer_4;
    uint64 *pointer_5;

    value_1 = arg_1;
    value_30 = arg_2;
    LOW32(wide_1) = 0;
    result = vector_assign_int_value(pointer_2, arg_1 * (int64)arg_2, (int *)&wide_1, amount_1);
    wide_1 = 0;
    value_28 = 0;
    if (arg_2 > 0) {
        fmaxf_6 = (float)arg_1;
        value_25 = value_30;
        value_26 = 4LL * arg_1;
        value_2 = 0;
        amount_2 = *(float *)&int_16c6b0;
        value_3 = 0;
        result = 0;
        pointer_5 = pointer_2;
        do {
            value_24 = result;
            vector_1.m128_i32[1] = 0;
            vector_1.m128_f32[0] = (float)(int)result;
            amount_6 = (float)(int)result;
            value_4 = 0;
            value_23 = value_2;
            do {
                value_27 = value_4;
                *((uint64 *)&wide_1 + 1) = value_3;
                pointer_3 = *pointer_1;
                pointer_4 = pointer_1[1];
                if (*pointer_1 != pointer_4) {
                    amount_3 = (float)((float)((float)value_4 + *(float *)&int_16c700) * amount_2) + amount_6;
                    *(float *)&value_30 = amount_3;
                    do {
                        fmaxf_2 = pointer_3[1];
                        vector_1.m128_u64[0] = *((uint32 *)pointer_3 + 3);
                        if (fmaxf_2 != vector_1.m128_f32[0] && fminf(fmaxf_2, vector_1.m128_f32[0]) <= amount_3 &&
                            amount_3 < fmaxf(vector_1.m128_f32[0], fmaxf_2)) {
                            value_5 = -*((uint32 *)pointer_3 + 4);
                            value_6 = vector_1.m128_f32[0] <= fmaxf_2;
                            vector_1.m128_f32[0] = vector_1.m128_f32[0] - fmaxf_2;
                            if (!value_6)
                                value_5 = *((uint32 *)pointer_3 + 4);
                            amount_4 =
                                (float)((float)((float)(pointer_3[2] - *pointer_3) * (float)(amount_3 - fmaxf_2)) / vector_1.m128_f32[0]) +
                                *pointer_3;
                            if (value_3 >= value_28) {
                                value_7 = (int64)(value_3 - wide_1) >> 3;
                                if ((uint64)(value_7 + 1) > 0x1FFFFFFFFFFFFFFFLL) {
                                    throw_vector_length_error_edges();
                                    __debugbreak();
                                }
                                value_8 = (int64)(value_28 - wide_1) >> 2;
                                if (value_8 <= value_7 + 1)
                                    value_8 = value_7 + 1;
                                if (value_28 - (uint64)wide_1 >= 0x7FFFFFFFFFFFFFF8LL)
                                    value_8 = 0x1FFFFFFFFFFFFFFFLL;
                                if (value_8) {
                                    amount_5 = (float)((float)((float)(pointer_3[2] - *pointer_3) * (float)(amount_3 - fmaxf_2)) /
                                                       vector_1.m128_f32[0]) +
                                               *pointer_3;
                                    edge_array = allocate_edge_array(&value_28, value_8);
                                    amount_4 = amount_5;
                                } else {
                                    edge_array = 0;
                                    value_9 = 0;
                                }
                                value_10 = edge_array + 8 * value_7;
                                *(float *)value_10 = amount_4;
                                AT(uint32, value_10, 4) = value_5;
                                value_11 = *((uint64 *)&wide_1 + 1);
                                value_12 = wide_1;
                                if (*((uint64 *)&wide_1 + 1) != (uint64)wide_1) {
                                    do {
                                        value_13 = *(uint64 *)(value_11 - 8);
                                        value_11 -= 8;
                                        *(uint64 *)(value_10 - 8) = value_13;
                                        value_10 -= 8;
                                    } while (value_11 != value_12);
                                    value_11 = wide_1;
                                }
                                value_3 = edge_array + 8 * value_7 + 8;
                                *(uint64 *)&wide_1 = value_10;
                                *((uint64 *)&wide_1 + 1) = value_3;
                                value_28 = edge_array + 8 * value_9;
                                if (value_11)
                                    operator_delete();
                                amount_3 = *(float *)&value_30;
                            } else {
                                *(float *)value_3 = amount_4;
                                AT(uint32, value_3, 4) = value_5;
                                value_3 += 8LL;
                            }
                            *((uint64 *)&wide_1 + 1) = value_3;
                        }
                        pointer_3 += 5;
                    } while (pointer_3 != pointer_4);
                }
                _BitScanReverse64(&value_14, (int64)(value_3 - wide_1) >> 3);
                value_15 = (2 * ((uint32)value_14 ^ 0x3F)) ^ 0x7ELL;
                value_16 = 0;
                if (value_3 != (uint64)wide_1)
                    value_16 = value_15;
                sort_edge_crossings(wide_1, value_3, &value_29, value_16, 1, *(double *)vector_1.m128_u64);
                amount_2 = *(float *)&int_16c6b0;
                value_3 = wide_1;
                value_17 = (int64)(*((uint64 *)&wide_1 + 1) - wide_1) >> 3;
                if (value_17 >= 2) {
                    value_18 = 0;
                    value_19 = 1;
                    value_20 = 0;
                    do {
                        value_21 = value_18;
                        value_18 = value_19;
                        value_20 += *(uint32 *)(value_3 + 8 * value_21 + 4);
                        if (value_20) {
                            vector_1 = 0;
                            vector_1.m128_f32[0] = fmaxf(0.0, *(float *)(value_3 + 8 * value_21));
                            if ((int)vector_1.m128_f32[0] < arg_1) {
                                fminf_2 = fminf(fmaxf_6, *(float *)(value_3 + 8 * value_19));
                                fmaxf_3 = mm_cvtepi32_ps(mm_cvttps_epi32(vector_1)).m128_f32[0];
                                if (fminf_2 > fmaxf_3) {
                                    value_22 = value_23 + *pointer_5;
                                    fmaxf_4 = (int)vector_1.m128_f32[0] + 1LL;
                                    do {
                                        fmaxf_5 = fmaxf(fmaxf_3, vector_1.m128_f32[0]);
                                        fmaxf_3 = (float)(int)fmaxf_4;
                                        fminf_3 = fminf((float)(int)fmaxf_4, fminf_2);
                                        if (fminf_3 > fmaxf_5)
                                            *(float *)(value_22 + 4 * fmaxf_4 - 4) =
                                                (float)((float)(fminf_3 - fmaxf_5) * amount_2) + *(float *)(value_22 + 4 * fmaxf_4 - 4);
                                        if (fmaxf_4 >= value_1)
                                            break;
                                        ++fmaxf_4;
                                    } while (fminf_2 > fmaxf_3);
                                }
                            }
                        }
                        value_19 = value_18 + 1;
                    } while (value_18 + 1 != value_17);
                }
                value_4 = value_27 + 1;
            } while (value_27 != 3);
            result = value_24 + 1;
            value_2 = value_26 + value_23;
        } while (value_24 + 1 != value_25);
        if ((uint64)wide_1) {
            *((uint64 *)&wide_1 + 1) = wide_1;
            return operator_delete();
        }
    }
    return result;
}
#endif

// Applies a color transform to a packed color and clamps it.
int64 transform_shape_color(const Vec128 *pointer_1, uint32 arg_1) {
    Vec128 vector_1, vector_2;

    vector_1 =
        mm_mullo_epi32(mm_loadu_si128(pointer_1),
                       mm_insert_epi32(mm_insert_epi32(mm_insert_epi32(mm_cvtsi32_si128(HIGH8(arg_1)), BYTE2(arg_1), 1), BYTE1(arg_1), 2),
                                       (uint8)arg_1, 3));
    vector_2 = mm_max_epi32(
        (Vec128)0LL,
        mm_min_epi32(mm_add_epi32(mm_srai_epi32(mm_add_epi32(mm_srli_epi32(mm_srai_epi32(vector_1, 0x1Fu), 0x18u), vector_1), 8u),
                                  mm_loadu_si128(pointer_1 + 1)),
                     (Vec128)block_16c1d0));
    return (mm_cvtsi128_si32(vector_2) << 24) | (mm_extract_epi32(vector_2, 1) << 16) | (mm_extract_epi32(vector_2, 2) << 8) |
           (uint32)mm_extract_epi32(vector_2, 3);
}

// Chains line segments with matching ends into contours.
int64 join_edge_segments(uint64 *pointer_1, int64 *pointer_2, double amount_1, double amount_2) {
    int64 result, value_1, value_3, value_4, value_5, value_17, array_20b, value_22, value_23, value_24;
    uint64 value_2, value_6, value_7, value_8, value_10, value_11, value_16, value_18, value_19, value_20, value_21;
    float amount_3;
    bool value_9;
    int value_12, value_13, value_14, value_15, value_25, value_26;
    int64 *pointer_3;
    uint32 *pointer_4;
    uint32 *pointer_5;
    uint64 *pointer_6;

    result = *pointer_2;
    value_1 = pointer_2[1] - *pointer_2;
    if (value_1) {
        value_2 = value_1 >> 3;
        amount_3 = 0.0;
        value_3 = 1;
        do {
            value_4 = 0;
            if (value_2 != value_3)
                value_4 = value_3;
            amount_3 = amount_3 + (float)((float)(*(float *)(result + 8 * value_3 - 8) * *(float *)(result + 8 * value_4 + 4)) -
                                          (float)(*(float *)(result + 8 * value_3 - 4) * *(float *)(result + 8 * value_4)));
            value_5 = value_3 - ((value_2 == 0) + value_2) + 1;
            ++value_3;
        } while (value_5 != 1);
        if (pointer_2[1] != result) {
            value_6 = 0xCCCCCCCCCCCCCCCLL;
            value_7 = 0;
            pointer_6 = pointer_1;
            do {
                value_8 = value_7++;
                value_9 = value_7 == value_2;
                value_10 = 0;
                if (!value_9)
                    value_10 = value_7;
                value_11 = value_10;
                if (amount_3 >= 0.0)
                    value_10 = value_8;
                else
                    value_11 = value_8;
                pointer_3 = (int64 *)*pointer_1;
                value_12 = *(uint32 *)(result + 8 * value_10);
                value_13 = *(uint32 *)(result + 8 * value_10 + 4);
                value_14 = *(uint32 *)(result + 8 * value_11);
                value_15 = *(uint32 *)(result + 8 * value_11 + 4);
                pointer_4 = *(uint32 **)(*pointer_1 + 8LL);
                value_16 = *(uint64 *)(*pointer_1 + 16LL);
                if ((uint64)pointer_4 >= value_16) {
                    value_18 = 0xCCCCCCCCCCCCCCCDLL * (((int64)pointer_4 - *pointer_3) >> 2);
                    value_19 = value_18 + 1;
                    if (value_18 + 1 > value_6) {
                        throw_vector_length_error_20b();
                        __debugbreak();
                    }
                    value_20 = 0xCCCCCCCCCCCCCCCDLL * ((int64)(value_16 - *pointer_3) >> 2);
                    if (2 * value_20 > value_19)
                        value_19 = 2 * value_20;
                    value_21 = value_6;
                    if (value_20 >= 0x666666666666666LL)
                        value_19 = value_6;
                    if (value_19) {
                        value_25 = value_13;
                        value_26 = value_12;
                        array_20b = allocate_array_20b((int64)(pointer_3 + 2), value_19);
                        value_12 = value_26;
                        value_13 = value_25;
                    } else {
                        array_20b = 0;
                        value_22 = 0;
                    }
                    pointer_5 = (uint32 *)(array_20b + 20 * value_18);
                    *pointer_5 = value_12;
                    pointer_5[1] = value_13;
                    pointer_5[2] = value_14;
                    pointer_5[3] = value_15;
                    pointer_5[4] = 1;
                    value_23 = *pointer_3;
                    value_24 = pointer_3[1];
                    if (value_24 != *pointer_3) {
                        do {
                            *(pointer_5 - 1) = *(uint32 *)(value_24 - 4);
                            *(uint128 *)(pointer_5 - 5) = *(uint128 *)(value_24 - 20);
                            pointer_5 -= 5;
                            value_24 -= 20;
                        } while (value_24 != value_23);
                        value_24 = *pointer_3;
                    }
                    value_17 = array_20b + 20 * value_18 + 20;
                    *pointer_3 = (int64)pointer_5;
                    pointer_3[1] = value_17;
                    pointer_3[2] = array_20b + 20 * value_22;
                    if (value_24)
                        operator_delete();
                    value_6 = value_21;
                    pointer_1 = pointer_6;
                } else {
                    *pointer_4 = value_12;
                    pointer_4[1] = value_13;
                    pointer_4[2] = value_14;
                    pointer_4[3] = value_15;
                    pointer_4[4] = 1;
                    value_17 = (int64)(pointer_4 + 5);
                }
                pointer_3[1] = value_17;
                result = *pointer_2;
                value_2 = (pointer_2[1] - *pointer_2) >> 3;
            } while (value_7 < value_2);
        }
    }
    return result;
}

// Splits curves into eight line steps and passes them on as edges.
int64 flatten_curves_to_edges(uint32 **pointer_1, vec_f4 vector_1_in, vec_f4 vector_2_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2 = {.f4 = vector_2_in};
    int i;
    Vec128 vector_3, vector_4, vector_5, inserted;
    int64 value_1, point_array, value_3, value_4, value_5, value_6, result;
    uint64 value_2;
    int128 wide_1;
    double *pointer_2;
    uint32 *pointer_3;
    double *pointer_4;
    uint64 buffer_1[6];

    wide_1 = 0;
    buffer_1[0] = 0;
    inserted = mm_insert_ps(vector_1, vector_2, 16);
    pointer_2 = 0;
    for (i = 0; i != 8; ++i) {
        pointer_3 = *pointer_1;
        vector_3 = AS(Vec128, 0);
        vector_3.m128_f32[0] = (float)i * *(float *)&fonts_int_16c7c8;
        import_thunk_math_1e0();
        import_thunk_math_268();
        vector_4 = mm_moveldup_ps((Vec128)*pointer_3);
        vector_5 = mm_add_ps(mm_mul_ps(mm_insert_ps(vector_3, (Vec128)vector_3.m128_u32[0], 16), vector_4), inserted);
        if ((uint64)pointer_2 >= buffer_1[0]) {
            value_1 = (int64)((int64)pointer_2 - wide_1) >> 3;
            if ((uint64)(value_1 + 1) > 0x1FFFFFFFFFFFFFFFLL) {
                throw_vector_length_error_points();
                return throw_vector_length_error_20b();
            }
            value_2 = (int64)(buffer_1[0] - wide_1) >> 2;
            if (value_2 <= value_1 + 1)
                value_2 = value_1 + 1;
            if (buffer_1[0] - (uint64)wide_1 >= 0x7FFFFFFFFFFFFFF8LL)
                value_2 = 0x1FFFFFFFFFFFFFFFLL;
            if (value_2) {
                point_array = allocate_point_array(buffer_1, value_2);
            } else {
                point_array = 0;
                value_3 = 0;
            }
            pointer_4 = (double *)(point_array + 8 * value_1);
            mm_storel_ps(pointer_4, vector_5);
            value_4 = *((uint64 *)&wide_1 + 1);
            value_5 = wide_1;
            if (*((uint64 *)&wide_1 + 1) != (uint64)wide_1) {
                do {
                    value_6 = *(uint64 *)(value_4 - 8);
                    value_4 -= 8;
                    *((uint64 *)pointer_4-- - 1) = value_6;
                } while (value_4 != value_5);
                value_4 = wide_1;
            }
            pointer_2 = (double *)(point_array + 8 * value_1 + 8);
            *(uint64 *)&wide_1 = pointer_4;
            *((uint64 *)&wide_1 + 1) = pointer_2;
            buffer_1[0] = point_array + 8 * value_3;
            if (value_4)
                operator_delete();
        } else {
            mm_storel_ps(pointer_2++, vector_5);
        }
        *((uint64 *)&wide_1 + 1) = pointer_2;
    }
    result = join_edge_segments(pointer_1[1], (int64 *)&wide_1, *(double *)vector_5.m128_u64, *(double *)vector_4.m128_u64);
    if ((uint64)wide_1) {
        *((uint64 *)&wide_1 + 1) = wide_1;
        return operator_delete();
    }
    return result;
}

// Introsort of crossings by position and direction.
uint64 sort_edge_crossings(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int arg_5, double amount_1) {
    int64 value_1, value_3, value_4, value_5, value_6, value_8, value_9, value_11, value_13, value_14, value_15, value_16, value_17;
    uint64 result, value_2;
    int value_7, value_10, value_18;
    double amount_2;
    float amount_3, amount_4;
    char value_12;

    value_18 = arg_5;
LABEL_2:
    value_17 = arg_2 - 8;
    value_14 = arg_2 - 16;
    value_15 = arg_2 - 24;
    value_1 = 1 - arg_4;
    value_13 = arg_2;
    while (2) {
        result = (arg_2 - arg_1) >> 3;
        switch (result) {
        case 0uLL:
        case 1uLL:
            return result;
        case 2uLL:
            amount_3 = *(float *)(arg_2 - 8);
            amount_4 = *(float *)arg_1;
            if (*(float *)arg_1 > amount_3) {
                result = AT(uint32, arg_1, 4);
                value_10 = *(uint32 *)(arg_2 - 4);
            LABEL_25:
                *(float *)arg_1 = amount_3;
                *(float *)(arg_2 - 8) = amount_4;
                AT(uint32, arg_1, 4) = value_10;
                *(uint32 *)(arg_2 - 4) = result;
                return result;
            }
            if (amount_3 <= amount_4) {
                value_10 = *(uint32 *)(arg_2 - 4);
                result = AT(uint32, arg_1, 4);
                if (value_10 < (int)result)
                    goto LABEL_25;
            }
            return result;
        case 3uLL:
            return sort_three_crossings(arg_1, arg_1 + 8, value_17, amount_1);
        case 4uLL:
            return sort_four_crossings(arg_1, arg_1 + 8, arg_1 + 16, value_17, arg_3, amount_1);
        case 5uLL:
            return sort_five_crossings(arg_1, arg_1 + 8, arg_1 + 16, arg_1 + 24, value_17, arg_3, amount_1);
        default:
            if ((int64)result <= 23) {
                if ((value_18 & 1) != 0)
                    return insertion_sort_crossings(arg_1, arg_2);
                else
                    return insertion_sort_crossings_unguarded(arg_1, arg_2);
            } else {
                if (value_1 != 1) {
                    value_16 = value_1;
                    value_2 = result >> 1;
                    value_3 = arg_1 + 8 * (result >> 1);
                    if (result < 0x81) {
                        sort_three_crossings(arg_1 + 8 * (result >> 1), arg_1, value_17, amount_1);
                    } else {
                        sort_three_crossings(arg_1, arg_1 + 8 * (result >> 1), value_17, amount_1);
                        value_4 = arg_1 + 8 * value_2 - 8;
                        sort_three_crossings(arg_1 + 8, value_4, value_14, amount_1);
                        value_5 = arg_1 + 8 * value_2 + 8;
                        sort_three_crossings(arg_1 + 16, value_5, value_15, amount_1);
                        value_6 = value_4;
                        arg_2 = value_13;
                        sort_three_crossings(value_6, value_3, value_5, amount_1);
                        *(uint64 *)&amount_1 = *(uint32 *)arg_1;
                        *(uint32 *)arg_1 = *(uint32 *)(value_5 - 8);
                        *(uint32 *)(value_5 - 8) = LOW32(amount_1);
                        value_7 = AT(uint32, arg_1, 4);
                        AT(uint32, arg_1, 4) = *(uint32 *)(value_5 - 4);
                        *(uint32 *)(value_5 - 4) = value_7;
                    }
                    value_8 = value_16;
                    if ((value_18 & 1) == 0) {
                        *(uint64 *)&amount_1 = *(uint32 *)(arg_1 - 8);
                        *(uint64 *)&amount_2 = *(uint32 *)arg_1;
                        if (*(float *)&amount_2 <= *(float *)&amount_1 &&
                            (*(float *)&amount_1 > *(float *)&amount_2 || *(uint32 *)(arg_1 - 4) >= AT(uint32, arg_1, 4))) {
                            arg_1 = partition_crossings_equal_left(arg_1, arg_2, amount_1, amount_2);
                            value_1 = value_8 + 1;
                            continue;
                        }
                    }
                    partition_crossings_equal_right(&value_11, arg_1, arg_2, amount_1);
                    value_9 = value_11;
                    arg_4 = -value_8;
                    if (value_12) {
                        LOW8(value_16) = try_insertion_sort_crossings(arg_1, value_11, arg_3, amount_1);
                        value_17 = value_9 + 8;
                        result = try_insertion_sort_crossings(value_9 + 8, arg_2, arg_3, amount_1);
                        if ((uint8)result) {
                            if ((uint8)value_16)
                                return result;
                        LABEL_21:
                            arg_2 = value_9;
                            goto LABEL_2;
                        }
                        if ((uint8)value_16) {
                            value_9 = arg_2;
                            arg_1 = value_17;
                            goto LABEL_21;
                        }
                    }
                    sort_edge_crossings(arg_1, value_9, arg_3, arg_4, value_18 & 1, amount_1);
                    arg_1 = value_9 + 8;
                    value_18 = 0;
                    value_9 = arg_2;
                    goto LABEL_21;
                }
                if (arg_1 != arg_2)
                    return heap_sort_crossings_if_needed(arg_1, arg_2, arg_2);
            }
            return result;
        }
    }
}

extern _UNKNOWN inside_51923;

// Starts the guarded insertion sort on a range with two or more items. Careful: it goes on inside of another
// function, and this C does not show what it hands over; the ELF uses the exact code.
int64 insertion_sort_crossings(int64 arg_1, int64 arg_2) {
    int64 value_1, value_2;
    double amount_1, amount_2;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    amount_1 = 0;
    amount_2 = 0;
    if (arg_1 == arg_2 || arg_1 + 8 == arg_2)
        continue_at(inside_51923);
    return insert_crossings_guarded(arg_1, arg_2, value_1, value_2, arg_1 + 8, amount_1, amount_2);
}

// Insertion sorts crossings by position with a lower bound check.
int64 insert_crossings_guarded(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, double amount_1, double amount_2) {
    int64 result, value_1, value_2, value_5, value_6;
    float amount_3, amount_4, amount_5;
    int value_3, value_4, value_7;

    result = 0;
    value_1 = arg_1;
    do {
        value_2 = value_1;
        value_1 = arg_5;
        amount_3 = *(float *)value_2;
        amount_4 = AT(float, value_2, 8);
        if (*(float *)value_2 <= amount_4) {
            if (amount_4 > amount_3)
                goto LABEL_18;
            value_3 = AT(uint32, value_2, 4);
            value_4 = AT(uint32, value_2, 12);
            if (value_4 >= value_3)
                goto LABEL_18;
        } else {
            value_3 = AT(uint32, value_2, 4);
            value_4 = AT(uint32, value_2, 12);
        }
        AT(float, value_2, 8) = amount_3;
        AT(uint32, value_1, 4) = value_3;
        value_5 = arg_1;
        if (value_2 == arg_1)
            goto LABEL_17;
        value_6 = result;
        while (1) {
            amount_5 = *(float *)(arg_1 + value_6 - 8);
            if (amount_5 > amount_4) {
                value_7 = *(uint32 *)(arg_1 + value_6 - 4);
                goto LABEL_10;
            }
            if (amount_4 > amount_5) {
                value_5 = value_2;
                goto LABEL_17;
            }
            value_7 = *(uint32 *)(arg_1 + value_6 - 4);
            if (value_4 >= value_7)
                break;
        LABEL_10:
            value_2 -= 8;
            AT(float, arg_1, value_6) = amount_5;
            *(uint32 *)(arg_1 + value_6 + 4) = value_7;
            value_6 -= 8;
            if (!value_6) {
                value_5 = arg_1;
                goto LABEL_17;
            }
        }
        value_5 = arg_1 + value_6;
    LABEL_17:
        *(float *)value_5 = amount_4;
        AT(uint32, value_5, 4) = value_4;
    LABEL_18:
        arg_5 = value_1 + 8;
        result += 8;
    } while (value_1 + 8 != arg_2);
    return result;
}

extern _UNKNOWN inside_51993;

// Starts the unguarded insertion sort on a range with two or more items. Careful: it goes on inside of another
// function, and this C does not show what it hands over; the ELF uses the exact code.
int64 insertion_sort_crossings_unguarded(int64 arg_1, int64 arg_2) {
    int64 value_1;
    double amount_1, amount_2;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    amount_1 = 0;
    amount_2 = 0;
    if (arg_1 == arg_2 || arg_1 + 8 == arg_2)
        continue_at(inside_51993);
    return insert_crossings_unguarded(arg_1, arg_2, value_1, arg_1 + 8, amount_1, amount_2);
}

// Insertion sorts crossings without a lower bound check.
int64 insert_crossings_unguarded(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, double amount_1, double amount_2) {
    int64 result, value_2;
    float amount_3, amount_4;
    int value_1;

    do {
        result = arg_1;
        arg_1 = arg_4;
        amount_3 = *(float *)result;
        amount_4 = AT(float, result, 8);
        if (*(float *)result <= amount_4) {
            if (amount_4 > amount_3)
                goto LABEL_9;
            value_1 = AT(uint32, result, 12);
            if (value_1 >= AT(uint32, result, 4))
                goto LABEL_9;
        } else {
            value_1 = AT(uint32, result, 12);
        }
        do {
            do {
                value_2 = result;
                AT(float, result, 8) = amount_3;
                AT(uint32, result, 12) = AT(uint32, result, 4);
                result -= 8;
                amount_3 = *(float *)result;
            } while (*(float *)result > amount_4);
        } while (amount_4 <= amount_3 && value_1 < *(uint32 *)(value_2 - 4));
        *(float *)value_2 = amount_4;
        AT(uint32, value_2, 4) = value_1;
    LABEL_9:
        arg_4 = arg_1 + 8;
    } while (arg_1 + 8 != arg_2);
    return result;
}

// Sorts three crossings in place.
int64 sort_three_crossings(int64 arg_1, int64 arg_2, int64 arg_3, double amount_1) {
    float amount_2, amount_3, amount_4, amount_5, amount_6, amount_7, amount_8;
    int value_1, value_2, value_3, value_4, value_5, value_6, value_7, value_8, value_9;
    int64 result;

    amount_2 = *(float *)arg_2;
    amount_3 = *(float *)arg_1;
    if (*(float *)arg_1 > *(float *)arg_2 || amount_2 <= amount_3 && AT(uint32, arg_2, 4) < AT(uint32, arg_1, 4)) {
        amount_4 = *(float *)arg_3;
        if (amount_2 > *(float *)arg_3) {
            value_1 = AT(uint32, arg_3, 4);
        LABEL_4:
            *(float *)arg_1 = amount_4;
            *(float *)arg_3 = amount_3;
            value_2 = AT(uint32, arg_1, 4);
            AT(uint32, arg_1, 4) = value_1;
            AT(uint32, arg_3, 4) = value_2;
            return 1;
        }
        if (amount_4 <= amount_2) {
            value_1 = AT(uint32, arg_3, 4);
            value_7 = AT(uint32, arg_2, 4);
            if (value_1 < value_7)
                goto LABEL_4;
        } else {
            value_7 = AT(uint32, arg_2, 4);
        }
        *(float *)arg_1 = amount_2;
        *(float *)arg_2 = amount_3;
        value_8 = AT(uint32, arg_1, 4);
        AT(uint32, arg_1, 4) = value_7;
        AT(uint32, arg_2, 4) = value_8;
        amount_8 = *(float *)arg_3;
        if (amount_3 <= *(float *)arg_3) {
            result = 1;
            if (amount_8 > amount_3)
                return result;
            value_9 = AT(uint32, arg_3, 4);
            if (value_9 >= value_8)
                return result;
        } else {
            value_9 = AT(uint32, arg_3, 4);
        }
        *(float *)arg_2 = amount_8;
        *(float *)arg_3 = amount_3;
        AT(uint32, arg_2, 4) = value_9;
        AT(uint32, arg_3, 4) = value_8;
        return 2;
    }
    amount_5 = *(float *)arg_3;
    if (amount_2 <= *(float *)arg_3) {
        result = 0;
        if (amount_5 > amount_2)
            return result;
        value_4 = AT(uint32, arg_3, 4);
        value_3 = AT(uint32, arg_2, 4);
        if (value_4 >= value_3)
            return result;
    } else {
        value_3 = AT(uint32, arg_2, 4);
        value_4 = AT(uint32, arg_3, 4);
    }
    *(float *)arg_2 = amount_5;
    *(float *)arg_3 = amount_2;
    AT(uint32, arg_2, 4) = value_4;
    AT(uint32, arg_3, 4) = value_3;
    amount_6 = *(float *)arg_2;
    amount_7 = *(float *)arg_1;
    if (*(float *)arg_1 > *(float *)arg_2) {
        value_5 = AT(uint32, arg_1, 4);
        value_6 = AT(uint32, arg_2, 4);
    LABEL_11:
        *(float *)arg_1 = amount_6;
        *(float *)arg_2 = amount_7;
        AT(uint32, arg_1, 4) = value_6;
        AT(uint32, arg_2, 4) = value_5;
        return 2;
    }
    result = 1;
    if (amount_6 <= amount_7) {
        value_6 = AT(uint32, arg_2, 4);
        value_5 = AT(uint32, arg_1, 4);
        if (value_6 < value_5)
            goto LABEL_11;
    }
    return result;
}

// Partitions crossings keeping equal items on the left.
uint64 partition_crossings_equal_left(int64 arg_1, uint64 arg_2, double amount_1, double amount_2) {
    float amount_3, amount_4, amount_5, amount_6, amount_7;
    int value_1, value_2;
    uint64 result;

    amount_3 = *(float *)arg_1;
    value_1 = AT(uint32, arg_1, 4);
    amount_4 = *(float *)(arg_2 - 8);
    if (amount_4 > *(float *)arg_1 || amount_3 <= amount_4 && value_1 < *(uint32 *)(arg_2 - 4)) {
        result = arg_1 + 8;
        amount_5 = AT(float, arg_1, 8);
        while (amount_5 <= amount_3 && (amount_3 > amount_5 || value_1 >= AT(uint32, result, 4))) {
            amount_5 = AT(float, result, 8);
            result += 8LL;
        }
    } else {
        for (result = arg_1 + 8;
             result < arg_2 && *(float *)result <= amount_3 && (amount_3 > *(float *)result || value_1 >= AT(uint32, result, 4));
             result += 8LL)
            ;
    }
    if (result < arg_2) {
        while (1) {
            arg_2 -= 8LL;
            if (amount_4 <= amount_3 && (amount_3 > amount_4 || value_1 >= AT(uint32, arg_2, 4)))
                break;
            amount_4 = *(float *)(arg_2 - 8);
        }
    }
    if (result < arg_2) {
        amount_6 = *(float *)result;
        amount_7 = *(float *)arg_2;
        do {
            *(float *)result = amount_7;
            *(float *)arg_2 = amount_6;
            value_2 = AT(uint32, result, 4);
            AT(uint32, result, 4) = AT(uint32, arg_2, 4);
            AT(uint32, arg_2, 4) = value_2;
            do {
                amount_6 = AT(float, result, 8);
                result += 8LL;
            } while (amount_6 <= amount_3 && (amount_3 > amount_6 || value_1 >= AT(uint32, result, 4)));
            do {
                do {
                    arg_2 -= 8LL;
                    amount_7 = *(float *)arg_2;
                } while (*(float *)arg_2 > amount_3);
            } while (amount_3 <= amount_7 && value_1 < AT(uint32, arg_2, 4));
        } while (result < arg_2);
    }
    if (result - 8 != arg_1) {
        *(uint32 *)arg_1 = *(uint32 *)(result - 8);
        AT(uint32, arg_1, 4) = *(uint32 *)(result - 4);
    }
    *(float *)(result - 8) = amount_3;
    *(uint32 *)(result - 4) = value_1;
    return result;
}

// Partitions crossings around a pivot and tells whether it was already partitioned.
int64 partition_crossings_equal_right(int64 arg_1, int64 arg_2, uint64 arg_3, double amount_1) {
    int64 result, i;
    float amount_2, amount_3, amount_4, amount_5, amount_6;
    int value_1, value_5;
    uint64 value_2, value_3, value_4;

    result = arg_1;
    amount_2 = *(float *)arg_2;
    value_1 = AT(uint32, arg_2, 4);
    for (i = 8;; i += 8) {
        amount_3 = AT(float, arg_2, i);
        if (amount_2 <= amount_3 && (amount_3 > amount_2 || *(uint32 *)(arg_2 + i + 4) >= value_1))
            break;
    }
    value_2 = arg_2 + i;
    if (i == 8) {
        do {
            if (value_2 >= arg_3)
                break;
            amount_5 = *(float *)(arg_3 - 8);
            arg_3 -= 8LL;
            if (amount_2 > amount_5)
                break;
        } while (amount_5 > amount_2 || AT(uint32, arg_3, 4) >= value_1);
    } else {
        do {
            amount_4 = *(float *)(arg_3 - 8);
            arg_3 -= 8LL;
        } while (amount_2 <= amount_4 && (amount_4 > amount_2 || AT(uint32, arg_3, 4) >= value_1));
    }
    value_3 = arg_2 + i;
    if (value_2 < arg_3) {
        amount_6 = *(float *)arg_3;
        value_3 = value_2;
        value_4 = arg_3;
        do {
            *(float *)value_3 = amount_6;
            *(float *)value_4 = amount_3;
            value_5 = AT(uint32, value_3, 4);
            AT(uint32, value_3, 4) = AT(uint32, value_4, 4);
            AT(uint32, value_4, 4) = value_5;
            do {
                do {
                    value_3 += 8LL;
                    amount_3 = *(float *)value_3;
                } while (amount_2 > *(float *)value_3);
            } while (amount_3 <= amount_2 && AT(uint32, value_3, 4) < value_1);
            do {
                amount_6 = *(float *)(value_4 - 8);
                value_4 -= 8LL;
            } while (amount_2 <= amount_6 && (amount_6 > amount_2 || AT(uint32, value_4, 4) >= value_1));
        } while (value_3 < value_4);
    }
    if (value_3 - 8 != arg_2) {
        *(uint32 *)arg_2 = *(uint32 *)(value_3 - 8);
        AT(uint32, arg_2, 4) = *(uint32 *)(value_3 - 4);
    }
    *(float *)(value_3 - 8) = amount_2;
    *(uint32 *)(value_3 - 4) = value_1;
    *(uint64 *)result = value_3 - 8;
    AT(uint8, result, 8) = value_2 >= arg_3;
    return result;
}

// Insertion sorts a short range and gives up after several moves.
int64 try_insertion_sort_crossings(int64 arg_1, int64 arg_2, int64 arg_3, double amount_1) {
    uint32 value_1;
    float amount_2, amount_3, amount_4, amount_5, amount_6;
    int value_2, value_3, value_6, value_8, value_9, value_11;
    int64 value_4, value_5, value_7, value_10;

    LOW8(value_1) = 1;
    switch ((arg_2 - arg_1) >> 3) {
    case 0LL:
    case 1LL:
        return value_1;
    case 2LL:
        amount_2 = *(float *)(arg_2 - 8);
        amount_3 = *(float *)arg_1;
        if (*(float *)arg_1 > amount_2) {
            value_2 = AT(uint32, arg_1, 4);
            value_3 = *(uint32 *)(arg_2 - 4);
        LABEL_4:
            *(float *)arg_1 = amount_2;
            *(float *)(arg_2 - 8) = amount_3;
            AT(uint32, arg_1, 4) = value_3;
            *(uint32 *)(arg_2 - 4) = value_2;
            return value_1;
        }
        if (amount_2 <= amount_3) {
            value_3 = *(uint32 *)(arg_2 - 4);
            value_2 = AT(uint32, arg_1, 4);
            if (value_3 < value_2)
                goto LABEL_4;
        }
        return value_1;
    case 3LL:
        sort_three_crossings(arg_1, arg_1 + 8, arg_2 - 8, amount_1);
        return value_1;
    case 4LL:
        sort_four_crossings(arg_1, arg_1 + 8, arg_1 + 16, arg_2 - 8, arg_3, amount_1);
        return value_1;
    case 5LL:
        sort_five_crossings(arg_1, arg_1 + 8, arg_1 + 16, arg_1 + 24, arg_2 - 8, arg_3, amount_1);
        return value_1;
    default:
        value_4 = arg_1 + 16;
        sort_three_crossings(arg_1, arg_1 + 8, arg_1 + 16, amount_1);
        value_5 = arg_1 + 24;
        if (arg_1 + 24 == arg_2)
            return value_1;
        value_6 = 0;
        value_7 = -16;
        while (2) {
            amount_4 = *(float *)value_5;
            amount_5 = *(float *)value_4;
            if (*(float *)value_4 <= *(float *)value_5) {
                if (amount_4 > amount_5)
                    goto LABEL_22;
                value_8 = AT(uint32, value_5, 4);
                value_9 = AT(uint32, value_4, 4);
                if (value_8 >= value_9)
                    goto LABEL_22;
            } else {
                value_8 = AT(uint32, value_5, 4);
                value_9 = AT(uint32, value_4, 4);
            }
            *(float *)value_5 = amount_5;
            AT(uint32, value_5, 4) = value_9;
            value_10 = value_7;
            do {
                amount_6 = *(float *)(value_4 - 8);
                if (amount_6 <= amount_4) {
                    if (amount_4 > amount_6)
                        goto LABEL_18;
                    value_11 = *(uint32 *)(value_4 - 4);
                    if (value_8 >= value_11)
                        goto LABEL_18;
                } else {
                    value_11 = *(uint32 *)(value_4 - 4);
                }
                *(float *)value_4 = amount_6;
                AT(uint32, value_4, 4) = value_11;
                value_4 -= 8;
                value_10 += 8;
            } while (value_10);
            value_4 = arg_1;
        LABEL_18:
            *(float *)value_4 = amount_4;
            AT(uint32, value_4, 4) = value_8;
            if (++value_6 != 8) {
            LABEL_22:
                value_4 = value_5;
                value_7 -= 8;
                value_5 += 8;
                if (value_5 == arg_2)
                    return value_1;
                continue;
            }
            break;
        }
        LOW8(value_1) = value_5 + 8 == arg_2;
        return value_1;
    }
}

// Sorts four crossings in place.
int64 sort_four_crossings(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, double amount_1) {
    int64 result;
    float amount_2, amount_3, amount_4, amount_5, amount_6, amount_7;
    int value_1, value_2, value_3;

    result = sort_three_crossings(arg_1, arg_2, arg_3, amount_1);
    amount_2 = *(float *)arg_4;
    amount_3 = *(float *)arg_3;
    if (*(float *)arg_3 <= *(float *)arg_4) {
        if (amount_2 > amount_3)
            return result;
        value_1 = AT(uint32, arg_4, 4);
        result = AT(uint32, arg_3, 4);
        if (value_1 >= (int)result)
            return result;
    } else {
        result = AT(uint32, arg_3, 4);
        value_1 = AT(uint32, arg_4, 4);
    }
    *(float *)arg_3 = amount_2;
    *(float *)arg_4 = amount_3;
    AT(uint32, arg_3, 4) = value_1;
    AT(uint32, arg_4, 4) = result;
    amount_4 = *(float *)arg_3;
    amount_5 = *(float *)arg_2;
    if (*(float *)arg_2 <= *(float *)arg_3) {
        if (amount_4 > amount_5)
            return result;
        value_2 = AT(uint32, arg_3, 4);
        result = AT(uint32, arg_2, 4);
        if (value_2 >= (int)result)
            return result;
    } else {
        result = AT(uint32, arg_2, 4);
        value_2 = AT(uint32, arg_3, 4);
    }
    *(float *)arg_2 = amount_4;
    *(float *)arg_3 = amount_5;
    AT(uint32, arg_2, 4) = value_2;
    AT(uint32, arg_3, 4) = result;
    amount_6 = *(float *)arg_2;
    amount_7 = *(float *)arg_1;
    if (*(float *)arg_1 > *(float *)arg_2) {
        result = AT(uint32, arg_1, 4);
        value_3 = AT(uint32, arg_2, 4);
    LABEL_7:
        *(float *)arg_1 = amount_6;
        *(float *)arg_2 = amount_7;
        AT(uint32, arg_1, 4) = value_3;
        AT(uint32, arg_2, 4) = result;
        return result;
    }
    if (amount_6 <= amount_7) {
        value_3 = AT(uint32, arg_2, 4);
        result = AT(uint32, arg_1, 4);
        if (value_3 < (int)result)
            goto LABEL_7;
    }
    return result;
}

// Sorts five crossings in place.
int64 sort_five_crossings(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6, double amount_1) {
    int64 result;
    float amount_2, amount_3, amount_4, amount_5, amount_6, amount_7, amount_8, amount_9;
    int value_1, value_2, value_3, value_4;

    result = sort_four_crossings(arg_1, arg_2, arg_3, arg_4, arg_6, amount_1);
    amount_2 = *(float *)arg_5;
    amount_3 = *(float *)arg_4;
    if (*(float *)arg_4 <= *(float *)arg_5) {
        if (amount_2 > amount_3)
            return result;
        value_1 = AT(uint32, arg_5, 4);
        result = AT(uint32, arg_4, 4);
        if (value_1 >= (int)result)
            return result;
    } else {
        result = AT(uint32, arg_4, 4);
        value_1 = AT(uint32, arg_5, 4);
    }
    *(float *)arg_4 = amount_2;
    *(float *)arg_5 = amount_3;
    AT(uint32, arg_4, 4) = value_1;
    AT(uint32, arg_5, 4) = result;
    amount_4 = *(float *)arg_4;
    amount_5 = *(float *)arg_3;
    if (*(float *)arg_3 <= *(float *)arg_4) {
        if (amount_4 > amount_5)
            return result;
        value_2 = AT(uint32, arg_4, 4);
        result = AT(uint32, arg_3, 4);
        if (value_2 >= (int)result)
            return result;
    } else {
        result = AT(uint32, arg_3, 4);
        value_2 = AT(uint32, arg_4, 4);
    }
    *(float *)arg_3 = amount_4;
    *(float *)arg_4 = amount_5;
    AT(uint32, arg_3, 4) = value_2;
    AT(uint32, arg_4, 4) = result;
    amount_6 = *(float *)arg_3;
    amount_7 = *(float *)arg_2;
    if (*(float *)arg_2 <= *(float *)arg_3) {
        if (amount_6 > amount_7)
            return result;
        value_3 = AT(uint32, arg_3, 4);
        result = AT(uint32, arg_2, 4);
        if (value_3 >= (int)result)
            return result;
    } else {
        result = AT(uint32, arg_2, 4);
        value_3 = AT(uint32, arg_3, 4);
    }
    *(float *)arg_2 = amount_6;
    *(float *)arg_3 = amount_7;
    AT(uint32, arg_2, 4) = value_3;
    AT(uint32, arg_3, 4) = result;
    amount_8 = *(float *)arg_2;
    amount_9 = *(float *)arg_1;
    if (*(float *)arg_1 > *(float *)arg_2) {
        result = AT(uint32, arg_1, 4);
        value_4 = AT(uint32, arg_2, 4);
    LABEL_9:
        *(float *)arg_1 = amount_8;
        *(float *)arg_2 = amount_9;
        AT(uint32, arg_1, 4) = value_4;
        AT(uint32, arg_2, 4) = result;
        return result;
    }
    if (amount_8 <= amount_9) {
        value_4 = AT(uint32, arg_2, 4);
        result = AT(uint32, arg_1, 4);
        if (value_4 < (int)result)
            goto LABEL_9;
    }
    return result;
}

extern _UNKNOWN inside_521f4;

// Starts the heap sort when the range is not empty. Careful: it goes on inside of another function, and this C
// does not show what it hands over; the ELF uses the exact code.
int64 heap_sort_crossings_if_needed(int64 arg_1, int64 arg_2, int64 arg_3) {
    int64 value_1;
    double amount_1, amount_2;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    amount_1 = 0;
    amount_2 = 0;
    if (arg_1 == arg_2)
        continue_at(inside_521f4);
    return heap_sort_crossings(arg_1, arg_2, arg_3, value_1, amount_1, amount_2);
}

// Heap sorts crossings by position and direction. Careful: this C does not know where the original gets rax
// from; the ELF uses the exact code.
int64 heap_sort_crossings(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, double amount_1, double amount_2) {
    int64 value_2, result, value_4, value_5, value_6, value_9, value_11, value_12, value_13;
    uint64 value_1, value_3;
    double amount_3, amount_4;
    int value_7, value_8;
    int value_10, value_14;
    uint32 *pointer_1;
    uint32 *pointer_2;
    uint32 *float_hole_to_leaf_2;

    value_13 = (arg_2 - arg_1) >> 3;
    if (value_13 >= 2) {
        value_1 = (uint64)(value_13 - 2) >> 1;
        value_2 = arg_1 + 8 * value_1;
        value_3 = value_1 + 1;
        do {
            sift_crossing_down(arg_1, arg_4, value_13, value_2, amount_1, amount_2);
            value_2 -= 8;
            --value_3;
        } while (value_3);
    }
    result = arg_2;
    value_4 = value_12;
    value_5 = arg_4;
    value_6 = (arg_2 - arg_1) >> 3;
    if (arg_2 != value_12) {
        pointer_1 = (uint32 *)arg_2;
        while (1) {
            *(uint64 *)&amount_3 = *pointer_1;
            *(uint64 *)&amount_4 = *(uint32 *)arg_1;
            if (*(float *)&amount_4 <= *(float *)&amount_3) {
                if (*(float *)&amount_3 > *(float *)&amount_4)
                    goto LABEL_11;
                value_7 = pointer_1[1];
                value_8 = AT(uint32, arg_1, 4);
                if (value_7 >= value_8)
                    goto LABEL_11;
            } else {
                value_7 = pointer_1[1];
                value_8 = AT(uint32, arg_1, 4);
            }
            *pointer_1 = LOW32(amount_4);
            *(uint32 *)arg_1 = LOW32(amount_3);
            pointer_1[1] = value_8;
            AT(uint32, arg_1, 4) = value_7;
            sift_crossing_down(arg_1, value_5, value_13, arg_1, amount_3, amount_4);
            value_4 = value_12;
        LABEL_11:
            pointer_1 += 2;
            if (pointer_1 == (uint32 *)value_4) {
                result = value_4;
                break;
            }
        }
    }
    if (value_13 >= 2) {
        value_11 = result;
        pointer_2 = (uint32 *)(arg_2 - 8);
        value_9 = value_5;
        do {
            value_14 = *(uint32 *)arg_1;
            value_10 = AT(uint32, arg_1, 4);
            float_hole_to_leaf_2 = float_hole_to_leaf((uint32 *)arg_1, value_9, value_6, AS_DOUBLE((uint64) * (uint32 *)arg_1));
            if (pointer_2 == float_hole_to_leaf_2) {
                *float_hole_to_leaf_2 = value_14;
                float_hole_to_leaf_2[1] = value_10;
            } else {
                *float_hole_to_leaf_2 = *pointer_2;
                float_hole_to_leaf_2[1] = pointer_2[1];
                *pointer_2 = value_14;
                pointer_2[1] = value_10;
                sift_crossing_up(arg_1, (int64)(float_hole_to_leaf_2 + 2), value_9, ((int64)float_hole_to_leaf_2 - arg_1 + 8) >> 3,
                                 AS_DOUBLE(value_14));
            }
            pointer_2 -= 2;
        } while (value_6-- > 2);
        return value_11;
    }
    return result;
}

extern _UNKNOWN inside_522a3;

// Picks the larger child of a heap node and sifts the item down. Careful: it goes on inside of another function,
// and this C does not show what it hands over; the ELF uses the exact code.
int64 sift_crossing_down(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, double amount_1, double amount_2) {
    int64 value_1;
    uint32 *pointer_1;

    if (arg_3 < 2 || (int64)((uint64)(arg_3 - 2) >> 1) < (arg_4 - arg_1) >> 3)
        continue_at(inside_522a3);
    value_1 = (arg_4 - arg_1) >> 2;
    pointer_1 = (uint32 *)(arg_1 + 8 * value_1 + 8);
    if (value_1 + 2 < arg_3 &&
        ((*(uint64 *)&amount_1 = *pointer_1, *(uint64 *)&amount_2 = *(uint32 *)(arg_1 + 8 * value_1 + 16),
          *(float *)&amount_2 > *(float *)&amount_1) ||
         *(float *)&amount_1 <= *(float *)&amount_2 && *(uint32 *)(arg_1 + 8 * value_1 + 12) < *(uint32 *)(arg_1 + 8 * value_1 + 20))) {
        return sift_crossing_down_loop(arg_1, arg_1 + 8 * value_1 + 16, arg_3, arg_4, value_1 + 2, amount_1, amount_2);
    } else {
        return sift_crossing_down_loop(arg_1, pointer_1, arg_3, arg_4, value_1 + 1, amount_1, amount_2);
    }
}

// Moves a crossing down the heap until it is in order. Careful: this C does not know where the original gets rax
// from; the ELF uses the exact code.
int64 sift_crossing_down_loop(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, double amount_1, double amount_2) {
    int64 result, value_3, value_4;
    float amount_3, amount_4, amount_5, amount_6;
    int value_1, value_2, value_5;

    // Never set in the original either: leftovers of the registers.
    result = 0;
    amount_3 = *(float *)arg_2;
    amount_4 = *(float *)arg_4;
    if (*(float *)arg_4 <= *(float *)arg_2) {
        if (amount_3 <= amount_4) {
            value_2 = AT(uint32, arg_2, 4);
            value_1 = AT(uint32, arg_4, 4);
            if (value_2 < value_1)
                return result;
        } else {
            value_1 = AT(uint32, arg_4, 4);
            value_2 = AT(uint32, arg_2, 4);
        }
        *(float *)arg_4 = amount_3;
        AT(uint32, arg_4, 4) = value_2;
        if (result >= arg_5) {
            while (1) {
                value_4 = 2 * arg_5 + 1;
                value_3 = arg_1 + 16 * arg_5 + 8;
                arg_5 = 2 * arg_5 + 2;
                if (arg_5 < arg_3 &&
                    ((amount_5 = AT(float, value_3, 8), amount_5 > *(float *)value_3) ||
                     *(float *)value_3 <= amount_5 && *(uint32 *)(arg_1 + 8 * value_4 + 4) < *(uint32 *)(arg_1 + 8 * value_4 + 12))) {
                    value_3 += 8;
                } else {
                    arg_5 = value_4;
                }
                amount_6 = *(float *)value_3;
                if (amount_4 > *(float *)value_3)
                    break;
                value_5 = AT(uint32, value_3, 4);
                if (amount_6 <= amount_4 && value_5 < value_1)
                    break;
                *(float *)arg_2 = amount_6;
                AT(uint32, arg_2, 4) = value_5;
                arg_2 = value_3;
                if (result < arg_5)
                    goto LABEL_7;
            }
        }
        value_3 = arg_2;
    LABEL_7:
        *(float *)value_3 = amount_4;
        AT(uint32, value_3, 4) = value_1;
    }
    return result;
}

// Moves a heap hole down to a leaf by taking the larger child.
uint32 *float_hole_to_leaf(uint32 *pointer_1, int64 arg_1, int64 arg_2, double amount_1) {
    int64 value_1, value_2, value_3;
    float amount_2, amount_3;
    uint32 *result;
    uint32 *pointer_2;
    float *pointer_3;

    result = pointer_1;
    value_1 = 0;
    do {
        pointer_2 = result;
        result += 2 * value_1 + 2;
        value_2 = 2 * value_1 + 1;
        value_3 = 2 * value_1 + 2;
        if (value_3 < arg_2) {
            pointer_3 = (float *)&pointer_2[2 * value_1];
            amount_2 = pointer_3[2];
            amount_3 = pointer_3[4];
            if (amount_3 > amount_2 || amount_2 <= amount_3 && *((uint32 *)pointer_3 + 3) < *((uint32 *)pointer_3 + 5)) {
                result = pointer_3 + 4;
                value_2 = value_3;
            }
        }
        *pointer_2 = *result;
        pointer_2[1] = result[1];
        value_1 = value_2;
    } while (value_2 <= (int64)(arg_2 + ((uint64)(arg_2 - 2) >> 63) - 2) >> 1);
    return result;
}

// Checks a heap item against its parent and lifts it if larger.
int64 sift_crossing_up(int64 arg_1, int64 arg_2, int64 arg_3, uint64 arg_4, double amount_1) {
    int64 value_1, result;
    uint64 value_2, value_3;
    float amount_2, amount_3;
    int value_4, value_5;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    if ((int64)arg_4 < 2)
        goto LABEL_6;
    value_2 = arg_4 - 2;
    value_3 = value_2 >> 1;
    amount_2 = *(float *)(arg_1 + 8 * (value_2 >> 1));
    amount_3 = *(float *)(arg_2 - 8);
    if (amount_3 > amount_2)
        return sift_crossing_up_loop(arg_1, arg_2, *(uint32 *)(arg_2 - 4), value_2, amount_3, amount_2, value_1,
                                     *(uint32 *)(arg_1 + 8 * value_3 + 4));
    if (amount_2 <= amount_3) {
        value_4 = *(uint32 *)(arg_1 + 8 * value_3 + 4);
        value_5 = *(uint32 *)(arg_2 - 4);
        if (value_4 < value_5)
            return sift_crossing_up_loop(arg_1, arg_2, value_5, value_2, amount_3, amount_2, value_1, value_4);
    }
LABEL_6:
    nullsub_3();
    return result;
}

// Moves a crossing up the heap until the parent is not smaller.
uint64 sift_crossing_up_loop(int64 arg_1, int64 arg_2, int arg_3, uint64 arg_4, float amount_1, float amount_2, int64 arg_5, int arg_6) {
    uint64 result, value_1, value_2, value_3;
    float amount_3;
    int value_4;

    value_1 = arg_1 + 8 * result;
    *(float *)(arg_2 - 8) = amount_2;
    *(uint32 *)(arg_2 - 4) = arg_6;
    if (arg_4 >= 2) {
        while (1) {
            value_3 = result - 1;
            result = (result - 1) >> 1;
            amount_3 = *(float *)(arg_1 + 8 * result);
            if (amount_1 <= amount_3) {
                if (amount_3 > amount_1)
                    break;
                value_4 = *(uint32 *)(arg_1 + 8 * result + 4);
                if (value_4 >= arg_3)
                    break;
            } else {
                value_4 = *(uint32 *)(arg_1 + 8 * result + 4);
            }
            value_2 = arg_1 + 8 * result;
            *(float *)value_1 = amount_3;
            AT(uint32, value_1, 4) = value_4;
            value_1 = value_2;
            if (value_3 <= 1)
                goto LABEL_8;
        }
    }
    value_2 = value_1;
LABEL_8:
    *(float *)value_2 = amount_1;
    AT(uint32, value_2, 4) = arg_3;
    return result;
}

// Merge sorts glyph indexes by their character code.
void stable_sort_glyphs_by_code(uint32 *pointer_1, uint32 *pointer_2, int64 *pointer_3, uint64 arg_1, uint32 *pointer_4, int64 arg_2) {
    int64 value_1, value_2, value_3, value_4, value_5, value_6, value_8, value_10, value_11, value_12, value_13, value_16, value_17,
        value_18;
    int64 value_19;
    uint16 value_7, value_14, value_15;
    uint64 value_9, value_21;
    int value_20;
    uint32 *pointer_5;
    uint32 *pointer_6;
    uint32 *pointer_7;
    uint32 *pointer_8;
    uint32 *pointer_9;
    uint32 *pointer_10;
    uint32 *pointer_11;
    uint32 *pointer_12;
    uint32 *pointer_13;
    uint32 *pointer_14;
    uint32 *pointer_15;

    if (arg_1 >= 2) {
        pointer_5 = pointer_1;
        if (arg_1 == 2) {
            value_1 = *(pointer_2 - 1);
            value_2 = *pointer_1;
            if (*(uint16 *)(*(uint64 *)(*pointer_3 + 32) + 8 * value_1 + 6) > *(uint16 *)(*(uint64 *)(*pointer_3 + 32) + 8 * value_2 + 6)) {
                *pointer_1 = value_1;
                *(pointer_2 - 1) = value_2;
            }
        } else if ((int64)arg_1 > 128) {
            pointer_9 = pointer_4;
            value_9 = arg_1 >> 1;
            pointer_10 = &pointer_1[arg_1 >> 1];
            value_21 = arg_1 - (arg_1 >> 1);
            if ((int64)arg_1 <= arg_2) {
                merge_sort_glyphs_if_buffered(pointer_1, pointer_10, pointer_3, value_9);
                pointer_11 = &pointer_9[arg_1 >> 1];
                merge_sort_glyphs_if_buffered((int64)&pointer_1[arg_1 >> 1], pointer_2, pointer_3, value_21);
                pointer_12 = &pointer_9[arg_1];
                value_10 = *pointer_3;
                pointer_13 = pointer_11;
                while (pointer_13 != pointer_12) {
                    pointer_14 = pointer_13;
                    value_11 = *pointer_13;
                    value_12 = *pointer_9;
                    value_13 = AT(uint64, value_10, 32);
                    value_14 = *(uint16 *)(value_13 + 8 * value_11 + 6);
                    value_15 = *(uint16 *)(value_13 + 8 * value_12 + 6);
                    if (value_14 > value_15)
                        LOW32(value_12) = value_11;
                    pointer_9 += value_14 <= value_15;
                    pointer_13 = &pointer_14[value_14 > value_15];
                    *pointer_5++ = value_12;
                    if (pointer_9 == pointer_11) {
                        if (pointer_13 != pointer_12) {
                            pointer_15 = &pointer_14[(1 - ((value_15 < value_14) - 1)) & 1];
                            value_16 = 0;
                            do {
                                value_17 = (int64)&pointer_15[value_16 + 1];
                                pointer_5[value_16] = pointer_15[value_16];
                                ++value_16;
                            } while ((uint32 *)value_17 != pointer_12);
                        }
                        return;
                    }
                }
                if (pointer_9 != pointer_11) {
                    value_18 = 0;
                    do {
                        value_19 = (int64)&pointer_9[value_18 + 1];
                        pointer_5[value_18] = pointer_9[value_18];
                        ++value_18;
                    } while ((uint32 *)value_19 != pointer_11);
                }
            } else {
                value_20 = value_9;
                stable_sort_glyphs_by_code(pointer_1, pointer_10, pointer_3, value_9, pointer_4, arg_2);
                stable_sort_glyphs_by_code(pointer_10, pointer_2, pointer_3, value_21, pointer_9, arg_2);
                merge_glyph_runs_if_present((int)pointer_1, (uint32)pointer_1 + 4 * (arg_1 >> 1), (int)pointer_2, (int)pointer_3, value_20,
                                            value_21);
            }
        } else if (pointer_1 != pointer_2) {
            pointer_6 = pointer_1 + 1;
            if (pointer_1 + 1 != pointer_2) {
                value_3 = *(uint64 *)(*pointer_3 + 32);
                value_4 = 4;
                pointer_7 = pointer_1;
                do {
                    value_5 = *pointer_7;
                    value_6 = pointer_7[1];
                    pointer_7 = pointer_6;
                    value_7 = *(uint16 *)(value_3 + 8 * value_6 + 6);
                    if (value_7 > *(uint16 *)(value_3 + 8 * value_5 + 6)) {
                        value_8 = value_4;
                        while (1) {
                            *(uint32 *)((char *)pointer_5 + value_8) = value_5;
                            if (value_8 == 4)
                                break;
                            value_5 = *(uint32 *)((char *)pointer_5 + value_8 - 8);
                            value_8 -= 4;
                            if (value_7 <= *(uint16 *)(value_3 + 8 * value_5 + 6)) {
                                pointer_8 = (uint32 *)((char *)pointer_5 + value_8);
                                goto LABEL_16;
                            }
                        }
                        pointer_8 = pointer_5;
                    LABEL_16:
                        *pointer_8 = value_6;
                    }
                    pointer_6 = pointer_7 + 1;
                    value_4 += 4;
                } while (pointer_7 + 1 != pointer_2);
            }
        }
    }
}

extern _UNKNOWN inside_527b9;

// Starts the buffered glyph sort when the count is not zero. Careful: it goes on inside of another function, and
// this C does not show what it hands over; the ELF uses the exact code.
int64 merge_sort_glyphs_if_buffered(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 result;
    uint32 *pointer_1;

    // Never set in the original either: leftovers of the registers.
    pointer_1 = 0;
    if (!arg_4)
        continue_at(inside_527b9);
    merge_sort_glyphs_into_buffer((uint32 *)arg_1, (uint32 *)arg_2, (int64 *)arg_3, arg_4, pointer_1);
    return result;
}

// Sorts glyph indexes into a temporary buffer.
void merge_sort_glyphs_into_buffer(uint32 *pointer_1, uint32 *pointer_2, int64 *pointer_3, uint64 arg_1, uint32 *pointer_4) {
    int64 value_1, value_2, value_3, value_6, value_7, value_8, value_9, value_10, value_11, value_12, value_13, value_14, value_15,
        value_18;
    int64 value_19, value_20;
    uint16 value_4, value_16, value_17;
    bool value_5;
    uint32 *pointer_5;
    uint32 *pointer_6;
    uint32 *pointer_7;
    uint32 *pointer_8;
    uint32 *pointer_9;
    uint32 *pointer_10;
    uint32 *pointer_11;
    uint32 *pointer_12;
    uint32 *pointer_13;
    uint32 *pointer_14;
    uint32 *pointer_15;
    uint32 *pointer_16;

    pointer_5 = pointer_4;
    pointer_6 = pointer_1;
    if (arg_1 == 1) {
    LABEL_7:
        *pointer_5 = *pointer_6;
        return;
    }
    if (arg_1 == 2) {
        value_1 = *(pointer_2 - 1);
        pointer_7 = pointer_2 - 1;
        value_2 = *pointer_1;
        value_3 = *(uint64 *)(*pointer_3 + 32);
        value_4 = *(uint16 *)(value_3 + 8 * value_1 + 6);
        value_5 = value_4 <= *(uint16 *)(value_3 + 8 * value_2 + 6);
        if (value_4 > *(uint16 *)(value_3 + 8 * value_2 + 6))
            LOW32(value_2) = value_1;
        *pointer_4 = value_2;
        pointer_5 = pointer_4 + 1;
        if (value_5)
            pointer_6 = pointer_7;
        goto LABEL_7;
    }
    if ((int64)arg_1 > 8) {
        pointer_12 = &pointer_1[arg_1 >> 1];
        stable_sort_glyphs_by_code(pointer_1, pointer_12, pointer_3, arg_1 >> 1, pointer_4, arg_1 >> 1);
        stable_sort_glyphs_by_code(pointer_12, pointer_2, pointer_3, arg_1 - (arg_1 >> 1), &pointer_5[arg_1 >> 1], arg_1 - (arg_1 >> 1));
        value_12 = *pointer_3;
        pointer_13 = &pointer_1[arg_1 >> 1];
        while (pointer_13 != pointer_2) {
            pointer_14 = pointer_13;
            value_13 = *pointer_13;
            value_14 = *pointer_6;
            value_15 = AT(uint64, value_12, 32);
            value_16 = *(uint16 *)(value_15 + 8 * value_13 + 6);
            value_17 = *(uint16 *)(value_15 + 8 * value_14 + 6);
            if (value_16 > value_17)
                LOW32(value_14) = value_13;
            pointer_13 = &pointer_14[value_16 > value_17];
            pointer_6 += value_16 <= value_17;
            *pointer_5++ = value_14;
            if (pointer_6 == pointer_12) {
                if (pointer_13 != pointer_2) {
                    pointer_15 = &pointer_14[value_16 > value_17];
                    value_18 = 0;
                    do {
                        pointer_16 = &pointer_15[value_18 + 1];
                        pointer_5[value_18] = pointer_15[value_18];
                        ++value_18;
                    } while (pointer_16 != pointer_2);
                }
                return;
            }
        }
        if (pointer_6 != pointer_12) {
            value_19 = 0;
            do {
                value_20 = (int64)&pointer_6[value_19 + 1];
                pointer_5[value_19] = pointer_6[value_19];
                ++value_19;
            } while ((uint32 *)value_20 != pointer_12);
        }
    } else if (pointer_1 != pointer_2) {
        *pointer_4 = *pointer_1;
        pointer_8 = pointer_1 + 1;
        if (pointer_1 + 1 != pointer_2) {
            value_6 = *(uint64 *)(*pointer_3 + 32);
            value_7 = 0;
            pointer_9 = pointer_4;
            do {
                pointer_10 = pointer_9 + 1;
                value_8 = *pointer_8;
                value_9 = *pointer_9;
                if (*(uint16 *)(value_6 + 8 * value_8 + 6) <= *(uint16 *)(value_6 + 8 * value_9 + 6)) {
                    *pointer_10 = value_8;
                } else {
                    pointer_9[1] = value_9;
                    pointer_11 = pointer_5;
                    if (pointer_9 != pointer_5) {
                        value_10 = value_7;
                        while (1) {
                            value_11 = *(uint32 *)((char *)pointer_5 + value_10 - 4);
                            if (*(uint16 *)(value_6 + 8LL * *pointer_8 + 6) <= *(uint16 *)(value_6 + 8 * value_11 + 6))
                                break;
                            *(uint32 *)((char *)pointer_5 + value_10) = value_11;
                            value_10 -= 4;
                            if (!value_10) {
                                pointer_11 = pointer_5;
                                goto LABEL_21;
                            }
                        }
                        pointer_11 = (uint32 *)((char *)pointer_5 + value_10);
                    }
                LABEL_21:
                    *pointer_11 = *pointer_8;
                }
                ++pointer_8;
                value_7 += 4;
                pointer_9 = pointer_10;
            } while (pointer_8 != pointer_2);
        }
    }
}

extern _UNKNOWN inside_52cd1;

// Starts an in-place merge when the second run is not empty. Careful: it goes on inside of another function, and
// this C does not show what it hands over; the ELF uses the exact code.
int64 merge_glyph_runs_if_present(int arg_1, int arg_2, int arg_3, int arg_4, int arg_5, int64 arg_6) {
    if (!arg_6)
        continue_at(inside_52cd1);
    return (int64)merge_glyph_runs_in_place(*(char **)&arg_1, *(char **)&arg_2, *(char **)&arg_3, *(int64 **)&arg_4, *(int64 *)&arg_5,
                                            arg_6);
}

// Merges two sorted runs of glyph indexes using a buffer or rotations.
char *merge_glyph_runs_in_place(char *text_1, char *text_2, char *text_3, int64 *pointer_1, int64 arg_1, int64 arg_2) {
    int64 value_1, value_2, value_3, value_4, value_5, value_6, value_7, value_8, value_10, value_14, value_15, value_17, value_18,
        value_19;
    int64 value_20, value_21, value_22, value_23, value_24, value_25, value_28, value_29, value_30, value_31, a5a, a6a;
    int64 value_9, value_12;
    uint64 value_11, value_13;
    int value_16;
    int64 value_26, value_27;
    char *result;
    char *text_4;
    char *text_5;
    char *text_6;
    char *text_7;
    char *text_8;
    char *text_9;
    char *text_10;
    int64 *pointer_2;
    uint32 *pointer_3;
    char *text_11;
    char *text_12;
    uint32 *pointer_4;
    char *text_13;
    uint32 *pointer_5;
    char *text_14;
    char *text_15;
    char *text_16;
    int64 *pointer_6;
    char *text_17;
    uint32 *pointer_7;

    result = text_2;
    value_1 = a6a;
    pointer_7 = (uint32 *)a5a;
    while (arg_2 > value_1 && arg_1 > value_1) {
        if (!arg_1)
            return result;
        value_2 = *(uint32 *)result;
        value_3 = *(uint64 *)(*pointer_1 + 32);
        value_4 = 0;
        value_5 = 0;
        while (1) {
            value_6 = *(uint32 *)&text_1[4 * value_5];
            if (*(uint16 *)(value_3 + 8 * value_2 + 6) > *(uint16 *)(value_3 + 8 * value_6 + 6))
                break;
            ++value_5;
            value_4 -= 4;
            if (arg_1 == value_5)
                return result;
        }
        value_7 = arg_1 - value_5;
        text_4 = &text_1[-value_4];
        text_16 = text_3;
        pointer_6 = pointer_1;
        text_17 = &text_1[-value_4];
        if (arg_1 - value_5 >= arg_2) {
            if (arg_1 - 1 == value_5) {
                *(uint32 *)&text_1[4 * value_5] = value_2;
                *(uint32 *)result = value_6;
                return result;
            }
            value_31 = value_7 / 2;
            text_8 = &text_1[4 * (value_7 / 2)];
            text_5 = text_3;
            if (text_3 != result) {
                value_12 = (text_3 - result) >> 2;
                text_5 = result;
                value_13 = value_12;
                do {
                    value_13 >>= 1;
                    if (*(uint16 *)(value_3 + 8LL * *(uint32 *)&text_5[4 * value_13] + 6) >
                        *(uint16 *)(value_3 + 8LL * *(uint32 *)&text_8[4 * value_5] + 6)) {
                        text_5 += 4 * value_13 + 4;
                        value_13 = value_12 + ~value_13;
                    }
                    value_12 = value_13;
                } while (value_13);
            }
            text_7 = &text_8[-value_4];
            value_8 = (text_5 - result) >> 2;
            value_14 = value_31;
        } else {
            value_8 = arg_2 / 2;
            text_5 = &result[4 * (arg_2 / 2)];
            if (text_4 == result) {
                text_6 = &text_1[-value_4];
                text_7 = result;
            } else {
                value_9 = result - text_1;
                text_6 = &text_1[-value_4];
                value_10 = (value_4 + value_9) >> 2;
                text_7 = text_4;
                value_11 = value_10;
                do {
                    value_11 >>= 1;
                    if (*(uint16 *)(value_3 + 8LL * *(uint32 *)text_5 + 6) <=
                        *(uint16 *)(value_3 + 8LL * *(uint32 *)&text_7[4 * value_11] + 6)) {
                        text_7 += 4 * value_11 + 4;
                        value_11 = value_10 + ~value_11;
                    }
                    value_10 = value_11;
                } while (value_11);
            }
            value_14 = (text_7 - text_6) >> 2;
        }
        value_30 = value_8;
        value_31 = value_14;
        value_28 = arg_1 - value_14 - value_5;
        value_29 = arg_2 - value_8;
        value_15 = arg_2;
        rotate_index_range(&text_15, text_7, result, text_5);
        if (value_31 + value_30 >= arg_1 + value_15 - (value_31 + value_30) - value_5) {
            text_10 = text_15;
            pointer_2 = pointer_6;
            value_18 = value_31;
            merge_glyph_runs_if_present((int)text_15, (int)text_5, (int)text_16, (int)pointer_6, value_28, value_29);
            text_5 = text_7;
            pointer_1 = pointer_2;
            value_17 = value_30;
            arg_1 = value_18;
            text_3 = text_10;
            text_1 = text_17;
        } else {
            value_16 = (int)text_7;
            text_9 = text_15;
            pointer_1 = pointer_6;
            merge_glyph_runs_if_present((int)text_17, value_16, (int)text_15, (int)pointer_6, value_31, value_30);
            text_1 = text_9;
            text_3 = text_16;
            value_17 = value_29;
            arg_1 = value_28;
        }
        arg_2 = value_17;
        result = text_5;
        value_1 = a6a;
        if (!value_17)
            return result;
    }
    if (arg_1 <= arg_2) {
        if (text_1 != result) {
            pointer_4 = (uint32 *)a5a;
            value_22 = -a5a;
            text_13 = text_1;
            do {
                *pointer_4 = *(uint32 *)text_13;
                text_13 += 4;
                ++pointer_4;
                value_22 -= 4;
            } while (text_13 != result);
            value_23 = *pointer_1;
            while (result != text_3) {
                value_24 = *(uint32 *)result;
                value_25 = *pointer_7;
                value_26 =
                    *(uint16 *)(AT(uint64, value_23, 32) + 8 * value_24 + 6) > *(uint16 *)(AT(uint64, value_23, 32) + 8 * value_25 + 6);
                value_27 =
                    *(uint16 *)(AT(uint64, value_23, 32) + 8 * value_24 + 6) <= *(uint16 *)(AT(uint64, value_23, 32) + 8 * value_25 + 6);
                if (*(uint16 *)(AT(uint64, value_23, 32) + 8 * value_24 + 6) > *(uint16 *)(AT(uint64, value_23, 32) + 8 * value_25 + 6))
                    LOW32(value_25) = *(uint32 *)result;
                pointer_5 = &pointer_7[value_27];
                result += 4 * value_26;
                *(uint32 *)text_1 = value_25;
                text_1 += 4;
                pointer_7 = pointer_5;
                if (pointer_4 == pointer_5)
                    return result;
            }
            return (char *)memmove();
        }
    } else if (result != text_3) {
        pointer_3 = (uint32 *)a5a;
        text_11 = result;
        do {
            *pointer_3 = *(uint32 *)text_11;
            text_11 += 4;
            ++pointer_3;
        } while (text_11 != text_3);
        value_19 = *pointer_1;
        text_12 = text_3 - 4;
        while (result != text_1) {
            value_20 = (uint32) * (pointer_3 - 1);
            value_21 = *((uint32 *)result - 1);
            if (*(uint16 *)(AT(uint64, value_19, 32) + 8 * value_20 + 6) > *(uint16 *)(AT(uint64, value_19, 32) + 8 * value_21 + 6)) {
                result -= 4;
            } else {
                --pointer_3;
                LOW32(value_21) = value_20;
            }
            *(uint32 *)text_12 = value_21;
            text_12 -= 4;
            if (pointer_3 == (uint32 *)a5a)
                return result;
        }
        result = 0;
        do {
            text_14 = &result[(uint64)pointer_3 - 4];
            *(uint32 *)&result[(uint64)text_12] = *(uint32 *)text_14;
            result -= 4;
        } while (text_14 != (char *)a5a);
    }
    return result;
}

// Deletes all atlases in a vector and frees it.
int64 destroy_atlas_pointer_vector(int64 *pointer_1) {
    int64 value_1, result;
    int64 *i;

    value_1 = *pointer_1;
    if (*pointer_1) {
        for (i = (int64 *)pointer_1[1]; i != (int64 *)value_1; delete_font_atlas(i))
            --i;
        pointer_1[1] = value_1;
        return operator_delete();
    }
    return result;
}

// Frees all containers of the game font data.
int64 destroy_game_font_library(int64 *pointer_1) {
    int64 result, value_1;
    int64 *buffer_1[4];

    buffer_1[0] = pointer_1 + 18;
    destroy_font_record_vector(buffer_1);
    buffer_1[0] = pointer_1 + 15;
    destroy_letter_record_vector(buffer_1);
    destroy_string_tree_check((int64)(pointer_1 + 12), pointer_1[13]);
    destroy_vector_tree_check((int64)(pointer_1 + 9), pointer_1[10]);
    destroy_object_tree_check((int64)(pointer_1 + 6), pointer_1[7]);
    buffer_1[0] = pointer_1 + 3;
    result = destroy_icon_record_vector(buffer_1);
    value_1 = *pointer_1;
    if (*pointer_1) {
        pointer_1[1] = value_1;
        return operator_delete();
    }
    return result;
}

// Looks up a game font by name, starting loading if needed.
int64 find_game_font_number(int64 arg_1) {
    uint32 value_1;
    int icon;

    if (fonts_int_366568) {
        value_1 = -1;
        if (fonts_int_366568 > 0) {
            icon = find_icon_by_name(&block_366490, arg_1);
            if (icon >= 0)
                return *(uint32 *)(fonts_block_366538 + 4LL * (uint32)icon);
        }
    } else {
        value_1 = 0;
        if (!fonts_byte_366578) {
            value_1 = 0;
            fonts_byte_366578 = forward_two_argument_call(load_game_fonts_and_icons, 0);
        }
    }
    return value_1;
}

extern _UNKNOWN inside_6bda9;

// Checks the time since the last pause. Careful: it goes on inside of another function, and this C does not show
// what it hands over; the ELF uses the exact code.
int64 pause_loader_periodically(void) {
    uint64 value_1;

    value_1 = __rdtsc();
    if (((uint32)value_1 | ((uint64)HIGH32(value_1) << 32)) - fonts_long_366570 < 0x2DC6C0)
        continue_at(inside_6bda9);
    return remember_pause_time();
}

// Stores the current cycle counter.
uint64 remember_pause_time(void) {
    uint64 result;
    uint32 value_1;

    sleep_or_keep_waiting(0);
    result = __rdtsc();
    value_1 = HIGH32(result);
    result = (uint32)result;
    fonts_long_366570 = (uint32)result | ((uint64)value_1 << 32);
    return result;
}

// Destroys a vector of 64-byte records.
int64 destroy_font_record_vector(int64 **pointer_1) {
    int64 value_1, i, result;
    int64 *pointer_2;

    pointer_2 = *pointer_1;
    value_1 = **pointer_1;
    if (value_1) {
        for (i = pointer_2[1]; i != value_1; destroy_named_shape_record((int64)(pointer_2 + 2), i))
            i -= 64;
        pointer_2[1] = value_1;
        return operator_delete();
    }
    return result;
}

// Destroys a vector of 112-byte records.
int64 destroy_letter_record_vector(int64 **pointer_1) {
    int64 value_1, i, result;
    int64 *pointer_2;

    pointer_2 = *pointer_1;
    value_1 = **pointer_1;
    if (value_1) {
        for (i = pointer_2[1]; i != value_1; destroy_font_record((int64)(pointer_2 + 2), i))
            i -= 112;
        pointer_2[1] = value_1;
        return operator_delete();
    }
    return result;
}

// Destroys a vector of 56-byte records.
int64 destroy_icon_record_vector(int64 **pointer_1) {
    int64 value_1, i, result;
    int64 *pointer_2;

    pointer_2 = *pointer_1;
    value_1 = **pointer_1;
    if (value_1) {
        for (i = pointer_2[1]; i != value_1; destroy_icon_record((int64)(pointer_2 + 2), i))
            i -= 56;
        pointer_2[1] = value_1;
        return operator_delete();
    }
    return result;
}

// Reads the letters and icons from the game's font movies.
int64 load_game_fonts_and_icons(double amount_1, double amount_2) {
    int64 value_1, value_3, value_4, value_5, value_6, value_8, value_9, value_10, value_11, value_12, integer_vector, value_14, result,
        value_20;
    int64 value_21, value_23, string_append_cstring_2, value_26, value_27, value_28, value_30, value_33, value_34, value_35, value_36,
        value_37, value_38;
    char value_2;
    uint64 value_7, value_13, value_16, value_18, value_31;
    int register_overlay_font_2, register_overlay_font_3, value_15, value_17, icon, overlay_texture_entry, value_32;
    uint32 value_19, value_22, value_29;
    uint8 value_24, value_25;
    int128 wide_1, wide_2, wide_3, wide_4;
    const char *text_1;
    uint32 *register_overlay_font_4;
    uint8 *pointer_1;
    char *text_2;
    const char *text_3;

    // Never set in the original either: leftovers of the registers.
    value_32 = 0;
    value_33 = 0;
    if (fonts_int_366568) {
    LABEL_51:
        result = fonts_block_366478;
        if (*((uint64 *)&fonts_block_366478 + 1) == (uint64)fonts_block_366478) {
        LABEL_92:
            fonts_byte_366578 = 0;
            return result;
        }
        value_18 = 0;
        while (1) {
            pointer_1 = *(uint8 **)(result + 8 * value_18);
            if (!*((uint32 *)pointer_1 + 8))
                break;
        LABEL_91:
            ++value_18;
            result = fonts_block_366478;
            if (value_18 >= (int64)(*((uint64 *)&fonts_block_366478 + 1) - fonts_block_366478) >> 3)
                goto LABEL_92;
        }
        value_19 = *pointer_1;
        if ((value_19 & 1) != 0)
            value_20 = *((uint64 *)pointer_1 + 1);
        else
            value_20 = value_19 >> 1;
        if (value_20) {
            if ((value_19 & 1) != 0)
                value_21 = *((uint64 *)pointer_1 + 2);
            else
                value_21 = (int64)(pointer_1 + 1);
            icon = find_icon_by_name(&block_366490, value_21);
        } else {
            icon = -1;
        }
        if (fonts_int_366568 < 0) {
            basic_string_copy_assign(pointer_1 + 120, (uint8 *)&fonts_block_366550);
        } else {
            value_22 = *pointer_1;
            if ((value_22 & 1) != 0)
                value_23 = *((uint64 *)pointer_1 + 1);
            else
                value_23 = value_22 >> 1;
            if (icon < 0 && value_23) {
                ((void (*)(int128 *, char *, uint8 *, double, double))inside_376f4)(&wide_3, aNoFont, pointer_1, amount_1, amount_2);
                string_append_cstring_2 = string_append_cstring(&wide_3, aInTheGameSFont);
                value_24 = *(uint8 *)string_append_cstring_2;
                value_25 = AT(uint8, string_append_cstring_2, 1);
                *(uint64 *)((char *)&wide_4 + 6) = AT(uint64, string_append_cstring_2, 8);
                *(uint64 *)&wide_4 = AT(uint64, string_append_cstring_2, 2);
                value_26 = AT(uint64, string_append_cstring_2, 16);
                amount_1 = 0.0;
                *(uint128 *)string_append_cstring_2 = 0;
                AT(uint64, string_append_cstring_2, 16) = 0;
                if ((pointer_1[120] & 1) != 0)
                    operator_delete();
                pointer_1[120] = value_24;
                pointer_1[121] = value_25;
                value_27 = *(uint64 *)((char *)&wide_4 + 6);
                AT(uint64, pointer_1, 122) = wide_4;
                *((uint64 *)pointer_1 + 16) = value_27;
                *((uint64 *)pointer_1 + 17) = value_26;
                if ((wide_3 & 1) != 0)
                    operator_delete();
                goto LABEL_80;
            }
            *(uint64 *)&amount_1 = *((uint32 *)pointer_1 + 6);
            *(uint64 *)&amount_2 = *((uint32 *)pointer_1 + 7);
            if (!(uint8)render_text_line_picture(pointer_1 + 40, &block_366490, (uint32)icon, pause_loader_periodically,
                                                 AS(vec_f4, *(float *)&amount_1), AS(vec_f4, *(float *)&amount_2))) {
                value_28 = (int64)(pointer_1 + 120);
                text_2 = aThePictureWoul;
                goto LABEL_79;
            }
            overlay_texture_entry =
                create_overlay_texture_entry(&fonts_data_1eae98, value_18, *((uint32 *)pointer_1 + 13), *((uint32 *)pointer_1 + 14));
            *((uint32 *)pointer_1 + 9) = overlay_texture_entry;
            if (overlay_texture_entry < 0) {
                value_28 = (int64)(pointer_1 + 120);
                text_2 = aThePictureCoul;
            LABEL_79:
                amount_1 = string_assign_cstring(value_28, text_2);
            }
        }
    LABEL_80:
        value_29 = pointer_1[120];
        if ((value_29 & 1) != 0)
            value_30 = *((uint64 *)pointer_1 + 16);
        else
            value_30 = value_29 >> 1;
        *((uint32 *)pointer_1 + 8) = 2 * (value_30 == 0) - 1;
        if (value_30 && fonts_int_366568 > 0) {
            if ((value_29 & 1) != 0)
                text_3 = (const char *)*((uint64 *)pointer_1 + 17);
            else
                text_3 = (const char *)(pointer_1 + 121);
            write_log_line_cc1cc("[pictures] gameAtlas: %s", text_3);
        }
        value_31 = __rdtsc();
        if (((uint32)value_31 | ((uint64)HIGH32(value_31) << 32)) - fonts_long_366570 >= 0x2DC6C0) {
            sleep_or_keep_waiting(0);
            fonts_long_366570 = __rdtsc();
        }
        goto LABEL_91;
    }
    value_37 = 0;
    wide_3 = 0;
    value_38 = 0;
    wide_4 = 0;
    open_ui_archive_file(&wide_2, aScaleformFontl, (int)aGfxfontlibEfig, &wide_3);
    if ((fonts_block_366550 & 1) != 0)
        operator_delete();
    fonts_long_366560 = value_36;
    amount_1 = *(double *)&wide_2;
    fonts_block_366550 = wide_2;
    value_1 = (uint8)wide_2 >> 1;
    value_2 = wide_2 & 1;
    value_3 = *((uint64 *)&wide_2 + 1);
    value_4 = *((uint64 *)&wide_2 + 1);
    if ((wide_2 & 1) == 0)
        value_4 = (uint8)wide_2 >> 1;
    if (!value_4) {
        open_ui_archive_file(&wide_2, aScaleformPlatf, (int)aInputIcons, &wide_4);
        if ((fonts_block_366550 & 1) != 0)
            operator_delete();
        fonts_long_366560 = value_36;
        amount_1 = *(double *)&wide_2;
        fonts_block_366550 = wide_2;
        value_3 = *((uint64 *)&wide_2 + 1);
        value_2 = wide_2 & 1;
        value_1 = (uint8)wide_2 >> 1;
    }
    value_5 = value_3;
    if (!value_2)
        value_5 = value_1;
    if (!value_5) {
        wide_1 = wide_3;
        value_34 = value_37;
        wide_3 = 0;
        value_37 = 0;
        ((int64 * (*)()) load_fonts_and_icons_from_movie)(&wide_2, &block_366490, &wide_1, &wide_4, pause_loader_periodically, 0.0,
                                                          amount_2);
        if ((fonts_block_366550 & 1) != 0)
            operator_delete();
        fonts_long_366560 = value_36;
        amount_1 = *(double *)&wide_2;
        fonts_block_366550 = wide_2;
        LOW16(wide_2) = 0;
        if ((uint64)wide_1) {
            *((uint64 *)&wide_1 + 1) = wide_1;
            operator_delete();
        }
        value_3 = *((uint64 *)&fonts_block_366550 + 1);
        value_2 = fonts_block_366550 & 1;
        value_1 = (uint8)fonts_block_366550 >> 1;
    }
    if (value_2)
        value_1 = value_3;
    if (value_1) {
        if (value_2)
            text_1 = (const char *)fonts_long_366560;
        else
            text_1 = (char *)&fonts_block_366550 + 1;
        write_log_line_cc1cc("[pictures] game letters: %s", text_1);
        value_17 = -1;
    LABEL_47:
        fonts_int_366568 = value_17;
        if ((uint64)wide_4) {
            *((uint64 *)&wide_4 + 1) = wide_4;
            operator_delete();
        }
        if ((uint64)wide_3) {
            *((uint64 *)&wide_3 + 1) = wide_3;
            operator_delete();
        }
        goto LABEL_51;
    }
    value_6 = fonts_long_3664a8;
    if ((uint64)fonts_block_3664b0 == fonts_long_3664a8) {
        value_16 = 0x6DB6DB6DB6DB6DB7LL * (((int64)fonts_block_3664b0 - fonts_long_3664a8) >> 3);
        LOW32(value_8) = 0;
    LABEL_46:
        write_log_line_cc1cc("[pictures] game letters: %u fonts, %u letters, %u icons", value_16, value_8,
                             (uint64)(fonts_block_366528 - fonts_long_366520) >> 6);
        value_17 = 1;
        goto LABEL_47;
    }
    value_7 = 0;
    value_8 = 0;
    while (1) {
        *(uint64 *)&amount_1 = *(uint32 *)(value_6 + 56 * value_7 + 24);
        *(uint64 *)&amount_2 = *(uint32 *)(value_6 + 56 * value_7 + 28);
        register_overlay_font_2 = register_overlay_font(&fonts_data_1eae88, value_7, *(float *)&amount_1, *(float *)&amount_2);
        value_9 = *((uint64 *)&fonts_block_366538 + 1);
        if (*((uint64 *)&fonts_block_366538 + 1) >= (uint64)fonts_long_366548)
            break;
        **((uint32 **)&fonts_block_366538 + 1) = register_overlay_font_2;
        value_10 = value_9 + 4;
    LABEL_41:
        *((uint64 *)&fonts_block_366538 + 1) = value_10;
        value_8 +=
            0x6DB6DB6DB6DB6DB7LL * ((int64)(*(uint64 *)(value_6 + 56 * value_7 + 40) - *(uint64 *)(value_6 + 56 * value_7 + 32)) >> 2);
        ++value_7;
        value_6 = fonts_long_3664a8;
        value_16 = 0x6DB6DB6DB6DB6DB7LL * (((int64)fonts_block_3664b0 - fonts_long_3664a8) >> 3);
        if (value_7 >= value_16)
            goto LABEL_46;
    }
    value_35 = value_8;
    value_11 = fonts_block_366538;
    value_12 = (int64)(*((uint64 *)&fonts_block_366538 + 1) - fonts_block_366538) >> 2;
    if ((uint64)(value_12 + 1) <= 0x3FFFFFFFFFFFFFFFLL) {
        value_13 = (fonts_long_366548 - (int64)fonts_block_366538) >> 1;
        if (value_13 <= value_12 + 1)
            value_13 = value_12 + 1;
        if ((uint64)(fonts_long_366548 - fonts_block_366538) >= 0x7FFFFFFFFFFFFFFCLL)
            value_13 = 0x3FFFFFFFFFFFFFFFLL;
        if (value_13) {
            register_overlay_font_3 = register_overlay_font_2;
            integer_vector = allocate_integer_vector(&fonts_long_366548, value_13);
            register_overlay_font_2 = register_overlay_font_3;
            value_9 = *((uint64 *)&fonts_block_366538 + 1);
            value_11 = fonts_block_366538;
        } else {
            integer_vector = 0;
            value_14 = 0;
        }
        register_overlay_font_4 = (uint32 *)(integer_vector + 4 * value_12);
        *register_overlay_font_4 = register_overlay_font_2;
        while (value_9 != value_11) {
            value_15 = *(uint32 *)(value_9 - 4);
            value_9 -= 4;
            *--register_overlay_font_4 = value_15;
        }
        value_10 = integer_vector + 4 * value_12 + 4;
        *(uint64 *)&fonts_block_366538 = register_overlay_font_4;
        *((uint64 *)&fonts_block_366538 + 1) = value_10;
        fonts_long_366548 = integer_vector + 4 * value_14;
        if (value_11)
            operator_delete();
        value_8 = value_35;
        goto LABEL_41;
    }
    throw_font_index_vector_error();
    return open_ui_archive_file(&fonts_block_366538, (uint32)value_7, value_32, value_33);
}

// Passes one parsed item to the font collection.
char collect_game_font_item(uint32 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    render_icon_picture(&block_366490, arg_1, arg_2, arg_4);
    return 1;
}

// Adds data to one font's entry.
char add_font_shape_data(int arg_1, int64 arg_2, int64 arg_3) {
    render_text_to_bitmap((float *)(*(uint64 *)(fonts_block_366478 + 8LL * arg_1) + 40LL), arg_2, arg_3);
    return 1;
}

// Returns the state and measures of a game font atlas. Careful: this C does not know where the original gets
// xmm1_8 from; the ELF uses the exact code.
int64 PC_CALL gameAtlasAt(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    double amount_1;
    uint32 value_1;
    uint32 *game_font_atlas;
    uint32 *pointer_1;

    // Never set in the original either: leftovers of the registers.
    amount_1 = 0;
    game_font_atlas = get_game_font_atlas((void *)arg_1, amount_1, 0.0);
    if (game_font_atlas) {
        value_1 = game_font_atlas[8];
        if (value_1 == 1) {
            if (arg_3)
                *(uint32 *)arg_3 = game_font_atlas[9];
            if (arg_4)
                *(uint32 *)arg_4 = game_font_atlas[13];
            value_1 = 1;
            if (pointer_1)
                *pointer_1 = game_font_atlas[14];
        }
    } else {
        return (uint32)-1;
    }
    return value_1;
}

// Copies the error text of an atlas. Careful: this C does not know where the original gets xmm1_8 from; the ELF
// uses the exact code.
int64 PC_CALL gameAtlasAtError(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    double amount_1;
    uint32 value_1;
    uint8 *game_font_atlas;

    // Never set in the original either: leftovers of the registers.
    amount_1 = 0;
    value_1 = arg_4;
    game_font_atlas = get_game_font_atlas((void *)arg_1, amount_1, 0.0);
    return copy_atlas_error_text(game_font_atlas, arg_3, value_1);
}

// Returns the data of one letter in an atlas. Careful: this C does not know where the original gets xmm1_8 from;
// the ELF uses the exact code.
int64 PC_CALL gameAtlasAtGlyph(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    double amount_1;
    uint8 *game_font_atlas;

    // Never set in the original either: leftovers of the registers.
    amount_1 = 0;
    game_font_atlas = get_game_font_atlas((void *)arg_1, amount_1, 0.0);
    return find_atlas_glyph(game_font_atlas, arg_3);
}

// Returns the data of one icon in an atlas. Careful: this C does not know where the original gets xmm0_8 from;
// the ELF uses the exact code.
int64 PC_CALL gameAtlasAtIcon(int64 arg_1, int64 arg_2, int64 arg_3) {
    double amount_1;
    uint8 *game_font_atlas;

    // Never set in the original either: leftovers of the registers.
    amount_1 = 0;
    game_font_atlas = get_game_font_atlas(0, amount_1, 0.0);
    return find_atlas_icon(game_font_atlas, arg_2);
}

// Returns the measures of the default atlas.
int64 get_default_atlas_measures(uint32 *pointer_1, uint32 *pointer_2, uint32 *pointer_3, uint32 *pointer_4, double amount_1) {
    int64 result, savedregs;
    uint8 *game_font_atlas;
    uint32 *game_font_atlas_2;

    game_font_atlas = get_game_font_atlas(0, AS_DOUBLE(int_16c9ec), 0.0);
    game_font_atlas_2 = game_font_atlas;
    savedregs = (int64)&savedregs;
    if (!game_font_atlas)
        return 0xFFFFFFFFLL;
    result = *((uint32 *)game_font_atlas + 8);
    if ((uint32)result == 1) {
        if (pointer_1)
            *pointer_1 = game_font_atlas_2[9];
        if (pointer_2)
            *pointer_2 = game_font_atlas_2[13];
        if (pointer_3)
            *pointer_3 = game_font_atlas_2[14];
        result = 1;
        if (pointer_4)
            *pointer_4 = game_font_atlas_2[6];
    }
    return result;
}

// Finds or creates the atlas for a font and size.
uint8 *get_game_font_atlas(void *pointer_1, double amount_1, float amount_2) {
    int64 value_2, i, value_3, value_5, value_6, operator_new_2, value_7, operator_new_3, value_9, value_10, value_11, value_12, value_13,
        value_14;
    int64 value_15;
    float amount_3, amount_4, amount_5;
    uint8 value_4;
    int strncasecmp_2;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7;
    uint64 value_8;
    float *value_1;
    void *pointer_2;
    char *text_1;
    char *text_2;
    int64 *pointer_3;
    int64 *pointer_4;
    float *pointer_5;
    uint64 *pointer_6;
    int64 *pointer_7;
    int64 *operator_new_4;
    int64 *pointer_8;
    uint128 buffer_1[2];
    float *pointer_9;
    char *text_3;

    amount_4 = amount_2;
    value_1 = 0;
    if (*(float *)&amount_1 < *(float *)&int_16c5f8 || *(float *)&int_16c654 < *(float *)&amount_1)
        return value_1;
    amount_5 = *(float *)&amount_1;
    if (pointer_1) {
        pointer_2 = &data_15b0c2;
        if (measure_text_length_limited(pointer_1, 0x64u) < 0x65)
            pointer_2 = pointer_1;
    } else {
        pointer_2 = &data_15b0c2;
    }
    string_assign_from_cstring((int64 *)&wide_7, pointer_2);
    value_2 = (uint8)wide_7 >> 1;
    text_1 = (char *)&wide_7 + 1;
    text_2 = text_3;
    if ((wide_7 & 1) != 0)
        value_2 = *((uint64 *)&wide_7 + 1);
    else
        text_2 = (char *)&wide_7 + 1;
    if (value_2) {
        for (i = 0; i != value_2; ++i)
            text_2[i] = to_lower_ascii((uint8)text_2[i]);
    }
    pointer_3 = (int64 *)*((uint64 *)&fonts_block_366478 + 1);
    pointer_4 = (int64 *)fonts_block_366478;
    amount_3 = amount_5;
    if ((uint64)fonts_block_366478 == *((uint64 *)&fonts_block_366478 + 1)) {
    LABEL_34:
        if ((wide_7 & 1) != 0) {
            basic_string_init((uint64 *)&wide_2, text_3, *((uint64 *)&wide_7 + 1));
            amount_3 = amount_5;
            pointer_3 = (int64 *)*((uint64 *)&fonts_block_366478 + 1);
        } else {
            value_11 = (int64)text_3;
            wide_2 = wide_7;
        }
        *(uint64 *)&wide_3 = JOIN64(LOW32(amount_4), LOW32(amount_3));
        *((uint64 *)&wide_3 + 1) = 0xFFFFFFFF00000000LL;
        *(uint64 *)&buffer_1[0] = 0;
        DWORD2(buffer_1[0]) = -1;
        *(uint128 *)((char *)buffer_1 + 12) = 0;
        wide_6 = 0;
        value_14 = 0;
        operator_new_2 = operator_new(144);
        AT(uint64, operator_new_2, 16) = value_11;
        *(uint128 *)operator_new_2 = wide_2;
        value_11 = 0;
        wide_2 = 0;
        AT(uint128, operator_new_2, 24) = wide_3;
        wide_1 = buffer_1[0];
        AT(uint128, operator_new_2, 52) = *(uint128 *)((char *)buffer_1 + 12);
        AT(uint128, operator_new_2, 40) = wide_1;
        AT(uint128, operator_new_2, 72) = 0;
        AT(uint64, operator_new_2, 88) = 0;
        wide_4 = 0;
        value_12 = 0;
        AT(uint64, operator_new_2, 112) = 0;
        AT(uint128, operator_new_2, 96) = 0;
        value_13 = 0;
        wide_5 = 0;
        AT(uint64, operator_new_2, 136) = value_14;
        AT(uint128, operator_new_2, 120) = wide_6;
        wide_6 = 0;
        value_14 = 0;
        if ((uint64)pointer_3 < fonts_long_366488) {
            value_15 = 0;
            *pointer_3 = operator_new_2;
            pointer_6 = pointer_3 + 1;
        LABEL_56:
            *((uint64 *)&fonts_block_366478 + 1) = pointer_6;
            value_1 = (float *)*(pointer_6 - 1);
            delete_font_atlas(&value_15);
            if ((wide_6 & 1) != 0)
                operator_delete();
            if ((uint64)wide_5) {
                *((uint64 *)&wide_5 + 1) = wide_5;
                operator_delete();
            }
            if ((uint64)wide_4) {
                *((uint64 *)&wide_4 + 1) = wide_4;
                operator_delete();
            }
            if ((wide_2 & 1) != 0)
                operator_delete();
            goto LABEL_64;
        }
        pointer_7 = (int64 *)fonts_block_366478;
        value_7 = (int64)((int64)pointer_3 - fonts_block_366478) >> 3;
        if ((uint64)(value_7 + 1) >> 61) {
            get_default_atlas_error();
        } else {
            value_8 = (fonts_long_366488 - (int64)fonts_block_366478) >> 2;
            if (value_8 <= value_7 + 1)
                value_8 = value_7 + 1;
            if ((uint64)(fonts_long_366488 - fonts_block_366478) >= 0x7FFFFFFFFFFFFFF8LL)
                value_8 = 0x1FFFFFFFFFFFFFFFLL;
            if (!value_8) {
                operator_new_3 = 0;
            LABEL_48:
                operator_new_4 = (int64 *)(operator_new_3 + 8 * value_7);
                value_9 = operator_new_3 + 8 * value_8;
                value_15 = 0;
                *operator_new_4 = operator_new_2;
                pointer_6 = operator_new_4 + 1;
                if (pointer_3 == pointer_7) {
                    *(uint64 *)&fonts_block_366478 = operator_new_4;
                    *((uint64 *)&fonts_block_366478 + 1) = operator_new_4 + 1;
                    fonts_long_366488 = operator_new_3 + 8 * value_8;
                } else {
                    do {
                        value_10 = *(pointer_3 - 1);
                        *(pointer_3 - 1) = 0;
                        *--operator_new_4 = value_10;
                        --pointer_3;
                    } while (pointer_3 != pointer_7);
                    pointer_8 = (int64 *)*((uint64 *)&fonts_block_366478 + 1);
                    pointer_3 = (int64 *)fonts_block_366478;
                    *(uint64 *)&fonts_block_366478 = operator_new_4;
                    *((uint64 *)&fonts_block_366478 + 1) = pointer_6;
                    fonts_long_366488 = value_9;
                    while (pointer_8 != pointer_3)
                        delete_font_atlas(--pointer_8);
                }
                if (pointer_3)
                    operator_delete();
                goto LABEL_56;
            }
            if (value_8 <= 0x1FFFFFFFFFFFFFFFLL) {
                operator_new_3 = operator_new(8 * value_8);
                goto LABEL_48;
            }
        }
        throw_bad_array_new_length();
        return (uint8 *)delete_font_atlas((int64 *)((uint8 **)0x90LL));
    }
    if ((wide_7 & 1) != 0) {
        value_3 = *((uint64 *)&wide_7 + 1);
        text_1 = text_3;
    } else {
        value_3 = (uint8)wide_7 >> 1;
    }
    pointer_9 = 0;
    do {
        pointer_5 = (float *)*pointer_4;
        value_4 = *(uint8 *)*pointer_4;
        value_5 = *(uint64 *)(*pointer_4 + 8);
        if ((value_4 & 1) == 0)
            value_5 = *(uint8 *)*pointer_4 >> 1;
        if (value_5 == value_3) {
            if ((value_4 & 1) != 0) {
                strncasecmp_2 = strncasecmp();
                amount_3 = amount_5;
                if (strncasecmp_2)
                    goto LABEL_32;
            LABEL_29:
                if (pointer_5[6] == amount_3 && pointer_5[7] == amount_4)
                    pointer_9 = pointer_5;
                goto LABEL_32;
            }
            if (value_4 < 2u)
                goto LABEL_29;
            value_6 = 0;
            while (*((uint8 *)pointer_5 + value_6 + 1) == text_1[value_6]) {
                if (*(uint8 *)*pointer_4 >> 1 == ++value_6)
                    goto LABEL_29;
            }
        }
    LABEL_32:
        ++pointer_4;
    } while (pointer_4 != pointer_3);
    value_1 = pointer_9;
    if (!pointer_9)
        goto LABEL_34;
LABEL_64:
    if (!*((uint32 *)value_1 + 8) && !fonts_byte_366578)
        fonts_byte_366578 = forward_two_argument_call(load_game_fonts_and_icons, 0);
    if ((wide_7 & 1) != 0)
        operator_delete();
    return value_1;
}

// Frees an atlas and its parts.
int64 delete_font_atlas(int64 *pointer_1) {
    int64 value_1, value_2, value_3, result;

    value_1 = *pointer_1;
    *pointer_1 = 0;
    if (value_1) {
        if ((AT(uint8, value_1, 120) & 1) != 0)
            operator_delete();
        value_2 = AT(uint64, value_1, 96);
        if (value_2) {
            AT(uint64, value_1, 104) = value_2;
            operator_delete();
        }
        value_3 = AT(uint64, value_1, 72);
        if (value_3) {
            AT(uint64, value_1, 80) = value_3;
            operator_delete();
        }
        if ((*(uint8 *)value_1 & 1) != 0)
            operator_delete();
        return operator_delete();
    }
    return result;
}

// Copies the error text of the default atlas.
int64 get_default_atlas_error() {
    uint32 value_1;
    uint8 *game_font_atlas;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    throw_length_error(aVector);
    game_font_atlas = get_game_font_atlas(0, AS_DOUBLE(int_16c9ec), 0.0);
    return copy_atlas_error_text(game_font_atlas, aVector, value_1);
}

// Copies why an atlas failed.
int64 copy_atlas_error_text(int64 game_font_atlas, int64 arg_1, int64 arg_2) {
    int64 result;

    if (!game_font_atlas)
        return report_bad_atlas_size(0, arg_1, arg_2);
    result = 0;
    if (AT(uint32, game_font_atlas, 32) == -1) {
        if ((AT(uint8, game_font_atlas, 120) & 1) != 0)
            return copy_text_to_buffer(AT(uint64, game_font_atlas, 136), arg_1, arg_2);
        else
            return copy_text_to_buffer(game_font_atlas + 121, arg_1, arg_2);
    }
    return result;
}

// Returns the size out of range message.
int64 report_bad_atlas_size(int64 arg_1, int64 arg_2, int64 arg_3) {
    copy_text_to_buffer(aTheSizeIsOutOf, arg_2, arg_3);
    return 0xFFFFFFFFLL;
}

// Returns width and height of an icon scaled to the atlas.
int64 get_game_icon_size(int arg_1, int64 arg_2, uint32 arg_3, float *pointer_1, float *pointer_2, double amount_1) {
    uint32 value_1;
    int64 value_2, value_3, value_4;
    float *game_font_atlas;
    float *game_font_atlas_2;
    float *pointer_3;

    value_1 = 0;
    game_font_atlas = (float *)get_game_font_atlas(0, AS_DOUBLE(int_16c9ec), 0.0);
    if (arg_1 >= 0) {
        game_font_atlas_2 = game_font_atlas;
        if (*((uint32 *)game_font_atlas + 8) == 1) {
            pointer_3 = pointer_2;
            value_2 = fonts_long_3664a8;
            if ((int)(-1227133513 * ((uint64)(fonts_block_3664b0 - fonts_long_3664a8) >> 3)) > arg_1) {
                value_3 = 56LL * (uint32)arg_1;
                if ((AT(uint8, fonts_long_3664a8, value_3) & 1) != 0)
                    value_4 = *(uint64 *)(fonts_long_3664a8 + value_3 + 16);
                else
                    value_4 = fonts_long_3664a8 + value_3 + 1;
                copy_text_to_buffer(value_4, arg_2, arg_3);
                if (pointer_1)
                    *pointer_1 = *(float *)(value_2 + value_3 + 24) * game_font_atlas_2[6];
                value_1 = 1;
                if (pointer_3)
                    *pointer_3 = *(float *)(value_2 + value_3 + 28) * game_font_atlas_2[6];
            }
        }
    }
    return value_1;
}

// Looks up a letter in the default atlas.
int64 get_default_atlas_glyph(int64 arg_1, uint32 arg_2, int64 arg_3, double amount_1) {
    uint8 *game_font_atlas;

    game_font_atlas = get_game_font_atlas(0, AS_DOUBLE(int_16c9ec), 0.0);
    return find_atlas_glyph(game_font_atlas, arg_1);
}

extern _UNKNOWN inside_6d454;

// Looks up a letter if atlas and name are given. Careful: it goes on inside of another function, and this C does
// not show what it hands over; the ELF uses the exact code.
int64 find_atlas_glyph(int64 game_font_atlas, int64 arg_1) {
    uint32 value_1;
    int64 result;
    uint128 *pointer_1;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    pointer_1 = 0;
    if (!game_font_atlas || !arg_1)
        continue_at(inside_6d454);
    copy_atlas_glyph_record(game_font_atlas, arg_1, value_1, pointer_1);
    return result;
}

// Copies the found letter record to the output.
void copy_atlas_glyph_record(int64 arg_1, int64 arg_2, uint32 arg_3, uint128 *pointer_1) {
    int icon;
    char glyph_metrics_checked;
    uint8 buffer_1[28];

    if (AT(uint32, arg_1, 32) == 1) {
        icon = find_icon_by_name(&block_366490, arg_2);
        glyph_metrics_checked = get_glyph_metrics_checked(arg_1 + 40, icon);
        if (pointer_1) {
            if (glyph_metrics_checked) {
                *(uint128 *)((char *)pointer_1 + 12) = *(uint128 *)&buffer_1[12];
                *pointer_1 = *(uint128 *)buffer_1;
            }
        }
    }
}

// Looks up an icon in the default atlas.
int64 get_default_atlas_icon(int64 arg_1, int64 arg_2, double amount_1) {
    uint8 *game_font_atlas;

    game_font_atlas = get_game_font_atlas(0, AS_DOUBLE(int_16c9ec), 0.0);
    return find_atlas_icon(game_font_atlas, arg_1);
}

extern _UNKNOWN inside_6d4d9;

// Looks up an icon in a ready atlas. Careful: it goes on inside of another function, and this C does not show
// what it hands over; the ELF uses the exact code.
int64 find_atlas_icon(int64 game_font_atlas, int64 arg_1) {
    uint128 *pointer_1;

    // Never set in the original either: leftovers of the registers.
    pointer_1 = 0;
    if (!game_font_atlas || !arg_1 || AT(uint32, game_font_atlas, 32) != 1)
        continue_at(inside_6d4d9);
    return copy_atlas_icon_record(game_font_atlas, arg_1, pointer_1);
}

// Copies the found icon record to the output.
int64 copy_atlas_icon_record(int64 arg_1, int64 arg_2, uint128 *pointer_1) {
    int64 result;
    int128 wide_1;
    uint128 buffer_1[2];

    LOW8(result) = find_character_glyph((uint64 *)(arg_1 + 40), arg_2, buffer_1);
    if (!pointer_1 || !(uint8)result)
        return (uint8)result;
    wide_1 = buffer_1[0];
    *(uint128 *)((char *)pointer_1 + 12) = *(uint128 *)((char *)buffer_1 + 12);
    *pointer_1 = wide_1;
    return 1;
}

// Copies the name of the icon with a given number.
int64 get_game_icon_name(int arg_1, int64 arg_2, uint32 arg_3, double amount_1) {
    uint32 value_1;
    uint64 value_2;
    int64 value_3;
    uint8 *game_font_atlas;

    value_1 = 0;
    game_font_atlas = get_game_font_atlas(0, AS_DOUBLE(int_16c9ec), 0.0);
    if (arg_1 >= 0 && *((uint32 *)game_font_atlas + 8) == 1 && (int)arg_3 > 0 && arg_2 &&
        (int)((uint64)(fonts_block_366528 - fonts_long_366520) >> 6) > arg_1) {
        value_2 = (uint64)(uint32)arg_1 << 6;
        if ((AT(uint8, fonts_long_366520, value_2) & 1) != 0)
            value_3 = *(uint64 *)(fonts_long_366520 + value_2 + 16);
        else
            value_3 = fonts_long_366520 + value_2 + 1;
        copy_text_to_buffer(value_3, arg_2, arg_3);
        return 1;
    }
    return value_1;
}

// Returns the measures of the atlas of a named font.
int64 get_named_atlas_measures(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, uint32 *pointer_1, double amount_1,
                               double amount_2) {
    int64 atlas, result;

    atlas = pick_atlas_by_font_name((uint8 *)arg_1, amount_1, amount_2);
    result = ((int64 (*)(int64, int64, int64, int64, int64))inside_6cd01)(atlas, arg_2, arg_3, arg_4, arg_5);
    if (pointer_1) {
        if ((uint32)result == 1)
            *pointer_1 = AT(uint32, atlas, 28);
    }
    return result;
}

// Gets the atlas for a font name, or the default.
int64 pick_atlas_by_font_name(uint8 *pointer_1, double amount_1, double amount_2) {
    double amount_3;
    int value_1;

    if (pointer_1 && *pointer_1) {
        *(uint64 *)&amount_3 = (uint32)int_16c658;
        value_1 = int_16c680;
    } else {
        *(uint64 *)&amount_3 = (uint32)int_16c9ec;
        value_1 = int_16c7a8;
        pointer_1 = 0;
    }
    return (int64)get_game_font_atlas(pointer_1, amount_3, *(float *)&value_1);
}

// Copies the error text of a named atlas.
int64 get_named_atlas_error(int64 arg_1, int64 arg_2, uint32 arg_3, double amount_1, double amount_2) {
    int64 atlas;

    atlas = pick_atlas_by_font_name((uint8 *)arg_1, amount_1, amount_2);
    return copy_atlas_error_text(atlas, arg_2, arg_3);
}

// Looks up a letter in the atlas of a named font.
int64 find_named_atlas_glyph(int64 arg_1, int64 arg_2, uint32 arg_3, int64 arg_4, double amount_1, double amount_2) {
    int64 atlas;

    atlas = pick_atlas_by_font_name((uint8 *)arg_1, amount_1, amount_2);
    return find_atlas_glyph(atlas, arg_2);
}

// Clears the font containers and registers cleanup.
int64 initialize_font_globals(void) {
    fonts_block_366478 = 0;
    fonts_long_366488 = 0;
    return_zero();
    fonts_block_3664c8 = 0;
    block_366490 = 0;
    fonts_data_3664a0 = 0;
    fonts_block_3664b0 = 0;
    fonts_long_3664c0 = (int64)&fonts_block_3664c8;
    fonts_block_3664e0 = 0;
    fonts_long_3664d8 = (int64)&fonts_block_3664e0;
    fonts_block_3664f8 = 0;
    fonts_long_3664f0 = (int64)&fonts_block_3664f8;
    fonts_block_366508 = 0;
    fonts_data_366518 = 0;
    fonts_block_366528 = 0;
    return_zero();
    fonts_block_366538 = 0;
    fonts_long_366548 = 0;
    return_zero();
    fonts_block_366550 = 0;
    fonts_long_366560 = 0;
    return return_zero();
}

// Makes a font from a name, size and bold flag.
int64 createFont(int64 arg_1, int64 arg_2, int arg_3) {
    return create_overlay_font(arg_1, arg_2, arg_3 != 0);
}

// Deletes all made fonts and frees the vector.
int64 destroy_font_pointer_vector(int64 *pointer_1) {
    int64 value_1, result;
    int64 *i;

    value_1 = *pointer_1;
    if (*pointer_1) {
        for (i = (int64 *)pointer_1[1]; i != (int64 *)value_1; delete_overlay_font(i))
            --i;
        pointer_1[1] = value_1;
        return operator_delete();
    }
    return result;
}

// Loads a font file, checks its tables and registers the font. Careful: this C does not know where the original
// gets rdx from; the ELF uses the exact code.
int64 create_overlay_font(int64 arg_1, uint32 arg_2, int arg_3) {
    uint64 text_length_limited, value_13, value_14, value_16, value_19, value_28, value_35, value_50, value_51;
    uint32 value_1, value_2, value_8, stbtt_find_table, stbtt_find_table_4, stbtt_find_table_5, value_21, stbtt_find_table_6, value_40,
        value_47, value_55, value_57;
    int128 wide_1, malloc_2;
    int64 strlen_2, value_3, operator_new_2, whole_file, whole_file_2, value_4, value_10, value_11, stbtt_cff_get_index, value_18;
    int64 value_22, operator_new_3, operator_new_4, value_32, value_34, operator_new_5, value_36, value_37, stbtt_cff_index_get, value_38,
        value_39, stbtt_cff_get_index_2;
    int64 value_43, stbtt_get_subrs, stbtt_cff_get_index_3, value_44, value_45, operator_new_7, value_52, stbtt_cff_get_index_4, value_56;
    int value_5;
    int value_6, stbtt_find_table_2, stbtt_find_table_3, value_12, value_15, value_29, value_30, value_31, register_overlay_font_2,
        value_33, value_41, stbtt_find_table_7, stbtt_find_table_8, stbtt_find_table_9;
    int value_46, stbtt_find_table_10, stbtt_find_table_11, stbtt_find_table_12, stbtt_find_table_13, value_48, value_49,
        stbtt_find_table_14, value_53, value_54, stbtt_find_table_15, value_58;
    int64 value_7;
    uint32 value_9, value_23, value_24;
    bool value_17;
    uint16 value_20;
    int16 value_25, value_26, value_27;
    float amount_1, amount_2;
    char value_42;
    uint8 **i;
    uint8 *pointer_1;
    const char *text_1;
    const char *text_2;
    const char *text_3;
    int64 *pointer_2;
    uint64 *pointer_3;
    int64 *pointer_4;
    int64 *operator_new_6;
    int64 *pointer_5;
    uint64 buffer_1[3];
    const char *text_4;

    // Never set in the original either: leftovers of the registers.
    value_13 = 0;
    value_58 = arg_3;
    text_4 = (const char *)arg_1;
    text_length_limited = measure_text_length_limited(arg_1, 0x190u);
    value_1 = -1;
    value_57 = arg_2;
    if (arg_2 > 0x3E7 || text_length_limited - 1 > 0x18F)
        return value_1;
    wide_1 = block_367ab8;
    if ((uint64)block_367ab8 != *((uint64 *)&block_367ab8 + 1)) {
        strlen_2 = strlen();
        for (i = (uint8 **)wide_1; i != *((uint8 ***)&wide_1 + 1); ++i) {
            pointer_1 = *i;
            value_2 = **i;
            if ((value_2 & 1) != 0)
                value_3 = *((uint64 *)pointer_1 + 1);
            else
                value_3 = value_2 >> 1;
            if (strlen_2 == value_3) {
                if (strlen_2 == -1) {
                    throw_string_out_of_range();
                    goto LABEL_140;
                }
                if (!(uint32)strncasecmp() && *((uint32 *)pointer_1 + 6) == value_57 && pointer_1[32] == (uint8)value_58)
                    return (uint32)(*((uint32 *)pointer_1 + 7) + 63);
            }
        }
    }
    if (*((uint64 *)&wide_1 + 1) - (uint64)wide_1 == 512) {
        write_log_line_cc1cc("[pictures] createFont %s: 64 fonts are made already", text_4);
        return (uint32)-1;
    }
    text_1 = text_4;
    string_assign_from_cstring((int64 *)&malloc_2, text_4);
    value_40 = value_57;
    value_41 = 0;
    value_42 = value_58;
    memset();
    operator_new_2 = operator_new(232);
    *(uint128 *)operator_new_2 = malloc_2;
    AT(uint64, operator_new_2, 16) = value_39;
    value_39 = 0;
    malloc_2 = 0;
    memcpy_import();
    operator_new_7 = operator_new_2;
    value_50 = 0;
    if ((int)convert_utf8_to_utf16(65001, 0, text_1, -1, &malloc_2, 260) > 0 &&
        (uint8)translate_windows_path(&malloc_2, &stbtt_cff_index_get, 0x104u) && find_file_info(&stbtt_cff_index_get, buffer_1) &&
        buffer_1[0] <= 0x1800000u) {
        whole_file = load_whole_file(&stbtt_cff_index_get, &value_50);
        whole_file_2 = whole_file;
        if (whole_file && value_50 >= 0xC && (int)stbtt_GetNumberOfFonts(whole_file) > 0) {
            AT(uint64, operator_new_2, 40) = whole_file_2;
            LOW32(value_4) = 0;
            value_55 = value_57;
            goto LABEL_41;
        }
        free();
    }
    AT(uint64, operator_new_2, 40) = 0;
    value_4 = 8;
    while ((uint32)strstr()) {
        value_4 += 16;
        if (value_4 == 328) {
            write_log_line_cc1cc("[pictures] createFont %s: no such file, and no family this layer has letters for", text_4);
        LABEL_30:
            value_1 = -1;
            goto LABEL_137;
        }
    }
    value_5 = value_57;
    value_6 = *(uint32 *)((char *)&fonts_pointer_1eb6f0 + value_4);
    if (!value_57)
        value_5 = *(uint32 *)((char *)&fonts_pointer_1eb6f0 + value_4);
    if (value_5 > value_6)
        value_6 = value_5;
    if (value_6 >= 601)
        whole_file_2 = fonts_long_1bd4c0;
    else
        whole_file_2 = fonts_long_1bd4b8;
    if (value_6 < 501)
        whole_file_2 = fonts_long_1bd4c8;
    value_55 = value_5;
    AT(uint64, operator_new_2, 40) = whole_file_2;
    LOW8(value_4) = 1;
LABEL_41:
    if ((int)stbtt_GetNumberOfFonts(whole_file_2) <= 0)
        goto LABEL_116;
    value_49 = value_4;
    value_53 = -1;
    value_7 = 0;
    value_48 = 0;
    do {
        if ((uint32)stbtt__isfont((uint8 *)whole_file_2)) {
            value_8 = -(value_7 != 0);
        } else {
            value_8 = -1;
            if (*(uint8 *)whole_file_2 == 116 && AT(uint8, whole_file_2, 1) == 116 && AT(uint8, whole_file_2, 2) == 99 &&
                AT(uint8, whole_file_2, 3) == 102) {
                value_9 = swap_bytes32(AT(uint32, whole_file_2, 4));
                if ((value_9 == (uint32)0x20000LL || value_9 == (uint32)0x10000LL) &&
                    value_7 < (int64)((AT(uint8, whole_file_2, 9) << 16) | (uint64)(AT(uint8, whole_file_2, 8) << 24) |
                                      (AT(uint8, whole_file_2, 10) << 8) | AT(uint8, whole_file_2, 11))) {
                    value_8 = swap_bytes32(*(uint32 *)(whole_file_2 + (uint32)(4 * value_7) + 12));
                }
            }
        }
        stbtt_find_table = stbtt__find_table(whole_file_2, value_8, aCmap);
        stbtt_find_table_13 = stbtt__find_table(whole_file_2, value_8, aLoca);
        stbtt_find_table_2 = stbtt__find_table(whole_file_2, value_8, aHead);
        stbtt_find_table_12 = stbtt__find_table(whole_file_2, value_8, aGlyf);
        stbtt_find_table_10 = stbtt__find_table(whole_file_2, value_8, aHhea);
        stbtt_find_table_11 = stbtt__find_table(whole_file_2, value_8, aHmtx);
        stbtt_find_table_7 = stbtt__find_table(whole_file_2, value_8, aVhea);
        stbtt_find_table_8 = stbtt__find_table(whole_file_2, value_8, aVmtx);
        stbtt_find_table_9 = stbtt__find_table(whole_file_2, value_8, aKern);
        stbtt_find_table_3 = stbtt__find_table(whole_file_2, value_8, aGpos);
        if (stbtt_find_table && stbtt_find_table_2 && stbtt_find_table_10 && stbtt_find_table_11) {
            if (stbtt_find_table_12) {
                value_10 = 0;
                value_11 = 0;
                if (!stbtt_find_table_13)
                    goto LABEL_101;
                goto LABEL_59;
            }
            stbtt_find_table_14 = stbtt_find_table_3;
            stbtt_find_table_15 = stbtt_find_table_2;
            LOW32(buffer_1[0]) = 2;
            LOW32(value_50) = 0;
            value_46 = 0;
            value_47 = 0;
            stbtt_find_table_5 = stbtt__find_table(whole_file_2, value_8, aCff);
            if (!stbtt_find_table_5)
                goto LABEL_101;
            value_45 = whole_file_2 + stbtt_find_table_5;
            *(uint64 *)&malloc_2 = value_45;
            value_44 = 0x2000000000000000LL;
            *((uint64 *)&malloc_2 + 1) = 0x2000000000000000LL;
            DWORD2(malloc_2) = AT(uint8, value_45, 2);
            stbtt__cff_get_index((int64 *)&malloc_2);
            stbtt_cff_get_index = stbtt__cff_get_index((int64 *)&malloc_2);
            stbtt_cff_index_get = stbtt__cff_index_get(stbtt_cff_get_index, value_13, 0);
            stbtt__cff_get_index((int64 *)&malloc_2);
            stbtt_cff_get_index_2 = stbtt__cff_get_index((int64 *)&malloc_2);
            stbtt__dict_get_ints(&stbtt_cff_index_get, 17, 1, &value_50);
            stbtt__dict_get_ints(&stbtt_cff_index_get, 262, 1, buffer_1);
            stbtt__dict_get_ints(&stbtt_cff_index_get, 292, 1, &value_46);
            stbtt__dict_get_ints(&stbtt_cff_index_get, 293, 1, &value_47);
            value_14 = *((uint64 *)&malloc_2 + 1);
            stbtt_get_subrs = stbtt__get_subrs(malloc_2, *((int64 *)&malloc_2 + 1), stbtt_cff_index_get, value_38);
            if (LOW32(buffer_1[0]) == 2) {
                value_15 = value_50;
                if ((uint32)value_50) {
                    value_16 = HIGH32(value_14);
                    if (!value_46) {
                        value_51 = 0;
                        value_56 = 0;
                        value_52 = 0;
                        stbtt_cff_get_index_4 = 0;
                        goto LABEL_104;
                    }
                    value_56 = value_47;
                    if (value_47) {
                        value_54 = value_50;
                        if (value_46 < 0 || value_46 > (int)value_16)
                            goto LABEL_140;
                        DWORD2(malloc_2) = value_46;
                        stbtt_cff_get_index_4 = stbtt__cff_get_index((int64 *)&malloc_2);
                        LOW32(value_16) = HIGH32(malloc_2);
                        value_17 = HIGH_INT32(malloc_2) < (int)value_56 || (int)(value_56 | (HIGH32(malloc_2) - value_56)) < 0;
                        value_18 = malloc_2 + value_56;
                        value_19 = (uint64)(uint32)(HIGH32(malloc_2) - value_56) << 32;
                        if (value_17)
                            value_18 = 0;
                        value_56 = value_18;
                        if (value_17)
                            value_19 = 0;
                        value_51 = value_19;
                        value_15 = value_54;
                    LABEL_104:
                        if (value_15 >= 0 && (int)value_16 >= value_15) {
                            DWORD2(malloc_2) = value_15;
                            stbtt_cff_get_index_3 = stbtt__cff_get_index((int64 *)&malloc_2);
                            stbtt_find_table_2 = stbtt_find_table_15;
                            stbtt_find_table_3 = stbtt_find_table_14;
                            value_10 = value_44;
                            value_11 = value_45;
                        LABEL_59:
                            value_45 = value_11;
                            value_44 = value_10;
                            stbtt_find_table_14 = stbtt_find_table_3;
                            stbtt_find_table_15 = stbtt_find_table_2;
                            stbtt_find_table_4 = stbtt__find_table(whole_file_2, value_8, aMaxp);
                            if (stbtt_find_table_4)
                                value_12 = (uint16)__ROL2__(*(uint16 *)(whole_file_2 + stbtt_find_table_4 + 4), 8);
                            else
                                value_12 = 0xFFFF;
                            value_20 = __ROL2__(*(uint16 *)(whole_file_2 + stbtt_find_table + 2), 8);
                            if (!value_20)
                                goto LABEL_101;
                            LOW32(value_22) = value_20;
                            value_21 = stbtt_find_table + 4;
                            value_22 = (uint32)value_22;
                            value_23 = 0;
                            value_24 = 0;
                            while (1) {
                                value_25 = __ROL2__(AT(uint16, whole_file_2, value_21), 8);
                                if (!value_25)
                                    goto LABEL_81;
                                if (value_25 == 3)
                                    break;
                            LABEL_82:
                                value_21 += 8;
                                if (!--value_22) {
                                    if (value_23 || (value_23 = value_24) != 0) {
                                        value_54 = value_12;
                                        value_27 = *(uint16 *)(whole_file_2 + stbtt_find_table_15 + 50);
                                        stbtt_find_table_6 = stbtt__find_table(whole_file_2, value_8, aOs2);
                                        if (stbtt_find_table_6)
                                            value_28 = (uint16)__ROL2__(*(uint16 *)(whole_file_2 + stbtt_find_table_6 + 4), 8) |
                                                       ((uint64)(*(uint8 *)(whole_file_2 + stbtt_find_table_6 + 63) & 1) << 32);
                                        else
                                            value_28 = 400;
                                        value_29 = value_55;
                                        value_30 = value_7;
                                        if (value_55) {
                                            value_30 = value_55 - value_28;
                                            if ((int)(value_55 - value_28) < 0)
                                                value_30 = value_28 - value_55;
                                        }
                                        value_31 = value_30 + 1000;
                                        if ((uint8)value_58 == (HIGH32(value_28) != 0))
                                            value_31 = value_30;
                                        if (value_53 < 0 || value_31 < value_48) {
                                            operator_new_3 = operator_new_7;
                                            AT(uint64, operator_new_7, 56) = whole_file_2;
                                            AT(uint32, operator_new_3, 64) = value_8;
                                            AT(uint32, operator_new_3, 68) = value_54;
                                            AT(uint32, operator_new_3, 72) = stbtt_find_table_13;
                                            AT(uint32, operator_new_3, 76) = stbtt_find_table_15;
                                            AT(uint32, operator_new_3, 80) = stbtt_find_table_12;
                                            AT(uint32, operator_new_3, 84) = stbtt_find_table_10;
                                            AT(uint32, operator_new_3, 88) = stbtt_find_table_11;
                                            AT(uint32, operator_new_3, 92) = stbtt_find_table_7;
                                            AT(uint32, operator_new_3, 96) = stbtt_find_table_8;
                                            AT(uint32, operator_new_3, 100) = stbtt_find_table_9;
                                            AT(uint32, operator_new_3, 104) = stbtt_find_table_14;
                                            AT(uint32, operator_new_3, 108) = -1;
                                            AT(uint32, operator_new_3, 112) = value_23;
                                            AT(uint32, operator_new_3, 116) = (uint16)__ROL2__(value_27, 8);
                                            AT(uint64, operator_new_3, 120) = value_45;
                                            AT(uint64, operator_new_3, 128) = value_44;
                                            AT(uint64, operator_new_3, 136) = stbtt_cff_get_index_3;
                                            AT(uint64, operator_new_3, 152) = stbtt_cff_get_index_2;
                                            AT(uint64, operator_new_3, 168) = stbtt_get_subrs;
                                            AT(uint64, operator_new_3, 176) = value_43;
                                            AT(uint64, operator_new_3, 184) = stbtt_cff_get_index_4;
                                            AT(uint64, operator_new_3, 192) = value_52;
                                            AT(uint64, operator_new_3, 200) = value_56;
                                            AT(uint64, operator_new_3, 208) = value_51;
                                            amount_1 = (float)(value_29 - (int)value_28) * *(float *)&int_16c9ac;
                                            if (value_29 <= (int)value_28 + 50)
                                                amount_1 = 0.0;
                                            AT(float, operator_new_3, 220) = amount_1;
                                            AT(uint8, operator_new_3, 224) = value_58 & (HIGH32(value_28) == 0);
                                            value_48 = value_31;
                                            value_53 = value_7;
                                        }
                                    }
                                    goto LABEL_101;
                                }
                            }
                            value_26 = __ROL2__(*(uint16 *)(whole_file_2 + value_21 + 2), 8);
                            if (!value_26) {
                                value_24 = stbtt_find_table + swap_bytes32(*(uint32 *)(whole_file_2 + value_21 + 4));
                                goto LABEL_82;
                            }
                            if (value_26 != 10 && value_26 != 1)
                                goto LABEL_82;
                        LABEL_81:
                            value_23 = stbtt_find_table + swap_bytes32(*(uint32 *)(whole_file_2 + value_21 + 4));
                            goto LABEL_82;
                        }
                    LABEL_140:
                        call_abort();
                    }
                }
            }
            value_51 = 0;
            value_56 = 0;
            value_52 = 0;
            stbtt_cff_get_index_4 = 0;
        }
    LABEL_101:
        ++value_7;
        operator_new_4 = operator_new_7;
        whole_file_2 = AT(uint64, operator_new_7, 40);
    } while (value_7 < (int)stbtt_GetNumberOfFonts(whole_file_2));
    if (value_53 < 0) {
        LOW8(value_4) = value_49;
    LABEL_116:
        write_log_line_cc1cc("[pictures] createFont %s: not a TrueType or OpenType font", text_4);
        value_1 = -1;
        if (!(uint8)value_4)
            free();
        goto LABEL_137;
    }
    value_32 = AT(uint64, operator_new_4, 56);
    amount_2 = *(float *)&int_16c594 / (float)(uint16)__ROL2__(*(uint16 *)(value_32 + AT(int, operator_new_4, 76) + 18), 8);
    AT(float, operator_new_4, 216) = amount_2;
    register_overlay_font_2 =
        register_overlay_font((int64)&fonts_data_1eb6e0, (*((uint64 *)&block_367ab8 + 1) - (uint64)block_367ab8) >> 3,
                              (float)(int16)__ROL2__(*(uint16 *)(value_32 + AT(int, operator_new_4, 84) + 4), 8) * amount_2,
                              (float)-(*(uint8 *)(value_32 + AT(int, operator_new_4, 84) + 7) |
                                       (int16)(*(uint8 *)(value_32 + AT(int, operator_new_4, 84) + 6) << 8)) *
                                  amount_2);
    AT(uint32, operator_new_4, 28) = register_overlay_font_2;
    if (!register_overlay_font_2) {
        write_log_line_cc1cc("[pictures] createFont %s: no room for another font", text_4);
        goto LABEL_30;
    }
    text_2 = aItalic;
    if (!(uint8)value_58)
        text_2 = (const char *)&data_15b0c2;
    value_33 = register_overlay_font_2 + 63;
    text_3 = aSelawikStandsI;
    if (!(uint8)value_49)
        text_3 = (const char *)&data_15b0c2;
    write_log_line_cc1cc("[pictures] createFont %s, %d%s: font %d%s", text_4, value_57, text_2, value_33, text_3);
    pointer_2 = (int64 *)*((uint64 *)&block_367ab8 + 1);
    if (*((uint64 *)&block_367ab8 + 1) < (uint64)fonts_long_367ac8) {
        operator_new_7 = 0;
        **((uint64 **)&block_367ab8 + 1) = operator_new_4;
        pointer_3 = pointer_2 + 1;
        goto LABEL_136;
    }
    pointer_4 = (int64 *)block_367ab8;
    value_34 = (int64)(*((uint64 *)&block_367ab8 + 1) - block_367ab8) >> 3;
    if ((uint64)(value_34 + 1) > 0x1FFFFFFFFFFFFFFFLL) {
        initialize_font_list();
    LABEL_142:
        throw_bad_array_new_length();
        return stbtt_GetNumberOfFonts(aPicturesCreate_2);
    }
    value_35 = (fonts_long_367ac8 - (int64)block_367ab8) >> 2;
    if (value_35 <= value_34 + 1)
        value_35 = value_34 + 1;
    if ((uint64)(fonts_long_367ac8 - block_367ab8) >= 0x7FFFFFFFFFFFFFF8LL)
        value_35 = 0x1FFFFFFFFFFFFFFFLL;
    if (!value_35) {
        operator_new_5 = 0;
        goto LABEL_128;
    }
    if (value_35 > 0x1FFFFFFFFFFFFFFFLL)
        goto LABEL_142;
    operator_new_5 = operator_new(8 * value_35);
LABEL_128:
    operator_new_6 = (int64 *)(operator_new_5 + 8 * value_34);
    value_36 = operator_new_5 + 8 * value_35;
    operator_new_7 = 0;
    *operator_new_6 = operator_new_4;
    pointer_3 = operator_new_6 + 1;
    if (pointer_2 == pointer_4) {
        *(uint64 *)&block_367ab8 = operator_new_6;
        *((uint64 *)&block_367ab8 + 1) = operator_new_6 + 1;
        fonts_long_367ac8 = operator_new_5 + 8 * value_35;
    } else {
        do {
            value_37 = *(pointer_2 - 1);
            *(pointer_2 - 1) = 0;
            *--operator_new_6 = value_37;
            --pointer_2;
        } while (pointer_2 != pointer_4);
        pointer_5 = (int64 *)*((uint64 *)&block_367ab8 + 1);
        pointer_2 = (int64 *)block_367ab8;
        *(uint64 *)&block_367ab8 = operator_new_6;
        *((uint64 *)&block_367ab8 + 1) = pointer_3;
        fonts_long_367ac8 = value_36;
        while (pointer_5 != pointer_2)
            delete_overlay_font(--pointer_5);
    }
    if (pointer_2)
        operator_delete();
LABEL_136:
    *((uint64 *)&block_367ab8 + 1) = pointer_3;
    value_1 = *(uint32 *)(*(pointer_3 - 1) + 28LL) + 63;
LABEL_137:
    delete_overlay_font(&operator_new_7);
    return value_1;
}

// Frees one made font.
int64 delete_overlay_font(int64 *pointer_1) {
    int64 result;
    uint8 *pointer_2;

    pointer_2 = (uint8 *)*pointer_1;
    *pointer_1 = 0;
    if (pointer_2) {
        if ((*pointer_2 & 1) != 0)
            operator_delete();
        return operator_delete();
    }
    return result;
}

// Looks up a letter's glyph and computes its advance and bitmap box.
#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/modhost/fonts.s.
bool get_glyph_box_and_metrics(int arg_1, int arg_2, int64 arg_3, vec_f4 vector_1_in, double amount_1, vec_f4 vector_2_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2 = {.f4 = vector_2_in};
    int64 value_1, value_2, value_3, value_4, value_6, value_8, value_14;
    uint32 stbtt_FindGlyphIndex_2, stbtt_GetGlyfOffset;
    uint16 value_5;
    bool value_7;
    Vec128 vector_3, vector_4, vector_5, vector_6, vector_8;
    int value_9, value_10, value_11, value_12;
    BOOL value_13;
    float amount_2, amount_3, fmaxf_2, fminf_2;
    Vec128 vector_7;
    int128 wide_1, wide_2, wide_3;
    int64 value_15;
    uint8 *pointer_1;
    uint8 *pointer_2;

    // Never set in the original either: leftovers of the registers.
    value_2 = 0;
    value_3 = 0;
    vector_8 = vector_1;
    value_1 = *(uint64 *)(block_367ab8 + 8LL * arg_1);
    stbtt_FindGlyphIndex_2 = stbtt_FindGlyphIndex(value_1 + 48, arg_2);
    if (stbtt_FindGlyphIndex_2) {
        value_4 = AT(uint64, value_1, 56);
        value_5 = __ROL2__(*(uint16 *)(value_4 + AT(int, value_1, 84) + 34), 8);
        value_6 = value_4 + AT(int, value_1, 88);
        value_7 = value_5 <= (int)stbtt_FindGlyphIndex_2;
        pointer_1 = (uint8 *)(value_6 + 4LL * value_5 - 4);
        pointer_2 = (uint8 *)(value_6 + 4LL * value_5 - 3);
        if (!value_7) {
            pointer_2 = (uint8 *)(value_6 + (int)(4 * stbtt_FindGlyphIndex_2) + 1);
            pointer_1 = (uint8 *)(value_6 + (int)(4 * stbtt_FindGlyphIndex_2));
        }
        value_8 = (*pointer_1 << 8) | (uint32)*pointer_2;
        *(float *)arg_3 = (float)((float)(int16)value_8 * AT(float, value_1, 216)) * vector_8.m128_f32[0];
        AT(uint128, arg_3, 4) = 0;
        AT(uint32, arg_3, 20) = 0;
        if (AT(uint32, value_1, 132)) {
            wide_1 = 0;
            wide_3 = 0;
            wide_2 = 0;
            value_15 = 0;
            LOW32(wide_1) = 1;
            if (!(uint32)((int64 (*)(int64, uint64, int128 *, int64, int64, int64))stbtt__run_charstring)(
                    value_1 + 48, stbtt_FindGlyphIndex_2, &wide_1, value_8, value_2, value_3))
                return stbtt_FindGlyphIndex_2 != 0;
            value_9 = DWORD2(wide_2);
            value_10 = HIGH32(wide_2);
            value_11 = wide_3;
            value_12 = DWORD1(wide_3);
            value_13 = value_15;
        } else {
            stbtt_GetGlyfOffset = stbtt__GetGlyfOffset(value_1 + 48, stbtt_FindGlyphIndex_2);
            if ((stbtt_GetGlyfOffset & 0x80000000) != 0) {
                value_9 = 0;
                value_11 = 0;
                value_10 = 0;
                value_12 = 0;
            } else {
                value_14 = AT(uint64, value_1, 56);
                value_9 = *(uint8 *)(value_14 + stbtt_GetGlyfOffset + 3) | (int16)(*(uint8 *)(value_14 + stbtt_GetGlyfOffset + 2) << 8);
                value_11 = *(uint8 *)(value_14 + stbtt_GetGlyfOffset + 5) | (int16)(*(uint8 *)(value_14 + stbtt_GetGlyfOffset + 4) << 8);
                value_10 = *(uint8 *)(value_14 + stbtt_GetGlyfOffset + 7) | (int16)(*(uint8 *)(value_14 + stbtt_GetGlyfOffset + 6) << 8);
                value_12 = *(uint8 *)(value_14 + stbtt_GetGlyfOffset + 9) | (int16)(*(uint8 *)(value_14 + stbtt_GetGlyfOffset + 8) << 8);
            }
            value_13 = (stbtt_GetGlyfOffset & 0x80000000) == 0;
        }
        if (value_13) {
            vector_4 = vector_8;
            amount_2 = AT(float, value_1, 216) * vector_8.m128_f32[0];
            vector_4.m128_f32[0] =
                (float)((float)(vector_8.m128_f32[0] * AT(float, value_1, 220)) * *(float *)&int_16c700) + *(float *)&int_16c700;
            amount_3 = 0.0;
            if (AT(uint8, value_1, 224))
                amount_3 = *(float *)&int_16c78c * amount_2;
            vector_3.m128_f32[0] = (float)value_12;
            fmaxf_2 = amount_3 * (float)value_11;
            fminf_2 = amount_3 * (float)value_12;
            vector_5 = 0;
            vector_2.m128_f32[0] = (float)((float)((float)value_9 * amount_2) + fminf(fmaxf_2, fminf_2)) - vector_4.m128_f32[0];
            vector_5.m128_f32[0] = (float)((float)((float)value_10 * amount_2) + fmaxf(fminf_2, fmaxf_2)) + vector_4.m128_f32[0];
            vector_6 = mm_xor_ps(vector_3, (Vec128)block_16c1e0);
            vector_6.m128_f32[0] = (float)(vector_6.m128_f32[0] * amount_2) - vector_4.m128_f32[0];
            vector_4.m128_f32[0] = vector_4.m128_f32[0] - (float)((float)value_11 * amount_2);
            vector_7 = mm_cvttps_epi32(mm_round_ps(mm_insert_ps(vector_2, vector_6, 16), 9));
            AT(Vec128, arg_3, 4) =
                mm_unpacklo_epi64(vector_7, mm_sub_epi32(mm_cvttps_epi32(mm_round_ps(mm_insert_ps(vector_5, vector_4, 16), 10)), vector_7));
        }
    }
    return stbtt_FindGlyphIndex_2 != 0;
}
#endif

// Clears the font vector and registers cleanup.
int64 initialize_font_list(void) {
    throw_length_error(aVector);
    block_367ab8 = 0;
    fonts_long_367ac8 = 0;
    return return_zero();
}

// Script function that returns the height of a text. Careful: this C does not know where the original gets
// xmm1_4 from; the ELF uses the exact code.
void PC_CALL getTextHeight(int64 arg_1, int64 arg_2, int64 arg_3) {
    int64 value_1, value_2;
    float amount_1;
    uint32 value_3;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    amount_1 = 0;
    value_2 = 0;
    if ((int)arg_3 >= 64) {
        value_3 = arg_3 - 63;
        value_2 = 0;
        if (is_registered_font_id(arg_3 - 63))
            value_2 = value_3;
    }
    if (arg_1 && (float)(amount_1 - amount_1) == 0.0 && amount_1 > 0.0 && *(uint8 *)arg_1) {
        if ((uint32)value_2)
            get_overlay_line_height(value_2, AS(vec_f4, value_1));
    }
}

// Draws multiline text inside a mask. Careful: this C does not know where the original gets xmm4_8 from; the ELF
// uses the exact code.
void draw_overlay_text_9426c(int64 arg_1, uint64 strlen_2, uint32 *pointer_1, vec_f4 vector_1_in, vec_f4 vector_2_in, vec_f4 vector_3_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2 = {.f4 = vector_2_in};
    Vec128 vector_3 = {.f4 = vector_3_in};
    uint64 strlen_3, value_3, strlen_4, value_4, value_7, strlen_5;
    int64 value_1, snprintf_2, value_5, value_6, value_10, value_11, value_14, value_16, value_18, value_19, savedregs;
    Vec128 vector_4, vector_5, vector_6, inserted, vector_7, vector_8, vector_9, vector_11, vector_13, vector_14, vector_15, vector_16,
        vector_17, vector_18;
    Vec128 vector_19, vector_20, vector_21;
    int value_2, value_8, value_9, value_20;
    Vec128 vector_10;
    Vec128 vector_12;
    uint8 value_12;
    bool rounded_mask;
    double amount_1, amount_3;
    float amount_2, amount_4, amount_5;
    uint8 *pointer_2;
    void *pointer_3;
    void (*value_13)(uint32 *, void *, int64, char *, float, double, double, float);
    uint32 *pointer_4;
    void (*value_15)(uint32 *, void *, int64, char *, float, double, double, float);
    uint32 *pointer_5;
    int64 (*value_17)(void);
    char buffer_1[512];
    uint32 *pointer_6;

    // Never set in the original either: leftovers of the registers.
    amount_1 = 0;
    value_14 = 0;
    value_16 = 0;
    savedregs = (int64)&savedregs;
    vector_19 = vector_3;
    strlen_3 = strlen_2;
    value_1 = arg_1;
    vector_17 = vector_2;
    vector_18 = vector_1;
    if (!fonts_byte_3a64e8) {
        fonts_long_3a64e0 = find_script_api_function(aDrawtext);
        fonts_byte_3a64e8 = 1;
    }
    if (arg_1) {
        if (strlen_2) {
            vector_4 = mm_and_ps(
                mm_insert_ps(mm_insert_ps(mm_insert_ps(vector_17, (Vec128)vector_18.m128_u32[0], 16), (Vec128)vector_19.m128_u32[0], 32),
                             (Vec128)*pointer_1, 48),
                (Vec128)block_16bde0);
            if (!mm_movemask_ps(mm_or_ps(mm_cmpunord_ps(vector_4, (Vec128)block_16b970), mm_cmpeq_ps(vector_4, (Vec128)block_16b970))) &&
                AS_FLOAT(pointer_1[1] & block_16bde0) != *(float *)&int_16c7dc &&
                AS_FLOAT(pointer_1[2] & block_16bde0) != *(float *)&int_16c7dc && vector_19.m128_f32[0] > 0.0 &&
                AS_FLOAT(pointer_1[3] & block_16bde0) != *(float *)&int_16c7dc) {
                pointer_6 = pointer_1;
                value_20 = 0;
                amount_4 = *(float *)&fonts_int_16c9fc * vector_19.m128_f32[0];
                value_2 = 0;
                value_3 = 0;
                strlen_5 = strlen_2;
                do {
                    if (strlen_3 <= value_3)
                        snprintf_2 = 0;
                    else
                        snprintf_2 = snprintf();
                    strlen_4 = snprintf_2 - value_1;
                    if (!snprintf_2)
                        strlen_4 = strlen_3;
                    value_4 = strlen_4 - value_3;
                    value_5 = 511;
                    if (strlen_4 - value_3 < 0x1FF)
                        value_5 = strlen_4 - value_3;
                    value_6 = value_1;
                    pointer_2 = (uint8 *)(value_1 + value_3);
                    if (value_4 >= 0x200) {
                        while ((pointer_2[value_5] & 0xC0) == 0x80) {
                            value_7 = value_5 - 1;
                            if (value_5 != 1) {
                                --value_5;
                                if (value_7 < value_4)
                                    continue;
                            }
                            goto LABEL_24;
                        }
                    }
                    value_7 = value_5;
                LABEL_24:
                    pointer_3 = pointer_2;
                    memcpy_import();
                    buffer_1[value_7] = 0;
                    value_1 = value_6;
                    if (buffer_1[0]) {
                        vector_5 = vector_19;
                        vector_5.m128_f32[0] = get_scaled_text_width(buffer_1, *(double *)vector_19.m128_u64);
                        if (value_20 == 2) {
                            vector_6 = vector_18;
                            vector_6.m128_f32[0] = vector_18.m128_f32[0] - vector_5.m128_f32[0];
                        } else {
                            vector_6 = vector_18;
                            if (value_20 == 1) {
                                vector_6 = vector_5;
                                vector_6.m128_f32[0] = (float)(vector_5.m128_f32[0] * *(float *)&int_16c744) + vector_18.m128_f32[0];
                            }
                        }
                        if (!fonts_byte_3a6508) {
                            vector_20 = vector_6;
                            vector_21 = vector_5;
                            value_17 = (int64 (*)(void))find_script_api_function(aEndmask);
                            vector_5 = vector_21;
                            vector_6 = vector_20;
                            fonts_long_3a6500 = value_17;
                            fonts_byte_3a6508 = 1;
                        }
                        value_8 = int_3a63cc;
                        if (int_3a63cc) {
                            value_9 = 16;
                            if (int_3a63cc < 16)
                                value_9 = int_3a63cc;
                            value_10 = 16LL * value_9;
                            pointer_3 = &data_3a63e0;
                            value_11 = *(uint64 *)((char *)&data_3a63e0 + value_10 - 16);
                            inserted = (Vec128) * (uint64 *)((char *)&data_3a63e0 + value_10 - 8);
                        } else {
                            inserted = mm_insert_ps((Vec128)(uint32)int_1ed278, (Vec128)(uint32)int_1ed27c, 16);
                            value_11 = 0;
                        }
                        vector_7 = AS(Vec128, 0);
                        vector_7.m128_f32[0] = (float)((float)value_2 * vector_19.m128_f32[0]) + vector_17.m128_f32[0];
                        vector_8 = mm_insert_ps(vector_5, vector_7, 16);
                        vector_9 = mm_add_ps(mm_insert_ps(vector_6, vector_19, 16), vector_8);
                        value_18 = value_11;
                        vector_10.m128i_i64[0] = value_11;
                        vector_8.m128_f32[0] = vector_6.m128_f32[0];
                        mm_storel_ps((double *)&value_19, inserted);
                        vector_11 = mm_cmpnlt_ps(mm_blendv_ps(mm_max_ps((Vec128)(uint64)value_11, vector_8), (Vec128)(uint64)value_11,
                                                              mm_cmpunord_ps(vector_8, vector_8)),
                                                 mm_blendv_ps(mm_min_ps(inserted, vector_9), inserted, mm_cmpunord_ps(vector_9, vector_9)));
                        vector_12 = (Vec128)mm_unpacklo_ps(vector_11, vector_11);
                        if (!mm_movemask_pd(vector_12)) {
                            if (value_8 && (vector_13 = mm_cmpnle_ps(mm_movehdup_ps((Vec128)(uint64)value_11), vector_7),
                                            vector_10 = (Vec128)mm_or_ps(mm_cmpnle_ps((Vec128)(uint64)value_11, vector_6), vector_13),
                                            vector_14 = mm_cmpnle_ps(vector_9, inserted), vector_9 = mm_unpacklo_ps(vector_14, vector_14),
                                            value_12 = mm_movemask_pd((Vec128)vector_9),
                                            ((value_12 & 2) != 0) | (value_12 | (uint8)mm_cvtsi128_si32(vector_10)) & 1)) {
                                vector_20 = vector_6;
                                vector_21 = vector_7;
                                rounded_mask =
                                    begin_rounded_mask((char *)&value_18, *(double *)vector_13.m128_u64, *(double *)inserted.m128_u64,
                                                       *(double *)vector_9.m128_u64, *(double *)vector_10.m128i_i64);
                                value_13 = (void (*)(uint32 *, void *, int64, char *, float, double, double, float))fonts_long_3a64e0;
                                vector_15 = vector_20;
                                vector_15.m128_f32[0] = vector_20.m128_f32[0] / *(float *)&int_1ed278;
                                vector_20 = vector_15;
                                vector_15.m128_i32[0] = int_1ed27c;
                                vector_16 = vector_21;
                                vector_16.m128_f32[0] = vector_21.m128_f32[0] / *(float *)&int_1ed27c;
                                vector_21 = vector_16;
                                vector_16.m128_u64[0] = LOW32(amount_4);
                                vector_16.m128_f32[0] = amount_4 / *(float *)&int_1ed27c;
                                amount_5 = amount_4 / *(float *)&int_1ed27c;
                                pointer_4 = pointer_6;
                                pack_float_color(pointer_6, AS_DOUBLE(int_1ed27c), *(double *)vector_16.m128_u64,
                                                 *(double *)vector_9.m128_u64, *(double *)vector_10.m128i_i64, amount_1);
                                value_13(pointer_4, pointer_3, value_14, buffer_1, vector_15.m128_f32[0], *(double *)vector_20.m128_u64,
                                         *(double *)vector_21.m128_u64, amount_5);
                                value_1 = value_6;
                                if (rounded_mask)
                                    fonts_long_3a6500();
                            } else {
                                value_15 = (void (*)(uint32 *, void *, int64, char *, float, double, double, float))fonts_long_3a64e0;
                                vector_6.m128_f32[0] = vector_6.m128_f32[0] / *(float *)&int_1ed278;
                                vector_20 = vector_6;
                                amount_2 = *(float *)&int_1ed27c;
                                vector_7.m128_f32[0] = vector_7.m128_f32[0] / *(float *)&int_1ed27c;
                                vector_21 = vector_7;
                                *(uint64 *)&amount_3 = LOW32(amount_4);
                                *(float *)&amount_3 = amount_4 / *(float *)&int_1ed27c;
                                amount_5 = amount_4 / *(float *)&int_1ed27c;
                                pointer_5 = pointer_6;
                                pack_float_color(pointer_6, AS_DOUBLE(int_1ed27c), amount_3, *(double *)vector_9.m128_u64,
                                                 *(double *)vector_10.m128i_i64, vector_12.m128d_f64[0]);
                                value_15(pointer_5, pointer_3, value_16, buffer_1, amount_2, *(double *)vector_20.m128_u64,
                                         *(double *)vector_21.m128_u64, amount_5);
                            }
                        }
                    }
                    ++value_2;
                    value_3 = strlen_4 + 1;
                    strlen_3 = strlen_5;
                } while (strlen_4 + 1 <= strlen_5);
            }
        }
    }
}

// Returns the width of a text.
float get_text_width(int64 arg_1, int64 label_visible_length, double text_width) {
    float buffer_1[3];

    buffer_1[0] = 0.0;
    measure_text_size(arg_1, label_visible_length, buffer_1, 0, AS(vec_f4, text_width));
    return buffer_1[0];
}

// Computes width and height of a multiline text.
void measure_text_size(int64 arg_1, uint64 strlen_2, uint32 *pointer_1, uint32 *pointer_2, vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    int value_1, value_4;
    uint32 value_2;
    int64 value_3, snprintf_2, value_7, value_11;
    uint64 value_5, strlen_3, value_6, value_8, value_9, strlen_4;
    Vec128 vector_2, vector_3;
    int32 value_10;
    Vec128 vector_4;
    float fmaxf_2, amount_1;
    char buffer_1[512];
    uint32 *pointer_3;
    uint32 *pointer_4;

    amount_1 = AS_FLOAT(mm_cvtsi128_si32(vector_1));
    value_1 = 0;
    value_2 = 0;
    if (arg_1) {
        if (strlen_2) {
            value_3 = arg_1;
            value_4 = mm_cvtsi128_si32(mm_cvtsi32_si128(LOW32(amount_1)));
            if (value_4 >= 0 && (value_4 & 0x7FFFFFFFu) - 0x800000 < 0x7F000000 || (uint32)(value_4 - 1) < 0x7FFFFF) {
                pointer_4 = pointer_1;
                pointer_3 = pointer_2;
                value_1 = 0;
                value_5 = 0;
                strlen_4 = strlen_2;
                value_11 = arg_1;
                do {
                    fmaxf_2 = *(float *)&value_2;
                    if (strlen_2 <= value_5) {
                        snprintf_2 = 0;
                    } else {
                        snprintf_2 = snprintf();
                        strlen_2 = strlen_4;
                    }
                    strlen_3 = snprintf_2 - value_3;
                    if (!snprintf_2)
                        strlen_3 = strlen_2;
                    value_6 = strlen_3 - value_5;
                    value_7 = 511;
                    if (strlen_3 - value_5 < 0x1FF)
                        value_7 = strlen_3 - value_5;
                    value_8 = value_3 + value_5;
                    if (value_6 >= 0x200) {
                        while ((AT(uint8, value_8, value_7) & 0xC0) == 0x80) {
                            value_9 = value_7 - 1;
                            if (value_7 != 1) {
                                --value_7;
                                if (value_9 < value_6)
                                    continue;
                            }
                            goto LABEL_18;
                        }
                    }
                    value_9 = value_7;
                LABEL_18:
                    memcpy_import();
                    buffer_1[value_9] = 0;
                    ++value_1;
                    vector_2 = (Vec128)LOW32(amount_1);
                    vector_2.m128_f32[0] = get_scaled_text_width(buffer_1, AS_DOUBLE((uint64)LOW32(amount_1)));
                    vector_3 = mm_cmpunord_ss((Vec128)LOW32(fmaxf_2), (Vec128)LOW32(fmaxf_2));
                    value_10 = vector_3.m128_i32[0] & vector_2.m128_i32[0];
                    vector_2.m128_f32[0] = AS(float, fmaxf(AS(vec_f4, vector_2.m128_f32[0]), AS(vec_f4, fmaxf_2)));
                    value_2 = mm_andnot_ps(vector_3, vector_2).m128_u32[0] | value_10;
                    value_5 = strlen_3 + 1;
                    strlen_2 = strlen_4;
                    value_3 = value_11;
                } while (strlen_3 + 1 <= strlen_4);
                pointer_2 = pointer_3;
                pointer_1 = pointer_4;
            }
        }
    }
    if (pointer_1)
        *pointer_1 = value_2;
    if (pointer_2) {
        vector_4 = AS(Vec128, 0);
        if (value_1) {
            vector_4 = AS(Vec128, 0);
            *(float *)vector_4.m128i_i32 = (float)value_1 * amount_1;
        }
        *pointer_2 = mm_cvtsi128_si32(vector_4);
    }
}

// Returns a text's width in pixels through getTextWidth.
float get_scaled_text_width(char *text_1, double amount_1) {
    int64 value_1, value_2;
    char *text_2;
    float (*value_3)(char *, int64, int64, char *, float, double);

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    text_2 = text_1;
    if (fonts_byte_3a64f8 == 1) {
        value_3 = (float (*)(char *, int64, int64, char *, float, double))fonts_long_3a64f0;
    } else {
        text_1 = aGettextwidth;
        value_3 = (float (*)(char *, int64, int64, char *, float, double))find_script_api_function(aGettextwidth);
        *(uint64 *)&amount_1 = LOW32(amount_1);
        fonts_long_3a64f0 = (int64)value_3;
        fonts_byte_3a64f8 = 1;
    }
    *(float *)&amount_1 = (float)(*(float *)&amount_1 * *(float *)&fonts_int_16c9fc) / *(float *)&int_1ed27c;
    *(float *)&amount_1 = value_3(text_1, value_2, value_1, text_2, *(float *)&amount_1, amount_1) * *(float *)&int_1ed278;
    return *(float *)&amount_1;
}

// Adds up the advance widths of a wide string for a font.
float measure_text_width(int64 arg_1, int arg_2, int64 arg_3, double amount_1) {
    int value_1, value_2, value_3;
    float glyph_advance, value_4;
    uint8 buffer_1[700];

    init_text_rasterizer(buffer_1, arg_3, amount_1);
    if (arg_2 <= 0) {
        value_4 = 0.0;
    } else {
        value_1 = 0;
        value_4 = 0.0;
        do {
            value_2 = value_1 + 1;
            value_3 = *(uint16 *)(arg_1 + 2LL * value_1);
            if ((uint32)(value_3 - 55296) <= 0x3FF && value_2 < arg_2 && (*(uint16 *)(arg_1 + 2LL * value_2) & 0xFC00) == 0xDC00) {
                value_3 = ((value_3 - 55296) << 10) + *(uint16 *)(arg_1 + 2LL * value_2) + 9216;
                value_2 = value_1 + 2;
            }
            glyph_advance = measure_glyph_advance(value_3, buffer_1);
            value_4 = value_4 + (float)(glyph_advance * data_16d2d0[AT(uint8, arg_3, 12) == 0]);
            value_1 = value_2;
        } while (value_2 < arg_2);
    }
    destroy_text_rasterizer(buffer_1);
    return value_4;
}

// Renders the glyphs of a wide string into bitmap pixels.
int64 draw_text_into_bitmap(int64 *pointer_1, int64 *pointer_2, int arg_1, int64 arg_2, int arg_3, int *pointer_3, vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    int64 value_1, value_3, value_8, value_10, value_12, value_14, value_15, font, value_20, value_21, value_24, value_25, value_28,
        value_29;
    int64 value_33, value_34, value_35, value_36, value_37, value_38, value_39, value_40, value_41;
    Vec128 vector_2, vector_3;
    int value_2, value_4, value_5, value_6, value_7, value_9, value_11, value_13, value_16, value_22, value_23, value_26, value_27,
        value_31;
    int value_42, value_43;
    float amount_1, amount_2, glyph_advance, amount_3;
    uint32 value_17, value_18, value_30, value_32;
    char value_19;
    int64 *pointer_4;
    uint8 *pointer_5;
    int *pointer_6;
    uint8 buffer_1[696];
    int64 *pointer_7;
    int64 *pointer_8;
    uint8 *pointer_9;
    int *pointer_10;

    pointer_10 = pointer_3;
    value_43 = arg_3;
    value_41 = arg_2;
    value_42 = arg_1;
    amount_3 = vector_1.m128_f32[0];
    pointer_4 = pointer_2;
    pointer_8 = pointer_1;
    if (*pointer_2 && get_font_object(*pointer_2))
        pointer_5 = (uint8 *)*pointer_2;
    else
        pointer_5 = &data_1f2c88;
    pointer_9 = pointer_5;
    init_text_rasterizer(buffer_1, pointer_5, *(double *)vector_1.m128_u64);
    if (*((uint8 *)pointer_4 + 20)) {
        value_1 = (int64)pointer_9;
        vector_1.m128_f32[0] = measure_text_width(value_41, value_43, pointer_9, *(double *)vector_1.m128_u64);
        vector_2 = (Vec128)AT(uint32, value_1, 4);
        vector_2.m128_f32[0] = vector_2.m128_f32[0] * *(float *)&int_16c5f0;
        value_2 = value_42 + (int)mm_round_ss(vector_2, vector_2, 10).m128_f32[0];
        LOW32(value_3) = pointer_10[1];
        value_4 = value_42;
        if ((int)value_3 > value_42)
            value_4 = pointer_10[1];
        if (value_4 < value_2) {
            value_5 = pointer_10[3];
            if (value_4 < value_5) {
                vector_1.m128_f32[0] = vector_1.m128_f32[0] + amount_3;
                value_6 = (int)mm_round_ss(vector_1, vector_1, 10).m128_f32[0];
                value_7 = (int)mm_round_ss((Vec128)0LL, (Vec128)LOW32(amount_3), 9).m128_f32[0];
                value_8 = *pointer_8;
                if ((int)value_3 <= value_42)
                    LOW32(value_3) = value_42;
                value_3 = (int)value_3;
                value_9 = pointer_10[2];
                value_10 = 4LL * (int)value_3;
                amount_1 = amount_3;
                do {
                    value_11 = *pointer_10;
                    if (amount_1 > (float)*pointer_10)
                        value_11 = value_7;
                    if (value_11 < value_6 && value_11 < value_9) {
                        value_12 = value_11 + 1LL;
                        do {
                            *(uint32 *)(value_8 + value_10 * *((int *)pointer_8 + 4) + 4 * value_12 - 4) =
                                ((uint8) * ((uint32 *)pointer_4 + 3) << 16) | *((uint32 *)pointer_4 + 3) & 0xFF00 |
                                (uint8)BYTE2(*((uint32 *)pointer_4 + 3));
                            value_9 = pointer_10[2];
                            if (value_12 >= value_6)
                                break;
                        } while (value_12++ < value_9);
                        value_5 = pointer_10[3];
                    }
                    if (++value_3 >= value_2)
                        break;
                    value_10 += 4;
                } while (value_3 < value_5);
            }
        }
    }
    get_glyph_cache();
    pointer_6 = pointer_10;
    if (value_43 > 0) {
        value_13 = 0;
        pointer_7 = pointer_4;
        do {
            value_14 = (uint32)(value_13 + 1);
            value_15 = *(uint16 *)(value_41 + 2LL * value_13);
            if ((uint32)(value_15 - 55296) <= 0x3FF && (int)value_14 < value_43 &&
                (*(uint16 *)(value_41 + 2LL * (int)value_14) & 0xFC00) == 0xDC00) {
                value_15 = (((uint32)value_15 - 55296) << 10) + (uint32) * (uint16 *)(value_41 + 2LL * (int)value_14) + 9216;
                value_14 = (uint32)(value_13 + 2);
            }
            value_39 = value_14;
            amount_2 = data_16d2d0[pointer_9[12] == 0];
            value_40 = value_15;
            font = ((int64 * (*)()) get_font_for_weight)(value_15, buffer_1, amount_2, *(float *)&int_16c594, amount_3);
            if (font) {
                vector_3 = (Vec128) * ((uint32 *)pointer_9 + 1);
                vector_3.m128_f32[0] = (float)(vector_3.m128_f32[0] * *(float *)&int_16c6f4) + *(float *)&int_16c700;
                value_16 = AT(uint32, font, 12);
                if (value_16 > 0) {
                    value_33 = (uint32)(int)mm_round_ss((Vec128)0LL, (Vec128)LOW32(amount_3), 9).m128_f32[0];
                    value_17 = value_42 + (int)mm_round_ss(vector_3, vector_3, 9).m128_f32[0];
                    value_18 =
                        ((uint8) * ((uint32 *)pointer_4 + 2) << 16) | pointer_4[1] & 0xFF00 | (uint8)BYTE2(*((uint32 *)pointer_4 + 2));
                    value_19 = pointer_9[13];
                    value_20 = AT(uint64, font, 16);
                    value_21 = 0;
                    value_38 = value_17;
                    value_37 = value_20;
                    do {
                        value_22 = AT(uint32, font, 4) + value_17 + value_21;
                        if (value_22 >= pointer_6[1] && value_22 < pointer_6[3]) {
                            value_23 = AT(uint32, font, 8);
                            if (value_23 > 0) {
                                value_35 = *pointer_8;
                                value_36 = value_22;
                                value_24 = 0;
                                value_34 = value_21;
                                do {
                                    value_25 = value_23;
                                    value_26 = 0;
                                    if (*(char *)(value_24 + value_20 + value_23 * value_21) < 0)
                                        value_26 = 255;
                                    if (!value_19)
                                        value_26 = *(uint8 *)(value_24 + value_20 + value_23 * value_21);
                                    if (value_26) {
                                        value_27 = *(uint32 *)font + value_24 + value_33;
                                        if (value_27 >= *pointer_6 && value_27 < pointer_6[2]) {
                                            value_28 = value_27;
                                            value_29 = value_35 + 4 * value_36 * *((int *)pointer_8 + 4);
                                            value_30 = *(uint32 *)(value_29 + 4LL * value_27);
                                            value_31 = 0;
                                            value_32 = -8;
                                            do {
                                                value_32 += 8;
                                                value_31 |= (16843010 *
                                                             (uint64)(value_26 * (uint8)(value_18 >> value_32) +
                                                                      (value_26 ^ 0xFF) * (uint32)(uint8)(value_30 >> value_32) + 127)) >>
                                                            32 << value_32;
                                            } while (value_32 < 0x10);
                                            *(uint32 *)(value_29 + 4 * value_28) = value_31;
                                            value_23 = AT(uint32, font, 8);
                                            value_25 = value_23;
                                            pointer_6 = pointer_10;
                                            value_20 = value_37;
                                            value_21 = value_34;
                                        }
                                    }
                                    ++value_24;
                                } while (value_24 < value_25);
                                value_16 = AT(uint32, font, 12);
                                pointer_4 = pointer_7;
                                value_17 = value_38;
                            }
                        }
                        ++value_21;
                    } while (value_21 < value_16);
                }
            }
            glyph_advance = measure_glyph_advance(value_40, buffer_1);
            amount_3 = amount_3 + (float)(glyph_advance * data_16d2d0[pointer_9[12] == 0]);
            yield_if_running_too_long();
            value_13 = value_39;
        } while ((int)value_39 < value_43);
    }
    return destroy_text_rasterizer(buffer_1);
}

// Fills a glyph rendering state from a font's settings.
int64 init_text_rasterizer(int64 arg_1, int64 arg_2, double amount_1) {
    int64 result;

    result = arg_1;
    *(uint32 *)arg_1 = 0;
    AT(uint64, arg_1, 8) = 0;
    AT(uint32, arg_1, 15) = 0;
    AT(uint8, arg_1, 19) = -1;
    AT(uint64, arg_1, 24) = long_16b980;
    AT(uint8, arg_1, 32) = 0;
    AT(uint32, arg_1, 36) = 0;
    AT(uint8, arg_1, 40) = 0;
    AT(uint32, arg_1, 41) = 2;
    AT(uint8, arg_1, 45) = 1;
    AT(uint64, arg_1, 56) = 0;
    AT(uint8, arg_1, 64) = 0;
    AT(uint64, arg_1, 68) = 0;
    AT(uint8, arg_1, 76) = 0;
    AT(uint64, arg_1, 80) = 0;
    AT(uint8, arg_1, 88) = 0;
    AT(uint8, arg_1, 100) = 0;
    AT(uint64, arg_1, 92) = 0;
    AT(uint8, arg_1, 112) = 0;
    AT(uint64, arg_1, 104) = 0;
    AT(uint64, arg_1, 116) = 0;
    AT(uint8, arg_1, 124) = 0;
    AT(uint16, arg_1, 128) = 0;
    AT(uint8, arg_1, 130) = 0;
    AT(uint64, arg_1, 132) = 0;
    AT(uint32, arg_1, 46) = 0;
    AT(uint32, arg_1, 49) = 0;
    AT(uint8, arg_1, 140) = 1;
    AT(uint64, arg_1, 144) = 0;
    AT(uint8, arg_1, 152) = 1;
    AT(uint64, arg_1, 156) = 0;
    AT(uint8, arg_1, 164) = 1;
    AT(uint64, arg_1, 168) = 0;
    AT(uint8, arg_1, 176) = 1;
    AT(uint64, arg_1, 180) = 0;
    AT(uint8, arg_1, 188) = 1;
    AT(uint64, arg_1, 192) = 0;
    AT(uint8, arg_1, 200) = 1;
    AT(uint64, arg_1, 204) = 0;
    AT(uint8, arg_1, 212) = 1;
    AT(uint64, arg_1, 216) = 0;
    AT(uint8, arg_1, 224) = 1;
    AT(uint8, arg_1, 236) = 0;
    AT(uint64, arg_1, 228) = 0;
    AT(uint8, arg_1, 248) = 0;
    AT(uint64, arg_1, 240) = 0;
    AT(uint8, arg_1, 260) = 0;
    AT(uint64, arg_1, 252) = 0;
    AT(uint8, arg_1, 272) = 0;
    AT(uint64, arg_1, 264) = 0;
    AT(uint128, arg_1, 276) = block_16b830;
    AT(uint128, arg_1, 292) = 0;
    AT(uint64, arg_1, 308) = 0x101010100000000LL;
    AT(uint64, arg_1, 316) = 0;
    AT(uint8, arg_1, 324) = 1;
    AT(uint64, arg_1, 328) = 0;
    AT(uint8, arg_1, 336) = 1;
    AT(uint64, arg_1, 340) = 0;
    AT(uint8, arg_1, 348) = 1;
    AT(uint64, arg_1, 352) = 0;
    AT(uint8, arg_1, 360) = 1;
    AT(uint128, arg_1, 364) = 0;
    AT(uint128, arg_1, 416) = 0;
    AT(uint128, arg_1, 400) = 0;
    AT(uint128, arg_1, 384) = 0;
    AT(uint32, arg_1, 432) = 1065353216;
    AT(uint8, arg_1, 444) = 0;
    AT(uint64, arg_1, 436) = 0;
    AT(uint8, arg_1, 480) = 0;
    AT(uint128, arg_1, 464) = 0;
    AT(uint128, arg_1, 448) = 0;
    AT(uint64, arg_1, 484) = block_16c170;
    AT(uint64, arg_1, 492) = 0;
    AT(uint8, arg_1, 500) = 0;
    AT(uint8, arg_1, 504) = 0;
    AT(uint64, arg_1, 508) = 0;
    AT(uint64, arg_1, 568) = 0;
    AT(uint128, arg_1, 552) = 0;
    AT(uint128, arg_1, 536) = 0;
    AT(uint128, arg_1, 520) = 0;
    AT(uint128, arg_1, 576) = block_16bba0;
    AT(uint32, arg_1, 592) = 0;
    AT(uint8, arg_1, 596) = 0;
    AT(uint32, arg_1, 600) = 0;
    AT(uint8, arg_1, 604) = 0;
    AT(uint8, arg_1, 616) = 0;
    AT(uint64, arg_1, 608) = 0;
    AT(uint128, arg_1, 633) = 0;
    AT(uint128, arg_1, 624) = 0;
    AT(uint64, arg_1, 687) = 0;
    AT(uint128, arg_1, 672) = 0;
    AT(uint128, arg_1, 656) = 0;
    AT(uint32, arg_1, 20) = AT(uint32, arg_2, 4);
    AT(uint16, arg_1, 34) = AT(uint16, arg_2, 8);
    AT(uint8, arg_1, 37) = AT(uint8, arg_2, 10);
    AT(uint8, arg_1, 38) = AT(uint8, arg_2, 11);
    return result;
}

// Frees the buffers and caches of a glyph rendering state. Careful: this C does not know where the original gets
// rax from; the ELF uses the exact code.
int64 destroy_text_rasterizer(int64 arg_1) {
    int64 value_1, value_2, value_3, value_4, value_5;
    int64 *pointer_1;

    value_1 = AT(uint64, arg_1, 656);
    if (value_1) {
        AT(uint64, arg_1, 664) = value_1;
        operator_delete();
    }
    if ((AT(uint8, arg_1, 624) & 1) != 0)
        operator_delete();
    value_2 = AT(uint64, arg_1, 544);
    if (value_2) {
        AT(uint64, arg_1, 552) = value_2;
        operator_delete();
    }
    value_3 = AT(uint64, arg_1, 520);
    if (value_3) {
        AT(uint64, arg_1, 528) = value_3;
        operator_delete();
    }
    value_4 = AT(uint64, arg_1, 448);
    if (value_4) {
        AT(uint64, arg_1, 456) = value_4;
        operator_delete();
    }
    value_5 = AT(uint64, arg_1, 408);
    if (value_5) {
        AT(uint64, arg_1, 416) = value_5;
        operator_delete();
    }
    pointer_1 = (int64 *)(arg_1 + 384);
    free_glyph_entry_list(&pointer_1);
    return release_shared_font_data((int64 *)(arg_1 + 8));
}

// Drops a reference to shared font data and frees it at zero.
int64 release_shared_font_data(int64 *pointer_1) {
    int64 value_1, result;

    value_1 = *pointer_1;
    if (*pointer_1) {
        if ((*(uint32 *)value_1)-- == 1) {
            destroy_glyph_cache((int64 *)(value_1 + 8));
            return operator_delete();
        }
    }
    return result;
}

// Destroys all entries of a glyph list and frees it.
int64 free_glyph_entry_list(int64 **pointer_1) {
    int64 value_1, result;
    int64 *pointer_2;
    int64 *i;

    pointer_2 = *pointer_1;
    value_1 = **pointer_1;
    if (value_1) {
        for (i = (int64 *)pointer_2[1]; i != (int64 *)value_1; destroy_glyph_entry((int64)(pointer_2 + 2), i))
            i -= 14;
        pointer_2[1] = value_1;
        return operator_delete();
    }
    return result;
}

// Frees the buffers of one glyph entry.
int64 destroy_glyph_entry(int64 arg_1, int64 *pointer_1) {
    int64 result;

    if ((pointer_1[4] & 1) != 0)
        result = operator_delete();
    if (*pointer_1) {
        pointer_1[1] = *pointer_1;
        return operator_delete();
    }
    return result;
}

// Frees a glyph cache's nodes and bucket array.
int64 destroy_glyph_cache(int64 *pointer_1) {
    int64 result, value_1;

    result = free_glyph_cache_nodes(pointer_1, (int64 *)pointer_1[2]);
    value_1 = *pointer_1;
    *pointer_1 = 0;
    if (value_1)
        return operator_delete();
    return result;
}

// Walks the linked cache nodes and frees each.
int64 free_glyph_cache_nodes(int64 arg_1, int64 *pointer_1) {
    int64 result;
    int64 *pointer_2;
    int64 *pointer_3;

    if (pointer_1) {
        pointer_2 = pointer_1;
        do {
            pointer_3 = (int64 *)*pointer_2;
            if ((pointer_2[3] & 1) != 0)
                operator_delete();
            result = operator_delete();
            pointer_2 = pointer_3;
        } while (pointer_3);
    }
    return result;
}

// Loads the built-in fonts once.
int64 ensure_font_weights_loaded(void) {
    int64 result;

    if (!fonts_byte_3d82cb)
        return load_built_in_font_weights();
    return result;
}

// Registers the built-in fonts for weights 400, 600 and 700.
int64 load_built_in_font_weights(void) {
    fonts_byte_3d82cb = 1;
    stbtt_InitFont(400, fonts_long_1bd4c8);
    stbtt_InitFont(600, fonts_long_1bd4b8);
    return stbtt_InitFont(700, fonts_long_1bd4c0);
}

// Copy constructor of the glyph rendering state.
int64 copy_text_rasterizer(int64 arg_1, int64 arg_2) {
    int64 value_1, result;
    int128 wide_1, wide_2, wide_3, wide_4;
    uint32 *pointer_1;
    uint64 *pointer_2;

    *(uint32 *)arg_1 = *(uint32 *)arg_2;
    pointer_1 = *(uint32 **)(arg_2 + 8);
    AT(uint64, arg_1, 8) = pointer_1;
    if (pointer_1)
        ++*pointer_1;
    memcpy_import();
    AT(uint128, arg_1, 384) = 0;
    AT(uint64, arg_1, 400) = 0;
    construct_glyph_entry_vector(arg_1 + 384, AT(uint64, arg_2, 384), AT(uint64, arg_2, 392),
                                 0x6DB6DB6DB6DB6DB7LL * ((int64)(AT(uint64, arg_2, 392) - AT(uint64, arg_2, 384)) >> 4));
    copy_vector_24_byte_items(arg_1 + 408, (int64 *)(arg_2 + 408));
    value_1 = AT(uint64, arg_2, 432);
    AT(uint64, arg_1, 437) = AT(uint64, arg_2, 437);
    AT(uint64, arg_1, 432) = value_1;
    copy_vector_28_byte_items(arg_1 + 448, (int64 *)(arg_2 + 448));
    wide_1 = AT(uint128, arg_2, 472);
    wide_2 = AT(uint128, arg_2, 488);
    AT(uint128, arg_1, 500) = AT(uint128, arg_2, 500);
    AT(uint128, arg_1, 488) = wide_2;
    AT(uint128, arg_1, 472) = wide_1;
    copy_vector_20_byte_items(arg_1 + 520, (int64 *)(arg_2 + 520));
    copy_vector_20_byte_items(arg_1 + 544, (int64 *)(arg_2 + 544));
    AT(uint8, arg_1, 616) = AT(uint8, arg_2, 616);
    wide_3 = AT(uint128, arg_2, 568);
    wide_4 = AT(uint128, arg_2, 584);
    AT(uint128, arg_1, 600) = AT(uint128, arg_2, 600);
    AT(uint128, arg_1, 584) = wide_4;
    AT(uint128, arg_1, 568) = wide_3;
    pointer_2 = (uint64 *)(arg_1 + 624);
    if ((AT(uint8, arg_2, 624) & 1) != 0) {
        basic_string_init(pointer_2, AT(uint64, arg_2, 640), AT(uint64, arg_2, 632));
    } else {
        AT(uint64, arg_1, 640) = AT(uint64, arg_2, 640);
        *(uint128 *)pointer_2 = AT(uint128, arg_2, 624);
    }
    AT(uint8, arg_1, 648) = AT(uint8, arg_2, 648);
    copy_vector_12_byte_items(arg_1 + 656, (int64 *)(arg_2 + 656));
    result = AT(uint64, arg_2, 680);
    AT(uint64, arg_1, 687) = AT(uint64, arg_2, 687);
    AT(uint64, arg_1, 680) = result;
    return result;
}

extern _UNKNOWN inside_c9f86;

// Builds a vector of 112-byte glyph entries when the count is not zero. Careful: it goes on inside of another
// function, and this C does not show what it hands over; the ELF uses the exact code.
int64 construct_glyph_entry_vector(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    if (!arg_4)
        continue_at(inside_c9f86);
    return copy_glyph_entry_range(arg_1, arg_2, arg_3, arg_4);
}

// Reserves room and copy-constructs a range of glyph entries.
int64 copy_glyph_entry_range(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 value_1, result, i;

    value_1 = arg_2;
    result = reserve_glyph_entry_vector((int64 *)arg_1, arg_4);
    for (i = AT(uint64, arg_1, 8); value_1 != arg_3; i += 112) {
        result = copy_glyph_entry(arg_1 + 16, i, value_1);
        value_1 += 112;
    }
    AT(uint64, arg_1, 8) = i;
    return result;
}

// Copy constructs one glyph entry with its point list and name.
int64 copy_glyph_entry(int64 arg_1, int64 arg_2, int64 arg_3) {
    int64 result;
    int128 wide_1, wide_2;
    uint64 *pointer_1;

    copy_vector_16_byte_items(arg_2, (int64 *)arg_3);
    AT(uint32, arg_2, 24) = AT(uint32, arg_3, 24);
    AT(uint8, arg_2, 28) = AT(uint8, arg_3, 28);
    pointer_1 = (uint64 *)(arg_2 + 32);
    if ((AT(uint8, arg_3, 32) & 1) != 0) {
        basic_string_init(pointer_1, AT(uint64, arg_3, 48), AT(uint64, arg_3, 40));
    } else {
        AT(uint64, arg_2, 48) = AT(uint64, arg_3, 48);
        *(uint128 *)pointer_1 = AT(uint128, arg_3, 32);
    }
    result = AT(uint16, arg_3, 104);
    AT(uint16, arg_2, 104) = result;
    wide_1 = AT(uint128, arg_3, 56);
    wide_2 = AT(uint128, arg_3, 72);
    AT(uint128, arg_2, 88) = AT(uint128, arg_3, 88);
    AT(uint128, arg_2, 72) = wide_2;
    AT(uint128, arg_2, 56) = wide_1;
    return result;
}

// Parses a signed decimal number with exponent from path text.
bool parse_svg_number(uint8 **pointer_1, float *pointer_2) {
    int value_1, value_4, value_9, value_10, value_11;
    bool value_2, value_3;
    int128 wide_1, wide_2;
    int64 value_5;
    uint8 value_6, value_7, value_8;
    double amount_1, amount_2;
    uint32 value_12;
    float amount_3;
    uint8 *pointer_3;
    uint8 *pointer_4;
    uint8 *pointer_5;

    pointer_3 = *pointer_1;
    value_1 = **pointer_1;
    if (value_1 == 45 || value_1 == 43) {
        value_2 = (uint8)value_1 == 45;
        LOW8(value_1) = *++pointer_3;
        value_3 = value_2;
    } else {
        value_3 = 0;
    }
    wide_1 = 0u;
    if ((uint8)(value_1 - 48) > 9u) {
        pointer_4 = pointer_3;
    } else {
        pointer_4 = pointer_3;
        do {
            value_4 = (char)(value_1 - 48);
            LOW8(value_1) = *++pointer_4;
            *(double *)&wide_1 = *(double *)&wide_1 * *(double *)&long_16d188 + (double)value_4;
        } while ((uint8)(value_1 - 48) < 0xAu);
    }
    value_5 = pointer_4 - pointer_3;
    if ((uint8)value_1 == 46) {
        value_6 = pointer_4[1];
        if ((uint8)(value_6 - 48) <= 9u) {
            amount_1 = *(double *)&fonts_long_16d1a0;
            ++pointer_4;
            do {
                ++value_5;
                amount_2 = (double)(char)(value_6 - 48);
                value_6 = *++pointer_4;
                *(double *)&wide_1 = amount_1 * amount_2 + *(double *)&wide_1;
                amount_1 = amount_1 / *(double *)&long_16d188;
            } while ((uint8)(value_6 - 48) < 0xAu);
        }
    }
    if (value_5) {
        if ((*pointer_4 | 0x20) == 0x65) {
            value_7 = pointer_4[1];
            if ((uint8)(value_7 - 48) < 0xAu || value_7 == 45 && (uint8)(pointer_4[2] - 48) <= 9u) {
                pointer_5 = &pointer_4[(value_7 == 45) + 1];
                value_8 = *pointer_5;
                if ((uint8)(*pointer_5 - 48) > 9u)
                    goto LABEL_28;
                value_9 = 0;
                do {
                    value_10 = value_9;
                    value_11 = (uint8)(value_8 - 48);
                    value_8 = *++pointer_5;
                    value_9 = value_11 + 10 * value_9;
                } while ((uint8)(value_8 - 48) < 0xAu);
                if (value_9 <= 0) {
                LABEL_28:
                    pointer_4 = pointer_5;
                    if (!value_3)
                        goto LABEL_33;
                    goto LABEL_32;
                }
                value_12 = value_11 + 10 * value_10 + 1;
                do {
                    *((uint64 *)&wide_2 + 1) = *((uint64 *)&wide_1 + 1);
                    *(double *)&wide_2 = *(double *)&wide_1 * *(double *)&long_16d188;
                    if (value_7 == 45) {
                        *((uint64 *)&wide_2 + 1) = *((uint64 *)&wide_1 + 1);
                        *(double *)&wide_2 = *(double *)&wide_1 / *(double *)&long_16d188;
                    }
                    --value_12;
                    wide_1 = wide_2;
                } while (value_12 > 1);
                pointer_4 = pointer_5;
                *(uint64 *)&wide_1 = wide_2;
            }
        }
        if (!value_3) {
        LABEL_33:
            amount_3 = *(double *)&wide_1;
            *pointer_2 = amount_3;
            *pointer_1 = pointer_4;
            return value_5 != 0;
        }
    LABEL_32:
        *(uint64 *)&wide_1 = wide_1 ^ block_16c180;
        goto LABEL_33;
    }
    return value_5 != 0;
}

// Returns the advance width of a character in a font style.
float measure_glyph_advance(int arg_1, int64 arg_2) {
    int value_1, value_3, value_4, value_5;
    uint32 value_2, value_6;
    int64 operator_new_2;
    float amount_1;
    uint32 *pointer_1;
    uint32 *pointer_2;
    uint32 *pointer_3;

    value_1 = 45;
    if (arg_1 != 8209)
        value_1 = arg_1;
    if (arg_1 == 8239)
        value_1 = 32;
    if (arg_1 == 160)
        value_1 = 32;
    if (arg_1 == 8201)
        value_1 = 32;
    if (value_1 > 65038) {
        if (value_1 != 65039 && value_1 != 65279)
            goto LABEL_15;
        return 0.0;
    }
    if (value_1 == 8203 || value_1 == 8205)
        return 0.0;
LABEL_15:
    if ((uint32)value_1 < 0x20)
        return 0.0;
    value_2 = AT(uint16, arg_2, 34);
    value_3 = 600;
    value_4 = 400;
    if (value_2 >= 0x259)
        value_3 = 700;
    if (value_2 >= 0x1F5)
        value_4 = value_3;
    if (*((uint8 *)&pointer_1bd4d0 + 4293963232LL) == 1) {
        operator_new_2 = (int64) * (&pointer_1bd4d0 + 536745403);
        pointer_1 = *(uint32 **)operator_new_2;
    } else {
        operator_new_2 = operator_new(24);
        AT(uint64, operator_new_2, 16) = 0;
        *((uint8 *)&pointer_1bd4d0 + 4293963232LL) = 1;
        *(&pointer_1bd4d0 + 536745403) = (uint8 *)operator_new_2;
        pointer_1 = 0;
        *(uint128 *)operator_new_2 = 0u;
    }
    pointer_2 = *(uint32 **)(operator_new_2 + 8);
    if (pointer_1 == pointer_2)
        return 0.0;
    pointer_3 = 0;
    do {
        if (!pointer_3)
            goto LABEL_24;
        value_5 = value_4 - *pointer_1;
        if (value_5 < 0)
            value_5 = *pointer_1 - value_4;
        value_6 = value_4 - *pointer_3;
        if ((int)(*pointer_3 - value_4) > 0)
            value_6 = *pointer_3 - value_4;
        if (value_5 < value_6)
        LABEL_24:
            pointer_3 = pointer_1;
        pointer_1 += 46;
    } while (pointer_1 != pointer_2);
    if (!pointer_3)
        return 0.0;
    if (AT(uint8, arg_2, 38))
        amount_1 = *(float *)&fonts_int_16c9a0;
    else
        amount_1 = *((float *)get_cached_glyph_metrics(pointer_3, (uint32)value_1) + 1);
    return (float)(amount_1 * AT(float, arg_2, 20)) + AT(float, arg_2, 24);
}

// Looks up or creates the cache entry of a glyph in a hash map.
#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/modhost/fonts.s.
uint64 *get_cached_glyph_metrics(uint32 *pointer_1, uint64 arg_1) {
    Vec128 vector_1, vector_2, vector_3, vector_4;
    int64 operator_new_2, value_7, value_11, value_24, value_25, value_26, value_30, value_34, operator_new_4, value_39, value_40, value_43,
        value_47, value_48;
    int64 value_49, value_51;
    uint64 value_1, value_2, value_3, value_4, value_5, value_6, value_32, value_33, value_35, value_36, value_38, value_41, value_42,
        prime_number;
    uint64 value_44, value_45, value_46, prime_number_2, value_50;
    int value_8, value_9, value_10, value_16, value_19, value_21, value_22, value_29, value_52;
    uint32 value_12, value_13, value_14, value_15, value_18, value_23;
    uint16 value_20, value_27, value_28;
    bool value_31, value_37;
    float amount_1, amount_2, amount_3, amount_4, amount_5, amount_6;
    uint64 *pointer_2;
    uint64 *pointer_3;
    uint64 *value_17;
    uint8 *pointer_4;
    uint8 *pointer_5;
    uint64 *pointer_6;
    uint64 *pointer_7;
    uint64 *operator_new_3;
    uint64 *pointer_8;
    uint64 *pointer_9;
    uint64 *pointer_10;

    // Never set in the original either: leftovers of the registers.
    memset_zero(vector_1);
    memset_zero(vector_2);
    _R12 = 4293963240LL;
    if (*((uint8 *)&pointer_1bd4d0 + 4293963248LL) == 1) {
        operator_new_2 = (int64) * (&pointer_1bd4d0 + 536745405);
    } else {
        operator_new_2 = operator_new(40);
        *(&pointer_1bd4d0 + 536745405) = (uint8 *)operator_new_2;
        *((uint8 *)&pointer_1bd4d0 + 4293963248LL) = 1;
        *(uint128 *)operator_new_2 = 0u;
        AT(uint128, operator_new_2, 16) = 0u;
        AT(uint32, operator_new_2, 32) = 1065353216;
    }
    value_1 = AT(uint64, operator_new_2, 8);
    value_2 = (uint64)*pointer_1 << 32;
    value_3 = value_2 | (uint32)arg_1;
    if (value_1) {
        value_4 = __popcnt(value_1);
        if (value_4 > 1) {
            value_5 = value_2 | (uint32)arg_1;
            if (value_3 >= value_1)
                value_5 = value_3 % value_1;
        } else {
            value_5 = value_3 & (value_1 - 1);
        }
        pointer_2 = *(uint64 **)(*(uint64 *)operator_new_2 + 8 * value_5);
        if (pointer_2) {
            pointer_3 = (uint64 *)*pointer_2;
            if (*pointer_2) {
                do {
                    value_6 = pointer_3[1];
                    if (value_6 == value_3) {
                        if (pointer_3[2] == value_3)
                            return pointer_3 + 3;
                    } else {
                        if ((uint32)value_4 > 1) {
                            if (value_6 >= value_1)
                                value_6 %= value_1;
                        } else {
                            value_6 &= value_1 - 1;
                        }
                        if (value_6 != value_5)
                            break;
                    }
                    pointer_3 = (uint64 *)*pointer_3;
                } while (pointer_3);
            }
        }
    }
    _RDX = pointer_1[18];
    _RAX = *((uint64 *)pointer_1 + 2);
    _R8W = __builtin_bswap16(*(uint16 *)((char *)&rdx + _RAX * 1 + 0));
    _RCX = _RAX + _RDX;
    switch (_R8) {
    case 0:
        __asm { movbe   dx, [rcx+2]; jumptable 000000000012326D case 0 }
        if (_DX - 6 <= (int)arg_1) goto LABEL_57;
        LOW32(value_7) = *(uint8 *)(_RCX + (int)arg_1 + 6);
        if (!*(uint8 *)(_RCX + (int)arg_1 + 6))
            goto LABEL_57;
        goto LABEL_70;
    case 2:
        goto LABEL_176;
    case 4:
        if ((int)arg_1 > 0xFFFF)
            goto LABEL_57;
        __asm { movbe   r8w, [rcx+6] }
        __asm {movbe r11w, [rax + rdx + 0Ah]} value_51 = _RAX + (uint32)(_RDX + 14);
        value_13 = _R8;
        _R10 = (*(uint8 *)(_RAX + _RDX + 12) << 8) | (uint64)(*(uint8 *)(_RAX + _RDX + 13) & 0xFE);
        _R8W = __builtin_bswap16(*(uint16 *)((char *)&r10 + _R9 * 1 + 0));
        if (_R8 > (int)arg_1)
            LOW32(_R10) = 0;
        _R12 = (uint32)(_RDX + _R10 + 12);
        if (_R11) {
            __asm { movbe   r8w, [rcx+8] }
            do {
                _R8D = (uint16)_R8D >> 1;
                _R9 = _RAX + (uint32)_R12;
                _R10 = _R8D & 0xFFFFFFFE;
                _R9W = __builtin_bswap16(*(uint16 *)((char *)&r9 + _R10 * 1 + 0));
                if ((uint16)_R9 >= (int)arg_1)
                    LOW32(_R10) = 0;
                value_14 = _R12 + _R10;
                --_R11;
                _R12 = value_14;
            }
            while (_R11)
                ;
        } else {
            value_14 = _RDX + _R10 + 12;
        }
        value_20 = 0;
        _R8 = _RCX + (value_13 & 0xFFFFFFFE) + 14;
        _R10 = (value_14 - (uint32)_RDX + 131060) & 0x1FFFE;
        __asm { movbe   r8w, [r10+r8+2] }
        value_21 = (uint16)_R8;
        value_22 = arg_1 - (uint16)_R8;
        if ((int)arg_1 >= value_21) {
            _R9 = _RAX + (uint32)(_RDX + 14);
            _R9W = __builtin_bswap16(*(uint16 *)((char *)&r10 + _R9 * 1 + 0));
            if ((uint16)_R9 >= (int)arg_1) {
                value_23 = value_13 >> 1;
                value_24 = _RCX + 14;
                value_25 = 6LL * value_23;
                _R11 = value_24 + value_25;
                __asm { movbe   r12w, [r10+r11+2] }
                _RCX = value_24 + 4LL * value_23;
                __asm { movbe   r11w, [r10+rcx+2] }
                if ((uint16)_R12) {
                    value_26 = _RDX + _RAX + (uint16)_R12;
                    value_27 = 0;
                    _RCX = 2 * value_22 + value_25 + value_26;
                    __asm { movbe   cx, [r10+rcx+10h] }
                    value_28 = _RCX + _R11;
                    if ((uint16)_RCX)
                        value_27 = value_28;
                    value_20 = value_27;
                }
                else {
                    value_20 = arg_1 + _R11;
                }
            }
        }
        LOW32(value_7) = value_20;
        if (!value_20)
            goto LABEL_57;
        goto LABEL_70;
    case 6:
        __asm { movbe   dx, [rcx+6]; jumptable 000000000012326D case 6 }
        value_15 = _DX;
        value_16 = arg_1 - _DX;
        if ((uint32)arg_1 < value_15)
            goto LABEL_57;
        __asm { movbe   r9w, [rcx+8] }
        if (value_15 + _R9 <= (uint32)arg_1) goto LABEL_57;
        _RDX = (uint32)(2 * value_16);
        __asm { movbe   cx, [rcx+rdx+0Ah] }
        LOW32(value_7) = _CX;
        if (!_CX)
            goto LABEL_57;
        goto LABEL_70;
    default:
        if ((_R8 & 0xFFFE) != 0xC)
        LABEL_176:
            call_abort();
        value_8 = swap_bytes32(AT(uint32, _RCX, 12));
        if (value_8 <= 0)
            goto LABEL_57;
        value_9 = 0;
        break;
    }
    while (1) {
        while (1) {
            value_10 = value_9 + ((value_8 - value_9) >> 1);
            value_11 = 12LL * value_10;
            value_12 = swap_bytes32(*(uint32 *)(_RCX + value_11 + 16));
            _R12 = (uint32)arg_1 - value_12;
            if ((uint32)arg_1 >= value_12)
                break;
            value_8 = value_9 + ((value_8 - value_9) >> 1);
            if (value_9 >= value_10)
                goto LABEL_57;
        }
        if (swap_bytes32(*(uint32 *)(_RCX + value_11 + 20)) >= (uint32)arg_1)
            break;
        value_9 = value_10 + 1;
        if (value_10 + 1 >= value_8)
            goto LABEL_57;
    }
    value_18 = swap_bytes32(*(uint32 *)(_RCX + value_11 + 24));
    value_19 = 0;
    if (_R8 == 12)
        value_19 = arg_1 - value_12;
    LOW32(value_7) = value_18 + value_19;
    if ((uint32)value_7) {
    LABEL_70:
        _RCX = (int)pointer_1[11];
        __asm { movbe   cx, [rax+rcx+22h] }
        value_30 = _RAX + (int)pointer_1[12];
        value_31 = (uint16)_RCX <= (int)value_7;
        pointer_4 = (uint8 *)(value_30 + 4LL * (uint16)_RCX - 4);
        pointer_5 = (uint8 *)(value_30 + 4LL * (uint16)_RCX - 3);
        if (!value_31) {
            pointer_4 = (uint8 *)(value_30 + 4 * (int)value_7);
            pointer_5 = pointer_4 + 1;
        }
        amount_1 = (float)(int16)((*pointer_4 << 8) | *pointer_5) * *((float *)pointer_1 + 44);
        goto LABEL_82;
    }
LABEL_57:
    value_29 = 10003;
    if ((uint32)arg_1 != 10004)
        value_29 = arg_1;
    value_7 = 0;
    if (value_29 <= 9632) {
        switch (value_29) {
        case 8592:
            value_7 = 144;
            break;
        case 8593:
            value_7 = 176;
            break;
        case 8594:
            value_7 = 160;
            break;
        case 8595:
            value_7 = 192;
            break;
        default:
            if (value_29 == 8722) {
                value_7 = 128;
            } else {
                if (value_29 != 9003)
                    goto LABEL_70;
                value_7 = 32;
            }
            break;
        }
    } else {
        switch (value_29) {
        case 9633:
            value_7 = 96;
            break;
        case 9634:
        case 9635:
        case 9636:
        case 9637:
        case 9638:
        case 9639:
        case 9640:
        case 9641:
        case 9642:
        case 9643:
        case 9644:
        case 9645:
        case 9646:
        case 9647:
        case 9648:
        case 9649:
        case 9650:
        case 9652:
        case 9653:
        case 9655:
        case 9656:
        case 9657:
        case 9658:
        case 9659:
        case 9660:
        case 9661:
        case 9662:
        case 9663:
        case 9665:
        case 9666:
        case 9667:
        case 9668:
        case 9669:
        case 9670:
        case 9671:
        case 9672:
        case 9673:
        case 9674:
            goto LABEL_70;
        case 9651:
            value_7 = 112;
            break;
        case 9654:
            break;
        case 9664:
            value_7 = 16;
            break;
        case 9675:
            value_7 = 80;
            break;
        default:
            if (value_29 == 10003) {
                value_7 = 48;
            } else {
                if (value_29 != 10005)
                    goto LABEL_70;
                value_7 = 64;
            }
            break;
        }
    }
    amount_1 = *(float *)((char *)&pointer_1bd4d0 + value_7 + 4293962996LL);
    LOW32(value_7) = 0;
LABEL_82:
    amount_6 = amount_1;
    value_52 = value_7;
    if (value_1) {
        value_32 = __popcnt(value_1);
        if (value_32 > 1) {
            _R12 = value_3;
            if (value_3 >= value_1)
                _R12 = value_3 % value_1;
        } else {
            _R12 = value_3 & (value_1 - 1);
        }
        pointer_6 = *(uint64 **)(*(uint64 *)operator_new_2 + 8 * _R12);
        if (pointer_6) {
            pointer_7 = (uint64 *)*pointer_6;
            if (*pointer_6) {
                do {
                    value_33 = pointer_7[1];
                    if (value_33 == value_3) {
                        if (pointer_7[2] == value_3)
                            goto LABEL_170;
                    } else {
                        if ((uint32)value_32 > 1) {
                            if (value_33 >= value_1)
                                value_33 %= value_1;
                        } else {
                            value_33 &= value_1 - 1;
                        }
                        if (value_33 != _R12)
                            break;
                    }
                    pointer_7 = (uint64 *)*pointer_7;
                } while (pointer_7);
            }
        }
    }
    operator_new_3 = (uint64 *)operator_new(32);
    *operator_new_3 = 0;
    operator_new_3[1] = value_3;
    operator_new_3[2] = value_3;
    operator_new_3[3] = 0;
    pointer_7 = operator_new_3;
    value_34 = AT(uint64, operator_new_2, 24) + 1LL;
    if (value_34 < 0) {
        vector_3 = vector_1;
        vector_3.m128_f32[0] = (float)(((uint64)value_34 >> 1) | value_34 & 1) + (float)(((uint64)value_34 >> 1) | value_34 & 1);
    } else {
        vector_3 = vector_1;
        vector_3.m128_f32[0] = (float)value_34;
    }
    if ((value_1 & 0x8000000000000000LL) != 0LL) {
        amount_2 = (float)((value_1 >> 1) | value_1 & 1) + (float)((value_1 >> 1) | value_1 & 1);
        amount_3 = AT(float, operator_new_2, 32);
    } else {
        amount_2 = (float)(int64)value_1;
        amount_3 = AT(float, operator_new_2, 32);
        if (!value_1)
            goto LABEL_107;
    }
    if (vector_3.m128_f32[0] <= (float)(amount_3 * amount_2))
        goto LABEL_160;
LABEL_107:
    vector_3.m128_f32[0] = vector_3.m128_f32[0] / amount_3;
    amount_4 = v_roundss(vector_3, vector_3, 10).m128_f32[0];
    value_35 = 2;
    value_36 = (int64)amount_4 | ((int64)amount_4 >> 63) & (int64)(float)(amount_4 - *(float *)&int_16c770);
    if (((value_1 < 3) | (uint8)((value_1 & (value_1 - 1)) != 0)) + 2 * value_1 > value_36)
        value_36 = ((value_1 < 3) | (uint8)((value_1 & (value_1 - 1)) != 0)) + 2 * value_1;
    if (value_36 != 1) {
        if ((value_36 & (value_36 - 1)) != 0) {
            prime_number = next_prime_number(value_36);
            value_1 = AT(uint64, operator_new_2, 8);
            value_35 = prime_number;
            value_37 = prime_number < value_1;
            if (prime_number > value_1)
                goto LABEL_113;
            goto LABEL_123;
        }
        value_35 = value_36;
    }
    value_37 = value_35 < value_1;
    if (value_35 > value_1) {
    LABEL_113:
        value_38 = value_35;
        goto LABEL_114;
    }
LABEL_123:
    if (value_37) {
        value_43 = AT(uint64, operator_new_2, 24);
        if (value_43 < 0) {
            amount_5 = (float)((AT(uint64, operator_new_2, 24) >> 1) | AT(uint64, operator_new_2, 24) & 1uLL);
            vector_4 = vector_2;
            vector_4.m128_f32[0] = amount_5 + amount_5;
        } else {
            vector_4 = vector_2;
            vector_4.m128_f32[0] = (float)value_43;
        }
        vector_4.m128_f32[0] = vector_4.m128_f32[0] / AT(float, operator_new_2, 32);
        vector_4.m128_f32[0] = v_roundss(vector_4, vector_4, 10).m128_f32[0];
        value_45 = (int64)vector_4.m128_f32[0] |
                   ((int64)vector_4.m128_f32[0] >> 63) & (int64)(float)(vector_4.m128_f32[0] - *(float *)&int_16c770);
        if (value_1 < 3 || (uint32)__popcnt(value_1) > 1) {
            value_46 = value_35;
            prime_number_2 = next_prime_number(value_45);
            value_35 = value_46;
            value_38 = prime_number_2;
        } else {
            value_38 = 1LL << -(char)__lzcnt(value_45 - 1);
            if (value_45 < 2)
                value_38 = (int64)vector_4.m128_f32[0] |
                           ((int64)vector_4.m128_f32[0] >> 63) & (int64)(float)(vector_4.m128_f32[0] - *(float *)&int_16c770);
        }
        if (value_35 > value_38)
            value_38 = value_35;
        if (value_38 >= value_1) {
            value_1 = AT(uint64, operator_new_2, 8);
            if ((value_1 & (value_1 - 1)) == 0)
                goto LABEL_159;
            goto LABEL_141;
        }
        if (value_38) {
        LABEL_114:
            if (value_38 >> 61) {
                throw_bad_array_new_length();
                BUG();
            }
            operator_new_4 = operator_new(8 * value_38);
            value_39 = *(uint64 *)operator_new_2;
            *(uint64 *)operator_new_2 = operator_new_4;
            if (value_39)
                operator_delete();
            value_40 = 0;
            AT(uint64, operator_new_2, 8) = value_38;
            do
                *(uint64 *)(*(uint64 *)operator_new_2 + 8 * value_40++) = 0;
            while (value_38 != value_40);
            pointer_8 = *(uint64 **)(operator_new_2 + 16);
            if (pointer_8) {
                value_41 = pointer_8[1];
                value_42 = __popcnt(value_38);
                if (value_42 > 1) {
                    if (value_41 >= value_38)
                        value_41 %= value_38;
                } else {
                    value_41 &= value_38 - 1;
                }
                *(uint64 *)(*(uint64 *)operator_new_2 + 8 * value_41) = operator_new_2 + 16;
                pointer_9 = (uint64 *)*pointer_8;
                if (*pointer_8) {
                    do {
                        value_44 = pointer_9[1];
                        if ((uint32)value_42 > 1) {
                            if (value_44 >= value_38)
                                value_44 %= value_38;
                        } else {
                            value_44 &= value_38 - 1;
                        }
                        if (value_44 != value_41) {
                            if (!*(uint64 *)(*(uint64 *)operator_new_2 + 8 * value_44)) {
                                *(uint64 *)(*(uint64 *)operator_new_2 + 8 * value_44) = pointer_8;
                                goto LABEL_132;
                            }
                            *pointer_8 = *pointer_9;
                            *pointer_9 = **(uint64 **)(*(uint64 *)operator_new_2 + 8 * value_44);
                            **(uint64 **)(*(uint64 *)operator_new_2 + 8 * value_44) = pointer_9;
                            pointer_9 = pointer_8;
                        }
                        value_44 = value_41;
                    LABEL_132:
                        pointer_8 = pointer_9;
                        pointer_9 = (uint64 *)*pointer_9;
                        value_41 = value_44;
                    } while (pointer_9);
                }
            }
            value_1 = value_38;
            if ((value_38 & (value_38 - 1)) != 0)
                goto LABEL_141;
        LABEL_159:
            _R12 = value_3 & (value_1 - 1);
            goto LABEL_160;
        }
        value_47 = *(uint64 *)operator_new_2;
        *(uint64 *)operator_new_2 = 0;
        if (value_47)
            operator_delete();
        value_1 = 0;
        AT(uint64, operator_new_2, 8) = 0;
    }
    if ((value_1 & (value_1 - 1)) == 0)
        goto LABEL_159;
LABEL_141:
    if (value_3 >= value_1)
        _R12 = value_3 % value_1;
    else
        _R12 = value_3;
LABEL_160:
    value_48 = *(uint64 *)operator_new_2;
    pointer_10 = *(uint64 **)(*(uint64 *)operator_new_2 + 8 * _R12);
    if (pointer_10) {
        *pointer_7 = *pointer_10;
    } else {
        value_49 = AT(uint64, operator_new_2, 16);
        *pointer_7 = value_49;
        AT(uint64, operator_new_2, 16) = pointer_7;
        *(uint64 *)(value_48 + 8 * _R12) = operator_new_2 + 16;
        if (!value_49)
            goto LABEL_169;
        value_50 = AT(uint64, value_49, 8);
        if ((value_1 & (value_1 - 1)) != 0) {
            if (value_50 >= value_1)
                value_50 %= value_1;
        } else {
            value_50 &= value_1 - 1;
        }
        pointer_10 = (uint64 *)(*(uint64 *)operator_new_2 + 8 * value_50);
    }
    *pointer_10 = pointer_7;
LABEL_169:
    ++AT(uint64, operator_new_2, 24);
LABEL_170:
    value_17 = pointer_7 + 3;
    *((uint32 *)pointer_7 + 6) = value_52;
    *((float *)pointer_7 + 7) = amount_6;
    return value_17;
}
#endif

// Scales a glyph to a target size and draws it with a transform.
#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/modhost/fonts.s.
int64 draw_scaled_fallback_glyph(uint32 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5;
    float amount_1, amount_2, amount_3;
    int64 value_1;
    int value_2, value_3;
    uint8 buffer_1[696];
    uint8 buffer_2[24];

    copy_text_rasterizer(buffer_1, arg_2);
    buffer_1[36] = 0;
    vector_1.m128_f32[0] = measure_glyph_advance(arg_1, buffer_1);
    if (vector_1.m128_f32[0] > 0.0) {
        vector_2 = vector_1;
        vector_2.m128_f32[0] = vector_1.m128_f32[0] / *(float *)&int_16c910;
        vector_3 = (Vec128)AT(uint32, arg_2, 20);
        vector_3.m128_f32[0] = vector_3.m128_f32[0] * *(float *)&int_16c6e4;
        vector_4 = vector_2;
        vector_4.m128_i32[0] = minf(vector_1.m128_f32[0] / *(float *)&int_16c910, vector_3.m128_f32[0]);
        vector_5 = v_blendvps(vector_4, vector_2, v_cmpunordss(vector_3, vector_3));
        amount_1 = (float)(vector_1.m128_f32[0] - vector_5.m128_f32[0]) / vector_1.m128_f32[0];
        amount_3 = amount_1;
        value_1 = 0;
        value_2 = 1066443735;
        amount_2 = (float)(vector_5.m128_f32[0] * 0.0) / *(float *)&int_16c680;
        value_3 = 0;
        multiply_affine_transforms(buffer_2, arg_3, &amount_1);
        draw_glyph(arg_1, buffer_1, buffer_2, arg_4);
        amount_1 = amount_3;
        value_1 = 0;
        value_2 = 1066443735;
        amount_2 = vector_5.m128_f32[0] / *(float *)&int_16c680;
        value_3 = 0;
        multiply_affine_transforms(buffer_2, arg_3, &amount_1);
        draw_glyph(arg_1, buffer_1, buffer_2, arg_4);
        amount_1 = amount_3;
        value_1 = 0;
        value_2 = 1066443735;
        amount_2 = (float)(vector_5.m128_f32[0] + vector_5.m128_f32[0]) / *(float *)&int_16c680;
        value_3 = 0;
        multiply_affine_transforms(buffer_2, arg_3, &amount_1);
        draw_glyph(arg_1, buffer_1, buffer_2, arg_4);
        amount_1 = amount_3;
        value_1 = 0;
        value_2 = 1066443735;
        amount_2 = (float)(*(float *)&int_16c910 * vector_5.m128_f32[0]) / *(float *)&int_16c680;
        value_3 = 0;
        multiply_affine_transforms(buffer_2, arg_3, &amount_1);
        draw_glyph(arg_1, buffer_1, buffer_2, arg_4);
        amount_1 = amount_3;
        value_1 = 0;
        value_2 = 1066443735;
        amount_2 = (float)(vector_5.m128_f32[0] * *(float *)&int_16c7a8) / *(float *)&int_16c680;
        value_3 = 0;
        multiply_affine_transforms(buffer_2, arg_3, &amount_1);
        draw_glyph(arg_1, buffer_1, buffer_2, arg_4);
        amount_1 = amount_3;
        value_1 = 0;
        value_2 = 1066443735;
        amount_2 = (float)(vector_5.m128_f32[0] * *(float *)&int_16c888) / *(float *)&int_16c680;
        value_3 = 0;
        multiply_affine_transforms(buffer_2, arg_3, &amount_1);
        draw_glyph(arg_1, buffer_1, buffer_2, arg_4);
        amount_1 = amount_3;
        value_1 = 0;
        value_2 = 1066443735;
        amount_2 = (float)(*(float *)&int_16c680 * vector_5.m128_f32[0]) / *(float *)&int_16c680;
        value_3 = 0;
        multiply_affine_transforms(buffer_2, arg_3, &amount_1);
        draw_glyph(arg_1, buffer_1, buffer_2, arg_4);
    }
    return destroy_text_rasterizer(buffer_1);
}
#endif

// Draws one character, as font outline or built-in vector shape.
float *draw_glyph(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int value_1, value_3, value_4, value_5, stbtt_GetGlyphShape_2, value_16, value_17;
    uint32 value_2, value_6;
    int64 operator_new_2, value_7, value_8, value_9, value_10, value_11, value_12, value_13, value_14, value_15, value_18, value_19,
        operator_new_4, value_20;
    double amount_1, amount_2;
    float amount_3, amount_4, amount_5, amount_6, amount_7, amount_8, amount_9;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_12,
        vector_13;
    uint64 strlen_2, strlen_3;
    int128 wide_1, wide_2;
    float *result;
    float *pointer_1;
    float *pointer_2;
    float *cached_glyph_metrics;
    float *cached_glyph_metrics_2;
    double **pointer_3;
    char *operator_new_3;

    // Never set in the original either: leftovers of the registers.
    value_10 = 0;
    value_11 = 0;
    if (AT(uint8, arg_2, 36))
        return (float *)draw_scaled_fallback_glyph(arg_1, arg_2, arg_3, arg_4);
    value_1 = 45;
    result = (float *)&qword_20;
    if ((uint32)arg_1 != 8209)
        value_1 = arg_1;
    if ((uint32)arg_1 == 8239)
        value_1 = 32;
    if ((uint32)arg_1 == 160)
        value_1 = 32;
    if ((uint32)arg_1 == 8201)
        value_1 = 32;
    if (value_1 > 65038) {
        if (value_1 == 65039 || value_1 == 65279)
            return result;
    } else if (value_1 == 8203 || value_1 == 8205) {
        return result;
    }
    if ((uint32)value_1 >= 0x20) {
        value_2 = AT(uint16, arg_2, 34);
        value_3 = 600;
        value_4 = 400;
        if (value_2 >= 0x259)
            value_3 = 700;
        if (value_2 >= 0x1F5)
            value_4 = value_3;
        if (*((uint8 *)&pointer_1bd4d0 + 4293963232LL) == 1) {
            operator_new_2 = (int64) * (&pointer_1bd4d0 + 536745403);
            pointer_1 = *(float **)operator_new_2;
        } else {
            value_19 = arg_3;
            operator_new_2 = operator_new(24);
            arg_3 = value_19;
            AT(uint64, operator_new_2, 16) = 0;
            *(&pointer_1bd4d0 + 536745403) = (uint8 *)operator_new_2;
            *((uint8 *)&pointer_1bd4d0 + 4293963232LL) = 1;
            pointer_1 = 0;
            *(uint128 *)operator_new_2 = 0u;
        }
        result = *(float **)(operator_new_2 + 8);
        if (pointer_1 != result) {
            pointer_2 = 0;
            do {
                if (!pointer_2)
                    goto LABEL_26;
                value_5 = value_4 - *(uint32 *)pointer_1;
                if (value_5 < 0)
                    value_5 = *(uint32 *)pointer_1 - value_4;
                value_6 = value_4 - *(uint32 *)pointer_2;
                if (*(uint32 *)pointer_2 - value_4 > 0)
                    value_6 = *(uint32 *)pointer_2 - value_4;
                if (value_5 < value_6)
                LABEL_26:
                    pointer_2 = pointer_1;
                pointer_1 += 46;
            } while (pointer_1 != result);
            if (pointer_2) {
                value_7 = arg_3;
                cached_glyph_metrics = (float *)get_cached_glyph_metrics((uint32 *)pointer_2, (uint32)value_1);
                cached_glyph_metrics_2 = cached_glyph_metrics;
                amount_1 = 0.0;
                value_8 = AT(uint32, arg_2, 20);
                *(uint64 *)&wide_2 = value_8;
                if (AT(uint8, arg_2, 37)) {
                    HIGH32(amount_1) = HIGH32(value_8);
                    *(float *)&amount_1 = *(float *)&value_8 * *(float *)&fonts_int_16c93c;
                }
                *((uint64 *)&wide_2 + 1) = JOIN64(value_8, LOW32(amount_1));
                value_20 = 0;
                if (AT(uint8, arg_2, 38)) {
                    *(uint64 *)&amount_1 = (uint32)fonts_int_16c9a0;
                    *(float *)&amount_1 = (float)(*(float *)&fonts_int_16c9a0 - cached_glyph_metrics[1]) * *(float *)&int_16c700;
                    *(float *)&value_20 = *(float *)&value_8 * *(float *)&amount_1;
                }
                multiply_affine_transforms(&wide_1, value_7, &wide_2);
                amount_2 = *(double *)&wide_1;
                value_20 = operator_new_4;
                wide_2 = wide_1;
                value_12 = *(uint32 *)cached_glyph_metrics_2;
                if ((uint32)value_12) {
                LABEL_41:
                    *(uint64 *)&wide_1 = 0;
                    stbtt_GetGlyphShape_2 = stbtt_GetGlyphShape_124490((int64)(pointer_2 + 2), value_12, (int64 *)&wide_1, value_9,
                                                                       value_10, value_11, amount_2, amount_1);
                    value_13 = wide_1;
                    if (stbtt_GetGlyphShape_2 > 0) {
                        pointer_3 = (double **)arg_4;
                        value_14 = 0;
                        value_15 = 14LL * (uint32)stbtt_GetGlyphShape_2;
                        do {
                            value_16 = *(uint8 *)(value_13 + value_14 + 12);
                            if (value_16 == 3) {
                                amount_5 = pointer_2[44];
                                vector_5.m128_f32[0] = amount_5 * (float)*(int16 *)(value_13 + value_14 + 4);
                                vector_5.m128_f32[1] = vector_5.m128_f32[0];
                                vector_5.m128_f32[2] = vector_5.m128_f32[0];
                                vector_5.m128_f32[3] = vector_5.m128_f32[0];
                                vector_6.m128_f32[0] = amount_5 * (float)-*(int16 *)(value_13 + value_14 + 6);
                                vector_7.m128_f32[0] = amount_5 * (float)AT(int16, value_13, value_14);
                                vector_6.m128_f32[1] = vector_6.m128_f32[0];
                                vector_6.m128_f32[2] = vector_6.m128_f32[0];
                                vector_6.m128_f32[3] = vector_6.m128_f32[0];
                                vector_8.m128_f32[0] = amount_5 * (float)-*(int16 *)(value_13 + value_14 + 2);
                                vector_8.m128_i32[1] = vector_8.m128_i32[0];
                                vector_8.m128_i32[2] = vector_8.m128_i32[0];
                                vector_8.m128_i32[3] = vector_8.m128_i32[0];
                                vector_7.m128_i32[1] = vector_7.m128_i32[0];
                                vector_7.m128_i32[2] = vector_7.m128_i32[0];
                                vector_7.m128_i32[3] = vector_7.m128_i32[0];
                                add_quadratic_curve(
                                    pointer_3,
                                    AS(vec_f4, *(double *)v_addps((Vec128)(uint64)value_20,
                                                                  v_fmadd213ps(vector_5, (Vec128)(uint64)wide_2,
                                                                               v_mulps(vector_6, (Vec128) * ((uint64 *)&wide_2 + 1))))
                                                    .m128_u64),
                                    AS(vec_f4, *(double *)v_addps((Vec128)(uint64)value_20,
                                                                  v_fmadd213ps(vector_7, (Vec128)(uint64)wide_2,
                                                                               v_mulps((Vec128) * ((uint64 *)&wide_2 + 1), vector_8)))
                                                    .m128_u64));
                            } else if (value_16 == 2) {
                                amount_3 = pointer_2[44];
                                vector_1.m128_f32[0] = amount_3 * (float)AT(int16, value_13, value_14);
                                vector_1.m128_f32[1] = vector_1.m128_f32[0];
                                vector_1.m128_f32[2] = vector_1.m128_f32[0];
                                vector_1.m128_f32[3] = vector_1.m128_f32[0];
                                vector_2.m128_f32[0] = amount_3 * (float)-*(int16 *)(value_13 + value_14 + 2);
                                vector_2.m128_i32[1] = vector_2.m128_i32[0];
                                vector_2.m128_i32[2] = vector_2.m128_i32[0];
                                vector_2.m128_i32[3] = vector_2.m128_i32[0];
                                push_path_point(pointer_3,
                                                *(double *)v_addps((Vec128)(uint64)value_20,
                                                                   v_fmadd213ps(vector_1, (Vec128)(uint64)wide_2,
                                                                                v_mulps(vector_2, (Vec128) * ((uint64 *)&wide_2 + 1))))
                                                     .m128_u64);
                            } else {
                                amount_4 = pointer_2[44];
                                if (value_16 == 1) {
                                    vector_3.m128_f32[0] = amount_4 * (float)AT(int16, value_13, value_14);
                                    vector_3.m128_f32[1] = vector_3.m128_f32[0];
                                    vector_3.m128_f32[2] = vector_3.m128_f32[0];
                                    vector_3.m128_f32[3] = vector_3.m128_f32[0];
                                    vector_4.m128_f32[0] = amount_4 * (float)-*(int16 *)(value_13 + value_14 + 2);
                                    vector_4.m128_i32[1] = vector_4.m128_i32[0];
                                    vector_4.m128_i32[2] = vector_4.m128_i32[0];
                                    vector_4.m128_i32[3] = vector_4.m128_i32[0];
                                    path_move_to((uint64)pointer_3,
                                                 *(double *)v_addps((Vec128)(uint64)value_20,
                                                                    v_fmadd213ps(vector_3, (Vec128)(uint64)wide_2,
                                                                                 v_mulps(vector_4, (Vec128) * ((uint64 *)&wide_2 + 1))))
                                                      .m128_u64);
                                } else {
                                    vector_9.m128_f32[0] = amount_4 * (float)*(int16 *)(value_13 + value_14 + 4);
                                    vector_9.m128_f32[1] = vector_9.m128_f32[0];
                                    vector_9.m128_f32[2] = vector_9.m128_f32[0];
                                    vector_9.m128_f32[3] = vector_9.m128_f32[0];
                                    amount_6 = amount_4 * (float)*(int16 *)(value_13 + value_14 + 8);
                                    amount_7 = amount_4 * (float)-*(int16 *)(value_13 + value_14 + 10);
                                    amount_8 = amount_4 * (float)-*(int16 *)(value_13 + value_14 + 2);
                                    amount_9 = amount_4 * (float)AT(int16, value_13, value_14);
                                    vector_10.m128_f32[0] = amount_4 * (float)-*(int16 *)(value_13 + value_14 + 6);
                                    vector_10.m128_i32[1] = vector_10.m128_i32[0];
                                    vector_10.m128_i32[2] = vector_10.m128_i32[0];
                                    vector_10.m128_i32[3] = vector_10.m128_i32[0];
                                    vector_11.m128_f32[0] = amount_6;
                                    vector_11.m128_f32[1] = amount_6;
                                    vector_11.m128_f32[2] = amount_6;
                                    vector_11.m128_f32[3] = amount_6;
                                    vector_12.m128_f32[0] = amount_9;
                                    vector_12.m128_f32[1] = amount_9;
                                    vector_12.m128_f32[2] = amount_9;
                                    vector_12.m128_f32[3] = amount_9;
                                    vector_13 = v_fmadd213ps(vector_9, (Vec128)(uint64)wide_2,
                                                             v_mulps((Vec128) * ((uint64 *)&wide_2 + 1), vector_10));
                                    vector_10.m128_f32[0] = amount_7;
                                    vector_10.m128_f32[1] = amount_7;
                                    vector_10.m128_f32[2] = amount_7;
                                    vector_10.m128_f32[3] = amount_7;
                                    vector_10.m128_u64[0] = v_addps((Vec128)(uint64)value_20,
                                                                    v_fmadd213ps(vector_11, (Vec128)(uint64)wide_2,
                                                                                 v_mulps((Vec128) * ((uint64 *)&wide_2 + 1), vector_10)))
                                                                .m128_u64[0];
                                    vector_11.m128_f32[0] = amount_8;
                                    vector_11.m128_f32[1] = amount_8;
                                    vector_11.m128_f32[2] = amount_8;
                                    vector_11.m128_f32[3] = amount_8;
                                    add_cubic_curve(
                                        pointer_3, AS(vec_f4, *(double *)v_addps((Vec128)(uint64)value_20, vector_13).m128_u64),
                                        AS(vec_f4, *(double *)vector_10.m128_u64),
                                        AS(vec_f4, *(double *)v_addps((Vec128)(uint64)value_20,
                                                                      v_fmadd213ps(vector_12, (Vec128)(uint64)wide_2,
                                                                                   v_mulps((Vec128) * ((uint64 *)&wide_2 + 1), vector_11)))
                                                        .m128_u64));
                                }
                            }
                            value_14 += 14;
                            pointer_3 = (double **)arg_4;
                        } while (value_15 != value_14);
                    }
                    return (float *)free();
                }
                value_17 = 10003;
                if (value_1 != 10004)
                    value_17 = value_1;
                if (value_17 > 9632) {
                    value_9 = (uint32)(value_17 - 9633);
                    switch (value_17) {
                    case 9633:
                    case 9651:
                    case 9654:
                    case 9664:
                    case 9675:
                        goto LABEL_62;
                    case 9634:
                    case 9635:
                    case 9636:
                    case 9637:
                    case 9638:
                    case 9639:
                    case 9640:
                    case 9641:
                    case 9642:
                    case 9643:
                    case 9644:
                    case 9645:
                    case 9646:
                    case 9647:
                    case 9648:
                    case 9649:
                    case 9650:
                    case 9652:
                    case 9653:
                    case 9655:
                    case 9656:
                    case 9657:
                    case 9658:
                    case 9659:
                    case 9660:
                    case 9661:
                    case 9662:
                    case 9663:
                    case 9665:
                    case 9666:
                    case 9667:
                    case 9668:
                    case 9669:
                    case 9670:
                    case 9671:
                    case 9672:
                    case 9673:
                    case 9674:
                        goto LABEL_41;
                    default:
                        if (value_17 == 10003 || value_17 == 10005)
                            goto LABEL_62;
                        goto LABEL_41;
                    }
                }
                value_9 = (uint32)(value_17 - 8592);
                switch (value_17) {
                case 8592:
                case 8593:
                case 8594:
                case 8595:
                    break;
                default:
                    if (value_17 != 8722 && value_17 != 9003)
                        goto LABEL_41;
                    break;
                }
            LABEL_62:
                strlen_2 = strlen();
                if (strlen_2 >= 0xFFFFFFFFFFFFFFF8LL) {
                    basic_string_append(&wide_1, value_12);
                    BUG();
                }
                strlen_3 = strlen_2;
                if (strlen_2 >= 0x17) {
                    value_18 = 26;
                    if ((strlen_2 | 7) != 0x17)
                        value_18 = (strlen_2 | 7) + 1;
                    operator_new_4 = operator_new(value_18);
                    operator_new_3 = (char *)operator_new_4;
                    *(uint64 *)&wide_1 = value_18 | 1;
                    *((uint64 *)&wide_1 + 1) = strlen_3;
                } else {
                    operator_new_3 = (char *)&wide_1 + 1;
                    LOW8(wide_1) = 2 * strlen_2;
                    if (!strlen_2) {
                    LABEL_70:
                        operator_new_3[strlen_3] = 0;
                        result = (float *)parse_svg_path(&wide_1, (float *)&wide_2, arg_4, amount_2);
                        if ((wide_1 & 1) != 0)
                            return (float *)operator_delete();
                        return result;
                    }
                }
                memmove();
                goto LABEL_70;
            }
        }
    }
    return result;
}

// Returns the cached font entry for a family and weight.
int64 *get_font_for_weight(int64 arg_1, int64 arg_2, float amount_1, float amount_2, vec_f4 vector_1_in, double amount_3, double amount_4,
                           double amount_5) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    uint32 value_1, value_6;
    int value_2, value_3, value_4, value_5, value_19, value_21;
    int64 operator_new_2, value_7, operator_new_3, value_14, operator_new_4, value_16, value_17, value_20;
    float amount_6, amount_7, amount_9, amount_10, amount_11, amount_12;
    int16 value_8;
    uint64 value_9, value_11, value_12, value_13, value_15, value_18;
    bool value_10;
    double amount_8;
    Vec256 vector_2, vector_3;
    uint32 *pointer_1;
    uint32 *pointer_2;
    uint32 *pointer_3;
    int64 **pointer_4;
    int64 *pointer_5;
    uint64 *pointer_6;
    uint8 buffer_1[12];

    value_1 = AT(uint16, arg_2, 34);
    value_2 = 600;
    value_3 = 400;
    if (value_1 >= 0x259)
        value_2 = 700;
    if (value_1 >= 0x1F5)
        value_3 = value_2;
    if (*((uint8 *)&pointer_1bd4d0 + 4293963232LL) == 1) {
        operator_new_2 = (int64) * (&pointer_1bd4d0 + 536745403);
        pointer_1 = *(uint32 **)operator_new_2;
    } else {
        value_21 = arg_1;
        amount_11 = amount_2;
        amount_12 = amount_1;
        LOW32(value_20) = vector_1.m128_i32[0];
        operator_new_2 = operator_new(24);
        vector_1 = (Vec128)vector_1.m128_u32[0];
        arg_1 = (uint32)arg_1;
        pointer_1 = 0;
        AT(uint64, operator_new_2, 16) = 0;
        *(&pointer_1bd4d0 + 536745403) = (uint8 *)operator_new_2;
        *((uint8 *)&pointer_1bd4d0 + 4293963232LL) = 1;
        *(uint128 *)operator_new_2 = 0u;
    }
    pointer_2 = *(uint32 **)(operator_new_2 + 8);
    if (pointer_1 == pointer_2)
        return 0;
    pointer_3 = 0;
    value_4 = (int)(float)((float)(vector_1.m128_f32[0] - v_roundss(vector_1, vector_1, 9).m128_f32[0]) * *(float *)&int_16c7a8) & 3;
    do {
        if (!pointer_3)
            goto LABEL_9;
        value_5 = value_3 - *pointer_1;
        if (value_5 < 0)
            value_5 = *pointer_1 - value_3;
        value_6 = value_3 - *pointer_3;
        if (*pointer_3 - value_3 > 0)
            value_6 = *pointer_3 - value_3;
        if (value_5 < value_6)
        LABEL_9:
            pointer_3 = pointer_1;
        pointer_1 += 46;
    } while (pointer_1 != pointer_2);
    if (!pointer_3)
        return 0;
    amount_6 = (float)((float)(amount_2 * AT(float, arg_2, 20)) * *(float *)((int *)0x16C9ECLL)) + *(float *)&int_16c700;
    value_7 = (int64)amount_6;
    value_8 = (int64)(float)(amount_6 - *(float *)&int_16c770);
    amount_7 = (float)((float)(amount_1 / amount_2) * *(float *)((int *)0x16CA10LL)) + *(float *)&int_16c700;
    value_9 =
        ((uint64)(uint16)((value_7 >> 63) & value_8 | value_7) << 23) | (uint32)0x1FFFFFLL & (uint32)arg_1 | (value_4 << 21) |
        ((uint64)((((int64)amount_7 >> 63) & (uint16)(int64)(float)(amount_7 - *(float *)&int_16c770) | (uint16)(int64)amount_7) & 0x3FF)
         << 39) |
        ((uint64)(uint32)(*pointer_3 / 1136903107) << 49) | ((uint64)AT(uint8, arg_2, 37) << 53) | ((uint64)AT(uint8, arg_2, 38) << 54) |
        ((uint64)AT(uint8, arg_2, 36) << 55);
    value_10 = *((uint8 *)&pointer_1bd4d0 + 4293963264LL) == 1;
    value_18 = value_9;
    if (value_10) {
        operator_new_3 = (int64) * (&pointer_1bd4d0 + 536745407);
    } else {
        value_21 = arg_1;
        value_20 = arg_2;
        amount_11 = amount_2;
        amount_12 = amount_1;
        arg_1 = (uint32)arg_1;
        operator_new_3 = operator_new(40);
        *(&pointer_1bd4d0 + 536745407) = (uint8 *)operator_new_3;
        *((uint8 *)&pointer_1bd4d0 + 4293963264LL) = 1;
        *(uint128 *)operator_new_3 = 0u;
        AT(uint128, operator_new_3, 16) = 0u;
        AT(uint32, operator_new_3, 32) = 1065353216;
    }
    value_11 = AT(uint64, operator_new_3, 8);
    if (!value_11)
        goto LABEL_38;
    value_12 = __popcnt(value_11);
    if (value_12 > 1) {
        value_13 = value_9;
        if (value_9 >= value_11)
            value_13 = value_9 % value_11;
    } else {
        value_13 = value_9 & (value_11 - 1);
    }
    pointer_4 = *(int64 ***)(*(uint64 *)operator_new_3 + 8 * value_13);
    if (!pointer_4 || (pointer_5 = *pointer_4) == 0) {
    LABEL_38:
        *(float *)buffer_1 = amount_1;
        HIGH32(amount_8) = HIGH32(amount_5);
        *(uint64 *)&buffer_1[4] = 0;
        value_17 = 0;
        amount_9 = amount_2;
        ((int64 (*)())memset)(&vector_3, 0, sizeof(vector_3));
        ((int64 (*)())memset)(&vector_2, 0, sizeof(vector_2));
        *(float *)&amount_8 = (float)((float)value_4 * *(float *)&int_16c6b0) + *(float *)&int_16c8d8;
        amount_10 = *(float *)&amount_8;
        value_19 = 0;
        draw_glyph(arg_1, arg_2, buffer_1, &vector_2);
        if (*((uint8 *)&pointer_1bd4d0 + 4293963264LL) == 1) {
            operator_new_4 = (int64) * (&pointer_1bd4d0 + 536745407);
        } else {
            operator_new_4 = operator_new(40);
            amount_8 = 0.0;
            *(&pointer_1bd4d0 + 536745407) = (uint8 *)operator_new_4;
            *((uint8 *)&pointer_1bd4d0 + 4293963264LL) = 1;
            *(uint128 *)operator_new_4 = 0u;
            AT(uint128, operator_new_4, 16) = 0u;
            AT(uint32, operator_new_4, 32) = 1065353216;
        }
        pointer_6 = &value_18;
        hash_map_find_or_insert(buffer_1, (float *)operator_new_4, &value_18, amount_8, (int64)&pointer_1bd4d0 - 223140, &pointer_6);
        value_16 = *(uint64 *)buffer_1;
        value_14 = *(uint64 *)buffer_1 + 24LL;
        if (*(uint64 *)vector_2.m256_f32 != *(uint64 *)&vector_2.m256_f32[2])
            rasterize_path((uint32)&vector_2, -4096, -4096, 4096, 4096, *(uint32 *)buffer_1 + 24, 0);
        if (!AT(uint32, value_16, 32))
            value_14 = 0;
        if (*(uint64 *)&vector_3.m256_f32[4])
            operator_delete();
        if (*(uint64 *)&vector_2.m256_f32[6]) {
            *(uint64 *)vector_3.m256_f32 = *(uint64 *)&vector_2.m256_f32[6];
            operator_delete();
        }
        if (*(uint64 *)vector_2.m256_f32) {
            *(uint64 *)&vector_2.m256_f32[2] = *(uint64 *)vector_2.m256_f32;
            operator_delete();
        }
        return (int64 *)value_14;
    }
    while (1) {
        value_15 = pointer_5[1];
        if (value_15 == value_9)
            break;
        if ((uint32)value_12 > 1) {
            if (value_15 >= value_11)
                value_15 %= value_11;
        } else {
            value_15 &= value_11 - 1;
        }
        if (value_15 != value_13)
            goto LABEL_38;
    LABEL_31:
        pointer_5 = (int64 *)*pointer_5;
        if (!pointer_5)
            goto LABEL_38;
    }
    if (pointer_5[2] != value_9)
        goto LABEL_31;
    value_14 = 0;
    if (*((uint32 *)pointer_5 + 8))
        return pointer_5 + 3;
    return (int64 *)value_14;
}

// Returns the glyph cache map, creating or emptying it as needed.
int64 get_glyph_cache(void) {
    int64 result, operator_new_2, i, value_1;
    uint64 *pointer_1;
    uint64 *pointer_2;

    if (*((uint8 *)&pointer_1bd4d0 + 4293963264LL) == 1) {
        result = 4293963256LL;
        operator_new_2 = (int64) * (&pointer_1bd4d0 + 536745407);
        if (AT(uint64, operator_new_2, 24) < 0x5DDu)
            return result;
    } else {
        operator_new_2 = operator_new(40);
        *((uint8 *)&pointer_1bd4d0 + 4293963264LL) = 1;
        *(uint128 *)operator_new_2 = 0u;
        AT(uint128, operator_new_2, 16) = 0u;
        AT(uint32, operator_new_2, 32) = 1065353216;
        result = 4293963256LL;
        *(&pointer_1bd4d0 + 536745407) = (uint8 *)operator_new_2;
        if (AT(uint64, operator_new_2, 24) < 0x5DDu)
            return result;
    }
    pointer_1 = *(uint64 **)(operator_new_2 + 16);
    if (pointer_1) {
        do {
            pointer_2 = (uint64 *)*pointer_1;
            value_1 = pointer_1[5];
            if (value_1) {
                pointer_1[6] = value_1;
                operator_delete();
            }
            operator_delete();
            pointer_1 = pointer_2;
        } while (pointer_2);
    }
    AT(uint64, operator_new_2, 16) = 0;
    result = AT(uint64, operator_new_2, 8);
    if (result) {
        for (i = 0; i != result; ++i)
            *(uint64 *)(*(uint64 *)operator_new_2 + 8 * i) = 0;
    }
    AT(uint64, operator_new_2, 24) = 0;
    return result;
}

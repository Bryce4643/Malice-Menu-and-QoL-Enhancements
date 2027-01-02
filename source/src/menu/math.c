// ============================================================================
//  Math
//  Numbers, vectors, quaternions, matrices, angles, distances, easing and
//  noise.
//
//  In this file:
//    Numbers And Packing                          43
//    Vectors                                      29
//    Quaternions And Matrices                     17
//    Distances And Bounds                         18
//    Trigonometry                                 31
//    Smoothing And Easing                         22
//    Noise And Random                             10
// ============================================================================

#include "functions.h"

// ============================================================================
//  Numbers And Packing
// ============================================================================

// Tells whether a float is neither infinite nor NaN.
int64 is_finite_float(float amount_1) {
    return (LOW32(amount_1) & 0x7FFFFFFFu) < 0x7F800000;
}

// Probably: combines three bit masks into one.
int64 majority_of_three_bits(int arg_1, uint32 arg_2, int arg_3) {
    return arg_3 ^ (arg_2 ^ arg_1) & ~(arg_3 ^ arg_2);
}

// Tells whether a float is a finite number.
int64 is_finite_float_118b6f(vec_f4 _XMM0_in, vec_f4 _XMM1_in) {
    Vec128 _XMM0 = {.f4 = _XMM0_in};
    Vec128 _XMM1 = {.f4 = _XMM1_in};
    _XMM0.m128_f32[0] = _XMM0.m128_f32[0] - _XMM0.m128_f32[0];
    return v_cmpeqss(_XMM0, (Vec128)0).m128_u8[0] & 1;
}

// Stores 12 bits in the low part of a float.
float embed_bits_in_float(int16 arg_1, vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    int128 wide_1;
    Vec128 vector_2;
    float result;

    LOW32(wide_1) = 0x7FFFFFFF;
    DWORD1(wide_1) = 0x7FFFFFFF;
    DWORD2(wide_1) = 0x7FFFFFFF;
    HIGH32(wide_1) = 0x7FFFFFFF;
    vector_2.m128_i32[0] = 228737632;
    vector_2.m128_i32[1] = 228737632;
    vector_2.m128_i32[2] = 228737632;
    vector_2.m128_i32[3] = 228737632;
    LOW32(result) =
        v_blendvps(vector_1, vector_2, v_cmpltss((Vec128)(*(uint128 *)&vector_1 & wide_1), (Vec128)0xDA24260u)).m128_u32[0] & 0xFFFFF000 |
        arg_1 & 0xFFF;
    return result;
}

// Tells whether a float is a whole number from 0 to 65535.
int64 is_valid_id_float(vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2;

    vector_2 = vector_1;
    vector_2.m128_f32[0] = vector_1.m128_f32[0] - vector_1.m128_f32[0];
    return (uint8)(v_cmpless((Vec128)0, vector_1).m128_u8[0] & v_cmpeqss(vector_2, (Vec128)0).m128_u8[0] &
                   (vector_1.m128_f32[0] <= 65535.0)) &
           (vector_1.m128_f32[0] == (float)(uint32)(int64)vector_1.m128_f32[0]);
}

// Converts a double precision position to three floats.
// clang-format off
void  convert_position_to_floats(int64 _RDI, uint64 *_RSI)
{
  __m128 _XMM0;
  __asm { vcvtpd2ps xmm0, xmmword ptr [rdi+8] }
  *_RSI = AS(uint64, _XMM0);
  *(float *)&_XMM0 = AT(double, _RDI, 24);
  *((uint32 *)_RSI + 2) = AS(uint32, _XMM0);
}
// clang-format on

// Extracts the low 12 bits of a float and resets them.
int64 take_embedded_float_bits(uint32 *pointer_1) {
    int64 result;

    result = *pointer_1 & 0xFFF;
    *pointer_1 = *pointer_1 & 0xFFFFF000 | 0x800;
    return result;
}

// Tells whether a float is a whole non-negative number below 2 to the 24th.
int64 is_whole_number_float(vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2;

    vector_2 = vector_1;
    vector_2.m128_f32[0] = vector_1.m128_f32[0] - vector_1.m128_f32[0];
    return (uint8)(v_cmpless((Vec128)0, vector_1).m128_u8[0] & v_cmpeqss(vector_2, (Vec128)0).m128_u8[0] &
                   (vector_1.m128_f32[0] < 16777216.0)) &
           (vector_1.m128_f32[0] == (float)(uint32)(int64)vector_1.m128_f32[0]);
}

// Returns the signed fraction of a number, within half.
vec_f4 get_wrapped_fraction(vec_f4 result_in) {
    Vec128 result = {.f4 = result_in};
    Vec128 vector_1;

    result.m128_f32[0] = result.m128_f32[0] - v_cvtdq2ps(v_cvttps2dq(result)).m128_f32[0];
    if (result.m128_f32[0] <= 0.5) {
        vector_1 = result;
        vector_1.m128_f32[0] = result.m128_f32[0] + 1.0;
        return AS(vec_f4, v_blendvps(result, vector_1, v_cmpltss(result, (Vec128)0xBF000000)));
    } else {
        result.m128_f32[0] = result.m128_f32[0] + -1.0;
    }
    return AS(vec_f4, result);
}

// Clamps a float to a signed 16 bit integer.
int64 clamp_to_int16(float amount_1) {
    int64 result;
    uint32 value_1;

    result = 0x7FFF;
    value_1 = (int)maxf(-32767.0, amount_1);
    if (amount_1 <= 32767.0)
        return value_1;
    return result;
}

// Rounds a float and clamps it into the signed 16-bit range.
int16 clamp_float_to_int16(vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    int value_1;
    Vec128 vector_2, vector_3;

    LOW16(value_1) = 0x7FFF;
    if (vector_1.m128_f32[0] <= 32767.0) {
        LOW16(value_1) = -32767;
        if (vector_1.m128_f32[0] >= -32767.0) {
            vector_2.m128_i32[0] = -1090519040;
            vector_2.m128_i32[1] = -1090519040;
            vector_2.m128_i32[2] = -1090519040;
            vector_2.m128_i32[3] = -1090519040;
            vector_3.m128_i32[0] = 1056964608;
            vector_3.m128_i32[1] = 1056964608;
            vector_3.m128_i32[2] = 1056964608;
            vector_3.m128_i32[3] = 1056964608;
            return (int)(float)(vector_1.m128_f32[0] + v_blendvps(vector_3, vector_2, v_cmpltss(vector_1, (Vec128)0)).m128_f32[0]);
        }
    }
    return value_1;
}

// Multiplies a float by a factor and clamps it to 16 bits.
int16 scale_float_to_int16(vec_f4 vector_1_in, float amount_1) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    int value_1;
    Vec128 vector_2, vector_3;

    vector_1.m128_f32[0] = vector_1.m128_f32[0] * amount_1;
    LOW16(value_1) = 0x7FFF;
    if (vector_1.m128_f32[0] <= 32767.0) {
        LOW16(value_1) = -32767;
        if (vector_1.m128_f32[0] >= -32767.0) {
            vector_2.m128_i32[0] = -1090519040;
            vector_2.m128_i32[1] = -1090519040;
            vector_2.m128_i32[2] = -1090519040;
            vector_2.m128_i32[3] = -1090519040;
            vector_3.m128_i32[0] = 1056964608;
            vector_3.m128_i32[1] = 1056964608;
            vector_3.m128_i32[2] = 1056964608;
            vector_3.m128_i32[3] = 1056964608;
            return (int)(float)(vector_1.m128_f32[0] + v_blendvps(vector_3, vector_2, v_cmpltss(vector_1, (Vec128)0)).m128_f32[0]);
        }
    }
    return value_1;
}

// Multiplies a value by eight with limits of 1 and 64000.
int64 scale_time_to_ticks(float amount_1) {
    uint32 value_1;
    int64 result;

    value_1 = 64000;
    if (amount_1 < 8000.0)
        value_1 = (int64)(float)(amount_1 * 8.0);
    result = 1;
    if (value_1)
        result = value_1;
    if (amount_1 <= 0.0)
        return value_1;
    return result;
}

// Scales a float by 1000 into 16 bits, limited to plus or minus 32.
int64 pack_float_millimetres(vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    float amount_1;
    Vec128 vector_2, vector_3;

    if (vector_1.m128_f32[0] <= 32.0) {
        if (vector_1.m128_f32[0] <= -32.0) {
            LOW32(amount_1) = v_cmpordss(vector_1, vector_1).m128_u32[0] & 0xC6FA0000;
        } else {
            vector_2.m128_i32[0] = -1090519040;
            vector_2.m128_i32[1] = -1090519040;
            vector_2.m128_i32[2] = -1090519040;
            vector_2.m128_i32[3] = -1090519040;
            vector_3.m128_i32[0] = 1056964608;
            vector_3.m128_i32[1] = 1056964608;
            vector_3.m128_i32[2] = 1056964608;
            vector_3.m128_i32[3] = 1056964608;
            amount_1 = (float)(vector_1.m128_f32[0] * 1000.0) + v_blendvps(vector_3, vector_2, v_cmpltss(vector_1, (Vec128)0)).m128_f32[0];
        }
    } else {
        amount_1 = 32000.0;
    }
    return (uint32)(int)amount_1;
}

// Splits a packed color into hue, saturation and value.
int64 convert_rgb_to_hsv(int64 arg_1, int arg_2) {
    int64 result;
    int value_1, value_3;
    uint32 value_2;
    float amount_1, amount_2;

    AT(uint32, arg_1, 12) = arg_2;
    result = (uint8)arg_2;
    value_1 = BYTE1(arg_2);
    value_2 = BYTE1(arg_2);
    if (BYTE2(arg_2) > (uint32)BYTE1(arg_2))
        value_1 = BYTE2(arg_2);
    if (BYTE2(arg_2) < (uint32)BYTE1(arg_2))
        value_2 = BYTE2(arg_2);
    if (value_1 <= (uint32)(uint8)arg_2)
        value_1 = (uint8)arg_2;
    if (value_2 >= (uint8)arg_2)
        value_2 = (uint8)arg_2;
    value_3 = value_1 - value_2;
    AT(float, arg_1, 8) = (float)value_1 / 255.0;
    if (value_1)
        AT(float, arg_1, 4) = (float)value_3 / (float)value_1;
    if (value_1 != value_2) {
        if (value_1 == BYTE2(arg_2)) {
            result = 6;
            if (BYTE1(arg_2) >= (uint32)(uint8)arg_2)
                result = 0;
            amount_1 = (float)((float)(BYTE1(arg_2) - (uint8)arg_2) / (float)value_3) + (float)(int)result;
        } else {
            amount_2 = (float)value_3;
            if (value_1 == BYTE1(arg_2)) {
                result = (uint8)arg_2 - (uint32)BYTE2(arg_2);
                amount_1 = (float)((float)(int)result / amount_2) + 2.0;
            } else {
                amount_1 = (float)((float)(BYTE2(arg_2) - BYTE1(arg_2)) / amount_2) + 4.0;
            }
        }
        *(float *)arg_1 = amount_1 * 60.0;
    }
    return result;
}

// Builds a packed RGB color from hue, saturation and value.
int64 convert_hsv_to_rgb(vec_f4 vector_1_in, float amount_1, float amount_2) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2, vector_3, vector_4, vector_5;
    int64 value_1, result, value_5;
    float amount_3, amount_4, amount_5;
    uint64 value_2;
    int32 value_3;
    int value_4;
    char *text_1;

    vector_2 = vector_1;
    vector_2.m128_f32[0] = vector_1.m128_f32[0] + -360.0;
    value_1 = -3;
    vector_3 = v_blendvps(vector_1, vector_2, v_cmpless((Vec128)0x43B40000u, vector_1));
    vector_3.m128_f32[0] = vector_3.m128_f32[0] / 60.0;
    text_1 = (char *)&math_data_272e90 + 3 * (int)vector_3.m128_f32[0];
    result = 0;
    vector_3.m128_f32[0] = vector_3.m128_f32[0] - v_cvtdq2ps(v_cvttps2dq(vector_3)).m128_f32[0];
    amount_3 = 1.0 - vector_3.m128_f32[0];
    vector_3.m128_f32[0] = 1.0 - (float)(amount_1 * vector_3.m128_f32[0]);
    amount_4 = 1.0 - amount_1;
    amount_5 = 1.0 - (float)(amount_1 * amount_3);
    vector_4.m128_f32[0] = amount_2;
    vector_4.m128_f32[1] = amount_2;
    vector_4.m128_f32[2] = amount_2;
    vector_4.m128_f32[3] = amount_2;
    LOW32(value_2) = 1065353216;
    *((float *)&value_2 + 1) = amount_4;
    value_3 = vector_3.m128_i32[0];
    vector_3.m128_u64[0] = value_2;
    vector_3.m128_i32[2] = value_3;
    vector_3.m128_f32[3] = amount_5;
    vector_5 = v_mulps(vector_4, vector_3);
    while (value_1) {
        value_4 = result;
        value_5 = (uint8)text_1[value_1++ + 3];
        result = (value_4 << 8) | (uint32)(int64)(float)((float)(vector_5.m128_f32[value_5] * 255.0) + 0.5);
    }
    return result;
}

// Returns the float when it is finite, else zero.
int128 sanitize_float(uint32 *_RDI, double amount_1, double amount_2, vec_f4 _XMM2_in) {
    Vec128 _XMM2 = {.f4 = _XMM2_in};
    Vec128 vector_1, vector_2;

    vector_1 = (Vec128)*_RDI;
    vector_2 = vector_1;
    vector_2.m128_f32[0] = vector_1.m128_f32[0] - vector_1.m128_f32[0];
    return *(uint128 *)&PUT_DOWN(v_cmpeqss(vector_2, (Vec128)0)) & *(uint128 *)&vector_1;
}

// Clamps a float to -1..1, with zero for non-finite.
int128 clamp_to_unit_range(float amount_1) {
    int128 value_1;

    value_1 = 0u;
    if ((float)(amount_1 - amount_1) == 0.0) {
        value_1 = 0x3F800000u;
        if (amount_1 <= 1.0) {
            value_1 = 0xBF800000;
            LOW32(value_1) = maxf(-1.0, amount_1);
        }
    }
    return value_1;
}

// Converts a 0..1 float to 0..255.
int64 float_to_byte(float amount_1) {
    int64 result;

    result = 255;
    if (amount_1 < 1.0)
        result = (uint32)(int)(float)((float)(amount_1 * 255.0) + 0.5);
    if ((float)(amount_1 - amount_1) != 0.0)
        result = 0;
    if (amount_1 <= 0.0)
        return 0;
    return result;
}

// Converts seconds to milliseconds, zero when out of range.
int64 seconds_to_milliseconds(float float_native) {
    int64 result;

    result = (int64)(float)(float_native * 1000.0);
    if (float_native >= 3600.0)
        result = 0;
    if (float_native <= 0.0)
        return 0;
    return result;
}

// Returns the absolute value of a float.
float absolute_float(float amount_1) {
    return maxf(AS_FLOAT(LOW32(amount_1) ^ 0x80000000), amount_1);
}

// Probably: converts a count using a value measured by another helper.
int64 scale_by_frame_rate(int64 arg_1) {
    uint32 value_1, clamped_day_length;

    value_1 = arg_1;
    clamped_day_length = get_clamped_day_length();
    if (clamped_day_length <= 0x8234)
        return (33333 * (uint32)arg_1 + (clamped_day_length >> 1)) / clamped_day_length;
    return value_1;
}

// Searches the table and stores the key in the header when it is not found.
int64 find_or_note_missing_key(int64 arg_1, int64 arg_2, int arg_3) {
    int64 result;

    result = get_cached_item_index((uint32 *)arg_1, arg_2, arg_3);
    if ((int)result < 0)
        AT(uint32, arg_1, 12) = arg_3;
    return result;
}

// Divides three integers by 1000 into a vector.
vec_f4 convert_millimetres_to_metres(int *pointer_1) {
    Vec128 vector_1, vector_2;

    vector_1.m128_f32[0] = (float)*pointer_1;
    vector_2.m128_i32[0] = 1148846080;
    vector_2.m128_i32[1] = 1148846080;
    vector_2.m128_i32[2] = 1148846080;
    vector_2.m128_i32[3] = 1148846080;
    vector_1.m128_f32[1] = (float)pointer_1[1];
    vector_1.m128_f32[2] = (float)pointer_1[2];
    vector_1.m128_i32[3] = 0;
    return AS(vec_f4, v_divps(vector_1, vector_2));
}

// Returns the absolute value of a float.
float absolute_float_16da5d(float dot_product_3d_2) {
    return maxf(AS_FLOAT(LOW32(dot_product_3d_2) ^ 0x80000000), dot_product_3d_2);
}

// Probably: computes a two argument arctangent from constants.
int64 arctangent_of_pair(double amount_1, double cosine_radians_2) {
    int64 result;

    return result;
}

// Returns the absolute value of a float.
float absolute_value_camera(float amount_1) {
    return maxf(AS_FLOAT(LOW32(amount_1) ^ 0x80000000), amount_1);
}

// Returns the absolute value of a float.
float absolute_value_drone(float amount_1) {
    return maxf(AS_FLOAT(LOW32(amount_1) ^ 0x80000000), amount_1);
}

// Returns the absolute value of a float.
float absolute_float_198274(float amount_1) {
    return maxf(AS_FLOAT(LOW32(amount_1) ^ 0x80000000), amount_1);
}

// Converts a float sample to a signed 16 bit value.
int16 convert_float_to_pcm16(float amount_1) {
    int16 result;

    result = -32767;
    if (amount_1 > -1.0)
        return (int)(float)((float)(minf(amount_1, 1.0) * 32767.0) + 32768.5) ^ 0x8000;
    return result;
}

// Finds a key in a sorted array and returns the paired value.
int64 binary_search_value(int64 arg_1, int64 arg_2, int arg_3, uint32 arg_4) {
    int64 result, value_3;
    int value_1, value_2, value_5, value_6;
    uint32 value_4;

    result = 0;
    if (arg_4) {
        value_1 = arg_3 - 1;
        value_2 = 0;
        while (value_2 <= value_1) {
            value_3 = (uint32)(value_1 + value_2) >> 1;
            value_4 = *(uint32 *)(arg_1 + 4 * value_3);
            if (value_4 == arg_4)
                return *(uint64 *)(arg_2 + 8 * value_3);
            value_5 = value_3 + 1;
            value_6 = value_3 - 1;
            if (value_4 < arg_4) {
                value_6 = value_1;
                value_2 = value_5;
            }
            value_1 = value_6;
        }
    }
    return result;
}

// Truncates a value into the range 0 to count minus one.
int64 clamp_to_index(int arg_1, double amount_1) {
    int64 result;
    double amount_2;
    uint32 value_1;

    result = 0;
    if (amount_1 >= 0.0) {
        amount_2 = (double)arg_1;
        result = (uint32)(int)amount_1;
        value_1 = arg_1 - 1;
        if (amount_1 >= amount_2)
            return value_1;
    }
    return result;
}

// Clamps a value between minus and plus a limit.
vec_f4 clamp_symmetric(vec_f4 vector_1_in, vec_f4 vector_2_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2 = {.f4 = vector_2_in};
    int128 wide_1;
    Vec128 vector_3;

    LOW32(wide_1) = 0x80000000;
    DWORD1(wide_1) = 0x80000000;
    DWORD2(wide_1) = 0x80000000;
    HIGH32(wide_1) = 0x80000000;
    vector_3 = (Vec128)(*(uint128 *)&vector_2 ^ wide_1);
    vector_3.m128_i32[0] = maxf(vector_3.m128_f32[0], vector_1.m128_f32[0]);
    return AS(vec_f4, v_blendvps(vector_3, vector_2, v_cmpltss(vector_2, vector_1)));
}

// Rounds a float to the nearest integer.
int64 round_float_to_int(vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2, vector_3;

    vector_2.m128_i32[0] = -1090519040;
    vector_2.m128_i32[1] = -1090519040;
    vector_2.m128_i32[2] = -1090519040;
    vector_2.m128_i32[3] = -1090519040;
    vector_3.m128_i32[0] = 1056964608;
    vector_3.m128_i32[1] = 1056964608;
    vector_3.m128_i32[2] = 1056964608;
    vector_3.m128_i32[3] = 1056964608;
    return (uint32)(int)(float)(vector_1.m128_f32[0] + v_blendvps(vector_3, vector_2, v_cmpltss(vector_1, (Vec128)0)).m128_f32[0]);
}

// Returns the part of a count beyond a margin of 1000, limited to a difference.
int64 clamp_window_after_margin(uint32 arg_1, uint32 arg_2, int arg_3) {
    uint32 value_1, value_3;
    bool value_2;
    int64 result;

    if (arg_3 - 1 >= arg_1)
        return 0;
    value_1 = arg_1 - arg_3;
    value_2 = arg_1 < arg_2;
    value_3 = arg_1 - arg_2;
    if (value_2 || value_1 < 0x3E9)
        return 0;
    result = value_1 - 1000;
    if ((uint32)result >= value_3)
        return value_3;
    return result;
}

// Converts 0 to 255 into percent with rounding.
int64 byte_to_percent(int arg_1) {
    return (100 * arg_1 + 127) / 0xFFu;
}

// Clamps a float to between zero and an upper limit.
vec_f4 clamp_to_unit_range_1cd541(vec_f4 _XMM0_in, double amount_1, vec_f4 _XMM2_in) {
    Vec128 _XMM0 = {.f4 = _XMM0_in};
    Vec128 _XMM2 = {.f4 = _XMM2_in};
    Vec128 vector_1;

    vector_1 = (Vec128)0x3F800000u;
    vector_1.m128_i32[0] = minf(1.0, _XMM0.m128_f32[0]);
    return AS(vec_f4, v_andnps(v_cmpltss(_XMM0, (Vec128)0), vector_1));
}

// Divides two values by constants and returns the smaller.
double min_of_two_ratios(vec_f4 vector_1_in, vec_f4 _XMM1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 _XMM1 = {.f4 = _XMM1_in};
    Vec128 vector_2;

    vector_2 = v_divpd(v_unpcklpd(_XMM1, vector_1), (Vec128)math_block_242230);
    return min_double(vector_2.m128d_f64[0], v_shufpd(vector_2, vector_2, 1).m128d_f64[0]);
}

// Adds to a byte and keeps it within 0 to 255.
int64 add_clamped_byte(char *text_1, int merge_analog_override_2) {
    int64 result;
    char value_1;

    result = (merge_analog_override_2 + (uint8)*text_1) & (uint32) ~((merge_analog_override_2 + (uint8)*text_1) >> 31);
    value_1 = -1;
    if ((int)result < 255)
        value_1 = (merge_analog_override_2 + *text_1) & ~((merge_analog_override_2 + (uint8)*text_1) >> 31);
    *text_1 = value_1;
    return result;
}

// Limits a value between a low and high bound.
vec_f4 clamp_double(vec_f4 vector_1_in, vec_f4 vector_2_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2 = {.f4 = vector_2_in};
    Vec128 vector_3;

    *(uint64 *)&vector_3.m128d_f64[1] = *(uint64 *)&vector_2.m128d_f64[1] ^ 0x8000000000000000LL;
    vector_3.m128d_f64[0] = max_double(AS_DOUBLE(*(uint64 *)&vector_2.m128d_f64[0] ^ 0x8000000000000000LL), vector_1.m128d_f64[0]);
    return AS(vec_f4, v_blendvpd(vector_3, vector_2, v_cmpltsd(vector_2, vector_1)));
}

// Rounds a value and keeps it between zero and a maximum.
int64 round_and_clamp(int arg_1, double amount_1) {
    int64 result;

    result = 0;
    if (amount_1 > 0.0) {
        result = (uint32)(int)(amount_1 + 0.5);
        if (amount_1 >= (double)arg_1)
            return (uint32)arg_1;
    }
    return result;
}

// Rounds a float to the nearest whole number.
vec_f4 round_to_nearest_float(vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2, vector_3;

    vector_2.m128_i32[0] = -1090519040;
    vector_2.m128_i32[1] = -1090519040;
    vector_2.m128_i32[2] = -1090519040;
    vector_2.m128_i32[3] = -1090519040;
    vector_3.m128_i32[0] = 1056964608;
    vector_3.m128_i32[1] = 1056964608;
    vector_3.m128_i32[2] = 1056964608;
    vector_3.m128_i32[3] = 1056964608;
    vector_1.m128_f32[0] = vector_1.m128_f32[0] + v_blendvps(vector_3, vector_2, v_cmpltss(vector_1, (Vec128)0)).m128_f32[0];
    return AS(vec_f4, v_cvtdq2ps(v_cvttps2dq(vector_1)));
}

// Scales a position within a range to a pixel width.
int64 scale_to_width(int arg_1, int arg_2, int arg_3, int arg_4) {
    int64 result;

    result = 0;
    if (arg_3 > arg_2 && arg_4 > arg_2) {
        if (arg_4 >= arg_3)
            return (uint32)arg_1;
        else
            return (uint32)(int)(((double)arg_4 - (double)arg_2) / ((double)arg_3 - (double)arg_2) * (double)arg_1 + 0.5);
    }
    return result;
}

// ============================================================================
//  Vectors
// ============================================================================

// Stores three words and a float as one four-part vector.
void store_vector_with_w(int64 arg_1, uint32 *pointer_1, float amount_1) {
    *(uint32 *)arg_1 = *pointer_1;
    AT(uint32, arg_1, 4) = pointer_1[1];
    AT(uint32, arg_1, 8) = pointer_1[2];
    AT(float, arg_1, 12) = amount_1;
}

// Returns the dot product of two 3D vectors.
float dot_product_3d(float *pointer_1, float *pointer_2) {
    return (float)(pointer_1[2] * pointer_2[2]) + (float)((float)(*pointer_1 * *pointer_2) + (float)(pointer_1[1] * pointer_2[1]));
}

// Scales a 4D vector to unit length, or returns zero.
vec_f4 normalize_vector4(vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    float dot_product_4d_2;
    Vec128 vector_2;

    dot_product_4d_2 = dot_product_4d(AS(vec_f4, *(double *)vector_1.m128_u64), AS(vec_f4, *(double *)vector_1.m128_u64));
    if (dot_product_4d_2 > 1.0e-12) {
        vector_2.m128_i32[0] = sqrtf(dot_product_4d_2);
        vector_2.m128_i32[1] = vector_2.m128_i32[0];
        vector_2.m128_i32[2] = vector_2.m128_i32[0];
        vector_2.m128_i32[3] = vector_2.m128_i32[0];
        return AS(vec_f4, v_divps(vector_1, vector_2));
    } else {
        return AS(vec_f4, (Vec128)0LL);
    }
}

// Returns the dot product of two 4D vectors.
float dot_product_4d(vec_f4 normalize_vector4_2_in, vec_f4 normalize_vector4_3_in) {
    Vec128 normalize_vector4_2 = {.f4 = normalize_vector4_2_in};
    Vec128 normalize_vector4_3 = {.f4 = normalize_vector4_3_in};
    Vec128 vector_1;

    vector_1 = v_mulps(normalize_vector4_2, normalize_vector4_3);
    return v_shufps(vector_1, vector_1, 255).m128_f32[0] +
           (float)(*(float *)v_shufpd((Vec128)vector_1, (Vec128)vector_1, 1).m128d_f64 + v_haddps(vector_1, vector_1).m128_f32[0]);
}

// Returns the cross product of two vectors. Careful: this C does not know where the original gets xmm0 from; the
// ELF uses the exact code.
// clang-format off
int128  cross_product(vec_f4 _XMM0_in, vec_f4 _XMM1_in)
{
  Vec128 _XMM0 = {.f4 = _XMM0_in};
  Vec128 _XMM1 = {.f4 = _XMM1_in};
  int128 result;

  // Never set in the original either: leftovers of the registers.
  memset_zero(result);
  __asm
  {
    vshufps xmm3, xmm0, xmm0, 0C9h
    vshufps xmm2, xmm1, xmm1, 0C9h
    vmulps  xmm1, xmm1, xmm3
    vfmsub231ps xmm1, xmm0, xmm2
    vshufps xmm0, xmm1, xmm1, 0C9h
  }
  return result;
}
// clang-format on

// Returns the quaternion that turns one direction into another.
vec_f4 get_rotation_between_vectors(vec_f4 vector_1_in, double normalize_vector4_2) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    float dot_product_4d_2;
    Vec128 vector_2;
    int32 value_1;

    dot_product_4d_2 = dot_product_4d(AS(vec_f4, *(double *)vector_1.m128_u64), AS(vec_f4, normalize_vector4_2)) + 1.0;
    if (dot_product_4d_2 <= 0.0000099999997) {
        return AS(vec_f4, (Vec128)block_241970);
    } else {
        value_1 = LOW32(dot_product_4d_2);
        vector_2.m128_i32[2] = vector_1.m128_i32[2];
        *(double *)vector_2.m128_u64 = cross_product(AS(vec_f4, *(double *)vector_1.m128_u64), AS(vec_f4, normalize_vector4_2));
        vector_2.m128_i32[3] = value_1;
        return normalize_vector4(AS(vec_f4, vector_2));
    }
}

// Returns the dot product of two 3D vectors.
float dot_product_3d_106b1c(float *pointer_1, float *pointer_2) {
    return (float)(pointer_1[2] * pointer_2[2]) + (float)((float)(*pointer_1 * *pointer_2) + (float)(pointer_1[1] * pointer_2[1]));
}

// Checks that all three floats of a vector are finite.
int64 is_vector_finite(int64 text) {
    int64 value_1;
    uint32 value_2;

    value_1 = 2;
    value_2 = 1;
    while (value_1 != -1) {
        if (!(uint32)((int64 (*)())is_finite_float_118b6f)(*(float *)(text + 4 * value_1--)))
            return 0;
    }
    return value_2;
}

// Returns the length of a 3D vector.
float get_vector_length(float *pointer_1) {
    return sqrtf((float)(pointer_1[2] * pointer_1[2]) + (float)((float)(*pointer_1 * *pointer_1) + (float)(pointer_1[1] * pointer_1[1])));
}

// Normalises a vector if its length is sensible.
int64 normalize_vector(int64 text) {
    float length_via_dot;
    int64 result, value_1;

    length_via_dot = get_length_via_dot(text);
    result = 0;
    if (length_via_dot > 0.001 && length_via_dot < 1000000.0) {
        value_1 = 0;
        result = 1;
        while (value_1 != 3) {
            *(float *)(text + 4 * value_1) = *(float *)(text + 4 * value_1) / length_via_dot;
            ++value_1;
        }
    }
    return result;
}

// Returns the dot product of two vectors.
float dot_product(float *pointer_1, float *pointer_2) {
    return (float)(pointer_1[2] * pointer_2[2]) + (float)((float)(*pointer_1 * *pointer_2) + (float)(pointer_1[1] * pointer_2[1]));
}

// Shortens a vector to a maximum length.
vec_f4 clamp_vector_length(vec_f4 vector_1_in, float amount_1) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    float dot_product_4d_2;
    Vec128 vector_2;

    dot_product_4d_2 = dot_product_4d(AS(vec_f4, *(double *)vector_1.m128_u64), AS(vec_f4, *(double *)vector_1.m128_u64));
    if (dot_product_4d_2 > (float)(amount_1 * amount_1)) {
        vector_2.m128_f32[0] = amount_1 / sqrtf(dot_product_4d_2);
        vector_2.m128_f32[1] = vector_2.m128_f32[0];
        vector_2.m128_f32[2] = vector_2.m128_f32[0];
        vector_2.m128_f32[3] = vector_2.m128_f32[0];
        return AS(vec_f4, v_mulps(vector_1, vector_2));
    } else {
        return AS(vec_f4, vector_1);
    }
}

// Packs a unit vector into three signed bytes.
int64 pack_vector_int8(int64 arg_1, int64 arg_2) {
    Vec128 vector_1, vector_2;
    int64 result;

    vector_1.m128_i32[0] = -1090519040;
    vector_1.m128_i32[1] = -1090519040;
    vector_1.m128_i32[2] = -1090519040;
    vector_1.m128_i32[3] = -1090519040;
    vector_2.m128_i32[0] = 1056964608;
    vector_2.m128_i32[1] = 1056964608;
    vector_2.m128_i32[2] = 1056964608;
    vector_2.m128_i32[3] = 1056964608;
    for (result = 0; result != 3; ++result)
        AT(uint8, arg_2, result) =
            (int)(float)((float)(*(float *)(arg_1 + 4 * result) * 127.0) +
                         v_blendvps(vector_2, vector_1, v_cmpltss((Vec128) * (uint32 *)(arg_1 + 4 * result), (Vec128)0LL)).m128_f32[0]);
    return result;
}

// Packs a small vector into 16-bit millimetres, failing beyond 32.
int64 pack_vector_millimetres(int64 arg_1, int64 arg_2) {
    int64 value_1, result;
    Vec128 vector_1, vector_2, vector_3;

    value_1 = 0;
    result = 1;
    vector_1.m128_i32[0] = -1090519040;
    vector_1.m128_i32[1] = -1090519040;
    vector_1.m128_i32[2] = -1090519040;
    vector_1.m128_i32[3] = -1090519040;
    vector_2.m128_i32[0] = 1056964608;
    vector_2.m128_i32[1] = 1056964608;
    vector_2.m128_i32[2] = 1056964608;
    vector_2.m128_i32[3] = 1056964608;
    while (value_1 != 3) {
        vector_3 = (Vec128) * (uint32 *)(arg_1 + 4 * value_1);
        if (AS_FLOAT(vector_3.m128_i32[0] & 0x7FFFFFFF) >= 32.0)
            return 0;
        *(uint16 *)(arg_2 + 2 * value_1++) = (int)(float)((float)(vector_3.m128_f32[0] * 1000.0) +
                                                          v_blendvps(vector_2, vector_1, v_cmpltss(vector_3, (Vec128)0LL)).m128_f32[0]);
    }
    return result;
}

// Unpacks a byte vector and normalises it if near unit length.
int64 unpack_vector_int8(int64 arg_1, int64 text) {
    int64 i;
    float length_via_dot;

    for (i = 0; i != 3; ++i)
        *(float *)(text + 4 * i) = (float)AT(char, arg_1, i) / 127.0;
    length_via_dot = get_length_via_dot(text);
    if (length_via_dot <= 0.89999998 || length_via_dot >= 1.1)
        return 0;
    else
        return normalize_vector(text);
}

// Probably: passes its arguments and a 16-byte value on to a helper.
int64 forward_with_vector(int64 arg_1, int arg_2, uint128 *pointer_1, int arg_3, int arg_4, int arg_5) {
    int64 result;

    LOW8(result) = freeze_entity_once(*(int64 *)&arg_2, *(int64 *)&arg_2, pointer_1, *(int64 *)&arg_3);
    return result;
}

// Picks a random unit vector.
int64 random_direction_2d(float *pointer_1, float *pointer_2) {
    int value_1;
    int64 result;
    float amount_1, amount_2, amount_3, random_below;

    *pointer_1 = 1.0;
    *pointer_2 = 0.0;
    value_1 = 9;
    while (--value_1) {
        random_below = (float)(uint32)get_random_below_1049e0(0xC9u) + -100.0;
        result = (uint32)get_random_below_1049e0(0xC9u);
        amount_1 = (float)(uint32)result + -100.0;
        amount_2 = (float)(random_below * random_below) + (float)(amount_1 * amount_1);
        if (amount_2 > 100.0 && amount_2 <= 10000.0) {
            amount_3 = sqrtf(amount_2);
            *pointer_1 = random_below / amount_3;
            *pointer_2 = amount_1 / amount_3;
            return result;
        }
    }
    return result;
}

// Multiplies a 3D vector by a factor.
void scale_vector_in_place(float *pointer_1, float amount_1) {
    Vec128 vector_1;

    vector_1.m128_f32[0] = amount_1;
    vector_1.m128_f32[1] = amount_1;
    vector_1.m128_f32[2] = amount_1;
    vector_1.m128_f32[3] = amount_1;
    *(uint64 *)pointer_1 = v_mulps(vector_1, (Vec128) * (uint64 *)pointer_1).m128_u64[0];
    pointer_1[2] = amount_1 * pointer_1[2];
}

// Normalises a three value vector if it is long enough.
int64 normalize_vector_16d80d(int64 text) {
    float amount_1;
    int64 result, value_1;

    amount_1 = sqrtf(dot_product_3d((float *)text, (float *)text));
    result = 0;
    if (amount_1 > 0.001) {
        value_1 = 0;
        result = 1;
        while (value_1 != 3) {
            *(float *)(text + 4 * value_1) = *(float *)(text + 4 * value_1) / amount_1;
            ++value_1;
        }
    }
    return result;
}

// Writes the cross product of two vectors.
void cross_product_16d853(int64 arg_1, int64 arg_2, int64 arg_3) {
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6;
    float amount_1;

    vector_1 = (Vec128)AT(uint64, arg_1, 4);
    vector_2 = (Vec128)AT(uint64, arg_2, 4);
    vector_4.m128_i32[0] = HIGH32(AT(uint64, arg_1, 4));
    *(uint64 *)((char *)vector_4.m128_u64 + 4) = JOIN64(vector_1.m128_u32[3], vector_4.m128_u32[0]);
    vector_4.m128_i32[3] = vector_1.m128_i32[3];
    vector_3 = vector_4;
    vector_6.m128_i32[0] = HIGH32(AT(uint64, arg_2, 4));
    *(uint64 *)((char *)vector_6.m128_u64 + 4) = JOIN64(vector_2.m128_u32[3], vector_6.m128_u32[0]);
    vector_6.m128_i32[3] = vector_2.m128_i32[3];
    vector_5 = vector_6;
    vector_3.m128_i32[1] = *(uint32 *)arg_1;
    vector_5.m128_i32[1] = *(uint32 *)arg_2;
    amount_1 = (float)(*(float *)arg_1 * vector_2.m128_f32[0]) - (float)(vector_1.m128_f32[0] * *(float *)arg_2);
    *(uint64 *)arg_3 = v_fmsub213ps(vector_5, vector_1, v_mulps(vector_3, vector_2)).m128_u64[0];
    AT(float, arg_3, 8) = amount_1;
}

// Normalises a three value vector.
double normalize_path_vector(float *pointer_1) {
    double result;
    float amount_1;
    int64 i;

    *(uint64 *)&result = *((uint32 *)pointer_1 + 2);
    amount_1 = sqrtf((float)(*(float *)&result * *(float *)&result) +
                     (float)((float)(*pointer_1 * *pointer_1) + (float)(pointer_1[1] * pointer_1[1])));
    *(float *)&result = amount_1;
    if (amount_1 > 0.000001) {
        for (i = 0; i != 3; ++i)
            pointer_1[i] = pointer_1[i] / amount_1;
    }
    return result;
}

// Normalises a three value vector.
double normalize_drone_vector(int64 arg_1) {
    double result;
    float amount_1;
    int64 i;

    amount_1 = sqrtf(dot_product_18378e((float *)arg_1, (float *)arg_1));
    *(float *)&result = amount_1;
    if (amount_1 > 0.000001) {
        for (i = 0; i != 3; ++i)
            *(float *)(arg_1 + 4 * i) = *(float *)(arg_1 + 4 * i) / amount_1;
    }
    return result;
}

// Returns the dot product of two vectors.
float dot_product_18378e(float *pointer_1, float *pointer_2) {
    return (float)(pointer_1[2] * pointer_2[2]) + (float)((float)(*pointer_1 * *pointer_2) + (float)(pointer_1[1] * pointer_2[1]));
}

// Writes the cross product of two vectors.
int64 cross_product_drone(int64 arg_1, int64 arg_2, int64 arg_3) {
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6;
    float amount_1;
    int64 result;

    vector_1 = (Vec128)AT(uint64, arg_2, 4);
    vector_2 = (Vec128)AT(uint64, arg_3, 4);
    vector_4.m128_i32[0] = HIGH32(AT(uint64, arg_2, 4));
    *(uint64 *)((char *)vector_4.m128_u64 + 4) = JOIN64(vector_1.m128_u32[3], vector_4.m128_u32[0]);
    vector_4.m128_i32[3] = vector_1.m128_i32[3];
    vector_3 = vector_4;
    vector_6.m128_i32[0] = HIGH32(AT(uint64, arg_3, 4));
    *(uint64 *)((char *)vector_6.m128_u64 + 4) = JOIN64(vector_2.m128_u32[3], vector_6.m128_u32[0]);
    vector_6.m128_i32[3] = vector_2.m128_i32[3];
    vector_5 = vector_6;
    vector_3.m128_i32[1] = *(uint32 *)arg_2;
    vector_5.m128_i32[1] = *(uint32 *)arg_3;
    amount_1 = (float)(*(float *)arg_2 * vector_2.m128_f32[0]) - (float)(vector_1.m128_f32[0] * *(float *)arg_3);
    *(uint64 *)arg_1 = v_fmsub213ps(vector_5, vector_1, v_mulps(vector_3, vector_2)).m128_u64[0];
    AT(float, arg_1, 8) = amount_1;
    return result;
}

// Returns the distance between two 3D points.
float get_vector_distance(int64 arg_1, int64 model_hash) {
    float amount_1, amount_2;
    int64 i;

    amount_1 = 0.0;
    for (i = 0; i != 3; ++i) {
        amount_2 = *(float *)(arg_1 + 4 * i) - *(float *)(model_hash + 4 * i);
        amount_1 = (float)(amount_2 * amount_2) + amount_1;
    }
    return sqrtf(amount_1);
}

// Normalizes a 3D vector, using a fallback vector when it is near zero.
int64 normalize_vector_192282(float *entity_position, int64 arg_1) {
    int64 result;
    float amount_1, amount_2;

    result = 0;
    amount_1 = sqrtf((float)(entity_position[2] * entity_position[2]) +
                     (float)((float)(*entity_position * *entity_position) + (float)(entity_position[1] * entity_position[1])));
    while (result != 3) {
        if (amount_1 <= 0.0000099999997)
            amount_2 = *(float *)(arg_1 + 4 * result);
        else
            amount_2 = entity_position[result] / amount_1;
        entity_position[result++] = amount_2;
    }
    return result;
}

// Computes the cross product of two 3D vectors.
void cross_product_1923da(float *pointer_1, float *pointer_2, float *pointer_3) {
    *pointer_3 = (float)(pointer_1[1] * pointer_2[2]) - (float)(pointer_1[2] * pointer_2[1]);
    pointer_3[1] = (float)(pointer_1[2] * *pointer_2) - (float)(*pointer_1 * pointer_2[2]);
    pointer_3[2] = (float)(*pointer_1 * pointer_2[1]) - (float)(pointer_1[1] * *pointer_2);
}

// Computes a plus b times a scalar.
int64 add_scaled_vector(int64 entity_position, int64 entity_position_2, int64 model_hash, float amount_1) {
    int64 result;

    for (result = 0; result != 3; ++result)
        *(float *)(model_hash + 4 * result) =
            (float)(amount_1 * *(float *)(entity_position_2 + 4 * result)) + *(float *)(entity_position + 4 * result);
    return result;
}

extern _UNKNOWN _CF;

// Compares two four float vectors for equality.
// clang-format off
int64  are_vectors_equal(double amount_1, double amount_2, double amount_3, double amount_4)
{
  __asm
  {
    vmovlhps xmm0, xmm0, xmm1
    vmovlhps xmm1, xmm2, xmm3
  }
  __asm
  {
    vcmpeqps xmm0, xmm0, xmm1
    vpcmpeqd xmm1, xmm1, xmm1
    vtestps xmm0, xmm1
  }
  return _CF;
}
// clang-format on

// ============================================================================
//  Quaternions And Matrices
// ============================================================================

// Combines two quaternion rotations.
void multiply_quaternions(vec_f4 normalize_vector4_2_in, vec_f4 normalize_vector4_3_in) {
    Vec128 normalize_vector4_2 = {.f4 = normalize_vector4_2_in};
    Vec128 normalize_vector4_3 = {.f4 = normalize_vector4_3_in};
    v_addps((Vec128)cross_product(AS(vec_f4, normalize_vector4_2), AS(vec_f4, normalize_vector4_3)),
            v_fmadd231ps(v_mulps(normalize_vector4_2, v_shufps(normalize_vector4_3, normalize_vector4_3, 255)), normalize_vector4_3,
                         v_shufps(normalize_vector4_2, normalize_vector4_2, 255)));
    dot_product_4d(AS(vec_f4, v_mulps(normalize_vector4_2, (Vec128)block_240d20)), AS(vec_f4, normalize_vector4_3));
}

// Rotates a vector by a quaternion.
vec_f4 rotate_vector_by_quaternion(vec_f4 vector_1_in, vec_f4 vector_2_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2 = {.f4 = vector_2_in};
    Vec128 vector_3, vector_4, vector_5, vector_6;

    vector_5 = vector_1;
    *(double *)vector_1.m128_u64 = ((int128 (*)())cross_product)();
    vector_3 = v_addps(vector_1, vector_1);
    vector_4 = vector_5;
    vector_6 = v_fmadd213ps(v_shufps(vector_4, vector_4, 255), vector_3, vector_2);
    *(double *)vector_4.m128_u64 = ((int128 (*)())cross_product)();
    return AS(vec_f4, v_addps(vector_4, vector_6));
}

// Blends between two rotations along the shortest way.
double slerp_quaternions(vec_f4 vector_1_in, vec_f4 multiply_quaternions_2_in, vec_f4 vector_2_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 multiply_quaternions_2 = {.f4 = multiply_quaternions_2_in};
    Vec128 vector_2 = {.f4 = vector_2_in};
    float dot_product_4d_2, dot_product_4d_3;
    int128 wide_1;
    Vec128 multiply_quaternions_3, vector_3, vector_4, multiply_quaternions_4, vector_5, vector_6, multiply_quaternions_5;
    uint32 i;

    vector_6 = vector_1;
    dot_product_4d_2 = dot_product_4d(AS(vec_f4, *(double *)vector_1.m128_u64), AS(vec_f4, *(double *)multiply_quaternions_2.m128_u64));
    LOW32(wide_1) = 0x80000000;
    DWORD1(wide_1) = 0x80000000;
    DWORD2(wide_1) = 0x80000000;
    HIGH32(wide_1) = 0x80000000;
    if (AS_FLOAT(LOW32(dot_product_4d_2) ^ 0x80000000) > dot_product_4d_2)
        multiply_quaternions_3 = (Vec128)(*(uint128 *)&multiply_quaternions_2 ^ wide_1);
    else
        multiply_quaternions_3 = multiply_quaternions_2;
    dot_product_4d_3 = maxf(AS_FLOAT(LOW32(dot_product_4d_2) ^ 0x80000000), dot_product_4d_2);
    for (i = 0; dot_product_4d_3 < 0.94999999 && i < 3; ++i) {
        vector_3 = v_addps(multiply_quaternions_3, vector_6);
        multiply_quaternions_5 = multiply_quaternions_3;
        *(double *)vector_3.m128_u64 = AS(double, normalize_vector4(AS(vec_f4, *(double *)vector_3.m128_u64)));
        vector_4 = vector_2;
        multiply_quaternions_4 = vector_3;
        if ((float)(vector_2.m128_f32[0] + vector_2.m128_f32[0]) >= 1.0) {
            multiply_quaternions_4 = multiply_quaternions_5;
            vector_6 = vector_3;
        }
        vector_4.m128_f32[0] = vector_2.m128_f32[0] + vector_2.m128_f32[0];
        vector_2 = v_blendvps(vector_4, vector_4, v_cmpnless((Vec128)0x3F800000u, vector_4));
        dot_product_4d_3 = dot_product_4d(AS(vec_f4, *(double *)vector_6.m128_u64), AS(vec_f4, *(double *)multiply_quaternions_4.m128_u64));
        multiply_quaternions_3 = multiply_quaternions_4;
    }
    vector_5.m128_i32[0] = vector_2.m128_i32[0];
    vector_5.m128_i32[1] = vector_2.m128_i32[0];
    vector_5.m128_i32[2] = vector_2.m128_i32[0];
    vector_5.m128_i32[3] = vector_2.m128_i32[0];
    return AS(double, normalize_vector4(
                          AS(vec_f4, *(double *)v_fmadd213ps(v_subps(multiply_quaternions_3, vector_6), vector_5, vector_6).m128_u64)));
}

// Builds a rotation from a forward and an up direction.
int64 make_quaternion_from_axes(double amount_1, double normalize_vector4_2) {
    double rotate_vector, rotation_between_vectors, multiply_quaternions_2, rotation_between_vectors_2;
    bool dot_product_4d_2;
    int64 result;
    float amount_2;

    rotation_between_vectors_2 = AS(double, ((vec_f4 (*)())get_rotation_between_vectors)(AS(vec_f4, 1.0), amount_1));
    rotate_vector = AS(double, ((vec_f4 (*)())rotate_vector_by_quaternion)(AS(vec_f4, rotation_between_vectors_2), AS(vec_f4, 0.0)));
    amount_2 = *(float *)&rotate_vector;
    dot_product_4d_2 = ((float (*)())dot_product_4d)(AS(vec_f4, rotate_vector), AS(vec_f4, normalize_vector4_2)) <= -0.99989998;
    rotation_between_vectors = amount_1;
    if (!dot_product_4d_2)
        rotation_between_vectors = AS(double, ((vec_f4 (*)())get_rotation_between_vectors)(AS(vec_f4, amount_2), normalize_vector4_2));
    multiply_quaternions_2 =
        AS(double, ((double (*)())multiply_quaternions)(AS(vec_f4, rotation_between_vectors), AS(vec_f4, rotation_between_vectors_2)));
    normalize_vector4(AS(vec_f4, multiply_quaternions_2));
    return result;
}

// Turns a matrix into position and Euler angles in degrees.
void decompose_matrix_to_transform(int64 text, uint64 arg_1, int64 arg_2, float *pointer_1) {
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7;
    int64 value_1, value_2, text_2, value_6;
    float amount_1, amount_2, dot_product_3d_2, dot_product_3d_3, amount_3, dot_product_3d_4, amount_4, amount_5, amount_6, amount_7,
        amount_8;
    uint64 i, value_5;
    int32 value_3;
    bool value_4;
    double atan2_approx_2;
    int128 wide_1;
    uint32 *pointer_2;
    float *pointer_3;
    float *pointer_4;
    float *pointer_5;
    uint32 buffer_1[5];
    float *pointer_6;

    vector_1 = (Vec128)AT(uint64, text, 48);
    vector_2 = (Vec128)AT(uint64, arg_1, 48);
    pointer_2 = buffer_1;
    value_1 = 0;
    value_2 = 0;
    pointer_6 = pointer_1;
    *(uint64 *)&wide_1 = arg_2;
    text_2 = text;
    vector_7.m128_u64[0] = arg_1;
    value_5 = v_subps(vector_1, vector_2).m128_u64[0];
    amount_6 = AT(float, text, 56) - AT(float, arg_1, 56);
    while (value_1 != 3) {
        pointer_3 = (float *)(vector_7.m128_u64[0] + 16 * value_1);
        amount_1 = sqrtf(dot_product_3d_106b1c(pointer_3, pointer_3));
        amount_2 = 0.0;
        amount_8 = amount_1;
        if (amount_1 > 0.000099999997) {
            dot_product_3d_2 = dot_product_3d_106b1c((float *)&value_5, pointer_3);
            amount_2 = dot_product_3d_2 / amount_8;
        }
        pointer_4 = (float *)text_2;
        value_6 = value_1;
        *(float *)(wide_1 + 4 * value_1) = amount_2;
        for (i = 0; i != 36; i += 12LL) {
            dot_product_3d_3 = dot_product_3d_106b1c(pointer_4, pointer_4);
            if (amount_8 <= 0.000099999997 || (amount_3 = sqrtf(dot_product_3d_3), amount_3 <= 0.000099999997)) {
                amount_4 = 1.0;
                if (value_2 != i)
                    amount_4 = 0.0;
            } else {
                vector_6.m128_f32[0] = amount_3;
                dot_product_3d_4 = dot_product_3d_106b1c(pointer_4, pointer_3);
                amount_4 = dot_product_3d_4 / (float)(vector_6.m128_f32[0] * amount_8);
            }
            *(float *)&pointer_2[i / 4] = amount_4;
            pointer_4 += 4;
        }
        ++pointer_2;
        value_2 += 12;
        value_1 = value_6 + 1;
    }
    vector_3 = (Vec128)LOW32(amount_7);
    LOW32(value_6) = buffer_1[4];
    wide_1 = buffer_1[3];
    amount_8 = sqrtf((float)(*(float *)&wide_1 * *(float *)&wide_1) + (float)(*(float *)&value_6 * *(float *)&value_6));
    *(double *)vector_3.m128_u64 = ((long (*)())atan2_approx)(amount_7);
    vector_6 = vector_3;
    vector_4.m128_i32[0] = 0x80000000;
    vector_4.m128_i32[1] = 0x80000000;
    vector_4.m128_i32[2] = 0x80000000;
    vector_4.m128_i32[3] = 0x80000000;
    vector_7 = vector_4;
    *(double *)vector_3.m128_u64 = ((long (*)())atan2_approx)(AS_FLOAT(buffer_1[2] ^ 0x80000000));
    pointer_5 = pointer_6;
    value_3 = vector_3.m128_i32[0];
    vector_5 = vector_6;
    vector_5.m128_i32[1] = value_3;
    vector_4.m128_i32[0] = 1113927393;
    vector_4.m128_i32[1] = 1113927393;
    vector_4.m128_i32[2] = 1113927393;
    vector_4.m128_i32[3] = 1113927393;
    value_4 = amount_8 <= 0.001;
    *(uint64 *)pointer_6 = v_mulps(vector_5, vector_4).m128_u64[0];
    if (value_4)
        amount_5 = *(float *)&buffer_1[1];
    else
        LOW32(amount_5) = vector_7.m128_i32[0] ^ wide_1;
    atan2_approx_2 = ((long (*)())atan2_approx)(amount_5);
    pointer_5[2] = *(float *)&atan2_approx_2 * 57.29578;
}

// Turns orientation axes into a normalized quaternion.
void convert_axes_to_quaternion(int64 arg_1, float *pointer_1, float *pointer_2, Vec128 *pointer_3) {
    float amount_1, amount_2, amount_3, amount_4, amount_5, amount_6, amount_7, amount_8, amount_9, amount_10, amount_11, amount_12;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_12,
        vector_13, vector_14;
    Vec128 vector_15, vector_16, vector_17, vector_18, vector_19, vector_20, vector_21, vector_22, vector_23, vector_24, vector_25;
    uint64 value_1, value_2;

    amount_1 = *(float *)arg_1;
    amount_2 = pointer_1[1];
    vector_1 = (Vec128) * ((uint32 *)pointer_2 + 2);
    vector_2.m128_u64[0] = *(uint32 *)pointer_1;
    vector_3 = (Vec128) * (uint64 *)pointer_2;
    vector_4 = (Vec128)AT(uint64, arg_1, 4);
    vector_5 = (Vec128) * ((uint32 *)pointer_1 + 2);
    vector_6 = vector_1;
    vector_6.m128_f32[0] = vector_1.m128_f32[0] + (float)(*(float *)arg_1 + amount_2);
    if (vector_6.m128_f32[0] <= 0.0) {
        amount_3 = pointer_2[1];
        amount_4 = AT(float, arg_1, 8);
        if (amount_1 <= amount_2 || amount_1 <= vector_1.m128_f32[0]) {
            if (amount_2 <= vector_1.m128_f32[0]) {
                vector_1.m128_f32[0] = vector_1.m128_f32[0] + 1.0;
                *(float *)&value_2 = vector_3.m128_f32[0] + amount_4;
                *((float *)&value_2 + 1) = amount_3 + vector_5.m128_f32[0];
                amount_7 = vector_1.m128_f32[0] - amount_1;
                vector_19 = vector_1;
                amount_8 = sqrtf(amount_7 - amount_2);
                amount_9 = vector_4.m128_f32[0] - vector_2.m128_f32[0];
                vector_20.m128_u64[0] = value_2;
                vector_20.m128_f32[3] = amount_9;
                vector_20.m128_i32[2] = 0;
                vector_19.m128_f32[0] = amount_8 + amount_8;
                vector_21 = v_blendps(vector_19, (Vec128)(*(int128 *)0x241190LL), 14);
                vector_22 = v_shufps(vector_21, vector_21, 16);
                vector_23.m128_u64[0] = vector_21.m128_u64[0];
                vector_23.m128_u64[1] = vector_21.m128_u64[0];
                vector_14 = v_blendps(v_divps(vector_20, vector_22), v_mulps(vector_23, vector_22), 4);
            } else {
                amount_6 = sqrtf((float)((float)(amount_2 + 1.0) - amount_1) - vector_1.m128_f32[0]);
                vector_2.m128_f32[0] = vector_2.m128_f32[0] + vector_4.m128_f32[0];
                vector_2.m128_f32[2] = amount_3 + vector_5.m128_f32[0];
                vector_2.m128_f32[3] = vector_3.m128_f32[0] - amount_4;
                vector_17.m128_f32[0] = amount_6 + amount_6;
                vector_17.m128_f32[1] = amount_6 + amount_6;
                vector_17.m128_f32[2] = amount_6 + amount_6;
                vector_17.m128_f32[3] = amount_6 + amount_6;
                vector_18 = v_divps(vector_2, vector_17);
                vector_17.m128_f32[0] = (float)(amount_6 + amount_6) * 0.25;
                vector_17.m128_f32[1] = vector_17.m128_f32[0];
                vector_17.m128_f32[2] = vector_17.m128_f32[0];
                vector_17.m128_f32[3] = vector_17.m128_f32[0];
                vector_14 = v_blendps(vector_18, vector_17, 2);
            }
        } else {
            amount_5 = sqrtf((float)((float)(amount_1 + 1.0) - amount_2) - vector_1.m128_f32[0]);
            vector_15.m128_f32[0] = vector_2.m128_f32[0] + vector_4.m128_f32[0];
            vector_15.m128_i32[1] = vector_15.m128_i32[0];
            vector_15.m128_f32[2] = vector_3.m128_f32[0] + amount_4;
            vector_15.m128_f32[3] = vector_5.m128_f32[0] - amount_3;
            vector_16.m128_f32[0] = amount_5 + amount_5;
            vector_16.m128_f32[1] = amount_5 + amount_5;
            vector_16.m128_f32[2] = amount_5 + amount_5;
            vector_16.m128_f32[3] = amount_5 + amount_5;
            vector_14 = v_divps(vector_15, vector_16);
            vector_14.m128_f32[0] = (float)(amount_5 + amount_5) * 0.25;
        }
    } else {
        vector_7 = v_unpcklps(vector_5, vector_3);
        HIGH32(value_1) = HIGH32(AT(uint64, arg_1, 4));
        LOW32(value_1) = HIGH32(*(uint64 *)pointer_2);
        vector_8 = v_movlhps(vector_7, vector_4);
        vector_6.m128_i32[0] = sqrtf(vector_6.m128_f32[0] + 1.0);
        vector_9 = (Vec128)value_1;
        vector_9.m128_f32[2] = *pointer_1;
        vector_10 = vector_6;
        vector_10.m128_f32[0] = vector_6.m128_f32[0] + vector_6.m128_f32[0];
        vector_11 = v_blendps(vector_10, (Vec128)(*(int128 *)0x241190LL), 14);
        vector_12 = vector_8;
        vector_12.m128_i32[3] = vector_6.m128_i32[0];
        vector_13 = v_shufps(vector_11, vector_11, 64);
        vector_14 = v_blendps(v_divps(v_subps(vector_8, vector_9), vector_13), v_mulps(v_addps(vector_12, vector_12), vector_13), 8);
    }
    amount_10 = *(float *)v_shufpd((Vec128)vector_14, (Vec128)vector_14, 1).m128d_f64;
    amount_11 = v_shufps(vector_14, vector_14, 255).m128_f32[0];
    amount_12 = (float)(amount_11 * amount_11) +
                (float)((float)(amount_10 * amount_10) + (float)((float)(vector_14.m128_f32[0] * vector_14.m128_f32[0]) +
                                                                 AS_FLOAT(v_mulps(vector_14, vector_14).m128_i32[1])));
    if (amount_12 > 0.0) {
        vector_25.m128_i32[0] = sqrtf(amount_12);
        vector_25.m128_i32[1] = vector_25.m128_i32[0];
        vector_25.m128_i32[2] = vector_25.m128_i32[0];
        vector_25.m128_i32[3] = vector_25.m128_i32[0];
        vector_24 = v_divps(vector_14, vector_25);
    } else {
        vector_24 = (Vec128)block_2414b0;
    }
    *pointer_3 = vector_24;
}

// Builds an entity matrix with sector position from a position and quaternion.
int build_world_matrix(uint128 *pointer_1, float *pointer_2, uint64 *normalize_vector4_2, int64 text) {
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8;
    float amount_1;
    int128 wide_1, wide_2, wide_3;
    Vec128 vector_9;
    int result;

    vector_1.m128_i32[0] = *((uint32 *)normalize_vector4_2 + 2);
    vector_1.m128_i32[1] = vector_1.m128_i32[0];
    vector_1.m128_i32[2] = vector_1.m128_i32[0];
    vector_1.m128_i32[3] = vector_1.m128_i32[0];
    amount_1 = *((float *)normalize_vector4_2 + 3);
    vector_2 = (Vec128)*normalize_vector4_2;
    wide_1 = pointer_1[5];
    wide_2 = pointer_1[6];
    wide_3 = pointer_1[7];
    vector_3.m128_i32[0] = HIGH32(*normalize_vector4_2);
    *(uint64 *)((char *)vector_3.m128_u64 + 4) = JOIN64(vector_2.m128_u32[3], vector_3.m128_u32[0]);
    vector_3.m128_i32[3] = vector_2.m128_i32[3];
    *(uint128 *)text = pointer_1[4];
    AT(uint128, text, 16) = wide_1;
    AT(uint128, text, 32) = wide_2;
    AT(uint128, text, 48) = wide_3;
    vector_4 = vector_3;
    vector_4.m128_f32[0] = vector_3.m128_f32[0] * amount_1;
    *(float *)text = (float)(-2.0 * (float)((float)(vector_3.m128_f32[0] * vector_3.m128_f32[0]) +
                                            (float)(vector_1.m128_f32[0] * vector_1.m128_f32[0]))) +
                     1.0;
    AT(float, text, 4) = (float)((float)(vector_2.m128_f32[0] * vector_3.m128_f32[0]) + (float)(vector_1.m128_f32[0] * amount_1)) +
                         (float)((float)(vector_2.m128_f32[0] * vector_3.m128_f32[0]) + (float)(vector_1.m128_f32[0] * amount_1));
    vector_5 = vector_4;
    vector_5.m128_f32[1] = -(float)(vector_2.m128_f32[0] * amount_1);
    vector_6 = v_fmadd231ps(vector_5, vector_2, vector_1);
    AT(float, text, 8) = (float)((float)(vector_2.m128_f32[0] * vector_1.m128_f32[0]) - (float)(vector_3.m128_f32[0] * amount_1)) +
                         (float)((float)(vector_2.m128_f32[0] * vector_1.m128_f32[0]) - (float)(vector_3.m128_f32[0] * amount_1));
    AT(float, text, 16) = (float)((float)(vector_2.m128_f32[0] * vector_3.m128_f32[0]) - (float)(vector_1.m128_f32[0] * amount_1)) +
                          (float)((float)(vector_2.m128_f32[0] * vector_3.m128_f32[0]) - (float)(vector_1.m128_f32[0] * amount_1));
    AT(float, text, 20) = (float)(-2.0 * (float)((float)(vector_2.m128_f32[0] * vector_2.m128_f32[0]) +
                                                 (float)(vector_1.m128_f32[0] * vector_1.m128_f32[0]))) +
                          1.0;
    AT(float, text, 24) = (float)((float)(vector_3.m128_f32[0] * vector_1.m128_f32[0]) + (float)(vector_2.m128_f32[0] * amount_1)) +
                          (float)((float)(vector_3.m128_f32[0] * vector_1.m128_f32[0]) + (float)(vector_2.m128_f32[0] * amount_1));
    AT(uint64, text, 32) = v_addps(vector_6, vector_6).m128_u64[0];
    AT(float, text, 40) = (float)(-2.0 * (float)((float)(vector_2.m128_f32[0] * vector_2.m128_f32[0]) +
                                                 (float)(vector_3.m128_f32[0] * vector_3.m128_f32[0]))) +
                          1.0;
    vector_7.m128_i32[0] = 1023410176;
    vector_7.m128_i32[1] = 1023410176;
    vector_7.m128_i32[2] = 1023410176;
    vector_7.m128_i32[3] = 1023410176;
    vector_8 = (Vec128) * (uint64 *)pointer_2;
    vector_9 = (Vec128)v_cvttps2dq(v_mulps(vector_8, vector_7));
    result = vector_9.m128i_i16[2];
    AT(float, text, 48) = (float)(-32.0 * (float)vector_9.m128i_i16[0]) + vector_8.m128_f32[0];
    AT(float, text, 52) = (float)(-32.0 * (float)vector_9.m128i_i16[2]) + pointer_2[1];
    AT(float, text, 56) = pointer_2[2];
    AT(uint32, text, 60) = v_pshuflw(vector_9, 232).m128i_u32[0];
    return result;
}

// Multiplies a vector by a 3x3 matrix.
int64 transform_by_matrix(int64 text, float *pointer_1, int64 arg_1) {
    int64 result;

    for (result = 0; result != 3; ++result)
        *(float *)(arg_1 + 4 * result) =
            (float)(pointer_1[2] * *(float *)(text + 4 * result + 24)) +
            (float)((float)(*pointer_1 * *(float *)(text + 4 * result)) + (float)(pointer_1[1] * *(float *)(text + 4 * result + 12)));
    return result;
}

// Projects a world vector onto a matrix's three axes.
int64 rotate_into_local_space(int64 text, float *pointer_1, int64 text_2) {
    int64 result;
    float amount_1;
    float *pointer_2;

    pointer_2 = (float *)(text + 8);
    for (result = 0; result != 3; ++result) {
        amount_1 =
            (float)(pointer_1[2] * *pointer_2) + (float)((float)(*pointer_1 * *(pointer_2 - 2)) + (float)(pointer_1[1] * *(pointer_2 - 1)));
        pointer_2 += 3;
        *(float *)(text_2 + 4 * result) = amount_1;
    }
    return result;
}

// Converts a world point into an entity's local space.
int64 world_to_local_point(int64 text, float *pointer_1, int64 text_2) {
    uint64 value_1;
    float amount_1;

    value_1 = v_subps((Vec128) * (uint64 *)pointer_1, (Vec128)AT(uint64, text, 36)).m128_u64[0];
    amount_1 = pointer_1[2] - AT(float, text, 44);
    return rotate_into_local_space(text, (float *)&value_1, text_2);
}

// Multiplies two quaternions.
void multiply_quaternions_14bd50(int64 text, Vec128 *pointer_1, Vec128 *pointer_2) {
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7;
    int128 wide_1;

    vector_1 = (Vec128)AT(uint64, text, 4);
    LOW32(wide_1) = 0x80000000;
    DWORD1(wide_1) = 0x80000000;
    DWORD2(wide_1) = 0x80000000;
    HIGH32(wide_1) = 0x80000000;
    vector_2.m128_i32[0] = *(uint32 *)text;
    vector_2.m128_i32[1] = *(uint32 *)text;
    vector_2.m128_i32[2] = *(uint32 *)text;
    vector_2.m128_i32[3] = *(uint32 *)text;
    vector_3.m128_i32[0] = AT(uint32, text, 12);
    vector_3.m128_i32[1] = vector_3.m128_i32[0];
    vector_3.m128_i32[2] = vector_3.m128_i32[0];
    vector_3.m128_i32[3] = vector_3.m128_i32[0];
    vector_4 = (Vec128)(*(uint128 *)&vector_1 ^ wide_1);
    vector_5 = v_blendps((Vec128)(*(uint128 *)pointer_1 ^ wide_1), *pointer_1, 10);
    vector_6 = v_fmadd213ps(vector_3, *pointer_1, v_mulps(vector_2, v_shufps(vector_5, vector_5, 27)));
    vector_7 = v_shufps(vector_1, vector_4, 0);
    vector_1.m128_i32[0] = AT(uint32, text, 8) ^ 0x80000000;
    vector_1.m128_i32[1] = HIGH32(AT(uint64, text, 4));
    *pointer_2 =
        v_fmadd213ps(v_shufps((Vec128)vector_1.m128_u64[0], (Vec128)vector_1.m128_u64[0], 20), v_shufps(*pointer_1, *pointer_1, 177),
                     v_fmadd213ps((Vec128)v_shufpd(*(Vec128 *)pointer_1, *(Vec128 *)pointer_1, 1), vector_7, vector_6));
}

// Turns a 2D unit vector by a small amount and renormalises it.
void rotate_vector_2d(float *pointer_1, float amount_1) {
    float amount_2, amount_3, amount_4, amount_5;

    amount_2 = pointer_1[1];
    amount_3 = (float)(*pointer_1 * amount_1) + amount_2;
    amount_4 = *pointer_1 - (float)(amount_2 * amount_1);
    amount_5 = 1.0 / sqrtf((float)(amount_4 * amount_4) + (float)(amount_3 * amount_3));
    *pointer_1 = amount_4 * amount_5;
    pointer_1[1] = amount_3 * amount_5;
}

// Converts a packed vertex with offsets into a world point.
int64 transform_bound_vertex(int64 arg_1, float *pointer_1, float amount_1, float amount_2, float amount_3) {
    float amount_4, amount_5, amount_6, amount_7;
    int64 result;

    amount_4 = AT(float, arg_1, 92) + 1.0;
    amount_5 = amount_1 * amount_4;
    amount_6 = amount_2 * amount_4;
    amount_7 = amount_3 * (float)(AT(float, arg_1, 108) + 1.0);
    *pointer_1 = (float)(amount_7 * AT(float, arg_1, 96)) +
                 (float)((float)(amount_6 * AT(float, arg_1, 80)) +
                         (float)((float)(amount_5 * AT(float, arg_1, 64)) +
                                 (float)((float)(32.0 * (float)AT(int16, arg_1, 124)) + AT(float, arg_1, 112))));
    result = (uint32)AT(int16, arg_1, 126);
    pointer_1[1] =
        (float)(amount_7 * AT(float, arg_1, 100)) +
        (float)((float)(amount_6 * AT(float, arg_1, 84)) +
                (float)((float)(amount_5 * AT(float, arg_1, 68)) + (float)((float)(32.0 * (float)(int)result) + AT(float, arg_1, 116))));
    pointer_1[2] =
        (float)(amount_7 * AT(float, arg_1, 104)) +
        (float)((float)(amount_6 * AT(float, arg_1, 88)) + (float)((float)(amount_5 * AT(float, arg_1, 72)) + AT(float, arg_1, 120)));
    return result;
}

// Builds a half angle rotation vector about one axis.
vec_f4 make_axis_rotation(int32 arg_1, int arg_2) {
    Vec128 vector_1, vector_3;
    Vec128 vector_2;

    vector_1.m128_i32[3] = cos_approx((float)arg_2 * 0.0087266462);
    vector_1.m128_i32[0] = 0;
    vector_1.m128_i32[1] = 0;
    vector_1.m128_i32[2] = 0;
    vector_3 = vector_1;
    vector_1.m128_f32[0] = cos_approx((float)((float)arg_2 * 0.0087266462) + -1.5707963);
    vector_1.m128_i32[1] = vector_1.m128_i32[0];
    vector_1.m128_i32[2] = vector_1.m128_i32[0];
    vector_1.m128_i32[3] = vector_1.m128_i32[0];
    vector_2.m128i_i32[0] = arg_1;
    vector_2.m128i_i32[1] = arg_1;
    vector_2.m128i_i32[2] = arg_1;
    vector_2.m128i_i32[3] = arg_1;
    return AS(vec_f4, v_blendvps(vector_3, vector_1, (Vec128)v_pcmpeqd(vector_2, (Vec128)block_2412c0)));
}

// Applies an angle rotation to a quaternion. Careful: this C does not know where the original gets edx from; the
// ELF uses the exact code.
void rotate_quaternion_about_axis(uint128 *pointer_1, uint128 *pointer_2, double cosine_radians_2) {
    double cosine_radians_3, amount_1;
    uint64 cosine_radians_4;
    Vec128 vector_1, vector_2;
    int128 wide_1;
    int value_1;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    cosine_radians_3 = cosine_radians_2;
    *(double *)&cosine_radians_4 = ((double (*)())cosine_radians)(pointer_1, pointer_2, cosine_radians_2, cosine_radians_2);
    vector_1.m128_i32[0] = cosine_radians_4;
    sine_radians(*(float *)&cosine_radians_3, cosine_radians_3);
    vector_2 = (Vec128) * (uint64 *)pointer_2;
    wide_1 = *(uint128 *)((char *)pointer_2 + 12);
    vector_1.m128_i32[1] = cosine_radians_4;
    vector_1.m128_i32[2] = cosine_radians_4;
    vector_1.m128_i32[3] = cosine_radians_4;
    *pointer_1 = *pointer_2;
    *(uint128 *)((char *)pointer_1 + 12) = wide_1;
    LOW32(cosine_radians_4) = LOW32(cosine_radians_3) ^ 0x80000000;
    HIGH32(cosine_radians_4) = LOW32(cosine_radians_3);
    *(uint64 *)pointer_1 =
        v_fmadd213ps(vector_1, v_shufps(vector_2, vector_2, 225), v_mulps(vector_2, (Vec128)cosine_radians_4)).m128_u64[0];
    if (value_1)
        *(uint64 *)&cosine_radians_3 ^= 0x8000000080000000LL;
    HIGH32(amount_1) = HIGH32(cosine_radians_3);
    *(float *)&amount_1 = *(float *)&cosine_radians_3 + *((float *)pointer_2 + 3);
    wrap_angle_signed(amount_1);
    *((uint32 *)pointer_1 + 3) = LOW32(amount_1);
}

// Builds two axes perpendicular to a direction.
int64 build_perpendicular_axes(int64 entity_position, int64 entity_position_2, int64 arg_1) {
    int64 result, value_1;
    int value_2;

    value_2 = 1065353216;
    value_1 = 0;
    if ((float)(AT(float, entity_position, 8) * AT(float, entity_position, 8)) > 0.89999998) {
        LOW32(value_1) = 1065353216;
        value_2 = 0;
    }
    cross_product_1923da((float *)&value_1, (float *)entity_position, (float *)entity_position_2);
    normalize_vector_192282((float *)entity_position_2, &math_data_27d980);
    cross_product_1923da((float *)entity_position, (float *)entity_position_2, (float *)arg_1);
    return result;
}

// Rescales the three axes of a matrix to given lengths.
int64 scale_matrix_axes_193df3(int64 arg_1, float amount_1, float amount_2) {
    int64 result;
    Vec128 vector_1, vector_2;
    float amount_3, amount_4, amount_5;

    for (result = 0; result != 48; result += 16) {
        vector_1 = (Vec128)AT(uint64, arg_1, result);
        amount_3 = *(float *)(arg_1 + result + 8);
        amount_4 = sqrtf((float)(amount_3 * amount_3) +
                         (float)((float)(vector_1.m128_f32[0] * vector_1.m128_f32[0]) + AS_FLOAT(v_mulps(vector_1, vector_1).m128_i32[1])));
        if (amount_4 > 0.000099999997) {
            amount_5 = amount_2;
            if (result != 32)
                amount_5 = amount_1;
            vector_2.m128_f32[0] = amount_5 / amount_4;
            vector_2.m128_i32[1] = vector_2.m128_i32[0];
            vector_2.m128_i32[2] = vector_2.m128_i32[0];
            vector_2.m128_i32[3] = vector_2.m128_i32[0];
            AT(uint64, arg_1, result) = v_mulps(vector_1, vector_2).m128_u64[0];
            *(float *)(arg_1 + result + 8) = amount_3 * vector_2.m128_f32[0];
        }
    }
    return result;
}

// ============================================================================
//  Distances And Bounds
// ============================================================================

// Returns the distance between two 3D points.
float get_distance_between_points(float *pointer_1, float *pointer_2) {
    float amount_1;

    amount_1 = pointer_1[2] - pointer_2[2];
    return sqrtf((float)(amount_1 * amount_1) +
                 (float)((float)((float)(*pointer_1 - *pointer_2) * (float)(*pointer_1 - *pointer_2)) +
                         (float)((float)(pointer_1[1] - pointer_2[1]) * (float)(pointer_1[1] - pointer_2[1]))));
}

// Returns the squared distance from a point to an entity.
float get_squared_distance_to_entity(int64 typed_pool_entry, float *pointer_1, float *entity_position) {
    float amount_1, amount_2;

    get_entity_coords_2d(typed_pool_entry, entity_position);
    amount_1 = AT(float, typed_pool_entry, 120);
    entity_position[2] = amount_1;
    amount_2 = entity_position[1] - pointer_1[1];
    return (float)((float)(amount_1 - pointer_1[2]) * (float)(amount_1 - pointer_1[2])) +
           (float)((float)((float)(*entity_position - *pointer_1) * (float)(*entity_position - *pointer_1)) + (float)(amount_2 * amount_2));
}

// Tells whether a number lies strictly between minus and plus a limit.
int64 is_within_symmetric_range(vec_f4 vector_1_in, vec_f4 vector_2_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2 = {.f4 = vector_2_in};
    return (uint8) * (uint128 *)&PUT_DOWN(
                         v_cmpltsd((Vec128)(*(uint128 *)&vector_2 ^ JOIN128(0x8000000000000000LL, 0x8000000000000000LL)), vector_1)) &
           (uint8) * (uint128 *)&PUT_DOWN(v_cmpltsd(vector_1, vector_2)) & 1;
}

// Returns the distance between two points.
float get_distance_3d_world(float *pointer_1, float *pointer_2) {
    float amount_1;

    amount_1 = pointer_1[2] - pointer_2[2];
    return sqrtf((float)(amount_1 * amount_1) +
                 (float)((float)((float)(*pointer_1 - *pointer_2) * (float)(*pointer_1 - *pointer_2)) +
                         (float)((float)(pointer_1[1] - pointer_2[1]) * (float)(pointer_1[1] - pointer_2[1]))));
}

// Returns the squared distance between two points.
float get_squared_distance_points(float *pointer_1, float *pointer_2) {
    float amount_1, amount_2;

    amount_1 = pointer_1[1] - pointer_2[1];
    amount_2 = pointer_1[2] - pointer_2[2];
    return (float)(amount_2 * amount_2) +
           (float)((float)((float)(*pointer_1 - *pointer_2) * (float)(*pointer_1 - *pointer_2)) + (float)(amount_1 * amount_1));
}

// Returns the distance between two points.
float get_distance_for_players(float *pointer_1, float *pointer_2) {
    float amount_1;

    amount_1 = pointer_1[2] - pointer_2[2];
    return sqrtf((float)(amount_1 * amount_1) +
                 (float)((float)((float)(*pointer_1 - *pointer_2) * (float)(*pointer_1 - *pointer_2)) +
                         (float)((float)(pointer_1[1] - pointer_2[1]) * (float)(pointer_1[1] - pointer_2[1]))));
}

// Returns the distance between two points.
float get_distance_for_sync(float *pointer_1, float *pointer_2) {
    float amount_1;

    amount_1 = pointer_1[2] - pointer_2[2];
    return sqrtf((float)(amount_1 * amount_1) +
                 (float)((float)((float)(*pointer_1 - *pointer_2) * (float)(*pointer_1 - *pointer_2)) +
                         (float)((float)(pointer_1[1] - pointer_2[1]) * (float)(pointer_1[1] - pointer_2[1]))));
}

// Returns the distance between two points.
float get_distance_for_copies(float *pointer_1, float *pointer_2) {
    float amount_1;

    amount_1 = pointer_1[2] - pointer_2[2];
    return sqrtf((float)(amount_1 * amount_1) +
                 (float)((float)((float)(*pointer_1 - *pointer_2) * (float)(*pointer_1 - *pointer_2)) +
                         (float)((float)(pointer_1[1] - pointer_2[1]) * (float)(pointer_1[1] - pointer_2[1]))));
}

// Returns the distance between two 3D points.
int64 get_distance_between_points_1367d5(float *pointer_1, float *pointer_2) {
    int64 result;
    uint64 value_1;
    float amount_1;

    value_1 = v_subps((Vec128) * (uint64 *)pointer_1, (Vec128) * (uint64 *)pointer_2).m128_u64[0];
    amount_1 = pointer_1[2] - pointer_2[2];
    get_vector_length((float *)&value_1);
    return result;
}

// Adds the offset vector of a bounds struct to a point.
int64 add_bounds_centre_offset(int64 text, int64 arg_1, int64 arg_2) {
    int64 result;

    transform_by_matrix(text, (float *)arg_1, arg_2);
    for (result = 0; result != 3; ++result)
        *(float *)(arg_2 + 4 * result) = *(float *)(text + 4 * result + 36) + *(float *)(arg_2 + 4 * result);
    return result;
}

// Checks a local point lies within a box plus margin.
int64 is_point_inside_bounds(int64 text, int64 arg_1, float amount_1) {
    int64 value_1, result;
    float amount_2, amount_3;

    value_1 = 0;
    while (value_1 != 3) {
        amount_2 = *(float *)(arg_1 + 4 * value_1);
        result = 0;
        if (amount_2 > (float)(*(float *)(text + 4 * value_1 + 48) - amount_1)) {
            amount_3 = amount_1 + *(float *)(text + 4 * value_1++ + 60);
            if (amount_3 > amount_2)
                continue;
        }
        return result;
    }
    return 1;
}

// Returns the distance between two points.
float get_point_distance(float *pointer_1, float *pointer_2) {
    float amount_1;

    amount_1 = pointer_1[2] - pointer_2[2];
    return sqrtf((float)(amount_1 * amount_1) +
                 (float)((float)((float)(*pointer_1 - *pointer_2) * (float)(*pointer_1 - *pointer_2)) +
                         (float)((float)(pointer_1[1] - pointer_2[1]) * (float)(pointer_1[1] - pointer_2[1]))));
}

// Returns how far a box reaches along a direction.
int128 get_box_support_distance(float *pointer_1, int64 arg_1, int64 arg_2, float *pointer_2) {
    int64 value_1, value_2;
    int128 result, wide_1;
    float dot_product_3d_2, amount_1;

    value_1 = 0;
    result = 0u;
    while (value_1 != 3) {
        amount_1 = *(float *)&result;
        dot_product_3d_2 = dot_product_3d_106b1c(pointer_1, pointer_2);
        value_2 = arg_2;
        if (dot_product_3d_2 >= 0.0)
            value_2 = arg_1;
        wide_1 = LOW32(amount_1);
        pointer_1 += 4;
        *(float *)&wide_1 = (float)(dot_product_3d_2 * *(float *)(value_2 + 4 * value_1++)) + amount_1;
        result = wide_1;
    }
    return result;
}

// Checks two points are within a horizontal distance.
int64 is_within_flat_distance(float *pointer_1, float *model_hash, float amount_1) {
    float amount_2;

    amount_2 = pointer_1[1] - model_hash[1];
    return (float)(amount_1 * amount_1) >
           (float)((float)((float)(*pointer_1 - *model_hash) * (float)(*pointer_1 - *model_hash)) + (float)(amount_2 * amount_2));
}

// Returns the 3D distance between two points.
float get_point_distance_1654ff(float *pointer_1, float *pointer_2) {
    float amount_1;

    amount_1 = pointer_1[2] - pointer_2[2];
    return sqrtf((float)(amount_1 * amount_1) +
                 (float)((float)((float)(*pointer_1 - *pointer_2) * (float)(*pointer_1 - *pointer_2)) +
                         (float)((float)(pointer_1[1] - pointer_2[1]) * (float)(pointer_1[1] - pointer_2[1]))));
}

// Returns the squared distance from a point to a line segment.
float get_squared_distance_to_segment(int64 model_hash, int64 text, int64 arg_1) {
    Vec128 vector_1, vector_2;
    int64 value_1, value_2;
    float amount_1, amount_2, amount_3, amount_4, amount_5, result, amount_6, amount_7, amount_8, amount_9;
    int128 wide_1;

    vector_1 = AS(Vec128, 0u);
    value_1 = 0;
    amount_1 = 0.0;
    while (value_1 != 3) {
        amount_2 = *(float *)(arg_1 + 4 * value_1);
        amount_3 = *(float *)(text + 4 * value_1);
        amount_4 = *(float *)(model_hash + 4 * value_1++);
        amount_5 = amount_2 - amount_3;
        amount_1 = (float)(amount_5 * amount_5) + amount_1;
        vector_1.m128_f32[0] = (float)(amount_5 * (float)(amount_4 - amount_3)) + vector_1.m128_f32[0];
    }
    result = 0.0;
    wide_1 = 0u;
    if (amount_1 > 0.0) {
        vector_1.m128_f32[0] = vector_1.m128_f32[0] / amount_1;
        vector_2 = (Vec128)0x3F800000u;
        vector_2.m128_i32[0] = minf(1.0, vector_1.m128_f32[0]);
        LOW32(wide_1) = v_andnps(v_cmpltss(vector_1, (Vec128)0LL), vector_2).m128_u32[0];
    }
    value_2 = 0;
    LOW32(amount_6) = wide_1 ^ 0x80000000;
    while (value_2 != 3) {
        amount_7 = *(float *)(model_hash + 4 * value_2);
        amount_8 = *(float *)(text + 4 * value_2);
        amount_9 = *(float *)(arg_1 + 4 * value_2++);
        result = (float)((float)((float)(amount_6 * (float)(amount_9 - amount_8)) + (float)(amount_7 - amount_8)) *
                         (float)((float)(amount_6 * (float)(amount_9 - amount_8)) + (float)(amount_7 - amount_8))) +
                 result;
    }
    return result;
}

// Returns the squared horizontal distance between two points.
float get_flat_distance_squared(float *pointer_1, float *pointer_2) {
    float amount_1;

    amount_1 = pointer_1[1] - pointer_2[1];
    return (float)((float)(*pointer_1 - *pointer_2) * (float)(*pointer_1 - *pointer_2)) + (float)(amount_1 * amount_1);
}

// Returns the squared distance between two 3D points.
float get_distance_squared(float *pointer_1, float *pointer_2) {
    float amount_1;

    amount_1 = pointer_1[2] - pointer_2[2];
    return (float)(amount_1 * amount_1) + (float)((float)((float)(*pointer_1 - *pointer_2) * (float)(*pointer_1 - *pointer_2)) +
                                                  (float)((float)(pointer_1[1] - pointer_2[1]) * (float)(pointer_1[1] - pointer_2[1])));
}

// ============================================================================
//  Trigonometry
// ============================================================================

// Computes the angle of a vector with a polynomial approximation.
vec_f4 atan2_approx(vec_f4 vector_1_in, vec_f4 vector_2_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2 = {.f4 = vector_2_in};
    int128 wide_1, wide_2;
    Vec128 vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9;
    float amount_1, amount_2, amount_3;

    LOW32(wide_1) = 0x80000000;
    DWORD1(wide_1) = 0x80000000;
    DWORD2(wide_1) = 0x80000000;
    HIGH32(wide_1) = 0x80000000;
    vector_4 = (Vec128)(*(uint128 *)&vector_2 ^ wide_1);
    amount_1 = maxf(AS_FLOAT(vector_1.m128_i32[0] ^ 0x80000000), vector_1.m128_f32[0]);
    vector_3 = (Vec128)(*(uint128 *)&vector_1 ^ wide_1);
    vector_3.m128_f32[0] = amount_1;
    amount_2 = maxf(AS_FLOAT(vector_2.m128_i32[0] ^ 0x80000000), vector_2.m128_f32[0]);
    vector_4.m128_f32[0] = amount_2;
    wide_2 = 0u;
    amount_3 = maxf(amount_2, amount_1);
    if (amount_3 != 0.0) {
        vector_5 = vector_3;
        vector_5.m128_f32[0] = minf(amount_1, amount_2) / amount_3;
        vector_6 = (Vec128)0x3FC90FDBu;
        vector_5.m128_f32[0] =
            vector_5.m128_f32[0] *
            (float)((float)((float)(vector_5.m128_f32[0] * vector_5.m128_f32[0]) *
                            (float)((float)((float)(vector_5.m128_f32[0] * vector_5.m128_f32[0]) *
                                            (float)((float)((float)(vector_5.m128_f32[0] * vector_5.m128_f32[0]) *
                                                            (float)((float)((float)(vector_5.m128_f32[0] * vector_5.m128_f32[0]) *
                                                                            (float)((float)((float)(vector_5.m128_f32[0] *
                                                                                                    vector_5.m128_f32[0]) *
                                                                                            -0.0117212) +
                                                                                    0.05265332)) +
                                                                    -0.11643287)) +
                                                    0.19354346)) +
                                    -0.33262348)) +
                    0.99997723);
        vector_6.m128_f32[0] = 1.5707964 - vector_5.m128_f32[0];
        vector_7 = v_blendvps(vector_5, vector_6, v_cmpltss(vector_4, vector_3));
        vector_8 = (Vec128)0x40490FDBu;
        vector_8.m128_f32[0] = 3.1415927 - vector_7.m128_f32[0];
        vector_9 = v_blendvps(vector_7, vector_8, v_cmpltss(vector_2, (Vec128)0));
        vector_7.m128_i32[0] = 0x80000000;
        vector_7.m128_i32[1] = 0x80000000;
        vector_7.m128_i32[2] = 0x80000000;
        vector_7.m128_i32[3] = 0x80000000;
        return AS(vec_f4, v_blendvps(vector_9, (Vec128)(*(uint128 *)&vector_9 ^ *(uint128 *)&vector_7), v_cmpltss(vector_1, (Vec128)0)));
    }
    return AS(vec_f4, (Vec128)wide_2);
}

// Computes a cosine with a polynomial series.
float cos_approx(float amount_1) {
    return (float)((float)((float)((float)((float)((float)((float)((float)((float)((float)(amount_1 * amount_1) / -90.0) + 1.0) *
                                                                   (float)((float)(amount_1 * amount_1) / -56.0)) +
                                                           1.0) *
                                                   (float)((float)(amount_1 * amount_1) / -30.0)) +
                                           1.0) *
                                   (float)((float)(amount_1 * amount_1) / -12.0)) +
                           1.0) *
                   (float)((float)(amount_1 * amount_1) * -0.5)) +
           1.0;
}

// Computes sine and cosine of an angle.
void sin_cos_approx(float *pointer_1, float *pointer_2, vec_f4 remote_player_record_in) {
    Vec128 remote_player_record = {.f4 = remote_player_record_in};
    Vec128 remote_player_record_2, vector_1, vector_2;
    float amount_1, amount_2, amount_3;

    remote_player_record_2 = remote_player_record;
    remote_player_record_2.m128_f32[0] = remote_player_record.m128_f32[0] / 6.2831855;
    vector_1.m128_i32[0] = 1056964608;
    vector_1.m128_i32[1] = 1056964608;
    vector_1.m128_i32[2] = 1056964608;
    vector_1.m128_i32[3] = 1056964608;
    vector_2.m128_i32[0] = -1090519040;
    vector_2.m128_i32[1] = -1090519040;
    vector_2.m128_i32[2] = -1090519040;
    vector_2.m128_i32[3] = -1090519040;
    remote_player_record_2.m128_f32[0] = (float)(remote_player_record.m128_f32[0] / 6.2831855) +
                                         v_blendvps(vector_2, vector_1, v_cmpless((Vec128)0, remote_player_record_2)).m128_f32[0];
    amount_1 =
        (float)((float)(v_cvtdq2ps(v_cvttps2dq(remote_player_record_2)).m128_f32[0] * -2.0) * 3.1415927) + remote_player_record.m128_f32[0];
    if (amount_1 <= 1.5707964) {
        if (amount_1 >= -1.5707964) {
            amount_3 = 1.0;
            goto LABEL_7;
        }
        amount_2 = -3.1415927;
    } else {
        amount_2 = 3.1415927;
    }
    amount_1 = amount_2 - amount_1;
    amount_3 = -1.0;
LABEL_7:
    *pointer_1 =
        amount_1 *
        (float)((float)((float)((float)((float)((float)((float)((float)((float)((float)((float)(amount_1 * amount_1) / -110.0) + 1.0) *
                                                                        (float)((float)(amount_1 * amount_1) / -72.0)) +
                                                                1.0) *
                                                        (float)((float)(amount_1 * amount_1) / -42.0)) +
                                                1.0) *
                                        (float)((float)(amount_1 * amount_1) / -20.0)) +
                                1.0) *
                        (float)((float)(amount_1 * amount_1) / -6.0)) +
                1.0);
    *pointer_2 =
        amount_3 *
        (float)((float)((float)((float)((float)((float)((float)((float)((float)((float)((float)(amount_1 * amount_1) / -90.0) + 1.0) *
                                                                        (float)((float)(amount_1 * amount_1) / -56.0)) +
                                                                1.0) *
                                                        (float)((float)(amount_1 * amount_1) / -30.0)) +
                                                1.0) *
                                        (float)((float)(amount_1 * amount_1) / -12.0)) +
                                1.0) *
                        (float)((float)(amount_1 * amount_1) * -0.5)) +
                1.0);
}

// Returns the angle of a 2D direction.
int64 get_heading_from_vector(float *pointer_1) {
    return AS(int64, atan2_approx(AS(vec_f4, AS_DOUBLE(*(uint32 *)pointer_1 ^ 0x8000000080000000LL)), AS(vec_f4, pointer_1[1])));
}

// Converts a packed quaternion into Euler angles.
void convert_quaternion_to_angles(uint16 *pointer_1, int64 arg_1) {
    Vec128 vector_1;
    float amount_1, amount_2, amount_3, amount_4, amount_5, amount_6, amount_7, amount_8;
    int value_1;
    Vec128 vector_2, vector_3;
    int32 value_2;
    uint64 value_3;

    vector_1 = v_pinsrw((Vec128)*pointer_1, (Vec128)pointer_1[3], 1);
    amount_1 = (float)(int16)pointer_1[1];
    value_1 = (int16)pointer_1[2];
    AT(uint32, arg_1, 8) = 0;
    *(uint64 *)arg_1 = 0;
    amount_2 = (float)value_1;
    vector_2 = v_cvtdq2ps((Vec128)v_pmovsxwd(vector_1));
    *(float *)&value_2 = sqrtf((float)(vector_2.m128_f32[1] * vector_2.m128_f32[1]) +
                               (float)((float)(amount_2 * amount_2) +
                                       (float)((float)(vector_2.m128_f32[0] * vector_2.m128_f32[0]) + (float)(amount_1 * amount_1))));
    if (*(float *)&value_2 >= 1000.0) {
        vector_3.m128_i32[0] = value_2;
        vector_3.m128_i32[1] = value_2;
        vector_3.m128_i32[2] = value_2;
        vector_3.m128_i32[3] = value_2;
        value_3 = v_divps(vector_2, vector_3).m128_u64[0];
        amount_8 = *(float *)&value_3;
        amount_7 = amount_1 / *(float *)&value_2;
        amount_3 = (float)(*(float *)&value_3 * (float)(amount_1 / *(float *)&value_2)) -
                   (float)((float)(amount_2 / *(float *)&value_2) * *((float *)&value_3 + 1));
        amount_4 = amount_3 + amount_3;
        amount_5 = *(float *)&value_3 * *((float *)&value_3 + 1);
        *(float *)&value_3 =
            (float)(-2.0 * (float)((float)(*(float *)&value_3 * *(float *)&value_3) +
                                   (float)((float)(amount_2 / *(float *)&value_2) * (float)(amount_2 / *(float *)&value_2)))) +
            1.0;
        *(float *)arg_1 =
            AS(float, ((Vec128 (*)())atan2_approx)((float)((float)(amount_7 * (float)(amount_2 / *(float *)&value_2)) + amount_5) +
                                                   (float)((float)(amount_7 * (float)(amount_2 / *(float *)&value_2)) + amount_5)));
        if (sqrtf((float)(amount_4 * amount_4) + (float)(*(float *)&value_3 * *(float *)&value_3)) <= 0.00030000001) {
            amount_6 = (float)((float)(amount_7 * amount_8) + (float)((float)(amount_2 / *(float *)&value_2) * *((float *)&value_3 + 1))) +
                       (float)((float)(amount_7 * amount_8) + (float)((float)(amount_2 / *(float *)&value_2) * *((float *)&value_3 + 1)));
        } else {
            AT(float, arg_1, 4) =
                AS(float, ((Vec128 (*)())atan2_approx)((float)((float)(amount_8 * (float)(amount_2 / *(float *)&value_2)) -
                                                               (float)(amount_7 * *((float *)&value_3 + 1))) *
                                                       -2.0));
            LOW32(amount_6) = LOW32(amount_4) ^ 0x80000000;
        }
        AT(float, arg_1, 8) = AS(float, ((Vec128 (*)())atan2_approx)(amount_6));
    }
}

// Returns the yaw angle of a quaternion.
int64 get_heading_from_quaternion(float *pointer_1) {
    return AS(
        int64,
        atan2_approx(AS(vec_f4, AS_DOUBLE((uint64)AS_UINT32(
                                    (float)((float)(*pointer_1 * pointer_1[1]) - (float)(pointer_1[2] * pointer_1[3])) * -2.0))),
                     AS(vec_f4, (float)(-2.0 * (float)((float)(*pointer_1 * *pointer_1) + (float)(pointer_1[2] * pointer_1[2]))) + 1.0)));
}

// Wraps an angle into minus pi to pi.
vec_f4 wrap_angle_to_pi(vec_f4 result_in) {
    Vec128 result = {.f4 = result_in};
    Vec128 vector_1, vector_2, vector_3, vector_4;
    int128 wide_1;

    vector_1 = result;
    vector_1.m128_f32[0] = result.m128_f32[0] / 6.2831855;
    wide_1 = 0u;
    if (fabs(result.m128_f32[0] / 6.2831855) < 1000.0) {
        if (AS_FLOAT(result.m128_i32[0] & 0x7FFFFFFF) > 3.1415927) {
            vector_2.m128_i32[0] = 1056964608;
            vector_2.m128_i32[1] = 1056964608;
            vector_2.m128_i32[2] = 1056964608;
            vector_2.m128_i32[3] = 1056964608;
            vector_3.m128_i32[0] = -1090519040;
            vector_3.m128_i32[1] = -1090519040;
            vector_3.m128_i32[2] = -1090519040;
            vector_3.m128_i32[3] = -1090519040;
            vector_4 = vector_1;
            vector_4.m128_f32[0] = vector_1.m128_f32[0] + v_blendvps(vector_3, vector_2, v_cmpltss((Vec128)0, vector_1)).m128_f32[0];
            result.m128_f32[0] = (float)(v_cvtdq2ps(v_cvttps2dq(vector_4)).m128_f32[0] * -6.2831855) + result.m128_f32[0];
            return AS(vec_f4, result);
        }
        return AS(vec_f4, result);
    }
    return AS(vec_f4, (Vec128)wide_1);
}

// Wraps an angle difference back into the range -pi to pi.
vec_f4 wrap_angle_delta(vec_f4 result_in) {
    Vec128 result = {.f4 = result_in};
    Vec128 vector_1;

    if (result.m128_f32[0] <= 3.1415927) {
        vector_1 = result;
        vector_1.m128_f32[0] = result.m128_f32[0] + 6.2831855;
        return AS(vec_f4, v_blendvps(result, vector_1, v_cmpltss(result, (Vec128)0xC0490FDB)));
    } else {
        result.m128_f32[0] = result.m128_f32[0] + -6.2831855;
    }
    return AS(vec_f4, result);
}

// Returns the difference of two angles wrapped into -pi to pi.
vec_f4 wrap_angle_difference(float amount_1, vec_f4 remote_player_record_in) {
    Vec128 remote_player_record = {.f4 = remote_player_record_in};
    Vec128 result, vector_1, vector_2, vector_3, vector_4;
    float amount_2;
    int128 wide_1;

    amount_2 = remote_player_record.m128_f32[0] - amount_1;
    result = remote_player_record;
    result.m128_f32[0] = amount_2;
    vector_1 = result;
    vector_1.m128_f32[0] = amount_2 / 6.2831855;
    wide_1 = 0u;
    if (fabs(amount_2 / 6.2831855) < 1000.0) {
        if (AS_FLOAT(LOW32(amount_2) & 0x7FFFFFFF) > 3.1415927) {
            vector_2.m128_i32[0] = 1056964608;
            vector_2.m128_i32[1] = 1056964608;
            vector_2.m128_i32[2] = 1056964608;
            vector_2.m128_i32[3] = 1056964608;
            vector_3.m128_i32[0] = -1090519040;
            vector_3.m128_i32[1] = -1090519040;
            vector_3.m128_i32[2] = -1090519040;
            vector_3.m128_i32[3] = -1090519040;
            vector_4 = vector_1;
            vector_4.m128_f32[0] = vector_1.m128_f32[0] + v_blendvps(vector_3, vector_2, v_cmpltss((Vec128)0, vector_1)).m128_f32[0];
            result.m128_f32[0] = (float)(v_cvtdq2ps(v_cvttps2dq(vector_4)).m128_f32[0] * -6.2831855) + amount_2;
            return AS(vec_f4, result);
        }
        return AS(vec_f4, result);
    }
    return AS(vec_f4, (Vec128)wide_1);
}

// Computes a sine with a polynomial.
float fast_sine(vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2, vector_3;
    float amount_1;

    vector_1.m128_f32[0] = vector_1.m128_f32[0] * 0.15915494;
    vector_1.m128_f32[0] = vector_1.m128_f32[0] - v_cvtdq2ps(v_cvttps2dq(vector_1)).m128_f32[0];
    if (vector_1.m128_f32[0] <= 0.5) {
        vector_2 = vector_1;
        vector_2.m128_f32[0] = vector_1.m128_f32[0] + 1.0;
        vector_1 = v_blendvps(vector_1, vector_2, v_cmpltss(vector_1, (Vec128)0xBF000000));
    } else {
        vector_1.m128_f32[0] = vector_1.m128_f32[0] + -1.0;
    }
    vector_1.m128_f32[0] = vector_1.m128_f32[0] * 6.2831855;
    if (vector_1.m128_f32[0] <= 1.5707963) {
        vector_3 = (Vec128)0xC0490FDB;
        vector_3.m128_f32[0] = -3.1415927 - vector_1.m128_f32[0];
        LOW32(amount_1) = v_blendvps(vector_1, vector_3, v_cmpltss(vector_1, (Vec128)0xBFC90FDA)).m128_u32[0];
    } else {
        amount_1 = 3.1415927 - vector_1.m128_f32[0];
    }
    return amount_1 *
           (float)((float)((float)(amount_1 * amount_1) *
                           (float)((float)((float)(amount_1 * amount_1) *
                                           (float)((float)((float)(amount_1 * amount_1) *
                                                           (float)((float)((float)(amount_1 * amount_1) / 362880.0) + -0.0001984127)) +
                                                   0.0083333338)) +
                                   -0.16666667)) +
                   1.0);
}

// Wraps an angle into -180 to 180 degrees.
float wrap_angle_degrees(float result) {
    while (result > 180.0)
        result = result + -360.0;
    while (result < -180.0)
        result = result + 360.0;
    return result;
}

// Wraps an angle into -pi to pi.
vec_f4 wrap_angle_radians(vec_f4 result_in) {
    Vec128 result = {.f4 = result_in};
    Vec128 vector_1;

    if (result.m128_f32[0] <= 3.1415927) {
        vector_1 = result;
        vector_1.m128_f32[0] = result.m128_f32[0] + 6.2831855;
        return AS(vec_f4, v_blendvps(result, vector_1, v_cmpltss(result, (Vec128)0xC0490FDB)));
    } else {
        result.m128_f32[0] = result.m128_f32[0] + -6.2831855;
    }
    return AS(vec_f4, result);
}

// Approximates the two argument arctangent.
vec_f4 compute_atan2(vec_f4 vector_1_in, vec_f4 vector_2_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2 = {.f4 = vector_2_in};
    int128 wide_1;
    Vec128 vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_12;

    LOW32(wide_1) = 0x80000000;
    DWORD1(wide_1) = 0x80000000;
    DWORD2(wide_1) = 0x80000000;
    HIGH32(wide_1) = 0x80000000;
    vector_3 = vector_1;
    vector_3.m128_i32[1] = vector_2.m128_i32[0];
    vector_4 = v_maxps((Vec128)(*(uint128 *)&vector_3 ^ wide_1), vector_3);
    vector_5.m128_i32[0] = vector_4.m128_i32[1];
    *(uint64 *)((char *)vector_5.m128_u64 + 4) = JOIN64(vector_4.m128_u32[3], vector_4.m128_u32[1]);
    vector_5.m128_i32[3] = vector_4.m128_i32[3];
    vector_6 = vector_4;
    vector_7 = vector_5;
    vector_7.m128_i32[0] = maxf(vector_4.m128_f32[1], vector_4.m128_f32[0]);
    vector_8 = (Vec128)0x40490FDBu;
    vector_6.m128_f32[0] = minf(vector_4.m128_f32[0], vector_4.m128_f32[1]) / vector_7.m128_f32[0];
    vector_9 = (Vec128)(*(uint128 *)&PUT_DOWN(v_cmpltss((Vec128)0, vector_7)) & *(uint128 *)&vector_6);
    vector_9.m128_f32[0] =
        vector_9.m128_f32[0] * (float)((float)(vector_9.m128_f32[0] * (float)(vector_9.m128_f32[0] * -0.1919)) + 0.97240001);
    vector_10 = (Vec128)0x3FC90FDBu;
    vector_10.m128_f32[0] = 1.5707964 - vector_9.m128_f32[0];
    vector_11 = v_blendvps(vector_9, vector_10, v_cmpltss(vector_5, vector_4));
    vector_8.m128_f32[0] = 3.1415927 - vector_11.m128_f32[0];
    vector_12 = v_blendvps(vector_11, vector_8, v_cmpltss(vector_2, (Vec128)0));
    return AS(vec_f4, v_blendvps(vector_12, (Vec128)(*(uint128 *)&vector_12 ^ wide_1), v_cmpltss((Vec128)0, vector_1)));
}

// Approximates the sine of an angle with a series.
double compute_sine(double amount_1) {
    int128 wide_1;
    Vec128 vector_1, vector_2;
    double amount_2;

    vector_1.m128d_f64[1] = *((double *)&wide_1 + 1);
    vector_1.m128d_f64[0] = (double)(int64)(amount_1 / 6.283185307) * -6.283185307 + amount_1;
    if (vector_1.m128d_f64[0] <= 3.141592654) {
        vector_2.m128d_f64[1] = *((double *)&wide_1 + 1);
        vector_2.m128d_f64[0] = vector_1.m128d_f64[0] + 6.283185307;
        *(uint64 *)&amount_2 = *(uint128 *)&PUT_DOWN(v_blendvpd(vector_1, vector_2, v_cmpltsd(vector_1, (Vec128)0xC00921FB54524550LL)));
    } else {
        amount_2 = vector_1.m128d_f64[0] + -6.283185307;
    }
    return amount_2 * ((((amount_2 * amount_2 / -72.0 + 1.0) * (amount_2 * amount_2 / -42.0) + 1.0) * (amount_2 * amount_2 / -20.0) + 1.0) *
                           (amount_2 * amount_2 / -6.0) +
                       1.0);
}

// Probably: converts degrees to radians and calls a trig function.
int64 trig_from_degrees(int arg_1) {
    int64 result;

    cos_approx((float)arg_1 * 0.017453292);
    return result;
}

// Computes the sine and cosine of an angle.
void compute_sine_cosine(uint32 *pointer_1, float *pointer_2, vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9;

    vector_2 = vector_1;
    vector_2.m128_f32[0] = vector_1.m128_f32[0] + -6.2831855;
    vector_3 = v_blendvps(vector_1, vector_2, v_cmpltss((Vec128)0x40490FDBu, vector_1));
    vector_9 = vector_3;
    vector_3.m128_f32[0] = absolute_float_16da5d(vector_3.m128_f32[0]);
    vector_4.m128_i32[0] = 1078530011;
    vector_4.m128_i32[1] = 1078530011;
    vector_4.m128_i32[2] = 1078530011;
    vector_4.m128_i32[3] = 1078530011;
    vector_5.m128_i32[0] = -1068953637;
    vector_5.m128_i32[1] = -1068953637;
    vector_5.m128_i32[2] = -1068953637;
    vector_5.m128_i32[3] = -1068953637;
    vector_6 = v_blendvps(vector_5, vector_4, v_cmpltss((Vec128)0, vector_9));
    vector_6.m128_f32[0] = vector_6.m128_f32[0] - vector_9.m128_f32[0];
    vector_7 = v_blendvps(vector_9, vector_6, v_cmpltss((Vec128)0x3FC90FDBu, vector_3));
    vector_6.m128_i32[0] = 0x80000000;
    vector_6.m128_i32[1] = 0x80000000;
    vector_6.m128_i32[2] = 0x80000000;
    vector_6.m128_i32[3] = 0x80000000;
    vector_4.m128_f32[0] = vector_7.m128_f32[0] * AS_FLOAT(vector_7.m128_i32[0] ^ 0x80000000);
    *pointer_2 =
        vector_7.m128_f32[0] *
        (float)((float)(vector_4.m128_f32[0] *
                        (float)((float)(vector_4.m128_f32[0] * (float)((float)(vector_4.m128_f32[0] * 0.00019515296) + 0.008333331)) +
                                0.16666667)) +
                1.0);
    vector_8 = (Vec128)0x37CFB4C2u;
    vector_8.m128_f32[0] = (float)(vector_4.m128_f32[0] *
                                   (float)((float)(vector_4.m128_f32[0] *
                                                   (float)((float)(vector_4.m128_f32[0] *
                                                                   (float)((float)(vector_4.m128_f32[0] * 0.000024760495) + 0.0013888397)) +
                                                           0.041666642)) +
                                           0.5)) +
                           1.0;
    *pointer_1 = v_blendvps((Vec128)(*(uint128 *)&vector_8 ^ *(uint128 *)&vector_6), vector_8, v_cmpeqss(vector_7, vector_9)).m128_u32[0];
}

// Turns a phase into a smoothed up and down wave.
int64 compute_triangle_wave(vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2, vector_3;

    vector_2 = (Vec128)0xC0000000;
    vector_1.m128_f32[0] = vector_1.m128_f32[0] - v_roundss(vector_1, vector_1, 9).m128_f32[0];
    vector_2.m128_f32[0] = (float)(vector_1.m128_f32[0] * -2.0) + 2.0;
    vector_3 = vector_1;
    vector_3.m128_f32[0] = vector_1.m128_f32[0] + vector_1.m128_f32[0];
    return smoothstep_clamped(AS(vec_f4, *(double *)v_blendvps(vector_2, vector_3, v_cmpltss(vector_1, (Vec128)0x3F000000u)).m128_u64));
}

// Returns the heading angle of a direction vector.
int64 get_heading_from_direction(float *pointer_1) {
    return AS(int64, atan2_approx(AS(vec_f4, AS_DOUBLE(*(uint32 *)pointer_1 ^ 0x8000000080000000LL)), AS(vec_f4, pointer_1[1])));
}

// Approximates the two argument arctangent.
vec_f4 compute_atan2_fast(float dot_product_3d_2, float dot_product_3d_3) {
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7;
    float absolute_float_2;

    absolute_float_2 = absolute_float_16da5d(dot_product_3d_3);
    vector_1 = (Vec128)LOW32(dot_product_3d_2);
    vector_1.m128_f32[0] = absolute_float_16da5d(dot_product_3d_2);
    vector_2 = (Vec128)LOW32(absolute_float_2);
    vector_2.m128_f32[0] =
        minf(absolute_float_2, vector_1.m128_f32[0]) / (float)(maxf(absolute_float_2, vector_1.m128_f32[0]) + 9.9999997e-10);
    vector_3 = vector_2;
    vector_3.m128_f32[0] =
        (float)(vector_2.m128_f32[0] *
                (float)((float)(vector_2.m128_f32[0] * vector_2.m128_f32[0]) *
                        (float)((float)((float)(vector_2.m128_f32[0] * vector_2.m128_f32[0]) *
                                        (float)((float)((float)(vector_2.m128_f32[0] * vector_2.m128_f32[0]) * -0.046496473) +
                                                0.15931422)) +
                                -0.32762277))) +
        vector_2.m128_f32[0];
    vector_4 = (Vec128)0x3FC90FDBu;
    vector_4.m128_f32[0] = 1.5707964 - vector_3.m128_f32[0];
    vector_5 = v_blendvps(vector_3, vector_4, v_cmpltss((Vec128)LOW32(absolute_float_2), vector_1));
    vector_6 = (Vec128)0x40490FDBu;
    vector_6.m128_f32[0] = 3.1415927 - vector_5.m128_f32[0];
    vector_7 = v_blendvps(vector_5, vector_6, v_cmpltss((Vec128)LOW32(dot_product_3d_3), (Vec128)0));
    vector_6.m128_i32[0] = 0x80000000;
    vector_6.m128_i32[1] = 0x80000000;
    vector_6.m128_i32[2] = 0x80000000;
    vector_6.m128_i32[3] = 0x80000000;
    return AS(vec_f4, v_blendvps(vector_7, (Vec128)(*(uint128 *)&vector_7 ^ *(uint128 *)&vector_6),
                                 v_cmpltss((Vec128)LOW32(dot_product_3d_2), (Vec128)0)));
}

// Computes the arccosine of a clamped value.
double arccosine_clamped(double amount_1) {
    Vec128 vector_1, vector_2;
    double result, cosine_radians_2;

    vector_1.m128_i32[0] = -1082130432;
    vector_1.m128_i32[1] = -1082130432;
    vector_1.m128_i32[2] = -1082130432;
    vector_1.m128_i32[3] = -1082130432;
    vector_2 = (Vec128)0x3F800000u;
    vector_2.m128_i32[0] = minf(1.0, *(float *)&amount_1);
    *(uint64 *)&result = v_blendvps(vector_2, vector_1, v_cmpltss(*(Vec128 *)&amount_1, (Vec128)0xBF800000)).m128_u64[0];
    HIGH32(cosine_radians_2) = HIGH32(result);
    LOW32(cosine_radians_2) = sqrtf(1.0 - (float)(*(float *)&result * *(float *)&result));
    arctangent_of_pair(result, cosine_radians_2);
    return result;
}

// Probably: wraps an angle difference into the signed range.
int64 wrap_angle_signed(double amount_1) {
    int64 result;

    return result;
}

// Computes sine through cosine with a quarter turn offset.
int64 sine_radians(float amount_1, double cosine_radians_2) {
    return ((double (*)())cosine_radians)(amount_1 + -1.5707964, cosine_radians_2);
}

// Approximates the cosine of an angle.
double cosine_radians(vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2, vector_3, vector_4;
    double result;

    vector_2 = vector_1;
    vector_2.m128_f32[0] = vector_1.m128_f32[0] * 0.15915494;
    vector_3 = v_cvtdq2ps(v_cvttps2dq(vector_2));
    vector_3.m128_f32[0] = (float)(vector_3.m128_f32[0] * -6.2831855) + vector_1.m128_f32[0];
    if (vector_3.m128_f32[0] <= 3.1415927) {
        vector_4 = vector_3;
        vector_4.m128_f32[0] = vector_3.m128_f32[0] + 6.2831855;
        *(uint64 *)&result = v_blendvps(vector_3, vector_4, v_cmpltss(vector_3, (Vec128)0xC0490FDB)).m128_u64[0];
    } else {
        HIGH32(result) = vector_3.m128_i32[1];
        *(float *)&result = vector_3.m128_f32[0] + -6.2831855;
    }
    *(float *)&result =
        (float)((float)((float)((float)((float)((float)((float)((float)((float)((float)(*(float *)&result * *(float *)&result) / -90.0) +
                                                                        1.0) *
                                                                (float)((float)(*(float *)&result * *(float *)&result) / -56.0)) +
                                                        1.0) *
                                                (float)((float)(*(float *)&result * *(float *)&result) / -30.0)) +
                                        1.0) *
                                (float)((float)(*(float *)&result * *(float *)&result) / -12.0)) +
                        1.0) *
                (float)((float)(*(float *)&result * *(float *)&result) * -0.5)) +
        1.0;
    return result;
}

// Approximates the sine of an angle.
float sine_approximation(vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    float amount_1;
    Vec128 vector_2;

    if (vector_1.m128_f32[0] <= 1.5707964) {
        vector_2 = (Vec128)0xC0490FDB;
        vector_2.m128_f32[0] = -3.1415927 - vector_1.m128_f32[0];
        LOW32(amount_1) = v_blendvps(vector_1, vector_2, v_cmpltss(vector_1, (Vec128)0xBFC90FDB)).m128_u32[0];
    } else {
        amount_1 = 3.1415927 - vector_1.m128_f32[0];
    }
    return amount_1 *
           (float)((float)((float)(amount_1 * amount_1) *
                           (float)((float)((float)(amount_1 * amount_1) *
                                           (float)((float)((float)(amount_1 * amount_1) *
                                                           (float)((float)((float)(amount_1 * amount_1) / 362880.0) + -0.0001984127)) +
                                                   0.0083333338)) +
                                   -0.16666667)) +
                   1.0);
}

// Computes a sine with the sign handled separately.
vec_f4 sine_wrapped(vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    int128 wide_1;
    Vec128 vector_2, vector_3, vector_4;
    uint32 value_1;

    LOW32(wide_1) = 0x80000000;
    DWORD1(wide_1) = 0x80000000;
    DWORD2(wide_1) = 0x80000000;
    HIGH32(wide_1) = 0x80000000;
    value_1 = vector_1.m128_i32[0];
    vector_2 = (Vec128)(*(uint128 *)&vector_1 ^ wide_1);
    vector_3 = vector_1;
    vector_3.m128_i32[0] = maxf(vector_1.m128_f32[0], AS_FLOAT(vector_1.m128_i32[0] ^ 0x80000000));
    vector_4 = vector_3;
    vector_4.m128_f32[0] = cos_approx(vector_3.m128_f32[0] + -1.5707963);
    vector_3.m128_i32[0] = 0x80000000;
    vector_3.m128_i32[1] = 0x80000000;
    vector_3.m128_i32[2] = 0x80000000;
    vector_3.m128_i32[3] = 0x80000000;
    return AS(vec_f4, v_blendvps((Vec128)(*(uint128 *)&vector_4 ^ *(uint128 *)&vector_3), vector_4, v_cmpltss(vector_2, (Vec128)value_1)));
}

// Wraps an angle into -pi to pi.
vec_f4 wrap_angle_radians_18665d(vec_f4 result_in) {
    Vec128 result = {.f4 = result_in};
    Vec128 vector_1;

    if (result.m128_f32[0] <= 3.1415927) {
        vector_1 = result;
        vector_1.m128_f32[0] = result.m128_f32[0] + 6.2831855;
        return AS(vec_f4, v_blendvps(result, vector_1, v_cmpltss(result, (Vec128)0xC0490FDB)));
    } else {
        result.m128_f32[0] = result.m128_f32[0] + -6.2831855;
    }
    return AS(vec_f4, result);
}

// Wraps an angle into -pi to pi.
vec_f4 wrap_angle(vec_f4 result_in) {
    Vec128 result = {.f4 = result_in};
    Vec128 vector_1;

    if (result.m128_f32[0] <= 3.1415927) {
        vector_1 = result;
        vector_1.m128_f32[0] = result.m128_f32[0] + 6.2831855;
        return AS(vec_f4, v_blendvps(result, vector_1, v_cmpltss(result, (Vec128)0xC0490FDB)));
    } else {
        result.m128_f32[0] = result.m128_f32[0] + -6.2831855;
    }
    return AS(vec_f4, result);
}

// Computes the up or down angle of a direction vector.
int64 get_pitch_angle(int64 arg_1, int64 arg_2) {
    Vec128 vector_1;
    int128 wide_1;

    vector_1 = (Vec128)AT(uint32, arg_1, 4);
    LOW32(wide_1) = 0x80000000;
    DWORD1(wide_1) = 0x80000000;
    DWORD2(wide_1) = 0x80000000;
    HIGH32(wide_1) = 0x80000000;
    vector_1.m128_i32[0] = sqrtf((float)(*(float *)arg_1 * *(float *)arg_1) + (float)(vector_1.m128_f32[0] * vector_1.m128_f32[0]));
    return AS(int64, atan2_approx(AS(vec_f4, AT(float, arg_1, 8)),
                                  AS(vec_f4, *(double *)v_blendvps(vector_1, (Vec128)(*(uint128 *)&vector_1 ^ wide_1),
                                                                   v_cmpltss((Vec128)AT(uint32, arg_2, 8), (Vec128)0))
                                                  .m128_u64)));
}

// Approximates a sine of a phase value.
float fast_sine_wave(vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2;
    float amount_1;

    vector_1.m128_f32[0] = vector_1.m128_f32[0] - v_cvtdq2ps(v_cvttps2dq(vector_1)).m128_f32[0];
    vector_2 = vector_1;
    vector_2.m128_f32[0] = vector_1.m128_f32[0] + 1.0;
    vector_2.m128_f32[0] = (float)(v_blendvps(vector_1, vector_2, v_cmpltss(vector_1, (Vec128)0)).m128_f32[0] * 2.0) + -1.0;
    amount_1 = (float)(vector_2.m128_f32[0] * 4.0) * (float)(1.0 - maxf(AS_FLOAT(vector_2.m128_i32[0] ^ 0x80000000), vector_2.m128_f32[0]));
    return amount_1 * (float)-(float)((float)(maxf(AS_FLOAT(LOW32(amount_1) ^ 0x80000000), amount_1) * 0.22499999) + 0.77499998);
}

// Takes the fraction of a value and returns a trigonometric function of its angle.
double sine_of_turns(vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2;
    float amount_1;

    vector_1.m128d_f64[0] = vector_1.m128d_f64[0] - (double)(int64)vector_1.m128d_f64[0];
    vector_2.m128d_f64[1] = vector_1.m128d_f64[1];
    vector_2.m128d_f64[0] = vector_1.m128d_f64[0] + -1.0;
    amount_1 = v_blendvpd(vector_1, vector_2, v_cmpltsd((Vec128)0x3FE0000000000000uLL, vector_1)).m128d_f64[0] * 6.283185307;
    return sine_approximation(AS(vec_f4, amount_1));
}

// Computes sine and cosine of an angle in degrees with series.
void compute_sin_cos_degrees(double *pointer_1, double *pointer_2, double amount_1) {
    double i;

    for (i = amount_1 * 0.0174532925199433; i > 3.141592653589793; i = i + -6.283185307179586)
        ;
    while (i < -3.141592653589793)
        i = i + 6.283185307179586;
    *pointer_1 =
        i * (((((i * i / -110.0 + 1.0) * (i * i / -72.0) + 1.0) * (i * i / -42.0) + 1.0) * (i * i / -20.0) + 1.0) * (i * i / -6.0) + 1.0);
    *pointer_2 =
        (((((i * i / -132.0 + 1.0) * (i * i / -90.0) + 1.0) * (i * i / -56.0) + 1.0) * (i * i / -30.0) + 1.0) * (i * i / -12.0) + 1.0) *
            (i * i * -0.5) +
        1.0;
}

// ============================================================================
//  Smoothing And Easing
// ============================================================================

// Moves a value toward a target by at most 0.07.
vec_f4 step_toward_value(int entity_weapon_object, vec_f4 vector_1_in, vec_f4 vector_2_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2 = {.f4 = vector_2_in};
    Vec128 vector_3, vector_4;
    float amount_1;

    if (!entity_weapon_object) {
        vector_3 = (Vec128)0xBD8F5C29;
        vector_4.m128_i32[0] = 1032805417;
        vector_4.m128_i32[1] = 1032805417;
        vector_4.m128_i32[2] = 1032805417;
        vector_4.m128_i32[3] = 1032805417;
        vector_2.m128_f32[0] = vector_2.m128_f32[0] - vector_1.m128_f32[0];
        vector_3.m128_i32[0] = maxf(-0.07, vector_2.m128_f32[0]);
        amount_1 = vector_1.m128_f32[0] + v_blendvps(vector_3, vector_4, v_cmpltss((Vec128)0x3D8F5C29u, vector_2)).m128_f32[0];
        vector_2 = vector_1;
        vector_2.m128_f32[0] = amount_1;
    }
    return AS(vec_f4, vector_2);
}

// Moves 40 percent toward a target, snapping when very close.
vec_f4 smooth_toward_value(vec_f4 vector_1_in, vec_f4 vector_2_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2 = {.f4 = vector_2_in};
    int128 wide_1;
    Vec128 vector_3;

    LOW32(wide_1) = 0x7FFFFFFF;
    DWORD1(wide_1) = 0x7FFFFFFF;
    DWORD2(wide_1) = 0x7FFFFFFF;
    HIGH32(wide_1) = 0x7FFFFFFF;
    vector_3 = vector_2;
    vector_3.m128_f32[0] = vector_2.m128_f32[0] - vector_1.m128_f32[0];
    vector_1.m128_f32[0] = (float)((float)(vector_2.m128_f32[0] - vector_1.m128_f32[0]) * 0.40000001) + vector_1.m128_f32[0];
    return AS(vec_f4, v_blendvps(vector_1, vector_2, v_cmpltss((Vec128)(*(uint128 *)&vector_3 & wide_1), (Vec128)0x3C23D70Au)));
}

// Applies the smootherstep curve to a 0..1 value.
vec_f4 smootherstep(vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 value_1;

    value_1 = AS(Vec128, 0u);
    if (vector_1.m128_f32[0] > 0.0) {
        value_1 = (Vec128)0x3F800000u;
        if (vector_1.m128_f32[0] < 1.0) {
            value_1 = vector_1;
            value_1.m128_f32[0] = (float)(vector_1.m128_f32[0] * (float)(vector_1.m128_f32[0] * vector_1.m128_f32[0])) *
                                  (float)((float)(vector_1.m128_f32[0] * (float)((float)(vector_1.m128_f32[0] * 6.0) + -15.0)) + 10.0);
        }
    }
    return AS(vec_f4, value_1);
}

// Returns a smooth rise and fall around zero.
int128 smooth_pulse_window(float amount_1, float amount_2, float amount_3) {
    int128 value_1, result, wide_1;
    float amount_4;

    value_1 = 0u;
    if (AS_FLOAT(LOW32(amount_2) ^ 0x80000000) <= amount_1 && amount_1 <= amount_3) {
        if (amount_1 < 0.0) {
            *(float *)&result = (float)(amount_1 / amount_2) + 1.0;
            smootherstep(AS(vec_f4, *(float *)&result));
            return result;
        }
        amount_4 = 1.0 - (float)(amount_1 / amount_3);
        wide_1 = 0x3F800000u;
        *(float *)&wide_1 = amount_4;
        value_1 = wide_1;
        *(float *)&value_1 = *(float *)&wide_1 * *(float *)&wide_1;
    }
    return value_1;
}

// Evaluates an easing curve that overshoots before settling at one.
float ease_out_with_overshoot(vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2, vector_3;
    float amount_1;

    vector_1.m128_f32[0] = vector_1.m128_f32[0] * 4.0;
    vector_2 = (Vec128)0x3F800000u;
    vector_2.m128_f32[0] = minf(1.0, vector_1.m128_f32[0]) + -1.0;
    vector_3.m128_i32[0] = -1082130432;
    vector_3.m128_i32[1] = -1082130432;
    vector_3.m128_i32[2] = -1082130432;
    vector_3.m128_i32[3] = -1082130432;
    amount_1 = v_blendvps(vector_2, vector_3, v_cmpltss(vector_1, (Vec128)0)).m128_f32[0];
    vector_1.m128_f32[0] =
        (float)(amount_1 * (float)(amount_1 * 1.4)) + (float)((float)(amount_1 * (float)(amount_1 * (float)(amount_1 * 2.4000001))) + 1.0);
    return vector_1.m128_f32[0];
}

// Clamps to 0..1 and applies the smoothstep curve.
float smoothstep_clamped(vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2;
    float amount_1;

    vector_2 = (Vec128)0x3F800000u;
    vector_2.m128_i32[0] = minf(1.0, vector_1.m128_f32[0]);
    amount_1 = v_andnps(v_cmpltss(vector_1, (Vec128)0), vector_2).m128_f32[0];
    return (float)(amount_1 * amount_1) * (float)((float)(amount_1 * -2.0) + 3.0);
}

// Clamps to 0..1 and applies the smoothstep curve.
float smoothstep_unit(vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2;
    float amount_1;

    vector_2 = (Vec128)0x3F800000u;
    vector_2.m128_i32[0] = minf(1.0, vector_1.m128_f32[0]);
    amount_1 = v_andnps(v_cmpltss(vector_1, (Vec128)0), vector_2).m128_f32[0];
    return (float)(amount_1 * amount_1) * (float)((float)(amount_1 * -2.0) + 3.0);
}

// Interpolates toward a target with an exponential time factor.
float approach_value_exponential(float amount_1, float amount_2, vec_f4 vector_1_in, float amount_3) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2, vector_3;

    vector_1.m128_f32[0] = vector_1.m128_f32[0] * amount_3;
    vector_2 = vector_1;
    vector_2.m128_f32[0] = vector_1.m128_f32[0] * 12.0;
    vector_3 = vector_2;
    vector_3.m128_f32[0] =
        (float)(vector_1.m128_f32[0] * 12.0) / (float)((float)(vector_1.m128_f32[0] * (float)(vector_1.m128_f32[0] + 6.0)) + 12.0);
    vector_2.m128_i32[0] = 1063675494;
    vector_2.m128_i32[1] = 1063675494;
    vector_2.m128_i32[2] = 1063675494;
    vector_2.m128_i32[3] = 1063675494;
    return (float)(v_blendvps(vector_3, vector_2, v_cmpltss((Vec128)0x4019999Au, vector_1)).m128_f32[0] * (float)(amount_2 - amount_1)) +
           amount_1;
}

// Applies two stage smoothing toward a target and snaps when close.
float smooth_value_double(float *pointer_1, float amount_1, float amount_2, float amount_3, float dot_product_3d_2) {
    float amount_4, amount_5, amount_6, result, amount_7;
    bool value_1;

    amount_4 = amount_2 + dot_product_3d_2;
    amount_5 = pointer_1[1];
    amount_6 = *pointer_1 + (float)((float)(dot_product_3d_2 * (float)(amount_1 - *pointer_1)) / amount_4);
    *pointer_1 = amount_6;
    amount_7 = amount_5 + (float)((float)(dot_product_3d_2 * (float)(amount_6 - amount_5)) / amount_4);
    pointer_1[1] = amount_7;
    if (amount_3 <= absolute_value_smoothing(amount_6 - amount_1))
        return amount_7;
    value_1 = amount_3 <= absolute_value_smoothing(amount_7 - amount_1);
    result = amount_7;
    if (!value_1) {
        result = amount_1;
        pointer_1[1] = amount_1;
        *pointer_1 = amount_1;
    }
    return result;
}

// Returns the absolute value of a float.
float absolute_value_smoothing(float amount_1) {
    return maxf(AS_FLOAT(LOW32(amount_1) ^ 0x80000000), amount_1);
}

// Clamps to 0..1 and applies the smoothstep curve.
float smoothstep_dive(vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2;
    float amount_1;

    vector_2 = (Vec128)0x3F800000u;
    vector_2.m128_i32[0] = minf(1.0, vector_1.m128_f32[0]);
    amount_1 = v_andnps(v_cmpltss(vector_1, (Vec128)0), vector_2).m128_f32[0];
    return (float)(amount_1 * amount_1) * (float)((float)(amount_1 * -2.0) + 3.0);
}

// Clamps to 0..1 and applies the smoothstep curve.
float smoothstep_unit_198241(vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2;
    float amount_1;

    vector_2 = (Vec128)0x3F800000u;
    vector_2.m128_i32[0] = minf(1.0, vector_1.m128_f32[0]);
    amount_1 = v_andnps(v_cmpltss(vector_1, (Vec128)0), vector_2).m128_f32[0];
    return (float)(amount_1 * amount_1) * (float)((float)(amount_1 * -2.0) + 3.0);
}

// Smoothstep of a value between two edges.
float smoothstep_range(float amount_1, float amount_2, vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    float amount_3, amount_4;
    Vec128 vector_2, vector_3;

    vector_1.m128_f32[0] = vector_1.m128_f32[0] - amount_1;
    amount_3 = amount_2 - amount_1;
    vector_2 = (Vec128)0x3F800000u;
    amount_4 = vector_1.m128_f32[0] / amount_3;
    vector_3 = vector_1;
    vector_3.m128_f32[0] = amount_4;
    vector_2.m128_i32[0] = minf(1.0, amount_4);
    vector_3.m128_f32[0] = v_andnps(v_cmpltss(vector_3, (Vec128)0), vector_2).m128_f32[0];
    return (float)(vector_3.m128_f32[0] * vector_3.m128_f32[0]) * (float)((float)(vector_3.m128_f32[0] * -2.0) + 3.0);
}

// Moves a value toward zero by a step.
vec_f4 move_toward_zero(vec_f4 result_in, vec_f4 vector_1_in) {
    Vec128 result = {.f4 = result_in};
    Vec128 vector_1 = {.f4 = vector_1_in};
    uint128 wide_1;

    if (result.m128d_f64[0] <= *(double *)vector_1.m128_u64) {
        wide_1 = *(uint128 *)&vector_1 ^ JOIN128(0x8000000000000000LL, 0x8000000000000000LL);
        vector_1.m128_u64[1] = *(uint64 *)&result.m128d_f64[1];
        *(double *)vector_1.m128_u64 = result.m128d_f64[0] + *(double *)vector_1.m128_u64;
        return AS(vec_f4, (Vec128)(*(uint128 *)&PUT_DOWN(v_cmpltsd(result, (Vec128)wide_1)) & *(uint128 *)&vector_1));
    } else {
        result.m128d_f64[0] = result.m128d_f64[0] - *(double *)vector_1.m128_u64;
    }
    return AS(vec_f4, result);
}

// Reads a 17 entry byte curve with linear interpolation as 0 to 1.
double interpolate_byte_table(int64 arg_1, double amount_1) {
    int value_1;
    double amount_2;

    value_1 = (int)(amount_1 * 16.0);
    if (value_1 < 16)
        amount_2 = (double)AT(uint8, arg_1, value_1) * (1.0 - (amount_1 * 16.0 - (double)value_1)) +
                   (amount_1 * 16.0 - (double)value_1) * (double)*(uint8 *)(arg_1 + value_1 + 1);
    else
        amount_2 = (double)AT(uint8, arg_1, 16);
    return amount_2 / 255.0;
}

// Applies smooth step easing to a value limited to 0 to 1.
vec_f4 smoothstep_clamped_202f8d(vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 value_1;

    value_1 = AS(Vec128, 0u);
    if (vector_1.m128_f32[0] > 0.0) {
        value_1 = (Vec128)0x3F800000u;
        if (vector_1.m128_f32[0] < 1.0) {
            value_1 = vector_1;
            value_1.m128_f32[0] =
                (float)(vector_1.m128_f32[0] * vector_1.m128_f32[0]) * (float)((float)(vector_1.m128_f32[0] * -2.0) + 3.0);
        }
    }
    return AS(vec_f4, value_1);
}

// Moves a value toward a target by at most a step.
float approach_value(float amount_1, float amount_2, float amount_3) {
    if (amount_2 <= amount_1)
        return maxf(amount_1 - amount_3, amount_2);
    else
        return minf(amount_1 + amount_3, amount_2);
}

// Approximates e to the minus x with a short series.
float exp_decay_factor(float amount_1) {
    return 1.0 /
           (float)((float)(amount_1 *
                           (float)((float)(amount_1 * (float)((float)(amount_1 * (float)((float)(amount_1 / 24.0) + 0.16666667)) + 0.5)) +
                                   1.0)) +
                   1.0);
}

// Applies a cubic ease out to a value limited to 0 to 1.
int128 ease_out_cubic(double amount_1) {
    int128 wide_1, result;

    wide_1 = 0u;
    if (amount_1 <= 0.0)
        return wide_1;
    wide_1 = 0x3FF0000000000000uLL;
    if (amount_1 >= 1.0)
        return wide_1;
    *((uint64 *)&result + 1) = 0;
    *(double *)&result = 1.0 - (1.0 - amount_1) * ((1.0 - amount_1) * (1.0 - amount_1));
    return result;
}

// Blends two colours according to position within a range.
int64 interpolate_rgb_by_row(uint32 arg_1, uint32 arg_2, int arg_3, int arg_4) {
    uint32 value_1, value_2;

    if (arg_3 > 0 && arg_1 != arg_2 && arg_4 >= 2) {
        value_1 = arg_4 - 1;
        if (arg_3 >= value_1) {
            return arg_2;
        } else {
            value_2 = ((arg_3 << 8) + (value_1 >> 1)) / value_1;
            return ((value_2 * (arg_2 & 0xFF00FF) + (256 - value_2) * (arg_1 & 0xFF00FF) + 8388736) >> 8) & 0xFF00FF |
                   ((value_2 * (arg_2 & 0xFF00) + (256 - value_2) * (arg_1 & 0xFF00) + 0x8000) >> 8) & 0xFF00;
        }
    }
    return arg_1;
}

// Computes four Catmull-Rom interpolation weights.
int64 compute_cubic_weights(int arg_1, float *pointer_1) {
    Vec128 vector_1;
    int64 result;

    vector_1.m128_f32[0] = (float)((float)((float)arg_1 + 0.5) / 1.75) + 0.5;
    result = (uint32)((int)vector_1.m128_f32[0] - 2);
    vector_1.m128_f32[0] = vector_1.m128_f32[0] - v_cvtdq2ps(v_cvttps2dq(vector_1)).m128_f32[0];
    *pointer_1 = vector_1.m128_f32[0] * (float)((float)(vector_1.m128_f32[0] * (float)((float)(vector_1.m128_f32[0] * -0.5) + 1.0)) + -0.5);
    pointer_1[1] =
        (float)((float)(vector_1.m128_f32[0] * vector_1.m128_f32[0]) * (float)((float)(vector_1.m128_f32[0] * 1.5) + -2.5)) + 1.0;
    pointer_1[2] =
        vector_1.m128_f32[0] * (float)((float)(vector_1.m128_f32[0] * (float)((float)(vector_1.m128_f32[0] * -1.5) + 2.0)) + 0.5);
    pointer_1[3] = (float)(vector_1.m128_f32[0] * vector_1.m128_f32[0]) * (float)((float)(vector_1.m128_f32[0] * 0.5) + -0.5);
    return result;
}

// Alpha blends one colour onto a four byte pixel.
int64 blend_pixel_over(int64 arg_1, uint32 arg_2, int arg_3, int arg_4) {
    int value_1, value_3;
    char value_2;
    uint32 value_4, value_6;
    int64 value_5, result;

    value_1 = 255;
    value_2 = 16;
    value_3 = 255 - arg_4;
    if (!math_int_30e870)
        value_1 = AT(uint8, arg_1, 3);
    value_4 = 255 * arg_4 + value_3 * AT(uint8, arg_1, 3) + 127;
    value_5 = 0;
    value_6 = value_4 / 0xFF;
    result = value_4 / 0x1FE;
    while (value_5 != 3) {
        result = (arg_3 * (uint8)(arg_2 >> value_2) + value_3 * (value_1 * (uint32)AT(uint8, arg_1, value_5) / 0xFF) + 127) / 0xFF;
        if (!math_int_30e870 && value_4 >= 0xFF)
            result = (value_4 / 0x1FE + 255 * (uint32)result) / value_6;
        if ((uint32)result >= 0xFF)
            result = 255;
        value_2 -= 8;
        *(uint8 *)(arg_1 + value_5++) = result;
    }
    AT(uint8, arg_1, 3) = value_6;
    return result;
}

// ============================================================================
//  Noise And Random
// ============================================================================

// Returns a random number from a self-seeded xorshift generator. Careful: this C does not know where the
// original gets rbp from; the ELF uses the exact code.
uint64 get_random_number() {
    int64 value_2;
    uint64 current_random_number_state, value_1;

    current_random_number_state = random_number_state;
    if (!random_number_state) {
        current_random_number_state = AT(uint64, loader_arguments, 256) ^ AT(uint64, loader_arguments, 24) ^
                                          AS(uint64, clock_gettime_function) ^ (0x9E3779B97F4A7C15LL * (uint64)&value_2) ^
                                          (uint32)menu_frame_counter |
                                      1;
    }
    value_1 = current_random_number_state ^ (current_random_number_state << 13) ^
              ((current_random_number_state ^ (current_random_number_state << 13)) >> 7);
    random_number_state = value_1 ^ (value_1 << 17);
    return (uint64)random_number_state >> 11;
}

// Returns a random number below a limit.
int64 get_random_below(uint32 arg_1) {
    uint32 value_1;

    value_1 = outfit_random_state ^ (outfit_random_state << 13) ^ ((outfit_random_state ^ (uint32)(outfit_random_state << 13)) >> 17);
    outfit_random_state = value_1 ^ (32 * value_1);
    if (arg_1)
        return (value_1 ^ (32 * value_1)) % arg_1;
    else
        return 0;
}

// Returns a xorshift random number below a limit.
int64 get_random_below_1049e0(uint32 arg_1) {
    uint32 value_1;

    value_1 = vehicle_mod_random_state ^ (vehicle_mod_random_state << 13) ^
              ((vehicle_mod_random_state ^ (uint32)(vehicle_mod_random_state << 13)) >> 17);
    vehicle_mod_random_state = value_1 ^ (32 * value_1);
    if (arg_1)
        return (value_1 ^ (32 * value_1)) % arg_1;
    else
        return 0;
}

// Advances an xorshift random generator.
int64 next_random_number(void) {
    int64 result;

    result = (uint32)drone_status_block ^ ((uint32)drone_status_block << 13) ^
             (((uint32)drone_status_block ^ ((uint32)drone_status_block << 13)) >> 17);
    LOW32(drone_status_block) = result ^ (32 * (drone_status_block ^ ((uint32)drone_status_block << 13) ^
                                                (((uint32)drone_status_block ^ ((uint32)drone_status_block << 13)) >> 17)));
    return result;
}

// Advances a linear congruential generator and returns a value in -1..1.
float random_signed_float(uint32 *model_hash) {
    uint32 value_1;

    value_1 = 1664525 * *model_hash + 1013904223;
    *model_hash = value_1;
    return (float)((float)(value_1 >> 8) * 0.00000011920929) + -1.0;
}

// Sums several octaves of value noise, optionally ridged.
float get_fractal_noise(uint32 arg_1, int arg_2, int arg_3, float amount_1, float amount_2) {
    float amount_3, amount_4, amount_5, value_noise, amount_6, amount_7;

    amount_3 = 0.5;
    amount_4 = 0.0;
    amount_5 = 0.0;
    while (arg_2-- != 0) {
        amount_7 = amount_5;
        amount_6 = amount_1;
        value_noise = get_value_noise(arg_1, amount_1, amount_2);
        if (arg_3)
            value_noise = 1.0 - fabs((float)(value_noise * 2.0) + -1.0);
        arg_1 += 7;
        amount_2 = (float)(2.03 * amount_2) + -1.7;
        amount_4 = (float)(amount_3 * value_noise) + amount_4;
        amount_5 = amount_3 + amount_7;
        amount_1 = (float)(2.03 * amount_6) + 3.0999999;
        amount_3 = amount_3 * 0.5;
    }
    return amount_4 / amount_5;
}

// Smoothly interpolated 2D value noise.
float get_value_noise(uint32 arg_1, float amount_1, float amount_2) {
    int value_1, value_2, value_3;
    float amount_3, hash_noise_value_2, amount_4, hash_noise_value_3, hash_noise_value_4;

    value_1 = (int)(float)(amount_1 + 1000.0);
    value_2 = (int)(float)(amount_2 + 1000.0);
    value_3 = value_1 - 1000;
    amount_4 = amount_1 - (float)(value_1 - 1000);
    amount_3 = amount_2 - (float)(value_2 - 1000);
    hash_noise_value_2 = hash_noise_value(value_1 - 1000, value_2 - 1000, arg_1);
    value_1 -= 999;
    hash_noise_value_3 = hash_noise_value(value_1, value_2 - 1000, arg_1);
    value_2 -= 999;
    hash_noise_value_4 = hash_noise_value(value_3, value_2, arg_1);
    return (float)((float)((float)(amount_3 * amount_3) * (float)((float)(amount_3 * -2.0) + 3.0)) *
                   (float)((float)((float)((float)(amount_4 * amount_4) * (float)((float)(-2.0 * amount_4) + 3.0)) *
                                   (float)((float)((float)(hash_noise_value_2 - hash_noise_value_3) - hash_noise_value_4) +
                                           hash_noise_value(value_1, value_2, arg_1))) +
                           (float)(hash_noise_value_4 - hash_noise_value_2))) +
           (float)((float)((float)((float)(amount_4 * amount_4) * (float)((float)(-2.0 * amount_4) + 3.0)) *
                           (float)(hash_noise_value_3 - hash_noise_value_2)) +
                   hash_noise_value_2);
}

// Value noise that wraps around on one axis.
float get_tiled_value_noise(int arg_1, uint32 arg_2, float amount_1, float amount_2) {
    int value_1, value_2, value_4, value_5;
    int16 value_3;
    float hash_noise_value_2, amount_3, hash_noise_value_3, amount_4, hash_noise_value_4, hash_noise_value_5;

    value_1 = (int)(float)(amount_1 + 1000.0);
    value_2 = value_1 - 1000;
    value_3 = (int16)(((int)(float)(amount_2 + 1000.0) - 1000) % arg_1 + arg_1) % (int16)arg_1;
    value_4 = value_3;
    value_5 = (int16)(value_3 + 1) % (int16)arg_1;
    amount_4 = amount_1 - (float)(value_1 - 1000);
    amount_3 = amount_2 - (float)((int)(float)(amount_2 + 1000.0) - 1000);
    hash_noise_value_2 = hash_noise_value(value_1 - 1000, value_3, arg_2);
    value_1 -= 999;
    hash_noise_value_3 = hash_noise_value_2;
    hash_noise_value_4 = hash_noise_value(value_1, value_4, arg_2);
    hash_noise_value_5 = hash_noise_value(value_2, value_5, arg_2);
    return (float)((float)((float)(amount_3 * amount_3) * (float)((float)(amount_3 * -2.0) + 3.0)) *
                   (float)((float)((float)((float)(amount_4 * amount_4) * (float)((float)(-2.0 * amount_4) + 3.0)) *
                                   (float)((float)((float)(hash_noise_value_3 - hash_noise_value_4) - hash_noise_value_5) +
                                           hash_noise_value(value_1, value_5, arg_2))) +
                           (float)(hash_noise_value_5 - hash_noise_value_3))) +
           (float)((float)((float)((float)(amount_4 * amount_4) * (float)((float)(-2.0 * amount_4) + 3.0)) *
                           (float)(hash_noise_value_4 - hash_noise_value_3)) +
                   hash_noise_value_3);
}

// Advances a linear congruential generator and returns 0..1.
float random_unit_float(uint32 *pointer_1) {
    uint32 value_1;

    value_1 = 1664525 * *pointer_1 + 1013904223;
    *pointer_1 = value_1;
    return (float)(value_1 >> 8) * 0.000000059604645;
}

// Returns a pseudo random number between two bounds.
float random_float_in_range(float amount_1, float amount_2) {
    random_float_state ^=
        (random_float_state << 13) ^ ((random_float_state ^ (uint32)(random_float_state << 13)) >> 17) ^
        (32 * (random_float_state ^ (random_float_state << 13) ^ ((random_float_state ^ (uint32)(random_float_state << 13)) >> 17)));
    return amount_1 + (float)((float)((float)(amount_2 - amount_1) * (float)((uint32)random_float_state >> 8)) * 0.000000059604645);
}

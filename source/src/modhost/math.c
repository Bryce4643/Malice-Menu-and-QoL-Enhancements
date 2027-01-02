// ============================================================================
//  Math
//  Mathematics: sine, roots, powers, vectors.
//
//  In this file:
//    Math                                         301
// ============================================================================

#include "functions.h"

// ============================================================================
//  Math
// ============================================================================

// Probably: import thunk of a math library routine.
int64 import_thunk_math_260(void) {
    return ((int64 (*)())0xA7EB260)();
}

// Probably: import thunk of a second math library routine.
int64 import_thunk_math_1d8(void) {
    return ((int64 (*)())0xA7EB1D8)();
}

// Probably: import thunk of a math library routine.
int64 import_thunk_math_288(void) {
    return ((int64 (*)())0xA7EB288)();
}

// Probably: import thunk of a math library routine.
int64 import_thunk_math_1a0(void) {
    return ((int64 (*)())0xA7EB1A0)();
}

// Probably: import thunk of a math library routine.
int64 import_thunk_math_190(void) {
    return ((int64 (*)())0xA7EB190)();
}

// Probably: import thunk of a math library routine.
int64 import_thunk_math_1b0(void) {
    return ((int64 (*)())0xA7EB1B0)();
}

// Probably: import thunk of a math library routine.
int64 import_thunk_math_1c0(void) {
    return ((int64 (*)())0xA7EB1C0)();
}

// Probably: import thunk of a float math routine.
int64 import_thunk_math_268(void) {
    return ((int64 (*)())0xA7EB268)();
}

// Probably: import thunk of a float math routine.
int64 import_thunk_math_1e0(void) {
    return ((int64 (*)())0xA7EB1E0)();
}

// Probably: import thunk of a math library routine.
int64 import_thunk_math_290(void) {
    return ((int64 (*)())0xA7EB290)();
}

// Probably: import thunk of a math library routine.
int64 import_thunk_math_1a8(void) {
    return ((int64 (*)())0xA7EB1A8)();
}

// Probably: import thunk of a math library routine.
int64 import_thunk_math_198(void) {
    return ((int64 (*)())0xA7EB198)();
}

// Probably: import thunk of a math library routine.
int64 import_thunk_math_1b8(void) {
    return ((int64 (*)())0xA7EB1B8)();
}

// Probably: import thunk of a math library routine.
int64 import_thunk_math_1c8(void) {
    return ((int64 (*)())0xA7EB1C8)();
}

// Probably: import thunk of a double math routine.
int64 import_thunk_math_250(void) {
    return ((int64 (*)())0xA7EB250)();
}

// Probably: import thunk of a math library routine.
int64 import_thunk_math_258(void) {
    return ((int64 (*)())0xA7EB258)();
}

// Probably: import thunk of a math library routine.
int64 import_thunk_math_1e8(void) {
    return ((int64 (*)())0xA7EB1E8)();
}

// Probably: import thunk of a math library routine.
int64 import_thunk_math_1f0(void) {
    return ((int64 (*)())0xA7EB1F0)();
}

// Probably: import thunk of a math library routine.
int64 import_thunk_math_220(void) {
    return ((int64 (*)())0xA7EB220)();
}

// Probably: import thunk of a math library routine.
int64 import_thunk_math_228(void) {
    return ((int64 (*)())0xA7EB228)();
}

// Probably: import thunk of a math library routine.
int64 import_thunk_math_238(void) {
    return ((int64 (*)())0xA7EB238)();
}

// Probably: import thunk of a math library routine.
int64 import_thunk_math_208(void) {
    return ((int64 (*)())0xA7EB208)();
}

// Probably: import thunk of a math library routine.
int64 import_thunk_math_210(void) {
    return ((int64 (*)())0xA7EB210)();
}

// Sets the exponent to zero and, for non-zero input, splits it into fraction and exponent.
int64 frexp_or_zero(uint32 *pointer_1, double amount_1) {
    int64 result;

    *pointer_1 = 0;
    if (amount_1 != 0.0)
        frexp(pointer_1, amount_1);
    return result;
}

// Splits a double into a fraction and a power of two.
double frexp(uint32 *pointer_1, double amount_1) {
    double amount_2;

    memcpy_import();
    if ((~*(uint64 *)&amount_2 & 0x7FF0000000000000LL) != 0) {
        memcpy_import();
        if ((*(uint64 *)&amount_2 & 0x7FF0000000000000LL) == 0) {
            memcpy_import();
            *pointer_1 = -64;
        }
        memcpy_import();
        *pointer_1 = *pointer_1 + ((*(uint64 *)&amount_2 >> 52) & 0x7FF) - 1022;
        memcpy_import();
        memcpy_import();
        return amount_2;
    }
    return amount_1;
}

// Multiplies a double by a power of two, handling out of range exponents.
double scalbn(int arg_1, double amount_1) {
    int value_1;
    double result, amount_2;
    bool value_2;

    value_1 = arg_1;
    if (arg_1 < 1024) {
        if (arg_1 > -1023) {
        LABEL_9:
            memcpy_import();
            return amount_1 * amount_2;
        } else {
            while (1) {
                memcpy_import();
                result = amount_1 * amount_2;
                if (amount_1 * amount_2 == *(double *)&long_16d148)
                    break;
                amount_1 = amount_1 * amount_2;
                value_2 = value_1 < -2044;
                value_1 += 1022;
                if (!value_2)
                    goto LABEL_9;
            }
        }
    } else {
        while (1) {
            memcpy_import();
            result = amount_1 * amount_2;
            if (amount_1 * amount_2 == *(double *)&long_16d148)
                break;
            amount_1 = amount_1 * amount_2;
            memcpy_import();
            if ((~*(uint64 *)&amount_2 & 0x7FF0000000000000LL) == 0)
                return amount_1;
            value_2 = (uint32)value_1 <= 0x7FE;
            value_1 -= 1023;
            if (value_2)
                goto LABEL_9;
        }
    }
    return result;
}

// Wrapper that scales a double by a power of two.
int64 ldexp(int64 arg_1, double amount_1) {
    int64 result;

    scalbn(arg_1, amount_1);
    return result;
}

// Splits a double into its whole and fractional parts.
vec_f4 modf(double *pointer_1, vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    int64 value_1, value_2;
    double amount_1;
    Vec128 vector_2;

    memcpy_import();
    value_1 = *(uint128 *)&PUT_DOWN(mm_cmpgt_sd((Vec128)(uint64)math_long_16d0b0, mm_and_pd((Vec128)block_16b0e0, vector_1)));
    if ((~value_2 & 0x7FF0000000000000LL) != 0)
        amount_1 = (double)(int)vector_1.m128d_f64[0];
    else
        amount_1 = vector_1.m128d_f64[0];
    *(uint64 *)pointer_1 = ~value_1 & *(uint64 *)&vector_1.m128d_f64[0] | *(uint64 *)&amount_1 & value_1;
    memcpy_import();
    vector_2 = AS(Vec128, 0);
    if ((value_2 & 0x7FF0000000000000LL) != 0x7FF0000000000000LL) {
        vector_2.m128d_f64[1] = vector_1.m128d_f64[1];
        vector_2.m128d_f64[0] = vector_1.m128d_f64[0] - *pointer_1;
    }
    return AS(vec_f4, mm_or_pd(mm_and_pd(vector_2, (Vec128)block_16b0e0), mm_and_pd(vector_1, (Vec128)block_16c180)));
}

// Probably: reduces a double by a constant period using the rounded quotient.
int128 fmod_by_constant(vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    int128 wide_1, value_2;
    int value_1;
    double amount_1, amount_2;
    uint64 value_3;

    amount_2 = *(double *)vector_1.m128_u64;
    import_thunk_math_220();
    *((uint64 *)&wide_1 + 1) = vector_1.m128_u64[1];
    *(double *)&wide_1 = *(double *)vector_1.m128_u64 / *(double *)&math_long_16d110;
    value_1 = (int)(data_16b370[*(double *)vector_1.m128_u64 / *(double *)&math_long_16d110 < 0.0] +
                    *(double *)vector_1.m128_u64 / *(double *)&math_long_16d110);
    if (*(double *)&math_long_16d130 <=
        AS_DOUBLE(AS_UINT64(*(double *)vector_1.m128_u64 / *(double *)&math_long_16d110 - (double)value_1) & block_16b0e0))
        return wide_1;
    amount_1 = *(double *)&long_16d188;
    *(double *)&value_3 = (double)value_1;
    import_thunk_math_250();
    value_2 = value_3;
    wide_1 = (uint64)wide_1;
    if (amount_1 != amount_2)
        return wide_1;
    return value_2;
}

// Probably: passes a double to an imported math routine.
int64 call_math_import_for_double(double amount_1) {
    return import_thunk_math_250();
}

// Probably: handles small magnitudes of a double specially before a math step.
int64 expm1_or_passthrough(double amount_1, double amount_2, double amount_3) {
    double amount_4;
    int64 result;

    *(uint64 *)&amount_4 = block_16b0e0 & *(uint64 *)&amount_1;
    if (*(double *)&math_long_16d350 <= amount_4)
        add_constant_to_double(amount_4, amount_1);
    return result;
}

// Probably: adds a constant to a double.
double add_constant_to_double(double amount_1, double amount_2) {
    import_thunk_math_1e8();
    return amount_2 + *(double *)&long_16d040;
}

// Probably: adds one to a value and calls a correction unless precision is lost.
int64 compute_log1p_guarded(double amount_1, double amount_2) {
    double amount_3;
    int64 result;

    amount_3 = amount_1 + *(double *)&long_16d138;
    if (amount_3 != *(double *)&long_16d138)
        return correct_log_rounding(amount_3, *(double *)&long_16d138, amount_1);
    return result;
}

// Scales a result by the ratio of the true input to the rounded one.
double correct_log_rounding(double result, double amount_1, double amount_2) {
    double amount_3;

    amount_3 = *(double *)&long_16d040 + result;
    import_thunk_math_220();
    if (amount_3 != amount_2)
        return result * amount_2 / amount_3;
    return result;
}

extern _UNKNOWN inside_3a75e;

// Probably: calls a hyperbolic helper only for magnitudes below a limit. Careful: it goes on inside of another
// function, and this C does not show what it hands over; the ELF uses the exact code.
int64 compute_sinh_guarded(double amount_1, double amount_2) {
    if (*(double *)&math_long_16d350 > AS_DOUBLE(block_16b0e0 & *(uint64 *)&amount_1))
        continue_at(inside_3a75e);
    return ((int128 (*)())halve_exp_difference)();
}

// Probably: computes half of a difference, as in a hyperbolic sine.
int128 halve_exp_difference(vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    int128 value_1;

    import_thunk_math_1e8();
    import_thunk_math_1e8();
    *((uint64 *)&value_1 + 1) = vector_1.m128_u64[1];
    *(double *)&value_1 = (*(double *)vector_1.m128_u64 - -*(double *)vector_1.m128_u64) * *(double *)&long_16d1c8;
    return value_1;
}

// Probably: returns a value minus itself times a constant for out of range input.
double make_nan_or_zero(double amount_1) {
    import_thunk_math_1e8();
    import_thunk_math_1e8();
    return (amount_1 - amount_1) * *(double *)&long_16d1c8;
}

// Probably: calls a helper only when a double lies inside a given range.
int64 check_atanh_domain(double amount_1, double amount_2) {
    int64 result;

    if (*(double *)&math_long_16d350 <= AS_DOUBLE(block_16b0e0 & *(uint64 *)&amount_1) && amount_1 <= *(double *)&math_long_16d358 &&
        *(double *)&long_16d238 <= amount_1)
        return ((int128 (*)())compute_ratio_difference_sum)();
    return result;
}

// Computes a difference divided by a sum, as in a hyperbolic tangent.
int128 compute_ratio_difference_sum(double amount_1, double amount_2, vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    int128 value_1;
    double amount_3;

    import_thunk_math_1e8();
    *(uint64 *)&amount_3 = block_16c180 ^ vector_1.m128_u64[0];
    import_thunk_math_1e8();
    *((uint64 *)&value_1 + 1) = vector_1.m128_u64[1];
    import_thunk_math_1e8();
    import_thunk_math_1e8();
    *(double *)&value_1 = (*(double *)vector_1.m128_u64 - amount_3) / (amount_3 + *(double *)vector_1.m128_u64);
    return value_1;
}

// Computes the inverse hyperbolic sine keeping the sign of the input.
vec_f4 asinh(vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2, vector_3;

    vector_2 = mm_and_pd((Vec128)block_16b0e0, vector_1);
    if (vector_2.m128d_f64[0] <= *(double *)&math_long_16cff0) {
        vector_2.m128d_f64[1] = vector_1.m128d_f64[1];
        vector_2.m128d_f64[0] =
            vector_1.m128d_f64[0] * vector_1.m128d_f64[0] /
                (crt_sqrt(vector_1.m128d_f64[0] * vector_1.m128d_f64[0] + *(double *)&long_16d138) + *(double *)&long_16d138) +
            vector_2.m128d_f64[0];
        vector_3 = vector_2;
        compute_log1p_guarded(vector_2.m128d_f64[0], vector_2.m128d_f64[0]);
    } else {
        vector_3.m128d_f64[1] = vector_2.m128d_f64[1];
        import_thunk_math_220();
        vector_3.m128d_f64[0] = vector_2.m128d_f64[0] + *(double *)&math_long_16d2b0;
    }
    return AS(vec_f4, mm_or_pd(mm_and_pd(vector_3, (Vec128)block_16b0e0), mm_and_pd(vector_1, (Vec128)block_16c180)));
}

// Probably: computes an inverse hyperbolic function with a square root and large-value shortcut.
double acosh(double amount_1) {
    double result;

    if (amount_1 <= *(double *)&math_long_16cff0) {
        result = crt_sqrt(amount_1 * amount_1 + *(double *)&long_16d040) + amount_1;
        import_thunk_math_220();
    } else {
        import_thunk_math_220();
        return amount_1 + *(double *)&math_long_16d2b0;
    }
    return result;
}

// Computes the inverse hyperbolic tangent keeping the sign.
vec_f4 atanh(vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2;
    double amount_1;

    vector_2 = mm_and_pd(vector_1, (Vec128)block_16b0e0);
    amount_1 = *(double *)&long_16d138 - vector_2.m128d_f64[0];
    vector_2.m128d_f64[0] = (vector_2.m128d_f64[0] + vector_2.m128d_f64[0]) / (*(double *)&long_16d138 - vector_2.m128d_f64[0]);
    compute_log1p_guarded(vector_2.m128d_f64[0], amount_1);
    vector_2.m128d_f64[0] = vector_2.m128d_f64[0] * *(double *)&long_16d1c8;
    return AS(vec_f4, mm_or_pd(mm_and_pd(vector_2, (Vec128)block_16b0e0), mm_andn_pd((Vec128)block_16b0e0, vector_1)));
}

// Calls the cube root routine unless the input is zero.
int64 cbrt_if_nonzero(double amount_1) {
    int64 result;

    if (amount_1 != 0.0)
        return AS(int64, ((vec_f4 (*)())cbrt)());
    return result;
}

// Probably: refines a root by polynomial steps, keeping the sign, likely a cube root.
vec_f4 cbrt(vec_f4 result_in) {
    Vec128 result = {.f4 = result_in};
    Vec128 vector_1, vector_2;
    int64 value_1;

    memcpy_import();
    if ((~value_1 & 0x7FF0000000000000LL) != 0) {
        vector_2 = mm_and_pd(result, (Vec128)block_16b0e0);
        import_thunk_math_250();
        vector_1.m128d_f64[1] = vector_2.m128d_f64[1];
        vector_1.m128d_f64[0] = (vector_2.m128d_f64[0] * vector_2.m128d_f64[0] * vector_2.m128d_f64[0] - vector_2.m128d_f64[0]) /
                                    (*(double *)&math_long_16d088 * vector_2.m128d_f64[0] * vector_2.m128d_f64[0]) +
                                vector_2.m128d_f64[0];
        return AS(vec_f4, mm_or_pd(mm_andn_pd((Vec128)block_16b0e0, result), mm_and_pd(vector_1, (Vec128)block_16b0e0)));
    }
    return AS(vec_f4, result);
}

// Rounds a float to the nearest integer away from zero.
int64 round_float_to_int(float amount_1) {
    return (uint32)(int)(float)(amount_1 + data_16d108[amount_1 < 0.0]);
}

// Returns the square root of a double.
double crt_sqrt(double amount_1) {
    return sqrt(amount_1);
}

// Returns the length of a two-dimensional vector of doubles.
double hypot(double amount_1, double amount_2) {
    return sqrt(amount_1 * amount_1 + amount_2 * amount_2);
}

// Writes the sine and cosine of an angle to two outputs.
void compute_sincos_floats(float *pointer_1, float *pointer_2, float amount_1) {
    import_thunk_math_268();
    *pointer_1 = amount_1;
    import_thunk_math_1e0();
    *pointer_2 = amount_1;
}

// Returns the length of a two-dimensional float vector.
float hypotf(float amount_1, float amount_2) {
    return fsqrt((float)(amount_1 * amount_1) + (float)(amount_2 * amount_2));
}

// Converts an RGB colour into a perceptual colour space.
vec_f4 convert_color_to_perceptual(int arg_1) {
    float amount_1, amount_2, amount_3, amount_4, amount_5, amount_6, amount_7, amount_8, amount_9, amount_10, amount_11, amount_12,
        amount_13, amount_14;
    float amount_15;
    Vec128 vector_1, vector_2, vector_3, vector_4;

    amount_1 = (float)BYTE2(arg_1) / *(float *)&int_16c898;
    amount_2 = *(float *)&math_int_16c8a4;
    if (*(float *)&math_int_16c8a4 >= amount_1) {
        amount_3 = amount_1 / *(float *)&math_int_16c954;
    } else {
        amount_3 = (float)(amount_1 + *(float *)&int_16c7d4) / *(float *)&math_int_16c8f4;
        import_thunk_math_258();
        amount_2 = *(float *)&math_int_16c8a4;
    }
    amount_14 = amount_3;
    amount_4 = (float)BYTE1(arg_1) / *(float *)&int_16c898;
    if (amount_2 >= amount_4) {
        amount_6 = amount_4 / *(float *)&math_int_16c954;
    } else {
        amount_5 = (float)(amount_4 + *(float *)&int_16c7d4) / *(float *)&math_int_16c8f4;
        import_thunk_math_258();
        amount_2 = *(float *)&math_int_16c8a4;
        amount_6 = amount_5;
    }
    amount_7 = (float)(uint8)arg_1 / *(float *)&int_16c898;
    amount_13 = amount_6;
    if (amount_2 >= amount_7) {
        amount_8 = amount_7 / *(float *)&math_int_16c954;
    } else {
        amount_8 = (float)(amount_7 + *(float *)&int_16c7d4) / *(float *)&math_int_16c8f4;
        import_thunk_math_258();
        amount_6 = amount_13;
    }
    amount_9 = amount_14;
    vector_1 = (Vec128)(uint32)math_int_16c850;
    vector_1.m128_f32[0] =
        (float)((float)(*(float *)&math_int_16c850 * amount_8) +
                (float)((float)(*(float *)&math_int_16c8d4 * amount_14) + (float)(*(float *)&math_int_16c830 * amount_6))) /
        *(float *)&math_int_16c60c;
    if (vector_1.m128_f32[0] <= *(float *)&math_int_16c994) {
        vector_1.m128_f32[0] = (float)(vector_1.m128_f32[0] * *(float *)&math_int_16c620) + *(float *)&math_int_16c75c;
    } else {
        import_thunk_math_258();
        amount_6 = amount_13;
        amount_9 = amount_14;
    }
    vector_4 = vector_1;
    amount_10 = (float)(*(float *)&math_int_16c958 * amount_8) +
                (float)((float)(*(float *)&math_int_16c9c0 * amount_9) + (float)(*(float *)&math_int_16c854 * amount_6));
    if (amount_10 <= *(float *)&math_int_16c994) {
        amount_12 = (float)(amount_10 * *(float *)&math_int_16c620) + *(float *)&math_int_16c75c;
    } else {
        amount_11 = (float)(*(float *)&math_int_16c958 * amount_8) +
                    (float)((float)(*(float *)&math_int_16c9c0 * amount_9) + (float)(*(float *)&math_int_16c854 * amount_6));
        import_thunk_math_258();
        amount_6 = amount_13;
        amount_9 = amount_14;
        amount_12 = amount_11;
    }
    if ((float)((float)((float)(amount_8 * *(float *)&math_int_16c7fc) +
                        (float)((float)(amount_9 * *(float *)&math_int_16c7f8) + (float)(amount_6 * *(float *)&math_int_16c95c))) /
                *(float *)&math_int_16c6c4) > *(float *)&math_int_16c994) {
        amount_15 = amount_12;
        import_thunk_math_258();
        amount_12 = amount_15;
    }
    vector_2 = (Vec128)(uint32)math_int_16c92c;
    vector_2.m128_f32[0] = (float)(*(float *)&math_int_16c92c * amount_12) + *(float *)&int_16c800;
    vector_3 = vector_4;
    vector_3.m128_f32[0] = (float)(vector_4.m128_f32[0] - amount_12) * *(float *)&math_int_16c5e4;
    return AS(vec_f4, mm_insert_ps(vector_2, vector_3, 16));
}

// Tells whether vector values are finite.
char check_numbers_finite(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6, double amount_1, double amount_2,
                          double amount_3) {
    uint32 a5a;

    return mm_cvtsi128_si32((Vec128)mm_and_ps(mm_cmplt_ps((Vec128)a5a, (Vec128)(uint32)int_16c820),
                                              mm_cmplt_ps((Vec128)(uint32)int_16c81c, (Vec128)a5a))) &
           1;
}

// Checks that eight floats are all finite.
char are_draw_values_finite(vec_f4 vector_1_in, vec_f4 vector_2_in, vec_f4 vector_3_in, vec_f4 vector_4_in, vec_f4 vector_5_in,
                            vec_f4 vector_6_in, vec_f4 vector_7_in, vec_f4 vector_8_in, int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4,
                            int64 arg_5, int64 arg_6, int arg_7) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2 = {.f4 = vector_2_in};
    Vec128 vector_3 = {.f4 = vector_3_in};
    Vec128 vector_4 = {.f4 = vector_4_in};
    Vec128 vector_5 = {.f4 = vector_5_in};
    Vec128 vector_6 = {.f4 = vector_6_in};
    Vec128 vector_7 = {.f4 = vector_7_in};
    Vec128 vector_8 = {.f4 = vector_8_in};
    Vec128 vector_9, vector_10;

    vector_9 =
        mm_and_ps(mm_insert_ps(mm_insert_ps(mm_insert_ps(vector_2, vector_1, 16), vector_3, 32), vector_4, 48), (Vec128)block_16bde0);
    vector_10 =
        mm_and_ps(mm_insert_ps(mm_insert_ps(mm_insert_ps(vector_5, vector_6, 16), vector_7, 32), vector_8, 48), (Vec128)block_16bde0);
    return (mm_movemask_epi8(mm_packs_epi32(
                (Vec128)mm_or_ps(mm_cmpunord_ps(vector_9, (Vec128)block_16b970), mm_cmpeq_ps(vector_9, (Vec128)block_16b970)),
                (Vec128)mm_or_ps(mm_cmpunord_ps(vector_10, (Vec128)block_16b970), mm_cmpeq_ps(vector_10, (Vec128)block_16b970)))) == 0) &
           (AS_FLOAT(arg_7 & block_16bde0) != *(float *)&int_16c7dc);
}

// Stores the smaller of two numbers and returns one.
int64 store_smaller_value(uint32 *pointer_1, uint32 arg_1, int64 arg_2, uint32 arg_3) {
    uint32 value_1;

    value_1 = arg_3;
    if (arg_1 < arg_3)
        value_1 = arg_1;
    memcpy_import();
    *pointer_1 = value_1;
    return 1;
}

// Computes a 64 bit hash of a string.
uint64 hash_string_64(int64 arg_1) {
    uint64 strlen_2, value_2, value_4, value_11, value_12, value_13, value_15, value_16, value_17;
    int64 value_1, value_3, value_5, value_6, value_14;
    char value_7;
    uint8 value_8, value_10;
    bool value_9;
    uint128 buffer_1[4];

    strlen_2 = strlen();
    value_1 = 0;
    value_2 = 0;
    value_3 = 0;
    while (1) {
        buffer_1[0] = 0;
        value_4 = arg_1 + value_2;
        value_5 = 0;
        value_6 = 0;
        do {
            if (value_2 + value_6 >= strlen_2)
                break;
            value_7 = AT(uint8, value_4, value_6);
            value_8 = value_7 - 65;
            if (value_7 == 92)
                value_7 = 47;
            value_9 = value_8 < 0x1Au;
            value_10 = AT(uint8, value_4, value_6) | 0x20;
            if (!value_9)
                value_10 = value_7;
            *(uint64 *)((char *)buffer_1 + (value_6++ & 0xFFFFFFFFFFFFFFF8LL)) |= (uint64)value_10 << (value_5 & 0x38);
            value_5 += 8;
        } while (value_6 != 16);
        value_2 += 16LL;
        value_11 = value_2 <= strlen_2 ? 0LL
                                       : 0x87C37B91114253D5LL * ((0x4E8B26FE00000000LL * *((uint64 *)&buffer_1[0] + 1)) |
                                                                 ((uint64)(0x4CF5AD432745937FLL * *((uint64 *)&buffer_1[0] + 1)) >> 31));
        value_12 = value_1 ^ value_11;
        value_13 = value_3 ^ (0x4CF5AD432745937FLL * ((0x88A129EA80000000LL * *(uint64 *)&buffer_1[0]) |
                                                      ((0x87C37B91114253D5LL * *(uint64 *)&buffer_1[0]) >> 33)));
        if (value_2 > strlen_2)
            break;
        value_14 = 5 * (value_12 + __ROL8__(value_13, 27));
        value_3 = value_14 + 1390208809;
        value_1 =
            5 * (__ROL8__(value_12 ^ (0x87C37B91114253D5LL * ((0x4E8B26FE00000000LL * *((uint64 *)&buffer_1[0] + 1)) |
                                                              ((uint64)(0x4CF5AD432745937FLL * *((uint64 *)&buffer_1[0] + 1)) >> 31))),
                          31) +
                 value_14 + 1390208809) +
            944331445;
    }
    value_15 = strlen_2 ^ value_12;
    value_16 = value_15 + (strlen_2 ^ value_13);
    value_17 = 0xC4CEB9FE1A85EC53LL * ((0xFF51AFD7ED558CCDLL * ((value_16 + value_15) ^ ((value_16 + value_15) >> 33))) ^
                                       ((0xFF51AFD7ED558CCDLL * ((value_16 + value_15) ^ ((value_16 + value_15) >> 33))) >> 33));
    return ((0xC4CEB9FE1A85EC53LL *
             ((0xFF51AFD7ED558CCDLL * (value_16 ^ (value_16 >> 33))) ^ ((0xFF51AFD7ED558CCDLL * (value_16 ^ (value_16 >> 33))) >> 33))) ^
            ((0xC4CEB9FE1A85EC53LL *
              ((0xFF51AFD7ED558CCDLL * (value_16 ^ (value_16 >> 33))) ^ ((0xFF51AFD7ED558CCDLL * (value_16 ^ (value_16 >> 33))) >> 33))) >>
             33)) +
           (value_17 ^ (value_17 >> 33));
}

// Turns three angles in degrees into a rotation quaternion.
int64 convert_euler_to_quaternion(float *pointer_1, Vec128 *pointer_2) {
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, inserted, vector_7, vector_8;
    int64 result;
    float amount_1, amount_2;

    vector_1 = (Vec128) * (uint32 *)pointer_1;
    vector_1.m128_f32[0] = vector_1.m128_f32[0] * *(float *)&int_16ca34;
    import_thunk_math_1e0();
    vector_7 = vector_1;
    import_thunk_math_268();
    vector_8 = (Vec128)vector_1.m128_u32[0];
    vector_1.m128_f32[0] = pointer_1[1] * *(float *)&int_16ca34;
    amount_1 = vector_1.m128_f32[0];
    import_thunk_math_1e0();
    amount_2 = vector_1.m128_f32[0];
    import_thunk_math_268();
    vector_1.m128_f32[0] = *(float *)&int_16ca34 * pointer_1[2];
    import_thunk_math_1e0();
    result = import_thunk_math_268();
    vector_2 = vector_8;
    vector_2.m128_f32[0] = vector_8.m128_f32[0] * amount_2;
    vector_3 = vector_7;
    vector_4 = vector_7;
    vector_4.m128_f32[0] = vector_7.m128_f32[0] * amount_1;
    vector_3.m128_f32[0] = vector_7.m128_f32[0] * amount_2;
    vector_5 = vector_3;
    vector_6 = vector_8;
    vector_6.m128_f32[0] = vector_8.m128_f32[0] * amount_1;
    inserted = mm_insert_ps(mm_insert_ps((Vec128)vector_1.m128_u32[0], vector_2, 16), (Vec128)vector_1.m128_u32[0], 32);
    *pointer_2 = mm_add_ps(
        mm_mul_ps(mm_shuffle_ps(inserted, inserted, 138), mm_shuffle_ps(mm_insert_ps(vector_2, vector_4, 16), vector_5, 4)),
        mm_mul_ps(mm_insert_ps(mm_movelh_ps(mm_insert_ps(mm_xor_ps(vector_4, (Vec128)block_16c1e0), (Vec128)vector_1.m128_u32[0], 28),
                                            mm_xor_ps((Vec128)block_16c1e0, vector_6)),
                               (Vec128)vector_1.m128_u32[0], 48),
                  mm_insert_ps(inserted, vector_6, 48)));
    return result;
}

// Complex exponential.
double *PC_CALL cexp(int64 arg_1, int64 arg_2) {
    double amount_1, amount_2, amount_3, amount_4;

    amount_1 = *(double *)arg_2;
    amount_4 = AT(double, arg_2, 8);
    import_thunk_math_1e8();
    amount_2 = amount_1;
    amount_3 = amount_4;
    if (amount_4 != 0.0) {
        import_thunk_math_1d8();
        import_thunk_math_260();
        amount_3 = amount_4 * amount_2;
        amount_2 = amount_4 * amount_2;
    }
    *(double *)arg_1 = amount_2;
    AT(double, arg_1, 8) = amount_3;
    return (double *)arg_1;
}

// Complex exponential for floats.
uint64 PC_CALL cexpf(int64 arg_1) {
    double amount_1, amount_2;
    Vec128 vector_1, vector_2;
    Vec128 vector_3;

    amount_1 = *(float *)&arg_1;
    vector_3 = mm_cvtsi32_si128(HIGH32(arg_1));
    import_thunk_math_1e8();
    vector_1 = (Vec128)vector_3;
    amount_2 = amount_1;
    if (*(float *)vector_3.m128i_i32 != 0.0) {
        import_thunk_math_1d8();
        import_thunk_math_260();
        vector_1 = AS(Vec128, 0);
        vector_1.m128_f32[0] = *(float *)vector_3.m128i_i32 * amount_1;
        amount_2 = *(float *)vector_3.m128i_i32 * amount_1;
    }
    vector_2 = AS(Vec128, 0);
    vector_2.m128_f32[0] = amount_2;
    return mm_insert_ps(vector_2, vector_1, 16).m128_u64[0];
}

// Complex natural logarithm.
double *PC_CALL clog(int64 arg_1, int64 arg_2) {
    double amount_1;

    amount_1 = AT(double, arg_2, 8);
    *(double *)arg_1 = compute_complex_logarithm(AS(vec_f4, *(double *)arg_2), amount_1);
    AT(double, arg_1, 8) = amount_1;
    return (double *)arg_1;
}

// Complex natural logarithm for floats.
uint64 PC_CALL clogf(int64 arg_1) {
    Vec128 vector_1, vector_2;

    vector_1 = (Vec128)mm_cvtsi32_si128(arg_1);
    vector_2 = (Vec128)mm_cvtsi32_si128(HIGH32(arg_1));
    *(double *)vector_2.m128_u64 = vector_2.m128_f32[0];
    *(double *)vector_1.m128_u64 = compute_complex_logarithm(AS(vec_f4, vector_1.m128_f32[0]), *(double *)vector_2.m128_u64);
    return mm_movelh_ps(vector_1, vector_2).m128_u64[0];
}

// Complex base 10 logarithm.
Vec128 *PC_CALL clog10(int64 arg_1, int64 arg_2, uint64 *pointer_1, Vec128 *pointer_2) {
    Vec128 vector_1, vector_2;

    vector_1 = (Vec128)*pointer_1;
    vector_2 = (Vec128)pointer_1[1];
    vector_1.m128d_f64[0] = compute_complex_logarithm(AS(vec_f4, vector_1.m128d_f64[0]), vector_2.m128d_f64[0]);
    *pointer_2 = mm_div_pd(mm_unpacklo_pd(vector_1, vector_2), (Vec128)math_block_16c500);
    return pointer_2;
}

// Complex base 10 logarithm for floats.
int64 PC_CALL clog10f(int64 arg_1) {
    Vec128 vector_1, vector_2;
    int64 result;

    vector_1 = (Vec128)mm_cvtsi32_si128(arg_1);
    vector_2 = (Vec128)mm_cvtsi32_si128(HIGH32(arg_1));
    *(double *)vector_2.m128_u64 = vector_2.m128_f32[0];
    *(double *)vector_1.m128_u64 = compute_complex_logarithm(AS(vec_f4, vector_1.m128_f32[0]), *(double *)vector_2.m128_u64);
    *(double *)&result = *(double *)mm_movelh_ps(vector_1, vector_2).m128_u64 / *(double *)&math_block_16c500;
    return result;
}

// Complex square root.
double *PC_CALL csqrt(int64 arg_1, int64 arg_2) {
    double amount_1, amount_2;

    amount_1 = *(double *)arg_2;
    amount_2 = AT(double, arg_2, 8);
    compute_complex_square_root(*(double *)arg_2, amount_2);
    *(double *)arg_1 = amount_1;
    AT(double, arg_1, 8) = amount_2;
    return (double *)arg_1;
}

// Complex square root for floats.
uint64 PC_CALL csqrtf(int64 arg_1) {
    Vec128 vector_1, vector_2;

    vector_1 = (Vec128)mm_cvtsi32_si128(arg_1);
    *(double *)vector_1.m128_u64 = vector_1.m128_f32[0];
    vector_2 = (Vec128)mm_cvtsi32_si128(HIGH32(arg_1));
    *(double *)vector_2.m128_u64 = vector_2.m128_f32[0];
    compute_complex_square_root(*(double *)vector_1.m128_u64, *(double *)vector_2.m128_u64);
    return mm_movelh_ps(vector_1, vector_2).m128_u64[0];
}

// Complex hyperbolic sine.
Vec128 *PC_CALL csinh(int64 arg_1, int64 arg_2, double *pointer_1, Vec128 *pointer_2) {
    Vec128 vector_1, vector_2, vector_3;
    double amount_1;
    uint64 value_1;

    amount_1 = *pointer_1;
    value_1 = *((uint64 *)pointer_1 + 1);
    vector_1 = (Vec128) * (uint64 *)pointer_1;
    compute_sinh_guarded(vector_1.m128d_f64[0], *pointer_1);
    vector_3 = vector_1;
    import_thunk_math_1d8();
    vector_2 = (Vec128) * (uint64 *)&amount_1;
    vector_2.m128d_f64[0] = make_nan_or_zero(amount_1);
    import_thunk_math_260();
    *pointer_2 = mm_mul_pd(mm_unpacklo_pd(vector_3, vector_2), mm_unpacklo_pd((Vec128)value_1, (Vec128)value_1));
    return pointer_2;
}

// Complex hyperbolic sine for floats.
int64 PC_CALL csinhf(int64 arg_1) {
    Vec128 vector_1, vector_2;
    int64 result;
    uint64 value_1;

    vector_1 = (Vec128)mm_cvtsi32_si128(arg_1);
    vector_1.m128d_f64[0] = *(float *)vector_1.m128d_f64;
    *(double *)&value_1 = *((float *)&arg_1 + 1);
    compute_sinh_guarded(vector_1.m128d_f64[0], *((float *)&arg_1 + 1));
    vector_2 = vector_1;
    import_thunk_math_1d8();
    vector_1 = (Vec128) * (uint64 *)&vector_1.m128d_f64[0];
    vector_1.m128d_f64[0] = make_nan_or_zero(vector_1.m128d_f64[0]);
    import_thunk_math_260();
    *(double *)&result = mm_unpacklo_pd(vector_2, vector_1).m128d_f64[0] * mm_unpacklo_pd((Vec128)value_1, (Vec128)value_1).m128d_f64[0];
    return result;
}

// Complex hyperbolic cosine.
Vec128 *PC_CALL ccosh(int64 arg_1, int64 arg_2, double *pointer_1, Vec128 *pointer_2) {
    double amount_1, amount_2;
    Vec128 vector_1;
    uint64 value_1;

    amount_2 = *pointer_1;
    amount_1 = *pointer_1;
    value_1 = *((uint64 *)pointer_1 + 1);
    vector_1 = (Vec128) * (uint64 *)pointer_1;
    vector_1.m128d_f64[0] = make_nan_or_zero(vector_1.m128d_f64[0]);
    import_thunk_math_1d8();
    compute_sinh_guarded(amount_2, amount_1);
    import_thunk_math_260();
    *pointer_2 = mm_mul_pd(mm_unpacklo_pd(vector_1, (Vec128) * (uint64 *)&amount_2), mm_unpacklo_pd((Vec128)value_1, (Vec128)value_1));
    return pointer_2;
}

// Complex hyperbolic cosine for floats.
int64 PC_CALL ccoshf(int64 arg_1) {
    Vec128 vector_1;
    double amount_1, amount_2;
    int64 result;
    uint64 value_1;

    vector_1 = (Vec128)mm_cvtsi32_si128(arg_1);
    amount_2 = *(float *)vector_1.m128d_f64;
    amount_1 = *((float *)&arg_1 + 1);
    *(double *)&value_1 = *((float *)&arg_1 + 1);
    vector_1.m128d_f64[0] = make_nan_or_zero(*(float *)vector_1.m128d_f64);
    import_thunk_math_1d8();
    compute_sinh_guarded(amount_2, amount_1);
    import_thunk_math_260();
    *(double *)&result = mm_unpacklo_pd(vector_1, (Vec128) * (uint64 *)&amount_2).m128d_f64[0] *
                         mm_unpacklo_pd((Vec128)value_1, (Vec128)value_1).m128d_f64[0];
    return result;
}

// Complex hyperbolic tangent.
double *PC_CALL ctanh(int64 arg_1, int64 arg_2) {
    double amount_1;

    amount_1 = AT(double, arg_2, 8);
    *(double *)arg_1 = AS(double, compute_complex_hyperbolic_tangent(AS(vec_f4, *(double *)arg_2), AS(vec_f4, amount_1)));
    AT(double, arg_1, 8) = amount_1;
    return (double *)arg_1;
}

// Complex hyperbolic tangent for floats.
uint64 PC_CALL ctanhf(int64 arg_1) {
    Vec128 vector_1, vector_2;

    vector_1 = (Vec128)mm_cvtsi32_si128(arg_1);
    vector_2 = (Vec128)mm_cvtsi32_si128(HIGH32(arg_1));
    *(double *)vector_2.m128_u64 = vector_2.m128_f32[0];
    *(double *)vector_1.m128_u64 =
        AS(double, compute_complex_hyperbolic_tangent(AS(vec_f4, vector_1.m128_f32[0]), AS(vec_f4, *(double *)vector_2.m128_u64)));
    return mm_movelh_ps(vector_1, vector_2).m128_u64[0];
}

// Complex sine.
Vec128 *PC_CALL csin(double amount_1, double amount_2, int64 arg_1, int64 arg_2, int64 arg_3, Vec128 *pointer_1) {
    Vec128 vector_1, vector_2, vector_3;
    double amount_3;

    amount_3 = *(double *)arg_3;
    vector_3 = (Vec128)mm_xor_ps((Vec128)AT(uint64, arg_3, 8), (Vec128)block_16c180);
    compute_sinh_guarded(vector_3.m128d_f64[0], amount_2);
    import_thunk_math_1d8();
    vector_1.m128d_f64[1] = vector_3.m128d_f64[1];
    vector_1.m128d_f64[0] = make_nan_or_zero(vector_3.m128d_f64[0]);
    import_thunk_math_260();
    vector_2.m128d_f64[0] = -amount_3;
    vector_2.m128d_f64[1] = -0.0;
    *pointer_1 = mm_mul_pd(mm_unpacklo_pd(vector_1, vector_2), mm_unpacklo_pd((Vec128) * (uint64 *)&amount_3, vector_3));
    return pointer_1;
}

// Complex sine for floats.
int64 PC_CALL csinf(int64 arg_1, double amount_1) {
    Vec128 vector_1;
    Vec128 vector_2, vector_3;
    int64 result;
    uint64 value_1;

    *(double *)&value_1 = *(float *)&arg_1;
    vector_1 = (Vec128)mm_cvtsi32_si128(HIGH32(arg_1));
    *(double *)vector_1.m128_u64 = vector_1.m128_f32[0];
    vector_3 = (Vec128)mm_xor_ps(vector_1, (Vec128)block_16c180);
    compute_sinh_guarded(vector_3.m128d_f64[0], amount_1);
    import_thunk_math_1d8();
    vector_1.m128_u64[1] = *(uint64 *)&vector_3.m128d_f64[1];
    *(double *)vector_1.m128_u64 = make_nan_or_zero(vector_3.m128d_f64[0]);
    import_thunk_math_260();
    vector_2.m128d_f64[0] = -*(double *)&value_1;
    vector_2.m128d_f64[1] = -0.0;
    *(double *)&result = mm_unpacklo_pd((Vec128)vector_1, vector_2).m128d_f64[0] * mm_unpacklo_pd((Vec128)value_1, vector_3).m128d_f64[0];
    return result;
}

// Complex cosine.
Vec128 *PC_CALL ccos(double amount_1, double amount_2, int64 arg_1, int64 arg_2, uint64 *pointer_1, Vec128 *pointer_2) {
    Vec128 vector_1, vector_2;
    uint64 value_1;

    value_1 = *pointer_1;
    vector_1 = (Vec128)mm_xor_ps((Vec128)pointer_1[1], (Vec128)block_16c180);
    vector_2 = vector_1;
    vector_1.m128d_f64[0] = make_nan_or_zero(vector_1.m128d_f64[0]);
    import_thunk_math_1d8();
    compute_sinh_guarded(vector_2.m128d_f64[0], amount_2);
    import_thunk_math_260();
    *pointer_2 = mm_mul_pd(mm_unpacklo_pd(vector_1, vector_2), mm_unpacklo_pd((Vec128)value_1, (Vec128)value_1));
    return pointer_2;
}

// Complex cosine for floats. Careful: this C does not know where the original gets xmm1_8 from; the ELF uses the
// exact code.
int64 PC_CALL ccosf(int64 arg_1) {
    double amount_1;
    Vec128 vector_1;
    Vec128 vector_2, vector_3;
    int64 result;
    uint64 value_1;

    // Never set in the original either: leftovers of the registers.
    amount_1 = 0;
    *(double *)&value_1 = *(float *)&arg_1;
    vector_1 = (Vec128)mm_cvtsi32_si128(HIGH32(arg_1));
    *(double *)vector_1.m128_u64 = vector_1.m128_f32[0];
    vector_2 = (Vec128)mm_xor_ps(vector_1, (Vec128)block_16c180);
    vector_3 = vector_2;
    vector_2.m128d_f64[0] = make_nan_or_zero(vector_2.m128d_f64[0]);
    import_thunk_math_1d8();
    compute_sinh_guarded(vector_3.m128d_f64[0], amount_1);
    import_thunk_math_260();
    *(double *)&result = mm_unpacklo_pd(vector_2, vector_3).m128d_f64[0] * mm_unpacklo_pd((Vec128)value_1, (Vec128)value_1).m128d_f64[0];
    return result;
}

// Complex tangent.
double *PC_CALL ctan(int64 arg_1, int64 arg_2) {
    double amount_1;
    Vec128 vector_1, vector_2;

    amount_1 = *(double *)arg_2;
    vector_1 = mm_xor_ps((Vec128)AT(uint64, arg_2, 8), (Vec128)block_16c180);
    *(double *)vector_1.m128_u64 =
        AS(double, compute_complex_hyperbolic_tangent(AS(vec_f4, *(double *)vector_1.m128_u64), AS(vec_f4, *(double *)arg_2)));
    vector_2 = mm_xor_ps(vector_1, (Vec128)block_16c180);
    *(double *)arg_1 = amount_1;
    mm_storel_ps((double *)(arg_1 + 8), vector_2);
    return (double *)arg_1;
}

// Complex tangent for floats.
uint64 PC_CALL ctanf(int64 arg_1) {
    Vec128 vector_1, vector_2, vector_3;

    *(double *)vector_1.m128_u64 = *(float *)&arg_1;
    vector_2 = (Vec128)mm_cvtsi32_si128(HIGH32(arg_1));
    *(double *)vector_2.m128_u64 = vector_2.m128_f32[0];
    vector_3 = mm_xor_ps(vector_2, (Vec128)block_16c180);
    *(double *)vector_3.m128_u64 =
        AS(double, compute_complex_hyperbolic_tangent(AS(vec_f4, *(double *)vector_3.m128_u64), AS(vec_f4, *(float *)&arg_1)));
    vector_1.m128_f32[0] = *(double *)vector_1.m128_u64;
    vector_3.m128_f32[0] = *(double *)vector_3.m128_u64;
    return mm_unpacklo_ps(vector_1, mm_xor_ps(vector_3, (Vec128)block_16c1e0)).m128_u64[0];
}

// Complex inverse hyperbolic sine.
double *PC_CALL casinh(int64 arg_1, int64 arg_2) {
    double amount_1;

    amount_1 = AT(double, arg_2, 8);
    *(double *)arg_1 = AS(double, ((double (*)())compute_complex_inverse_sinh)(AS(vec_f4, *(double *)arg_2), amount_1));
    AT(double, arg_1, 8) = amount_1;
    return (double *)arg_1;
}

// Complex inverse hyperbolic sine for floats.
uint64 PC_CALL casinhf(int64 arg_1) {
    Vec128 vector_1, vector_2;

    vector_1 = (Vec128)mm_cvtsi32_si128(arg_1);
    vector_2 = (Vec128)mm_cvtsi32_si128(HIGH32(arg_1));
    *(double *)vector_2.m128_u64 = vector_2.m128_f32[0];
    *(double *)vector_1.m128_u64 =
        AS(double, ((double (*)())compute_complex_inverse_sinh)(AS(vec_f4, vector_1.m128_f32[0]), *(double *)vector_2.m128_u64));
    return mm_movelh_ps(vector_1, vector_2).m128_u64[0];
}

// Complex inverse hyperbolic cosine.
double *PC_CALL cacosh(int64 arg_1, int64 arg_2) {
    double amount_1, amount_2;

    amount_1 = *(double *)arg_2;
    amount_2 = AT(double, arg_2, 8);
    compute_complex_inverse_cosh(*(double *)arg_2, amount_2);
    *(double *)arg_1 = amount_1;
    AT(double, arg_1, 8) = amount_2;
    return (double *)arg_1;
}

// Complex inverse hyperbolic cosine for floats.
uint64 PC_CALL cacoshf(int64 arg_1) {
    Vec128 vector_1, vector_2;

    vector_1 = (Vec128)mm_cvtsi32_si128(arg_1);
    *(double *)vector_1.m128_u64 = vector_1.m128_f32[0];
    vector_2 = (Vec128)mm_cvtsi32_si128(HIGH32(arg_1));
    *(double *)vector_2.m128_u64 = vector_2.m128_f32[0];
    compute_complex_inverse_cosh(*(double *)vector_1.m128_u64, *(double *)vector_2.m128_u64);
    return mm_movelh_ps(vector_1, vector_2).m128_u64[0];
}

// Complex inverse hyperbolic tangent.
double *PC_CALL catanh(int64 arg_1, int64 arg_2) {
    double amount_1;

    amount_1 = AT(double, arg_2, 8);
    *(double *)arg_1 = AS(double, compute_complex_inverse_tanh(AS(vec_f4, *(double *)arg_2), AS(vec_f4, amount_1)));
    AT(double, arg_1, 8) = amount_1;
    return (double *)arg_1;
}

// Complex inverse hyperbolic tangent for floats.
uint64 PC_CALL catanhf(int64 arg_1) {
    Vec128 vector_1, vector_2;

    vector_1 = (Vec128)mm_cvtsi32_si128(arg_1);
    vector_2 = (Vec128)mm_cvtsi32_si128(HIGH32(arg_1));
    *(double *)vector_2.m128_u64 = vector_2.m128_f32[0];
    *(double *)vector_1.m128_u64 =
        AS(double, compute_complex_inverse_tanh(AS(vec_f4, vector_1.m128_f32[0]), AS(vec_f4, *(double *)vector_2.m128_u64)));
    return mm_movelh_ps(vector_1, vector_2).m128_u64[0];
}

// Complex inverse sine.
double *PC_CALL casin(int64 arg_1, int64 arg_2) {
    double amount_1;
    Vec128 vector_1, vector_2;

    amount_1 = *(double *)arg_2;
    vector_1 = mm_xor_ps((Vec128)AT(uint64, arg_2, 8), (Vec128)block_16c180);
    *(double *)vector_1.m128_u64 =
        AS(double, ((double (*)())compute_complex_inverse_sinh)(AS(vec_f4, *(double *)vector_1.m128_u64), *(double *)arg_2));
    vector_2 = mm_xor_ps(vector_1, (Vec128)block_16c180);
    *(double *)arg_1 = amount_1;
    mm_storel_ps((double *)(arg_1 + 8), vector_2);
    return (double *)arg_1;
}

// Complex inverse sine for floats.
uint64 PC_CALL casinf(int64 arg_1) {
    Vec128 vector_1, vector_2, vector_3;

    *(double *)vector_1.m128_u64 = *(float *)&arg_1;
    vector_2 = (Vec128)mm_cvtsi32_si128(HIGH32(arg_1));
    *(double *)vector_2.m128_u64 = vector_2.m128_f32[0];
    vector_3 = mm_xor_ps(vector_2, (Vec128)block_16c180);
    *(double *)vector_3.m128_u64 =
        AS(double, ((double (*)())compute_complex_inverse_sinh)(AS(vec_f4, *(double *)vector_3.m128_u64), *(float *)&arg_1));
    vector_1.m128_f32[0] = *(double *)vector_1.m128_u64;
    vector_3.m128_f32[0] = *(double *)vector_3.m128_u64;
    return mm_unpacklo_ps(vector_1, mm_xor_ps(vector_3, (Vec128)block_16c1e0)).m128_u64[0];
}

// Complex inverse cosine.
double *PC_CALL cacos(int64 arg_1, int64 arg_2) {
    double amount_1, complex_inverse_sinh;

    amount_1 = *(double *)arg_2;
    complex_inverse_sinh = AS(
        double, ((double (*)())compute_complex_inverse_sinh)(AS(vec_f4, AS_DOUBLE(AT(uint64, arg_2, 8) ^ block_16c180)), *(double *)arg_2));
    *(double *)arg_1 = *(double *)&math_long_16d308 - amount_1;
    AT(double, arg_1, 8) = complex_inverse_sinh;
    return (double *)arg_1;
}

// Complex inverse cosine for floats.
int64 PC_CALL cacosf(int64 arg_1) {
    double amount_1;
    Vec128 vector_1;
    Vec128 vector_2, vector_3;

    amount_1 = *(float *)&arg_1;
    vector_1 = (Vec128)mm_cvtsi32_si128(HIGH32(arg_1));
    *(double *)vector_1.m128_u64 = vector_1.m128_f32[0];
    vector_2 = (Vec128)mm_xor_ps(vector_1, (Vec128)block_16c180);
    vector_2.m128d_f64[0] = AS(double, ((double (*)())compute_complex_inverse_sinh)(AS(vec_f4, vector_2.m128d_f64[0]), *(float *)&arg_1));
    vector_3 = (Vec128)(uint64)math_long_16d308;
    vector_3.m128d_f64[0] = *(double *)&math_long_16d308 - amount_1;
    return *(int64 *)&mm_unpacklo_pd(vector_3, vector_2).m128d_f64[0];
}

// Complex inverse tangent.
double *PC_CALL catan(int64 arg_1, int64 arg_2) {
    double amount_1;
    Vec128 vector_1, vector_2;

    amount_1 = *(double *)arg_2;
    vector_1 = mm_xor_ps((Vec128)AT(uint64, arg_2, 8), (Vec128)block_16c180);
    *(double *)vector_1.m128_u64 =
        AS(double, compute_complex_inverse_tanh(AS(vec_f4, *(double *)vector_1.m128_u64), AS(vec_f4, *(double *)arg_2)));
    vector_2 = mm_xor_ps(vector_1, (Vec128)block_16c180);
    *(double *)arg_1 = amount_1;
    mm_storel_ps((double *)(arg_1 + 8), vector_2);
    return (double *)arg_1;
}

// Complex inverse tangent for floats.
uint64 PC_CALL catanf(int64 arg_1) {
    Vec128 vector_1, vector_2, vector_3;

    *(double *)vector_1.m128_u64 = *(float *)&arg_1;
    vector_2 = (Vec128)mm_cvtsi32_si128(HIGH32(arg_1));
    *(double *)vector_2.m128_u64 = vector_2.m128_f32[0];
    vector_3 = mm_xor_ps(vector_2, (Vec128)block_16c180);
    *(double *)vector_3.m128_u64 =
        AS(double, compute_complex_inverse_tanh(AS(vec_f4, *(double *)vector_3.m128_u64), AS(vec_f4, *(float *)&arg_1)));
    vector_1.m128_f32[0] = *(double *)vector_1.m128_u64;
    vector_3.m128_f32[0] = *(double *)vector_3.m128_u64;
    return mm_unpacklo_ps(vector_1, mm_xor_ps(vector_3, (Vec128)block_16c1e0)).m128_u64[0];
}

// Projects a complex number onto the Riemann sphere.
uint64 *cproj(int64 arg_1, int64 arg_2, int64 arg_3, uint64 *pointer_1) {
    Vec128 vector_1;
    int64 value_1;
    uint64 *result;

    vector_1 = *(Vec128 *)arg_3;
    result = pointer_1;
    value_1 = AT(uint64, arg_3, 8);
    if (mm_movemask_pd(mm_cmpeq_pd(mm_and_pd((Vec128)block_16b0e0, *(Vec128 *)arg_3), (Vec128)math_block_16c0d0))) {
        value_1 &= block_16c180;
        *(uint64 *)&vector_1.m128d_f64[0] = long_16d0d0;
    }
    *pointer_1 = *(uint64 *)&vector_1.m128d_f64[0];
    pointer_1[1] = value_1;
    return result;
}

// Float form of the complex projection.
uint64 cprojf(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, double amount_1, double amount_2) {
    Vec128 vector_1;
    Vec128 vector_2, vector_3;

    vector_1 = mm_cvtsi32_si128(arg_4);
    vector_2 = (Vec128)mm_cvtsi32_si128(HIGH32(arg_4));
    vector_3 = (Vec128)(uint32)int_16c7dc;
    if ((*(float *)mm_and_si128(mm_load_si128((const Vec128 *)&block_16bde0), vector_1).m128i_i32 >= *(float *)&int_16c7dc) |
        (AS_DOUBLE(AS_UINT64(vector_2.m128_f32[0]) & block_16b0e0) >= *(double *)&long_16d0d0)) {
        vector_2 = mm_and_ps(vector_2, (Vec128)block_16c1e0);
    } else {
        vector_3 = (Vec128)vector_1;
    }
    return mm_insert_ps(vector_3, vector_2, 16).m128_u64[0];
}

// Complex conjugate.
int64 conj(int64 arg_1, int64 arg_2, uint64 *pointer_1, int64 arg_3, double amount_1, double amount_2) {
    int64 result;
    Vec128 vector_1;

    result = arg_3;
    vector_1 = mm_xor_ps((Vec128)(uint64)pointer_1[1], (Vec128)block_16c180);
    *(uint64 *)arg_3 = *pointer_1;
    mm_storel_ps((double *)(arg_3 + 8), vector_1);
    return result;
}

// Complex conjugate for floats.
uint64 conjf(int64 arg_1, int64 arg_2, int64 arg_3, uint64 arg_4) {
    return mm_insert_ps((Vec128)arg_4, (Vec128)mm_cvtsi32_si128(HIGH32(arg_4) + 0x80000000), 16).m128_u64[0];
}

// Complex power.
double *PC_CALL cpow(int64 arg_1, int64 arg_2, int64 arg_3, double amount_1) {
    double amount_2;

    amount_2 = AT(double, arg_2, 8);
    *(double *)arg_1 = compute_complex_power(*(double *)arg_2, amount_2, AS(vec_f4, *(double *)arg_3), AS(vec_f4, AT(double, arg_3, 8)));
    AT(double, arg_1, 8) = amount_2;
    return (double *)arg_1;
}

// Complex power for floats.
uint64 PC_CALL cpowf(int64 arg_1, int64 arg_2) {
    Vec128 vector_1, vector_2;

    vector_1 = (Vec128)mm_cvtsi32_si128(arg_1);
    vector_2 = (Vec128)mm_cvtsi32_si128(HIGH32(arg_1));
    *(double *)vector_2.m128_u64 = vector_2.m128_f32[0];
    *(double *)vector_1.m128_u64 = compute_complex_power(vector_1.m128_f32[0], *(double *)vector_2.m128_u64, AS(vec_f4, *(float *)&arg_2),
                                                         AS(vec_f4, *((float *)&arg_2 + 1)));
    return mm_movelh_ps(vector_1, vector_2).m128_u64[0];
}

// Complex magnitude.
void PC_CALL cabs(int64 arg_1, double amount_1) {
    hypot(*(double *)arg_1, AT(double, arg_1, 8));
}

// Complex magnitude for floats.
void PC_CALL cabsf(int64 arg_1) {
    hypot(*(float *)&arg_1, *((float *)&arg_1 + 1));
}

// Complex angle.
int64 PC_CALL carg(int64 arg_1, double amount_1) {
    return import_thunk_math_1c0();
}

// Complex angle for floats.
void PC_CALL cargf(int64 arg_1) {
    import_thunk_math_1c0();
}

// Real part of a complex number.
double creal(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, double amount_1) {
    return *(double *)arg_4;
}

// Real part of a float complex number.
vec_f4 crealf(int64 arg_1, int64 arg_2, int64 arg_3, uint32 arg_4) {
    return AS(vec_f4, mm_cvtsi32_si128(arg_4));
}

// Imaginary part of a complex number.
double cimag(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, double amount_1) {
    return AT(double, arg_4, 8);
}

// Imaginary part of a float complex number.
vec_f4 cimagf(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    return AS(vec_f4, mm_cvtsi32_si128(HIGH32(arg_4)));
}

// Squared magnitude.
double norm(int64 arg_1, int64 arg_2, int64 arg_3, double *pointer_1, double amount_1, double amount_2) {
    return *pointer_1 * *pointer_1 + pointer_1[1] * pointer_1[1];
}

// Squared magnitude for floats.
float normf(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    return *(float *)&arg_4 * *(float *)&arg_4 + *((float *)&arg_4 + 1) * *((float *)&arg_4 + 1);
}

// Magnitude of a complex record.
int64 PC_CALL _cabs(int64 arg_1, double amount_1) {
    int64 result;

    hypot(*(double *)arg_1, AT(double, arg_1, 8));
    return result;
}

// Builds a complex number from two doubles.
double *_Cbuild(double amount_1, double amount_2, double amount_3, int64 arg_1, int64 arg_2, int64 arg_3, double *pointer_1) {
    double *result;

    result = pointer_1;
    *pointer_1 = amount_2;
    pointer_1[1] = amount_3;
    return result;
}

// Builds a float complex number.
uint64 _FCbuild(vec_f4 vector_1_in, vec_f4 vector_2_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2 = {.f4 = vector_2_in};
    return ((uint64)(uint32)mm_cvtsi128_si32(vector_2) << 32) | (uint32)mm_cvtsi128_si32(vector_1);
}

// Multiplies two complex numbers.
Vec128 *_Cmulcc(int64 arg_1, int64 arg_2, int64 arg_3, Vec128 *pointer_1, Vec128 *pointer_2) {
    Vec128 *result;

    result = pointer_1;
    *pointer_1 =
        mm_add_pd(mm_mul_pd(mm_loaddup_pd((const double *)arg_3), *pointer_2),
                  mm_mul_pd(mm_shuffle_pd(*pointer_2, *pointer_2, 1),
                            mm_unpacklo_pd(mm_xor_pd((Vec128)block_16c180, (Vec128)AT(uint64, arg_3, 8)), (Vec128)AT(uint64, arg_3, 8))));
    return result;
}

// Multiplies two float complex numbers.
uint64 _FCmulcc(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    Vec128 vector_1, vector_2;

    vector_1 = mm_cvtsi32_si128(arg_4);
    vector_2 = vector_1;
    *(float *)vector_2.m128i_i32 =
        (float)(*(float *)vector_1.m128i_i32 * *(float *)&arg_3) - (float)(*((float *)&arg_4 + 1) * *((float *)&arg_3 + 1));
    *(float *)vector_1.m128i_i32 =
        (float)(*(float *)vector_1.m128i_i32 * *((float *)&arg_3 + 1)) + (float)(*((float *)&arg_4 + 1) * *(float *)&arg_3);
    return ((uint64)(uint32)mm_cvtsi128_si32(vector_1) << 32) | (uint32)mm_cvtsi128_si32(vector_2);
}

// Multiplies a complex number by a real.
Vec128 *_Cmulcr(double amount_1, double amount_2, vec_f4 vector_1_in, int64 arg_1, int64 arg_2, Vec128 *pointer_1, Vec128 *pointer_2) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 *result;

    result = pointer_2;
    *pointer_2 = mm_mul_pd(mm_movedup_pd(vector_1), *pointer_1);
    return result;
}

// Multiplies a float complex number by a real.
uint64 _FCmulcr(double amount_1, float amount_2, int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    Vec128 vector_1, vector_2;

    vector_1 = mm_cvtsi32_si128(arg_4);
    vector_2 = mm_cvtsi32_si128(HIGH32(arg_4));
    *(float *)vector_1.m128i_i32 = *(float *)vector_1.m128i_i32 * amount_2;
    *(float *)vector_2.m128i_i32 = *(float *)vector_2.m128i_i32 * amount_2;
    return ((uint64)(uint32)mm_cvtsi128_si32(vector_2) << 32) | (uint32)mm_cvtsi128_si32(vector_1);
}

// Bessel function of the first kind of order n.
int64 PC_CALL _jn(int64 arg_1, double amount_1, double amount_2) {
    return AS(int64, ((vec_f4 (*)())compute_bessel_first_kind)((uint32)arg_1, amount_1));
}

// Bessel function of the second kind of order n.
int64 PC_CALL _yn(int64 arg_1, double amount_1) {
    return ((double (*)())compute_bessel_second_kind)((uint32)arg_1, amount_1);
}

// Scales a double by a power of two and classifies it.
int16 PC_CALL _dscale(int64 arg_1, int64 arg_2) {
    double amount_1;
    int16 result;

    amount_1 = *(double *)arg_1;
    ldexp((uint32)arg_2, *(double *)arg_1);
    *(double *)arg_1 = amount_1;
    result = 1;
    if (AS_DOUBLE(block_16b0e0 & *(uint64 *)&amount_1) < *(double *)&long_16d0d0) {
        if (amount_1 == 0.0)
            return 0;
        else
            return ~(*(double *)&math_long_16d0e8 > AS_DOUBLE(block_16b0e0 & *(uint64 *)&amount_1));
    }
    return result;
}

// Scales a float by a power of two and classifies it.
int16 PC_CALL _fdscale(int64 arg_1, int64 arg_2) {
    double amount_1;
    float amount_2;
    int16 result;

    amount_1 = *(float *)arg_1;
    ldexp((uint32)arg_2, amount_1);
    amount_2 = amount_1;
    *(float *)arg_1 = amount_2;
    result = 1;
    if (AS_FLOAT(block_16bde0 & LOW32(amount_2)) < *(float *)&int_16c7dc) {
        if (amount_2 == 0.0)
            return 0;
        else
            return ~(*(double *)&math_long_16d068 > AS_FLOAT(block_16bde0 & LOW32(amount_2)));
    }
    return result;
}

// Multiplies by a factor, scales by a power of two and classifies. Careful: this C does not know where the
// original gets xmm1_8 from; the ELF uses the exact code.
int16 PC_CALL _dexp(int64 arg_1, int64 arg_2, int64 arg_3) {
    double amount_1, amount_2, amount_3;
    uint32 value_1;
    int16 result;

    // Never set in the original either: leftovers of the registers.
    amount_1 = 0;
    value_1 = arg_3;
    amount_2 = *(double *)arg_1;
    import_thunk_math_1e8();
    amount_3 = amount_2 * amount_1;
    ldexp(value_1, amount_3);
    *(double *)arg_1 = amount_3;
    result = 1;
    if (AS_DOUBLE(block_16b0e0 & *(uint64 *)&amount_3) < *(double *)&long_16d0d0) {
        if (amount_3 == 0.0)
            return 0;
        else
            return ~(*(double *)&math_long_16d0e8 > AS_DOUBLE(block_16b0e0 & *(uint64 *)&amount_3));
    }
    return result;
}

// Float form of the scaled multiply. Careful: this C does not know where the original gets xmm1_4 from; the ELF
// uses the exact code.
int16 PC_CALL _fdexp(int64 arg_1, int64 arg_2, int64 arg_3) {
    float amount_1, amount_4;
    uint32 value_1;
    double amount_2, amount_3;
    int16 result;

    // Never set in the original either: leftovers of the registers.
    amount_1 = 0;
    value_1 = arg_3;
    amount_2 = *(float *)arg_1;
    import_thunk_math_1e8();
    amount_3 = amount_2 * amount_1;
    ldexp(value_1, amount_3);
    amount_4 = amount_3;
    *(float *)arg_1 = amount_4;
    result = 1;
    if (AS_FLOAT(block_16bde0 & LOW32(amount_4)) < *(float *)&int_16c7dc) {
        if (amount_4 == 0.0)
            return 0;
        else
            return ~(*(double *)&math_long_16d068 > AS_FLOAT(block_16bde0 & LOW32(amount_4)));
    }
    return result;
}

// Logarithm helper with a base choice. Careful: this C does not know where the original gets rdi from; the ELF
// uses the exact code.
void PC_CALL _dlog(int64 arg_1, int64 arg_2) {
    int64 value_1, value_2;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    if ((uint32)arg_2)
        ((int128 (*)())fmod_by_constant)(value_1, value_2);
    else
        import_thunk_math_220();
}

// Float logarithm helper with a base choice. Careful: this C does not know where the original gets rdi, xmm0_4
// from; the ELF uses the exact code.
void PC_CALL _fdlog(int64 arg_1, int64 arg_2) {
    int64 value_1, value_2;
    double amount_1;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    if ((uint32)arg_2)
        ((int128 (*)())fmod_by_constant)(value_1, value_2, amount_1);
    else
        import_thunk_math_220();
}

// Evaluates a polynomial in double.
void _dpoly(double amount_1, int64 arg_1, int64 arg_2, double *pointer_1, int64 arg_3, int arg_4) {
    double amount_2;
    int value_1;
    int64 value_2;

    amount_2 = *pointer_1;
    if (arg_4 > 0) {
        value_1 = arg_4 + 1;
        value_2 = 1;
        do
            amount_2 = amount_2 * amount_1 + pointer_1[value_2++];
        while (value_1 != value_2);
    }
}

// Evaluates a polynomial in float.
void _fdpoly(float amount_1, int64 arg_1, int64 arg_2, float *pointer_1, int64 arg_3, int arg_4) {
    float amount_2;
    int value_1;
    int64 value_2;

    amount_2 = *pointer_1;
    if (arg_4 > 0) {
        value_1 = arg_4 + 1;
        value_2 = 1;
        do
            amount_2 = (float)(amount_2 * amount_1) + pointer_1[value_2++];
        while (value_1 != value_2);
    }
}

// Returns sine or cosine by quadrant.
int64 PC_CALL _dsin(int64 arg_1, int64 arg_2) {
    if ((arg_2 & 1) != 0)
        return import_thunk_math_1d8();
    else
        return import_thunk_math_260();
}

// Float form of the quadrant sine.
int64 PC_CALL _fdsin(int64 arg_1, int64 arg_2) {
    if ((arg_2 & 1) != 0)
        return import_thunk_math_1d8();
    else
        return import_thunk_math_260();
}

// Splits a double into fraction and exponent.
int64 PC_CALL _dunscale(int64 arg_1, int64 arg_2) {
    uint32 value_1;
    double amount_1;
    int16 value_2;
    int value_3;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;

    value_3 = 0;
    amount_1 = *(double *)arg_2;
    if (AS_DOUBLE(block_16b0e0 & *(uint64 *)arg_2) < *(double *)&long_16d0d0) {
        if (amount_1 == 0.0) {
            value_2 = 0;
            value_1 = 0;
        } else {
            value_1 = ~(*(double *)&math_long_16d0e8 > AS_DOUBLE(block_16b0e0 & *(uint64 *)&amount_1));
            frexp_or_zero(&value_3, amount_1);
            *(double *)arg_2 = amount_1;
            value_2 = value_3;
        }
    } else {
        LOW16(value_1) = 1;
        value_2 = 0;
    }
    *(uint16 *)arg_1 = value_2;
    return value_1;
}

// Splits a float into fraction and exponent.
int64 PC_CALL _fdunscale(int64 arg_1, int64 arg_2) {
    uint32 value_1;
    float amount_1;
    int16 value_2;
    double amount_2;
    int value_3;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;

    value_3 = 0;
    amount_1 = *(float *)arg_2;
    if (AS_FLOAT(block_16bde0 & *(uint32 *)arg_2) < *(float *)&int_16c7dc) {
        if (amount_1 == 0.0) {
            value_2 = 0;
            value_1 = 0;
        } else {
            value_1 = ~(*(double *)&math_long_16d068 > AS_FLOAT(block_16bde0 & LOW32(amount_1)));
            amount_2 = amount_1;
            frexp_or_zero(&value_3, amount_2);
            *(float *)&amount_2 = amount_2;
            *(uint32 *)arg_2 = LOW32(amount_2);
            value_2 = value_3;
        }
    } else {
        LOW16(value_1) = 1;
        value_2 = 0;
    }
    *(uint16 *)arg_1 = value_2;
    return value_1;
}

// Probably: rounds a scaled double to its integer part and reports a remaining fraction.
int16 PC_CALL split_double_integer_part(int64 arg_1, int64 arg_2) {
    Vec128 vector_1, vector_2, vector_3;
    int16 result;
    int value_1;
    double amount_1;

    if ((*(uint64 *)&vector_1.m128d_f64[0] & 0x7FFFFFFFFFFFFFFFLL) == 0x7FF0000000000000LL ||
        (*(uint64 *)&vector_1.m128d_f64[0] & 0x7FFFFFFFFFFFFFFFLL) == 0) {
        result = 1;
        if (AS_DOUBLE(block_16b0e0 & *(uint64 *)&vector_1.m128d_f64[0]) < *(double *)&long_16d0d0) {
            if (vector_1.m128d_f64[0] == 0.0)
                return 0;
            else
                return ~(*(double *)&math_long_16d0e8 > AS_DOUBLE(block_16b0e0 & *(uint64 *)&vector_1.m128d_f64[0]));
        }
    } else {
        value_1 = (int16)arg_2;
        amount_1 = vector_1.m128d_f64[0];
        ldexp((uint32)(int16)arg_2, vector_1.m128d_f64[0]);
        vector_2 = mm_round_sd(vector_1, vector_1, 11);
        ldexp((uint32)-value_1, vector_2.m128d_f64[0]);
        *(double *)arg_1 = vector_2.m128d_f64[0];
        vector_3.m128d_f64[0] = amount_1;
        return *(uint128 *)&PUT_DOWN(mm_cmpneq_sd(vector_2, vector_3));
    }
    return result;
}

// Probably: float form of the integer part split.
int16 PC_CALL split_float_integer_part(int64 arg_1, int64 arg_2, double amount_1) {
    Vec128 vector_1;
    int value_1, value_2;
    int16 result;
    Vec128 vector_2;

    value_1 = mm_cvtsi128_si32(*(Vec128 *)&amount_1) & 0x7FFFFFFF;
    if (value_1 == 2139095040 || value_1 == 0) {
        result = 1;
        if (AS_FLOAT(block_16bde0 & LOW32(amount_1)) < *(float *)&int_16c7dc) {
            if (*(float *)&amount_1 == 0.0)
                return 0;
            else
                return ~(*(double *)&math_long_16d068 > AS_FLOAT(block_16bde0 & LOW32(amount_1)));
        }
    } else {
        vector_1.m128d_f64[0] = *(float *)&amount_1;
        value_2 = (int16)arg_2;
        ldexp((uint32)(int16)arg_2, *(float *)&amount_1);
        *(double *)vector_2.m128_u64 = mm_round_sd(vector_1, vector_1, 11).m128d_f64[0];
        ldexp((uint32)-value_2, *(double *)vector_2.m128_u64);
        vector_2.m128_f32[0] = *(double *)vector_2.m128_u64;
        *(uint32 *)arg_1 = vector_2.m128_i32[0];
        return mm_cvtsi128_si32((Vec128)mm_cmpneq_ss(*(Vec128 *)&amount_1, vector_2));
    }
    return result;
}

// Normalizes a double and returns its exponent.
int64 PC_CALL _dnorm(int64 arg_1) {
    double amount_1;
    int value_1;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;

    value_1 = 0;
    amount_1 = *(double *)arg_1;
    if ((*(uint64 *)&amount_1 & 0x7FFFFFFFFFFFFFFFLL) == 0x7FF0000000000000LL || (*(uint64 *)&amount_1 & 0x7FFFFFFFFFFFFFFFLL) == 0)
        return 0;
    frexp_or_zero(&value_1, amount_1);
    *(double *)arg_1 = amount_1;
    return (uint16)value_1;
}

// Normalizes a float and returns its exponent.
int64 PC_CALL _fdnorm(int64 arg_1) {
    Vec128 vector_1;
    int value_1, value_2;
    double amount_1;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;

    value_2 = 0;
    vector_1 = (Vec128) * (uint32 *)arg_1;
    value_1 = mm_cvtsi128_si32(vector_1) & 0x7FFFFFFF;
    if (value_1 == 2139095040 || value_1 == 0)
        return 0;
    amount_1 = *(float *)vector_1.m128i_i32;
    frexp_or_zero(&value_2, amount_1);
    *(float *)&amount_1 = amount_1;
    *(uint32 *)arg_1 = LOW32(amount_1);
    return (uint16)value_2;
}

// Shared core of the complex logarithm.
#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/modhost/math.s.
double compute_complex_logarithm(vec_f4 vector_1_in, double amount_1) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    double result, amount_2, amount_3, amount_4, fmax_2, amount_5, amount_6;
    Vec128 vector_2;

    result = hypot(vector_1.m128d_f64[0], amount_1);
    if (result <= *(double *)&long_16d1c8 || *(double *)&math_long_16d080 <= result) {
        import_thunk_math_220();
    } else {
        vector_2 = mm_and_pd(vector_1, (Vec128)block_16b0e0);
        *(uint64 *)&amount_2 = block_16b0e0 & *(uint64 *)&amount_1;
        amount_3 = mm_cmpunord_sd(vector_2, vector_2).m128d_f64[0];
        *(uint64 *)&amount_4 =
            ~*(uint64 *)&amount_3 & AS_UINT64(fmin(amount_2, vector_2.m128d_f64[0])) | *(uint64 *)&amount_3 & *(uint64 *)&amount_2;
        fmax_2 = fmax(amount_2, vector_2.m128d_f64[0]);
        amount_5 = (fmax_2 + *(double *)&long_16d138) * (*(double *)&long_16d040 + fmax_2);
        amount_6 = amount_4 * amount_4 + amount_5;
        compute_log1p_guarded(amount_6, amount_5);
        result = amount_6 * *(double *)&long_16d1c8;
    }
    import_thunk_math_1c0();
    return result;
}
#endif

// Returns early for zero, else computes the complex square root.
int64 compute_complex_square_root(double amount_1, double amount_2) {
    double amount_3;
    int64 result;

    if (amount_1 != 0.0 || (amount_3 = 0.0, amount_2 != 0.0))
        compute_nonzero_square_root(0.0, amount_2, amount_3, amount_1);
    return result;
}

// Computes the complex square root of a nonzero value.
void compute_nonzero_square_root(double amount_1, double amount_2, double amount_3, double amount_4) {
    sqrt((hypot(amount_4, amount_2) + AS_DOUBLE(block_16b0e0 & *(uint64 *)&amount_4)) * *(double *)&long_16d1c8);
}

// Shared core of ctanh and ctan.
vec_f4 compute_complex_hyperbolic_tangent(vec_f4 vector_1_in, vec_f4 vector_2_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2 = {.f4 = vector_2_in};
    Vec128 vector_3, vector_4, vector_5, vector_6, vector_7;
    double amount_1, amount_2, amount_3;

    vector_3 = mm_and_pd((Vec128)block_16b0e0, vector_1);
    if (vector_3.m128d_f64[0] <= *(double *)&math_long_16d358) {
        import_thunk_math_288();
        compute_sinh_guarded(vector_1.m128d_f64[0], vector_3.m128d_f64[0]);
        vector_5 = vector_2;
        vector_5.m128d_f64[0] = vector_5.m128d_f64[0] * vector_5.m128d_f64[0] + *(double *)&long_16d138;
        vector_6.m128d_f64[1] = vector_1.m128d_f64[1];
        amount_2 = sqrt(vector_1.m128d_f64[0] * vector_1.m128d_f64[0] + *(double *)&long_16d138) * vector_5.m128d_f64[0];
        vector_5.m128d_f64[0] = vector_5.m128d_f64[0] * vector_1.m128d_f64[0] * vector_1.m128d_f64[0] + *(double *)&long_16d138;
        vector_6.m128d_f64[0] = amount_2 * vector_1.m128d_f64[0];
        vector_4 = mm_div_pd(mm_unpacklo_pd(vector_2, vector_6), mm_movedup_pd(vector_5));
    } else {
        vector_7 = mm_or_pd(mm_and_pd(vector_1, (Vec128)block_16c180), (Vec128)block_16bed0);
        import_thunk_math_260();
        amount_3 = vector_2.m128d_f64[0] * *(double *)&math_long_16d070;
        import_thunk_math_1d8();
        amount_1 = vector_3.m128d_f64[0] * *(double *)&math_long_16d140;
        import_thunk_math_1e8();
        vector_3.m128d_f64[0] = amount_1 * (vector_2.m128d_f64[0] * amount_3);
        vector_4 = mm_unpacklo_pd(vector_3, vector_7);
    }
    return AS(vec_f4, mm_unpackhi_pd(vector_4, vector_4));
}

// Shared core of the complex inverse sine family.
void compute_complex_inverse_sinh(vec_f4 vector_1_in, double amount_1) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2;
    double amount_2, amount_3, amount_4, amount_5, fmax_2, amount_6;

    vector_2.m128d_f64[0] = -vector_1.m128d_f64[0];
    fmax_2 = AS(double, fmax(AS(vec_f4, -vector_1.m128d_f64[0]), AS(vec_f4, vector_1.m128d_f64[0])));
    amount_2 = mm_cmplt_sd(vector_1, vector_2).m128d_f64[0];
    *(uint64 *)&amount_5 = ~*(uint64 *)&amount_2 & *(uint64 *)&amount_1 | AS_UINT64(-amount_1) & *(uint64 *)&amount_2;
    amount_3 = *(double *)&long_16d138 - amount_5;
    compute_complex_square_root(*(double *)&long_16d138 - amount_5, fmax_2);
    amount_6 = amount_3;
    amount_4 = *(double *)&long_16d138 + amount_5;
    compute_complex_square_root(*(double *)&long_16d138 + amount_5, -fmax_2);
    compute_complex_logarithm(AS(vec_f4, amount_6 * amount_4 - -fmax_2 * fmax_2 + fmax_2),
                              -fmax_2 * amount_6 + fmax_2 * amount_4 + amount_5);
}

// Shared core of cacosh.
int64 compute_complex_inverse_cosh(double amount_1, double amount_2) {
    double amount_3, amount_4, amount_5;

    amount_3 = *(double *)&long_16d138 + amount_1;
    compute_complex_square_root(amount_3, amount_2);
    amount_5 = amount_3;
    amount_4 = *(double *)&long_16d040 + amount_1;
    compute_complex_square_root(*(double *)&long_16d040 + amount_1, amount_2);
    return compute_complex_logarithm(AS(vec_f4, amount_5 * amount_4 - amount_2 * amount_2 + amount_1),
                                     amount_2 * amount_5 + amount_2 * amount_4 + amount_2);
}

// Shared core of the complex inverse tangent family.
vec_f4 compute_complex_inverse_tanh(vec_f4 vector_1_in, vec_f4 vector_2_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2 = {.f4 = vector_2_in};
    Vec128 vector_3, vector_4, vector_5;
    double amount_1;

    amount_1 = vector_1.m128d_f64[0];
    vector_1.m128d_f64[0] = ((double (*)())compute_complex_logarithm)(vector_1.m128d_f64[0] + *(double *)&long_16d138);
    vector_4 = vector_1;
    vector_5 = vector_2;
    vector_3 = (Vec128)(uint64)long_16d138;
    vector_2.m128d_f64[0] = -vector_2.m128d_f64[0];
    vector_2.m128d_f64[1] = -vector_2.m128d_f64[1];
    vector_3.m128d_f64[0] = ((double (*)())compute_complex_logarithm)(*(double *)&long_16d138 - amount_1);
    return AS(vec_f4,
              mm_mul_pd(mm_sub_pd(mm_unpacklo_pd(vector_4, vector_5), mm_unpacklo_pd(vector_3, vector_2)), (Vec128)math_block_16b510));
}

// Shared core of cpow.
double compute_complex_power(double amount_1, double amount_2, vec_f4 vector_1_in, vec_f4 vector_2_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2 = {.f4 = vector_2_in};
    double result, complex_logarithm, amount_3, amount_4, amount_5;

    if (amount_1 == 0.0 && amount_2 == 0.0) {
        if ((mm_cvtsi128_si32((Vec128)mm_and_pd(mm_cmpeq_pd(vector_1, (Vec128)0LL), mm_cmpeq_pd(vector_2, (Vec128)0LL))) & 1) != 0)
            return *(double *)&long_16d138;
        else
            return 0.0;
    } else {
        amount_5 = vector_1.m128d_f64[0];
        complex_logarithm = compute_complex_logarithm(AS(vec_f4, amount_1), amount_2);
        amount_3 = vector_1.m128d_f64[0] * complex_logarithm - amount_2 * vector_2.m128d_f64[0];
        amount_4 = amount_5 * amount_2 + complex_logarithm * vector_2.m128d_f64[0];
        result = amount_3;
        import_thunk_math_1e8();
        if (amount_4 != *(double *)&long_16d148) {
            import_thunk_math_1d8();
            import_thunk_math_260();
            return amount_4 * amount_3;
        }
    }
    return result;
}

// Bessel function of the first kind of order 0.
int64 _j0(double amount_1, double amount_2, double amount_3, double amount_4, double amount_5, double amount_6, double amount_7) {
    return AS(int64, compute_bessel_first_kind(0, AS(vec_f4, amount_1), amount_2, AS(vec_f4, amount_3), AS(vec_f4, amount_4), amount_5,
                                               amount_6, amount_7));
}

// Computes Bessel J of any order. Careful: this C does not know where the original gets xmm4_8, xmm5_8 from; the
// ELF uses the exact code.
vec_f4 compute_bessel_first_kind(int arg_1, vec_f4 vector_1_in, double amount_1, vec_f4 vector_2_in, vec_f4 vector_3_in, double amount_2,
                                 double amount_3, double amount_4) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2 = {.f4 = vector_2_in};
    Vec128 vector_3 = {.f4 = vector_3_in};
    int value_1, value_4, value_5, value_6, value_7, value_8, value_9;
    bool value_2;
    double amount_5, amount_6, amount_7, amount_8, amount_9, amount_10, amount_11;
    int128 wide_1, wide_2;
    BOOL value_3;
    Vec128 bessel_first_kind, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_12;
    uint32 value_10;
    Vec128 vector_13;
    double *pointer_1;
    double buffer_1[160];
    double buffer_2[5];

    // Never set in the original either: leftovers of the registers.
    amount_6 = 0;
    amount_7 = 0;
    if (arg_1 < 0) {
        value_1 = arg_1;
        while (1) {
            value_1 = -value_1;
            if ((arg_1 & 1) != 0)
                goto LABEL_19;
            value_2 = arg_1 <= 0;
            arg_1 = value_1;
            if (value_2)
                goto LABEL_6;
        }
    }
    value_1 = arg_1;
LABEL_6:
    if (*(double *)vector_1.m128_u64 < 0.0) {
        amount_1 = *(double *)&block_16c180;
        vector_2 = vector_1;
        while ((value_1 & 1) == 0) {
            *(double *)vector_3.m128_u64 = -*(double *)vector_2.m128_u64;
            *(double *)&vector_3.m128_u64[1] = -*(double *)&vector_2.m128_u64[1];
            value_2 = *(double *)vector_2.m128_u64 <= -*(double *)vector_2.m128_u64;
            vector_2 = vector_3;
            if (value_2)
                goto LABEL_12;
        }
        *(double *)vector_1.m128_u64 = -*(double *)vector_1.m128_u64;
        *(double *)&vector_1.m128_u64[1] = -*(double *)&vector_1.m128_u64[1];
    LABEL_19:
        bessel_first_kind = AS(Vec128, compute_bessel_first_kind(value_1, AS(vec_f4, vector_1), amount_1, AS(vec_f4, vector_2),
                                                                 AS(vec_f4, vector_3), amount_2, amount_3, amount_4));
        *(double *)&wide_2 = -bessel_first_kind.m128d_f64[0];
        *((double *)&wide_2 + 1) = -bessel_first_kind.m128d_f64[1];
        return AS(vec_f4, (Vec128)wide_2);
    }
    vector_3 = vector_1;
LABEL_12:
    if (*(double *)vector_3.m128_u64 == 0.0 || (*(uint64 *)&amount_5 = block_16b0e0 & vector_3.m128_u64[0],
                                                AS_DOUBLE(block_16b0e0 & vector_3.m128_u64[0]) >= *(double *)&long_16d0d0)) {
        value_3 = *(double *)vector_3.m128_u64 == 0.0 && value_1 == 0;
        wide_2 = 0;
        *(double *)&wide_2 = (double)value_3;
    } else {
        if (*(double *)&math_long_16d000 <= *(double *)vector_3.m128_u64) {
            vector_13 = vector_3;
            compute_bessel_asymptotic(0, &amount_11, buffer_1, *(double *)vector_3.m128_u64, amount_5, *(double *)vector_2.m128_u64,
                                      *(double *)vector_3.m128_u64, amount_2, amount_3, amount_4);
            pointer_1 = buffer_2;
            compute_bessel_asymptotic(1, buffer_2, buffer_1, *(double *)vector_13.m128_u64, amount_5, *(double *)vector_2.m128_u64,
                                      *(double *)vector_3.m128_u64, amount_6, amount_7, amount_4);
            if ((uint32)value_1 > 1) {
                if (*(double *)vector_13.m128_u64 <= (double)value_1) {
                    value_6 = (int)sqrt((double)value_1 * *(double *)&math_long_16d268);
                    value_7 = value_1 + value_6 + 40;
                    if (value_7 <= 0) {
                        *(uint64 *)&vector_4.m128d_f64[0] = math_long_16d2c8;
                        amount_10 = 0.0;
                        vector_10 = AS(Vec128, 0);
                    } else {
                        value_8 = value_1 + 41;
                        value_9 = 2 * value_7;
                        *(uint64 *)&vector_4.m128d_f64[0] = math_long_16d2c8;
                        vector_5 = AS(Vec128, 0);
                        amount_10 = 0.0;
                        do {
                            vector_6 = AS(Vec128, 0);
                            vector_6.m128d_f64[0] = (double)value_9 / *(double *)vector_13.m128_u64 * vector_4.m128d_f64[0] - amount_10;
                            *(uint64 *)&vector_7.m128d_f64[0] = *(uint64 *)&vector_6.m128d_f64[0] & block_16b0e0;
                            if (AS_DOUBLE(*(uint64 *)&vector_6.m128d_f64[0] & block_16b0e0) > *(double *)&math_long_16d050)
                                vector_4.m128d_f64[0] = vector_4.m128d_f64[0] * *(double *)&math_long_16d340;
                            amount_10 = vector_4.m128d_f64[0];
                            if (vector_7.m128d_f64[0] > *(double *)&math_long_16d050)
                                vector_5.m128d_f64[0] = vector_5.m128d_f64[0] * *(double *)&math_long_16d340;
                            vector_8.m128d_f64[1] = vector_6.m128d_f64[1];
                            vector_8.m128d_f64[0] = vector_6.m128d_f64[0] * *(double *)&math_long_16d340;
                            vector_9 = mm_cmplt_sd((Vec128)(uint64)math_long_16d050, vector_7);
                            vector_4 = mm_or_pd(mm_andn_pd(vector_9, vector_6), mm_and_pd(vector_8, vector_9));
                            vector_10 = vector_4;
                            if (value_6 != -39)
                                vector_10 = vector_5;
                            value_10 = value_8 + value_6-- - 1;
                            value_9 -= 2;
                            vector_5 = vector_10;
                        } while (value_10 > 1);
                    }
                    vector_11.m128d_f64[1] = vector_10.m128d_f64[1];
                    vector_12 = mm_cmplt_sd(mm_and_pd((Vec128)block_16b0e0, (Vec128) * (uint64 *)&buffer_2[0]),
                                            mm_and_pd((Vec128) * (uint64 *)&amount_11, (Vec128)block_16b0e0));
                    vector_11.m128d_f64[0] = vector_10.m128d_f64[0] * amount_11 / vector_4.m128d_f64[0];
                    vector_10.m128d_f64[0] = vector_10.m128d_f64[0] * buffer_2[0] / amount_10;
                    return AS(vec_f4, mm_or_pd(mm_andn_pd(vector_12, vector_10), mm_and_pd(vector_11, vector_12)));
                } else {
                    wide_1 = *(uint64 *)&buffer_2[0];
                    if (value_1 >= 2) {
                        amount_8 = amount_11;
                        value_4 = value_1 - 1;
                        value_5 = 2;
                        do {
                            amount_9 = *(double *)&wide_1;
                            wide_1 = 0;
                            *(double *)&wide_1 = (double)value_5 / *(double *)vector_13.m128_u64 * amount_9 - amount_8;
                            value_5 += 2;
                            amount_8 = amount_9;
                            --value_4;
                        } while (value_4);
                    }
                }
            } else {
                if (!value_1)
                    pointer_1 = &amount_11;
                return AS(vec_f4, (Vec128) * (uint64 *)pointer_1);
            }
        } else {
            wide_1 = 0;
            if ((uint32)value_1 <= 0x9F) {
                fill_bessel_recurrence_table(buffer_1, *(double *)vector_3.m128_u64);
                return AS(vec_f4, (Vec128) * (uint64 *)&buffer_1[value_1]);
            }
        }
        return AS(vec_f4, (Vec128)wide_1);
    }
    return AS(vec_f4, (Vec128)wide_2);
}

// Fills 160 Bessel values by backward recurrence and normalizes them.
int64 fill_bessel_recurrence_table(int64 arg_1, double amount_1) {
    int64 value_1, value_2, value_3, value_4, result;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5;
    double amount_2, amount_3, amount_4, amount_5;

    value_1 = 0;
    memset();
    vector_1 = (Vec128)(uint64)math_long_16d2c8;
    amount_2 = 0.0;
    value_2 = 159;
    value_3 = block_16b0e0;
    amount_3 = *(double *)&math_long_16d050;
    amount_4 = *(double *)&math_long_16d340;
    vector_2 = (Vec128)math_block_16b220;
    vector_3 = AS(Vec128, 0);
    do {
        *(double *)(arg_1 + 8 * value_2) = vector_1.m128d_f64[0];
        if ((value_2 & 1) != 0)
            goto LABEL_6;
        amount_5 = vector_1.m128d_f64[0];
        if (value_2)
            amount_5 = vector_1.m128d_f64[0] + vector_1.m128d_f64[0];
        vector_3.m128d_f64[0] = vector_3.m128d_f64[0] + amount_5;
        if (value_2) {
        LABEL_6:
            vector_4 = AS(Vec128, 0);
            vector_4.m128d_f64[0] = (double)(2 * (int)value_2) / amount_1 * vector_1.m128d_f64[0] - amount_2;
        } else {
            vector_4 = AS(Vec128, 0);
        }
        vector_3 = mm_unpacklo_pd(vector_3, vector_1);
        if (AS_DOUBLE(*(uint64 *)&vector_4.m128d_f64[0] & value_3) > amount_3) {
            vector_4.m128d_f64[0] = vector_4.m128d_f64[0] * amount_4;
            vector_3 = mm_mul_pd(vector_3, vector_2);
            value_4 = value_1;
            do {
                *(double *)(arg_1 + 8 * value_4 + 1272) = *(double *)(arg_1 + 8 * value_4 + 1272) * amount_4;
                ++value_4;
            } while (value_4 != 1);
        }
        --value_1;
        *(uint64 *)&amount_2 = *(uint128 *)&PUT_DOWN(mm_unpackhi_pd(vector_3, vector_3));
        vector_1 = vector_4;
    } while (value_2-- != 0);
    vector_5 = mm_movedup_pd(vector_3);
    for (result = 0; result != 160; result += 2)
        *(Vec128 *)(arg_1 + 8 * result) = mm_div_pd(*(Vec128 *)(arg_1 + 8 * result), vector_5);
    return result;
}

// Computes both Bessel kinds by asymptotic series for large arguments.
double compute_bessel_asymptotic(int64 arg_1, double *pointer_1, double *pointer_2, double amount_1, double amount_2, double amount_3,
                                 double amount_4, double amount_5, double amount_6, double amount_7) {
    double amount_8, amount_9, amount_10, amount_11, amount_12, amount_13, amount_14, result, amount_15;
    int value_1, value_2, value_3;

    amount_8 = 0.0;
    amount_9 = *(double *)&long_16d138;
    value_1 = 1;
    value_2 = 8;
    value_3 = 1;
    amount_10 = *(double *)&long_16d138;
    do {
        amount_11 = amount_10;
        amount_10 = (*(double *)&math_long_16d070 * (double)(int)arg_1 * (double)(int)arg_1 - (double)(value_1 * value_1)) * amount_10 /
                    ((double)value_2 * amount_1);
        if (AS_DOUBLE(*(uint64 *)&amount_10 & block_16b0e0) > AS_DOUBLE(*(uint64 *)&amount_11 & block_16b0e0) ||
            *(double *)&math_long_16d0c8 > AS_DOUBLE(*(uint64 *)&amount_10 & block_16b0e0)) {
            break;
        }
        amount_12 = amount_10;
        if ((value_3 & 2) != 0)
            amount_12 = -amount_10;
        amount_13 = *(double *)&long_16d1d0;
        if ((value_3 & 1) != 0) {
            amount_13 = amount_12;
            amount_12 = *(double *)&long_16d1d0;
        }
        amount_8 = amount_8 + amount_13;
        amount_9 = amount_9 + amount_12;
        ++value_3;
        value_1 += 2;
        value_2 += 8;
    } while (value_3 != 30);
    amount_14 = amount_1 - ((double)(int)arg_1 * *(double *)&long_16d1c8 + *(double *)&math_long_16d1f8) * *(double *)&long_16d380;
    amount_15 = sqrt(*(double *)&math_long_16d080 / (amount_1 * *(double *)&long_16d380));
    import_thunk_math_1d8();
    import_thunk_math_260();
    result = amount_15;
    *pointer_1 = (amount_9 * amount_14 - amount_14 * amount_8) * amount_15;
    *pointer_2 = (amount_9 * amount_14 + amount_14 * amount_8) * amount_15;
    return result;
}

// Bessel function of the first kind of order 1.
int64 _j1(double amount_1, double amount_2, double amount_3, double amount_4, double amount_5, double amount_6, double amount_7) {
    return AS(int64, compute_bessel_first_kind(1, AS(vec_f4, amount_1), amount_2, AS(vec_f4, amount_3), AS(vec_f4, amount_4), amount_5,
                                               amount_6, amount_7));
}

// Bessel function of the second kind of order 0.
int64 _y0(double amount_1, double amount_2, double amount_3, double amount_4, double amount_5, double amount_6, double amount_7) {
    return compute_bessel_second_kind(0, AS(vec_f4, amount_1), amount_2, amount_3, amount_4, amount_5, amount_6, amount_7);
}

// Computes Bessel Y of any order. Careful: this C does not know where the original gets xmm4_8, xmm5_8 from; the
// ELF uses the exact code.
double compute_bessel_second_kind(int arg_1, vec_f4 vector_1_in, double amount_1, double amount_2, double amount_3, double amount_4,
                                  double amount_5, double amount_6) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    int value_1, value_4, value_6, value_7;
    bool value_2;
    double result, amount_7, amount_8, amount_9, amount_10, amount_11, amount_12;
    int128 wide_1;
    Vec128 vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8;
    int64 value_3;
    uint32 value_5;
    Vec128 vector_9;
    double buffer_1[160];
    double buffer_2[3];

    // Never set in the original either: leftovers of the registers.
    amount_8 = 0;
    amount_9 = 0;
    if (arg_1 < 0) {
        value_1 = arg_1;
        while (1) {
            value_1 = -value_1;
            if ((arg_1 & 1) != 0)
                return -compute_bessel_second_kind(value_1, AS(vec_f4, vector_1), amount_1, *(double *)vector_1.m128_u64, amount_3,
                                                   amount_4, amount_5, amount_6);
            value_2 = arg_1 <= 0;
            arg_1 = value_1;
            if (value_2)
                goto LABEL_6;
        }
    } else {
        value_1 = arg_1;
    LABEL_6:
        result = 0.0;
        if (*(double *)vector_1.m128_u64 >= 0.0) {
            if (*(double *)vector_1.m128_u64 == 0.0) {
                *(uint32 *)_errno() = 34;
                return *(double *)&math_long_16d178;
            } else {
                *(uint64 *)&amount_7 = block_16b0e0 & vector_1.m128_u64[0];
                if (AS_DOUBLE(block_16b0e0 & vector_1.m128_u64[0]) < *(double *)&long_16d0d0) {
                    vector_9 = vector_1;
                    if (*(double *)&math_long_16d000 <= *(double *)vector_1.m128_u64) {
                        compute_bessel_asymptotic(0, buffer_1, buffer_2, *(double *)vector_1.m128_u64, amount_7,
                                                  *(double *)vector_1.m128_u64, amount_3, amount_4, amount_5, amount_6);
                        compute_bessel_asymptotic(1, buffer_1, &amount_12, *(double *)vector_9.m128_u64, amount_7,
                                                  *(double *)vector_1.m128_u64, amount_3, amount_8, amount_9, amount_6);
                    } else {
                        fill_bessel_recurrence_table(buffer_1, *(double *)vector_1.m128_u64);
                        wide_1 = (uint64)long_16d1c8;
                        *(double *)&wide_1 = *(double *)&long_16d1c8 * *(double *)vector_9.m128_u64;
                        import_thunk_math_220();
                        *(double *)&wide_1 = *(double *)&wide_1 + *(double *)&math_long_16d388;
                        vector_2.m128d_f64[1] = *((double *)&wide_1 + 1);
                        vector_2.m128d_f64[0] = *(double *)&wide_1 * *(double *)&math_long_16d348 * buffer_1[0];
                        vector_3 = (Vec128)(uint64)math_long_16d140;
                        vector_3.m128d_f64[0] =
                            *(double *)&math_long_16d140 / (*(double *)&long_16d380 * *(double *)vector_9.m128_u64) * buffer_1[0] +
                            (*(double *)&wide_1 + *(double *)&long_16d040) * *(double *)&math_long_16d348 * buffer_1[1];
                        vector_4 = mm_unpacklo_pd(vector_2, vector_3);
                        value_3 = 2;
                        value_4 = 1;
                        do {
                            value_5 = -(value_4 & 1) | 1;
                            vector_5 = AS(Vec128, 0);
                            vector_5.m128d_f64[0] = (double)value_4++;
                            vector_6 = AS(Vec128, 0);
                            vector_6.m128d_f64[0] = (double)value_4 * vector_5.m128d_f64[0];
                            vector_7 = mm_cvtepi32_pd(mm_insert_epi32(mm_cvtsi32_si128(value_5), (int)value_3 + 1, 1));
                            vector_8.m128d_f64[1] = vector_7.m128d_f64[1];
                            vector_8.m128d_f64[0] = vector_7.m128d_f64[0] * *(double *)&math_long_16d348;
                            vector_4 = mm_sub_pd(
                                vector_4, mm_div_pd(mm_mul_pd(mm_mul_pd(mm_unpacklo_pd((Vec128)math_block_16c380, vector_8), vector_7),
                                                              *(Vec128 *)&buffer_1[value_3]),
                                                    mm_unpacklo_pd(vector_5, vector_6)));
                            value_3 += 2;
                        } while (value_3 != 160);
                        amount_12 = vector_4.m128d_f64[1];
                        buffer_2[0] = vector_4.m128d_f64[0];
                    }
                    if (value_1) {
                        result = amount_12;
                        if (value_1 >= 2) {
                            amount_10 = buffer_2[0];
                            value_6 = value_1 - 1;
                            value_7 = 2;
                            do {
                                amount_11 = result;
                                result = (double)value_7 / *(double *)vector_9.m128_u64 * result - amount_10;
                                value_7 += 2;
                                amount_10 = amount_11;
                                --value_6;
                            } while (value_6);
                        }
                    } else {
                        return buffer_2[0];
                    }
                }
            }
        } else {
            *(uint32 *)_errno() = 33;
            return *(double *)&math_long_16d278;
        }
    }
    return result;
}

// Bessel function of the second kind of order 1.
int64 _y1(double amount_1, double amount_2, double amount_3, double amount_4, double amount_5, double amount_6, double amount_7) {
    return compute_bessel_second_kind(1, AS(vec_f4, amount_1), amount_2, amount_3, amount_4, amount_5, amount_6, amount_7);
}

// Returns a table of names used by the function lookup.
char ***get_complex_export_table(void) {
    return &math_pointer_1f0870;
}

// Remainder with quotient bits.
int64 PC_CALL remquo(int64 arg_1, int64 arg_2, int64 arg_3) {
    int64 value_1;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    return compute_remainder_quotient(arg_3, AS(vec_f4, value_1), AS(vec_f4, arg_2));
}

// Float remainder with quotient bits.
void PC_CALL remquof(int64 arg_1, int64 arg_2, int64 arg_3) {
    int64 value_1;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    compute_remainder_quotient(arg_3, AS(vec_f4, value_1), AS(vec_f4, arg_2));
}

// Splits a number into fraction and exponent. Careful: this C does not know where the original gets xmm0_8 from;
// the ELF uses the exact code.
int64 PC_CALL frexp_b3fb8(int64 arg_1, int64 arg_2) {
    double amount_1;

    // Never set in the original either: leftovers of the registers.
    amount_1 = 0;
    return frexp_or_zero((uint32 *)arg_2, amount_1);
}

// Float form of frexp. Careful: this C does not know where the original gets xmm0_4 from; the ELF uses the exact
// code.
void PC_CALL frexpf(int64 arg_1, int64 arg_2) {
    float amount_1;

    // Never set in the original either: leftovers of the registers.
    amount_1 = 0;
    frexp_or_zero((uint32 *)arg_2, amount_1);
}

// Scales by a power of two. Careful: this C does not know where the original gets xmm0_8 from; the ELF uses the
// exact code.
int64 PC_CALL ldexp_b40e4(int64 arg_1, int64 arg_2) {
    double amount_1;

    // Never set in the original either: leftovers of the registers.
    amount_1 = 0;
    return ldexp((uint32)arg_2, amount_1);
}

// Float form of ldexp. Careful: this C does not know where the original gets xmm0_4 from; the ELF uses the exact
// code.
void PC_CALL ldexpf(int64 arg_1, int64 arg_2) {
    float amount_1;

    // Never set in the original either: leftovers of the registers.
    amount_1 = 0;
    ldexp((uint32)arg_2, amount_1);
}

// Splits into integer and fraction parts.
int64 PC_CALL modf_b4294(int64 arg_1, int64 arg_2) {
    return AS(int64, ((vec_f4 (*)())modf)(arg_2));
}

// Float form of modf.
float PC_CALL modff(int64 arg_1, int64 arg_2) {
    double modf_2, amount_2;
    float amount_1;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;

    modf_2 = AS(double, ((vec_f4 (*)())modf)(&amount_2));
    amount_1 = amount_2;
    *(float *)arg_2 = amount_1;
    return modf_2;
}

// Classifies a double.
int16 _dtest(double amount_1) {
    int16 result;

    result = 1;
    if (AS_DOUBLE(block_16b0e0 & *(uint64 *)&amount_1) < *(double *)&long_16d0d0) {
        result = 0;
        if (amount_1 != 0.0)
            return (AS_DOUBLE(block_16b0e0 & *(uint64 *)&amount_1) >= *(double *)&math_long_16d0e8) | 0xFFFE;
    }
    return result;
}

// Classifies a float.
int16 _fdtest(float amount_1) {
    int16 result;

    result = 1;
    if (AS_FLOAT(block_16bde0 & LOW32(amount_1)) < *(float *)&int_16c7dc) {
        result = 0;
        if (amount_1 != 0.0)
            return (AS_FLOAT(block_16bde0 & LOW32(amount_1)) >= *(float *)&math_int_16c9d0) | 0xFFFE;
    }
    return result;
}

// Probably: classifies the double passed as second argument.
int16 classify_second_double_argument(double amount_1, double amount_2) {
    int16 result;

    result = 1;
    if (AS_DOUBLE(block_16b0e0 & *(uint64 *)&amount_2) < *(double *)&long_16d0d0) {
        result = 0;
        if (amount_2 != 0.0)
            return (AS_DOUBLE(block_16b0e0 & *(uint64 *)&amount_2) >= *(double *)&math_long_16d0e8) | 0xFFFE;
    }
    return result;
}

// Probably: classifies the float passed as second argument.
int16 classify_second_float_argument(double amount_1, float amount_2) {
    int16 result;

    result = 1;
    if (AS_FLOAT(block_16bde0 & LOW32(amount_2)) < *(float *)&int_16c7dc) {
        result = 0;
        if (amount_2 != 0.0)
            return (AS_FLOAT(block_16bde0 & LOW32(amount_2)) >= *(float *)&math_int_16c9d0) | 0xFFFE;
    }
    return result;
}

// Integer quotient and remainder.
int64 div(int64 arg_1, int64 arg_2, int arg_3, int arg_4) {
    int64 value_1;

    value_1 = (uint32)(arg_4 >> 31);
    LOW32(value_1) = arg_4 % arg_3;
    return (value_1 << 32) | (uint32)(arg_4 / arg_3);
}

// 64-bit quotient and remainder.
int64 *lldiv(int64 arg_1, int64 arg_2, int64 arg_3, int64 *pointer_1, int64 arg_4) {
    *pointer_1 = arg_3 / arg_4;
    pointer_1[1] = arg_3 % arg_4;
    return pointer_1;
}

// Swaps the two bytes of a 16-bit value.
int16 crt_byteswap_ushort(int64 arg_1, int64 arg_2, int64 arg_3, int16 arg_4) {
    return __ROL2__(arg_4, 8);
}

// Passes to the sine routine.
int64 call_sine(void) {
    return import_thunk_math_260();
}

// Passes to the cosine routine.
int64 call_cosine(void) {
    return import_thunk_math_1d8();
}

// Probably: passes to the routine after cosine, probably tangent.
int64 call_tangent(void) {
    return import_thunk_math_288();
}

// Probably: passes to a math routine, probably arc sine.
int64 call_arc_sine(void) {
    return import_thunk_math_1a0();
}

// Probably: passes to a math routine, probably arc cosine.
int64 call_arc_cosine(void) {
    return import_thunk_math_190();
}

// Probably: passes to a math routine, probably arc tangent.
int64 call_arc_tangent(void) {
    return import_thunk_math_1b0();
}

// Passes to the two argument arc tangent routine.
int64 call_arc_tangent2(void) {
    return import_thunk_math_1c0();
}

// Probably: passes to a math routine, probably hyperbolic sine.
int64 call_hyperbolic_sine(void) {
    return import_thunk_math_250();
}

// Probably: passes to a math routine, probably hyperbolic cosine.
int64 call_hyperbolic_cosine(void) {
    return import_thunk_math_1e8();
}

// Probably: passes to a math routine, probably hyperbolic tangent.
int64 call_hyperbolic_tangent(void) {
    return import_thunk_math_220();
}

// Probably: passes to another math routine.
int64 call_inverse_hyperbolic_routine(void) {
    return import_thunk_math_208();
}

// Probably: passes its argument to a math routine used by the complex functions.
int64 call_exponential_family_double(double amount_1, double amount_2) {
    return compute_sinh_guarded(amount_1, amount_2);
}

// Probably: float wrapper of that routine.
float call_exponential_family_float(float amount_1, double amount_2) {
    double value_1;

    value_1 = amount_1;
    compute_sinh_guarded(value_1, amount_2);
    return value_1;
}

// Probably: short math routine whose body the card does not show.
int64 return_inline_math_result(double amount_1) {
    int64 result;

    make_nan_or_zero(amount_1);
    return result;
}

// Probably: float wrapper of a math routine used by the complex functions.
float call_hyperbolic_kernel_float(float amount_1) {
    return make_nan_or_zero(amount_1);
}

// Probably: passes two doubles to a math routine.
int64 call_binary_math_double(double amount_1, double amount_2) {
    return check_atanh_domain(amount_1, amount_2);
}

// Probably: float wrapper of that two argument routine.
float call_binary_math_float(float amount_1, double amount_2) {
    double value_1;

    value_1 = amount_1;
    check_atanh_domain(value_1, amount_2);
    return value_1;
}

// Probably: passes one double to a math routine.
int64 call_unary_math_double(double amount_1) {
    return AS(int64, asinh(AS(vec_f4, amount_1)));
}

// Probably: float wrapper of that routine.
float call_unary_math_float(float amount_1) {
    return AS(float, asinh(AS(vec_f4, amount_1)));
}

// Probably: short math routine whose body the card does not show.
int64 return_second_inline_result(double amount_1) {
    int64 result;

    acosh(amount_1);
    return result;
}

// Probably: float wrapper of another one argument math routine.
float call_second_unary_float(float amount_1) {
    return acosh(amount_1);
}

// Probably: passes two doubles to another math routine.
int64 call_second_binary_double(double amount_1, double amount_2) {
    return AS(int64, ((vec_f4 (*)())atanh)(amount_1, amount_2));
}

// Probably: float wrapper of that routine.
float call_second_binary_float(float amount_1, double amount_2) {
    return AS(float, ((vec_f4 (*)())atanh)(amount_1, amount_2));
}

// Passes three doubles to the fused multiply add routine.
int64 fma_double(double amount_1, double amount_2, double amount_3) {
    return expm1_or_passthrough(amount_1, amount_2, amount_3);
}

// Float wrapper of the three argument routine.
float fma_float(float amount_1, double amount_2, double amount_3) {
    double value_1;

    value_1 = amount_1;
    expm1_or_passthrough(value_1, amount_2, amount_3);
    return value_1;
}

// Probably: passes one double to another math routine.
int64 call_third_unary_double(double amount_1) {
    return call_math_import_for_double(amount_1);
}

// Probably: float routine that returns its value through an inline step.
float return_float_from_inline_math(float amount_1) {
    double value_1;

    value_1 = amount_1;
    call_math_import_for_double(value_1);
    return value_1;
}

// Probably: passes to another math routine.
int64 call_argumentless_math_routine(void) {
    return import_thunk_math_238();
}

// Returns its float argument.
float return_float_unchanged(float amount_1) {
    import_thunk_math_238();
    return amount_1;
}

// Passes to the logarithm routine.
int64 log_double(double amount_1) {
    return fmod_by_constant(AS(vec_f4, amount_1));
}

// Float wrapper of the logarithm.
float log_float(float amount_1) {
    return fmod_by_constant(AS(vec_f4, amount_1));
}

// Probably: passes to the routine used like log1p by clog.
int64 log1p_double(double amount_1, double amount_2) {
    return compute_log1p_guarded(amount_1, amount_2);
}

// Probably: float wrapper of that routine.
float log1p_float(float amount_1, double amount_2) {
    double value_1;

    value_1 = amount_1;
    compute_log1p_guarded(value_1, amount_2);
    return value_1;
}

extern _UNKNOWN inside_b49f2;

// Handles zero and infinity before extracting the exponent. Careful: it goes on inside of another function, and
// this C does not show what it hands over; the ELF uses the exact code.
int64 compute_binary_exponent(double amount_1) {
    if (amount_1 == 0.0 || AS_DOUBLE(block_16b0e0 & *(uint64 *)&amount_1) >= *(double *)&long_16d0d0)
        continue_at(inside_b49f2);
    return ((int128 (*)())return_exponent_as_double)();
}

// Returns the binary exponent of a number as a double. Careful: this C does not know where the original gets rax
// from; the ELF uses the exact code.
int128 return_exponent_as_double(double amount_1) {
    int64 value_1;
    int128 value_2;
    uint32 buffer_1[3];

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    buffer_1[0] = HIGH32(value_1);
    frexp_or_zero(buffer_1, amount_1);
    value_2 = 0;
    *(double *)&value_2 = (double)(buffer_1[0] - 1);
    return value_2;
}

// Returns the binary exponent as an integer with special values.
int64 ilogb(double amount_1) {
    int64 result;

    result = 0x80000000LL;
    if (amount_1 != 0.0) {
        if (AS_DOUBLE(block_16b0e0 & *(uint64 *)&amount_1) == *(double *)&long_16d0d0)
            return 0x7FFFFFFF;
        else
            return extract_integer_exponent(amount_1);
    }
    return result;
}

// Gets the exponent with frexp and subtracts one. Careful: this C does not know where the original gets rax
// from; the ELF uses the exact code.
int64 extract_integer_exponent(double amount_1) {
    int64 value_1;
    uint32 buffer_1[3];

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    buffer_1[0] = HIGH32(value_1);
    frexp_or_zero(buffer_1, amount_1);
    return (uint32)(buffer_1[0] - 1);
}

// Float form of logb.
float logbf(float amount_1) {
    double value_1;

    value_1 = amount_1;
    compute_binary_exponent(value_1);
    return value_1;
}

// Square root.
double crt_sqrt_b4a5b(double amount_1) {
    return sqrt(amount_1);
}

// Float square root.
float crt_sqrtf(float amount_1) {
    return fsqrt(amount_1);
}

// Probably: passes to a math routine, probably the cube root.
int64 cbrt_b4a70(double amount_1) {
    return cbrt_if_nonzero(amount_1);
}

// Probably: float wrapper, probably of the cube root.
float cbrtf(float amount_1) {
    double value_1;

    value_1 = amount_1;
    cbrt_if_nonzero(value_1);
    return value_1;
}

// Passes to the hypotenuse routine.
int64 hypot_b4a8d(double amount_1, double amount_2) {
    int64 result;

    hypot(amount_1, amount_2);
    return result;
}

// Float hypotenuse.
float hypotf_b4a98(float amount_1, float amount_2) {
    return hypot(amount_1, amount_2);
}

// Clears the sign of a double.
vec_f4 crt_fabs(vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    return AS(vec_f4, mm_and_ps(vector_1, (Vec128)block_16b0e0));
}

// Clears the sign of a float.
vec_f4 crt_fabsf(vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    return AS(vec_f4, mm_and_ps(vector_1, (Vec128)block_16bde0));
}

// Rounds a double down.
vec_f4 floor(vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    return AS(vec_f4, mm_round_sd(vector_1, vector_1, 9));
}

// Rounds a float down.
vec_f4 floorf(vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    return AS(vec_f4, mm_round_ss(vector_1, vector_1, 9));
}

// Rounds a double up.
vec_f4 ceil(vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    return AS(vec_f4, mm_round_sd(vector_1, vector_1, 10));
}

// Rounds a float up.
vec_f4 ceilf(vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    return AS(vec_f4, mm_round_ss(vector_1, vector_1, 10));
}

// Rounds a double toward zero.
vec_f4 trunc(vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    return AS(vec_f4, mm_round_sd(vector_1, vector_1, 11));
}

// Rounds a float toward zero.
vec_f4 truncf(vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    return AS(vec_f4, mm_round_ss(vector_1, vector_1, 11));
}

// Rounds a double to nearest, halves away from zero.
double round(vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    double amount_1, amount_2, result;
    Vec128 vector_2, vector_3;

    vector_2 = vector_1;
    amount_1 = mm_round_sd(vector_1, vector_1, 11).m128d_f64[0];
    vector_2.m128d_f64[0] = vector_2.m128d_f64[0] - amount_1;
    if (vector_2.m128d_f64[0] >= *(double *)&long_16d1c8)
        return amount_1 + *(double *)&long_16d138;
    *(uint64 *)&vector_3.m128d_f64[0] = math_long_16d190;
    amount_2 = mm_cmple_sd(vector_2, vector_3).m128d_f64[0];
    *(uint64 *)&result =
        ~*(uint64 *)&amount_2 & *(uint64 *)&amount_1 | AS_UINT64(*(double *)&long_16d040 + amount_1) & *(uint64 *)&amount_2;
    return result;
}

// Float form of round.
float roundf(float amount_1, vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    double amount_2, amount_3, value_1;
    Vec128 vector_2;

    vector_1.m128d_f64[0] = amount_1;
    amount_2 = mm_round_sd((Vec128)0LL, vector_1, 11).m128d_f64[0];
    vector_1.m128d_f64[0] = vector_1.m128d_f64[0] - amount_2;
    if (vector_1.m128d_f64[0] >= *(double *)&long_16d1c8) {
        return amount_2 + *(double *)&long_16d138;
    } else {
        *(uint64 *)&vector_2.m128d_f64[0] = math_long_16d190;
        amount_3 = mm_cmple_sd(vector_1, vector_2).m128d_f64[0];
        *(uint64 *)&value_1 =
            ~*(uint64 *)&amount_3 & *(uint64 *)&amount_2 | AS_UINT64(*(double *)&long_16d040 + amount_2) & *(uint64 *)&amount_3;
    }
    return value_1;
}

// Rounds a double in the current mode.
vec_f4 nearbyint(vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    return AS(vec_f4, mm_round_sd(vector_1, vector_1, 4));
}

// Rounds a float in the current mode.
vec_f4 nearbyintf(vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    return AS(vec_f4, mm_round_ss(vector_1, vector_1, 4));
}

// Joins magnitude and sign of two doubles.
vec_f4 copysign(vec_f4 vector_1_in, vec_f4 vector_2_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2 = {.f4 = vector_2_in};
    return AS(vec_f4, mm_or_ps(mm_and_ps(vector_1, (Vec128)block_16b0e0), mm_and_ps(vector_2, (Vec128)block_16c180)));
}

// Joins magnitude and sign of two floats.
vec_f4 copysignf(vec_f4 vector_1_in, vec_f4 vector_2_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2 = {.f4 = vector_2_in};
    return AS(vec_f4, mm_or_ps(mm_and_ps(vector_1, (Vec128)block_16bde0), mm_and_ps(vector_2, (Vec128)block_16c1e0)));
}

// Smaller of two doubles, ignoring NaN.
vec_f4 fmin(vec_f4 vector_1_in, vec_f4 vector_2_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2 = {.f4 = vector_2_in};
    Vec128 vector_3, vector_4;

    vector_3 = mm_cmpunord_sd(vector_1, vector_1);
    vector_4 = mm_and_pd(vector_3, vector_2);
    vector_2.m128d_f64[0] = AS(double, fmin(AS(vec_f4, vector_2.m128d_f64[0]), AS(vec_f4, vector_1.m128d_f64[0])));
    return AS(vec_f4, mm_or_pd(mm_andn_pd(vector_3, vector_2), vector_4));
}

// Smaller of two floats.
vec_f4 fminf(vec_f4 fmaxf_2_in, vec_f4 fminf_2_in) {
    Vec128 fmaxf_2 = {.f4 = fmaxf_2_in};
    Vec128 fminf_2 = {.f4 = fminf_2_in};
    Vec128 vector_1, vector_2;

    vector_1 = mm_cmpunord_ss(fmaxf_2, fmaxf_2);
    vector_2 = mm_and_ps(vector_1, fminf_2);
    fminf_2.m128_f32[0] = AS(float, fminf(AS(vec_f4, fminf_2.m128_f32[0]), AS(vec_f4, fmaxf_2.m128_f32[0])));
    return AS(vec_f4, mm_or_ps(mm_andnot_ps(vector_1, fminf_2), vector_2));
}

// Larger of two doubles.
vec_f4 fmax(vec_f4 vector_1_in, vec_f4 vector_2_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2 = {.f4 = vector_2_in};
    Vec128 vector_3, vector_4;

    vector_3 = mm_cmpunord_sd(vector_1, vector_1);
    vector_4 = mm_and_pd(vector_3, vector_2);
    vector_2.m128d_f64[0] = AS(double, fmax(AS(vec_f4, vector_2.m128d_f64[0]), AS(vec_f4, vector_1.m128d_f64[0])));
    return AS(vec_f4, mm_or_pd(mm_andn_pd(vector_3, vector_2), vector_4));
}

// Larger of two floats.
vec_f4 fmaxf(vec_f4 fmaxf_2_in, vec_f4 fmaxf_3_in) {
    Vec128 fmaxf_2 = {.f4 = fmaxf_2_in};
    Vec128 fmaxf_3 = {.f4 = fmaxf_3_in};
    Vec128 vector_1, vector_2;

    vector_1 = mm_cmpunord_ss(fmaxf_2, fmaxf_2);
    vector_2 = mm_and_ps(vector_1, fmaxf_3);
    fmaxf_3.m128_f32[0] = AS(float, fmaxf(AS(vec_f4, fmaxf_3.m128_f32[0]), AS(vec_f4, fmaxf_2.m128_f32[0])));
    return AS(vec_f4, mm_or_ps(mm_andnot_ps(vector_1, fmaxf_3), vector_2));
}

// Positive difference of doubles.
vec_f4 fdim(vec_f4 vector_1_in, vec_f4 vector_2_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2 = {.f4 = vector_2_in};
    Vec128 vector_3;

    vector_3.m128d_f64[1] = vector_1.m128d_f64[1];
    vector_3.m128d_f64[0] = vector_1.m128d_f64[0] - vector_2.m128d_f64[0];
    return AS(vec_f4, mm_and_pd(mm_cmplt_sd(vector_2, vector_1), vector_3));
}

// Positive difference of floats.
float fdimf(float amount_1, float amount_2) {
    if (amount_1 > amount_2)
        return amount_1 - amount_2;
    else
        return 0.0;
}

// IEEE remainder of doubles.
int64 remainder(double amount_1, double amount_2) {
    uint8 buffer_1[4];

    return compute_remainder_quotient(buffer_1, AS(vec_f4, amount_1), AS(vec_f4, amount_2));
}

// Computes remainder and quotient bits.
int64 compute_remainder_quotient(int *pointer_1, vec_f4 vector_1_in, vec_f4 vector_2_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2 = {.f4 = vector_2_in};
    double amount_1, amount_2;
    int value_1, value_3, value_4;
    int64 result;
    bool value_2;
    Vec128 vector_3, vector_5;
    Vec128 vector_4;

    vector_5 = mm_and_pd(vector_2, (Vec128)block_16b0e0);
    vector_4 = vector_1;
    *(uint64 *)&amount_1 = block_16b0e0 & vector_1.m128i_i64[0];
    import_thunk_math_208();
    value_1 = 4;
    LOW32(result) = 0;
    do {
        amount_2 = (double)value_1 * vector_5.m128d_f64[0];
        value_2 = amount_1 < amount_2;
        if (amount_1 >= amount_2)
            amount_1 = amount_1 - amount_2;
        value_3 = value_1;
        if (value_2)
            value_3 = 0;
        result = (uint32)(value_3 + result);
        value_2 = (uint32)(value_1 + 1) < 3;
        value_1 /= 2;
    } while (!value_2);
    if (amount_1 + amount_1 > vector_5.m128d_f64[0] || amount_1 + amount_1 == vector_5.m128d_f64[0] && (result & 1) != 0)
        result = (uint32)(result + 1);
    vector_3 = (Vec128)mm_load_si128(&vector_4);
    value_4 = -(int)result;
    if ((mm_cvtsi128_si32((Vec128)mm_xor_pd(mm_cmplt_pd(vector_3, (Vec128)0LL), mm_cmpnlt_pd(vector_2, (Vec128)0LL))) & 1) != 0)
        value_4 = result;
    *pointer_1 = value_4;
    return result;
}

// IEEE remainder of floats.
float remainderf(float amount_1, float amount_2) {
    uint8 buffer_1[4];

    return compute_remainder_quotient(buffer_1, AS(vec_f4, amount_1), AS(vec_f4, amount_2));
}

// Multiplies and adds.
double fma(double amount_1, double amount_2, double amount_3) {
    return amount_2 * amount_1 + amount_3;
}

// Float multiply and add.
float fmaf(float amount_1, float amount_2, float amount_3) {
    return fma(amount_1, amount_2, amount_3);
}

// Error function.
vec_f4 erf(vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2, vector_3, vector_4;
    double amount_1, amount_2, amount_3, amount_4;
    int value_1, i;

    vector_2 = vector_1;
    vector_3 = mm_and_pd((Vec128)block_16b0e0, vector_1);
    if (vector_3.m128d_f64[0] <= *(double *)&math_long_16d080) {
        amount_1 = AS_DOUBLE(block_16c180 ^ *(uint64 *)&vector_1.m128d_f64[0]) * vector_1.m128d_f64[0];
        value_1 = 3;
        amount_2 = *(double *)&long_16d138;
        amount_3 = vector_2.m128d_f64[0];
        do {
            amount_3 = amount_3 * (amount_1 / amount_2);
            vector_2.m128d_f64[0] = vector_2.m128d_f64[0] + amount_3 / (double)value_1;
            amount_2 = amount_2 + *(double *)&long_16d138;
            value_1 += 2;
        } while (value_1 != 121);
        vector_2.m128d_f64[0] = vector_2.m128d_f64[0] * *(double *)&math_long_16d018;
        return AS(vec_f4, vector_2);
    } else {
        if (vector_3.m128d_f64[0] <= *(double *)&math_long_16d048) {
            amount_4 = 0.0;
            for (i = 61; (uint32)i > 1; amount_4 = (double)i * *(double *)&long_16d1c8 / (amount_4 + vector_3.m128d_f64[0]))
                --i;
            vector_4 = mm_xor_pd((Vec128)block_16c180, vector_3);
            import_thunk_math_1e8();
            vector_4.m128d_f64[0] =
                vector_4.m128d_f64[0] * vector_3.m128d_f64[0] / *(double *)&math_long_16d0f0 / (amount_4 + vector_3.m128d_f64[0]) +
                *(double *)&long_16d138;
            vector_2 = vector_1;
        } else {
            vector_4 = (Vec128)(uint64)long_16d138;
        }
        return AS(vec_f4, mm_or_pd(mm_and_pd(vector_4, (Vec128)block_16b0e0), mm_and_pd(vector_2, (Vec128)block_16c180)));
    }
}

// Float error function.
float erff(float amount_1, double amount_2) {
    return AS(float, ((vec_f4 (*)())erf)(amount_1, amount_2));
}

// Complementary error function.
#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/modhost/math.s.
double erfc(double amount_1, double amount_2) {
    double result, amount_3, amount_4;
    int i;

    if (amount_1 <= *(double *)&math_long_16d080)
        return *(double *)&long_16d138 - erf(amount_1, amount_2);
    result = 0.0;
    if (amount_1 <= *(double *)&math_long_16d248) {
        amount_3 = 0.0;
        for (i = 61; (uint32)i > 1; amount_3 = (double)i * *(double *)&long_16d1c8 / (amount_3 + amount_1))
            --i;
        amount_4 = AS_DOUBLE(block_16c180 ^ *(uint64 *)&amount_1) * amount_1;
        import_thunk_math_1e8();
        return amount_4 / *(double *)&math_long_16d200 / (amount_3 + amount_1);
    }
    return result;
}
#endif

// Float complementary error function.
float erfcf(float amount_1, double amount_2) {
    return erfc(amount_1, amount_2);
}

// Gamma function.
vec_f4 tgamma(vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    double amount_1, amount_2, tgamma_2, amount_3, amount_4, amount_5, amount_6, amount_7, amount_8, amount_9;
    Vec128 vector_2;
    int128 wide_1;
    int64 i;
    double *pointer_1;

    *(uint64 *)&amount_1 = *(uint128 *)&PUT_DOWN(mm_round_sd((Vec128)0LL, vector_1, 9));
    if (vector_1.m128d_f64[0] <= 0.0 && amount_1 == vector_1.m128d_f64[0]) {
        if (vector_1.m128d_f64[0] == 0.0)
            return AS(vec_f4, mm_or_pd(mm_and_pd(vector_1, (Vec128)block_16c180), (Vec128)math_block_16c0d0));
        return AS(vec_f4, (Vec128)(uint64)math_long_16d278);
    } else if (*(double *)&long_16d1c8 <= vector_1.m128d_f64[0]) {
        if (vector_1.m128d_f64[0] <= *(double *)&math_long_16d280) {
            if (*(double *)&math_long_16d098 > vector_1.m128d_f64[0] && amount_1 == vector_1.m128d_f64[0]) {
                if (vector_1.m128d_f64[0] <= *(double *)&math_long_16d080) {
                    return AS(vec_f4, (Vec128)(uint64)long_16d138);
                } else {
                    amount_3 = *(double *)&math_long_16d080;
                    wide_1 = (uint64)long_16d138;
                    do {
                        *(double *)&wide_1 = *(double *)&wide_1 * amount_3;
                        amount_3 = amount_3 + *(double *)&long_16d138;
                    } while (vector_1.m128d_f64[0] > amount_3);
                }
            } else {
                amount_4 = *(double *)&math_long_16d198 + vector_1.m128d_f64[0];
                import_thunk_math_250();
                amount_9 = amount_4;
                amount_7 = *(double *)&math_long_16d270 * amount_4;
                import_thunk_math_1e8();
                amount_5 = -amount_4 * amount_7;
                amount_6 = *(double *)&math_long_16d288;
                pointer_1 = (double *)&math_data_1bba60;
                for (i = 0; i != 8; ++i)
                    amount_6 = amount_6 + *pointer_1++ / ((double)(int)i + vector_1.m128d_f64[0]);
                wide_1 = *(uint64 *)&amount_9;
                *(double *)&wide_1 = amount_9 * amount_5 * amount_6;
            }
        } else {
            return AS(vec_f4, (Vec128)(uint64)long_16d0d0);
        }
    } else {
        amount_2 = vector_1.m128d_f64[0] * *(double *)&long_16d380;
        import_thunk_math_260();
        amount_8 = amount_2;
        vector_2 = (Vec128)(uint64)long_16d138;
        vector_2.m128d_f64[0] = *(double *)&long_16d138 - vector_1.m128d_f64[0];
        tgamma_2 = AS(Vec128, tgamma(AS(vec_f4, vector_2))).m128d_f64[0];
        wide_1 = (uint64)long_16d380;
        *(double *)&wide_1 = *(double *)&long_16d380 / (tgamma_2 * amount_8);
    }
    return AS(vec_f4, (Vec128)wide_1);
}

// Float gamma function.
float tgammaf(float amount_1, double amount_2, double amount_3, double amount_4) {
    return AS(float, ((vec_f4 (*)())tgamma)(amount_1, amount_2, amount_3, amount_4));
}

// Logarithm of the gamma function.
vec_f4 lgamma(vec_f4 vector_1_in, double amount_1, double amount_2) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 value_1, vector_2;
    double amount_3, amount_4, amount_5, amount_6, amount_7, amount_8, amount_9, amount_10;
    int128 wide_1;
    int64 i;
    double *pointer_1;

    value_1 = vector_1;
    if (AS_DOUBLE(block_16b0e0 & *(uint64 *)&vector_1.m128d_f64[0]) == *(double *)&long_16d0d0) {
        value_1.m128d_f64[0] = vector_1.m128d_f64[0] * vector_1.m128d_f64[0];
    } else if (vector_1.m128d_f64[0] <= 0.0 && mm_round_sd((Vec128)0LL, vector_1, 9).m128d_f64[0] == vector_1.m128d_f64[0]) {
        return AS(vec_f4, (Vec128)(uint64)long_16d0d0);
    } else {
        amount_8 = vector_1.m128d_f64[0];
        if (*(double *)&long_16d1c8 <= vector_1.m128d_f64[0]) {
            amount_5 = *(double *)&math_long_16d198 + vector_1.m128d_f64[0];
            amount_7 = *(double *)&math_long_16d190 + value_1.m128d_f64[0];
            amount_10 = *(double *)&math_long_16d198 + value_1.m128d_f64[0];
            import_thunk_math_220();
            amount_6 = amount_5 * amount_7 + *(double *)&math_long_16d328;
            wide_1 = (uint64)math_long_16d288;
            pointer_1 = (double *)&math_data_1bba60;
            for (i = 0; i != 8; ++i)
                *(double *)&wide_1 = *(double *)&wide_1 + *pointer_1++ / ((double)(int)i + value_1.m128d_f64[0]);
            amount_9 = amount_6 - amount_10;
            import_thunk_math_220();
            value_1.m128d_f64[1] = *((double *)&wide_1 + 1);
            value_1.m128d_f64[0] = *(double *)&wide_1 + amount_9;
        } else {
            amount_3 = vector_1.m128d_f64[0] * *(double *)&long_16d380;
            import_thunk_math_260();
            amount_4 = *(double *)&long_16d380 / AS_DOUBLE(*(uint64 *)&amount_3 & block_16b0e0);
            import_thunk_math_220();
            vector_2 = (Vec128)(uint64)long_16d138;
            vector_2.m128d_f64[0] = *(double *)&long_16d138 - amount_8;
            value_1 = (Vec128) * (uint64 *)&amount_4;
            value_1.m128d_f64[0] = amount_4 - AS(Vec128, lgamma(AS(vec_f4, vector_2), amount_4, amount_2)).m128d_f64[0];
        }
    }
    return AS(vec_f4, value_1);
}

// Float log gamma.
float lgammaf(float amount_1, double amount_2, double amount_3) {
    return AS(float, ((vec_f4 (*)())lgamma)(amount_1, amount_2, amount_3));
}

// Next double toward a target.
vec_f4 nextafter(vec_f4 vector_1_in, vec_f4 vector_2_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2 = {.f4 = vector_2_in};
    if (vector_1.m128d_f64[0] != vector_2.m128d_f64[0]) {
        if (vector_1.m128d_f64[0] == 0.0)
            return AS(vec_f4, mm_or_pd(mm_and_pd(vector_2, (Vec128)block_16c180), (Vec128)math_block_16c2d0));
        else
            return AS(vec_f4, (Vec128)(*(uint64 *)&vector_1.m128d_f64[0] +
                                       (~((uint64) * (uint128 *)&PUT_DOWN(mm_cmplt_pd(vector_1, vector_2)) ^
                                          (uint64) * (uint128 *)&PUT_DOWN(mm_cmpnlt_pd((Vec128)0LL, vector_1))) |
                                        1)));
    }
    return AS(vec_f4, vector_2);
}

// Next float toward a target.
vec_f4 nextafterf(vec_f4 vector_1_in, vec_f4 vector_2_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2 = {.f4 = vector_2_in};
    if (*(float *)vector_1.m128i_i32 != vector_2.m128_f32[0]) {
        if (*(float *)vector_1.m128i_i32 == 0.0)
            return AS(vec_f4, mm_or_ps(mm_and_ps(vector_2, (Vec128)block_16c1e0), (Vec128)block_16b810));
        else
            return AS(vec_f4, (Vec128)mm_cvtsi32_si128(mm_cvtsi128_si32(vector_1) +
                                                       (~mm_cvtsi128_si32((Vec128)mm_xor_ps(mm_cmplt_ps((Vec128)vector_1, vector_2),
                                                                                            mm_cmpnlt_ps((Vec128)0LL, (Vec128)vector_1))) |
                                                        1u)));
    }
    return AS(vec_f4, vector_2);
}

// Next float toward a double target.
vec_f4 nexttowardf(vec_f4 result_in, double amount_1) {
    Vec128 result = {.f4 = result_in};
    Vec128 vector_1;
    double amount_2;

    vector_1 = result;
    amount_2 = result.m128_f32[0];
    if (result.m128_f32[0] > amount_1)
        result = (Vec128)(uint32)math_int_16c624;
    if (amount_1 > amount_2)
        result = (Vec128)(uint32)int_16c7dc;
    if (result.m128_f32[0] != vector_1.m128_f32[0]) {
        if (vector_1.m128_f32[0] == 0.0)
            return AS(vec_f4, mm_or_ps(mm_and_ps(result, (Vec128)block_16c1e0), (Vec128)block_16b810));
        else
            return AS(vec_f4,
                      (Vec128)mm_cvtsi32_si128(
                          mm_cvtsi128_si32((Vec128)vector_1) +
                          (~mm_cvtsi128_si32((Vec128)mm_xor_ps(mm_cmplt_ps(vector_1, result), mm_cmpnlt_ps((Vec128)0LL, vector_1))) | 1u)));
    }
    return AS(vec_f4, result);
}

// Integer binary exponent of a float.
int64 ilogbf(float amount_1) {
    int64 result;
    double amount_2;

    result = 0x80000000LL;
    if (amount_1 != 0.0) {
        amount_2 = amount_1;
        if (AS_DOUBLE(block_16b0e0 & *(uint64 *)&amount_2) == *(double *)&long_16d0d0)
            return 0x7FFFFFFF;
        else
            return extract_float_exponent(amount_2);
    }
    return result;
}

// Gets the exponent with frexp and subtracts one. Careful: this C does not know where the original gets rax
// from; the ELF uses the exact code.
int64 extract_float_exponent(double amount_1) {
    int64 value_1;
    uint32 buffer_1[3];

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    buffer_1[0] = HIGH32(value_1);
    frexp_or_zero(buffer_1, amount_1);
    return (uint32)(buffer_1[0] - 1);
}

// Returns a double NaN.
double nan(double amount_1) {
    return *(double *)&math_long_16d278;
}

// Returns a float NaN.
float nanf(double amount_1) {
    return *(float *)&math_int_16ca38;
}

// Flips the sign of a double.
vec_f4 _chgsign(vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    return AS(vec_f4, mm_xor_ps(vector_1, (Vec128)block_16c180));
}

// Flips the sign of a float.
vec_f4 _chgsignf(vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    return AS(vec_f4, mm_xor_ps(vector_1, (Vec128)block_16c1e0));
}

// Rounds a double to a long.
int64 lround(vec_f4 vector_1_in, vec_f4 vector_2_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2 = {.f4 = vector_2_in};
    double amount_1, amount_2, amount_3;
    Vec128 vector_3;

    amount_1 = mm_round_sd(vector_2, vector_1, 11).m128d_f64[0];
    vector_1.m128d_f64[0] = vector_1.m128d_f64[0] - amount_1;
    if (vector_1.m128d_f64[0] >= *(double *)&long_16d1c8) {
        amount_3 = amount_1 + *(double *)&long_16d138;
    } else {
        *(uint64 *)&vector_3.m128d_f64[0] = math_long_16d190;
        amount_2 = mm_cmple_sd(vector_1, vector_3).m128d_f64[0];
        *(uint64 *)&amount_3 =
            ~*(uint64 *)&amount_2 & *(uint64 *)&amount_1 | AS_UINT64(*(double *)&long_16d040 + amount_1) & *(uint64 *)&amount_2;
    }
    return (uint32)(int)amount_3;
}

// Rounds a float to a long.
int64 lroundf(float amount_1, vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    double amount_2, amount_3, amount_4;
    Vec128 vector_2;

    vector_1.m128d_f64[0] = amount_1;
    amount_2 = mm_round_sd((Vec128)0LL, vector_1, 11).m128d_f64[0];
    vector_1.m128d_f64[0] = vector_1.m128d_f64[0] - amount_2;
    if (vector_1.m128d_f64[0] >= *(double *)&long_16d1c8) {
        amount_4 = amount_2 + *(double *)&long_16d138;
    } else {
        *(uint64 *)&vector_2.m128d_f64[0] = math_long_16d190;
        amount_3 = mm_cmple_sd(vector_1, vector_2).m128d_f64[0];
        *(uint64 *)&amount_4 =
            ~*(uint64 *)&amount_3 & *(uint64 *)&amount_2 | AS_UINT64(*(double *)&long_16d040 + amount_2) & *(uint64 *)&amount_3;
    }
    return (uint32)(int)amount_4;
}

// Rounds a double to a long long.
int64 llround(vec_f4 vector_1_in, vec_f4 vector_2_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2 = {.f4 = vector_2_in};
    double amount_1, amount_2, amount_3;
    Vec128 vector_3;

    amount_1 = mm_round_sd(vector_2, vector_1, 11).m128d_f64[0];
    vector_1.m128d_f64[0] = vector_1.m128d_f64[0] - amount_1;
    if (vector_1.m128d_f64[0] >= *(double *)&long_16d1c8) {
        amount_3 = amount_1 + *(double *)&long_16d138;
    } else {
        *(uint64 *)&vector_3.m128d_f64[0] = math_long_16d190;
        amount_2 = mm_cmple_sd(vector_1, vector_3).m128d_f64[0];
        *(uint64 *)&amount_3 =
            ~*(uint64 *)&amount_2 & *(uint64 *)&amount_1 | AS_UINT64(*(double *)&long_16d040 + amount_1) & *(uint64 *)&amount_2;
    }
    return (uint32)(int)amount_3;
}

// Rounds a float to a long long.
int64 llroundf(float amount_1, vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    double amount_2, amount_3, amount_4;
    Vec128 vector_2;

    vector_1.m128d_f64[0] = amount_1;
    amount_2 = mm_round_sd((Vec128)0LL, vector_1, 11).m128d_f64[0];
    vector_1.m128d_f64[0] = vector_1.m128d_f64[0] - amount_2;
    if (vector_1.m128d_f64[0] >= *(double *)&long_16d1c8) {
        amount_4 = amount_2 + *(double *)&long_16d138;
    } else {
        *(uint64 *)&vector_2.m128d_f64[0] = math_long_16d190;
        amount_3 = mm_cmple_sd(vector_1, vector_2).m128d_f64[0];
        *(uint64 *)&amount_4 =
            ~*(uint64 *)&amount_3 & *(uint64 *)&amount_2 | AS_UINT64(*(double *)&long_16d040 + amount_2) & *(uint64 *)&amount_3;
    }
    return (uint32)(int)amount_4;
}

// Converts a double to long in the current rounding mode.
int64 lrint(vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    return (uint32)(int)mm_round_sd(vector_1, vector_1, 4).m128d_f64[0];
}

// Float form of lrint.
int64 lrintf(vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    return (uint32)(int)mm_round_ss(vector_1, vector_1, 4).m128_f32[0];
}

// Converts a double to long long in the current mode.
int64 llrint(vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    return (uint32)(int)mm_round_sd(vector_1, vector_1, 4).m128d_f64[0];
}

// Float form of llrint.
int64 llrintf(vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    return (uint32)(int)mm_round_ss(vector_1, vector_1, 4).m128_f32[0];
}

// Returns the sign bit of a double.
int64 _dsign(vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    return (mm_movemask_pd(vector_1) & 1u) << 15;
}

// Returns the sign bit of a float.
int64 _fdsign(vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    vector_1.m128d_f64[0] = *(float *)vector_1.m128d_f64;
    return (mm_movemask_pd(vector_1) & 1u) << 15;
}

// Returns less, equal or greater flags for doubles.
int64 _dpcomp(vec_f4 vector_1_in, vec_f4 vector_2_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2 = {.f4 = vector_2_in};
    return (vector_2.m128d_f64[0] > vector_1.m128d_f64[0]) + 2 * (*(uint128 *)&PUT_DOWN(mm_cmpeq_sd(vector_1, vector_2)) & 1) +
           4 * (uint32)(vector_1.m128d_f64[0] > vector_2.m128d_f64[0]);
}

// Returns comparison flags for floats.
int64 _fdpcomp(vec_f4 vector_1_in, vec_f4 vector_2_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2 = {.f4 = vector_2_in};
    return (vector_2.m128_f32[0] > vector_1.m128_f32[0]) + 2 * (mm_cvtsi128_si32((Vec128)mm_cmpeq_ss(vector_1, vector_2)) & 1) +
           4 * (uint32)(vector_1.m128_f32[0] > vector_2.m128_f32[0]);
}

// Tests that a double is not infinite.
int64 _finite(double amount_1) {
    return AS_DOUBLE(*(uint64 *)&amount_1 & block_16b0e0) != *(double *)&long_16d0d0;
}

// Tests that a float is not infinite.
int64 _finitef(float amount_1) {
    return AS_FLOAT(LOW32(amount_1) & block_16bde0) != *(float *)&int_16c7dc;
}

// Probably: double test that always returns zero.
int64 return_false_for_double_test(double amount_1) {
    return 0;
}

// Probably: second double test that returns zero.
int64 return_false_for_second_test(double amount_1) {
    return 0;
}

// Passes to the classification routine.
int64 _fpclass(double amount_1) {
    return classify_floating_point_value(amount_1);
}

// Returns the _fpclass bits of a double.
int64 classify_floating_point_value(double amount_1) {
    bool value_1;
    uint32 value_2;
    int64 result;

    if (AS_DOUBLE(block_16b0e0 & *(uint64 *)&amount_1) < *(double *)&long_16d0d0) {
        if (amount_1 == 0.0)
            return 32 * (uint32)(amount_1 >= 0.0) + 32;
        value_1 = amount_1 < 0.0;
        if (AS_DOUBLE(block_16b0e0 & *(uint64 *)&amount_1) >= *(double *)&math_long_16d0e8) {
            value_2 = 256;
            result = 8;
        } else {
            value_2 = 128;
            result = 16;
        }
    } else {
        value_1 = amount_1 < 0.0;
        value_2 = 512;
        result = 4;
    }
    if (!value_1)
        return value_2;
    return result;
}

// Absolute value of an int.
int64 abs(uint32 arg_1) {
    int64 result;

    result = -arg_1;
    if ((int)arg_1 > 0)
        return arg_1;
    return result;
}

// Absolute value of a 64-bit integer.
int64 llabs(int64 arg_1) {
    int64 result;

    result = -arg_1;
    if (arg_1 > 0)
        return arg_1;
    return result;
}

// Reverses the bytes of a 32-bit value.
int64 crt_byteswap_ulong(uint32 arg_1) {
    return swap_bytes32(arg_1);
}

// Reverses the bytes of a 64-bit value.
uint64 crt_byteswap_uint64(uint64 arg_1) {
    return swap_bytes64(arg_1);
}

// Rotates 32 bits left.
int64 crt_rotl(int arg_1, char arg_2) {
    return (uint32)__ROL4__(arg_1, arg_2);
}

// Rotates 64 bits left.
int64 crt_rotl64(int64 arg_1, char arg_2) {
    return __ROL8__(arg_1, arg_2);
}

// Rotates 32 bits right.
int64 crt_rotr(int arg_1, char arg_2) {
    return (uint32)__ROL4__(arg_1, -arg_2);
}

// Rotates 64 bits right.
int64 crt_rotr64(int64 arg_1, char arg_2) {
    return __ROL8__(arg_1, -arg_2);
}

// Changes the floating point control bits through MXCSR.
int64 _control87(int arg_1, int arg_2) {
    uint32 value_1, value_4;
    int value_2, value_5, value_6, value_7;
    int64 value_3, result, i, savedregs;

    value_1 = arg_2 & 0xFFF7FFFF;
    savedregs = (int64)&savedregs;
    value_2 = 0;
    value_3 = 4;
    value_4 = mm_getcsr();
    do {
        if (_bittest((const int *)&value_4, (uint8)(math_data_1bbaa0[value_3] + 7)))
            value_2 |= *(uint32 *)&math_data_1bbaa0[value_3 - 4];
        value_3 += 8;
    } while (value_3 != 52);
    value_5 = 0x2000000;
    if ((value_4 & 0x40) == 0)
        value_5 = (int16)value_4 & 0x3000000;
    value_6 = 0x1000000;
    if ((~(uint16)value_4 & 0x8040) != 0)
        value_6 = value_5;
    result = (value_2 | value_6 | (value_4 >> 5) & 0x300) & ~value_1 | value_1 & arg_1 & 0x308031F;
    if (value_1) {
        value_7 = 0;
        for (i = 4; i != 52; i += 8) {
            if (((uint32)result & *(uint32 *)&math_data_1bbaa0[i - 4]) != 0)
                value_7 |= 1 << (math_data_1bbaa0[i] + 7);
        }
        mm_setcsr(value_7 | value_4 & 0x3F | (32 * (uint16)result) & 0x6000 |
                  (((result & 0x3000000) == 0x1000000 || (result & 0x3000000) == 50331648) << 15) |
                  (((result & 0x3000000) == 0x1000000 || (result & 0x3000000) == 0x2000000) << 6));
    }
    return result;
}

// Changes the control word with argument checks.
int64 _controlfp_s(uint32 *pointer_1, uint32 arg_1, int arg_2) {
    int value_1;

    if ((arg_2 & arg_1 & 0xFCF0FCE0) != 0) {
        if (pointer_1)
            *pointer_1 = ((int64 (*)(uint64, uint64))math_data_b585a)(0, 0);
        return set_errno_value(22);
    } else {
        value_1 = ((int64 (*)(uint64, uint64))math_data_b585a)(arg_1, arg_2 & 0xFFF7FFFF);
        if (pointer_1)
            *pointer_1 = value_1;
        return 0;
    }
}

extern _UNKNOWN inside_b585a;

// Changes the control word. Careful: it goes on inside of another function, and this C does not show what it
// hands over; the ELF uses the exact code.
void _controlfp(int64 arg_1, int64 arg_2) {
    continue_at(inside_b585a);
}

// Returns and clears the floating point status flags.
int64 _clearfp(void) {
    int64 result, value_1;
    int value_2;

    result = 0;
    value_1 = 4;
    value_2 = mm_getcsr();
    do {
        if (_bittest(&value_2, *(uint32 *)((char *)&math_data_1bbaa0 + value_1)))
            result = *(uint32 *)((char *)&math_data_1bbaa0 + value_1 - 4) | (uint32)result;
        value_1 += 8;
    } while (value_1 != 52);
    mm_setcsr(mm_getcsr() & 0xFFFFFFC0);
    return result;
}

// Returns the floating point status flags.
int64 _statusfp(void) {
    int64 result, value_1;
    int value_2;

    result = 0;
    value_1 = 4;
    value_2 = mm_getcsr();
    do {
        if (_bittest(&value_2, *(uint32 *)((char *)&math_data_1bbaa0 + value_1)))
            result = *(uint32 *)((char *)&math_data_1bbaa0 + value_1 - 4) | (uint32)result;
        value_1 += 8;
    } while (value_1 != 52);
    return result;
}

// Resets the floating point unit.
void _fpreset(void) {
    mm_setcsr(0x1F80u);
}

// Returns the rounding mode.
int64 fegetround(void) {
    return ((int64 (*)(uint64, uint64))math_data_b585a)(0, 0) & 0x300;
}

// Checks a rounding mode value.
int64 fesetround(int arg_1) {
    int64 result;

    result = 1;
    if ((arg_1 & 0xFFFFFCFF) == 0)
        return apply_rounding_mode(*(int64 *)&arg_1);
    return result;
}

// Sets the rounding mode bits.
int64 apply_rounding_mode(int64 arg_1) {
    ((void (*)(int64, int64))math_data_b585a)(arg_1, 768);
    return 0;
}

// Clears chosen exception flags.
int64 feclearexcept(char arg_1) {
    int value_1, value_2, value_3;
    int64 i;

    value_1 = mm_getcsr();
    value_2 = arg_1 & 0x1F;
    value_3 = 0;
    for (i = 4; i != 52; i += 8) {
        if ((value_2 & *(uint32 *)&math_data_1bbaa0[i - 4]) != 0)
            value_3 |= 1 << math_data_1bbaa0[i];
    }
    mm_setcsr(~value_3 & value_1);
    return 0;
}

// Returns which chosen exception flags are set.
int64 fetestexcept(uint8 arg_1) {
    int value_1, value_3;
    int64 value_2;

    value_1 = 0;
    value_2 = 4;
    value_3 = mm_getcsr();
    do {
        if (_bittest(&value_3, *(uint32 *)((char *)&math_data_1bbaa0 + value_2)))
            value_1 |= *(uint32 *)((char *)&math_data_1bbaa0 + value_2 - 4);
        value_2 += 8;
    } while (value_2 != 52);
    return (uint8)value_1 & arg_1 & 0x1F;
}

// Saves control word and status flags.
int64 fegetenv(uint32 *pointer_1) {
    int value_1, value_2, value_4;
    int64 value_3;

    value_1 = 0;
    value_2 = ((int64 (*)(uint64, uint64))math_data_b585a)(0, 0);
    value_3 = 4;
    value_4 = mm_getcsr();
    do {
        if (_bittest(&value_4, *(uint32 *)&math_data_1bbaa0[value_3]))
            value_1 |= *(uint32 *)&math_data_1bbaa0[value_3 - 4];
        value_3 += 8;
    } while (value_3 != 52);
    *pointer_1 = value_2;
    pointer_1[1] = value_1;
    return 0;
}

// Restores control word and status flags.
int64 fesetenv(uint32 *pointer_1) {
    int64 value_1, value_4;
    int value_2, value_5;
    uint32 value_3;

    value_1 = 524319;
    value_2 = 0;
    value_3 = 0;
    if ((uint64)pointer_1 >= 2) {
        value_1 = *pointer_1;
        value_3 = pointer_1[1];
    }
    ((void (*)(int64, int64))math_data_b585a)(value_1, 0xFFFFFFFFLL);
    value_4 = 4;
    value_5 = mm_getcsr();
    do {
        if ((value_3 & *(uint32 *)&math_data_1bbaa0[value_4 - 4]) != 0)
            value_2 |= 1 << math_data_1bbaa0[value_4];
        value_4 += 8;
    } while (value_4 != 52);
    mm_setcsr(value_5 & 0xFFFFFFC0 | value_2);
    return 0;
}

// Probably: applies the default control word.
int64 reset_float_environment(int64 arg_1) {
    fegetenv((uint32 *)arg_1);
    feclearexcept(31);
    ((void (*)(int64, int64))math_data_b585a)(524319, 524319);
    return 0;
}

// Restores an environment while keeping raised exceptions.
int64 feupdateenv(int64 arg_1) {
    int value_1, value_3, value_4, value_5, value_7;
    int64 value_2, value_6;

    value_1 = 0;
    value_2 = 4;
    value_3 = mm_getcsr();
    do {
        if (_bittest(&value_3, *(uint32 *)&math_data_1bbaa0[value_2]))
            value_1 |= *(uint32 *)&math_data_1bbaa0[value_2 - 4];
        value_2 += 8;
    } while (value_2 != 52);
    value_4 = value_1 & 0x1F;
    fesetenv((uint32 *)arg_1);
    value_5 = 0;
    value_6 = 4;
    value_7 = mm_getcsr();
    do {
        if ((value_4 & *(uint32 *)&math_data_1bbaa0[value_6 - 4]) != 0)
            value_5 |= 1 << math_data_1bbaa0[value_6];
        value_6 += 8;
    } while (value_6 != 52);
    mm_setcsr(value_7 | value_5);
    return 0;
}

// Stores chosen exception flags.
int64 fegetexceptflag(int *pointer_1, uint8 arg_1) {
    int value_1, value_3;
    int64 value_2;

    value_1 = 0;
    value_2 = 4;
    value_3 = mm_getcsr();
    do {
        if (_bittest(&value_3, *(uint32 *)((char *)&math_data_1bbaa0 + value_2)))
            value_1 |= *(uint32 *)((char *)&math_data_1bbaa0 + value_2 - 4);
        value_2 += 8;
    } while (value_2 != 52);
    *pointer_1 = (uint8)value_1 & arg_1 & 0x1F;
    return 0;
}

// Restores saved exception flags.
int64 fesetexceptflag(uint32 *pointer_1, uint32 arg_1) {
    int value_1, value_2;
    int64 i;

    feclearexcept(arg_1);
    value_1 = mm_getcsr();
    value_2 = 0;
    for (i = 4; i != 52; i += 8) {
        if ((*pointer_1 & arg_1 & 0x1F & *(uint32 *)&math_data_1bbaa0[i - 4]) != 0)
            value_2 |= 1 << math_data_1bbaa0[i];
    }
    mm_setcsr(value_1 | value_2);
    return 0;
}

// Raises chosen exception flags.
int64 feraiseexcept(char arg_1) {
    int value_1, value_2, value_3;
    int64 i;

    value_1 = mm_getcsr();
    value_2 = arg_1 & 0x1F;
    value_3 = 0;
    for (i = 4; i != 52; i += 8) {
        if ((value_2 & *(uint32 *)&math_data_1bbaa0[i - 4]) != 0)
            value_3 |= 1 << math_data_1bbaa0[i];
    }
    mm_setcsr(value_1 | value_3);
    return 0;
}

// Returns the rounding behavior value.
int64 __fpe_flt_rounds(void) {
    return *(uint32 *)((char *)&math_data_1bbad0 + (((uint32)((int64 (*)(uint64, uint64))math_data_b585a)(0, 0) >> 6) & 0xC));
}

// Returns zero.
int64 _matherr(void) {
    return 0;
}

// Stores the SSE2 switch and returns the old value.
int64 _set_SSE2_enable(int arg_1) {
    int64 result;

    result = (uint32)math_int_1f1400;
    math_int_1f1400 = arg_1 != 0;
    return result;
}

// Returns the SSE2 switch.
int64 get_sse2_enable_flag(void) {
    return (uint32)math_int_1f1400;
}

// Second float form of logb.
float _logbf(float amount_1) {
    double value_1;

    value_1 = amount_1;
    compute_binary_exponent(value_1);
    return value_1;
}

extern _UNKNOWN inside_b5e08;

// Returns the class of a float, handling the easy cases first. Careful: it goes on inside of another function,
// and this C does not show what it hands over; the ELF uses the exact code.
int64 _fpclassf(vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    int value_1;

    value_1 = mm_cvtsi128_si32(vector_1);
    if ((value_1 & 0x7FFFFFFF) != 2139095040 && (value_1 & 0x7FFFFFFF) != 0 && (value_1 & 0x7FFFFFFFu) - 0x800000 >= 0x7F000000)
        continue_at(inside_b5e08);
    return classify_float_value(*(float *)vector_1.m128i_i32);
}

// Returns the _fpclass bits for zero, denormal and other special floats. Careful: this C does not know where the
// original gets eax from; the ELF uses the exact code.
int64 classify_float_value(float amount_1) {
    int value_1;
    bool value_2;
    uint32 value_3;
    int64 result;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    if (AS_FLOAT(block_16bde0 & LOW32(amount_1)) < *(float *)&int_16c7dc) {
        if (amount_1 == 0.0)
            return (((uint32)~value_1 >> 26) & 0xFFFFFFE0) + 32;
        value_2 = value_1 < 0;
        if (AS_FLOAT(block_16bde0 & LOW32(amount_1)) >= *(double *)&math_long_16d0e8) {
            value_3 = 256;
            result = 8;
        } else {
            value_3 = 128;
            result = 16;
        }
    } else {
        value_2 = value_1 < 0;
        value_3 = 512;
        result = 4;
    }
    if (!value_2)
        return value_3;
    return result;
}

// Returns a table of names used by the function lookup.
char ***get_math_export_table(void) {
    return &math_pointer_1f1408;
}

// Computes the signed distance of a point to a polygon.
vec_f4 measure_distance_to_outline(float *pointer_1, vec_f4 vector_1_in, vec_f4 vector_2_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2 = {.f4 = vector_2_in};
    int64 value_1, value_2, value_3, value_4, value_6, value_8, value_9;
    float amount_1, fminf_2, fmaxf_2, fminf_3, fmaxf_3, fmaxf_4, amount_2;
    Vec128 vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_12, vector_13, vector_14,
        vector_15, vector_16;
    Vec128 vector_17, vector_18, vector_19, vector_20;
    int value_5, value_7, value_11, value_12;
    bool value_10;
    float *pointer_2;

    value_1 = *((uint32 *)pointer_1 + 2);
    if ((int)value_1 > 0) {
        amount_1 = pointer_1[6];
        value_2 = *(uint64 *)pointer_1;
        value_3 = *(uint64 *)pointer_1 + 12LL;
        vector_3 = (Vec128)(uint32)math_int_16c99c;
        value_4 = 0;
        vector_4.m128_i32[0] = 0;
        vector_5 = (Vec128)block_16c1e0;
        fminf_2 = *(float *)&math_int_16c99c;
        amount_2 = amount_1;
        while (1) {
            if (!value_4 && amount_1 > 0.0) {
                vector_6 = vector_1;
                vector_6.m128_f32[0] =
                    (float)((float)(vector_1.m128_f32[0] - **(float **)value_2) * (float)(vector_1.m128_f32[0] - **(float **)value_2)) +
                    (float)((float)(vector_2.m128_f32[0] - *(float *)(*(uint64 *)value_2 + 4LL)) *
                            (float)(vector_2.m128_f32[0] - *(float *)(*(uint64 *)value_2 + 4LL)));
                vector_7 = AS(Vec128, 0);
                if (vector_6.m128_f32[0] > 0.0) {
                    fmaxf_2 = AS(float, fmaxf(AS(vec_f4, vector_6.m128_f32[0]), AS(vec_f4, *(float *)&int_16c594)));
                    value_5 = 16;
                    do {
                        vector_7 = vector_6;
                        vector_7.m128_f32[0] = (float)((float)(vector_6.m128_f32[0] / fmaxf_2) + fmaxf_2) * *(float *)&int_16c700;
                        fmaxf_2 = vector_7.m128_f32[0];
                        --value_5;
                    } while (value_5);
                }
                vector_7.m128_f32[0] = vector_7.m128_f32[0] - amount_1;
                vector_8 = mm_xor_ps(vector_7, vector_5);
                vector_8.m128_f32[0] = AS(float, fmaxf(AS(vec_f4, vector_8.m128_f32[0]), AS(vec_f4, vector_7.m128_f32[0])));
                pointer_2 = (float *)value_3;
                goto LABEL_26;
            }
            value_6 = *(uint32 *)(value_2 + 16 * value_4 + 8);
            vector_9 = vector_3;
            if ((int)value_6 <= 0)
                goto LABEL_18;
            value_7 = value_6 - 1;
            value_8 = *(uint64 *)(value_2 + 16 * value_4);
            value_9 = 0;
            vector_10 = vector_3;
            vector_9.m128_i32[0] = vector_3.m128_i32[0];
            value_10 = 0;
            do {
                fminf_3 = vector_9.m128_f32[0];
                vector_11 = (Vec128) * (uint32 *)(value_8 + 8 * value_9);
                vector_12 = (Vec128) * (uint32 *)(value_8 + 8 * value_9 + 4);
                vector_13 = (Vec128) * (uint32 *)(value_8 + 8LL * value_7 + 4);
                vector_9 = mm_sub_ps(mm_insert_ps(vector_1, (Vec128) * (uint32 *)(value_8 + 8LL * value_7), 16), mm_moveldup_ps(vector_11));
                vector_14 = mm_sub_ps(mm_insert_ps(vector_2, vector_13, 16), mm_moveldup_ps(vector_12));
                vector_15 = mm_movehdup_ps(vector_14);
                vector_16 = mm_movehdup_ps(vector_9);
                if ((uint32)value_6 >= 3 &&
                    (mm_cvtsi128_si32((Vec128)mm_xor_ps(mm_cmplt_ps(vector_2, vector_12), mm_cmpnlt_ps(vector_2, vector_13))) & 1) == 0 &&
                    (float)(vector_11.m128_f32[0] + (float)((float)(vector_14.m128_f32[0] * vector_16.m128_f32[0]) /
                                                            vector_15.m128_f32[0])) > vector_1.m128_f32[0]) {
                    value_10 = !value_10;
                }
                vector_17 = mm_add_ps(mm_mul_ps(vector_9, vector_16), mm_mul_ps(vector_15, vector_14));
                vector_18.m128_f32[0] = mm_movehdup_ps(vector_17).m128_f32[0];
                vector_17.m128_f32[0] = vector_17.m128_f32[0] / vector_18.m128_f32[0];
                vector_19 = mm_and_ps(mm_cmplt_ss((Vec128)0LL, vector_18), vector_17);
                vector_20 = (Vec128)(uint32)int_16c594;
                vector_20.m128_f32[0] = AS(float, fminf(AS(vec_f4, *(float *)&int_16c594), AS(vec_f4, vector_19.m128_f32[0])));
                vector_19.m128_f32[0] = mm_andnot_ps(mm_cmplt_ss(vector_19, vector_4), vector_20).m128_f32[0];
                vector_9.m128_f32[0] = AS(
                    float,
                    fminf(AS(vec_f4, (float)((float)(vector_9.m128_f32[0] - (float)(vector_16.m128_f32[0] * vector_19.m128_f32[0])) *
                                             (float)(vector_9.m128_f32[0] - (float)(vector_16.m128_f32[0] * vector_19.m128_f32[0]))) +
                                         (float)((float)(vector_14.m128_f32[0] - (float)(vector_19.m128_f32[0] * vector_15.m128_f32[0])) *
                                                 (float)(vector_14.m128_f32[0] - (float)(vector_19.m128_f32[0] * vector_15.m128_f32[0])))),
                          AS(vec_f4, fminf_3)));
                value_7 = value_9++;
            } while (value_6 != value_9);
            vector_8 = AS(Vec128, 0);
            if (value_10) {
                vector_3 = vector_10;
                vector_5 = (Vec128)block_16c1e0;
                if (vector_9.m128_f32[0] > 0.0) {
                    fmaxf_4 = AS(float, fmaxf(AS(vec_f4, vector_9.m128_f32[0]), AS(vec_f4, *(float *)&int_16c594)));
                    value_12 = 16;
                    do {
                        vector_8 = vector_9;
                        vector_8.m128_f32[0] = (float)((float)(vector_9.m128_f32[0] / fmaxf_4) + fmaxf_4) * *(float *)&int_16c700;
                        fmaxf_4 = vector_8.m128_f32[0];
                        --value_12;
                    } while (value_12);
                }
                vector_8 = mm_xor_ps(vector_8, (Vec128)block_16c1e0);
                amount_1 = amount_2;
                goto LABEL_25;
            }
            vector_3 = vector_10;
            amount_1 = amount_2;
            vector_5 = (Vec128)block_16c1e0;
            if (vector_9.m128_f32[0] > 0.0) {
            LABEL_18:
                fmaxf_3 = AS(float, fmaxf(AS(vec_f4, vector_9.m128_f32[0]), AS(vec_f4, *(float *)&int_16c594)));
                value_11 = 16;
                do {
                    vector_8 = vector_9;
                    vector_8.m128_f32[0] = (float)((float)(vector_9.m128_f32[0] / fmaxf_3) + fmaxf_3) * *(float *)&int_16c700;
                    fmaxf_3 = vector_8.m128_f32[0];
                    --value_11;
                } while (value_11);
            }
        LABEL_25:
            pointer_2 = (float *)(value_2 + 16 * value_4 + 12);
        LABEL_26:
            vector_8.m128_f32[0] = AS(float, fminf(AS(vec_f4, vector_8.m128_f32[0] - *pointer_2), AS(vec_f4, fminf_2)));
            ++value_4;
            fminf_2 = vector_8.m128_f32[0];
            if (value_4 == value_1)
                return AS(vec_f4, vector_8);
        }
    }
    return AS(vec_f4, (Vec128)(uint32)math_int_16c99c);
}

// Copies a point list and applies a 2x3 matrix to each point.
int64 *transform_path_points(int64 *pointer_1, int64 **pointer_2, uint64 *pointer_3) {
    int128 wide_1;
    int64 value_1, operator_new_2, value_2, operator_new_3, value_3, value_4, value_5;
    int64 **pointer_4;
    int64 *pointer_5;
    double *pointer_6;

    pointer_4 = pointer_2;
    wide_1 = 0;
    *(uint128 *)pointer_1 = 0;
    pointer_1[2] = 0;
    pointer_5 = *pointer_2;
    value_1 = (char *)pointer_2[1] - (char *)*pointer_2;
    if (value_1) {
        if (value_1 < 0) {
            throw_vector_length_error_c4e10();
            goto LABEL_11;
        }
        operator_new_2 = operator_new(value_1);
        *pointer_1 = operator_new_2;
        value_4 = operator_new_2 + value_1;
        pointer_1[2] = operator_new_2 + value_1;
        pointer_2 = (int64 **)pointer_5;
        memcpy_import();
        pointer_1[1] = value_4;
        wide_1 = 0;
    }
    AT(uint128, pointer_1, 3) = wide_1;
    pointer_1[5] = 0;
    value_2 = (char *)pointer_4[4] - (char *)pointer_4[3];
    if (value_2) {
        if (value_2 >= 0) {
            operator_new_3 = operator_new(value_2);
            pointer_1[3] = operator_new_3;
            pointer_1[4] = operator_new_3;
            value_5 = operator_new_3 + value_2;
            pointer_1[5] = operator_new_3 + value_2;
            memcpy_import();
            pointer_1[4] = value_5;
            goto LABEL_7;
        }
    LABEL_11:
        throw_vector_length_error_u32();
        return copy_bit_vector((int64)(pointer_1 + 3), pointer_2);
    }
LABEL_7:
    copy_bit_vector((int64)(pointer_1 + 6), (int64)(pointer_4 + 6));
    pointer_6 = (double *)*pointer_1;
    value_3 = pointer_1[1];
    if (*pointer_1 != value_3) {
        do {
            mm_storel_ps(pointer_6,
                         mm_add_ps(mm_add_ps(mm_mul_ps(mm_moveldup_ps((Vec128) * (uint32 *)pointer_6), (Vec128)*pointer_3),
                                             mm_mul_ps((Vec128)pointer_3[1], mm_moveldup_ps((Vec128) * ((uint32 *)pointer_6 + 1)))),
                                   (Vec128)pointer_3[2]));
            ++pointer_6;
        } while (pointer_6 != (double *)value_3);
    }
    return pointer_1;
}

// Multiplies two numbers and divides with rounding, checking overflow.
int64 MulDiv(int arg_1, int arg_2, int arg_3) {
    int64 value_1, value_2, value_3, value_6, result;
    uint64 value_4, value_5;

    if (!arg_3)
        return 0xFFFFFFFFLL;
    value_1 = arg_1 * (int64)arg_2;
    value_2 = arg_3;
    value_3 = -(int64)arg_3;
    if (value_3 < 0)
        value_3 = value_2;
    value_4 = (uint64)value_3 >> 1;
    value_5 = -(int64)value_4;
    if (value_1 >= 0)
        value_5 = value_4;
    value_6 = (int64)(value_1 + value_5) / value_2;
    result = (int)value_6;
    if ((int)value_6 != value_6)
        return 0xFFFFFFFFLL;
    return result;
}

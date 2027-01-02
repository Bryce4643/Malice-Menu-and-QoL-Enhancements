// ============================================================================
//  Online Players
//  The other players online: their pose data, motion, bodies, outfits and
//  tasks.
//
//  In this file:
//    Reading Pose Data                            9
//    Writing Pose Data                            7
//    Motion Samples                               20
//    Outfit Records                               18
//    Outfit Copies                                22
//    Ped Checks                                   12
//    Body Tasks                                   44
//    Player Lookup                                27
// ============================================================================

#include "functions.h"

// ============================================================================
//  Reading Pose Data
// ============================================================================

// Turns four 16-bit numbers back into a rotation.
// clang-format off
int64  decode_packed_quaternion(int64 _RDI)
{
  Vec128 _XMM0;
  __asm
  {
    vpmovsxwd xmm0, qword ptr [rdi]
    vcvtdq2ps xmm0, xmm0
  }
  return AS(int64, normalize_vector4(AS(vec_f4, *(double *)&_XMM0)));
}
// clang-format on

// Turns three 16-bit numbers back into a position.
vec_f4 decode_packed_position(int64 arg_1) {
    Vec128 vector_1, vector_2, vector_3;

    vector_1 = AS(Vec128, 0u);
    vector_1.m128_f32[0] = (float)AT(int16, arg_1, 8);
    vector_2.m128_i32[0] = 956301312;
    vector_2.m128_i32[1] = 956301312;
    vector_2.m128_i32[2] = 956301312;
    vector_2.m128_i32[3] = 956301312;
    vector_3 = v_shufps(vector_1, v_cvtdq2ps((Vec128)v_pmovsxwd((Vec128)AT(uint32, arg_1, 10))), 76);
    return AS(vec_f4, v_mulps(v_shufps(vector_3, vector_3, 120), vector_2));
}

// Copies items and tint entries out of an appearance request.
int64 read_request_items_and_tints(uint32 appearance_request, int64 text, uint32 arg_1, uint32 *pointer_1, uint32 *pointer_2,
                                   int64 text_2) {
    int64 appearance_request_record, appearance_request_record_2, value_1, value_3, i, value_6;
    uint32 value_2, value_4;
    int value_5, j;
    uint32 *pointer_3;
    int *pointer_4;

    game_401050(GAME_B4F8B50);
    appearance_request_record = get_appearance_request_record(appearance_request);
    pointer_3 = pointer_2;
    *pointer_1 = 0;
    *pointer_2 = 0;
    *pointer_4 = 0;
    if (appearance_request_record) {
        appearance_request_record_2 = appearance_request_record;
        value_1 = AT(uint64, appearance_request_record, 80);
        if (value_1) {
            value_2 = AT(uint32, appearance_request_record_2, 76);
            value_3 = 255;
            if (value_2 < 0xFF)
                value_3 = value_2;
            *pointer_1 = value_3;
            if ((uint32)value_3 >= arg_1)
                value_3 = arg_1;
            for (i = 0; value_3 != i; ++i) {
                *(uint32 *)(text + 8 * i) = *(uint32 *)(value_1 + 8 * i);
                *(uint32 *)(text + 8 * i + 4) = *(uint32 *)(value_1 + 8 * i + 4);
            }
        } else {
            LOW32(value_3) = 0;
        }
        value_4 = AT(uint32, appearance_request_record_2, 108);
        value_5 = 6;
        if (value_4 < 6)
            value_5 = AT(uint32, appearance_request_record_2, 108);
        if (value_4) {
            value_6 = AT(uint64, appearance_request_record_2, 112);
            if ((uint32)is_valid_pointer(value_6)) {
                for (j = *pointer_4; j < value_5; *pointer_4 = j) {
                    *(uint32 *)(text_2 + 12LL * j) = *(uint32 *)(value_6 + 12LL * j);
                    *(uint32 *)(text_2 + 12LL * *pointer_4 + 4) = *(uint32 *)(value_6 + 12LL * *pointer_4 + 4);
                    *(uint32 *)(text_2 + 12LL * *pointer_4 + 8) = *(uint32 *)(value_6 + 12LL * *pointer_4 + 8);
                    j = *pointer_4 + 1;
                }
            }
        }
        *pointer_3 = AT(uint32, appearance_request_record_2, 92);
    } else {
        LOW32(value_3) = -1;
    }
    game_401000(GAME_B4F8B50);
    return (uint32)value_3;
}

// Reads a ped's worn items into the shared buffer.
int64 read_ped_items_to_buffer(int64 remote_player_record, uint64 *pointer_1) {
    int64 current_worn_item_buffer;

    current_worn_item_buffer = worn_item_buffer;
    *pointer_1 = worn_item_buffer;
    return read_worn_items(remote_player_record, current_worn_item_buffer);
}

// Reads a smallest-three compressed quaternion from a bit stream.
double read_packed_quaternion(int64 arg_1, uint32 arg_2) {
    Vec128 vector_1, vector_2, vector_4, vector_5, vector_6, vector_7;
    int32 stream_bits, value_1;
    Vec128 vector_3;
    float amount_1;

    vector_1 = (Vec128)0x3F800000u;
    stream_bits = read_stream_bits(arg_1, 2);
    value_1 = 0;
    vector_2 = AS(Vec128, 0u);
    while (value_1 != 4) {
        if (stream_bits != value_1) {
            amount_1 = vector_1.m128_f32[0];
            vector_3.m128i_i32[0] = value_1;
            vector_3.m128i_i32[1] = value_1;
            vector_3.m128i_i32[2] = value_1;
            vector_3.m128i_i32[3] = value_1;
            vector_4.m128_f32[0] = AS(Vec128, read_signed_unit_float(arg_1, arg_2)).m128_f32[0] * 0.70710677;
            vector_4.m128_f32[1] = vector_4.m128_f32[0];
            vector_4.m128_f32[2] = vector_4.m128_f32[0];
            vector_4.m128_f32[3] = vector_4.m128_f32[0];
            vector_2 = v_blendvps(vector_2, vector_4, (Vec128)v_pcmpeqd(vector_3, (Vec128)block_2412c0));
            vector_1 = (Vec128)LOW32(amount_1);
            vector_1.m128_f32[0] = amount_1 - (float)(vector_4.m128_f32[0] * vector_4.m128_f32[0]);
        }
        ++value_1;
    }
    vector_5 = vector_1;
    vector_5.m128_i32[0] = sqrtf(vector_1.m128_f32[0]);
    vector_6.m128_i32[0] = v_blendvps((Vec128)0x3DCCCCCDu, vector_5, v_cmpltss((Vec128)0x3C23D70Au, vector_1)).m128_u32[0];
    vector_6.m128_i32[1] = vector_6.m128_i32[0];
    vector_6.m128_i32[2] = vector_6.m128_i32[0];
    vector_6.m128_i32[3] = vector_6.m128_i32[0];
    vector_5.m128_i32[0] = stream_bits;
    vector_5.m128_i32[1] = stream_bits;
    vector_5.m128_i32[2] = stream_bits;
    vector_5.m128_i32[3] = stream_bits;
    vector_7 = v_blendvps(vector_2, vector_6, (Vec128)v_pcmpeqd((Vec128)vector_5, (Vec128)block_2412c0));
    if (vector_1.m128_f32[0] <= 0.0099999998)
        vector_7.m128_u64[0] = AS(Vec128, normalize_vector4(AS(vec_f4, vector_7))).m128_u64[0];
    return *(double *)vector_7.m128_u64;
}

// Reads a given number of bits and maps them to a float from -1 to 1.
vec_f4 read_signed_unit_float(int64 arg_1, int arg_2) {
    Vec128 vector_1, vector_2, vector_3;

    vector_2.m128_i32[0] = -1082130432;
    vector_2.m128_i32[1] = -1082130432;
    vector_2.m128_i32[2] = -1082130432;
    vector_2.m128_i32[3] = -1082130432;
    vector_1.m128_f32[0] = (float)((float)(int)read_stream_bits(arg_1, arg_2) - (float)~(-1 << (arg_2 - 1))) / (float)~(-1 << (arg_2 - 1));
    vector_3 = (Vec128)0x3F800000u;
    vector_3.m128_i32[0] = minf(1.0, vector_1.m128_f32[0]);
    return AS(vec_f4, v_blendvps(vector_3, vector_2, v_cmpltss(vector_1, (Vec128)0xBF800000)));
}

// Reads three packed floats from a bit stream, scaled by the bit width.
vec_f4 read_packed_vector3(int64 arg_1, uint32 arg_2) {
    int32 value_1;
    Vec128 result, vector_2, vector_3;
    Vec128 vector_1;
    float amount_1;

    value_1 = 0;
    amount_1 = (float)~(-1 << (arg_2 - 1)) * online_players_data_243dd0[arg_2 >= 0xE];
    result = AS(Vec128, 0u);
    while (value_1 != 3) {
        vector_3 = result;
        vector_1.m128i_i32[0] = value_1++;
        vector_1.m128i_i32[1] = vector_1.m128i_i32[0];
        vector_1.m128i_i32[2] = vector_1.m128i_i32[0];
        vector_1.m128i_i32[3] = vector_1.m128i_i32[0];
        vector_2.m128_f32[0] = AS(float, read_signed_unit_float(arg_1, arg_2) * amount_1);
        vector_2.m128_i32[1] = vector_2.m128_i32[0];
        vector_2.m128_i32[2] = vector_2.m128_i32[0];
        vector_2.m128_i32[3] = vector_2.m128_i32[0];
        result = v_blendvps(vector_3, vector_2, (Vec128)v_pcmpeqd(vector_1, (Vec128)block_2412c0));
    }
    return AS(vec_f4, result);
}

// Reads the next N bits from a bit stream and advances it.
int64 read_stream_bits(int64 arg_1, int arg_2) {
    uint32 value_1, value_4;
    uint64 value_2, value_3;
    int value_5, value_6, value_7;

    value_1 = AT(uint32, arg_1, 8);
    value_2 = AT(uint32, arg_1, 12) >> 3;
    value_3 = value_1 >> 3;
    if ((value_1 >> 3) + 4 <= (uint32)value_2) {
        value_4 = *(uint32 *)(*(uint64 *)arg_1 + value_3);
    } else {
        value_4 = 0;
        value_5 = 0;
        while (value_3 < value_2) {
            value_6 = *(uint8 *)(*(uint64 *)arg_1 + value_3++);
            value_7 = value_6 << value_5;
            value_5 += 8;
            value_4 |= value_7;
        }
    }
    AT(uint32, arg_1, 8) = value_1 + arg_2;
    return (uint32)_bzhi_u32(value_4 >> (value_1 & 7), arg_2);
}

// Copies an entity's bounds and checks the height is plausible.
int64 read_bounds_with_height_check(int64 arg_1, int64 text, int64 text_2) {
    int64 value_1;
    Vec128 vector_1;

    value_1 = AT(uint64, arg_1, 32);
    if (!(uint32)is_valid_pointer(value_1))
        return 0;
    AT(uint32, text, 8) = AT(uint32, value_1, 56);
    *(uint64 *)text = AT(uint64, value_1, 48);
    *(uint64 *)text_2 = AT(uint64, value_1, 64);
    AT(uint32, text_2, 8) = AT(uint32, value_1, 72);
    vector_1 = (Vec128)AT(uint32, text_2, 4);
    vector_1.m128_f32[0] = vector_1.m128_f32[0] - AT(float, text, 4);
    return v_cmpltss((Vec128)0x3E99999Au, vector_1).m128_u8[0] & v_cmpltss(vector_1, (Vec128)0x42C80000u).m128_u8[0] & 1;
}

// ============================================================================
//  Writing Pose Data
// ============================================================================

// Packs a ped's pose into a compact bit stream for other players.
int64 pack_ped_pose_message(int64 arg_1, uint8 *pointer_1, int64 arg_2) {
    int value_1, value_2, bone_bit_offset, value_4, value_6, value_8, value_10, value_11, value_12, value_15, value_21, value_22, value_23,
        value_24;
    uint32 value_3, value_5, value_7, value_13;
    int64 i, j, result, value_17, k, m, ii, value_19, jj, value_20;
    int64 value_9, value_14;
    char value_16;
    uint8 value_18;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_12,
        vector_13, vector_14;
    Vec256 *pointer_2;
    Vec256 *n;
    Vec256 *pointer_3;
    Vec256 *pointer_4;

    value_1 = AT(uint32, arg_1, 2736);
    value_2 = AT(uint32, arg_1, 8);
    bone_bit_offset = 0;
    value_3 = arg_2;
    value_4 = 0;
    pointer_4 = (Vec256 *)pointer_1;
    if ((uint16)value_1 >= 0x81u)
        LOW16(value_1) = 0;
    value_5 = (uint16)value_1;
    value_6 = 190;
    if ((value_2 & 0x21) != 0) {
        if ((value_2 & 0x10) != 0) {
            value_7 = AT(uint8, arg_1, 96);
            value_4 = 0;
            bone_bit_offset = 0;
            if (value_7 <= 0xA) {
                bone_bit_offset = get_bone_bit_offset(value_7, AT(uint8, arg_1, 97));
                LOW8(value_4) = 1;
            }
        }
    } else {
        value_6 = 83;
    }
    value_8 = value_6 + bone_bit_offset;
    for (i = 0; value_5 != i; ++i) {
        value_9 = *(uint8 *)(arg_1 + i + 2740) != 0;
        value_8 += 8 * value_9 + 1;
    }
    value_10 = 24;
    if (!value_5)
        value_10 = 0;
    value_11 = value_10 + value_8;
    for (j = 0; j != 75; ++j) {
        if (*(uint8 *)(arg_1 + j + 256))
            value_12 = 3 * ((uint8)data_265c90[8 * j + 4] + (uint8)data_265c90[8 * j + 5]) + 2;
        else
            value_12 = 0;
        value_11 += value_12;
    }
    result = 0;
    if (AT(uint32, arg_1, 12)) {
        value_13 = ((uint32)(value_11 + 7) >> 3) + 24;
        if (value_13 <= value_3) {
            pointer_2 = pointer_4;
            value_20 = value_5;
            value_21 = value_5;
            value_24 = value_4;
            value_14 = value_5 != 0;
            value_15 = 0;
            memset(pointer_4, 0, value_13);
            value_16 = value_24;
            pointer_4->m256i_i8[0] = 6;
            pointer_2->m256i_i8[1] = AT(uint8, arg_1, 8) & 0x27 | (8 * value_14) | (16 * value_16);
            pointer_2->m256i_i32[5] = AT(uint32, arg_1, 24);
            *(int64 *)((char *)&pointer_2->m256i_i64[1] + 4) = AT(uint64, arg_1, 16);
            pointer_3 = pointer_2;
            value_22 = 192;
            value_23 = 8 * value_13;
            write_compressed_quaternion(&pointer_3, 15, AS(vec_f4, AT(double, arg_1, 32)));
            while (value_15 != 3)
                write_quantized_float_bits(&pointer_3, 12, AS(vec_f4, 0.015625 * *(float *)(arg_1 + 4LL * (value_15++ & 3) + 48)));
            if ((AT(uint8, arg_1, 8) & 0x21) != 0) {
                write_compressed_quaternion(&pointer_3, 15, AS(vec_f4, AT(double, arg_1, 80)));
                write_quantized_vector_bits(&pointer_3, 20, AS(vec_f4, AT(double, arg_1, 64)));
            }
            value_17 = 42;
            for (k = 0; k != 75; ++k) {
                if (*(uint8 *)(arg_1 + k + 256)) {
                    pointer_4->m256i_i8[((uint32)k >> 3) + 2] |= 1 << (k & 7);
                    write_compressed_quaternion(&pointer_3, (uint8)data_265c90[8 * k + 4], AS(vec_f4, *(double *)(arg_1 + 8 * value_17)));
                    if (data_265c90[8 * k + 5])
                        write_quantized_vector_bits(&pointer_3, (uint8)data_265c90[8 * k + 5],
                                                    AS(vec_f4, *(double *)(arg_1 + 8 * value_17 + 1200)));
                }
                value_17 += 2;
            }
            if ((uint8)value_24) {
                value_18 = 0;
                if ((uint8)AT(uint32, arg_1, 96) < 0xBu)
                    value_18 = AT(uint32, arg_1, 96);
                pointer_4 = (Vec256 *)value_18;
                write_bits((int64 *)&pointer_3, value_18, 4);
                write_bits((int64 *)&pointer_3, AT(uint8, arg_1, 97) & 0xF, 4);
                write_quantized_float_bits(&pointer_3, 10, AS(vec_f4, AT(float, arg_1, 100)));
                write_quantized_float_bits(&pointer_3, 8, AS(vec_f4, AT(float, arg_1, 104)));
                write_quantized_float_bits(&pointer_3, 8, AS(vec_f4, AT(float, arg_1, 108)));
                vector_1 = (Vec128)AT(uint32, arg_1, 112);
                vector_2 = (Vec128)0x434C0000u;
                vector_2.m128_f32[0] = (float)(minf(1.25, vector_1.m128_f32[0]) * 204.0) + 0.5;
                vector_3.m128_i32[0] = 1056964608;
                vector_3.m128_i32[1] = 1056964608;
                vector_3.m128_i32[2] = 1056964608;
                vector_3.m128_i32[3] = 1056964608;
                write_bits((int64 *)&pointer_3, (int64)v_blendvps(vector_2, vector_3, v_cmpltss(vector_1, (Vec128)0)).m128_f32[0], 8);
                for (m = 29; (AT(uint8, arg_1, 97) & 4) != 0 && (uint64)(m - 25) < 7; ++m)
                    write_quantized_float_bits(&pointer_3, 8, AS(vec_f4, *(float *)(arg_1 + 4 * m)));
                for (n = 0; pointer_4 != n; n = (Vec256 *)((char *)n + 1)) {
                    vector_4 = (Vec128) * (uint32 *)(arg_1 + 4LL * (uint64)n + 128);
                    vector_5 = (Vec128)0x447A0000u;
                    vector_6.m128_i32[0] = -956694528;
                    vector_6.m128_i32[1] = -956694528;
                    vector_6.m128_i32[2] = -956694528;
                    vector_6.m128_i32[3] = -956694528;
                    vector_7.m128_i32[0] = 1056964608;
                    vector_7.m128_i32[1] = 1056964608;
                    vector_7.m128_i32[2] = 1056964608;
                    vector_7.m128_i32[3] = 1056964608;
                    vector_8.m128_i32[0] = -1090519040;
                    vector_8.m128_i32[1] = -1090519040;
                    vector_8.m128_i32[2] = -1090519040;
                    vector_8.m128_i32[3] = -1090519040;
                    vector_5.m128_f32[0] = minf(1000.0, vector_4.m128_f32[0]) * 32.0;
                    vector_9 = v_blendvps(vector_5, vector_6, v_cmpltss(vector_4, (Vec128)0xC47A0000));
                    write_bits(
                        (int64 *)&pointer_3,
                        (int)(float)(vector_9.m128_f32[0] + v_blendvps(vector_7, vector_8, v_cmpltss(vector_9, (Vec128)0)).m128_f32[0]),
                        16);
                    vector_10 = (Vec128) * (uint32 *)(arg_1 + 4LL * (uint64)n + 168);
                    vector_11 = (Vec128)0x40800000u;
                    vector_11.m128_f32[0] = (float)(minf(4.0, vector_10.m128_f32[0]) * 40.743664) + 256.5;
                    vector_6.m128_i32[0] = 1119554810;
                    vector_6.m128_i32[1] = 1119554810;
                    vector_6.m128_i32[2] = 1119554810;
                    vector_6.m128_i32[3] = 1119554810;
                    write_bits((int64 *)&pointer_3,
                               (int)v_blendvps(vector_11, vector_6, v_cmpltss(vector_10, (Vec128)0xC0800000)).m128_f32[0], 8);
                }
                if ((AT(uint8, arg_1, 97) & 8) != 0) {
                    write_bits((int64 *)&pointer_3, AT(uint16, arg_1, 208), 16);
                    write_compressed_quaternion(&pointer_3, 15, AS(vec_f4, AT(double, arg_1, 240)));
                    write_quantized_vector_bits(&pointer_3, 20, AS(vec_f4, AT(double, arg_1, 224)));
                }
            }
            if (value_21) {
                write_bits((int64 *)&pointer_3, value_21, 8);
                write_bits((int64 *)&pointer_3, AT(uint16, arg_1, 2738), 16);
            }
            for (ii = 0;; ++ii) {
                value_19 = value_20;
                if (value_20 == ii)
                    break;
                write_bits((int64 *)&pointer_3, *(uint8 *)(arg_1 + ii + 2740) != 0, 1);
            }
            for (jj = 0; value_19 != jj; ++jj) {
                if (*(uint8 *)(arg_1 + jj + 2740)) {
                    vector_12 = (Vec128) * (uint32 *)(arg_1 + 4 * jj + 2868);
                    vector_13 = (Vec128)0x3FA28F5Cu;
                    vector_13.m128_f32[0] = (float)(minf(1.27, vector_12.m128_f32[0]) * 100.0) + 127.5;
                    vector_14.m128_i32[0] = 1056964640;
                    vector_14.m128_i32[1] = 1056964640;
                    vector_14.m128_i32[2] = 1056964640;
                    vector_14.m128_i32[3] = 1056964640;
                    write_bits((int64 *)&pointer_3,
                               (int64)v_blendvps(vector_13, vector_14, v_cmpltss(vector_12, (Vec128)0xBFA28F5C)).m128_f32[0], 8);
                    value_19 = value_20;
                }
            }
            return value_13;
        }
    }
    return result;
}

// Writes a rotation as its three smallest parts into the bit stream. Careful: this C does not know where the
// original gets r8, r9, rcx, rdx from; the ELF uses the exact code.
int64 write_compressed_quaternion(int64 *pointer_1, uint32 arg_1, vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    int value_1, value_2, value_3, value_8;
    int64 value_4, value_5, value_6, value_7, result;
    Vec128 vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9;
    int128 wide_1, wide_2;

    // Never set in the original either: leftovers of the registers.
    value_4 = 0;
    value_5 = 0;
    value_6 = 0;
    value_7 = 0;
    value_1 = 1;
    value_2 = 0;
    while (value_1 != 4) {
        vector_8 = vector_1;
        value_3 = value_1;
        if (AS_FLOAT(vector_8.m128_i32[value_1 & 3] & 0x7FFFFFFF) <= AS_FLOAT(vector_8.m128_i32[value_2 & 3] & 0x7FFFFFFF))
            value_3 = value_2;
        ++value_1;
        value_2 = value_3;
    }
    vector_9 = vector_1;
    write_bits(pointer_1, value_2, 2);
    vector_2 = vector_9;
    LOW32(wide_1) = 0x80000000;
    DWORD1(wide_1) = 0x80000000;
    DWORD2(wide_1) = 0x80000000;
    HIGH32(wide_1) = 0x80000000;
    value_8 = 0;
    result = value_2 & 3;
    vector_5 = vector_9;
    vector_3 = (Vec128)vector_5.m128_u32[result];
    wide_2 = wide_1;
    vector_7 = v_cmpltss(vector_3, (Vec128)0);
    while (value_8 != 4) {
        if (value_2 != value_8) {
            vector_6 = vector_2;
            vector_4 = (Vec128)vector_6.m128_u32[value_8 & 3];
            result = ((int64 (*)())write_quantized_float_bits)(
                pointer_1, arg_1, value_4, value_5, value_6, value_7,
                v_blendvps(vector_4, (Vec128)(*(uint128 *)&vector_4 ^ wide_2), vector_7).m128_f32[0] * 1.4142135, vector_5.m128_u64[0],
                vector_5.m128_u64[1], vector_2.m128_u64[0], vector_2.m128_u64[1]);
            vector_2 = vector_9;
        }
        ++value_8;
    }
    return result;
}

// Writes a value from -1 to 1 with a chosen number of bits.
int64 write_quantized_float_bits(int64 *pointer_1, int arg_1, vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2, vector_3, vector_4, vector_5, vector_6;
    float amount_1;

    vector_2 = (Vec128)0x3F800000u;
    vector_3.m128_i32[0] = -1082130432;
    vector_3.m128_i32[1] = -1082130432;
    vector_3.m128_i32[2] = -1082130432;
    vector_3.m128_i32[3] = -1082130432;
    vector_4.m128_i32[0] = -1090519040;
    vector_4.m128_i32[1] = -1090519040;
    vector_4.m128_i32[2] = -1090519040;
    vector_4.m128_i32[3] = -1090519040;
    vector_5.m128_i32[0] = 1056964608;
    vector_5.m128_i32[1] = 1056964608;
    vector_5.m128_i32[2] = 1056964608;
    vector_5.m128_i32[3] = 1056964608;
    amount_1 = (float)~(-1 << (arg_1 - 1));
    vector_2.m128_i32[0] = minf(1.0, vector_1.m128_f32[0]);
    vector_6 = v_blendvps(vector_2, vector_3, v_cmpltss(vector_1, (Vec128)0xBF800000));
    vector_6.m128_f32[0] = vector_6.m128_f32[0] * amount_1;
    return write_bits(pointer_1,
                      (int)(float)(vector_6.m128_f32[0] + v_blendvps(vector_5, vector_4, v_cmpltss(vector_6, (Vec128)0)).m128_f32[0]) +
                          (int)amount_1,
                      arg_1);
}

// Writes a scaled vector of three values into the bit stream.
int64 write_quantized_vector_bits(int64 arg_1, uint32 arg_2, vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    int64 result;
    int value_1;
    Vec128 vector_2, vector_3;
    float amount_1;

    vector_3 = vector_1;
    result = arg_2 >= 0xE;
    value_1 = 0;
    amount_1 = (float)~(-1 << (arg_2 - 1)) * online_players_data_243dd0[result];
    while (value_1 != 3) {
        vector_2 = vector_3;
        result = write_quantized_float_bits(arg_1, arg_2, AS(vec_f4, vector_2.m128_f32[value_1++ & 3] / amount_1));
    }
    return result;
}

// Appends a number of bits to a bit stream.
int64 write_bits(int64 *pointer_1, int arg_1, int arg_2) {
    uint32 value_1, value_2;
    int64 result, value_3;

    value_1 = *((uint32 *)pointer_1 + 3);
    result = *((uint32 *)pointer_1 + 2) >> 3;
    value_2 = _bzhi_u32(arg_1, arg_2) << (pointer_1[1] & 7);
    value_3 = *pointer_1;
    if ((*((uint32 *)pointer_1 + 2) >> 3) + 4 > value_1 >> 3) {
        while ((uint32)result < value_1 >> 3) {
            AT(uint8, value_3, result) |= value_2;
            value_2 >>= 8;
            ++result;
            value_1 = *((uint32 *)pointer_1 + 3);
        }
    } else {
        AT(uint32, value_3, result) |= value_2;
    }
    *((uint32 *)pointer_1 + 2) += arg_2;
    return result;
}

// Converts a float to a rounded fixed-point integer scaled by 16384.
int64 quantize_float_14_bits(vec_f4 vector_1_in) {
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
    return (uint32)(int)(float)((float)(vector_1.m128_f32[0] * 16384.0) +
                                v_blendvps(vector_3, vector_2, v_cmpltss(vector_1, (Vec128)0)).m128_f32[0]);
}

// Packs four floats of a rotation into four 16-bit values.
void pack_quaternion_int16(int64 arg_1, int64 arg_2) {
    Vec128 vector_1, vector_2, vector_3, vector_4;
    int64 value_1;

    vector_1.m128_i32[0] = -956301824;
    vector_1.m128_i32[1] = -956301824;
    vector_1.m128_i32[2] = -956301824;
    vector_1.m128_i32[3] = -956301824;
    vector_2.m128_i32[0] = 1191181824;
    vector_2.m128_i32[1] = 1191181824;
    vector_2.m128_i32[2] = 1191181824;
    vector_2.m128_i32[3] = 1191181824;
    value_1 = 0;
    vector_4 = v_blendvps(vector_2, vector_1, v_cmpltss((Vec128)AT(uint32, arg_1, 12), (Vec128)0));
    while (value_1 != 4) {
        vector_3 = vector_4;
        vector_3.m128_f32[0] = vector_4.m128_f32[0] * *(float *)(arg_1 + 4 * value_1);
        *(uint16 *)(arg_2 + 2 * value_1++) = clamp_float_to_int16(AS(vec_f4, vector_3));
    }
}

// ============================================================================
//  Motion Samples
// ============================================================================

// Blends two received pose frames into one.
int64 blend_stored_pose_frames(Vec128 *pointer_1, int64 arg_1, int64 arg_2, int64 arg_3, vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    int64 value_1, value_2;
    Vec128 vector_2, vector_3, vector_4, vector_5, vector_6;
    int32 value_3;
    Vec128 *pointer_2;
    uint64 *pointer_3;
    uint64 *pointer_4;
    uint64 *pointer_5;
    uint64 *pointer_6;
    Vec128 *pointer_7;

    value_1 = AT(int, arg_2, 24);
    pointer_2 = pointer_1;
    if (!AT(uint32, arg_2, 12) ||
        (pointer_3 = (uint64 *)(arg_1 + 1072LL * AT(int, arg_2, 20) + 1680),
         *(uint32 *)(arg_1 + 1072LL * AT(int, arg_2, 20) + 1692) != AT(uint32, arg_2, 12)) ||
        *(uint32 *)(arg_1 + 1072LL * AT(int, arg_2, 20) + 1688) != AT(uint32, arg_2, 4) || *pointer_3 != arg_3) {
        pointer_3 = 0;
    }
    if (AT(uint32, arg_2, 16) &&
        (pointer_4 = (uint64 *)(arg_1 + 1072 * value_1 + 1680), *(uint32 *)(arg_1 + 1072 * value_1 + 1692) == AT(uint32, arg_2, 16)) &&
        *(uint32 *)(arg_1 + 1072 * value_1 + 1688) == AT(uint32, arg_2, 4) && *pointer_4 == arg_3) {
        if (!pointer_3)
            pointer_3 = (uint64 *)(arg_1 + 1072 * value_1 + 1680);
    } else {
        pointer_4 = pointer_3;
        if (!pointer_3)
            return 0;
    }
    pointer_1->m128_i32[3] = 0;
    pointer_5 = pointer_3 + 2;
    pointer_6 = pointer_4 + 2;
    pointer_7 = pointer_1 + 96;
    value_2 = 0;
    value_3 = 0;
    while (value_2 != 75) {
        *(double *)vector_1.m128_u64 = decode_packed_quaternion(pointer_5);
        vector_3 = vector_1;
        *(double *)vector_1.m128_u64 = decode_packed_quaternion(pointer_6);
        vector_5 = vector_1;
        vector_1.m128_u64[1] = vector_3.m128_u64[1];
        if (dot_product_4d(AS(vec_f4, *(double *)vector_3.m128_u64), AS(vec_f4, *(double *)vector_3.m128_u64)) >= 0.5) {
            vector_1.m128_u64[1] = vector_5.m128_u64[1];
            vector_1.m128_f32[0] = dot_product_4d(AS(vec_f4, *(double *)vector_5.m128_u64), AS(vec_f4, *(double *)vector_5.m128_u64));
            pointer_2[16].m128_i8[value_2] = vector_1.m128_f32[0] >= 0.5;
            if (vector_1.m128_f32[0] >= 0.5) {
                vector_2.m128_u64[1] = vector_3.m128_u64[1];
                *(double *)vector_2.m128_u64 = slerp_quaternions(
                    AS(vec_f4, *(double *)vector_3.m128_u64), AS(vec_f4, *(double *)vector_5.m128_u64), AS(vec_f4, AT(float, arg_2, 28)));
                pointer_7[-75] = vector_2;
                *(double *)vector_2.m128_u64 = AS(double, decode_packed_position(pointer_5));
                *pointer_7 = vector_2;
                vector_6 = vector_2;
                vector_2.m128_i32[0] = AT(uint32, arg_2, 28);
                vector_2.m128_i32[1] = vector_2.m128_i32[0];
                vector_2.m128_i32[2] = vector_2.m128_i32[0];
                vector_2.m128_i32[3] = vector_2.m128_i32[0];
                pointer_2 = pointer_1;
                vector_4 = vector_2;
                *(double *)vector_2.m128_u64 = AS(double, decode_packed_position(pointer_6));
                ++value_3;
                vector_1 = v_fmadd132ps(v_subps(vector_2, vector_6), vector_6, vector_4);
                *pointer_7 = vector_1;
                pointer_1->m128_i32[3] = value_3;
            }
        } else {
            pointer_2[16].m128_i8[value_2] = 0;
        }
        ++value_2;
        pointer_5 = (uint64 *)((char *)pointer_5 + 14);
        pointer_6 = (uint64 *)((char *)pointer_6 + 14);
        ++pointer_7;
    }
    return 1;
}

// Finds the remote ped's slot and applies its received pose.
int64 apply_pose_for_remote_ped(int arg_1, int64 arg_2, int arg_3, int arg_4, int arg_5, int arg_6) {
    int64 result, value_1, value_2, value_3, value_4, value_5, value_6, value_7;
    int value_8;

    result = 0;
    if (camera_frame_data) {
        value_1 = *(uint64 *)&arg_5;
        value_2 = *(uint64 *)&arg_4;
        value_3 = *(uint64 *)&arg_3;
        value_4 = *(uint64 *)&arg_1;
        value_5 = camera_frame_data + 392640;
        value_6 = 18;
        while (--value_6) {
            value_7 = AT(uint64, value_5, 37264);
            value_5 += 37264;
            if (value_7 == arg_2) {
                result = apply_remote_pose_to_ped(value_5, value_4, arg_2, value_3, value_2, value_1);
                if (value_8 == 2)
                    AT(uint32, value_5, 37248) = (*(uint64 *)GAME_EB99614);
                return result;
            }
        }
    }
    return result;
}

// Blends a received body and face pose onto a remote player's ped.
int64 apply_remote_pose_to_ped(int64 arg_1, int64 arg_2, int64 ped_skeleton, int64 arg_3, int64 arg_4, int64 arg_5) {
    uint32 value_1, value_10, value_12, value_13, value_34, value_37, value_38, value_50;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_8, vector_9;
    int64 value_2, value_3, value_5, value_6, value_7, i, j, k, value_15, value_17, value_19, value_24, value_25, m;
    int64 value_26, value_27, value_28, value_29, value_30, skeleton_bone_data, value_32, value_33, value_35, value_39, value_40, value_41,
        value_42, n;
    int64 value_43, value_46, value_47, value_48, value_49;
    uint64 value_4, value_44;
    int value_8, value_11, value_18, value_23, value_31, value_45, value_51;
    int16 value_9, value_20, value_21;
    char value_14, value_22;
    uint8 value_16;
    float amount_1, amount_2, amount_3;
    int128 wide_1, wide_2, wide_3, wide_4;
    uint16 value_36;
    bool memcmp_2;
    int is_finite_float_2, is_finite_float_3;
    Vec256 vector_5, vector_6, vector_7;
    int64 *pointer_1;
    char *text_1;
    uint64 *pointer_2;
    uint64 *pointer_3;
    int64 *pointer_4;
    Vec256 *pointer_5;
    Vec128 *pointer_6;
    int64 *pose_buffer;
    float *pointer_7;
    float *pointer_8;
    uint64 buffer_1[130];
    uint8 buffer_2[22];
    uint32 *pointer_9;
    int64 *pointer_10;

    value_49 = arg_3;
    value_48 = arg_2;
    if ((uint32)try_lock_spinlock((volatile int32 *)(arg_1 + 8))) {
        pointer_9 = (uint32 *)(arg_1 + 8);
        value_1 = 1;
        if (*(uint64 *)arg_1 != ped_skeleton)
            goto LABEL_113;
        vector_1 = (Vec128)AT(uint32, arg_1, 24);
        if (vector_1.m128_f32[0] <= 0.0)
            goto LABEL_113;
        value_46 = arg_5;
        value_2 = AT(uint32, ped_skeleton, 468);
        if ((uint32)((*(uint64 *)GAME_EB99614) - AT(uint32, arg_1, 12)) >= 8 || (uint32)value_2 >= 0x1000)
            goto LABEL_113;
        value_47 = ped_skeleton;
        if (!(uint32)build_skeleton_bone_map(arg_1 + 40, ped_skeleton) ||
            value_50 && 4 * (uint32)find_highest_vertex_index(arg_4, value_2) > value_50)
            goto LABEL_113;
        value_3 = *(uint64 *)(arg_4 - 32);
        pointer_1 = (int64 *)(arg_1 - 104);
        value_4 = 208;
        value_5 = value_51 == 0;
        value_6 = value_5 ^ value_3;
        while (value_4 <= 0xCFF) {
            value_7 = pointer_1[39];
            pointer_1 += 39;
            if (value_7) {
                value_4 += 312LL;
                if (value_7 != value_6)
                    continue;
            }
            goto LABEL_15;
        }
        pointer_1 = (int64 *)(arg_1 + 208);
        memset((void *)(arg_1 + 208), 0, 0xC30u);
    LABEL_15:
        pointer_10 = pointer_1;
        if (value_3 == value_5 || *pointer_1 != value_6) {
            ++online_players_int_2cedc8;
            value_8 = 0;
            memset(buffer_1, 0, 0x404u);
            wide_3 = 0u;
            wide_2 = 0u;
            memset(buffer_2, 0, sizeof(buffer_2));
            memset(&vector_7, 0, sizeof(vector_7));
            memset(&vector_6, 0, sizeof(vector_6));
            memset(&vector_5, 0, sizeof(vector_5));
            while (value_8 != 150) {
                value_9 = *(uint16 *)(arg_1 + (value_8 & 0xFFFFFFFE) + 52);
                if (value_9 >= 0) {
                    value_10 = 0;
                    value_11 = *(uint16 *)(arg_4 + 10LL * (uint16)value_9 + 2LL * ((value_8 & 1) == 0)) & 0x7FFF;
                    while (value_10 < 4) {
                        value_12 = value_11 + value_10;
                        value_10 += 3;
                        *((uint32 *)buffer_1 + (value_12 >> 7)) |= 1 << ((uint8)value_12 >> 2);
                    }
                }
                ++value_8;
            }
            vector_1 = (Vec128)v_pbroadcastw((Vec128)0x7FFFu);
            for (i = 0; i != value_2; ++i) {
                value_44 = v_pmovzxwd((Vec128)(*(uint32 *)(arg_4 + 10 * i) & *(uint128 *)&vector_1)).m128i_u64[0];
                value_45 = *(uint16 *)(arg_4 + 10 * i + 4) & 0x7FFF;
                for (j = 0; j != 3; ++j) {
                    value_13 = *((uint32 *)&value_44 + j);
                    if ((((uint8)(*((uint32 *)buffer_1 + (value_13 >> 7)) >> ((uint8)value_13 >> 2)) |
                          (uint8)(*((uint32 *)buffer_1 + ((value_13 + 3) >> 7)) >> ((uint8)(value_13 + 3) >> 2))) &
                         1) != 0) {
                        value_14 = 0;
                        for (k = 0; k != 150; ++k) {
                            value_15 = *(int16 *)(arg_1 + ((uint32)k & 0xFFFFFFFE) + 52);
                            if (value_15 >= 0 && (*(uint16 *)((~value_14 & 2) + arg_4 + 10 * value_15) & 0x7FFF) - value_13 + 3 <= 6) {
                                value_16 = *((uint8 *)vector_5.m256_f32 + k);
                                if (value_16 <= 1u)
                                    *((uint8 *)vector_5.m256_f32 + k) = value_16 + 1;
                            }
                            value_14 += 2;
                        }
                    }
                }
            }
            text_1 = (char *)pointer_1 + 158;
            pointer_2 = pointer_1 + 1;
            value_17 = 0;
            value_18 = 0;
            while (value_17 != 150) {
                value_19 = *(int16 *)(arg_1 + ((uint32)value_17 & 0xFFFFFFFE) + 52);
                value_20 = -1;
                if (value_19 < 0 || *((uint8 *)vector_5.m256_f32 + value_17) != 1 ||
                    value_51 && *(int16 *)(arg_4 + 10 * value_19 + 2LL * ((value_17 & 1) == 0)) < 0) {
                    value_22 = 0;
                } else {
                    value_21 = *(uint16 *)(arg_4 + 10 * value_19 + 2LL * ((value_17 & 1) == 0));
                    value_22 = 1;
                    value_20 = value_21 & 0x7FFF;
                }
                pointer_3 = text_1;
                if ((value_17 & 1) == 0)
                    pointer_3 = pointer_2;
                value_23 = !(value_17 & 1);
                *((uint16 *)pointer_3 + ((uint32)value_17 >> 1)) = value_20;
                pointer_1 = pointer_10;
                if (value_22)
                    value_23 = 0;
                ++value_17;
                value_18 += value_23;
            }
            if (value_51)
                online_players_int_2cedac = value_18;
            *pointer_1 = value_6;
        }
        compute_pose_root_transform(arg_1 + 4240, AT(uint64, value_47, 8), buffer_1, &vector_5);
        pointer_4 = pointer_10;
        value_24 = value_49;
        value_25 = arg_1 + 4576;
        for (m = 0; m != 75; ++m) {
            if (*(uint8 *)(arg_1 + m + 4496)) {
                pointer_5 = (Vec256 *)(value_25 + 1200);
                value_26 = *((uint16 *)pointer_4 + m + 4);
                pointer_6 = (Vec128 *)value_25;
                if (!m) {
                    pointer_5 = &vector_5;
                    pointer_6 = (Vec128 *)buffer_1;
                }
                vector_2 = *(Vec128 *)pointer_5->m256_f32;
                if (value_26 != 0xFFFF) {
                    value_27 = *(int16 *)(arg_1 + 2 * m + 52);
                    if (value_27 >= 0) {
                        amount_1 = AT(float, arg_1, 24);
                        vector_1 = (Vec128)0x3F800000u;
                        vector_3 = *pointer_6;
                        if (amount_1 < 1.0) {
                            vector_9 = vector_2;
                            vector_8 = vector_3;
                            *(float *)&wide_4 = amount_1;
                            *(double *)vector_1.m128_u64 =
                                fill_missing_vector_parts(value_24 + 4 * value_26, AT(uint64, arg_1, 40) + 80 * value_27);
                            *(double *)vector_1.m128_u64 = AS(double, normalize_vector4(AS(vec_f4, *(double *)vector_1.m128_u64)));
                            *(double *)vector_1.m128_u64 =
                                slerp_quaternions(AS(vec_f4, *(double *)vector_1.m128_u64), AS(vec_f4, *(double *)vector_8.m128_u64),
                                                  AS(vec_f4, *(float *)&wide_4));
                            vector_2 = vector_9;
                            pointer_4 = pointer_10;
                            value_24 = value_49;
                            vector_3 = vector_1;
                        }
                        *(Vec128 *)(value_24 + 4 * value_26) = vector_3;
                    }
                }
                value_28 = *((uint16 *)pointer_4 + m + 79);
                if (value_28 != 0xFFFF) {
                    value_29 = *(int16 *)(arg_1 + 2 * m + 52);
                    if (value_29 >= 0) {
                        if (!data_265c90[8 * m + 5]) {
                            vector_9.m128_u64[0] = *(int16 *)(arg_1 + 2 * m + 52);
                            get_bone_byte_offset(arg_1, m);
                            value_29 = vector_9.m128_u64[0];
                            pointer_4 = pointer_10;
                            value_24 = value_49;
                            vector_2 = vector_1;
                        }
                        wide_1 = AT(uint32, arg_1, 24);
                        vector_1 = (Vec128)0x3F800000u;
                        if (*(float *)&wide_1 < 1.0) {
                            vector_9 = vector_2;
                            wide_4 = wide_1;
                            *(double *)vector_1.m128_u64 =
                                fill_missing_vector_parts(value_24 + 4 * value_28, AT(uint64, arg_1, 40) + 80 * value_29 + 16);
                            vector_4.m128_i32[0] = wide_4;
                            vector_4.m128_i32[1] = wide_4;
                            vector_4.m128_i32[2] = wide_4;
                            vector_4.m128_i32[3] = wide_4;
                            pointer_4 = pointer_10;
                            value_24 = value_49;
                            vector_2 = v_fmadd213ps(v_subps(vector_9, vector_1), vector_4, vector_1);
                        }
                        *(uint32 *)(value_24 + 4 * value_28 + 8) = vector_2.m128_i32[2];
                        *(uint64 *)(value_24 + 4 * value_28) = vector_2.m128_u64[0];
                    }
                }
            }
            value_25 += 16;
        }
        value_30 = value_48;
        value_31 = value_51;
        if (value_48 != 0 && value_51 == 1) {
            skeleton_bone_data = get_skeleton_bone_data(value_48);
            AT(uint64, arg_1, 4128) = skeleton_bone_data;
            AT(uint32, arg_1, 4136) = (*(uint64 *)GAME_EB99614);
            pose_buffer = (int64 *)find_face_pose_buffer(skeleton_bone_data, &vector_5);
            if (!pose_buffer || !remote_pose_part_mask ||
                (build_face_control_map(arg_1 + 3328, pose_buffer), value_32 = AT(uint64, value_30, 48), value_33 = AT(uint64, value_32, 8),
                 value_34 = AT(uint32, value_32, 56), (uint32)is_valid_pointer(value_33) == 0 || value_34 >= 0x2001) ||
                !AT(uint16, arg_1, 6976) || !AT(uint8, arg_1, 6980) || AT(uint16, arg_1, 6978) != AT(uint16, arg_1, 3338)) {
            LABEL_110:
                ++input_event_counters[value_51 + 5];
                if (value_51)
                    value_1 = 1;
                else
                    value_1 = (((uint32)track_posed_cloth_object((int *)(arg_1 + 4160), value_46) | 0x200000000uLL) - 1) >> 32;
            LABEL_113:
                *pointer_9 = 0;
                return value_1;
            }
            value_35 = AT(uint64, value_32, 48);
            if (AT(uint64, arg_1, 4144) == value_35) {
                value_36 = AT(uint16, arg_1, 4152);
            } else {
                AT(uint64, arg_1, 4144) = value_35;
                value_37 = 0;
                value_38 = value_34;
                buffer_1[0] = 0x2DEEFADDD286A161LL;
                while (value_37 < value_38) {
                    value_39 = (value_37 + value_38) >> 1;
                    if (*(uint64 *)(value_33 + 12 * value_39) < 0x2DEEFADDD286A161uLL)
                        value_37 = value_39 + 1;
                    else
                        value_38 = (value_37 + value_38) >> 1;
                }
                value_36 = -1;
                if (value_37 < value_34) {
                    value_40 = 12 * value_37 + value_33;
                    memcmp_2 = (uint32)memcmp((uint64 *)value_40, buffer_1, 8u) == 0;
                    value_36 = -1;
                    if (memcmp_2)
                        value_36 = AT(uint16, value_40, 10);
                }
                AT(uint16, arg_1, 4152) = value_36;
            }
            value_31 = value_51;
            if (AT(uint32, value_32, 60) >> 2 > (uint32)value_36) {
                pointer_7 = (float *)(value_49 + 4LL * value_36);
                is_finite_float_2 = is_finite_float(*pointer_7);
                pointer_8 = (float *)(arg_1 + 7108);
                if (is_finite_float_2)
                    pointer_8 = pointer_7;
                *pointer_7 = (float)((float)(AT(float, arg_1, 7108) - *pointer_8) * AT(float, arg_1, 24)) + *pointer_8;
            }
        }
        if (value_31 == 2 && (remote_pose_part_mask & 6) != 0) {
            if (does_face_map_match((int64 *)(arg_1 + 3328), value_47, arg_4)) {
                value_41 = AT(uint16, arg_1, 6976);
                if (AT(uint32, arg_1, 6976) == AT(uint32, arg_1, 3336)) {
                    value_42 = value_49;
                    for (n = 0;; ++n) {
                        if (value_41 == n) {
                            ++online_players_int_2cedc4;
                            break;
                        }
                        value_43 = *(uint16 *)(arg_1 + 2 * n + 3340);
                        LOW32(value_48) = *(uint32 *)(value_42 + 4 * value_43);
                        is_finite_float_3 = is_finite_float(*(float *)&value_48);
                        amount_2 = 0.0;
                        if (is_finite_float_3)
                            amount_2 = *(float *)&value_48;
                        value_42 = value_49;
                        if (*(uint8 *)(arg_1 + n + 3596)) {
                            if (*(uint8 *)(arg_1 + n + 6980)) {
                                amount_3 = *(float *)(arg_1 + 4 * n + 7108);
                            } else {
                                amount_3 = 0.0;
                                if (!is_finite_float_3)
                                    continue;
                            }
                            *(float *)(value_49 + 4 * value_43) = (float)((float)(amount_3 - amount_2) * AT(float, arg_1, 24)) + amount_2;
                        }
                    }
                }
            }
            blend_face_pose_values(arg_1, 1);
        }
        goto LABEL_110;
    }
    return 1;
}

// Finds the snapshots around a time and blends them into one output pose.
void interpolate_pose_snapshots(uint64 *pointer_1, uint32 arg_1, uint64 arg_2, Vec128 *pointer_2, double amount_1, double amount_2,
                                double amount_3, double amount_4) {
    int64 value_1, value_3, value_4, value_13, value_14, value_15, value_17, value_19, value_20;
    uint64 value_2, value_5, value_6, i, value_7, value_9, value_10, value_12, value_18, value_21, j;
    int value_8, value_11, value_16;
    float amount_5, amount_7, amount_9;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7;
    double amount_6, amount_8;
    uint64 *pointer_3;
    uint64 *pointer_4;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = arg_1;
    value_3 = 0;
    pointer_3 = pointer_1;
    value_4 = 0;
    value_5 = value_2;
    while (value_5-- != 0) {
        value_6 = *pointer_3;
        if (*pointer_3 - 1 < arg_2 && (!value_4 || value_6 > *(uint64 *)value_4))
            value_4 = (int64)pointer_3;
        if (value_6 > arg_2 && (!value_3 || value_6 < *(uint64 *)value_3))
            value_3 = (int64)pointer_3;
        pointer_3 += 424;
    }
    if (value_4 || value_3 && *(uint64 *)value_3 - arg_2 <= 0x3D08F) {
        pointer_4 = 0;
        for (i = 0; value_4 && i < value_2; ++i) {
            value_7 = *pointer_1;
            if (*pointer_1 && value_7 < *(uint64 *)value_4 && (!pointer_4 || value_7 > *pointer_4))
                pointer_4 = pointer_1;
            pointer_1 += 424;
        }
        if (value_3 != 0 && value_4 != 0) {
            if (*(uint64 *)value_3 - *(uint64 *)value_4 > 0x927C0u || (value_8 = AT(uint32, value_3, 8), (value_8 & 4) != 0) ||
                ((AT(uint8, value_4, 8) ^ (uint8)value_8) & 1) != 0)
                value_3 = 0;
        }
        if (!value_4)
            value_4 = value_3;
        if (pointer_2 != (Vec128 *)value_4)
            copy_memory(pointer_2, (const void *)value_4, 0xD40u);
        value_9 = *(uint64 *)value_4;
        if (!value_3 || value_4 == value_3) {
            value_12 = 0;
            if (arg_2 >= value_9)
                value_12 = arg_2 - value_9;
            if ((AT(uint8, value_4, 8) & 1) == 0) {
                value_13 = 240000;
                if (value_12 < 0x3A980)
                    value_13 = value_12;
                vector_1.m128_f32[0] =
                    (float)((float)value_13 * 0.000001) +
                    (float)((float)((float)((float)value_13 * 0.000001) * (float)((float)value_13 * 0.000001)) / -0.47999999);
                vector_1.m128_f32[1] = vector_1.m128_f32[0];
                vector_1.m128_f32[2] = vector_1.m128_f32[0];
                vector_1.m128_f32[3] = vector_1.m128_f32[0];
                pointer_2[1] = v_fmadd213ps(AT(Vec128, value_4, 48), vector_1, AT(Vec128, value_4, 16));
            }
            value_14 = 120000;
            if (value_12 < 0x1D4C0)
                value_14 = value_12;
            if (arg_2 > value_9 && pointer_4 != 0) {
                value_15 = *(uint64 *)value_4 - *pointer_4;
                if ((uint64)(value_15 - 20000) <= 0x186A0) {
                    value_16 = AT(uint32, value_4, 8);
                    if ((value_16 & 4) == 0 && ((*((uint8 *)pointer_4 + 8) ^ (uint8)value_16) & 1) == 0) {
                        HIGH32(amount_6) = HIGH32(value_1);
                        vector_2 = *((Vec128 *)pointer_4 + 2);
                        amount_9 = (float)((float)((float)value_14 * 0.000001) +
                                           (float)((float)((float)((float)value_14 * 0.000001) * (float)((float)value_14 * 0.000001)) /
                                                   -0.23999999)) /
                                   (float)((float)value_15 * 0.000001);
                        *(float *)&amount_6 = amount_9 + 1.0;
                        *(double *)vector_2.m128_u64 =
                            ((double (*)())slerp_quaternions)(*(double *)vector_2.m128_u64, AT(double, value_4, 32), amount_6, amount_4);
                        vector_3.m128_f32[0] = amount_9;
                        vector_3.m128_f32[1] = amount_9;
                        vector_3.m128_f32[2] = amount_9;
                        vector_3.m128_f32[3] = amount_9;
                        value_17 = 256;
                        value_18 = 336;
                        pointer_2[2] = vector_2;
                        while (value_17 != 331) {
                            if (AT(uint8, value_4, value_17) && *((uint8 *)pointer_4 + value_17)) {
                                vector_4 = *(Vec128 *)&pointer_4[value_18 / 8];
                                *(double *)vector_4.m128_u64 =
                                    ((double (*)())slerp_quaternions)(*(double *)vector_4.m128_u64, AT(double, value_4, value_18),
                                                                      AS_DOUBLE((uint64)LOW32(amount_6)), amount_4);
                                pointer_2[value_18 / 0x10] = vector_4;
                                pointer_2[value_18 / 0x10 + 75] =
                                    v_fmadd132ps(v_subps(*(Vec128 *)(value_4 + value_18 + 1200), *(Vec128 *)&pointer_4[value_18 / 8 + 150]),
                                                 *(Vec128 *)(value_4 + value_18 + 1200), vector_3);
                            }
                            ++value_17;
                            value_18 += 16LL;
                        }
                    }
                }
            }
        } else {
            value_10 = arg_2 - value_9;
            if ((int64)(arg_2 - value_9) < 0) {
                value_11 = HIGH32(value_1);
                amount_5 = (float)((value_10 >> 1) | value_10 & 1) + (float)((value_10 >> 1) | value_10 & 1);
            } else {
                value_11 = HIGH32(value_1);
                amount_5 = (float)(int64)value_10;
            }
            value_19 = *(uint64 *)value_3 - value_9;
            if (value_19 < 0)
                amount_7 = (float)(((uint64)value_19 >> 1) | value_19 & 1) + (float)(((uint64)value_19 >> 1) | value_19 & 1);
            else
                amount_7 = (float)value_19;
            pointer_2->m128_u64[0] = arg_2;
            HIGH32(amount_8) = value_11;
            *(float *)&amount_8 = amount_5 / amount_7;
            vector_5.m128_f32[0] = amount_5 / amount_7;
            vector_5.m128_f32[1] = amount_5 / amount_7;
            vector_5.m128_f32[2] = amount_5 / amount_7;
            vector_5.m128_f32[3] = amount_5 / amount_7;
            pointer_2[1] = v_fmadd213ps(v_subps(AT(Vec128, value_3, 16), AT(Vec128, value_4, 16)), vector_5, AT(Vec128, value_4, 16));
            pointer_2[3] = v_fmadd213ps(v_subps(AT(Vec128, value_3, 48), AT(Vec128, value_4, 48)), vector_5, AT(Vec128, value_4, 48));
            vector_6 = AT(Vec128, value_4, 32);
            *(double *)vector_6.m128_u64 = ((double (*)())slerp_quaternions)(*(double *)vector_6.m128_u64, AT(double, value_3, 32),
                                                                             amount_8, *(double *)vector_5.m128_u64);
            pointer_2[2] = vector_6;
            blend_two_pose_snapshots(value_4, value_3, (int64)&pointer_2[6], *(float *)&amount_8);
            value_20 = 256;
            value_21 = 336;
            while (value_20 != 331) {
                if (AT(uint8, value_4, value_20) && AT(uint8, value_3, value_20)) {
                    vector_7 = AT(Vec128, value_4, value_21);
                    *(double *)vector_7.m128_u64 = ((double (*)())slerp_quaternions)(
                        *(double *)vector_7.m128_u64, AT(double, value_3, value_21), amount_8, *(double *)vector_5.m128_u64);
                    pointer_2[value_21 / 0x10] = vector_7;
                    pointer_2[value_21 / 0x10 + 75] =
                        v_fmadd132ps(v_subps(*(Vec128 *)(value_3 + value_21 + 1200), *(Vec128 *)(value_4 + value_21 + 1200)),
                                     *(Vec128 *)(value_4 + value_21 + 1200), vector_5);
                }
                ++value_20;
                value_21 += 16LL;
            }
            for (j = 0; AT(uint32, value_4, 2736) == AT(uint32, value_3, 2736) && j < AT(uint16, value_4, 2736); ++j) {
                if (*(uint8 *)(value_4 + j + 2740) | *(uint8 *)(value_3 + j + 2740)) {
                    pointer_2[171].m128_i8[j + 4] = 1;
                    pointer_2[179].m128_f32[j + 1] =
                        (float)((float)(*(float *)(value_3 + 4 * j + 2868) - *(float *)(value_4 + 4 * j + 2868)) * *(float *)&amount_8) +
                        *(float *)(value_4 + 4 * j + 2868);
                }
            }
        }
    }
}

// Linearly blends weights, angles and position of two compatible pose snapshots.
void blend_two_pose_snapshots(int64 arg_1, int64 arg_2, int64 arg_3, float amount_1) {
    int64 value_1, i, j;
    float wrap_angle_delta_2, amount_2;
    Vec128 vector_1;
    int128 slerp_quaternions_2;

    if ((AT(uint8, arg_2, 8) & AT(uint8, arg_1, 8) & 0x10) != 0) {
        value_1 = AT(uint8, arg_1, 96);
        if ((uint8)value_1 == AT(uint8, arg_2, 96)) {
            for (i = 0; i != 7; ++i)
                *(float *)(arg_3 + 4 * i + 4) =
                    (float)((float)(*(float *)(arg_2 + 4 * i + 100) - *(float *)(arg_1 + 4 * i + 100)) * amount_1) +
                    *(float *)(arg_1 + 4 * i + 100);
            for (j = 0; value_1 != j; ++j) {
                *(float *)(arg_3 + 4 * j + 32) =
                    (float)((float)(*(float *)(arg_2 + 4 * j + 128) - *(float *)(arg_1 + 4 * j + 128)) * amount_1) +
                    *(float *)(arg_1 + 4 * j + 128);
                amount_2 = *(float *)(arg_1 + 4 * j + 168);
                wrap_angle_delta_2 = AS(float, wrap_angle_delta(AS(vec_f4, *(float *)(arg_2 + 4 * j + 168) - amount_2)));
                *(float *)(arg_3 + 4 * j + 72) = AS(float, wrap_angle_delta(AS(vec_f4, (float)(wrap_angle_delta_2 * amount_1) + amount_2)));
            }
            if ((AT(uint8, arg_2, 97) & AT(uint8, arg_1, 97) & 8) != 0 && AT(uint16, arg_1, 208) == AT(uint16, arg_2, 208)) {
                vector_1.m128_f32[0] = amount_1;
                vector_1.m128_f32[1] = amount_1;
                vector_1.m128_f32[2] = amount_1;
                vector_1.m128_f32[3] = amount_1;
                AT(Vec128, arg_3, 128) =
                    v_fmadd213ps(v_subps(AT(Vec128, arg_2, 224), AT(Vec128, arg_1, 224)), vector_1, AT(Vec128, arg_1, 224));
                slerp_quaternions_2 = AT(uint128, arg_1, 240);
                *(double *)&slerp_quaternions_2 =
                    ((double (*)())slerp_quaternions)(*(double *)&slerp_quaternions_2, AT(double, arg_2, 240));
                AT(uint128, arg_3, 144) = slerp_quaternions_2;
            }
        }
    }
}

// Checks an object's latest entry number against a stored one and updates it.
bool is_sequence_newer(int64 vehicle_type_data, uint32 *pointer_1) {
    int value_1;
    int64 vehicle_part_definition;
    uint32 value_2, value_3;
    bool value_4, value_5, result;

    if (!vehicle_type_data || (value_1 = AT(uint32, vehicle_type_data, 5140)) == 0) {
        value_2 = *pointer_1;
        goto LABEL_8;
    }
    vehicle_part_definition = get_vehicle_part_definition(vehicle_type_data, value_1 - 1);
    value_2 = *pointer_1;
    if (!vehicle_part_definition) {
    LABEL_8:
        result = 0;
        goto LABEL_9;
    }
    value_3 = AT(uint32, vehicle_part_definition, 96);
    value_4 = value_3 < value_2;
    value_5 = value_3 == value_2;
    if (value_3 > value_2)
        value_2 = AT(uint32, vehicle_part_definition, 96);
    result = !value_4 && !value_5;
LABEL_9:
    *pointer_1 = value_2;
    return result;
}

extern Vec256 ymmword_2E6340;

// Records a ped's movement, task, aim and vehicle state for sending.
int64 capture_ped_motion_state(int64 arg_1, int64 arg_2) {
    int64 ped_motion_component, ped_motion_component_2, i, value_2, value_3, ped_weapon_object, ped_weapon_object_2, value_4,
        ped_task_list_2, value_5, value_6, value_7, value_8, carried;
    int64 typed_pool_entry;
    uint32 value_1;
    char ped_component_flag;
    float sanitize_float_2, sanitize_float_3, amount_1, amount_2, sanitize_float_5;
    int128 sanitize_float_4;
    Vec128 vector_1;
    uint8 ped_task_list;
    int value_9;
    char *text_1;
    uint64 buffer_1[10];

    ped_motion_component = get_ped_motion_component_13bc89(arg_2);
    amount_2 = 0.0;
    value_1 = 0;
    AT(uint128, arg_1, 128) = 0u;
    AT(uint128, arg_1, 144) = 0u;
    AT(uint128, arg_1, 96) = 0u;
    AT(uint128, arg_1, 112) = 0u;
    AT(uint128, arg_1, 64) = 0u;
    AT(uint128, arg_1, 80) = 0u;
    AT(uint128, arg_1, 32) = 0u;
    AT(uint128, arg_1, 48) = 0u;
    *(uint128 *)arg_1 = 0u;
    AT(uint128, arg_1, 16) = 0u;
    if (ped_motion_component) {
        ped_motion_component_2 = ped_motion_component;
        if (read_motion_parameter(ped_motion_component, 1960173713, (uint32 *)(arg_1 + 4)) &&
            read_motion_parameter(ped_motion_component_2, 3925955036LL, (uint32 *)(arg_1 + 8)) &&
            read_motion_parameter(ped_motion_component_2, 243491644, (uint32 *)(arg_1 + 12))) {
            read_motion_parameter(ped_motion_component_2, 673079717, &amount_2);
            ped_component_flag = get_ped_component_flag(arg_2);
            typed_pool_entry = arg_2;
            AT(uint8, arg_1, 1) = ped_component_flag + 2 * (amount_2 > 0.5);
            text_1 = (char *)&online_players_data_272ee0 + 12 * ((uint32)is_ped_motion_state_kind(arg_2) ^ 1);
            for (i = 20; i != 32; i += 4) {
                value_2 = *(uint32 *)&text_1[i - 20];
                if (!(uint32)value_2)
                    break;
                if (read_motion_parameter(ped_motion_component_2, value_2, (uint32 *)(arg_1 + i)) && AT(float, arg_1, i) != 0.0)
                    AT(uint8, arg_1, 1) |= 4u;
            }
            value_3 = typed_pool_entry;
            ped_weapon_object = get_ped_weapon_object(typed_pool_entry, &value_9);
            if (ped_weapon_object) {
                ped_weapon_object_2 = ped_weapon_object;
                sanitize_float_2 = ((int128 (*)())sanitize_float)(ped_weapon_object + 112);
                if (sanitize_float_2 > 1.0) {
                    sanitize_float_5 = sanitize_float_2;
                    sanitize_float_3 = ((int128 (*)())sanitize_float)(ped_weapon_object_2 + 52);
                    AT(float, arg_1, 16) = sanitize_float_3 / sanitize_float_5;
                }
            }
            value_4 = 1;
            sanitize_float_4 = 0u;
            while (value_4 != 8) {
                amount_1 = *(float *)(arg_1 + 4 * value_4);
                vector_1 = (Vec128)LOW32(amount_1);
                vector_1.m128_f32[0] = amount_1 - amount_1;
                *(uint32 *)(arg_1 + 4 * value_4++) = v_cmpeqss(vector_1, (Vec128)0LL).m128_u32[0] & LOW32(amount_1);
            }
            ped_task_list = copy_ped_task_list(value_3, buffer_1);
            ped_task_list_2 = ped_task_list;
            value_5 = 0;
            *(uint8 *)arg_1 = ped_task_list;
            while (ped_task_list_2 != value_5) {
                value_6 = buffer_1[value_5];
                value_7 = AT(uint64, value_6, 4488);
                if ((uint32)is_valid_pointer(value_7))
                    *(float *)&sanitize_float_4 = ((int128 (*)())sanitize_float)(value_7 + 20);
                else
                    *(uint64 *)&sanitize_float_4 = 0;
                *(uint32 *)(arg_1 + 4 * value_5 + 32) = sanitize_float_4;
                *(float *)&sanitize_float_4 = ((int128 (*)())sanitize_float)(value_6 + 4736);
                *(uint32 *)(arg_1 + 4 * value_5++ + 72) = sanitize_float_4;
            }
            value_8 = typed_pool_entry;
            if (LOW16(ymmword_2E6340.m256_f32[2]))
                carried = get_carried_or_linked_ped(typed_pool_entry);
            else
                carried = 0;
            value_1 = 1;
            if (carried && carried == *(uint64 *)ymmword_2E6340.m256_f32) {
                compute_motion_rotation_delta(value_8 + 64, carried + 64, arg_1 + 144, arg_1 + 128,
                                              AS(vec_f4, *(double *)&sanitize_float_4));
                AT(uint16, arg_1, 112) = LOW16(ymmword_2E6340.m256_f32[2]);
                AT(uint8, arg_1, 1) |= 8u;
            }
        }
    }
    return value_1;
}

// Returns a player's stored aim vector and flags if seen this frame.
int64 get_remote_player_aim(int64 arg_1, int64 arg_2) {
    int64 result, value_1;
    Vec128 vector_1;

    result = 0;
    if (arg_1) {
        value_1 = 156;
        vector_1.m128i_i64[1] = (int64)remote_vehicle_records;
        while (value_1 != 10396) {
            if (*(uint64 *)&remote_vehicle_records[value_1 - 156] == arg_1 &&
                *(uint32 *)&remote_vehicle_records[value_1 - 24] == online_update_counter) {
                LOW8(arg_1) = remote_vehicle_records[value_1 - 11];
                if ((arg_1 & 0x80u) != 0LL) {
                    vector_1.m128i_i64[0] = (uint32)arg_1;
                    LOW8(arg_1) = (uint8)arg_1 >> 1;
                    *(uint32 *)arg_2 = *(uint32 *)&remote_vehicle_records[value_1 - 8];
                    AT(uint32, arg_2, 4) = *(uint32 *)&remote_vehicle_records[value_1 - 4];
                    AT(uint32, arg_2, 8) = *(uint32 *)&remote_vehicle_records[value_1];
                    AT(uint64, arg_2, 12) =
                        v_cvtdq2ps((Vec128)v_pmovzxbd((Vec128)(*(uint128 *)&PUT_DOWN(v_pinsrb((Vec128)(uint32)arg_1, vector_1, 1)) &
                                                               *(uint128 *)&PUT_DOWN(v_pbroadcastb((Vec128)1u)))))
                            .m128_u64[0];
                    return 1;
                }
                return result;
            }
            value_1 += 320;
        }
    }
    return result;
}

// Blends a received pose over time and applies it to a ped.
int64 apply_interpolated_ped_pose(int64 arg_1, int64 arg_2, int64 arg_3, uint32 arg_4, int32 arg_5) {
    int32 value_1, value_2, value_3;
    uint32 value_4, value_5, value_7;
    float amount_1, amount_2, amount_3, amount_4, amount_5, dot_product_4d_2, dot_product_4d_3, dot_product_4d_4, amount_6, amount_7,
        amount_8, amount_9, amount_10, amount_11;
    float amount_12, amount_13;
    char value_6;
    int embedded_float_bits, embedded_float_bits_2, value_12;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_7, vector_8, vector_9, vector_10, vector_11, vector_12, vector_13,
        vector_14, vector_15;
    Vec128 vector_16, vector_17, vector_18, vector_19, normalize_vector4_3, vector_20, vector_21, vector_22, vector_23, vector_24,
        vector_25, vector_26, multiply_quaternions_2;
    Vec256 vector_6;
    int64 value_8, value_11, text;
    bool value_9, value_10;
    double normalize_vector4_2;
    int128 wide_1;
    int128 *pointer_1;
    double *pointer_2;
    int64 *pointer_3;
    int64 *pointer_4;
    uint32 buffer_1[16];
    float buffer_2[3];
    int64 *pointer_5;

    value_1 = AT(uint32, arg_3, 56);
    value_2 = AT(uint32, arg_3, 52);
    value_3 = AT(uint32, arg_3, 48);
    value_4 = 300;
    pointer_1 = (int128 *)arg_2;
    vector_26.m128_i32[0] = arg_5;
    pointer_5 = (int64 *)arg_1;
    if (arg_4 < 0x12C)
        value_4 = arg_4;
    amount_13 = *(float *)&value_4;
    vector_25.m128_i32[0] = value_1;
    value_5 = AT(uint32, arg_3, 40);
    vector_22.m128_i32[0] = value_2;
    multiply_quaternions_2.m128_i32[0] = value_3;
    buffer_1[0] = value_5;
    amount_1 = AT(float, arg_3, 44);
    LOW32(text) = 0;
    amount_12 = 0.0;
    buffer_2[0] = 1.0;
    *(float *)&value_12 = 1.0;
    normalize_vector4_3.m128_f32[0] = amount_1;
    value_6 = AT(uint8, arg_3, 3);
    if ((value_6 & 8) != 0) {
        embedded_float_bits = ((int64 (*)())take_embedded_float_bits)(buffer_1);
        embedded_float_bits_2 = ((int64 (*)())take_embedded_float_bits)((uint32 *)&normalize_vector4_3);
        ((long (*)())sin_cos_approx)(&text, buffer_2,
                                     AS(Vec128, (float)((float)((float)((float)embedded_float_bits / 4095.0) + -0.5) * 3.1415927) * 0.5));
        amount_2 = (float)embedded_float_bits_2 * 0.00024414062;
        pointer_1 = (int128 *)arg_2;
        ((long (*)())sin_cos_approx)(&amount_12, &value_12, AS(Vec128, amount_2 * 3.1415927));
        value_5 = buffer_1[0];
        amount_1 = normalize_vector4_3.m128_f32[0];
    }
    amount_3 = (float)(*(float *)&value_5 * *(float *)&value_5) + (float)(amount_1 * amount_1);
    if (amount_3 <= 0.5 || amount_3 >= 1.5) {
        return 0;
    } else {
        value_7 = 0;
        if ((value_6 & 8) != 0) {
            vector_23.m128_i32[0] = value_5;
            vector_24.m128_f32[0] = amount_1;
            vector_20.m128_f32[0] = (float)(*(float *)&value_5 * *(float *)&value_5) + (float)(amount_1 * amount_1);
            amount_9 = *(float *)&value_12;
            vector_21.m128_f32[0] = buffer_2[0];
            amount_10 = *(float *)&text;
            amount_11 = amount_12;
            if (((int64 (*)())is_automobile_entity)(pointer_5)) {
                pointer_2 = (double *)(pointer_5 + 8);
                vector_25.m128_f32[0] = (float)(vector_25.m128_f32[0] * vector_25.m128_f32[0]) +
                                        (float)((float)(multiply_quaternions_2.m128_f32[0] * multiply_quaternions_2.m128_f32[0]) +
                                                (float)(vector_22.m128_f32[0] * vector_22.m128_f32[0]));
                vector_1 = (Vec128)0x3F800000u;
                vector_1.m128_f32[0] = 1.0 / sqrtf(vector_20.m128_f32[0]);
                vector_2 = vector_1;
                vector_2.m128_f32[0] = vector_1.m128_f32[0] * vector_23.m128_f32[0];
                vector_1.m128_f32[0] = vector_1.m128_f32[0] * vector_24.m128_f32[0];
                vector_3 = vector_2;
                vector_3.m128_f32[0] = (float)(vector_1.m128_f32[0] * (float)(amount_9 * amount_10)) -
                                       (float)(vector_2.m128_f32[0] * (float)(vector_21.m128_f32[0] * amount_11));
                vector_4 = vector_3;
                vector_4.m128_f32[1] = (float)(vector_1.m128_f32[0] * (float)(vector_21.m128_f32[0] * amount_11)) +
                                       (float)(vector_2.m128_f32[0] * (float)(amount_9 * amount_10));
                vector_4.m128_f32[2] = (float)(vector_1.m128_f32[0] * (float)(amount_10 * amount_11)) +
                                       (float)(vector_2.m128_f32[0] * (float)(vector_21.m128_f32[0] * amount_9));
                vector_5 = vector_4;
                vector_5.m128_f32[3] = (float)(vector_1.m128_f32[0] * (float)(vector_21.m128_f32[0] * amount_9)) -
                                       (float)(vector_2.m128_f32[0] * (float)(amount_10 * amount_11));
                multiply_quaternions_2 = vector_5;
                *(double *)vector_5.m128_u64 = ((double (*)())get_entity_position)((int64)(pointer_5 + 8));
                vector_22 = vector_5;
                ((int64 (*)())get_entity_rotation_quaternion)(pointer_2);
                *(uint128 *)vector_6.m256_f32 = AT(uint128, arg_3, 8);
                *(uint64 *)&vector_6.m256_f32[4] = 0;
                *(uint64 *)&vector_6.m256_f32[6] = 0;
                amount_4 = AT(double, arg_3, 24);
                vector_20 = vector_5;
                amount_5 = amount_4;
                vector_7.m128_u64[0] = v256_cvtpd2ps(vector_6).m128_u64[0];
                vector_7.m128_f32[2] = amount_5;
                vector_7.m128_i32[3] = 0;
                vector_21 = vector_7;
                vector_23 = v_subps(vector_7, vector_22);
                *(double *)vector_5.m128_u64 =
                    AS(double, ((Vec128 (*)())rotate_vector_by_quaternion)(AS(Vec128, *(double *)vector_5.m128_u64), AS(Vec128, 0.0)));
                vector_24 = vector_5;
                *(double *)vector_5.m128_u64 = AS(double, ((Vec128 (*)())rotate_vector_by_quaternion)(
                                                              AS(Vec128, *(double *)multiply_quaternions_2.m128_u64), AS(Vec128, 0.0)));
                vector_24.m128_i32[0] =
                    ((float (*)())dot_product_4d)(AS(Vec128, *(double *)vector_24.m128_u64), AS(Vec128, *(double *)vector_5.m128_u64));
                value_8 = 0;
                value_9 = vector_26.m128_i32[0] == 0;
                dot_product_4d_2 =
                    ((float (*)())dot_product_4d)(AS(Vec128, *(double *)vector_23.m128_u64), AS(Vec128, *(double *)vector_23.m128_u64));
                dot_product_4d_3 = dot_product_4d_2;
                value_7 = 0;
                value_10 = 0;
                if (dot_product_4d_2 < 0.0035999999) {
                    vector_23.m128_f32[0] = dot_product_4d_2;
                    dot_product_4d_4 = ((float (*)())dot_product_4d)(AS(Vec128, *(double *)vector_20.m128_u64),
                                                                     AS(Vec128, *(double *)multiply_quaternions_2.m128_u64));
                    dot_product_4d_3 = vector_23.m128_f32[0];
                    value_10 = AS_FLOAT(LOW32(dot_product_4d_4) & 0x7FFFFFFF) > 0.99994999;
                }
                if (vector_25.m128_f32[0] < 10000.0 && (vector_26.m128_i32[0] != 1 || dot_product_4d_3 <= 9.0)) {
                    LOW8(value_8) = value_9;
                    if (vector_24.m128_f32[0] > online_players_data_2435e0[value_8] && (value_10 || vector_26.m128_i32[0] != 2)) {
                        return vector_26.m128_i32[0] == 2;
                    } else {
                        vector_8.m128_i32[0] = 1065353216;
                        vector_8.m128_i32[1] = 1065353216;
                        vector_8.m128_i32[2] = 1065353216;
                        vector_8.m128_i32[3] = 1065353216;
                        vector_9.m128_i32[0] = 1051931443;
                        vector_9.m128_i32[1] = 1051931443;
                        vector_9.m128_i32[2] = 1051931443;
                        vector_9.m128_i32[3] = 1051931443;
                        amount_13 = (float)LOW_INT32(amount_13);
                        vector_10.m128_u64[1] = vector_20.m128_u64[1];
                        vector_25 = v_blendvps(vector_9, vector_8, v_cmpltss((Vec128)vector_25.m128_u32[0], (Vec128)0x3B23D70Au));
                        *(double *)vector_10.m128_u64 = ((double (*)())slerp_quaternions)(vector_20, multiply_quaternions_2, vector_25);
                        *(uint64 *)&normalize_vector4_2 = v_mulps(vector_10, (Vec128)block_240d20).m128_u64[0];
                        vector_26 = vector_10;
                        vector_11.m128_u64[1] = multiply_quaternions_2.m128_u64[1];
                        *(double *)vector_11.m128_u64 =
                            AS(double, ((double (*)())multiply_quaternions)(AS(Vec128, *(double *)multiply_quaternions_2.m128_u64),
                                                                            AS(Vec128, normalize_vector4_2)));
                        if (v_shufps(vector_11, vector_11, 255).m128_f32[0] < 0.0) {
                            LOW32(wide_1) = 0x80000000;
                            DWORD1(wide_1) = 0x80000000;
                            DWORD2(wide_1) = 0x80000000;
                            HIGH32(wide_1) = 0x80000000;
                            *(uint128 *)&vector_11 ^= wide_1;
                        }
                        vector_12 = vector_22;
                        vector_13 = vector_21;
                        vector_14.m128_i32[0] = -1052770304;
                        vector_14.m128_i32[1] = -1052770304;
                        vector_14.m128_i32[2] = -1052770304;
                        vector_14.m128_i32[3] = -1052770304;
                        amount_6 = vector_25.m128_f32[0];
                        pointer_3 = (int64 *)(arg_3 + 48);
                        value_11 = 0;
                        amount_7 = amount_13 * 0.001;
                        while (value_11 != 3) {
                            vector_19 = vector_12;
                            amount_8 = *(float *)((char *)vector_19.m128_f32 + ((4 * (uint8)value_11) & 0xC));
                            vector_18 = vector_13;
                            buffer_2[value_11] =
                                (float)(amount_6 * (float)((float)((float)(amount_7 * *((float *)pointer_3 + value_11)) +
                                                                   *(float *)((char *)vector_18.m128_f32 + ((4 * (uint8)value_11) & 0xC))) -
                                                           amount_8)) +
                                amount_8;
                            vector_17 = vector_11;
                            vector_15 = (Vec128) * (uint32 *)((char *)vector_17.m128_u32 + ((4 * (uint8)value_11) & 0xC));
                            vector_15.m128_f32[0] = (float)(vector_15.m128_f32[0] + vector_15.m128_f32[0]) / 0.1;
                            vector_16 = (Vec128)0x41400000u;
                            vector_16.m128_i32[0] = minf(12.0, vector_15.m128_f32[0]);
                            LOW32(buffer_2[value_11++ - 1]) =
                                v_blendvps(vector_16, vector_14, v_cmpltss(vector_15, (Vec128)0xC1400000)).m128_u32[0];
                        }
                        pointer_4 = pointer_5;
                        normalize_vector4_3 = vector_26;
                        build_world_matrix(pointer_5, buffer_2, (uint64 *)&normalize_vector4_3, buffer_1);
                        apply_vehicle_transform_and_speed(pointer_4, pointer_1, buffer_1, pointer_3, &text);
                        return 1;
                    }
                }
            }
        }
    }
    return value_7;
}

// Each frame sets the motion parameters of all remote player peds.
void apply_remote_move_parameters(void) {
    int64 i, ped_motion_component, ped_motion_component_2, player_pose_buffer, value_3, value_5, player_pose_buffer_2;
    char value_1;
    uint64 value_2, j;
    int value_4, value_6;
    float amount_1;
    uint8 *pointer_1;
    char *text_1;
    uint32 *pointer_2;
    uint32 *pointer_3;
    uint32 *pointer_4;
    uint32 *motion_parameter_pointer;
    uint32 buffer_1[40];

    for (i = 0; i != 32; ++i) {
        pointer_1 = &remote_vehicle_records[320 * i];
        if (*(uint64 *)pointer_1 && (char)pointer_1[145] < 0 && (uint32)(online_update_counter - *((uint32 *)pointer_1 + 33)) <= 2 &&
            is_remote_body_still_valid((int64)&remote_vehicle_records[320 * i]) &&
            (ped_motion_component = get_ped_motion_component_13bc89(*(uint64 *)pointer_1)) != 0) {
            ped_motion_component_2 = ped_motion_component;
            text_1 = (char *)&online_players_data_272ee0 + 12 * ((uint32)is_ped_motion_state_kind(*(uint64 *)pointer_1) ^ 1);
            player_pose_buffer = find_player_pose_buffer(pointer_1[12], 0);
            value_1 = 1;
            copy_memory(buffer_1, pointer_1 + 144, sizeof(buffer_1));
            if (player_pose_buffer) {
                if (*((uint32 *)pointer_1 + 78) == (*(uint64 *)GAME_EB99614)) {
                    value_2 = *((uint64 *)pointer_1 + 38);
                    player_pose_buffer_2 = player_pose_buffer;
                    sample_player_pose_at(player_pose_buffer + 7632, value_2, buffer_1);
                    player_pose_buffer = player_pose_buffer_2;
                }
                *((uint64 *)pointer_1 + 38) = AT(uint64, player_pose_buffer, 34784);
                *((uint32 *)pointer_1 + 78) = (*(uint64 *)GAME_EB99614) + 1;
            }
        } else {
            value_1 = 0;
            ped_motion_component_2 = 0;
            text_1 = 0;
            copy_memory(buffer_1, pointer_1 + 144, sizeof(buffer_1));
        }
        value_3 = *(uint64 *)&buffer_1[1];
        value_4 = buffer_1[3];
        amount_1 = (float)((BYTE1(buffer_1[0]) >> 1) & 1);
        value_5 = *(uint64 *)&buffer_1[5];
        value_6 = buffer_1[7];
        if (value_1) {
            pointer_2 = (uint32 *)(text_1 - 16);
            pointer_3 = (uint32 *)&data_241b10;
            for (j = 0; j != 7; ++j) {
                pointer_4 = pointer_2;
                if (j < 4)
                    pointer_4 = pointer_3;
                if (*pointer_4) {
                    motion_parameter_pointer = (uint32 *)find_motion_parameter_pointer(ped_motion_component_2, *pointer_4);
                    if (motion_parameter_pointer)
                        *motion_parameter_pointer = *((uint32 *)&value_3 + j);
                }
                ++pointer_3;
                ++pointer_2;
            }
        }
    }
}

// Returns the timestamp stored in a player's pose buffer.
int64 get_player_pose_time(int64 arg_1) {
    int64 live_player_buffer;

    live_player_buffer = get_live_player_buffer(arg_1);
    if (live_player_buffer)
        return AT(uint64, live_player_buffer, 34784);
    else
        return 0;
}

// Returns a player's pose buffer when current and alive.
int64 get_live_player_buffer(int arg_1) {
    int64 result;

    result = 0;
    if (arg_1) {
        if (motion_device_state) {
            result = find_player_pose_buffer(arg_1, 0);
            if (!result || !*(uint64 *)result || AT(uint32, result, 12) != (*(uint64 *)GAME_EB99614) || AT(float, result, 28) <= 0.0)
                return 0;
        }
    }
    return result;
}

// Finds, or creates, the large pose buffer of a player id.
int64 find_player_pose_buffer(char arg_1, int arg_2) {
    int64 value_1, value_2, i, result, value_4;
    char value_3;
    uint32 *pointer_1;

    value_1 = motion_device_state + 13472;
    value_2 = 0;
    for (i = 0; i != 1191936; i += 37248) {
        value_3 = *(uint8 *)(value_1 + i + 20);
        if (value_3 == arg_1)
            return i + value_1;
        if (!AT(uint64, value_1, i) && (!value_2 || !value_3 && AT(uint8, value_2, 20)))
            value_2 = value_1 + i;
    }
    result = 0;
    if (arg_2 && value_2) {
        value_4 = 9312;
        pointer_1 = (uint32 *)value_2;
        while (value_4) {
            *pointer_1++ = 0;
            --value_4;
        }
        result = value_2;
        AT(uint8, value_2, 20) = arg_1;
    }
    return result;
}

// Returns a player's pose buffer when from this session and alive.
int64 get_current_player_buffer(int arg_1) {
    int64 result;

    result = 0;
    if (arg_1) {
        if (motion_device_state) {
            result = find_player_pose_buffer(arg_1, 0);
            if (!result || AT(uint32, result, 12) != (*(uint64 *)GAME_EB99614) || AT(float, result, 28) <= 0.0)
                return 0;
        }
    }
    return result;
}

// Interpolates or extrapolates a player's position and velocity at a time.
int64 sample_remote_player_motion(int64 arg_1, uint64 arg_2, Vec128 *pointer_1, uint64 arg_3, uint64 arg_4, Vec128 *pointer_2) {
    Vec128 vector_1, vector_2, vector_3, multiply_quaternions_2, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10,
        vector_11, vector_12, vector_13;
    Vec128 vector_14, vector_15, vector_16, vector_17, vector_18, vector_19, vector_20, vector_21, vector_22, vector_23;
    int64 i, value_5, value_6;
    uint64 value_1, value_4, value_7, value_8;
    bool value_2;
    uint32 value_3;
    float amount_1, amount_2, amount_3, amount_4, amount_5, amount_6;
    int128 wide_1;
    uint64 *pointer_3;
    uint64 *newest_snapshot_before;
    uint64 *newest_snapshot_before_2;
    uint64 *newest_snapshot_before_3;
    uint64 *newest_snapshot_before_4;
    uint64 *newest_snapshot_before_5;
    uint64 *newest_snapshot_before_6;
    uint128 *pointer_4;
    Vec128 *pointer_5;
    Vec128 *pointer_6;
    double buffer_1[2];
    char buffer_2[16];
    Vec128 *pointer_7;
    uint64 *newest_snapshot_before_7;
    Vec128 *pointer_8;
    uint64 *newest_snapshot_before_8;

    // Never set in the original either: leftovers of the registers.
    memset_zero(vector_1);
    pointer_8 = pointer_1;
    pointer_7 = pointer_2;
    vector_23.m128_u64[0] = arg_4;
    vector_22.m128_u64[0] = arg_3;
    pointer_3 = 0;
    newest_snapshot_before = ((uint64 * (*)()) find_newest_snapshot_before)(arg_1, 0, arg_2 + 1);
    for (i = 0; i != 27136; i += 3392) {
        value_1 = AT(uint64, arg_1, i);
        if (value_1 > arg_2 && (!pointer_3 || value_1 < *pointer_3))
            pointer_3 = (uint64 *)(arg_1 + i);
    }
    value_2 = pointer_3 != 0 || newest_snapshot_before == 0;
    if (value_2) {
        newest_snapshot_before_2 = newest_snapshot_before;
        newest_snapshot_before_3 = 0;
        newest_snapshot_before = pointer_3;
    } else {
        value_3 = 0;
        newest_snapshot_before_2 = ((uint64 * (*)()) find_newest_snapshot_before)(arg_1, newest_snapshot_before, 0);
        newest_snapshot_before_3 = 0;
        if (newest_snapshot_before_2) {
            newest_snapshot_before_4 = newest_snapshot_before_2;
            newest_snapshot_before_3 = ((uint64 * (*)()) find_newest_snapshot_before)(arg_1, newest_snapshot_before_2, 0);
            newest_snapshot_before_2 = newest_snapshot_before_4;
        }
        if (arg_2 - *newest_snapshot_before > 0x3A980)
            return value_3;
    }
    newest_snapshot_before_8 = newest_snapshot_before_3;
    newest_snapshot_before_5 = newest_snapshot_before_2;
    if (((int64 (*)())can_interpolate_snapshots)(newest_snapshot_before_2, newest_snapshot_before)) {
        value_4 = *newest_snapshot_before_5;
        value_5 = *newest_snapshot_before - *newest_snapshot_before_5;
        if (value_5 < 0)
            amount_1 = (float)(((uint64)value_5 >> 1) | value_5 & 1) + (float)(((uint64)value_5 >> 1) | value_5 & 1);
        else
            amount_1 = (float)value_5;
        vector_2 = (Vec128)0x49742400u;
        newest_snapshot_before_7 = newest_snapshot_before_5;
        vector_2.m128_f32[0] = 1000000.0 / amount_1;
        vector_3 = vector_1;
        vector_3.m128_f32[0] = (float)((float)(int64)(arg_2 - value_4) * 0.000001) * vector_2.m128_f32[0];
        vector_21 = vector_2;
        vector_19 = vector_3;
        ((long (*)())extrapolate_from_snapshot)(newest_snapshot_before_5, &vector_17, &vector_15);
        ((long (*)())extrapolate_from_snapshot)(newest_snapshot_before, &vector_18, buffer_1);
        *(double *)&vector_3.m128_u64[1] = buffer_1[1];
        vector_20 = vector_15;
        *(double *)vector_3.m128_u64 =
            AS(double, ((double (*)())multiply_quaternions)(AS(vec_f4, buffer_1[0]),
                                                            AS(vec_f4, *(double *)v_mulps(vector_15, (Vec128)block_240d20).m128_u64)));
        multiply_quaternions_2 = vector_3;
        if (v_shufps(vector_3, vector_3, 255).m128_f32[0] < 0.0) {
            LOW32(wide_1) = 0x80000000;
            DWORD1(wide_1) = 0x80000000;
            DWORD2(wide_1) = 0x80000000;
            HIGH32(wide_1) = 0x80000000;
            *(uint128 *)&multiply_quaternions_2 ^= wide_1;
        }
        amount_2 = v_shufps(multiply_quaternions_2, multiply_quaternions_2, 255).m128_f32[0];
        vector_4 = vector_17;
        pointer_5 = (Vec128 *)vector_23.m128_u64[0];
        pointer_6 = pointer_7;
        vector_23 = vector_17;
        amount_3 = (float)((float)(1.0 - (float)(amount_2 * amount_2)) *
                           (float)((float)((float)(1.0 - (float)(amount_2 * amount_2)) *
                                           (float)((float)((float)(1.0 - (float)(amount_2 * amount_2)) * 0.044642858) + 0.075000003)) +
                                   0.16666667)) +
                   1.0;
        amount_4 = vector_21.m128_f32[0];
        vector_5.m128_i32[0] = vector_21.m128_i32[0];
        vector_5.m128_i32[1] = vector_21.m128_i32[0];
        vector_5.m128_i32[2] = vector_21.m128_i32[0];
        vector_5.m128_i32[3] = vector_21.m128_i32[0];
        vector_6 = v_subps(vector_18, vector_17);
        *pointer_5 = v_mulps(vector_5, vector_6);
        vector_5.m128_f32[0] = (float)(amount_4 + amount_4) * amount_3;
        vector_5.m128_f32[1] = vector_5.m128_f32[0];
        vector_5.m128_f32[2] = vector_5.m128_f32[0];
        vector_5.m128_f32[3] = vector_5.m128_f32[0];
        vector_7 = vector_19;
        *pointer_6 = v_blendps(v_mulps(multiply_quaternions_2, vector_5), (Vec128)0, 8);
        vector_5.m128_i32[0] = vector_7.m128_i32[0];
        vector_5.m128_i32[1] = vector_7.m128_i32[0];
        vector_5.m128_i32[2] = vector_7.m128_i32[0];
        vector_5.m128_i32[3] = vector_7.m128_i32[0];
        *pointer_8 = v_fmadd213ps(vector_5, vector_6, vector_4);
        vector_5.m128_u64[1] = 0x3F80000000000000LL;
        *(double *)vector_5.m128_u64 =
            ((double (*)())slerp_quaternions)(AS(vec_f4, (Vec128)block_2414b0), AS(vec_f4, multiply_quaternions_2), AS(vec_f4, vector_7));
        *(double *)vector_5.m128_u64 = AS(double, ((double (*)())multiply_quaternions)(AS(vec_f4, *(double *)vector_5.m128_u64),
                                                                                       AS(vec_f4, *(double *)vector_20.m128_u64)));
        *(double *)vector_5.m128_u64 = AS(double, normalize_vector4(AS(vec_f4, *(double *)vector_5.m128_u64)));
        *(Vec128 *)vector_22.m128_u64[0] = vector_5;
        if (!value_2 && can_interpolate_snapshots(newest_snapshot_before_8, newest_snapshot_before_7)) {
            value_6 = *newest_snapshot_before_7 - *newest_snapshot_before_8;
            if ((uint64)value_6 <= 0x1D4C0) {
                value_7 = *newest_snapshot_before;
                if (*newest_snapshot_before - *newest_snapshot_before_7 <= 0x1D4C0) {
                    vector_8 = vector_1;
                    vector_8.m128_f32[0] = (float)value_6;
                    vector_22 = vector_8;
                    extrapolate_from_snapshot(newest_snapshot_before_8, &vector_16, buffer_2);
                    vector_9 = vector_21;
                    vector_9.m128_i32[1] = vector_22.m128_i32[0];
                    vector_10 = v_divps((Vec128)0x497424003F800000uLL, vector_9);
                    vector_11 = v_fnmadd213ps(v_shufps(vector_10, vector_10, 85), v_subps(vector_23, vector_16), *pointer_5);
                    vector_23 = vector_10;
                    vector_8.m128_f32[0] = 2.0 / (float)(vector_10.m128_f32[0] + (float)(1.0 / vector_10.m128_f32[1]));
                    vector_8.m128_f32[1] = vector_8.m128_f32[0];
                    vector_8.m128_f32[2] = vector_8.m128_f32[0];
                    vector_8.m128_f32[3] = vector_8.m128_f32[0];
                    vector_22 = v_blendps(v_mulps(vector_11, vector_8), (Vec128)0, 4);
                    if (dot_product_4d(AS(vec_f4, *(double *)vector_22.m128_u64), AS(vec_f4, *(double *)vector_22.m128_u64)) < 900.0) {
                        value_8 = arg_2 - value_7;
                        if ((int64)(arg_2 - value_7) < 0)
                            amount_5 = (float)((value_8 >> 1) | value_8 & 1) + (float)((value_8 >> 1) | value_8 & 1);
                        else
                            amount_5 = (float)(int64)value_8;
                        amount_6 = amount_5 * 0.000001;
                        vector_12 = vector_22;
                        vector_13.m128_f32[0] = (float)(amount_6 * 0.5) * (float)(amount_6 + vector_23.m128_f32[0]);
                        vector_13.m128_f32[1] = vector_13.m128_f32[0];
                        vector_13.m128_f32[2] = vector_13.m128_f32[0];
                        vector_13.m128_f32[3] = vector_13.m128_f32[0];
                        vector_14.m128_f32[0] = (float)(0.5 / vector_21.m128_f32[0]) + amount_6;
                        *pointer_8 = v_fmadd213ps(vector_13, vector_22, *pointer_8);
                        vector_14.m128_i32[1] = vector_14.m128_i32[0];
                        vector_14.m128_i32[2] = vector_14.m128_i32[0];
                        vector_14.m128_i32[3] = vector_14.m128_i32[0];
                        *pointer_5 = v_fmadd213ps(vector_14, vector_12, *pointer_5);
                    }
                }
            }
        }
        return 1;
    }
    if (newest_snapshot_before_5 != 0 && value_2 &&
            (newest_snapshot_before_6 = newest_snapshot_before_5, (newest_snapshot_before_5[1] & 0x21) != 0) &&
            arg_2 - *newest_snapshot_before_5 < 0x3A980 ||
        (value_3 = 0, newest_snapshot_before) &&
            (newest_snapshot_before_6 = newest_snapshot_before, (newest_snapshot_before[1] & 0x21) != 0)) {
        value_3 = 0;
        if (*newest_snapshot_before_6 - arg_2 < 0x3D091 || *newest_snapshot_before_6 <= arg_2) {
            extrapolate_from_snapshot(newest_snapshot_before_6, pointer_8, vector_22.m128_u64[0]);
            pointer_4 = (uint128 *)vector_23.m128_u64[0];
            *pointer_7 = AS(Vec128, 0u);
            *pointer_4 = 0u;
            return 1;
        }
    }
    return value_3;
}

// Gets the pose snapshot for a time, blending with the next one.
int64 sample_player_pose_at(int64 arg_1, uint64 arg_2, void *pointer_1) {
    int64 i, value_4;
    uint64 value_1, value_3, value_5;
    uint32 value_2;
    float amount_1;
    uint64 *pointer_2;
    uint64 *newest_snapshot_before;

    pointer_2 = 0;
    newest_snapshot_before = find_newest_snapshot_before(arg_1, 0, arg_2 + 1);
    for (i = 0; i != 27136; i += 3392) {
        value_1 = AT(uint64, arg_1, i);
        if (value_1 > arg_2 && (!pointer_2 || value_1 < *pointer_2))
            pointer_2 = (uint64 *)(arg_1 + i);
    }
    value_2 = 0;
    if (newest_snapshot_before) {
        if ((newest_snapshot_before[1] & 0x10) != 0) {
            copy_memory(pointer_1, newest_snapshot_before + 12, 0xA0u);
            value_2 = 1;
            if (pointer_2) {
                value_3 = *newest_snapshot_before;
                value_4 = *pointer_2 - *newest_snapshot_before;
                if ((uint64)value_4 <= 0x927C0) {
                    value_5 = arg_2 - value_3;
                    if ((int64)(arg_2 - value_3) < 0)
                        amount_1 = (float)((value_5 >> 1) | value_5 & 1) + (float)((value_5 >> 1) | value_5 & 1);
                    else
                        amount_1 = (float)(int64)value_5;
                    blend_two_pose_snapshots(newest_snapshot_before, pointer_2, pointer_1, amount_1 / (float)value_4);
                }
            }
        }
    }
    return value_2;
}

// Returns the latest of eight snapshots older than a time.
uint64 *find_newest_snapshot_before(int64 arg_1, uint64 *newest_snapshot_before, uint64 arg_2) {
    int64 i;
    uint64 value_1;
    uint64 *result;

    if (newest_snapshot_before)
        arg_2 = *newest_snapshot_before;
    result = 0;
    for (i = 0; i != 27136; i += 3392) {
        value_1 = AT(uint64, arg_1, i);
        if (value_1 && value_1 < arg_2 && (!result || value_1 > *result))
            result = (uint64 *)(arg_1 + i);
    }
    return result;
}

// Checks that two snapshots are valid and 20 to 600 ms apart.
int64 can_interpolate_snapshots(int64 newest_snapshot_before, int64 newest_snapshot_before_2) {
    int64 result;
    uint64 value_1;

    result = 0;
    if (newest_snapshot_before != 0 && newest_snapshot_before_2 != 0 && (AT(uint8, newest_snapshot_before, 8) & 0x21) != 0 &&
        !(((AT(uint32, newest_snapshot_before_2, 8) & 0x21) == 0) | ((AT(uint32, newest_snapshot_before_2, 8) & 4u) >> 2))) {
        value_1 = *(uint64 *)newest_snapshot_before_2 - *(uint64 *)newest_snapshot_before;
        if (value_1 >= 0x4E20)
            return value_1 < 0x927C1;
    }
    return result;
}

// Predicts position and velocity from one snapshot's motion.
void extrapolate_from_snapshot(int64 newest_snapshot_before, Vec128 *pointer_1, Vec128 *pointer_2) {
    Vec128 vector_1, vector_2;

    vector_1 = AT(Vec128, newest_snapshot_before, 32);
    *(double *)vector_1.m128_u64 =
        AS(double, ((double (*)())multiply_quaternions)(
                       AS(vec_f4, *(double *)vector_1.m128_u64),
                       AS(vec_f4, *(double *)v_mulps(AT(Vec128, newest_snapshot_before, 80), (Vec128)block_240d20).m128_u64)));
    *(double *)vector_1.m128_u64 = AS(double, normalize_vector4(AS(vec_f4, *(double *)vector_1.m128_u64)));
    *pointer_2 = vector_1;
    vector_2 = AT(Vec128, newest_snapshot_before, 16);
    *(double *)vector_1.m128_u64 = AS(
        double, rotate_vector_by_quaternion(AS(vec_f4, *(double *)vector_1.m128_u64), AS(vec_f4, AT(double, newest_snapshot_before, 64))));
    *pointer_1 = v_subps(vector_2, vector_1);
}

// Checks the player's vehicle is valid but has no live pose flag.
int64 is_player_pose_missing(int64 arg_1) {
    int64 live_player_buffer;

    if (!(uint32)read_remote_car_pose(arg_1))
        return 0;
    live_player_buffer = get_live_player_buffer((uint8)arg_1);
    return !live_player_buffer || (AT(uint32, live_player_buffer, 4248) & 1) == 0;
}

// ============================================================================
//  Outfit Records
// ============================================================================

// Counts a removal and releases a remote blip record.
int64 count_and_drop_blip_record(uint32 *pointer_1) {
    remove_or_refresh_blip(pointer_1[1]);
    remove_or_refresh_blip(*pointer_1);
    ++AT(uint32, online_blip_records, 12280);
    return release_remote_blip_record(pointer_1);
}

// Releases a remote player's blip record and clears it.
int64 release_remote_blip_record(uint128 *pointer_1) {
    int64 result;

    result = clear_entity_shared_record((uint32)(((int64)pointer_1 - online_blip_records - 464) / 60) + 232);
    *(uint128 *)((char *)pointer_1 + 28) = 0u;
    *(uint128 *)((char *)pointer_1 + 44) = 0u;
    *pointer_1 = 0u;
    pointer_1[1] = 0u;
    return result;
}

// Cancels a body's pending outfit and releases its loaded one.
int64 release_body_outfit(uint32 *pointer_1) {
    int64 result;

    *((uint8 *)pointer_1 + 13) = 0;
    result = pointer_1[9] - 1;
    if ((uint32)result <= 1) {
        release_outfit_reference((int64)(pointer_1 + 6));
        result = 3 * (uint32)(pointer_1[9] == 2);
        pointer_1[9] = result;
    }
    if (*((uint8 *)pointer_1 + 12)) {
        *((uint8 *)pointer_1 + 12) = 0;
        result = are_outfit_functions_usable();
        if ((uint32)result)
            return release_appearance_request(*pointer_1);
    }
    return result;
}

// Thunk to releasing an outfit reference.
int64 thunk_release_outfit_reference(int64 arg_1) {
    return release_outfit_reference(arg_1);
}

// Drops one reference of a shared outfit entry and frees it at zero.
int64 release_outfit_reference(int64 arg_1) {
    int64 result;

    result = are_outfit_functions_usable();
    if ((uint32)result) {
        result = find_outfit_cache_entry(arg_1, 0);
        if (result) {
            if ((AT(uint32, result, 12))-- == 1)
                return free_cached_outfit_memory((int64 *)arg_1);
        }
    }
    return result;
}

// Finds, or gives a free, entry of the 768 slot outfit cache.
int64 find_outfit_cache_entry(int64 text, int arg_1) {
    int64 value_1, value_2;
    uint64 i;

    value_1 = online_player_bodies + 90928;
    value_2 = 0;
    for (i = 0; i != 768; ++i) {
        if (AT(uint32, value_1, 12)) {
            if (!(uint32)memcmp((uint64 *)value_1, (uint64 *)text, 0xCu))
                break;
        } else if (!value_2) {
            value_2 = value_1;
        }
        value_1 += 16;
    }
    if (!arg_1)
        value_2 = 0;
    if (i < 0x300)
        return value_1;
    return value_2;
}

// Frees the game memory of a cached outfit entry.
int64 free_cached_outfit_memory(int64 *pointer_1) {
    int64 value_1;
    int value_2, value_3;

    value_1 = *pointer_1;
    value_2 = *((uint32 *)pointer_1 + 2);
    value_3 = 0;
    return game_2EEE7D0(&value_1);
}

// Unmarks an appearance request as ours and releases it.
int64 release_appearance_request(int appearance_request) {
    if ((uint16)appearance_request <= 0xFFu &&
        (appearance_request ^ *(uint32 *)((char *)0x14F20LL + 4 * (uint16)appearance_request + online_player_bodies)) == 0xFFFFFFFF)
        *(uint32 *)((char *)0x14F20LL + 4 * (uint16)appearance_request + online_player_bodies) = 0;
    return call_native_with_arguments_11a49b(NATIVE_RELEASE_OUTFIT_COLLECTION, (uint32)appearance_request, 0, 0, 0, 0);
}

// Releases the outfit of a remote player record.
int64 release_player_body_outfit(int64 remote_player_record) {
    return release_body_outfit((uint32 *)(remote_player_record + 252));
}

// Releases the model held for a remote player and clears the slot.
int64 release_player_model_slot(int64 arg_1) {
    int64 result, current_online_player_table, value_1;

    result = find_player_model_slot(arg_1, 0);
    if ((int)result >= 0) {
        current_online_player_table = online_player_table;
        value_1 = 16LL * (uint32)result;
        if (*(uint8 *)(online_player_table + value_1 + 9729)) {
            result = release_model_by_hash(*(uint64 *)(online_player_table + value_1 + 9736));
            current_online_player_table = online_player_table;
        }
        *(uint128 *)(current_online_player_table + value_1 + 9728) = 0u;
    }
    return result;
}

// Clears all 32 remote outfit records.
int64 clear_all_outfit_records(void) {
    int64 i, result;

    for (i = 1808; i != 69392; i += 2112)
        result = clear_player_outfit_record((uint8 *)(i + online_player_bodies));
    return result;
}

// Frees every cached outfit entry and returns the count.
int64 free_all_cached_outfits(void) {
    uint32 value_1;
    int64 i, current_online_player_bodies;

    value_1 = 0;
    for (i = 90928; i != 103216; i += 16) {
        current_online_player_bodies = online_player_bodies;
        if (*(uint32 *)(online_player_bodies + i + 12)) {
            *(uint32 *)(online_player_bodies + i + 12) = 0;
            free_cached_outfit_memory((int64 *)(i + current_online_player_bodies));
            ++value_1;
        }
    }
    return value_1;
}

// Releases one player's outfit references and zeroes the record.
int64 clear_player_outfit_record(uint8 *pointer_1) {
    int64 value_1, result;

    free_player_outfit_entries(pointer_1);
    release_outfit_entry_list((int64)(pointer_1 + 1960));
    release_outfit_entry_list((int64)(pointer_1 + 2036));
    while (pointer_1[542])
        drop_player_outfit_blip(pointer_1, 0);
    if (AT(uint8, online_player_bodies, 856) == *pointer_1)
        AT(uint8, online_player_bodies, 856) = 0;
    value_1 = 528;
    result = 0;
    while (value_1) {
        *(uint32 *)pointer_1 = 0;
        pointer_1 += 4;
        --value_1;
    }
    return result;
}

// Releases the outfit cache entries listed in a record.
uint64 free_player_outfit_entries(int64 arg_1) {
    uint64 i, result;
    int64 *pointer_1;

    pointer_1 = (int64 *)(arg_1 + 1724);
    for (i = 0;; ++i) {
        result = AT(uint8, arg_1, 545);
        if (i >= result)
            break;
        free_cached_outfit_memory(pointer_1);
        pointer_1 = (int64 *)((char *)pointer_1 + 12);
    }
    AT(uint16, arg_1, 545) = 0;
    AT(uint8, arg_1, 547) = 0;
    return result;
}

// Releases the marked entries of a short outfit list.
uint64 release_outfit_entry_list(int64 arg_1) {
    uint64 value_1, result;
    int64 i;
    int value_2;

    value_1 = 0;
    for (i = arg_1;; i += 12) {
        result = AT(uint8, arg_1, 72);
        if (value_1 >= result)
            break;
        value_2 = AT(uint8, arg_1, 73);
        if (_bittest(&value_2, value_1))
            release_outfit_reference(i);
        ++value_1;
    }
    AT(uint16, arg_1, 72) = 0;
    return result;
}

// Probably: removes one handle from a player's short list of held items.
int64 drop_player_outfit_blip(int64 arg_1, int arg_2) {
    uint8 value_1;
    int64 result;

    request_model_asset(*(uint64 *)(arg_1 + 8LL * arg_2 + 1864), 0);
    --AT(uint32, online_player_bodies, 103260);
    value_1 = AT(uint8, arg_1, 542) - 1;
    AT(uint8, arg_1, 542) = value_1;
    result = *(uint64 *)(arg_1 + 8LL * value_1 + 1864);
    *(uint64 *)(arg_1 + 8LL * arg_2 + 1864) = result;
    return result;
}

// Finds or creates a player's outfit record.
uint8 *find_player_outfit_slot(char arg_1, int arg_2) {
    uint64 i;
    uint8 *result;
    char *text_1;
    char *text_2;

    result = (uint8 *)(online_player_bodies + 1808);
    text_1 = 0;
    for (i = 0; arg_1 && i <= 0x1F; ++i) {
        if (*result == arg_1)
            return result;
        text_2 = 0;
        if (!*result)
            text_2 = result;
        if (!text_1)
            text_1 = text_2;
        result += 2112;
    }
    if (arg_2 && text_1)
        *text_1 = arg_1;
    result = 0;
    if (arg_2)
        return text_1;
    return result;
}

// Creates a new appearance request, logging when the game has none left.
int64 create_appearance_request(void) {
    uint32 request_outfit_collection, request_outfit_collection_2;
    int64 current_online_player_bodies, value_4;
    int value_1, value_2, value_3, value_6;
    uint64 value_5;

    request_outfit_collection = call_native_with_arguments_11a49b(NATIVE_REQUEST_OUTFIT_COLLECTION, 0, 0, 0, 0, 0);
    request_outfit_collection_2 = request_outfit_collection;
    if ((request_outfit_collection & 0xFF00) != 0) {
        current_online_player_bodies = online_player_bodies;
        value_1 = AT(uint32, online_player_bodies, 86816);
        value_2 = value_1 + 1;
        AT(uint32, online_player_bodies, 86816) = value_1 + 1;
        if (!value_1 || (uint32)(AT(uint32, current_online_player_bodies, 103264) -
                                 *(uint32 *)((char *)0x15324LL + current_online_player_bodies)) >= 0x2711) {
            value_3 = 0;
            value_4 = GAME_B5065EA;
            value_5 = 0;
            value_6 = 0;
            while (value_5 != 256 && value_5 < (*(uint64 *)GAME_B50656C)) {
                value_3 -= (*(uint8 *)value_4 == 0) - 1;
                value_6 -= (*(uint32 *)((char *)0x14F20LL + 4 * value_5++ + current_online_player_bodies) == 0) - 1;
                value_4 += 128;
            }
            *(uint32 *)((char *)0x15324LL + current_online_player_bodies) = AT(uint32, current_online_player_bodies, 103264);
            write_log_line("rv outfit: the game has NO outfit left: %d of %d taken, %d by us, refused %d times", value_3,
                           (*(uint64 *)GAME_B50656C), value_6, value_2);
        }
    } else {
        *(uint32 *)((char *)0x14F20LL + 4 * (uint16)request_outfit_collection + online_player_bodies) = ~request_outfit_collection;
    }
    return request_outfit_collection_2;
}

// ============================================================================
//  Outfit Copies
// ============================================================================

// Tells whether the game's outfit functions may be used, logging once if not.
int64 are_outfit_functions_usable(void) {
    int64 current_online_player_bodies;
    uint32 value_1;
    int value_2;

    current_online_player_bodies = online_player_bodies;
    value_1 = 0;
    if (online_player_bodies && !AT(uint32, online_player_bodies, 86824)) {
        if ((uint32)is_online_feature_enabled(4)) {
            return 1;
        } else if (!*(uint32 *)((char *)0x14F18LL + current_online_player_bodies)) {
            LOW8(value_2) = is_online_session_ready();
            if (value_2) {
                value_1 = 0;
                *(uint32 *)((char *)0x14F18LL + current_online_player_bodies) = 1;
                write_log_line("rv outfit: off (rvFnOk bit %d is 0: the game's outfit code differs)", 4);
            }
        }
    }
    return value_1;
}

// Once an outfit is loaded, applies it to the ped and records success.
void apply_remote_outfit_step(uint32 *pointer_1, int64 remote_player_record, uint32 remote_player_record_2) {
    uint32 apply_outfit_to_ped_2;
    int64 text, value_1;
    int128 wide_1;
    int value_2;
    int64 buffer_1[4];

    if (*((uint8 *)pointer_1 + 12)) {
        if (*((uint8 *)pointer_1 + 13)) {
            if (remote_player_record_2 - pointer_1[2] < 0x1F41)
                return;
        LABEL_6:
            release_body_outfit(pointer_1);
            return;
        }
        if (remote_player_record_2 - pointer_1[1] >= 0x2711)
            goto LABEL_6;
        if ((uint32)are_outfit_functions_usable()) {
            text = *pointer_1;
            wide_1 = 0u;
            memset(buffer_1, 0, sizeof(buffer_1));
            call_native_guarded(NATIVE_GET_APPEARANCE_OF_OUTFIT_COLLECTION, &text, 1u, buffer_1);
            value_1 = buffer_1[0];
            value_2 = buffer_1[1];
            if ((call_native_with_arguments_11a49b(NATIVE_HAS_OUTFIT_REQUEST_LOADED, buffer_1[0], LOW32(buffer_1[1]), 0, 0, 0) & 1) != 0) {
                apply_outfit_to_ped_2 = apply_outfit_to_ped_11aab8((uint64 *)remote_player_record, &value_1, 0);
                pointer_1[4] = apply_outfit_to_ped_2;
                *((uint8 *)pointer_1 + 14) |= apply_outfit_to_ped_2;
                *((uint8 *)pointer_1 + 13) = 1;
                pointer_1[2] = remote_player_record_2;
            }
        }
    }
}

// Applies an appearance request to a ped when outfit functions are usable.
int64 apply_outfit_to_ped_11aab8(uint64 *remote_player_record, int64 arg_1, int arg_2) {
    if ((uint32)are_outfit_functions_usable())
        return call_native_with_arguments_11a49b(NATIVE_APPLY_INVENTORY_ITEM_TO_PED, *remote_player_record, remote_player_record[1],
                                                 *(uint64 *)arg_1, AT(uint32, arg_1, 8), (uint32)arg_2) &
               1;
    else
        return 0;
}

// Computes a rotating xor checksum of item pairs.
int64 compute_outfit_checksum(int64 text, int outfit_piece_words) {
    int64 result, value_1, value_2;
    int value_3;
    uint32 value_4;

    result = (uint32)outfit_piece_words;
    value_1 = 0;
    value_2 = outfit_piece_words & (uint32) ~(outfit_piece_words >> 31);
    while (value_2 != value_1) {
        value_3 = *(uint32 *)(text + 8 * value_1) ^ __ROR4__(result, 27);
        value_4 = __ROR4__(*(uint32 *)(text + 8 * value_1++ + 4), 19);
        result = value_3 ^ value_4;
    }
    return result;
}

// Splits off a trailing tagged tint block from an item list.
int64 parse_outfit_tail_block(int64 text, int outfit_piece_words, int *pointer_1, uint32 *pointer_2, int64 text_2) {
    int64 i, result, value_2, j;
    int value_1, value_3;
    int128 wide_1, wide_2;
    int *pointer_3;

    pointer_3 = (int *)(text + 24);
    for (i = 0;; --i) {
        if (-(int64)(outfit_piece_words & (uint32) ~(outfit_piece_words >> 31)) == i) {
            result = 0;
            value_1 = 0;
            *pointer_1 = outfit_piece_words;
            goto LABEL_11;
        }
        result = (uint32) * (pointer_3 - 5);
        if (*(pointer_3 - 6) == 1381388081 && (uint32)(result - 1) < 6 &&
            outfit_piece_words + (uint32)i - ((uint32)(3 * result + 1) >> 1) == 2)
            break;
        pointer_3 += 2;
    }
    wide_1 = (uint32) * (pointer_3 - 4);
    value_2 = -i;
    for (j = 0; 12LL * (uint32)result != j; j += 12) {
        AT(uint32, text_2, j) = *(pointer_3 - 2);
        *(uint32 *)(text_2 + j + 4) = *(pointer_3 - 1);
        value_3 = *pointer_3;
        pointer_3 += 3;
        *(uint32 *)(text_2 + j + 8) = value_3;
    }
    LOW32(wide_2) = 0x7FFFFFFF;
    DWORD1(wide_2) = 0x7FFFFFFF;
    DWORD2(wide_2) = 0x7FFFFFFF;
    HIGH32(wide_2) = 0x7FFFFFFF;
    *pointer_1 = value_2;
    value_1 = v_cmpltss((Vec128)(wide_1 & wide_2), (Vec128)0x41200000u).m128_u32[0] & wide_1;
LABEL_11:
    *pointer_2 = value_1;
    return result;
}

// Appends a tagged tint block after an item list.
int64 append_tint_block_to_items(int64 text, int arg_1, int64 text_2, int arg_2, int64 arg_3, float amount_1) {
    int64 value_1, value_2, i, value_4, j;
    int value_3;
    uint64 k;
    uint32 buffer_1[26];

    if (arg_2 <= 0) {
        value_3 = 0;
    } else {
        value_1 = 6;
        buffer_1[0] = 1381388081;
        if ((uint32)arg_2 < 6)
            value_1 = (uint32)arg_2;
        buffer_1[1] = value_1;
        *(float *)&buffer_1[2] = amount_1;
        buffer_1[3] = 0;
        value_2 = 3 * value_1;
        for (i = 0; value_2 != i; i += 3) {
            *(uint64 *)&buffer_1[i + 4] = *(uint64 *)(text_2 + 4 * i);
            buffer_1[i + 6] = *(uint32 *)(text_2 + 4 * i + 8);
        }
        value_3 = i + 4;
        if ((((uint8)i + 4) & 1) != 0) {
            buffer_1[i + 4] = 0;
            value_3 = i + 5;
        }
    }
    value_4 = (uint32)(64 - value_3 / 2);
    if (arg_1 < (int)value_4)
        value_4 = (uint32)arg_1;
    for (j = 0; value_4 != j; ++j) {
        *(uint32 *)(arg_3 + 8 * j) = *(uint32 *)(text + 8 * j);
        *(uint32 *)(arg_3 + 8 * j + 4) = *(uint32 *)(text + 8 * j + 4);
    }
    for (k = 0; k < value_3; k += 2LL)
        *(uint64 *)(arg_3 + 8LL * (int)value_4 + 4 * k) = *(uint64 *)&buffer_1[k];
    return (uint32)(value_3 / 2 + value_4);
}

// Probably: asks the game to load an appearance request.
int64 start_outfit_streaming(int arg_1) {
    return game_6048470(arg_1, 6, 0.0) & 1;
}

// Creates a ped with a prepared outfit and returns it. Careful: this C does not know where the original gets edx
// from; the ELF uses the exact code.
int64 spawn_outfitted_ped_copy(int64 entity_model_hash, int64 text, int64 text_2, double amount_1) {
    int64 value_1, value_2, value_3, explosion, explosion_2, text_3, value_6, text_4;
    int item_table_index, value_4, value_5, value_7, value_8, value_9;
    Vec256 game_global_pointer, vector_1;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    value_3 = 0;
    memset(&vector_1.m256_f32[2], 0, 24);
    ((void (*)())sin_cos_approx)(&text_3, (char *)&text_3 + 4, text_2, amount_1, 0.0, value_1, value_2, value_3, 0, 0, 0, 0, 0, 0, 0, 0, 0,
                                 0, 0);
    value_9 = 0;
    text_4 = 0;
    value_4 = HIGH32(text_3);
    value_5 = text_3;
    *(uint64 *)vector_1.m256_f32 = text_3 ^ 0x80000000LL;
    vector_1.m256_f32[6] = 1.0;
    if (!(uint32)prepare_saved_outfit_handle(entity_model_hash, &text_4) && (uint32)is_online_feature_enabled(4)) {
        text_4 = game_2EC0430(entity_model_hash, 0);
    }
    value_6 = text_4;
    value_7 = value_9;
    value_8 = 0;
    item_table_index = find_item_table_index(entity_model_hash);
    if (!item_table_index)
        return 0;
    explosion = create_explosion(item_table_index, text, &game_global_pointer, &value_6);
    if (!explosion)
        return 0;
    explosion_2 = explosion;
    get_entity_script_handle(explosion, text_2);
    return explosion_2;
}

// Searches the game's lists for a usable ped model hash.
int64 find_loaded_ped_model(int arg_1) {
    int64 value_1, value_2, i, loaded_ped_model, value_4;
    uint32 value_3;

    if ((*(uint64 *)GAME_E961804) <= 0xFFFFFu) {
        value_1 = 0;
        value_4 = (*(uint64 *)GAME_E961804);
        while (value_1 != value_4) {
            value_2 = *(uint64 *)(88 * value_1 + GAME_E961810);
            value_3 = *(uint32 *)(88 * value_1 + GAME_E96180C);
            if ((uint32)is_valid_pointer(value_2) != 0 && value_3 < 0x10000) {
                for (i = 0; value_3 != i; ++i) {
                    loaded_ped_model = *(uint64 *)(value_2 + 8 * i);
                    if (arg_1 == (uint32)loaded_ped_model && (uint32)is_usable_ped_model(loaded_ped_model))
                        return *(uint64 *)(value_2 + 8 * i);
                }
            }
            ++value_1;
        }
    }
    return 0;
}

// Tells whether a model hash is a valid human ped model.
int64 is_usable_ped_model(int64 loaded_ped_model) {
    uint32 item_table_index, value_1;
    int64 game_global_pointer, value_2;

    if (loaded_ped_model)
        item_table_index = find_item_table_index(loaded_ped_model);
    else
        item_table_index = 0;
    game_global_pointer = read_game_global_pointer(GAME_EB58058);
    value_1 = 0;
    if (item_table_index != 0 && game_global_pointer != 0)
        value_2 = *(uint64 *)(game_global_pointer + item_table_index * (uint64)(*(uint64 *)GAME_EB58060));
    else
        value_2 = 0;
    if ((uint32)is_valid_pointer(value_2) && (AT(uint8, value_2, 153) & 7) == 6)
        return (uint32)is_model_allowed(loaded_ped_model) ^ 1;
    return value_1;
}

// Looks up a metaped outfit and checks its handle. Careful: this C does not know where the original gets edx
// from; the ELF uses the exact code.
int64 prepare_saved_outfit_handle(int64 entity_model_hash, int64 text) {

    if (!(uint32)are_outfit_functions_usable())
        return 0;
    *(uint64 *)text = game_2EC0430(entity_model_hash, 0);
    return is_outfit_handle_type_four((uint32 *)text);
}

// Calls a script function applying an outfit handle when allowed.
int64 apply_outfit_handle_to_ped(int64 text) {
    if ((uint32)are_outfit_functions_usable())
        return call_native_with_arguments_11a49b(NATIVE_HAS_OUTFIT_REQUEST_LOADED, *(uint64 *)text, AT(uint32, text, 8), 0, 0, 0) & 1;
    else
        return 0;
}

// Tests whether a handle is of kind 4.
int64 is_outfit_handle_type_four(uint32 *pointer_1) {
    int64 result;

    result = 0;
    if (*pointer_1) {
        if (pointer_1[2] >= 0xFF000000)
            return (pointer_1[2] & 0xF) == 4;
    }
    return result;
}

// Requests an outfit with a limit of 200.
int64 request_outfit_default_limit(int64 text) {
    return request_outfit_from_cache((int64 *)text, 200);
}

// Takes an outfit from the cache or loads it within the game's limit.
int64 request_outfit_from_cache(int64 *pointer_1, int arg_1) {
    uint32 value_1, value_6;
    int64 outfit_cache_entry, outfit_cache_entry_2, game_global_pointer, value_3, value_4, value_5, i, value_10;
    int value_2, is_valid, value_7, value_8, value_9, value_11, value_12;
    Vec256 vector_1;

    // Never set in the original either: leftovers of the registers.
    value_3 = 0;
    value_4 = 0;
    value_5 = 0;
    value_1 = 0;
    if ((uint32)are_outfit_functions_usable()) {
        outfit_cache_entry = find_outfit_cache_entry(pointer_1, 1);
        if (outfit_cache_entry) {
            outfit_cache_entry_2 = outfit_cache_entry;
            value_2 = AT(uint32, outfit_cache_entry, 12);
            if (value_2) {
            LABEL_4:
                value_1 = 1;
                AT(uint32, outfit_cache_entry_2, 8) = *((uint32 *)pointer_1 + 2);
                *(uint64 *)outfit_cache_entry_2 = *pointer_1;
                AT(uint32, outfit_cache_entry_2, 12) = value_2 + 1;
                return value_1;
            }
            game_global_pointer = read_game_global_pointer(GAME_B50C580);
            is_valid = is_valid_pointer(game_global_pointer);
            value_6 = 0;
            if (is_valid) {
                value_7 = 0;
                if (AT(uint32, game_global_pointer, 12)) {
                    value_7 = AT(uint32, game_global_pointer, 16);
                    value_6 = AT(uint32, game_global_pointer, 12);
                }
            } else {
                value_7 = 0;
            }
            if (value_7 + arg_1 <= value_6) {
                memset(&vector_1, 0, sizeof(vector_1));
                value_10 = *pointer_1;
                value_11 = *((uint32 *)pointer_1 + 2);
                value_12 = 0;
                if (game_1D07E80(&value_10, 6, &online_players_data_2ea950, value_3, value_4, value_5, 0.0, 0, 0, 0,
                                 LOW32(vector_1.m256_f32[6]), 0, 0, 0, LOW32(vector_1.m256_f32[6]))) {
                    value_2 = AT(uint32, outfit_cache_entry_2, 12);
                    goto LABEL_4;
                }
            } else {
                value_8 = AT(uint32, online_player_bodies, 85788);
                if (!value_8 || AT(uint32, online_player_bodies, 103264) - value_8 >= 0) {
                    value_9 = 0;
                    for (i = 0; i != 12288; i += 16)
                        value_9 -= (*(uint32 *)(online_player_bodies + i + 90940) == 0) - 1;
                    value_1 = 0;
                    AT(uint32, online_player_bodies, 85788) = (AT(uint32, online_player_bodies, 103264) | 1) + 10000;
                    write_log_line("rv outfit: the game has %d of %d outfits loaded (%d for us): we load no more", value_7, value_6,
                                   value_9);
                    return value_1;
                }
            }
            return 0;
        }
    }
    return value_1;
}

// Builds an appearance request from received items and applies it.
int64 dress_copy_with_items(int64 arg_1, int64 text, int outfit_piece_words, int remote_player_record) {
    int64 result, value_4, value_5, value_8, value_9, value_10, value_12;
    uint32 value_1, value_2, value_13;
    int outfit_tail_block, value_3, value_6, value_11, outfit_tail_block_2;
    int value_7;
    float amount_1;
    uint8 *pointer_1;
    uint32 *pointer_2;
    uint8 buffer_1[80];
    uint64 buffer_2[9];

    release_body_outfit((uint32 *)arg_1);
    result = are_outfit_functions_usable();
    if ((uint32)result) {
        result = create_appearance_request();
        value_1 = result;
        if ((uint16)result != 0xFFFF) {
            *(uint32 *)arg_1 = result;
            AT(uint32, arg_1, 4) = remote_player_record;
            pointer_1 = buffer_1;
            value_12 = arg_1;
            AT(uint8, arg_1, 12) = 1;
            outfit_tail_block = parse_outfit_tail_block(text, outfit_piece_words, &value_11, &amount_1, buffer_1);
            value_2 = value_1;
            value_3 = value_11;
            outfit_tail_block_2 = outfit_tail_block;
            preload_outfit_item_assets(text, value_11);
            value_13 = value_2;
            value_4 = value_2;
            value_5 = 0;
            value_6 = value_3 & ~(value_3 >> 31);
            while (value_6 != value_5) {
                if ((call_native_with_arguments_11a49b(NATIVE_INSERT_OUTFIT_COLLECTION_ITEM, value_4, *(uint64 *)(text + 8 * value_5), 0, 0,
                                                       0) &
                     1) == 0)
                    ++AT(uint32, online_player_bodies, 103220);
                ++value_5;
            }
            pointer_2 = (uint32 *)value_12;
            if (outfit_tail_block_2) {
                value_7 = 0;
                value_8 = outfit_tail_block_2 & (uint32) ~(outfit_tail_block_2 >> 31);
                while (value_8-- != 0) {
                    if ((uint32)apply_outfit_if_valid(pointer_1)) {
                        value_9 = value_7;
                        value_10 = *(uint64 *)pointer_1;
                        ++value_7;
                        value_9 *= 12;
                        *(uint32 *)((char *)&buffer_2[1] + value_9) = *((uint32 *)pointer_1 + 2);
                        *(uint64 *)((char *)buffer_2 + value_9) = value_10;
                    }
                    pointer_1 += 12;
                }
                if (value_7)
                    set_request_tint_array(value_13, buffer_2, value_7, 1, amount_1);
            }
            result = start_outfit_streaming(value_13);
            if (!(uint32)result)
                return release_body_outfit(pointer_2);
        }
    }
    return result;
}

// Loads the assets of new outfit items once each.
char preload_outfit_item_assets(int64 arg_1, int arg_2) {
    int is_online_feature_enabled_2, value_4, value_5;
    int64 i, value_1, value_2, value_3, value_6, value_7, value_8, value_9, value_10, current_online_player_bodies, value_13, value_14,
        value_15;
    uint32 value_11;
    uint64 value_12;
    char *text_1;
    char *text_2;

    is_online_feature_enabled_2 = is_online_feature_enabled(5);
    if (is_online_feature_enabled_2) {
        LOW8(is_online_feature_enabled_2) = 1;
        for (i = 0; i < arg_2 && (is_online_feature_enabled_2 & 1) != 0; ++i)
            LOW8(is_online_feature_enabled_2) = is_item_already_loaded(*(uint64 *)(arg_1 + 8 * i), 0);
        if ((is_online_feature_enabled_2 & 1) == 0) {
            game_401050(GAME_B4F8B50);
            value_1 = 0;
            value_2 = arg_2 & (uint32) ~(arg_2 >> 31);
            value_14 = (uint32)value_2;
            while (1) {
                if (value_1 == value_2) {
                    LOW8(is_online_feature_enabled_2) = game_401000(GAME_B4F8B50);
                    return is_online_feature_enabled_2;
                }
                value_3 = *(uint64 *)(arg_1 + 8 * value_1);
                if (!(uint32)is_item_already_loaded(value_3, 0))
                    break;
            LABEL_33:
                ++value_1;
            }
            value_13 = value_3;
            value_4 = *(uint32 *)(arg_1 + 8 * value_1);
            value_5 = *(uint32 *)(arg_1 + 8 * value_1 + 4);
            value_6 = (*(uint64 *)GAME_E95FB00);
            if ((uint32)is_valid_pointer((*(uint64 *)GAME_E95FB00)))
                value_7 = game_8F074D0(value_6, value_4, value_5, 0);
            else
                value_7 = 0;
            if (!(uint32)is_valid_pointer(value_7)) {
            LABEL_32:
                is_item_already_loaded(value_13, 1);
                value_2 = value_14;
                goto LABEL_33;
            }
            value_8 = AT(uint64, value_7, 8);
            text_1 = (char *)(*(uint64 *)GAME_B50C578);
            value_9 = (*(uint64 *)GAME_B50C574);
            if ((*(uint64 *)GAME_B50C578)) {
                value_10 = 0;
                while ((*(uint64 *)GAME_B50C574) != value_10) {
                    if (*(uint64 *)((*(uint64 *)GAME_B50C578) + 8 * value_10++) == value_8)
                        goto LABEL_31;
                }
            }
            if ((*(uint64 *)GAME_B50C574) != (*(uint64 *)GAME_B50C570))
                goto LABEL_29;
            value_11 = 2;
            if ((*(uint64 *)GAME_B50C574) >= 3u)
                value_11 = (*(uint64 *)GAME_B50C574);
            value_15 = (*(uint64 *)GAME_B50C574) + (value_11 >> 1);
            text_2 = (char *)game_9D0100(8 * value_15, 8);
            if (!(uint32)is_valid_pointer(text_2))
                goto LABEL_31;
            if (text_1 == 0 || value_9 == 0) {
                if (!text_1) {
                LABEL_28:
                    text_1 = text_2;
                    (*(uint64 *)GAME_B50C578) = text_2;
                    (*(uint64 *)GAME_B50C570) = value_15;
                LABEL_29:
                    *(uint64 *)&text_1[8 * value_9] = value_8;
                    (*(uint64 *)GAME_B50C574) = value_9 + 1;
                    current_online_player_bodies = online_player_bodies;
                    ++*(uint32 *)((char *)0x19338LL + online_player_bodies);
                    value_12 = AT(uint32, current_online_player_bodies, 85780);
                    if (value_12 <= 0x1FF) {
                        AT(uint32, current_online_player_bodies, 85780) = value_12 + 1;
                        *(uint64 *)(current_online_player_bodies + 8 * value_12 + 86832) = value_8;
                    }
                LABEL_31:
                    ++AT(uint32, online_player_bodies, 103228);
                    goto LABEL_32;
                }
            } else {
                memcpy(text_2, text_1, 8 * value_9);
            }
            game_7A4CA0(text_1);
            goto LABEL_28;
        }
    }
    return is_online_feature_enabled_2;
}

// Applies an outfit handle if it is valid.
int64 apply_outfit_if_valid(int64 text) {
    if (is_valid_outfit_handle((uint32 *)text))
        return apply_outfit_handle_to_ped(text);
    else
        return 0;
}

// Replaces the tint array of an appearance request with a new copy.
char set_request_tint_array(uint32 arg_1, int64 arg_2, uint32 arg_3, int arg_4, float amount_1) {
    char result;
    int64 appearance_request_record, appearance_request_record_2, value_1, i, value_2;

    result = arg_4 == 0;
    if (arg_4 != 0 && arg_3 < 7) {
        game_401050(GAME_B4F8B50);
        appearance_request_record = get_appearance_request_record(arg_1);
        if (appearance_request_record) {
            appearance_request_record_2 = appearance_request_record;
            if (AT(uint8, appearance_request_record, 123) == 1 && !AT(uint8, appearance_request_record, 125)) {
                value_1 = game_9D0100(12 * arg_3, 4);
                if ((uint32)is_valid_pointer(value_1)) {
                    for (i = 0; 12LL * arg_3 != i; i += 12) {
                        AT(uint32, value_1, i) = AT(uint32, arg_2, i);
                        *(uint32 *)(value_1 + i + 4) = *(uint32 *)(arg_2 + i + 4);
                        *(uint32 *)(value_1 + i + 8) = *(uint32 *)(arg_2 + i + 8);
                    }
                    value_2 = AT(uint64, appearance_request_record_2, 112);
                    AT(uint64, appearance_request_record_2, 112) = value_1;
                    AT(uint32, appearance_request_record_2, 104) = arg_3;
                    AT(uint32, appearance_request_record_2, 108) = arg_3;
                    AT(float, appearance_request_record_2, 92) = amount_1;
                    if ((uint32)is_valid_pointer(value_2))
                        game_7A4CA0(value_2);
                    ++AT(uint32, online_player_bodies, 103232);
                }
            }
        }
        return game_401000(GAME_B4F8B50);
    }
    return result;
}

// Checks, and optionally adds, an item in a 2048 slot hash set.
int64 is_item_already_loaded(int64 arg_1, int arg_2) {
    int64 result, current_online_player_bodies, value_2, value_3;
    int value_1;
    uint64 i;
    uint32 value_4;

    result = 0;
    if (arg_1) {
        current_online_player_bodies = online_player_bodies;
        value_1 = 2048;
        for (i = (0x9E3779B97F4A7C15LL * arg_1) >> 53; value_1-- != 0; LOW32(i) = ((uint16)i + 1) & 0x7FF) {
            value_2 = (uint32)i;
            value_3 = *(uint64 *)(online_player_bodies + 8LL * (uint32)i + 69392);
            if (value_3 == arg_1)
                return 1;
            if (!value_3) {
                if (arg_2) {
                    value_4 = *(uint32 *)((char *)0x14F10LL + online_player_bodies);
                    if (value_4 <= 0x6FF) {
                        *(uint64 *)(online_player_bodies + 8 * value_2 + 69392) = arg_1;
                        *(uint32 *)((char *)0x14F10LL + current_online_player_bodies) = value_4 + 1;
                    }
                }
                return result;
            }
        }
    }
    return result;
}

// Tells whether an outfit handle is of an accepted kind.
int64 is_valid_outfit_handle(uint32 *pointer_1) {
    int64 result;

    if (is_outfit_handle_type_four(pointer_1))
        return 1;
    result = 0;
    if (*pointer_1) {
        if (pointer_1[2] >= 0xFF000000)
            return (pointer_1[2] & 0xF) == 1;
    }
    return result;
}

// Computes a checksum of a ped's worn items. Careful: this C does not know where the original gets rax from; the
// ELF uses the exact code.
int64 compute_own_outfit_checksum(int64 remote_player_record) {
    int64 value_1, value_2, result, value_3, text;
    int ped_items_to_buffer, value_4;
    uint32 value_5;

    ped_items_to_buffer = read_ped_items_to_buffer(remote_player_record, &text);
    value_1 = 0;
    value_2 = ped_items_to_buffer & (uint32) ~(ped_items_to_buffer >> 31);
    result = 0;
    value_3 = 16 * value_2;
    while (value_3 != value_1) {
        value_4 = AT(uint32, text, value_1) ^ __ROR4__(result, 27);
        value_5 = __ROR4__(*(uint32 *)(text + value_1 + 4), 19);
        value_1 += 16;
        result = value_4 ^ value_5;
    }
    return result;
}

// ============================================================================
//  Ped Checks
// ============================================================================

// Returns where a bone's data lies in the pose message.
int64 get_bone_bit_offset(int arg_1, int arg_2) {
    int value_1;

    value_1 = 24 * arg_1 + 42;
    if ((arg_2 & 4) != 0)
        value_1 = 24 * arg_1 + 66;
    return ((arg_2 << 28 >> 31) & 0x7Bu) + value_1;
}

// Probably: checks whether an entity is among the items of a remote player.
int64 is_entity_in_remote_attachments(int64 arg_1) {
    int64 current_remote_attachment_table, value_1, value_4;
    uint64 value_2, value_3;

    current_remote_attachment_table = remote_attachment_table;
    value_1 = 1256;
    value_2 = 0;
LABEL_2:
    if (!current_remote_attachment_table || value_2 > 0x1F)
        return 0;
    value_3 = 0;
    value_4 = value_1;
    while (1) {
        if (!*(uint8 *)(current_remote_attachment_table + 1640 * value_2) || value_3 > 4) {
            ++value_2;
            value_1 = value_4 + 1640;
            goto LABEL_2;
        }
        if (*(uint8 *)(current_remote_attachment_table + value_1 + 52) == 2)
            break;
    LABEL_10:
        ++value_3;
        value_1 += 56;
    }
    if (get_entity_from_handle((uint64 *)(value_1 + current_remote_attachment_table)) != arg_1) {
        current_remote_attachment_table = remote_attachment_table;
        goto LABEL_10;
    }
    return 1;
}

// Computes a double precision world position from sector and local coordinates.
void get_entity_world_position(int64 ped_network_object, Vec128 *pointer_1) {
    Vec128 vector_1;

    vector_1.m128d_f64[0] = 32.0;
    vector_1.m128d_f64[1] = 32.0;
    *pointer_1 = v_fmadd213pd(vector_1, v_cvtdq2pd((Vec128)v_pmovsxwd((Vec128)AT(uint32, ped_network_object, 124))),
                              v_cvtps2pd((Vec128)AT(uint64, ped_network_object, 112)));
    pointer_1[1].m128d_f64[0] = AT(float, ped_network_object, 120);
}

// Tells whether an entity's model is a human ped type.
int64 is_human_ped(int64 arg_1) {
    uint32 value_1;
    int64 value_2;

    value_1 = 0;
    if (arg_1)
        value_2 = AT(uint64, arg_1, 32);
    else
        value_2 = 0;
    if ((uint32)is_valid_pointer(value_2))
        return (AT(uint32, value_2, 612) == 0) | (uint8)(AT(uint32, value_2, 612) == -156825994);
    return value_1;
}

// Checks that a remote player record still has its own live body.
int64 is_remote_body_valid(int64 remote_player_record, int64 game_global_pointer) {
    uint32 value_1;
    uint64 value_2;
    uint32 buffer_1[5];

    buffer_1[0] = 0;
    value_1 = 0;
    if (AT(uint8, remote_player_record, 29)) {
        value_2 = AT(uint64, remote_player_record, 16);
        if (value_2) {
            if (value_2 != game_global_pointer && (uint32)get_pool_handle_of_pointer(GAME_E0ECE80, value_2, buffer_1))
                return buffer_1[0] == AT(uint32, remote_player_record, 24);
        }
    }
    return value_1;
}

// Clears a config flag and restores a remote ped's relationship group.
int64 restore_ped_relationship_group(int64 arg_1, uint64 *pointer_1) {
    int64 result, value_1, value_2, value_4;
    uint32 value_3;
    bool value_5;
    uint64 buffer_1[4];
    int128 buffer_2[3];

    result = get_remote_player_ped(arg_1);
    if (result) {
        result = get_remote_player_handle((uint8)arg_1, buffer_2);
        value_1 = *(uint64 *)&buffer_2[0];
        if (*(uint64 *)&buffer_2[0] == *pointer_1) {
            value_2 = *((uint64 *)&buffer_2[0] + 1);
            if (*((uint64 *)&buffer_2[0] + 1) == pointer_1[1]) {
                value_3 = 0;
                set_ped_config_flag(buffer_2, 0xC1u, 0);
                value_4 = 0;
                while (value_4 != 512) {
                    value_5 = *(uint8 *)(online_local_packet + value_4 + 7232) == (uint8)arg_1;
                    value_4 += 16;
                    if (value_5) {
                        value_3 = AT(uint32, online_local_packet, 8256);
                        break;
                    }
                }
                result = value_3;
                buffer_1[0] = value_1;
                buffer_1[1] = value_2;
                buffer_1[2] = value_3;
                if (value_3)
                    return call_native_no_result_buffer(NATIVE_SET_PED_RELATIONSHIP_GROUP_HASH, buffer_1, 3);
            }
        }
    }
    return result;
}

// Turns a ped's targeting focus off or back and logs it.
int64 toggle_ped_focus_rules(int128 *pointer_1, int arg_1, int arg_2) {
    int64 entity, entity_2, value_1, value_2, value_3, result, i, value_4, value_5, value_9, value_10;
    bool protagonist_index, protagonist_index_2, value_6;
    char value_7;
    int value_8, value_11, value_12;
    int128 wide_1;
    int128 *pointer_2;

    value_12 = arg_2;
    value_11 = arg_1;
    pointer_2 = pointer_1;
    entity = get_entity_from_handle(pointer_1);
    if (!entity)
        return 0;
    entity_2 = entity;
    value_1 = game_9856F0(AT(uint32, entity, 156));
    value_2 = AT(uint64, entity_2, 32);
    value_3 = value_1;
    if ((uint32)is_valid_pointer(value_2))
        protagonist_index = (int)get_protagonist_index(value_2) >= 0;
    else
        protagonist_index = 0;
    result = 1;
    if (value_3) {
        for (i = 0;; ++i) {
            if (i == 2)
                return 1;
            value_4 = *(uint64 *)(value_3 + 8 * i + 112);
            if (value_4 && AT(uint32, value_4, 120) == 2) {
                value_5 = *((uint64 *)&ped_focus_rule_state + 1);
                protagonist_index_2 = protagonist_index;
                value_6 = value_4 == (uint64)ped_focus_rule_state || value_4 == *((uint64 *)&ped_focus_rule_state + 1);
                if (value_6)
                    protagonist_index_2 = protagonist_index || int_2e9ae0 != 0;
                value_7 = AT(uint8, value_4, 185);
                value_8 = value_7 & 1;
                if (!value_11) {
                    if (!value_12 || (uint8)value_8)
                        continue;
                    value_8 = 2 * protagonist_index_2;
                }
                if (value_8 == 2) {
                    AT(uint8, value_4, 185) = value_7 | 1;
                    ++online_players_int_2e9a88;
                    write_log_line("rv: rules: focus back (ped %x slot %d)", *(uint64 *)pointer_2, (uint32)i);
                } else if (value_8 == 1) {
                    if ((value_7 & 2) != 0) {
                        wide_1 = *pointer_2;
                        value_9 = i;
                        value_10 = 1;
                        call_native_no_result_buffer(NATIVE_SPECIAL_ABILITY_DEACTIVATE, &wide_1, 4);
                        value_7 = AT(uint8, value_4, 185);
                        value_5 = *((uint64 *)&ped_focus_rule_state + 1);
                    }
                    AT(uint8, value_4, 185) = value_7 & 0xFE;
                    if (!protagonist_index && !value_6 && !value_5)
                        *((uint64 *)&ped_focus_rule_state + ((uint64)ped_focus_rule_state != 0)) = value_4;
                    ++online_players_int_2e9a84;
                    write_log_line("rv: rules: focus off (ped %x slot %d)", *(uint64 *)pointer_2, (uint32)i);
                }
            }
        }
    }
    return result;
}

// Runs an entity test if the entity is not null.
int64 is_entity_script_protected(int64 vehicle_pool_entity) {
    if (vehicle_pool_entity)
        return is_entity_remote_player_body(vehicle_pool_entity);
    else
        return 0;
}

// Tells whether a ped has one component type.
int64 has_ped_special_component(int64 entity) {
    return get_entity_component_checked(GAME_CODE_985520, entity) != 0;
}

// Merges a ped's look into an appearance request.
int64 merge_ped_look_into_request(uint64 *pointer_1, int appearance_request) {
    return call_native_with_arguments_11a49b(NATIVE_COPY_PED_OUTFIT_TO_COLLECTION, *pointer_1, pointer_1[1], (uint32)appearance_request, 0,
                                             0) &
           1;
}

// Returns the other ped linked to a ped by its component 45.
int64 get_carried_or_linked_ped(int64 typed_pool_entry) {
    int64 entity_extension, value_1, value_2, value_3, value_4, value_6;
    uint32 value_5;
    uint64 i;
    int value_7;

    if ((uint32)is_entity_vehicle(typed_pool_entry))
        entity_extension = get_entity_extension(typed_pool_entry, 0x2Du);
    else
        entity_extension = 0;
    if (!(uint32)is_valid_pointer(entity_extension)) {
        value_1 = 0;
        goto LABEL_8;
    }
    value_1 = AT(uint64, entity_extension, 136);
    if ((AT(uint8, entity_extension, 289) & 4) == 0) {
    LABEL_8:
        value_2 = 0;
        goto LABEL_9;
    }
    value_2 = AT(uint64, entity_extension, 216);
LABEL_9:
    if (!(uint32)is_valid_pointer(value_1) || (value_3 = AT(uint64, value_1, 264)) == 0) {
        if ((uint32)is_valid_pointer(value_2)) {
            value_4 = AT(uint64, value_2, 456);
            value_3 = 0;
            goto LABEL_15;
        }
        value_3 = 0;
    }
    value_4 = 0;
LABEL_15:
    if ((uint32)is_valid_pointer(value_4))
        value_5 = AT(uint32, value_2, 452);
    else
        value_5 = 0;
    value_6 = 0;
    for (i = 0; value_5 <= 8 && i < value_5 && !value_3; ++i) {
        value_7 = value_6;
        value_6 += 640;
        value_3 = *(uint64 *)(value_4 + (value_7 & 0xFFFFFF80) + 216);
    }
    if (!(uint32)is_valid_pointer(value_3) || AT(uint8, value_3, 48) != 2)
        return 0;
    if (!is_live_vehicle_pointer(value_3, 0))
        return 0;
    return value_3;
}

// Checks that a record's ped still has the same generation value. Careful: this C does not know where the
// original gets rax from; the ELF uses the exact code.
int64 is_remote_body_still_valid(int64 arg_1) {
    int64 value_1;
    uint32 buffer_1[3];

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    buffer_1[0] = HIGH32(value_1);
    return is_live_vehicle_pointer(*(uint64 *)arg_1, buffer_1) && buffer_1[0] == AT(uint32, arg_1, 8);
}

// ============================================================================
//  Body Tasks
// ============================================================================

// Releases all five prop slots of a remote player record.
int64 release_all_remote_props(int64 text) {
    int64 i, result;
    uint8 *pointer_1;

    pointer_1 = (uint8 *)(text + 1308);
    for (i = 0; i != 5; ++i) {
        if (*pointer_1)
            result = release_remote_prop_slot((uint8 *)text, i);
        pointer_1 += 56;
    }
    AT(uint64, text, 8) = 0;
    return result;
}

// Deletes one remote prop or releases its slot and clears the record.
int64 release_remote_prop_slot(uint8 *remote_prop_record, uint32 arg_1) {
    int64 value_1, i, result;
    char value_2;
    uint32 prop_slot_index;
    uint8 *tracked_entity_slot;

    value_1 = 56LL * (int)arg_1;
    tracked_entity_slot = &remote_prop_record[value_1 + 1256];
    value_2 = remote_prop_record[value_1 + 1308];
    if (value_2 == 2) {
        delete_tracked_entity(tracked_entity_slot, 4u);
        ++*(uint32 *)((char *)0x11B0CLL + remote_attachment_table);
        value_2 = tracked_entity_slot[52];
    }
    if (value_2 == 1) {
        for (i = 22; i != 166; i += 24) {
            if (remote_prop_slots[i - 2] && remote_prop_slots[i - 1] == *remote_prop_record && arg_1 == remote_prop_slots[i])
                remote_prop_slots[i - 1] = 0;
        }
    }
    prop_slot_index = get_prop_slot_index(remote_prop_record, arg_1);
    result = set_prop_shared_value(prop_slot_index, 0);
    AT(uint128, tracked_entity_slot, 24) = 0u;
    AT(uint128, tracked_entity_slot, 40) = 0u;
    *(uint128 *)tracked_entity_slot = 0u;
    *((uint128 *)tracked_entity_slot + 1) = 0u;
    return result;
}

// Writes one of 160 values in the shared block for a prop slot.
int64 set_prop_shared_value(uint32 prop_slot_index, int arg_1) {
    int64 result;

    result = online_shared_props;
    if (online_shared_props != 0 && prop_slot_index < 0xA0)
        *(uint32 *)(online_shared_props + 4LL * prop_slot_index + 18708) = arg_1;
    return result;
}

// Computes a global prop slot index from player record and prop number.
int64 get_prop_slot_index(int64 remote_prop_record, int arg_1) {
    return arg_1 + 5 * (uint32)((remote_prop_record - remote_attachment_table) / 1640);
}

// Resets a remote body's movement rate if it was changed.
int64 restore_body_movement_rate(int64 remote_player_record, int arg_1) {
    int64 result;

    if (arg_1 && AT(uint8, remote_player_record, 217))
        result = set_ped_movement_rate(remote_player_record, AS(vec_f4, 1.0));
    AT(uint8, remote_player_record, 217) = 0;
    return result;
}

// Sets a ped's animation rate, limited to 1.15.
int64 set_ped_movement_rate(int128 *remote_player_record, vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    int128 wide_1, wide_2;
    Vec128 vector_2, vector_3;
    int64 value_1, value_2;

    wide_1 = *remote_player_record;
    vector_2.m128_i32[0] = 1065353216;
    vector_2.m128_i32[1] = 1065353216;
    vector_2.m128_i32[2] = 1065353216;
    vector_2.m128_i32[3] = 1065353216;
    value_1 = NATIVE_CLEAR_PED_MOVE_RATE_OVERRIDE;
    wide_2 = wide_1;
    vector_3 = (Vec128)0x3F933333u;
    vector_3.m128_i32[0] = minf(1.15, vector_1.m128_f32[0]);
    value_2 = v_blendvps(vector_3, vector_2, v_cmpltss(vector_1, (Vec128)0x3F800000u)).m128_u32[0];
    if (vector_1.m128_f32[0] > 1.0)
        value_1 = NATIVE_SET_PED_MOVE_RATE_OVERRIDE;
    return call_native_no_result_buffer(value_1, &wide_2, (vector_1.m128_f32[0] > 1.0) | 2u);
}

// Clears a passenger state and puts the ped's flags back.
void leave_remote_seat_state(int64 car_copy) {
    if (AT(uint8, car_copy, 120)) {
        AT(uint8, car_copy, 120) = 0;
        if ((uint32)is_remote_entity_still_ours((int64 *)car_copy)) {
            set_ped_in_vehicle_task((uint128 *)(car_copy + 8), 0, 0);
            set_ped_in_vehicle_task((uint128 *)(car_copy + 8), 0, 1u);
        }
        restore_ped_relationship_group(AT(uint8, car_copy, 121), (uint64 *)(car_copy + 136));
    }
}

// Calls a script function linking a ped to a vehicle with a mode.
int64 set_ped_in_vehicle_task(uint128 *pointer_1, int128 *pointer_2, uint32 arg_1) {
    int128 wide_1;
    int64 value_1;
    uint128 buffer_1[2];

    buffer_1[0] = *pointer_1;
    if (pointer_2)
        wide_1 = *pointer_2;
    else
        wide_1 = 0u;
    buffer_1[1] = wide_1;
    value_1 = arg_1;
    return call_native_no_result_buffer(NATIVE_SET_VEHICLE_EXCLUSIVE_DRIVER, buffer_1, 5);
}

// Finds or creates a player's prop record among 32.
uint8 *find_remote_prop_record(char arg_1, int arg_2) {
    uint64 i;
    uint8 *result;
    char *text;
    char *text_1;

    result = (uint8 *)remote_attachment_table;
    text = 0;
    for (i = 0; arg_1 && i <= 0x1F; ++i) {
        if (*result == arg_1)
            return result;
        text_1 = text;
        if (!*result)
            text_1 = result;
        if (!text)
            text = text_1;
        result += 1640;
    }
    result = 0;
    if (arg_1 && arg_2 && text) {
        memset(text, 0, 0x668u);
        result = text;
        *text = arg_1;
    }
    return result;
}

// Attaches a prop to a remote body with offset and rotation from the packet.
int64 attach_remote_prop(int64 remote_prop_record, int128 *tracked_entity_slot, int64 text) {
    int prop_bone_index, value_4, value_6, value_7;
    int128 wide_1, wide_2;
    int64 i, result, prop_bone_index_2, value_5, value_9, value_10, value_11;
    Vec128 vector_1;
    float amount_1, amount_2;
    uint32 value_1, value_2;
    Vec128 vector_2, vector_3;
    uint64 value_3;
    int64 value_8;
    uint8 buffer_1[32];
    uint128 buffer_2[2];

    prop_bone_index = get_prop_bone_index(remote_prop_record, AT(uint32, text, 8));
    wide_1 = *tracked_entity_slot;
    buffer_2[1] = AT(uint128, remote_prop_record, 16);
    buffer_2[0] = wide_1;
    prop_bone_index_2 = prop_bone_index;
    for (i = 40; i != 112; i += 8)
        *(uint64 *)((char *)buffer_2 + i) = 0;
    memset(buffer_1, 0, sizeof(buffer_1));
    convert_quaternion_to_angles((uint16 *)(text + 18), &value_11);
    vector_1.m128_i32[0] = 1165623296;
    vector_1.m128_i32[1] = 1165623296;
    vector_1.m128_i32[2] = 1165623296;
    vector_1.m128_i32[3] = 1165623296;
    amount_1 = (float)AT(int16, text, 16) / 4000.0;
    value_3 = v_divps(v_cvtdq2ps((Vec128)v_pmovsxwd((Vec128)AT(uint32, text, 12))), vector_1).m128_u64[0];
    amount_2 = amount_1;
    value_4 = 0;
    value_5 = value_11;
    value_7 = 0;
    value_1 = AT(uint8, text, 26);
    vector_2.m128i_i64[1] = (value_1 >> 6) & 1;
    value_8 = (value_1 & 3) != 0;
    value_2 = value_1;
    vector_2.m128i_i64[0] = (uint8)value_1 >> 5;
    LOW8(value_2) = (uint8)value_2 >> 2;
    vector_3 = v_pmovzxbq(
        (Vec128)(*(uint128 *)&PUT_DOWN(v_pinsrb((Vec128)value_2, vector_2, 1)) & *(uint128 *)&PUT_DOWN(v_pbroadcastb((Vec128)1u))));
    value_9 = vector_2.m128i_i64[1];
    value_10 = 2;
    call_native_int(NATIVE_FREEZE_ENTITY_POSITION, tracked_entity_slot, 3, 0, 0, 0);
    call_native_int(NATIVE_SET_ENTITY_COLLISION, tracked_entity_slot, 5, 0, 1, 0);
    call_native_guarded(NATIVE_ATTACH_ENTITY_TO_ENTITY, buffer_2, 0xEu, buffer_1);
    result = call_native_int(NATIVE_SET_OBJECT_TINT_INDEX, tracked_entity_slot, 3, AT(uint8, text, 27), 0, 0);
    wide_2 = AT(uint128, text, 16);
    tracked_entity_slot[1] = *(uint128 *)text;
    tracked_entity_slot[2] = wide_2;
    return result;
}

// Returns the bone index for a bone tag, or -1.
int64 get_prop_bone_index(int64 remote_prop_record, uint32 arg_1) {
    if (arg_1)
        return call_native_int(NATIVE_GET_ENTITY_BONE_INDEX_BY_NAME, (int128 *)(remote_prop_record + 16), 3, arg_1, 0, 0);
    else
        return -1;
}

// Combines two state bits of a ped.
int64 get_ped_movement_bits(int64 arg_1) {
    return ((AT(uint32, arg_1, 176) >> 1) & 1) + 2 * (AT(uint16, arg_1, 238) & 1u);
}

// Makes sure a ped has the task component, creating it if needed.
int64 ensure_ped_task_tree(int64 value) {
    int64 game_global_pointer;

    if (!has_ped_base_task_component(value))
        return 0;
    if (!get_entity_component_checked((int64 (*)(uint64))game_6864E0, value)) {
        if ((uint32)is_online_feature_enabled(0)) {
            game_401050(GAME_EAB6F10);
            game_global_pointer = read_game_global_pointer(GAME_DB9FF48);
            game_23DCDE0(game_global_pointer, value, AT(uint16, value, 192), 21, 1, 1, 1, 1, 5);
            game_401000(GAME_EAB6F10);
        }
    }
    return get_entity_component_checked((int64 (*)(uint64))game_6864E0, value) != 0;
}

// Tells whether task functions are enabled and the ped has the component.
int64 can_use_ped_tasks(int64 value) {
    return (uint32)is_online_feature_enabled(6) && has_task_component(value);
}

// Tells whether a ped has one of the listed components.
int64 has_ped_task_type(int arg_1, int64 value) {
    return get_entity_component_checked((&online_players_data_2224e0)[arg_1], value) != 0;
}

// Ensures the task component and calls a seven argument task.
int64 task_ped_play_move(int64 value, uint64 *remote_player_record, int64 ped_max_health) {
    int64 result, value_1;
    int128 wide_1;
    Vec256 vector_1;

    wide_1 = *(uint128 *)remote_player_record;
    value_1 = (uint32)ped_max_health & ~((int)ped_max_health >> 31);
    memset(&vector_1, 0, sizeof(vector_1));
    result = ensure_ped_task_tree(value);
    if ((uint32)result)
        return call_native_no_result_buffer(NATIVE_SET_ENTITY_HEALTH, &wide_1, 7);
    return result;
}

// Tests the first of the listed ped components.
int64 has_ped_first_task_type(int64 value) {
    return has_ped_task_type(0, value);
}

// Tells whether a ped has one component type.
int64 has_ped_base_task_component(int64 value) {
    return get_entity_component_checked(GAME_CODE_4226D0, value) != 0;
}

// Tells whether a ped's task component has valid data.
int64 has_ped_task_data(int64 entity) {
    int64 ped_task_component;

    if (entity && (ped_task_component = get_ped_task_component(entity)) != 0)
        return is_valid_pointer(AT(uint64, ped_task_component, 1616));
    else
        return 0;
}

// Tells whether a ped has all four components.
int64 has_all_ped_task_types(int64 value) {
    return has_task_component(value) && has_ped_task_type(0, value) && has_ped_task_type(1, value) && has_ped_task_type(2, value) &&
           has_ped_task_type(3, value);
}

// Puts a remote body into a free or wanted seat of a vehicle.
int64 seat_body_in_vehicle(int64 game_global_pointer, int64 arg_1, int64 arg_2, int64 text, int arg_3) {
    int64 value_1, value_3, i;
    int vehicle_max_number, value_2, value_6;
    uint32 value_4, value_5;
    int128 wide_1;

    value_1 = 0;
    value_6 = arg_3;
    vehicle_max_number = call_native_int(NATIVE_GET_VEHICLE_MAX_NUMBER_OF_PASSENGERS, (int128 *)text, 2, 0, 0, 0);
    wide_1 = 0u;
    value_2 = vehicle_max_number & ~(vehicle_max_number >> 31);
    value_3 = 15;
    if (value_2 < 15)
        value_3 = (uint32)value_2;
    while (value_3 != value_1) {
        *((uint8 *)&wide_1 + value_1) = call_native_int(NATIVE_IS_VEHICLE_SEAT_FREE, (int128 *)text, 3, value_1, 0, 0) & 1;
        ++value_1;
    }
    value_4 = (uint8)value_6 - 2;
    value_5 = 15;
    if (value_2 < 15)
        value_5 = value_2;
    if ((uint8)value_6 >= 2u && value_4 < value_5 && (LOW32(i) = (uint8)value_6 - 2, *((uint8 *)&wide_1 + value_4))) {
    LABEL_9:
        online_players_int_2cedf8 += i != value_4;
        warp_body_into_seat((uint64 *)arg_1, (uint128 *)text, i);
        return get_network_object_if_entity(game_global_pointer) == arg_2;
    } else {
        for (i = 0; value_5 != i; ++i) {
            if (*((uint8 *)&wide_1 + i))
                goto LABEL_9;
        }
        ++online_players_int_2cedfc;
        return 0;
    }
}

// Places a remote body into a vehicle seat.
int64 warp_body_into_seat(uint64 *pointer_1, uint128 *pointer_2, int arg_1) {
    int64 i, value_1;
    int128 wide_1;
    uint128 buffer_1[2];

    for (i = 0; i != 9472; i += 296) {
        if (*(uint8 *)(online_player_table + i + 29) && AT(uint64, online_player_table, i) == *pointer_1 &&
            *(uint64 *)(online_player_table + i + 8) == pointer_1[1])
            stop_body_driving(online_player_table + i);
    }
    wide_1 = *(uint128 *)pointer_1;
    buffer_1[1] = *pointer_2;
    buffer_1[0] = wide_1;
    value_1 = arg_1;
    return call_native_no_result_buffer(NATIVE_SET_PED_INTO_VEHICLE, buffer_1, 5);
}

// Makes a remote body steer or look at a target point in its vehicle.
int64 start_body_driving_task(int64 game_global_pointer, int128 *vehicle, int64 arg_1, int arg_2) {
    int64 value_1;
    uint128 wide_1, wide_2, wide_6;
    uint64 value_2;
    int64 value_3, value_4, result;
    int128 wide_3, wide_4, wide_5, wide_7;
    float amount_1;
    uint64 buffer_1[5];

    if (arg_2) {
        value_1 = (call_native_int(NATIVE_GET_SEAT_PED_IS_USING, vehicle, 2, 0, 0, 0) & 1) == 0;
        get_entity_coords_3d(arg_1, &wide_5);
        LOW32(wide_1) = 0x80000000;
        DWORD1(wide_1) = 0x80000000;
        DWORD2(wide_1) = 0x80000000;
        HIGH32(wide_1) = 0x80000000;
        wide_2 = *((uint32 *)&online_players_long_242a00 + value_1) ^ wide_1;
        wide_7 = *((uint32 *)&online_players_long_242a00 + value_1);
        wide_6 = wide_2;
        amount_1 = *((float *)&wide_5 + 2) + 1.0;
        wide_3 = *vehicle;
        get_entity_forward_heading(arg_1);
        LOW32(value_2) = wide_6;
        HIGH32(value_2) = wide_7;
        buffer_1[0] = (uint32)wide_3;
        memset(&buffer_1[1], 0, 24);
        *(uint64 *)&wide_4 = v_fmadd213ps((Vec128)value_2, v_shufps((Vec128)AT(uint64, arg_1, 80), (Vec128)AT(uint64, arg_1, 80), 225),
                                          (Vec128)(uint64)wide_5)
                                 .m128_u64[0];
        *((uint64 *)&wide_4 + 1) = LOW32(amount_1);
        value_3 = 8;
        value_4 = NATIVE_SET_ENTITY_COORDS_AND_HEADING_NO_OFFSET;
    } else {
        result = can_task_remote_body(game_global_pointer);
        if (!(uint32)result)
            return result;
        get_entity_script_handle(arg_1, &wide_5);
        wide_3 = *vehicle;
        wide_4 = wide_5;
        memset(buffer_1, 0, sizeof(buffer_1));
        value_3 = 9;
        value_4 = NATIVE_TASK_LEAVE_VEHICLE;
    }
    return call_native_no_result_buffer(value_4, &wide_3, value_3);
}

// Gives a remote body a timed task towards a point.
int64 task_body_aim_at_point(int128 *remote_player_record, int64 *pointer_1, float amount_1) {
    int value_1, value_3, value_4;
    int64 result, value_2, value_5, value_6;
    int128 wide_1;

    wide_1 = *remote_player_record;
    value_5 = LOW32(amount_1);
    value_6 = 0;
    value_1 = *((uint32 *)pointer_1 + 2);
    value_2 = *pointer_1;
    value_3 = value_1;
    value_4 = 0;
    result = require_task_support(remote_player_record);
    if ((uint32)result)
        return call_native_no_result_buffer(NATIVE_TASK_SHARK_CIRCLE_COORD, &wide_1, 6);
    return result;
}

// Calls the animation stop function on a remote body.
int64 stop_body_animation(int128 *pointer_1) {
    int128 wide_1;
    int64 value_1;

    wide_1 = *pointer_1;
    value_1 = 0;
    return call_native_no_result_buffer(NATIVE_CLEAR_PED_TASKS, &wide_1, 3);
}

// Converts a speed into a walk or run blend value.
float get_move_blend_for_speed(vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2, vector_3;

    if (vector_1.m128_f32[0] <= 1.7) {
        vector_2 = (Vec128)0x3F800000u;
        vector_3.m128_i32[0] = 1036831949;
        vector_3.m128_i32[1] = 1036831949;
        vector_3.m128_i32[2] = 1036831949;
        vector_3.m128_i32[3] = 1036831949;
        vector_1.m128_f32[0] = (float)(vector_1.m128_f32[0] + -0.60000002) / 1.1;
        vector_2.m128_i32[0] = minf(1.0, vector_1.m128_f32[0]);
        vector_1.m128_i32[0] = v_blendvps(vector_2, vector_3, v_cmpltss(vector_1, (Vec128)0x3DCCCCCDu)).m128_u32[0];
    } else if (vector_1.m128_f32[0] <= 4.0) {
        vector_1.m128_f32[0] = (float)((float)(vector_1.m128_f32[0] + -1.7) / 2.3) + 1.0;
    } else {
        vector_1.m128_i32[0] = minf((float)((float)(vector_1.m128_f32[0] + -4.0) / 3.0) + 2.0, 3.0);
    }
    return vector_1.m128_f32[0];
}

// Gives a remote body a movement task with speed and aim point.
int64 task_body_move_to_point(int128 *remote_player_record, int64 *pointer_1, int64 *pointer_2, float amount_1) {
    int64 value_1, result, value_4, value_7, value_10, value_11, value_12, value_13, value_14;
    int value_2, value_3, value_5, value_6, value_8, value_9;
    int128 wide_1, wide_2;

    value_1 = *((uint32 *)remote_player_record + 27);
    wide_1 = *remote_player_record;
    value_10 = LOW32(amount_1);
    value_11 = 1056964608;
    value_12 = 1;
    value_13 = ((uint8)(value_1 != 0) << 6) | 0x10LL;
    value_14 = value_1;
    wide_2 = 0u;
    value_2 = *((uint32 *)pointer_1 + 2);
    value_3 = *((uint32 *)pointer_2 + 2);
    value_4 = *pointer_1;
    value_5 = value_2;
    value_6 = 0;
    value_7 = *pointer_2;
    value_8 = value_3;
    value_9 = 0;
    result = require_task_support(remote_player_record);
    if ((uint32)result)
        return call_native_no_result_buffer(NATIVE_TASK_GO_TO_COORD_WHILE_AIMING_AT_COORD, &wide_1, 13);
    return result;
}

// Returns a remote body from driving to standing and logs it.
int64 stop_body_driving(int64 remote_player_record) {
    int128 wide_1, wide_2, wide_3;
    int64 result;
    uint128 *pointer_1;
    uint128 buffer_1[5];

    if (AT(uint8, remote_player_record, 221)) {
        AT(uint8, remote_player_record, 221) = 0;
        if (AT(uint8, remote_player_record, 223)) {
            pointer_1 = *(uint128 **)(remote_player_record + 16);
            wide_2 = pointer_1[5];
            wide_1 = pointer_1[4];
            wide_3 = pointer_1[7];
            buffer_1[2] = pointer_1[6];
            buffer_1[3] = wide_3;
            buffer_1[0] = wide_1;
            buffer_1[1] = wide_2;
            set_body_physics_mode(pointer_1, buffer_1, 3, 0);
            AT(uint8, remote_player_record, 223) = 0;
        }
        call_body_toggle_native((int128 *)remote_player_record, NATIVE_FREEZE_ENTITY_POSITION, 0);
        set_body_collision_state((int128 *)remote_player_record, 1u);
        AT(uint8, remote_player_record, 33) = 0;
        AT(uint16, remote_player_record, 218) = 0;
        AT(uint16, remote_player_record, 31) = 0;
        AT(uint32, remote_player_record, 37) = 0;
        AT(uint32, remote_player_record, 84) = 0;
        return write_log_line("rv drive: body of #%d on its own feet again", AT(uint8, remote_player_record, 28));
    }
    return result;
}

// Switches a body's physics between modes.
int64 set_body_physics_mode(int64 arg_1, int64 text, int arg_2, int arg_3) {
    int64 entity_component_checked, entity_component_checked_2;

    entity_component_checked = get_entity_component_checked(GAME_CODE_4113B0, arg_1);
    entity_component_checked_2 = get_entity_component_checked(GAME_575EF0, arg_1);
    game_401050(GAME_EAB6F10);
    if (arg_2 >= 2)
        game_57BA70(arg_1, text, 1, arg_2 == 3, arg_3);
    if (arg_2 < 3 && entity_component_checked_2 != 0)
        game_13F67B0(entity_component_checked_2, 0);
    if (entity_component_checked)
        AT(uint8, entity_component_checked, 552) |= 0x20u;
    return game_401000(GAME_EAB6F10);
}

// Calls a given toggle script function on a body.
int64 call_body_toggle_native(int128 *remote_player_record, int64 arg_1, uint32 arg_2) {
    int128 wide_1;
    int64 value_1;

    wide_1 = *remote_player_record;
    value_1 = arg_2;
    return call_native_no_result_buffer(arg_1, &wide_1, 3);
}

// Sets protection and clears physics flags of a remote body.
int64 set_body_collision_state(int128 *remote_player_record, uint32 arg_1) {
    int64 result, value_1, entity_component_checked, entity_component_checked_2, value_2, value_3, value_4, value_5, value_6;
    int128 wide_1;

    wide_1 = *remote_player_record;
    value_4 = arg_1;
    value_5 = 1;
    value_6 = 0;
    result = call_native_no_result_buffer(NATIVE_SET_ENTITY_COLLISION, &wide_1, 5);
    if (arg_1 && *((uint8 *)remote_player_record + 221)) {
        value_1 = *((uint64 *)remote_player_record + 2);
        entity_component_checked = get_entity_component_checked(GAME_CODE_4113B0, value_1);
        entity_component_checked_2 = get_entity_component_checked(GAME_575EF0, value_1);
        if (entity_component_checked)
            value_2 = AT(uint64, entity_component_checked, 2128);
        else
            value_2 = 0;
        if (entity_component_checked_2)
            value_3 = AT(uint64, entity_component_checked_2, 40);
        else
            value_3 = 0;
        if ((uint32)is_valid_pointer(value_2))
            AT(uint64, value_2, 248) &= 0x230600uLL;
        result = is_valid_pointer(value_3);
        if ((uint32)result && value_3 != value_2)
            AT(uint64, value_3, 248) &= 0xA30000uLL;
    }
    *((uint8 *)remote_player_record + 222) = arg_1;
    return result;
}

// Tells whether task functions work for this entity.
int64 can_task_remote_body(int64 game_global_pointer) {
    return (uint32)is_online_feature_enabled(6) && has_task_component(game_global_pointer);
}

// Checks task support and counts failures.
int64 require_task_support(int64 remote_player_record) {
    if ((uint32)is_online_feature_enabled(6) && has_task_component(AT(uint64, remote_player_record, 16)))
        return 1;
    ++AT(uint32, online_player_table, 12884);
    return 0;
}

// Calls a script function with two fixed values on a body.
int64 force_body_motion_state(int128 *remote_player_record) {
    int128 wide_1;
    int64 value_1, value_2;

    wide_1 = *remote_player_record;
    value_1 = 2;
    value_2 = 1;
    return call_native_no_result_buffer(NATIVE_HIDE_PED_EQUIPPED_WEAPONS, &wide_1, 4);
}

// Sets invincibility with reason 3 on a remote ped.
int64 set_ped_invincible_for_sync(uint64 *pointer_1, int arg_1) {
    return call_native_with_arguments(NATIVE_SET_ENTITY_VISIBLE, 3u, *pointer_1, pointer_1[1], (uint32)arg_1, 0);
}

// Sets an entity's heading through a native.
int64 set_ped_heading(int128 *remote_player_record, float amount_1) {
    int128 wide_1;
    int64 value_1;

    wide_1 = *remote_player_record;
    value_1 = LOW32(amount_1);
    return call_native_no_result_buffer(NATIVE_SET_ENTITY_HEADING, &wide_1, 3);
}

// Gives a remote ped the movement task matching its speed and target.
int64 task_remote_ped_movement(int128 *remote_player_record, uint32 arg_1, float *pointer_1, float *pointer_2) {
    int value_1;
    uint32 weapon_table_group, weapon_table_group_2;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9;
    int64 value_2, result, value_4, value_5, value_6, value_7;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11;
    float amount_1, amount_2, amount_3, amount_4, amount_5, amount_6, amount_7, amount_8;
    char value_3;
    uint64 model_hash, value_8;
    int128 *remote_player_record_2;
    float *pointer_3;
    int128 *remote_player_record_3;

    remote_player_record_2 = remote_player_record;
    value_1 = *((uint32 *)remote_player_record + 22);
    pointer_3 = pointer_1;
    weapon_table_group = get_weapon_table_group(value_1);
    weapon_table_group_2 = get_weapon_table_group(arg_1);
    if (weapon_table_group_2 >= 9)
        weapon_table_group_2 = weapon_table_group;
    if (weapon_table_group > 8)
        goto LABEL_10;
    wide_1 = *remote_player_record_2;
    remote_player_record_3 = remote_player_record_2;
    wide_9 = wide_1;
    value_7 = 0;
    wide_2 = 0u;
    wide_3 = 0u;
    call_native_with_result(NATIVE_GET_CURRENT_PED_WEAPON_ENTITY_INDEX, &wide_9, 3, (char *)&wide_2);
    if (wide_2 == 0 || !get_entity_from_handle(&wide_2)) {
        remote_player_record_2 = remote_player_record_3;
    LABEL_10:
        ++AT(uint32, online_local_packet, 8460);
        value_3 = 1;
        goto LABEL_11;
    }
    value_2 = 0;
    call_native_vector_result(NATIVE_GET_ENTITY_COORDS, &wide_2, 0, &model_hash);
    vector_1 = v_subps((Vec128) * (uint64 *)pointer_2, (Vec128)model_hash);
    *(uint64 *)&wide_2 = vector_1.m128_u64[0];
    amount_1 = sqrtf((float)(vector_1.m128_f32[0] * vector_1.m128_f32[0]) + AS_FLOAT(v_mulps(vector_1, vector_1).m128_i32[1]));
    *((float *)&wide_2 + 2) = pointer_2[2] - amount_7;
    amount_2 = (float)online_players_data_272f78[weapon_table_group] / 100.0;
    amount_3 = maxf(sqrtf((float)(amount_1 * amount_1) + (float)(*((float *)&wide_2 + 2) * *((float *)&wide_2 + 2))), 0.001);
    while (value_2 != 3) {
        *((float *)&value_8 + value_2) =
            (float)(amount_2 * (float)(*((float *)&wide_2 + value_2) / amount_3)) + *((float *)&model_hash + value_2);
        ++value_2;
    }
    if (arg_1)
        spawn_remote_throw_effect(weapon_table_group_2, &value_8, (float *)&wide_2);
    remote_player_record_2 = remote_player_record_3;
    value_3 = 0;
LABEL_11:
    vector_2 = (Vec128) * (uint64 *)pointer_2;
    vector_3.m128_i32[0] = 1045220557;
    vector_3.m128_i32[1] = 1045220557;
    vector_3.m128_i32[2] = 1045220557;
    vector_3.m128_i32[3] = 1045220557;
    vector_4 = (Vec128) * (uint64 *)pointer_3;
    vector_5 = v_subps(vector_2, vector_4);
    vector_6.m128_i32[0] =
        maxf(sqrtf((float)(vector_5.m128_f32[0] * vector_5.m128_f32[0]) + AS_FLOAT(v_mulps(vector_5, vector_5).m128_i32[1])), 0.001);
    vector_6.m128_i32[1] = vector_6.m128_i32[0];
    vector_6.m128_i32[2] = vector_6.m128_i32[0];
    vector_6.m128_i32[3] = vector_6.m128_i32[0];
    vector_7 = v_divps(vector_5, vector_6);
    vector_6.m128_i32[0] = 1056964608;
    vector_6.m128_i32[1] = 1056964608;
    vector_6.m128_i32[2] = 1056964608;
    vector_6.m128_i32[3] = 1056964608;
    vector_8 = v_fmadd213ps(vector_6, vector_7, vector_4);
    vector_9.m128_i32[0] = vector_7.m128_i32[1];
    *(uint64 *)((char *)vector_9.m128_u64 + 4) = JOIN64(vector_7.m128_u32[3], vector_7.m128_u32[1]);
    vector_9.m128_i32[3] = vector_7.m128_i32[3];
    vector_10 = vector_9;
    vector_10.m128_i32[1] = vector_7.m128_i32[0] ^ 0x80000000;
    *(uint64 *)&wide_9 = v_fmadd213ps(vector_3, vector_10, vector_8).m128_u64[0];
    *((float *)&wide_9 + 2) = pointer_3[2] + 0.44999999;
    HIGH32(wide_9) = 0;
    amount_4 = pointer_2[2];
    if (!value_3) {
        value_4 = 0;
        vector_11 = v_subps(vector_2, (Vec128)value_8);
        *(uint64 *)&wide_2 = vector_11.m128_u64[0];
        *((float *)&wide_2 + 2) = amount_4 - amount_8;
        amount_5 = sqrtf((float)(vector_11.m128_f32[0] * vector_11.m128_f32[0]) + AS_FLOAT(v_mulps(vector_11, vector_11).m128_i32[1]));
        amount_6 = maxf(sqrtf((float)(amount_5 * amount_5) + (float)(*((float *)&wide_2 + 2) * *((float *)&wide_2 + 2))), 0.001);
        while (value_4 != 3) {
            *((float *)&wide_9 + value_4) =
                (float)(0.1 * (float)(*((float *)&wide_2 + value_4) / amount_6)) + *((float *)&value_8 + value_4);
            ++value_4;
        }
    }
    value_5 = 0;
    wide_4 = 0u;
    wide_7 = 0u;
    wide_8 = 0u;
    wide_5 = 0u;
    wide_6 = 0u;
    value_6 = 1;
    *(uint64 *)&wide_4 = *((uint32 *)remote_player_record_2 + 22);
    *((uint64 *)&wide_5 + 1) = 1;
    *(uint64 *)&wide_6 = 3212836864LL;
    wide_2 = wide_9;
    *(uint64 *)&wide_3 = vector_2.m128_u64[0];
    *((uint64 *)&wide_3 + 1) = LOW32(amount_4);
    call_native_no_result_buffer(NATIVE_SHOOT_SINGLE_BULLET_BETWEEN_COORDS_IGNORE_ENTITY, &wide_2, 16);
    result = online_local_packet;
    ++AT(uint32, online_local_packet, 8320);
    return result;
}

// Adds an entity and position to a sixteen-entry list.
int64 queue_position_fix(int64 arg_1, int64 text, int64 arg_2) {
    int64 result, value_2;
    uint64 value_1;

    result = online_sync_data;
    if (online_sync_data) {
        value_1 = AT(uint32, online_sync_data, 1120);
        if (value_1 <= 0xF) {
            value_2 = 24 * value_1;
            *(uint64 *)(online_sync_data + value_2 + 1128) = arg_1;
            AT(uint32, result, 1120) = value_1 + 1;
            *(uint32 *)(result + value_2 + 1144) = AT(uint32, text, 8);
            *(uint64 *)(result + value_2 + 1136) = *(uint64 *)text;
        }
    }
    return result;
}

// Adds an entity, position and heading to a sixteen-entry list.
int64 queue_heading_fix(int64 arg_1, int64 text, float amount_1) {
    int64 result, value_3;
    uint64 value_1;
    int value_2;

    result = online_sync_data;
    if (online_sync_data) {
        value_1 = AT(uint32, online_sync_data, 1124);
        if (value_1 <= 0xF) {
            value_2 = value_1 + 1;
            value_3 = 24 * value_1;
            AT(uint32, online_sync_data, 1124) = value_2;
            *(uint64 *)(result + value_3 + 1512) = arg_1;
            *(float *)(result + value_3 + 1532) = amount_1;
            *(uint64 *)(result + value_3 + 1520) = *(uint64 *)text;
            *(uint32 *)(result + value_3 + 1528) = AT(uint32, text, 8);
        }
    }
    return result;
}

// Calls a native to place an entity at a position.
int64 warp_remote_ped(int128 *remote_player_record, int64 *pointer_1) {
    int128 wide_1, wide_2, wide_3, wide_4;
    int64 value_1;
    int value_2, value_3;

    wide_2 = *remote_player_record;
    wide_3 = 1u;
    wide_4 = 0u;
    wide_1 = *((uint32 *)pointer_1 + 2);
    value_1 = *pointer_1;
    value_2 = wide_1;
    value_3 = 0;
    return call_native_no_result_buffer(NATIVE_SET_ENTITY_COORDS_NO_OFFSET, &wide_2, 8);
}

// Calls an entity native only when a check passes.
int64 call_native_if_allowed(int128 *remote_player_record, int64 arg_1, int64 arg_2) {
    int64 result, value_1;
    int128 wide_1;

    wide_1 = *remote_player_record;
    value_1 = arg_2;
    result = require_task_support(remote_player_record);
    if ((uint32)result)
        return call_native_no_result_buffer(arg_1, &wide_1, 3);
    return result;
}

// Orders a remote ped to move to a point at speed 1 to 3.
int64 task_ped_go_to_point_146042(int128 *remote_player_record, int64 arg_1, vec_f4 vector_1_in, float amount_1) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2, vector_3;
    int64 i, result;
    int128 wide_1, wide_2;
    Vec256 vector_4, vector_5, vector_6, vector_7;

    vector_2.m128_i32[0] = 1065353216;
    vector_2.m128_i32[1] = 1065353216;
    vector_2.m128_i32[2] = 1065353216;
    vector_2.m128_i32[3] = 1065353216;
    wide_1 = *remote_player_record;
    *(uint64 *)vector_6.m256_f32 = *(uint64 *)arg_1;
    *(uint64 *)&vector_6.m256_f32[2] = AT(uint32, arg_1, 8);
    vector_3 = (Vec128)0x40400000u;
    vector_3.m128_i32[0] = minf(3.0, vector_1.m128_f32[0]);
    LOW32(vector_6.m256_f32[4]) = v_blendvps(vector_3, vector_2, v_cmpltss(vector_1, (Vec128)0x3F800000u)).m128_u32[0];
    *(uint64 *)&vector_6.m256_f32[6] = 0x3E80000000000000LL;
    vector_7.m256_f32[0] = amount_1;
    for (i = 9; i != 20; ++i)
        vector_6.m256_f32[i] = 0.0;
    vector_6.m256_f32[5] = NAN;
    vector_5 = vector_7;
    vector_4 = vector_6;
    result = require_task_support(remote_player_record);
    if ((uint32)result)
        return call_native_no_result_buffer(NATIVE_TASK_GO_STRAIGHT_TO_COORD, &wide_1, 12);
    return result;
}

// Probably: calls two natives in turn with a ped and one value.
int64 reset_ped_task_value(int128 *pointer_1, uint32 arg_1) {
    int128 wide_1;
    int64 value_1;

    wide_1 = *pointer_1;
    value_1 = arg_1;
    call_native_no_result_buffer(NATIVE_SET_PED_RELATIONSHIP_GROUP_HASH, &wide_1, 3);
    return call_native_no_result_buffer(NATIVE_SET_PED_RELATIONSHIP_GROUP_DEFAULT_HASH, &wide_1, 3);
}

// Probably: resolves the chosen target (self, player by index) to a player value.
int64 resolve_wanted_target(int arg_1, int arg_2, uint64 *model_hash) {
    int value_1;
    int64 bodyguard_handle, entity, entity_2, value_3;
    uint32 value_2;
    uint64 *bodyguard_slot;
    uint8 buffer_1[44];

    if (arg_1 == 2) {
        value_1 = arg_2;
        if (wanted_target_player_choice > 0) {
            value_1 = arg_2;
            if (wanted_target_player_choice <= 50)
                value_1 = wanted_target_player_choice - 1;
        }
        bodyguard_slot = (uint64 *)get_bodyguard_slot(value_1);
        if (!arg_2) {
        LABEL_13:
            if (bodyguard_slot) {
            LABEL_14:
                entity = get_entity_from_handle(bodyguard_slot);
                value_2 = 0;
                if (entity) {
                    entity_2 = entity;
                    if ((uint32)is_ped_safe_to_use(entity)) {
                        value_3 = AT(uint64, entity_2, 32);
                        if ((uint32)is_valid_pointer(value_3)) {
                            if (AT(uint32, value_3, 612) == -156825994) {
                                *model_hash = *bodyguard_slot;
                                model_hash[1] = bodyguard_slot[1];
                                return 1;
                            }
                        }
                    }
                }
                return value_2;
            }
            return 0;
        }
    LABEL_10:
        value_2 = 0;
        if (wanted_target_player_choice || !bodyguard_slot)
            return value_2;
        goto LABEL_14;
    }
    bodyguard_handle = get_bodyguard_handle(-1);
    if (arg_1) {
        bodyguard_slot = (uint64 *)bodyguard_handle;
        if (!arg_2)
            goto LABEL_13;
        if (arg_1 == 1)
            return 0;
        goto LABEL_10;
    }
    value_2 = 0;
    if (!arg_2 && get_player_inventory())
        return (uint32)get_player_position((int128 *)model_hash, buffer_1);
    return value_2;
}

// ============================================================================
//  Player Lookup
// ============================================================================

// Checks whether an entity is the body of another player.
int64 is_entity_remote_player_body(int64 vehicle_pool_entity) {
    int64 result, value_1, value_2, value_3;
    bool value_4;

    result = 0;
    if (vehicle_pool_entity != 0 && online_player_table != 0) {
        value_1 = -528;
        value_2 = online_player_table + 16;
        value_3 = -528;
        while (1) {
            value_3 += 16;
            if (!value_3)
                break;
            if (!AT(uint8, value_2, 13) || *(uint64 *)value_2 != vehicle_pool_entity) {
                value_2 += 296;
                value_4 = *(uint64 *)(online_player_table + value_1 + 11032) == vehicle_pool_entity;
                value_1 = value_3;
                if (!value_4)
                    continue;
            }
            return 1;
        }
    }
    return result;
}

// Returns the remote slot number that owns an entity.
int64 find_entity_in_remote_slots(int64 vehicle) {
    uint32 value_1;
    int64 result, i;

    value_1 = 1;
    result = 0;
    for (i = 0; i != 3360; i += 280) {
        if (*((uint8 *)&remote_entity_slots + i + 1416) && *(uint64 *)((char *)&remote_entity_slots + i + 1344) == vehicle &&
            !*((uint8 *)&remote_entity_slots + i + 1616))
            return value_1;
        ++value_1;
    }
    return result;
}

extern _UNKNOWN __SET_PAIR__;

// Creates, dresses, animates and removes the bodies of other players. Careful: this C does not know where the
// original gets r8, r9, rcx, rdx from; the ELF uses the exact code.
void update_remote_player_bodies(int64 arg_1, vec_f4 vector_1_in, vec_f4 vector_2_in, vec_f4 vector_3_in, double amount_1) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2 = {.f4 = vector_2_in};
    Vec128 vector_3 = {.f4 = vector_3_in};
    int64 value_1, current_online_player_table, value_2, value_3, value_4, value_6, value_8, value_9, value_14, i, j, value_22,
        remote_player_record, connected_player_entry;
    int64 connected_player_entry_2, current_online_player_table_2, value_25, k, value_28, value_30, value_31, value_32,
        remote_player_record_2, remote_player_record_3, value_37, current_online_local_packet, connected_player_entry_3, m;
    int64 current_online_player_table_3, remote_player_record_4, connected_player_entry_4, current_online_player_table_4, n,
        connected_player_entry_5, value_45, value_46, value_47, remote_player_record_5, jj, value_52, remote_player_record_6, value_57;
    int64 value_59, value_60, value_63, value_64, value_65, loaded_ped_model, current_online_player_table_5, value_68, value_78,
        loaded_ped_model_2, loaded_ped_model_3, current_online_player_table_6, value_81, current_online_player_table_7;
    int64 value_87, current_online_player_table_8, value_92, current_online_player_table_9, value_93, value_94, value_96,
        player_outfit_slot_4, nn, value_103, value_106, i2, value_108, entity;
    int64 value_110, value_115, value_117, value_118, value_119, value_120, i12, value_121, value_122, value_124, value_125, value_126,
        value_128, value_129;
    int64 value_130, value_132, i5, value_133, ped_items_to_buffer_4, value_134, value_136, value_137, value_146, value_148, value_149,
        value_150, value_151, value_155;
    int64 i6, value_157, value_165, i9, i10, entity_2, entity_3, car_copy, remote_player_record_10, value_173, value_174, value_175, value,
        value_176;
    int64 value_177, remote_player_record_11, value_178, remote_player_record_12, value_183, value_185, set_body_collision_state_2,
        value_188, i11, value_198, entity_model_hash, value_202, value_212, value_213;
    int64 value_218, value_219, remote_player_record_15, remote_player_record_16, value_229, value_230, value_231, value_233,
        remote_player_record_17, value_248, value_250, value_251, current_online_local_packet_2, value_252;
    int64 value_253, value_254, value_255, value_257, value_259, value_260, value_261, i13, text_7, value_264, value_268, i14, text_8, i15;
    int64 value_275, value_276, i16, current_online_local_packet_3, value_280, value_281, value_283, value_284, value_285, value_286,
        text_10, value_294, value_295, value_296;
    int64 value_297, point_distance_6, value_298, current_remote_interpolation_data_3, remote_player_record_21;
    uint64 value_5, value_10, value_21, value_34, ii, value_50, current_remote_interpolation_data_2, kk, value_74, value_75, value_90,
        spawn_outfitted_ped_copy_2, spawn_outfitted_ped_copy_3, value_95;
    uint64 i8, value_99, value_100, value_102, i1, i3, i4, value_111, value_113, value_116, value_184, value_204, value_207, value_228;
    uint64 value_232, value_237, value_238, value_240, value_242, value_243, value_244, value_246, value_247, value_270, value_278,
        value_287, value_288;
    char value_7, value_11, value_12, value_13, value_18, value_43, value_56, value_58, value_79, value_85, value_89, value_97, value_159,
        value_180;
    char value_196, value_203, value_206, value_217, value_220, value_221, value_223, value_262, value_266, value_272;
    int16 value_15;
    bool value_16, value_19, value_23, value_42, value_49, value_51, value_55, value_83, value_84, value_88, value_104, value_109,
        value_181, value_192;
    bool value_200, value_209, value_210, value_236;
    uint8 value_17, value_36, value_40, value_44, value_48, value_70, value_191, value_195, value_201, value_205,
        is_body_task_feature_enabled_2, value_271;
    int value_20, pool_handle, is_remote_body_valid_2, value_26, value_27, current_remote_interpolation_data, value_38,
        require_task_support_2, value_39, is_remote_body_valid_3, require_task_support_3, call_ped_boolean_native_2, value_41,
        is_remote_body_valid_4;
    int are_outfit_functions_usable_2, outfit_piece_words, value_61, value_71, handle_to_ped, player_model_slot, value_80,
        player_model_slot_2, player_model_slot_3, value_86, is_usable_ped_model_2, value_91, ped_items_to_buffer, value_105;
    int value_107, value_112, apply_outfit_to_ped_2, value_114, own_outfit_checksum, own_outfit_checksum_2, ped_items_to_buffer_2,
        ped_items_to_buffer_3, outfit_tail_block, outfit_tail_block_2, value_123, value_127, value_131, value_135;
    int value_138, value_139, value_140, value_141, value_142, value_143, value_144, value_145, value_147, value_154, value_156, i7,
        value_160, value_161;
    int value_164, ped_items_to_buffer_5, value_166, value_167, set_remote_body_weapon_2, value_170, value_171, value_172,
        is_car_sync_enabled_2, entity_pool_byte, player_vehicle_record, is_finite_float_118b6f_2, is_finite_float_118b6f_3, value_179;
    int value_182, value_189, memcmp_2, value_190, camera_ray, value_194, vehicle_ped_is_2, value_197, value_199, value_208, value_211,
        value_216, is_body_task_feature_enabled_3, value_222;
    int value_226, value_227, value_234, value_235, value_241, remote_player_record_18, value_249, value_256, value_258, value_263,
        value_265, value_267, can_players_interact_2, value_273;
    int pvp_group_2, value_277, value_279, ped_model_native, value_289, value_290, value_291, value_292, value_293;
    uint32 value_24, value_29, value_33, value_35, outfit_checksum, remote_player_record_8, outfit_checksum_2, value_62, value_66,
        outfit_checksum_3, value_67, value_69, value_72, value_73;
    uint32 value_76, value_77, value_82, remote_player_record_9, outfit_piece_words_2, outfit_checksum_4, value_98, value_168, value_169,
        vehicle_ped_is, ped_max_health, remote_player_record_13, value_186, is_ped_shooting_native_2;
    uint32 value_214, value_215, value_225, value_239, value_245, pvp_group, value_282;
    float amount_2, amount_6, point_distance_2, amount_7, amount_8, amount_9, amount_12, amount_13, amount_14, amount_15, point_distance_3,
        amount_16, amount_17, amount_18;
    float amount_19, amount_20, amount_21, amount_22, amount_23, amount_24, amount_25, amount_26, amount_27, amount_28;
    double amount_3, amount_4, amount_5, wrap_angle_difference_2, amount_10, amount_11;
    Vec128 vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_12, vector_13, vector_14, vector_15,
        vector_16, vector_17;
    Vec128 vector_18, vector_19, vector_20, vector_21, vector_22, vector_23, vector_24, vector_25, vector_26, vector_27, point_distance_4,
        vector_28, vector_29, vector_30;
    Vec128 vector_31, vector_32, vector_33, vector_34, vector_35, vector_44, vector_45, vector_47, vector_48, vector_49, vector_50,
        vector_51;
    int128 point_distance, wide_1, wide_2, wide_3, wrap_angle_difference_3, ped_items_to_buffer_6, wide_4, wide_5, wide_6, wide_7,
        ped_items_to_buffer_7, remote_player_record_19;
    int32 value_53, value_54, value_158, value_163, value_187, value_224, value_269;
    int mm;
    int value_101, value_152, value_153, asset_request, value_193, value_274;
    int8 value_162;
    Vec256 vector_36, vector_37, vector_38, vector_39, vector_40, vector_41, vector_42, vector_43;
    int64 classify_local_player_model_2;
    Vec128 vector_46;
    char *text;
    char *text_2;
    uint8 *pointer_1;
    uint64 *remote_player_record_7;
    uint8 *pointer_2;
    uint8 *player_outfit_slot;
    uint8 *player_outfit_slot_2;
    uint8 *pointer_3;
    uint8 *pointer_4;
    uint8 *player_outfit_slot_3;
    uint32 *pointer_5;
    uint8 *pointer_6;
    uint32 *pointer_7;
    const char *text_3;
    char *text_4;
    uint32 *pointer_8;
    uint8 *pointer_9;
    char *text_5;
    int *pointer_10;
    uint8 *pointer_11;
    uint8 *pointer_12;
    uint8 *pointer_13;
    uint32 *pointer_14;
    uint128 *pointer_15;
    int64 *pointer_16;
    uint8 *pointer_17;
    uint8 *pointer_18;
    uint64 *remote_player_record_14;
    const char *text_6;
    uint32 *pointer_19;
    Vec128 *point_distance_5;
    uint64 *pointer_20;
    int128 *pointer_21;
    uint8 *pointer_22;
    uint8 *pointer_23;
    const char *text_9;
    float buffer_1[3];
    int64 buffer_2[2];
    uint64 *remote_player_record_20;
    uint8 *pointer_24;
    uint8 *pointer_25;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_37 = 0;
    remote_player_record_10 = 0;
    value_173 = 0;
    value_174 = 0;
    value_175 = 0;
    value_218 = 0;
    value_219 = 0;
    remote_player_record_16 = 0;
    value_229 = 0;
    value_230 = 0;
    value_231 = 0;
    current_online_player_table = online_player_table;
    if (!online_player_table)
        return;
    value_2 = AT(uint64, arg_1, 8);
    value_3 = online_player_table + 11016;
    value_298 = arg_1;
    remote_player_record_21 = value_2;
    AT(uint64, online_player_table, 12816) = AT(uint64, arg_1, 24);
    ++online_update_counter;
    AT(uint32, current_online_player_table, 12808) = 0;
    value_4 = 16;
    value_5 = 0;
    current_remote_interpolation_data_3 = remote_interpolation_data;
    while (1) {
        value_6 = AT(uint64, value_298, 152);
        if (!value_6 || value_5 >= 0x20)
            break;
        value_7 = AT(uint8, value_6, value_4);
        if (value_7) {
            if (*(uint8 *)(value_6 + value_4 + 1)) {
                if (value_7 != AT(uint8, value_298, 53)) {
                    vector_1 = v_cvtpd2ps(*(Vec128 *)(value_6 + value_4 + 40));
                    vector_46.m128d_f64[0] = *(double *)(value_6 + value_4 + 56);
                    vector_2.m128_u64[0] = *(uint64 *)&vector_46.m128d_f64[0];
                    vector_51 = vector_1;
                    if ((uint32)((int64 (*)())is_finite_float_118b6f)(vector_1.m128_f32[0], vector_46.m128d_f64[0],
                                                                      *(double *)vector_3.m128_u64, amount_1)) {
                        vector_1.m128_u64[0] = v_movshdup(vector_51).m128_u64[0];
                        if ((uint32)((int64 (*)())is_finite_float_118b6f)(vector_1.m128_f32[0], vector_46.m128d_f64[0],
                                                                          *(double *)vector_3.m128_u64, amount_1)) {
                            vector_1.m128_i32[1] = HIGH32(value_1);
                            vector_1.m128_f32[0] = vector_46.m128d_f64[0];
                            LOW32(vector_46.m128d_f64[0]) = vector_1.m128_i32[0];
                            if ((uint32)((int64 (*)())is_finite_float_118b6f)(vector_1.m128_f32[0], *(double *)vector_2.m128_u64,
                                                                              *(double *)vector_3.m128_u64, amount_1)) {
                                vector_1.m128_u64[0] = *(uint32 *)(value_6 + value_4 + 36);
                                if ((uint32)((int64 (*)())is_finite_float_118b6f)(vector_1.m128_f32[0], *(double *)vector_2.m128_u64,
                                                                                  *(double *)vector_3.m128_u64, amount_1)) {
                                    value_8 = AT(uint32, current_online_player_table, 12808);
                                    value_9 = 56 * value_8;
                                    AT(uint32, current_online_player_table, 12808) = value_8 + 1;
                                    *(uint128 *)(value_3 + value_9 + 24) = 0u;
                                    *(uint128 *)(value_3 + 56 * value_8 + 40) = 0u;
                                    AT(uint128, value_3, value_9) = 0u;
                                    *(uint128 *)(value_3 + 56 * value_8 + 16) = 0u;
                                    value_10 = vector_51.m128_u64[0];
                                    value_11 = *(uint8 *)(value_6 + value_4 + 1);
                                    value_12 = AT(uint8, value_6, value_4);
                                    AT(uint8, value_3, value_9) = value_12;
                                    *(uint8 *)(value_3 + value_9 + 9) = value_5;
                                    *(uint8 *)(value_3 + value_9 + 1) = value_11 == 4;
                                    *(uint64 *)(value_3 + value_9 + 20) = value_10;
                                    *(uint32 *)(value_3 + value_9 + 28) = LOW32(vector_46.m128d_f64[0]);
                                    *(uint32 *)(value_3 + value_9 + 32) = *(uint32 *)(value_6 + value_4 + 36);
                                    value_13 = *(uint8 *)(value_6 + value_4 + 10);
                                    vector_1.m128_u64[0] = 1065353216;
                                    if ((uint8)value_13 >= 3u)
                                        value_13 = 3;
                                    if (*(uint8 *)(value_6 + value_4 + 10)) {
                                        vector_1.m128_i32[1] = HIGH32(value_1);
                                        vector_1.m128_f32[0] = (float)value_13;
                                    }
                                    value_14 = value_3 + value_9;
                                    *(uint32 *)(value_3 + value_9 + 36) = vector_1.m128_i32[0];
                                    if (value_11 != 4) {
                                        AT(uint32, value_14, 48) = *(uint32 *)(value_6 + value_4 + 72);
                                        AT(uint64, value_14, 40) = *(uint64 *)(value_6 + value_4 + 64);
                                    }
                                    value_15 = *(uint16 *)(value_6 + value_4 + 8);
                                    AT(uint8, value_14, 2) = (value_15 & 0x10) != 0;
                                    AT(uint64, value_14, 12) = *(uint64 *)(value_6 + value_4 + 24);
                                    if (*(uint8 *)(value_6 + value_4 + 15)) {
                                        if (*(uint8 *)(value_6 + value_4 + 152))
                                            value_16 = (*(uint8 *)(value_6 + value_4 + 155) & 1) == 0;
                                        else
                                            value_16 = 1;
                                    } else {
                                        value_16 = 0;
                                    }
                                    AT(uint8, value_14, 7) = value_16;
                                    AT(uint8, value_14, 3) = (value_15 & 4) != 0;
                                    if ((value_15 & 4) != 0 && (value_17 = *(uint8 *)(value_6 + value_4 + 12)) != 0) {
                                        vector_1.m128_i32[1] = HIGH32(value_1);
                                        vector_1.m128_f32[0] = (float)value_17 + -128.0;
                                        value_18 = 1;
                                        vector_1.m128_f32[0] = (float)(vector_1.m128_f32[0] / 1.4) * 0.017453292;
                                        AT(uint32, value_14, 52) = vector_1.m128_i32[0];
                                    } else {
                                        value_18 = 0;
                                    }
                                    AT(uint8, value_14, 8) = value_18;
                                    value_19 = current_remote_interpolation_data_3 == 0;
                                    AT(uint8, value_14, 4) = (value_15 & 0x20) != 0;
                                    AT(uint8, value_14, 5) = (value_15 & 0x200) != 0;
                                    AT(uint8, value_14, 6) = (value_15 & 0x400) != 0;
                                    if (!value_19 && AT(uint8, current_remote_interpolation_data_3, 16920) == value_12)
                                        AT(uint32, value_14, 16) = AT(uint32, value_298, 188);
                                }
                            }
                        }
                    }
                }
            }
        }
        ++value_5;
        value_4 += 168;
    }
    value_20 = remote_player_record_21;
    for (i = 0; i != 512; i += 16) {
        vector_36.m256_f32[0] = 0.0;
        value_21 = *(uint64 *)(current_online_player_table + i + 10504);
        if (value_21) {
            pool_handle = get_pool_handle_of_pointer(GAME_E0ECE80, value_21, &vector_36);
            current_online_player_table = online_player_table;
            if (!pool_handle || LOW32(vector_36.m256_f32[0]) != *(uint32 *)(online_player_table + i + 10512)) {
                *(uint64 *)(online_player_table + i + 10504) = 0;
                ++AT(uint32, current_online_player_table, 12832);
            }
            value_20 = remote_player_record_21;
        }
    }
    for (j = 0; j != 32; ++j) {
        value_22 = 296 * j;
        if (*(uint8 *)(online_player_table + 296 * j + 29)) {
            remote_player_record = value_22 + online_player_table;
            connected_player_entry = find_connected_player_entry(*(uint8 *)(value_22 + online_player_table + 28));
            connected_player_entry_2 = connected_player_entry;
            value_23 = 0;
            if (connected_player_entry && AT(uint8, remote_player_record, 30))
                value_23 = AT(uint8, connected_player_entry, 2) == 0;
            is_remote_body_valid_2 = is_remote_body_valid(remote_player_record, AT(uint64, value_298, 24));
            if (value_23)
                ++AT(uint32, online_player_table, 12836);
            value_20 = remote_player_record_21;
            if (connected_player_entry_2 == 0 || value_23 || is_remote_body_valid_2 == 0) {
                release_player_body_outfit(remote_player_record);
                text = "gone already";
                if (is_remote_body_valid_2) {
                    current_online_player_table_2 = online_player_table;
                    value_24 = 0;
                    value_25 = online_player_table + 10504;
                    value_26 = 1;
                    for (k = 0; k != 496; k += 16) {
                        if (*(uint64 *)(online_player_table + k + 10520) || (value_27 = value_26, !*(uint64 *)(value_25 + 16LL * value_24)))
                            value_27 = value_24;
                        ++value_26;
                        value_24 = value_27;
                    }
                    value_28 = 16LL * value_24;
                    AT(uint64, value_25, value_28) = AT(uint64, remote_player_record, 16);
                    *(uint32 *)(current_online_player_table_2 + value_28 + 10512) = AT(uint32, remote_player_record, 24);
                    delete_entity_by_handle((int128 *)remote_player_record);
                    text = "deleted";
                    ++AT(uint32, online_player_table, 12828);
                }
                text_2 = "player gone";
                if (connected_player_entry_2)
                    text_2 = "its ped was lost";
                if (value_23)
                    text_2 = "respawned";
                write_log_line("rv: body of #%d %s (%s)", AT(uint8, remote_player_record, 28), text, text_2, *(double *)vector_1.m128_u64,
                               *(double *)vector_2.m128_u64, *(double *)vector_3.m128_u64, amount_1);
                clear_entity_shared_record(j);
                memset((void *)remote_player_record, 0, 0x128u);
                value_20 = remote_player_record_21;
            }
        }
    }
    if (online_local_packet) {
        value_29 = AT(uint32, online_local_packet, 6656);
        vector_3.m128_u64[0] = 0x404E000000000000LL;
        vector_3.m128_u64[1] = 0x404E000000000000LL;
        vector_2.m128_i32[0] = 0x80000000;
        vector_2.m128_i32[1] = 0x80000000;
        vector_2.m128_i32[2] = 0x80000000;
        vector_2.m128_i32[3] = 0x80000000;
        value_30 = 128;
        memset(&vector_43, 0, sizeof(vector_43));
        memset(&vector_42, 0, sizeof(vector_42));
        memset(&vector_41, 0, sizeof(vector_41));
        memset(&vector_40, 0, sizeof(vector_40));
        memset(&vector_39, 0, sizeof(vector_39));
        memset(&vector_38, 0, sizeof(vector_38));
        memset(&vector_37, 0, sizeof(vector_37));
        memset(&vector_36, 0, sizeof(vector_36));
        if (value_29 < 0x80)
            value_30 = value_29;
        AT(uint32, online_local_packet, 6656) = 0;
        value_31 = 0;
        value_32 = 48 * value_30;
        LOW32(current_remote_interpolation_data_3) = value_20 + 1500;
        vector_51 = vector_3;
        vector_48 = vector_2;
        while (value_32 != value_31) {
            remote_player_record_2 = find_remote_player_record(AT(uint8, online_local_packet, value_31));
            if (remote_player_record_2) {
                remote_player_record_3 = remote_player_record_2;
                if ((uint32)is_remote_body_valid(remote_player_record_2, AT(uint64, value_298, 24))) {
                    if (AT(uint8, remote_player_record_3, 266) && !(uint32)is_player_link_ready(AT(uint8, online_local_packet, value_31))) {
                        value_33 = *(uint32 *)(online_local_packet + value_31 + 4);
                        if (value_33 && !AT(uint32, remote_player_record_3, 88)) {
                            set_remote_body_weapon((int128 *)remote_player_record_3, value_33, remote_player_record_21);
                        } else {
                            vector_46 = (Vec128) * (uint64 *)(online_local_packet + value_31 + 32);
                            vector_2.m128_u64[0] = 0x404E000000000000LL;
                            *(uint64 *)&wide_6 = v_cvtpd2ps((Vec128)v_fmadd213pd(v_cvtps2pd(vector_46), (Vec128)vector_51,
                                                                                 *(Vec128 *)(online_local_packet + value_31 + 8)))
                                                     .m128_u64[0];
                            amount_2 =
                                60.0 * *(float *)(online_local_packet + value_31 + 40) + *(double *)(online_local_packet + value_31 + 24);
                            *((float *)&wide_6 + 2) = amount_2;
                            get_entity_coords_3d(AT(uint64, remote_player_record_3, 16), &wide_5);
                            if (!AT(uint8, remote_player_record_3, 221)) {
                                HIGH32(amount_3) = HIGH32(vector_46.m128d_f64[0]) ^ vector_48.m128_i32[1];
                                LOW32(value_34) = HIGH32(vector_46.m128d_f64[0]);
                                HIGH32(value_34) = HIGH32(vector_46.m128d_f64[0]);
                                vector_2.m128_u64[0] = value_34;
                                vector_3.m128_i32[1] = HIGH32(vector_46.m128d_f64[0]);
                                vector_3.m128_i32[0] = maxf(sqrtf((float)(*(float *)vector_46.m128d_f64 * *(float *)vector_46.m128d_f64) +
                                                                  (float)(vector_2.m128_f32[0] * vector_2.m128_f32[0])),
                                                            0.001);
                                *(float *)&amount_3 =
                                    AS_FLOAT(LOW32(vector_46.m128d_f64[0]) ^ vector_48.m128_i32[0]) / vector_3.m128_f32[0];
                                vector_2.m128_f32[0] = *((float *)vector_46.m128d_f64 + 1) / vector_3.m128_f32[0];
                                LOW32(vector_46.m128d_f64[0]) =
                                    AS(_DWORD, atan2_approx(AS(vec_f4, amount_3), AS(vec_f4, *(double *)vector_2.m128_u64)));
                                set_ped_heading((int128 *)remote_player_record_3, *(float *)vector_46.m128d_f64);
                                current_remote_interpolation_data = current_remote_interpolation_data_3;
                                AT(uint32, remote_player_record_3, 148) = LOW32(vector_46.m128d_f64[0]);
                                AT(uint32, remote_player_record_3, 80) = current_remote_interpolation_data;
                                AT(uint8, remote_player_record_3, 44) = 1;
                                if (!AT(uint8, remote_player_record_3, 221)) {
                                    connected_player_entry_3 = find_connected_player_entry(AT(uint8, remote_player_record_3, 28));
                                    if (connected_player_entry_3) {
                                        if (!AT(uint8, connected_player_entry_3, 7)) {
                                            *(uint64 *)&vector_46.m128d_f64[0] = connected_player_entry_3;
                                            if ((uint32)is_body_task_feature_enabled()) {
                                                require_task_support_2 = require_task_support(remote_player_record_3);
                                                amount_4 = vector_46.m128d_f64[0];
                                                if (require_task_support_2) {
                                                    AT(uint32, remote_player_record_3, 140) = DWORD2(wide_6);
                                                    AT(uint64, remote_player_record_3, 132) = wide_6;
                                                    value_19 = *(uint8 *)(*(uint64 *)&amount_4 + 3LL) == 0;
                                                    value_39 = remote_player_record_21;
                                                    if (value_19 && (!AT(uint8, remote_player_record_3, 104) ||
                                                                     (uint32)(remote_player_record_21 -
                                                                              AT(uint32, remote_player_record_3, 124)) >= 0x3E8)) {
                                                        AT(uint8, remote_player_record_3, 37) = 0;
                                                        ++AT(uint32, online_local_packet, 8380);
                                                    }
                                                    AT(uint8, remote_player_record_3, 104) = 1;
                                                    AT(uint32, remote_player_record_3, 124) = value_39;
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                            value_35 = value_33;
                            value_36 = *((uint8 *)vector_36.m256_f32 + AT(uint8, online_local_packet, value_31));
                            if (value_36 >= 2u)
                                value_35 = 0;
                            *((uint8 *)vector_36.m256_f32 + AT(uint8, online_local_packet, value_31)) = value_36 + 1;
                            if (!value_33 && value_36 <= 1u)
                                value_35 = AT(uint32, remote_player_record_3, 88);
                            task_remote_ped_movement((int128 *)remote_player_record_3, value_35, (float *)&wide_5, (float *)&wide_6);
                            ++AT(uint32, online_local_packet, 8324);
                            queue_position_fix(AT(uint64, remote_player_record_3, 16), &wide_5, value_37);
                            if ((uint32)get_ped_target_entity((int128 *)remote_player_record_3, &point_distance_6)) {
                                value_38 = point_distance_6;
                                if (AT(uint8, remote_player_record_3, 45)) {
                                    current_online_local_packet = online_local_packet;
                                    if ((int)point_distance_6 < AT(uint32, remote_player_record_3, 96))
                                        ++AT(uint32, online_local_packet, 8328);
                                } else {
                                    current_online_local_packet = online_local_packet;
                                }
                                AT(uint32, remote_player_record_3, 96) = value_38;
                                AT(uint8, remote_player_record_3, 45) = 1;
                                AT(uint32, current_online_local_packet, 8368) = value_38;
                            }
                        }
                    }
                }
            }
            value_20 = remote_player_record_21;
            value_31 += 48;
        }
        for (m = 0; m != 32; ++m) {
            current_online_player_table_3 = online_player_table;
            if (!*(uint8 *)(online_player_table + 296 * m + 29))
                continue;
            remote_player_record_4 = online_player_table + 296 * m;
            if (!AT(uint32, remote_player_record_4, 108))
                continue;
            connected_player_entry_4 = find_connected_player_entry(AT(uint8, remote_player_record_4, 28));
            is_remote_body_valid_3 = is_remote_body_valid(remote_player_record_4, AT(uint64, current_online_player_table_3, 12816));
            value_20 = remote_player_record_21;
            if (!is_remote_body_valid_3)
                goto LABEL_106;
            require_task_support_3 = require_task_support(remote_player_record_4);
            value_20 = remote_player_record_21;
            if (!connected_player_entry_4 || !require_task_support_3 || AT(uint8, connected_player_entry_4, 7) ||
                AT(uint8, connected_player_entry_4, 2))
                goto LABEL_106;
            call_ped_boolean_native_2 = call_ped_boolean_native(NATIVE_IS_PED_SHOOTING, (int128 *)remote_player_record_4);
            value_40 = AT(uint8, remote_player_record_4, 100);
            if (call_ped_boolean_native_2) {
                if (!value_40) {
                    value_20 = remote_player_record_21;
                    AT(uint8, remote_player_record_4, 101) = 1;
                LABEL_117:
                    if ((uint32)(value_20 - AT(uint32, remote_player_record_4, 116)) > 0x95)
                        goto LABEL_106;
                    continue;
                }
                value_20 = remote_player_record_21;
                if (AT(uint8, remote_player_record_4, 101) &&
                    (uint32)(remote_player_record_21 - AT(uint32, remote_player_record_4, 120)) <= 0x63) {
                    AT(uint8, remote_player_record_4, 101) = 1;
                    goto LABEL_120;
                }
                AT(uint8, remote_player_record_4, 100) = --value_40;
                AT(uint8, remote_player_record_4, 102) = 0;
                AT(uint32, remote_player_record_4, 120) = value_20;
                AT(uint32, remote_player_record_4, 116) = value_20;
                ++AT(uint32, online_local_packet, 8384);
            } else {
                value_20 = remote_player_record_21;
            }
            AT(uint8, remote_player_record_4, 101) = call_ped_boolean_native_2;
            if (!value_40)
                goto LABEL_117;
        LABEL_120:
            if ((uint32)(value_20 - AT(uint32, remote_player_record_4, 116)) >= 0x258) {
                value_41 = value_40;
                ++AT(uint32, online_local_packet, 8392);
                get_entity_coords_3d(AT(uint64, remote_player_record_4, 16), &wide_6);
                while (1) {
                    value_42 = value_41-- == 0;
                    if (value_42)
                        break;
                    task_remote_ped_movement((int128 *)remote_player_record_4, AT(uint32, remote_player_record_4, 88), (float *)&wide_6,
                                             (float *)(remote_player_record_4 + 132));
                }
                value_20 = remote_player_record_21;
                value_43 = AT(uint8, remote_player_record_4, 102) + 1;
                AT(uint8, remote_player_record_4, 102) = value_43;
                if (value_43 == 3)
                    AT(uint32, remote_player_record_4, 128) = value_20;
                ++AT(uint32, online_local_packet, 8388);
            LABEL_106:
                AT(uint8, remote_player_record_4, 100) = 0;
                AT(uint32, remote_player_record_4, 108) = 0;
                AT(uint8, remote_player_record_4, 37) = 0;
                continue;
            }
        }
    }
    current_online_player_table_4 = online_player_table;
    for (n = 1184; n != 1216; ++n) {
        value_44 = *(uint8 *)(current_online_player_table_4 + 8 * n);
        if (value_44) {
            connected_player_entry_5 = find_connected_player_entry(value_44);
            value_20 = remote_player_record_21;
            if (!connected_player_entry_5)
                *(uint8 *)(current_online_player_table_4 + 8 * n) = 0;
        }
    }
    value_45 = AT(uint32, current_online_player_table_4, 12808);
    value_46 = current_online_player_table_4 + 11036;
    vector_4.m128_u64[0] = 0;
    value_47 = 0;
    vector_46.m128d_f64[0] = 0.0;
    while (value_47 != value_45) {
        vector_51.m128_i32[0] = vector_4.m128_i32[0];
        value_48 = *(uint8 *)(current_online_player_table_4 + 11016 + 56 * value_47);
        current_remote_interpolation_data_3 = current_online_player_table_4 + 11016 + 56 * value_47;
        remote_player_record_5 = find_remote_player_record(value_48);
        value_20 = remote_player_record_21;
        value_49 = remote_player_record_5 != 0;
        for (ii = 0; ii <= 0x1F && !value_49; ++ii)
            value_49 = *(uint8 *)(current_online_player_table_4 + 8 * ii + 9472) == value_48 &&
                       (uint32)(remote_player_record_21 - *(uint32 *)(current_online_player_table_4 + 8 * ii + 9476)) < 0x7D0;
        vector_4.m128_u64[0] = vector_51.m128_u32[0];
        value_50 = 0;
        for (jj = 0; jj != 3; ++jj) {
            vector_3.m128_i32[1] = HIGH32(value_1);
            vector_3.m128_f32[0] = *(double *)(value_298 + 8 * jj + 72);
            vector_2.m128_u64[0] = *(uint32 *)(value_46 + 4 * jj);
            vector_2.m128_f32[0] = vector_2.m128_f32[0] - vector_3.m128_f32[0];
            *(float *)&value_50 = (float)(vector_2.m128_f32[0] * vector_2.m128_f32[0]) + *(float *)&value_50;
        }
        if (!value_49) {
            value_51 = *(uint64 *)&vector_46.m128d_f64[0] == 0 || vector_51.m128_f32[0] > *(float *)&value_50;
            if (!value_51)
                value_50 = vector_51.m128_u32[0];
            amount_5 = vector_46.m128d_f64[0];
            if (value_51)
                amount_5 = *(double *)&current_remote_interpolation_data_3;
            vector_4.m128_u64[0] = value_50;
            vector_46.m128d_f64[0] = amount_5;
        }
        ++value_47;
        value_46 += 56;
    }
    LOW32(point_distance) = 0x80000000;
    DWORD1(point_distance) = 0x80000000;
    DWORD2(point_distance) = 0x80000000;
    HIGH32(point_distance) = 0x80000000;
    value_52 = value_298;
    current_remote_interpolation_data_2 = 0;
    value_289 = value_20 + 12000;
    value_290 = value_20 + 300;
    wide_4 = point_distance;
LABEL_153:
    if (current_remote_interpolation_data_2 < (uint32)value_45) {
        if (!AT(uint8, value_52, 50))
            goto LABEL_545;
        current_remote_interpolation_data_3 = current_remote_interpolation_data_2;
        vector_51.m128_u64[0] = current_online_player_table_4 + 56 * current_remote_interpolation_data_2 + 11016;
        if (vector_51.m128_u64[0] != *(uint64 *)&vector_46.m128d_f64[0])
            goto LABEL_156;
        value_57 = 0;
        value_58 = *(uint8 *)vector_51.m128_u64[0];
        LOW32(value_59) = -1;
        while (value_57 != 32) {
            if (*(uint8 *)(current_online_player_table_4 + 8 * value_57 + 9472) == value_58)
                LOW32(value_59) = value_57;
            ++value_57;
        }
        if ((int)value_59 < 0) {
            for (kk = 0; kk <= 0x1F && (int)value_59 < 0; ++kk) {
                if (!*(uint8 *)(current_online_player_table_4 + 8 * kk + 9472))
                    LOW32(value_59) = kk;
            }
            if ((int)value_59 < 0)
                goto LABEL_156;
            value_59 = (uint32)value_59;
        } else {
            value_59 = (uint32)value_59;
            if ((uint32)(value_20 - *(uint32 *)(current_online_player_table_4 + 8LL * (uint32)value_59 + 9476)) < 0x7D0)
                goto LABEL_156;
        }
        *(uint8 *)(current_online_player_table_4 + 8 * value_59 + 9472) = value_58;
        *(uint32 *)(current_online_player_table_4 + 8 * value_59 + 9476) = value_20;
        value_60 = AT(uint64, value_298, 64);
        value_61 = *(uint32 *)(vector_51.m128_u64[0] + 12);
        if (value_61) {
            value_62 = AT(uint32, current_online_player_table_4, 10496);
            if (value_62 >= 0x10)
                value_62 = 16;
            value_63 = 0;
            value_64 = 16 * value_62 + 16LL;
            while (1) {
                value_65 = value_63 + 16;
                if (value_64 == value_63 + 16)
                    break;
                value_19 = *(uint32 *)(current_online_player_table_4 + value_63 + 10240) == value_61;
                value_63 += 16;
                if (value_19) {
                    loaded_ped_model = *(uint64 *)(current_online_player_table_4 + value_65 + 10232);
                    goto LABEL_238;
                }
            }
            loaded_ped_model = find_loaded_ped_model(value_61);
            current_online_player_table_5 = online_player_table;
            value_66 = AT(uint32, online_player_table, 10496);
            if (value_66 > 0xF)
                value_66 = value_61 & 0xF;
            else
                AT(uint32, online_player_table, 10496) = value_66 + 1;
            value_78 = 16LL * value_66;
            *(uint32 *)(current_online_player_table_5 + value_78 + 10240) = value_61;
            *(uint64 *)(current_online_player_table_5 + value_78 + 10248) = loaded_ped_model;
        } else {
            loaded_ped_model = 0;
        }
    LABEL_238:
        loaded_ped_model_2 = loaded_ped_model;
        loaded_ped_model_3 = 0;
        if (loaded_ped_model == value_60)
            loaded_ped_model_2 = 0;
        if (loaded_ped_model_2) {
            value_79 = *(uint8 *)vector_51.m128_u64[0];
            if ((uint32)is_usable_ped_model(loaded_ped_model_2)) {
                loaded_ped_model_3 = loaded_ped_model;
                if ((uint32)has_model_loaded(loaded_ped_model_2))
                    goto LABEL_246;
                if ((int)find_player_model_slot(value_79, 0) < 0) {
                    player_model_slot = find_player_model_slot(value_79, 1);
                    request_model(loaded_ped_model_2);
                    current_online_player_table_6 = online_player_table;
                    value_80 = remote_player_record_21;
                    value_81 = 16LL * player_model_slot;
                    *(uint8 *)(online_player_table + value_81 + 9728) = value_79;
                    *(uint8 *)(current_online_player_table_6 + value_81 + 9729) = 1;
                    *(uint64 *)(current_online_player_table_6 + value_81 + 9736) = loaded_ped_model_2;
                    *(uint32 *)(current_online_player_table_6 + value_81 + 9732) = value_80;
                }
            }
            loaded_ped_model_3 = 0;
        }
    LABEL_246:
        value_82 = 0;
        player_model_slot_2 = find_player_model_slot(*(uint8 *)vector_51.m128_u64[0], 0);
        if (player_model_slot_2 >= 0)
            value_82 = remote_player_record_21 - *(uint32 *)(online_player_table + 16LL * (uint32)player_model_slot_2 + 9732);
        if (loaded_ped_model_2 && !loaded_ped_model_3 && value_82 < 0x2710)
            goto LABEL_156;
        if (online_player_bodies) {
            value_83 = 0;
            player_outfit_slot_2 = find_player_outfit_slot(*(uint8 *)vector_51.m128_u64[0], 0);
            if (player_outfit_slot_2)
                value_83 = player_outfit_slot_2[1] != 0;
        } else {
            value_83 = 0;
        }
        value_84 = value_83 || loaded_ped_model_3 == 0;
        if (value_83 || loaded_ped_model_3 == 0 || value_82 > 0x3A97) {
            value_88 = loaded_ped_model_3 == 0;
            if (!value_83 && loaded_ped_model_3 != 0)
                loaded_ped_model_3 = 0;
            if (!loaded_ped_model_3)
                loaded_ped_model_3 = value_60;
            if ((uint32)is_online_feature_enabled(1)) {
                is_usable_ped_model_2 = is_usable_ped_model(loaded_ped_model_3);
                current_online_player_table_8 = online_player_table;
                if (is_usable_ped_model_2) {
                    value_89 = value_84 ^ value_88;
                    pointer_3 = (uint8 *)(online_player_table + 29);
                    value_90 = 0;
                    for (mm = -1; value_90 <= 0x1F && mm < 0; mm = value_90++ | value_91) {
                        value_91 = -(*pointer_3 != 0);
                        pointer_3 += 296;
                    }
                    LOW32(wide_5) = 0;
                    *(uint64 *)&point_distance = 0;
                    value_92 = 12880;
                    wide_6 = 0u;
                    if (mm >= 0) {
                        *(uint64 *)&point_distance = *(uint32 *)(vector_51.m128_u64[0] + 32);
                        vector_48.m128_u64[0] = vector_51.m128_u64[0] + 20;
                        spawn_outfitted_ped_copy_2 =
                            spawn_outfitted_ped_copy(loaded_ped_model_3, vector_51.m128_u64[0] + 20, &wide_6, *(double *)&point_distance);
                        if (spawn_outfitted_ped_copy_2) {
                            spawn_outfitted_ped_copy_3 = spawn_outfitted_ped_copy_2;
                            if (spawn_outfitted_ped_copy_2 != AT(uint64, value_298, 24)) {
                                if ((uint32)get_pool_handle_of_pointer(GAME_E0ECE80, spawn_outfitted_ped_copy_2, &wide_5)) {
                                    current_online_player_table_9 = online_player_table;
                                    value_93 = 296LL * (uint32)mm;
                                    value_94 = online_player_table + value_93;
                                    memset((void *)(online_player_table + value_93), 0, 0x128u);
                                    *(uint8 *)(current_online_player_table_9 + value_93 + 29) = 1;
                                    value_95 = vector_48.m128_u64[0];
                                    *(uint8 *)(current_online_player_table_9 + value_93 + 28) = *(uint8 *)vector_51.m128_u64[0];
                                    *(uint64 *)(current_online_player_table_9 + value_93 + 16) = spawn_outfitted_ped_copy_3;
                                    value_96 = value_94;
                                    *(uint32 *)(current_online_player_table_9 + value_93 + 24) = wide_5;
                                    AT(uint128, current_online_player_table_9, value_93) = wide_6;
                                    *(uint64 *)(current_online_player_table_9 + value_93 + 152) = *(uint64 *)value_95;
                                    *(uint32 *)(current_online_player_table_9 + value_93 + 160) = AT(uint32, value_95, 8);
                                    store_remote_attachment(mm, &wide_6);
                                    set_ped_invincible_for_sync((uint64 *)value_96, 0);
                                    *(uint32 *)(current_online_player_table_9 + value_93 + 248) = remote_player_record_21;
                                    if ((value_89 & 1) != 0)
                                        ++AT(uint32, online_player_table, 12840);
                                    pointer_4 = (uint8 *)vector_51.m128_u64[0];
                                    value_97 = *(uint8 *)vector_51.m128_u64[0];
                                    if ((uint32)are_outfit_functions_usable()) {
                                        player_outfit_slot_3 = find_player_outfit_slot(value_97, 0);
                                        remote_player_record_9 = remote_player_record_21;
                                        if (player_outfit_slot_3) {
                                            player_outfit_slot_4 = (int64)player_outfit_slot_3;
                                            outfit_piece_words_2 =
                                                read_outfit_piece_words(player_outfit_slot_3, &vector_36, remote_player_record_21);
                                            free_player_outfit_entries(player_outfit_slot_4);
                                            AT(uint8, player_outfit_slot_4, 541) = 0;
                                            AT(uint32, player_outfit_slot_4, 1820) = 0;
                                            AT(uint32, player_outfit_slot_4, 1856) = 0;
                                            if (outfit_piece_words_2) {
                                                outfit_checksum_4 = compute_outfit_checksum(&vector_36, outfit_piece_words_2);
                                                pointer_4 = (uint8 *)vector_51.m128_u64[0];
                                                if ((uint32)apply_remote_outfit((uint8 *)player_outfit_slot_4, &vector_36,
                                                                                outfit_piece_words_2, outfit_checksum_4, 0,
                                                                                remote_player_record_9))
                                                    apply_and_cache_outfit(value_96 + 252, player_outfit_slot_4, &vector_36,
                                                                           outfit_piece_words_2, remote_player_record_9);
                                            }
                                        }
                                    } else {
                                        remote_player_record_9 = remote_player_record_21;
                                    }
                                    AT(uint32, value_96, 272) = remote_player_record_9;
                                    release_player_model_slot(*pointer_4);
                                    value_92 = 12824;
                                }
                            }
                        }
                    }
                    ++AT(uint32, online_player_table, value_92);
                    goto LABEL_156;
                }
            } else {
                current_online_player_table_8 = online_player_table;
            }
            ++AT(uint32, current_online_player_table_8, 12880);
        } else {
            value_85 = *(uint8 *)vector_51.m128_u64[0];
            if ((int)find_player_model_slot(*(uint8 *)vector_51.m128_u64[0], 0) < 0) {
                player_model_slot_3 = find_player_model_slot(value_85, 1);
                current_online_player_table_7 = online_player_table;
                value_86 = remote_player_record_21;
                value_87 = 16LL * player_model_slot_3;
                *(uint8 *)(online_player_table + value_87 + 9728) = value_85;
                *(uint32 *)(current_online_player_table_7 + value_87 + 9732) = value_86;
            }
        }
    LABEL_156:
        pointer_1 = (uint8 *)vector_51.m128_u64[0];
        remote_player_record_6 = find_remote_player_record(*(uint8 *)vector_51.m128_u64[0]);
        value_20 = remote_player_record_21;
        value_52 = value_298;
        current_remote_interpolation_data_2 = current_remote_interpolation_data_3;
        if (!remote_player_record_6)
            goto LABEL_545;
        remote_player_record_7 = (uint64 *)remote_player_record_6;
        *(uint64 *)&remote_player_record_19 = remote_player_record_6;
        online_current_step_name = "body: dress";
        is_remote_body_valid_4 = is_remote_body_valid(remote_player_record_6, AT(uint64, value_298, 24));
        vector_48.m128_i32[0] = is_remote_body_valid_4;
        if (is_remote_body_valid_4 && *((uint8 *)remote_player_record_7 + 266) &&
            !is_player_turn_this_frame(((int64)remote_player_record_7 - online_player_table) / 296))
            goto LABEL_497;
        value_53 = *pointer_1;
        vector_49.m128_u64[0] = remote_player_record_19 + 252;
        are_outfit_functions_usable_2 = are_outfit_functions_usable();
        vector_47.m128_i32[0] = value_53;
        if (!are_outfit_functions_usable_2) {
            LOW8(value_54) = 1;
            value_55 = 0;
            vector_44.m128_i8[0] = is_remote_body_valid_4;
            pointer_2 = 0;
            vector_50.m128_i32[0] = value_54;
            goto LABEL_465;
        }
        player_outfit_slot = find_player_outfit_slot(value_53, 0);
        pointer_2 = player_outfit_slot;
        LOW8(player_outfit_slot) = player_outfit_slot == 0;
        value_55 = !(uint8)player_outfit_slot;
        if ((is_remote_body_valid_4 == 0) | (uint8)player_outfit_slot) {
            current_remote_interpolation_data_2 = current_remote_interpolation_data_3;
            LOW8(player_outfit_slot) = 1;
            vector_44.m128_i8[0] = is_remote_body_valid_4;
        LABEL_206:
            vector_50.m128_i32[0] = (int)player_outfit_slot;
            goto LABEL_465;
        }
        outfit_piece_words = read_outfit_piece_words(pointer_2, &vector_36, remote_player_record_21);
        if (!outfit_piece_words) {
            current_remote_interpolation_data_2 = current_remote_interpolation_data_3;
            LOW32(player_outfit_slot) = 1;
            vector_44.m128_i8[0] = 1;
            value_55 = 1;
            goto LABEL_206;
        }
        vector_44.m128_i8[0] = 1;
        vector_45.m128_i32[0] = outfit_piece_words;
        outfit_checksum = compute_outfit_checksum(&vector_36, outfit_piece_words);
        value_19 = *((uint8 *)remote_player_record_7 + 267) == 0;
        remote_player_record_8 = remote_player_record_21;
        current_remote_interpolation_data_2 = current_remote_interpolation_data_3;
        outfit_checksum_2 = outfit_checksum;
        pointer_25 = pointer_2;
        if (value_19 || !*((uint8 *)remote_player_record_7 + 266) || !pointer_2[2] || *((uint32 *)pointer_2 + 2) != outfit_checksum ||
            pointer_2[547] ||
            *((uint8 *)remote_player_record_7 + 264) &&
                (!*((uint8 *)remote_player_record_7 + 265) ||
                 (uint32)(remote_player_record_21 - *((uint32 *)remote_player_record_7 + 65)) < 0x3E8) ||
            (uint32)(remote_player_record_21 - *((uint32 *)pointer_2 + 456)) < 0x3E8) {
            goto LABEL_168;
        }
        *((uint32 *)pointer_2 + 456) = remote_player_record_21;
        value_114 = *((uint32 *)pointer_2 + 458);
        if (value_114 && remote_player_record_8 - *((uint32 *)pointer_2 + 457) >= 0x4E20) {
            *((uint32 *)pointer_2 + 458) = value_114 - 1;
            *((uint32 *)pointer_2 + 457) = remote_player_record_8;
        }
        own_outfit_checksum = compute_own_outfit_checksum(remote_player_record_7);
        if (!own_outfit_checksum)
            goto LABEL_415;
        own_outfit_checksum_2 = own_outfit_checksum;
        if (own_outfit_checksum == *((uint32 *)pointer_2 + 455) || *((uint32 *)pointer_2 + 458) > 5u)
            goto LABEL_415;
        vector_50.m128_i32[0] = outfit_checksum_2;
        remote_player_record_20 = remote_player_record_7;
        ped_items_to_buffer_2 = read_ped_items_to_buffer(remote_player_record_7, &wide_6);
        *((uint32 *)pointer_2 + 455) = own_outfit_checksum_2;
        value_115 = 0;
        value_116 = 0;
        value_292 = 0;
        value_117 = ped_items_to_buffer_2 & (uint32) ~(ped_items_to_buffer_2 >> 31);
        value_118 = wide_6 + 4;
        pointer_24 = (uint8 *)wide_6;
        *(uint64 *)&ped_items_to_buffer_7 = wide_6 + 4;
        while (1) {
            if (value_116 >= pointer_25[541]) {
                ped_items_to_buffer_4 = ped_items_to_buffer_2;
                value_134 = 0;
                value_135 = value_115;
                value_293 = 0;
                value_297 = value_115;
                *(uint64 *)&ped_items_to_buffer_7 = ped_items_to_buffer_2;
                value_136 = (uint32)value_115 & ~((int)value_115 >> 31);
                while (value_134 < ped_items_to_buffer_4 && value_135 <= 103) {
                    value_137 = 0;
                    pointer_12 = &pointer_24[16 * value_134];
                    while (value_136 != value_137) {
                        value_138 = *(uint32 *)&pointer_25[8 * value_137 + 892];
                        if (*(uint32 *)pointer_12 == value_138 &&
                                *((uint32 *)pointer_12 + 1) == *(uint32 *)&pointer_25[8 * value_137 + 896] ||
                            *((uint32 *)pointer_12 + 3) == value_138)
                            goto LABEL_406;
                        ++value_137;
                    }
                    LOW32(value_137) = value_136;
                LABEL_406:
                    if ((uint32)value_137 == (uint32)value_115) {
                        value_139 = value_135;
                        if (is_local_model_category_two(*(uint32 *)pointer_12)) {
                            value_140 = *(uint32 *)pointer_12;
                            pointer_13 = pointer_25;
                            ++value_293;
                            LOW32(value_115) = value_297;
                            ped_items_to_buffer_4 = ped_items_to_buffer_7;
                            value_135 = value_139 + 1;
                            *(uint32 *)&pointer_25[8 * value_139 + 892] = value_140;
                            *(uint32 *)&pointer_13[8 * value_139 + 896] = *((uint32 *)pointer_12 + 1);
                        } else {
                            LOW32(value_115) = value_297;
                            ped_items_to_buffer_4 = ped_items_to_buffer_7;
                            value_135 = value_139;
                        }
                    }
                    ++value_134;
                }
                value_141 = value_292;
                value_142 = value_293;
                pointer_2 = pointer_25;
                remote_player_record_7 = remote_player_record_20;
                outfit_checksum_2 = vector_50.m128_i32[0];
                value_143 = value_292;
                pointer_25[541] = value_135;
                if (value_142 | value_143) {
                    *((uint32 *)pointer_2 + 2) = 0;
                    value_144 = *((uint32 *)pointer_2 + 458);
                    *((uint32 *)pointer_2 + 458) = value_144 + 1;
                    value_145 = remote_player_record_21;
                    if (value_144)
                        value_145 = *((uint32 *)pointer_2 + 457);
                    *((uint32 *)pointer_2 + 457) = value_145;
                    write_log_line("rv outfit: #%d the game here took %d pieces off his head and put %d on: put right", *pointer_2,
                                   value_141, value_142);
                }
            LABEL_415:
                remote_player_record_8 = remote_player_record_21;
            LABEL_168:
                value_56 = *((uint8 *)remote_player_record_7 + 264);
                if (!value_56) {
                    if (!*((uint8 *)remote_player_record_7 + 267))
                        goto LABEL_208;
                    goto LABEL_213;
                }
                if (*((uint8 *)remote_player_record_7 + 265) &&
                    remote_player_record_8 - *((uint32 *)remote_player_record_7 + 65) >= 0x3E8 &&
                    (!*((uint8 *)remote_player_record_7 + 267) || *((uint32 *)pointer_2 + 2) != outfit_checksum_2)) {
                    release_body_outfit((uint32 *)vector_49.m128_u64[0]);
                    remote_player_record_8 = remote_player_record_21;
                    value_56 = *((uint8 *)remote_player_record_7 + 264);
                }
                if (*((uint8 *)remote_player_record_7 + 267))
                    goto LABEL_212;
                if (value_56)
                    goto LABEL_464;
            LABEL_208:
                outfit_checksum_3 = outfit_checksum_2;
                value_67 = vector_45.m128_i32[0];
                vector_50.m128_i32[0] = outfit_checksum_3;
                if ((uint32)apply_remote_outfit(pointer_2, &vector_36, vector_45.m128_u32[0], outfit_checksum_3, 0, remote_player_record_8))
                    apply_and_cache_outfit(vector_49.m128_i64[0], pointer_2, &vector_36, value_67, remote_player_record_21);
                if (!*((uint8 *)remote_player_record_7 + 267))
                    goto LABEL_464;
                value_56 = *((uint8 *)remote_player_record_7 + 264);
                remote_player_record_8 = remote_player_record_21;
                outfit_checksum_2 = vector_50.m128_i32[0];
            LABEL_212:
                if (value_56)
                    goto LABEL_464;
            LABEL_213:
                if (!*((uint8 *)remote_player_record_7 + 266) &&
                    remote_player_record_8 - *((uint32 *)remote_player_record_7 + 64) >= 0x2EE1) {
                    value_68 = vector_49.m128_u64[0];
                    value_69 = vector_45.m128_i32[0];
                    *((uint32 *)remote_player_record_7 + 64) = remote_player_record_8;
                    apply_and_cache_outfit(value_68, pointer_2, &vector_36, value_69, remote_player_record_8);
                    if (!*((uint8 *)remote_player_record_7 + 267) || *((uint8 *)remote_player_record_7 + 264))
                        goto LABEL_464;
                }
                if (!*((uint8 *)remote_player_record_7 + 266))
                    goto LABEL_464;
                if (pointer_2[2] && *((uint32 *)pointer_2 + 2) == outfit_checksum_2 && !pointer_2[547]) {
                    if (*((uint32 *)pointer_2 + 139) == outfit_checksum_2 && pointer_2[544] && pointer_2[543] == 2) {
                        outfit_tail_block =
                            parse_outfit_tail_block(&vector_36, vector_45.m128_i32[0], (int *)&wide_5, &point_distance_6, &wide_6);
                        if (outfit_tail_block) {
                            outfit_tail_block_2 = outfit_tail_block;
                            vector_50.m128_u64[0] = (uint32)(outfit_tail_block - 1);
                            text_5 = (char *)&wide_6 + 12 * vector_50.m128_u64[0];
                            if (pointer_2[3] &&
                                !(uint32)memcmp(pointer_2 + 12, (int128 *)((char *)&wide_6 + 12 * vector_50.m128_u64[0]), 0xCu)) {
                                if (!pointer_2[4]) {
                                    if ((uint32)apply_outfit_handle_to_ped(text_5)) {
                                        dress_copy_with_items(vector_49.m128_i64[0], &vector_36, vector_45.m128_i32[0],
                                                              remote_player_record_21);
                                        pointer_2[4] = 1;
                                        ++*(uint32 *)((char *)0x1934CLL + online_player_bodies);
                                    } else if ((uint32)(remote_player_record_21 - *((uint32 *)pointer_2 + 6)) >= 0x61A9) {
                                        pointer_2[4] = 2;
                                    }
                                }
                            } else {
                                apply_remote_overlays(pointer_2, &wide_6, outfit_tail_block_2);
                                value_123 = pointer_2[2033];
                                AT(uint64, pointer_2, 12) = *(uint64 *)text_5;
                                *((uint32 *)pointer_2 + 5) = *((uint32 *)text_5 + 2);
                                *((uint32 *)pointer_2 + 6) = remote_player_record_21;
                                pointer_2[4] = 2 * !_bittest(&value_123, vector_50.m128_u32[0]);
                                pointer_2[3] = 1;
                            }
                        }
                    } else {
                        apply_remote_outfit(pointer_2, &vector_36, vector_45.m128_u32[0], outfit_checksum_2, 1, remote_player_record_21);
                    }
                    goto LABEL_464;
                }
                value_70 = pointer_2[547];
                remote_player_record_20 = remote_player_record_7;
                if (value_70)
                    goto LABEL_222;
                if (!(uint32)apply_remote_outfit(pointer_2, &vector_36, vector_45.m128_u32[0], outfit_checksum_2, 0,
                                                 remote_player_record_21))
                    goto LABEL_443;
                value_70 = pointer_2[547];
                if (value_70) {
                LABEL_222:
                    value_71 = remote_player_record_21;
                    value_72 = remote_player_record_21 - *((uint32 *)pointer_2 + 141);
                    if (value_70 == 1) {
                        value_73 = 3;
                        if (value_72 < 0x1F5)
                            value_73 = 15;
                        value_42 = value_72 < 0x1389;
                        remote_player_record_7 = remote_player_record_20;
                        LOW8(ped_items_to_buffer_7) = value_42;
                        goto LABEL_226;
                    }
                    ped_items_to_buffer = read_ped_items_to_buffer(remote_player_record_20, &wide_6);
                    value_99 = pointer_2[545];
                    value_100 = 0;
                    value_101 = 1;
                    while (value_100 < value_99 && value_101) {
                        pointer_5 = (uint32 *)(wide_6 + 4);
                        pointer_6 = &pointer_2[12 * value_100 + 1724];
                        for (nn = 0; (ped_items_to_buffer & ~(ped_items_to_buffer >> 31)) != nn; ++nn) {
                            if (*(pointer_5 - 1) == *(uint32 *)pointer_6 && *pointer_5 == *((uint32 *)pointer_6 + 1))
                                goto LABEL_298;
                            pointer_5 += 4;
                        }
                        nn = ped_items_to_buffer & (uint32) ~(ped_items_to_buffer >> 31);
                    LABEL_298:
                        value_101 = nn < ped_items_to_buffer;
                        ++value_100;
                    }
                    value_102 = pointer_2[546];
                    for (i1 = 0; i1 < value_102 && value_101; ++i1) {
                        pointer_7 = (uint32 *)wide_6;
                        value_103 = 0;
                        value_101 = 1;
                        while (value_103 < ped_items_to_buffer && value_101) {
                            value_101 = *pointer_7 != *(uint32 *)&pointer_2[4 * i1 + 1796];
                            ++value_103;
                            pointer_7 += 4;
                        }
                    }
                    value_104 = value_72 <= 0x2BB;
                    remote_player_record_7 = remote_player_record_20;
                    if (!value_104 || (value_105 = 1, value_101)) {
                        text_3 = " (fell)";
                        text_4 = "not worn, dressed whole";
                        if (!*((uint32 *)pointer_2 + 461))
                            text_3 = data_265828;
                        if (value_101)
                            text_4 = "worn";
                        write_log_line("rv outfit: #%d detail: %d on, %d off%s: %s", *pointer_2, value_99, value_102, text_3, text_4,
                                       *(double *)&point_distance, *(double *)vector_2.m128_u64, *(double *)vector_3.m128_u64,
                                       *(double *)vector_4.m128_u64, value_283);
                        if (value_101) {
                            value_106 = pointer_2[541];
                            value_107 = 0;
                            for (i2 = 0;; ++i2) {
                                value_108 = value_107;
                                if (i2 == value_106)
                                    break;
                                value_109 = 1;
                                for (i3 = 0; i3 < pointer_2[546] && value_109; ++i3)
                                    value_109 = *(uint32 *)&pointer_2[8 * i2 + 892] != *(uint32 *)&pointer_2[4 * i3 + 1796];
                                pointer_8 = pointer_2 + 1724;
                                for (i4 = 0; i4 < pointer_2[545] && value_109; ++i4) {
                                    value_109 = *(uint32 *)&pointer_2[8 * i2 + 892] != *pointer_8;
                                    pointer_8 += 3;
                                }
                                if (value_109) {
                                    ++value_107;
                                    *(uint64 *)&pointer_2[8 * value_108 + 892] = *(uint64 *)&pointer_2[8 * i2 + 892];
                                }
                            }
                            value_124 = pointer_2[545];
                            value_125 = (int64)&pointer_2[8 * value_107 + 896];
                            value_126 = 0;
                            pointer_10 = (int *)(pointer_2 + 1728);
                            while (value_124 != value_126) {
                                *(uint32 *)(value_125 + 8 * value_126 - 4) = *(pointer_10 - 1);
                                value_127 = *pointer_10;
                                pointer_10 += 3;
                                *(uint32 *)(value_125 + 8 * value_126++) = value_127;
                            }
                            pointer_2[541] = value_126 + value_107;
                            *((uint32 *)pointer_2 + 2) = *((uint32 *)pointer_2 + 142);
                            *((uint32 *)pointer_2 + 455) = 0;
                            value_128 = 103252;
                        } else {
                            value_128 = 103256;
                        }
                        ++AT(uint32, online_player_bodies, value_128);
                        free_player_outfit_entries(pointer_2);
                        value_105 = value_101;
                    }
                    goto LABEL_377;
                }
                remote_player_record_7 = remote_player_record_20;
                if ((uint8)(pointer_2[541] - 99) < 0x9Eu)
                    goto LABEL_463;
                entity = get_entity_from_handle(remote_player_record_20);
                value_110 = entity ? AT(uint64, entity, 32) : 0LL;
                if (!(uint32)is_valid_pointer(value_110) || AT(uint32, value_110, 612) != -156825994)
                    goto LABEL_463;
                value_129 = pointer_2[541];
                value_130 = vector_45.m128_u32[0];
                value_131 = 0;
                value_132 = 0;
                while (2) {
                    if (value_132 != value_130) {
                        amount_6 = vector_36.m256_f32[2 * value_132];
                        for (i5 = 0; value_129 != i5; ++i5) {
                            if (*(uint64 *)&pointer_2[8 * i5 + 892] ==
                                JOIN64(LOW32(vector_36.m256_f32[2 * value_132 + 1]), LOW32(amount_6))) {
                                if (LOW32(amount_6) == 1381388081)
                                    goto LABEL_463;
                                goto LABEL_395;
                            }
                        }
                        if (LOW32(amount_6) != 1381388081 && value_131 != 6) {
                            value_133 = value_131;
                            pointer_11 = pointer_2 + 1724;
                            ++value_131;
                            value_133 *= 12;
                            *(float *)&pointer_11[value_133] = amount_6;
                            *(float *)&pointer_11[value_133 + 4] = vector_36.m256_f32[2 * value_132 + 1];
                            *(uint32 *)&pointer_11[value_133 + 8] = -15793151;
                        LABEL_395:
                            ++value_132;
                            continue;
                        }
                        goto LABEL_463;
                    }
                    break;
                }
                value_146 = 0;
                pointer_24 = 0;
                while (2) {
                    if (value_146 != value_129) {
                        value_147 = *(uint32 *)&pointer_2[8 * value_146 + 892];
                        value_148 = 0;
                        while (value_130 != value_148) {
                            value_19 = LOW32(vector_36.m256_f32[2 * value_148++]) == value_147;
                            if (value_19) {
                                if (value_147 == 1381388081)
                                    goto LABEL_463;
                                goto LABEL_426;
                            }
                        }
                        if (value_147 != 1381388081 && (uint32)pointer_24 != 6) {
                            value_149 = (int)pointer_24;
                            pointer_24 = (uint8 *)(uint32)((uint32)pointer_24 + 1);
                            *(uint32 *)&pointer_2[4 * value_149 + 1796] = value_147;
                        LABEL_426:
                            ++value_146;
                            continue;
                        }
                        goto LABEL_463;
                    }
                    break;
                }
                if (!value_129)
                    goto LABEL_463;
                value_150 = 0;
                vector_50.m128_i32[0] = outfit_checksum_2;
                if ((int)pointer_24 > 0)
                    value_150 = (uint32)pointer_24;
                value_151 = 0;
                *(uint64 *)&ped_items_to_buffer_7 = value_150;
                value_152 = value_131 == 0 && (uint32)pointer_24 != 0;
                while ((uint64)ped_items_to_buffer_7 != value_151) {
                    if (!(uint32)classify_local_player_model(*(uint32 *)&pointer_2[4 * value_151 + 1796]))
                        value_152 = 0;
                    ++value_151;
                }
                value_153 = 0;
                if (!value_152) {
                LABEL_444:
                    value_154 = vector_45.m128_i32[0];
                    *((uint32 *)pointer_2 + 461) = value_153;
                    preload_outfit_item_assets(&vector_36, value_154);
                    value_155 = 0;
                    value_297 = 12LL * (value_131 & (uint32) ~(value_131 >> 31));
                    value_156 = 1;
                    while (value_297 != value_155) {
                        if (does_clothing_item_exist(*(uint32 *)&pointer_2[value_155 + 1724]))
                            value_156 &= is_local_model_category_range(*(uint32 *)&pointer_2[value_155 + 1724]);
                        else
                            value_156 = 0;
                        value_155 += 12;
                    }
                    for (i6 = 0; (uint64)ped_items_to_buffer_7 != i6; ++i6) {
                        if (does_clothing_item_exist(*(uint32 *)&pointer_2[4 * i6 + 1796]))
                            value_156 &= is_local_model_category_range(*(uint32 *)&pointer_2[4 * i6 + 1796]);
                        else
                            value_156 = 0;
                    }
                    remote_player_record_7 = remote_player_record_20;
                    LOW8(asset_request) = value_156 != 0;
                    for (i7 = 0; i7 < value_131 && asset_request; pointer_2[545] = i7) {
                        value_157 = 12LL * i7;
                        *(uint64 *)&wide_6 = *(uint64 *)&pointer_2[value_157 + 1724];
                        *((uint64 *)&wide_6 + 1) = *(uint32 *)&pointer_2[value_157 + 1732];
                        asset_request = start_asset_request(&wide_6);
                        i7 = ((JOIN64(i7, asset_request) - 1) >> 32) + 1;
                    }
                    value_158 = vector_50.m128_i32[0];
                    pointer_2[546] = (uint8)pointer_24;
                    value_71 = remote_player_record_21;
                    pointer_2[547] = 1;
                    *((uint32 *)pointer_2 + 141) = value_71;
                    *((uint32 *)pointer_2 + 142) = value_158;
                    if (asset_request) {
                        LOW8(ped_items_to_buffer_7) = 1;
                        value_73 = 15;
                    LABEL_226:
                        value_74 = 0;
                        vector_50.m128_u64[0] = (uint64)(pointer_2 + 1724);
                        LOW32(pointer_24) = 1;
                        while (value_74 < pointer_2[545]) {
                            value_75 = vector_50.m128_u64[0] + 12 * value_74;
                            value_76 = 15;
                            do {
                                if (value_76 < value_73) {
                                    *((uint32 *)&wide_5 + value_74) = 0;
                                    goto LABEL_234;
                                }
                                *(uint64 *)&wide_6 = *(uint64 *)value_75;
                                value_77 = AT(uint32, value_75, 8) & 0xFF00FFFF | (value_76 << 16);
                                DWORD2(wide_6) = value_77;
                                handle_to_ped = apply_outfit_handle_to_ped(&wide_6);
                                value_71 = remote_player_record_21;
                                value_76 >>= 1;
                            } while (!handle_to_ped);
                            *((uint32 *)&wide_5 + value_74) = value_77;
                            if (value_77)
                                goto LABEL_235;
                        LABEL_234:
                            LOW32(pointer_24) = 0;
                        LABEL_235:
                            current_remote_interpolation_data_2 = current_remote_interpolation_data_3;
                            remote_player_record_7 = remote_player_record_20;
                            pointer_2 = pointer_25;
                            ++value_74;
                        }
                        if ((uint32)pointer_24) {
                            for (i8 = 0; i8 < pointer_2[546]; ++i8) {
                                if (*((uint32 *)pointer_2 + 461)) {
                                    point_distance = *(uint128 *)remote_player_record_7;
                                    value_98 = *(uint32 *)&pointer_2[4 * i8 + 1796];
                                    wide_6 = *(uint128 *)remote_player_record_7;
                                    *(uint64 *)&wide_7 = 0;
                                    *((uint64 *)&wide_7 + 1) = (uint32)classify_local_player_model(value_98) == 1;
                                    classify_local_player_model_2 = (uint32)classify_local_player_model(value_98) == 2;
                                    value_296 = 0;
                                    call_native_no_result_buffer(NATIVE_KNOCK_OFF_PED_PROP, &wide_6, 6);
                                } else {
                                    LOW32(value_283) = 3;
                                    call_native_with_arguments_11a49b(NATIVE_REMOVE_OUTFIT_KIT_FROM_PED, *remote_player_record_7,
                                                                      remote_player_record_7[1], *(uint32 *)&pointer_2[4 * i8 + 1796], 0,
                                                                      0);
                                }
                                value_71 = remote_player_record_21;
                            }
                            value_111 = 0;
                            value_112 = 1;
                            while (value_111 < pointer_2[545]) {
                                value_113 = vector_50.m128_u64[0];
                                point_distance_6 = *(uint64 *)vector_50.m128_u64[0];
                                amount_28 = *((float *)&wide_5 + value_111);
                                apply_outfit_to_ped_2 = apply_outfit_to_ped_11aab8(remote_player_record_7, &point_distance_6, 1);
                                value_71 = remote_player_record_21;
                                value_112 &= apply_outfit_to_ped_2;
                                ++value_111;
                                vector_50.m128_u64[0] = value_113 + 12;
                            }
                            pointer_2[547] = 2;
                            *((uint32 *)pointer_2 + 141) = value_71;
                            value_105 = 1;
                            current_remote_interpolation_data_2 = current_remote_interpolation_data_3;
                            if (!value_112) {
                            LABEL_336:
                                free_player_outfit_entries(pointer_2);
                                ++AT(uint32, online_player_bodies, 103256);
                                value_105 = 0;
                            }
                        } else {
                            value_105 = 1;
                            if (!(uint8)ped_items_to_buffer_7)
                                goto LABEL_336;
                        }
                    LABEL_377:
                        if (value_105) {
                        LABEL_464:
                            value_55 = 1;
                            vector_50.m128_i32[0] = 0;
                            goto LABEL_465;
                        }
                    } else {
                        free_player_outfit_entries(pointer_2);
                    }
                LABEL_463:
                    apply_and_cache_outfit(vector_49.m128_i64[0], pointer_2, &vector_36, vector_45.m128_u32[0], remote_player_record_21);
                    goto LABEL_464;
                }
                if (*((uint32 *)pointer_2 + 460) == vector_50.m128_i32[0]) {
                    value_153 = *((uint32 *)pointer_2 + 459) != 0;
                    goto LABEL_444;
                }
                if ((uint32)(remote_player_record_21 - *((uint32 *)pointer_2 + 137)) > 0x18F)
                    goto LABEL_444;
            LABEL_443:
                remote_player_record_7 = remote_player_record_20;
                vector_50.m128_i32[0] = 0;
                value_55 = 1;
            LABEL_465:
                value_159 = *((uint8 *)remote_player_record_7 + 265);
                apply_remote_outfit_step((uint32 *)vector_49.m128_u64[0], remote_player_record_7, remote_player_record_21);
                if (pointer_2 && !value_159 && *((uint8 *)remote_player_record_7 + 265) && *((uint8 *)remote_player_record_7 + 267) &&
                    !*((uint32 *)remote_player_record_7 + 67)) {
                    *((uint32 *)pointer_2 + 2) = 0;
                    value_160 = value_289;
                    pointer_2[541] = 0;
                    *((uint32 *)pointer_2 + 462) = 1;
                    *((uint32 *)pointer_2 + 463) = value_160;
                }
                value_161 = remote_player_record_21;
                value_162 = vector_44.m128_i8[0];
                value_19 = !value_55;
                value_163 = vector_47.m128_i32[0];
                if (!value_19 && *((uint32 *)remote_player_record_7 + 72) <= 1u) {
                    value_164 = *((uint32 *)pointer_2 + 464);
                    if (value_164 == 1) {
                    LABEL_479:
                        ped_items_to_buffer_5 = read_ped_items_to_buffer(remote_player_record_7, &wide_6);
                        value_165 = pointer_2[541];
                        value_166 = 0;
                        for (i9 = 0; i9 != value_165; ++i9) {
                            value_167 = *(uint32 *)&pointer_2[8 * i9 + 892];
                            if (value_167 == 1381388081)
                                break;
                            pointer_14 = (uint32 *)wide_6;
                            for (i10 = 0; (ped_items_to_buffer_5 & ~(ped_items_to_buffer_5 >> 31)) != i10; ++i10) {
                                if (*pointer_14 == value_167 || pointer_14[3] == value_167)
                                    goto LABEL_488;
                                pointer_14 += 4;
                            }
                            LOW32(i10) = ped_items_to_buffer_5 & ~(ped_items_to_buffer_5 >> 31);
                        LABEL_488:
                            value_166 += i10 == ped_items_to_buffer_5;
                        }
                        value_161 = remote_player_record_21;
                        value_168 = remote_player_record_21 - *((uint32 *)pointer_2 + 465);
                        if (!value_166 || value_168 > 0x9C4) {
                            *((uint32 *)pointer_2 + 464) = 2;
                            write_log_line("rv outfit: #%d wears his %d pieces %d ms after the game took them, %d missing", *pointer_2,
                                           value_165, value_168, value_166);
                            value_161 = remote_player_record_21;
                        }
                        *((uint8 *)remote_player_record_7 + 266) = *((uint32 *)pointer_2 + 464) == 2;
                    } else if (!value_164 && *((uint8 *)remote_player_record_7 + 267) && *((uint8 *)remote_player_record_7 + 265) &&
                               *((uint32 *)remote_player_record_7 + 67)) {
                        *((uint32 *)pointer_2 + 464) = 1;
                        *((uint32 *)pointer_2 + 465) = value_161;
                        goto LABEL_479;
                    }
                }
                if (value_162 && !*((uint8 *)remote_player_record_7 + 266) &&
                    (!*((uint8 *)remote_player_record_7 + 265) || !*((uint32 *)remote_player_record_7 + 67)) &&
                    *((uint32 *)remote_player_record_7 + 72) <= 1u &&
                    (uint32)(value_161 - *((uint32 *)remote_player_record_7 + 68)) >= 0x9C4) {
                    if ((uint32)are_outfit_functions_usable())
                        entity_3 = get_entity_from_handle(remote_player_record_7);
                    else
                        entity_3 = 0;
                    value_199 = *((uint32 *)remote_player_record_7 + 72);
                    if (value_199 == 0 && entity_3 != 0) {
                        entity_model_hash = get_entity_model_hash(entity_3);
                        pointer_16 = (int64 *)(remote_player_record_19 + 276);
                        if ((uint32)prepare_saved_outfit_handle(entity_model_hash, remote_player_record_19 + 276) &&
                            (uint32)request_outfit_from_cache(pointer_16, 40)) {
                            *((uint32 *)remote_player_record_7 + 72) = 1;
                            goto LABEL_640;
                        }
                        value_199 = *((uint32 *)remote_player_record_7 + 72);
                    }
                    if (value_199 == 1) {
                    LABEL_640:
                        value_202 = remote_player_record_19 + 276;
                        if ((uint32)apply_outfit_handle_to_ped(remote_player_record_19 + 276) &&
                            (uint32)apply_outfit_to_ped_11aab8(remote_player_record_7, value_202, 0)) {
                            value_19 = vector_50.m128_i8[0] == 0;
                            text_6 = "his list has not come";
                            *((uint32 *)remote_player_record_7 + 72) = 2;
                            *((uint8 *)remote_player_record_7 + 266) = 1;
                            if (value_19) {
                                text_6 = "his own load";
                                if (!*((uint8 *)remote_player_record_7 + 264))
                                    text_6 = "no outfit left for his own";
                            }
                            write_log_line("rv outfit: #%d stands in his model's own clothes for now: %s", value_163, text_6);
                        }
                    }
                }
                is_remote_body_valid_4 = vector_48.m128_i32[0];
                value_52 = value_298;
                pointer_1 = (uint8 *)vector_51.m128_u64[0];
                if (vector_48.m128_i32[0] && *((uint8 *)remote_player_record_7 + 266)) {
                LABEL_497:
                    if (!*((uint8 *)remote_player_record_7 + 30)) {
                        apply_remote_player_look(*pointer_1, remote_player_record_7[2], remote_player_record_7,
                                                 *((uint8 *)remote_player_record_7 + 220) == 0, value_52);
                        *((uint8 *)remote_player_record_7 + 220) = 1;
                    }
                }
                online_current_step_name = "body: arms, hits";
                if (!is_remote_body_valid_4 || *((uint8 *)remote_player_record_7 + 244)) {
                    if (is_remote_body_valid_4)
                        goto LABEL_505;
                    sync_remote_ped_health((int128 *)remote_player_record_7, (char *)pointer_1, 0, remote_player_record_21);
                LABEL_529:
                    if (online_local_packet && pointer_1[2] && is_remote_body_valid_4 && !*((uint8 *)remote_player_record_7 + 30)) {
                        call_entity_value_native(NATIVE_SET_PED_CAN_RAGDOLL, (int128 *)remote_player_record_7, 1u);
                        task_ped_play_move(remote_player_record_7[2], remote_player_record_7, 0);
                        value_172 = remote_player_record_21;
                        *((uint8 *)remote_player_record_7 + 30) = 1;
                        *((uint32 *)remote_player_record_7 + 12) = value_172;
                        ++AT(uint32, online_local_packet, 8356);
                    }
                } else {
                    if (*((uint8 *)remote_player_record_7 + 266) ||
                        (uint32)(remote_player_record_21 - *((uint32 *)remote_player_record_7 + 62)) >= 0xBB9) {
                        *((uint8 *)remote_player_record_7 + 244) = 1;
                        set_ped_invincible_for_sync(remote_player_record_7, 1);
                    }
                LABEL_505:
                    if (*((uint8 *)remote_player_record_7 + 266)) {
                        value_169 = *((uint32 *)pointer_1 + 4);
                        if (pointer_1[7] == 0 || value_169 != 0 || (value_169 = 0, *((uint32 *)remote_player_record_7 + 22))) {
                            set_remote_body_weapon_2 =
                                set_remote_body_weapon((int128 *)remote_player_record_7, value_169, remote_player_record_21);
                            if (online_local_packet) {
                                switch (set_remote_body_weapon_2) {
                                case 0:
                                    vehicle_ped_is = *((uint32 *)remote_player_record_7 + 22);
                                    if (vehicle_ped_is) {
                                        if ((uint32)is_known_weapon_hash(vehicle_ped_is) &&
                                            (!*((uint8 *)remote_player_record_7 + 42) ||
                                             (uint32)(remote_player_record_21 - *((uint32 *)remote_player_record_7 + 18)) >= 0x5DC)) {
                                            value_170 = remote_player_record_21;
                                            *((uint8 *)remote_player_record_7 + 42) = 1;
                                            *((uint32 *)remote_player_record_7 + 18) = value_170;
                                            if ((uint32)get_vehicle_ped_is_in((int128 *)remote_player_record_7) == vehicle_ped_is) {
                                                *((uint8 *)remote_player_record_7 + 34) = 0;
                                                entity_2 = get_entity_from_handle(remote_player_record_7);
                                                if ((uint32)has_ped_task_data(entity_2)) {
                                                    point_distance = *(uint128 *)remote_player_record_7;
                                                    *(uint128 *)vector_36.m256_f32 = *(uint128 *)remote_player_record_7;
                                                    call_native_no_result_buffer(NATIVE_REFILL_AMMO_IN_CURRENT_PED_WEAPON, &vector_36, 2);
                                                }
                                            } else {
                                                value_201 = *((uint8 *)remote_player_record_7 + 34);
                                                if (value_201 <= 5u) {
                                                    *((uint8 *)remote_player_record_7 + 34) = value_201 + 1;
                                                    ++AT(uint32, online_local_packet, 8340);
                                                    equip_body_weapon_object((int128 *)remote_player_record_7, vehicle_ped_is);
                                                }
                                            }
                                        }
                                    } else if (!*((uint8 *)remote_player_record_7 + 42) ||
                                               (uint32)(remote_player_record_21 - *((uint32 *)remote_player_record_7 + 18)) >= 0x5DC) {
                                        value_194 = remote_player_record_21;
                                        *((uint8 *)remote_player_record_7 + 42) = 1;
                                        *((uint32 *)remote_player_record_7 + 18) = value_194;
                                        vehicle_ped_is_2 = get_vehicle_ped_is_in((int128 *)remote_player_record_7);
                                        if (vehicle_ped_is_2 == -1569615261 || !vehicle_ped_is_2 ||
                                            !(uint32)is_known_weapon_hash(vehicle_ped_is_2))
                                            goto LABEL_525;
                                        value_195 = *((uint8 *)remote_player_record_7 + 34);
                                        if (value_195 <= 5u) {
                                            *((uint8 *)remote_player_record_7 + 34) = value_195 + 1;
                                            ++AT(uint32, online_local_packet, 8344);
                                            equip_body_weapon_object((int128 *)remote_player_record_7, 0x5595784Fu);
                                            force_body_motion_state((int128 *)remote_player_record_7);
                                        }
                                    }
                                    break;
                                case 1:
                                    break;
                                case 2:
                                    ++AT(uint32, online_local_packet, 8332);
                                    value_171 = remote_player_record_21;
                                    *((uint8 *)remote_player_record_7 + 42) = 1;
                                    *((uint32 *)remote_player_record_7 + 18) = value_171;
                                LABEL_525:
                                    *((uint8 *)remote_player_record_7 + 34) = 0;
                                    break;
                                case 3:
                                    ++AT(uint32, online_local_packet, 8336);
                                    break;
                                }
                            }
                        }
                    }
                    is_remote_body_valid_4 = vector_48.m128_i32[0];
                    sync_remote_ped_health((int128 *)remote_player_record_7, (char *)pointer_1, vector_48.m128_i32[0],
                                           remote_player_record_21);
                    if (!is_player_pose_missing(*pointer_1)) {
                        stop_body_driving(remote_player_record_7);
                        goto LABEL_529;
                    }
                }
                if (!is_remote_body_valid_4 || *((uint8 *)remote_player_record_7 + 30)) {
                    restore_body_movement_rate(remote_player_record_7, is_remote_body_valid_4);
                    value_20 = remote_player_record_21;
                    if (*((uint8 *)remote_player_record_7 + 30)) {
                        is_car_sync_enabled_2 = is_car_sync_enabled();
                        value_20 = remote_player_record_21;
                        if (is_car_sync_enabled_2) {
                            car_copy = find_car_copy_of_player(*pointer_1);
                            value_20 = remote_player_record_21;
                            if (car_copy) {
                                if (AT(uint8, car_copy, 120) || AT(uint8, car_copy, 96)) {
                                    set_vehicle_hidden_state(car_copy, 0);
                                LABEL_544:
                                    value_20 = remote_player_record_21;
                                }
                            }
                        }
                    }
                    goto LABEL_545;
                }
                online_current_step_name = "body: car";
                if ((uint32)sync_remote_player_vehicle((uint64 *)value_52, (uint8 *)(AT(uint64, value_52, 152) + 168LL * pointer_1[9] + 16),
                                                       (Vec256 *)remote_player_record_7[2], (Vec256 *)remote_player_record_7)) {
                    restore_body_movement_rate(remote_player_record_7, 1);
                    stop_body_driving(remote_player_record_7);
                    goto LABEL_544;
                }
                online_current_step_name = "body: place";
                if (has_vehicle_physics_type((uint64 *)remote_player_record_7[2]) &&
                    (uint32)sample_remote_car_pose(*pointer_1, pointer_1, (float *)buffer_2, (float *)&wide_5)) {
                    apply_remote_outfit_step((uint32 *)(remote_player_record_19 + 252), remote_player_record_7, remote_player_record_21);
                    if (pointer_1[3] && *((uint32 *)remote_player_record_7 + 22)) {
                        LOW32(point_distance) = *((uint32 *)pointer_1 + 8);
                        queue_heading_fix(remote_player_record_7[2], buffer_2, *(float *)&point_distance);
                    }
                    get_matrix_heading(&wide_5);
                    wide_1 = *(uint128 *)remote_player_record_7;
                    vector_48.m128_i32[0] = point_distance;
                    wide_6 = wide_1;
                    if ((uint32)get_entity_pool_byte(remote_player_record_7[2]) >= 4) {
                        call_native_no_result_buffer(NATIVE_RESURRECT_PED, &wide_6, 2);
                        if ((call_native_no_result_buffer(NATIVE_WAS_PED_KNOCKED_OUT, &wide_6, 2) & 1) != 0)
                            call_native_no_result_buffer(NATIVE_REMOVE_KNOCKED_OUT_STATE, &wide_6, 2);
                        value = remote_player_record_7[2];
                        ped_max_health = call_native_no_result_buffer(NATIVE_GET_PED_MAX_HEALTH, &wide_6, 2);
                        task_ped_play_move(value, remote_player_record_7, ped_max_health);
                        *((uint8 *)remote_player_record_7 + 221) = 0;
                        LOW32(value) = *((uint8 *)remote_player_record_7 + 28);
                        entity_pool_byte = get_entity_pool_byte(remote_player_record_7[2]);
                        write_log_line("rv drive: body of #%d was down here, up again (life now %d)", value, entity_pool_byte);
                    }
                    if (!*((uint8 *)remote_player_record_7 + 221)) {
                        *((uint8 *)remote_player_record_7 + 223) = 1;
                        *((uint8 *)remote_player_record_7 + 221) = 1;
                        *((uint32 *)remote_player_record_7 + 56) = remote_player_record_21;
                        restore_body_movement_rate(remote_player_record_7, 1);
                        if (get_ped_network_object(remote_player_record_7[2]))
                            warp_remote_ped((int128 *)remote_player_record_7, buffer_2);
                        if ((uint32)require_task_support(remote_player_record_7) && has_ped_task_type(3, remote_player_record_7[2])) {
                            wide_6 = *(uint128 *)remote_player_record_7;
                            LOW32(point_distance) = 0;
                            wide_7 = 0u;
                            call_native_no_result_buffer(NATIVE_CLEAR_PED_TASKS_IMMEDIATELY, &wide_6, 4);
                        }
                        call_body_toggle_native((int128 *)remote_player_record_7, NATIVE_SET_BLOCKING_OF_NON_TEMPORARY_EVENTS, 1u);
                        call_body_toggle_native((int128 *)remote_player_record_7, NATIVE_STOP_PED_SPEAKING, 1u);
                        call_body_toggle_native((int128 *)remote_player_record_7, NATIVE_FREEZE_ENTITY_POSITION, 1u);
                        set_body_collision_state((int128 *)remote_player_record_7, 0);
                        value_176 = remote_player_record_7[2];
                        get_entity_coords_3d(value_176, &wide_6);
                        pointer_1 = (uint8 *)vector_51.m128_u64[0];
                        value_177 = 0;
                        pointer_15 = (uint128 *)(remote_player_record_19 + 228);
                        while (value_177 != 3) {
                            *(float *)&point_distance = *((float *)&wide_6 + value_177) - *((float *)buffer_2 + value_177);
                            *((uint32 *)pointer_15 + value_177++) = point_distance;
                        }
                        get_entity_heading(value_176);
                        wrap_angle_difference_2 =
                            AS(double,
                               ((vec_f4 (*)())wrap_angle_difference)(value_176, &wide_6, vector_48.m128_f32[0], *(float *)&point_distance));
                        *((uint32 *)remote_player_record_7 + 60) = LOW32(wrap_angle_difference_2);
                        if (get_point_distance((float *)&wide_6, (float *)buffer_2) > 3.0)
                            *pointer_15 = 0u;
                        write_log_line("rv drive: body of #%d driven", *((uint8 *)remote_player_record_7 + 28));
                    }
                    value_182 = remote_player_record_21 - *((uint32 *)remote_player_record_7 + 56);
                    if ((uint32)value_182 >= 0xFA) {
                        vector_48 = (Vec128)(uint32)wide_5;
                        wide_2 = DWORD1(wide_5);
                    } else {
                        amount_9 = (float)value_182 / -250.0;
                        value_183 = 0;
                        *(float *)&amount_11 = amount_9 + 1.0;
                        HIGH32(amount_10) = HIGH32(value_1);
                        *(float *)&amount_10 = *(float *)&amount_11 * *(float *)&amount_11;
                        amount_12 =
                            (float)(*(float *)&amount_11 * *(float *)&amount_11) * (float)((float)(-2.0 * *(float *)&amount_11) + 3.0);
                        HIGH32(amount_11) = HIGH32(value_1);
                        while (value_183 != 3) {
                            *(uint64 *)&amount_10 = *((uint32 *)remote_player_record_7 + value_183 + 57);
                            *(float *)&amount_10 = (float)(amount_12 * *(float *)&amount_10) + *((float *)buffer_2 + value_183);
                            *((uint32 *)buffer_2 + value_183++) = LOW32(amount_10);
                        }
                        *(float *)&amount_11 = (float)(amount_12 * *((float *)remote_player_record_7 + 60)) * 0.5;
                        ((void (*)())sin_cos_approx)(&wide_6, (char *)&wide_6 + 4, remote_player_record_10, amount_11, amount_10, value_173,
                                                     value_174, value_175, value_283, value_285, *(uint64 *)vector_36.m256_f32,
                                                     *(uint64 *)&vector_36.m256_f32[2], *(uint64 *)&vector_36.m256_f32[4],
                                                     *(uint64 *)&vector_36.m256_f32[6], *(uint64 *)vector_37.m256_f32,
                                                     *(uint64 *)&vector_37.m256_f32[2], *(uint64 *)&vector_37.m256_f32[4],
                                                     *(uint64 *)&vector_37.m256_f32[6], *(uint64 *)vector_38.m256_f32);
                        vector_12.m128_i32[0] = wide_6;
                        vector_12.m128_i32[1] = wide_6;
                        ((long (*)())__SET_PAIR__)(vector_13.m128_u32[0], vector_12.m128_u32[2], wide_6);
                        vector_13.m128_i32[1] = DWORD1(wide_6);
                        value_184 = wide_6;
                        vector_13.m128_i32[2] = HIGH32(value_184);
                        vector_12.m128_i32[3] = value_184;
                        vector_13.m128_i32[3] = DWORD1(wide_6);
                        vector_14 = v_blendps((Vec128)(wide_5 ^ wide_4), (Vec128)wide_5, 9);
                        vector_4 = v_fmadd213ps(vector_13, (Vec128)wide_5, v_mulps(vector_12, v_shufps(vector_14, vector_14, 177)));
                        LOW32(wide_3) = vector_4.m128_i32[1];
                        *(uint64 *)((char *)&wide_3 + 4) = JOIN64(vector_4.m128_u32[3], vector_4.m128_u32[1]);
                        HIGH32(wide_3) = vector_4.m128_i32[3];
                        wide_2 = wide_3;
                        wide_5 = (int128)AS(long, vector_4);
                        vector_48 = vector_4;
                    }
                    value_185 = remote_player_record_7[2];
                    remote_player_record_19 = wide_2;
                    get_entity_coords_3d(value_185, &value_288);
                    vector_2.m128_u64[0] = vector_48.m128_u64[0];
                    vector_15 = v_cvtpd2ps(AT(Vec128, value_52, 72));
                    value_186 = 0;
                    vector_3 = (Vec128)value_288;
                    if (!AT(uint8, value_52, 59) && !AT(uint8, value_52, 49)) {
                        if (AT(uint8, value_52, 50)) {
                            if ((float)((float)(-2.0 *
                                                (float)((float)(vector_48.m128_f32[0] * vector_48.m128_f32[0]) +
                                                        (float)(*(float *)&remote_player_record_19 * *(float *)&remote_player_record_19))) +
                                        1.0) > 0.80000001 &&
                                !pointer_1[2]) {
                                amount_16 = AT(double, value_52, 88);
                                vector_2.m128_i32[0] = 0x7FFFFFFF;
                                vector_2.m128_i32[1] = 0x7FFFFFFF;
                                vector_4.m128_u64[0] = 1072064102;
                                if (fabs(amount_16 - amount_27) < 1.8) {
                                    vector_22 = v_subps(vector_15, (Vec128)value_288);
                                    value_198 = 0;
                                    vector_2.m128_i32[1] = v_mulps(vector_22, vector_22).m128_i32[1];
                                    vector_2.m128_f32[0] = (float)(vector_22.m128_f32[0] * vector_22.m128_f32[0]) + vector_2.m128_f32[1];
                                    amount_17 = sqrtf(vector_2.m128_f32[0]);
                                    if (*((uint8 *)remote_player_record_7 + 222) != 0 || amount_17 > 0.64999998) {
                                        LOW8(value_198) = *((uint8 *)remote_player_record_7 + 222) != 0;
                                        vector_2.m128_u64[0] = *((uint32 *)&online_players_data_242d90 + value_198);
                                        if (vector_2.m128_f32[0] > amount_17)
                                            value_186 = *(uint8 *)(AT(uint64, value_52, 152) + 168LL * pointer_1[9] + 31) == 0;
                                    }
                                }
                            }
                        }
                    }
                    LOW32(set_body_collision_state_2) = *((uint8 *)remote_player_record_7 + 222);
                    if (value_186 != (uint32)set_body_collision_state_2) {
                        vector_51 = (Vec128)value_288;
                        set_body_collision_state_2 = set_body_collision_state((int128 *)remote_player_record_7, value_186);
                        vector_15 = v_cvtpd2ps(AT(Vec128, value_52, 72));
                        vector_3 = vector_51;
                        LOW8(set_body_collision_state_2) = *((uint8 *)remote_player_record_7 + 222);
                    }
                    if ((uint8)set_body_collision_state_2) {
                        vector_16 = v_subps(vector_3, vector_15);
                        vector_17 = v_mulps(vector_16, vector_16);
                        vector_18.m128_i32[0] = vector_17.m128_i32[1];
                        *(uint64 *)((char *)vector_18.m128_u64 + 4) = JOIN64(vector_17.m128_u32[3], vector_17.m128_u32[1]);
                        vector_18.m128_i32[3] = vector_17.m128_i32[3];
                        vector_2 = vector_18;
                        vector_2.m128_f32[0] = (float)(vector_16.m128_f32[0] * vector_16.m128_f32[0]) + vector_18.m128_f32[0];
                        vector_3 = v_subps((Vec128)(uint64)buffer_2[0], vector_15);
                        vector_19 = v_mulps(vector_3, vector_3);
                        vector_4 = vector_2;
                        vector_4.m128_i32[0] = sqrtf(vector_2.m128_f32[0]);
                        vector_20.m128_i32[0] = vector_19.m128_i32[1];
                        *(uint64 *)((char *)vector_20.m128_u64 + 4) = JOIN64(vector_19.m128_u32[3], vector_19.m128_u32[1]);
                        vector_20.m128_i32[3] = vector_19.m128_i32[3];
                        vector_21 = vector_20;
                        *(float *)&value_187 = minf(vector_4.m128_f32[0], 0.64999998);
                        vector_2.m128_i32[0] = value_187;
                        amount_13 = sqrtf((float)(vector_3.m128_f32[0] * vector_3.m128_f32[0]) + vector_20.m128_f32[0]);
                        vector_21.m128_f32[0] = amount_13;
                        if (amount_13 < *(float *)&value_187) {
                            vector_4.m128_u64[0] = v_blendvps(vector_21, vector_4, v_cmpltss(vector_21, (Vec128)0x3CA3D70Au)).m128_u64[0];
                            if (vector_4.m128_f32[0] > 0.001) {
                                vector_4.m128_i32[1] = vector_4.m128_i32[0];
                                vector_4.m128_i32[2] = vector_4.m128_i32[0];
                                vector_4.m128_i32[3] = vector_4.m128_i32[0];
                                vector_2.m128_i32[1] = value_187;
                                vector_2.m128_i32[2] = value_187;
                                vector_2.m128_i32[3] = value_187;
                                LOW8(set_body_collision_state_2) = amount_13 < 0.02;
                                vector_2.m128_u64[0] =
                                    v_fmadd213ps(
                                        vector_2,
                                        v_divps(v_blendvps(vector_3, vector_16,
                                                           (Vec128)v_pslld(v_pbroadcastb((Vec128)(uint32)set_body_collision_state_2), 31)),
                                                vector_4),
                                        vector_15)
                                        .m128_u64[0];
                                buffer_2[0] = vector_2.m128_u64[0];
                            }
                        }
                    }
                    value_188 = remote_player_record_7[2];
                    vector_51 = vector_15;
                    build_world_matrix((uint128 *)value_188, (float *)buffer_2, (uint64 *)&wide_5, &vector_36);
                    value_287 = vector_51.m128_u64[0];
                    amount_14 = AT(double, value_52, 88);
                    amount_26 = amount_14;
                    value_189 = 0;
                    vector_51.m128_i32[0] = get_point_distance((float *)&value_288, (float *)buffer_2);
                    vector_48.m128_i8[0] = vector_51.m128_f32[0] > 2.0;
                    LOW32(remote_player_record_19) = get_point_distance((float *)&value_287, (float *)buffer_2);
                    vector_49.m128_i32[0] = is_player_turn_this_frame(((int64)remote_player_record_7 - online_player_table) / 296);
                    memcmp_2 = memcmp(&vector_36, (uint64 *)(value_188 + 64), 0x40u);
                    value_190 = 0;
                    value_191 = *((uint8 *)remote_player_record_7 + 223);
                    value_192 = *(float *)&remote_player_record_19 < 6.0;
                    value_193 = 1;
                    current_remote_interpolation_data_2 = current_remote_interpolation_data_3;
                    if (*(float *)&remote_player_record_19 >= 6.0) {
                        vector_47.m128_i8[0] = 0;
                        LOW32(remote_player_record_19) = memcmp_2;
                        camera_ray = get_camera_ray(&wide_6, &point_distance_6);
                        value_193 = 1;
                        if (camera_ray) {
                            for (i11 = 0; i11 != 3; ++i11) {
                                amount_15 = *((double *)&wide_6 + i11);
                                buffer_1[i11] = *((float *)buffer_2 + i11) - amount_15;
                            }
                            text_10 = 0;
                            value_291 = 0;
                            vector_44.m128_f32[0] =
                                (float)(buffer_1[2] * amount_28) + (float)((float)(buffer_1[0] * *(float *)&point_distance_6) +
                                                                           (float)(buffer_1[1] * *((float *)&point_distance_6 + 1)));
                            point_distance_3 = get_point_distance(buffer_1, (float *)&text_10);
                            vector_2.m128_u64[0] = vector_44.m128_u32[0];
                            value_193 = vector_44.m128_f32[0] > (float)(point_distance_3 * 0.40000001);
                        }
                        memcmp_2 = remote_player_record_19;
                        value_192 = vector_47.m128_i8[0];
                    }
                    *(uint64 *)&point_distance = vector_51.m128_u32[0];
                    LOW8(value_189) = vector_48.m128_i8[0];
                    if (vector_51.m128_f32[0] > 2.0 ||
                        (LOW8(value_190) = value_192, value_190 | vector_49.m128_i32[0]) && (memcmp_2 != 0) | value_191) {
                        set_body_physics_mode(remote_player_record_7[2], &vector_36, 3, value_189);
                        value_196 = 0;
                    } else if (!(vector_49.m128_i32[0] | value_190 | value_193) ||
                               (value_197 = memcmp_2,
                                set_body_physics_mode(remote_player_record_7[2], &vector_36, (memcmp_2 != 0) + 1, value_189), value_196 = 1,
                                !value_197)) {
                        value_196 = *((uint8 *)remote_player_record_7 + 223);
                    }
                    value_52 = value_298;
                    value_20 = remote_player_record_21;
                    *((uint8 *)remote_player_record_7 + 223) = value_196;
                    goto LABEL_545;
                }
                stop_body_driving(remote_player_record_7);
                remote_player_record_11 = remote_player_record_19;
                if (online_control_state) {
                    player_vehicle_record = find_player_vehicle_record(*pointer_1, 0);
                    remote_player_record_11 = remote_player_record_19;
                    value_20 = remote_player_record_21;
                    if (player_vehicle_record >= 0) {
                        value_178 = 176LL * (uint32)player_vehicle_record;
                        if (*(uint8 *)(online_control_state + value_178 + 88) > 1u || *(uint8 *)(value_178 + online_control_state + 172))
                            goto LABEL_545;
                    }
                }
                get_entity_coords_3d(remote_player_record_7[2], &wide_6);
                point_distance_2 = get_point_distance((float *)&wide_6, (float *)(remote_player_record_11 + 152));
                remote_player_record_12 = (int64)remote_player_record_7;
                remote_player_record_13 = remote_player_record_21;
                AT(float, online_player_table, 12900) = maxf(point_distance_2, AT(float, online_player_table, 12900));
                apply_remote_outfit_step((uint32 *)(remote_player_record_11 + 252), remote_player_record_7, remote_player_record_13);
                *(uint64 *)&wide_5 = AT(uint64, pointer_1, 20);
                vector_49 = (Vec128)(uint64)wide_5;
                vector_44 = (Vec128)(uint64)wide_5;
                DWORD2(wide_5) = *((uint32 *)pointer_1 + 7);
                LOW32(pointer_25) = DWORD2(wide_5);
                amount_7 = *((float *)pointer_1 + 10);
                vector_47 = (Vec128)LOW32(amount_7);
                is_finite_float_118b6f_2 = ((int64 (*)())is_finite_float_118b6f)(
                    amount_7, *(double *)vector_2.m128_u64, *(double *)vector_3.m128_u64, *(double *)vector_4.m128_u64);
                vector_48 = AS(Vec128, 0u);
                if (is_finite_float_118b6f_2 &&
                    (amount_8 = *((float *)pointer_1 + 11), vector_50 = (Vec128)LOW32(amount_8),
                     (uint32)((int64 (*)())is_finite_float_118b6f)(amount_8, *(double *)vector_2.m128_u64, *(double *)vector_3.m128_u64,
                                                                   *(double *)vector_4.m128_u64))) {
                    is_finite_float_118b6f_3 =
                        ((int64 (*)())is_finite_float_118b6f)(*((float *)pointer_1 + 12), *(double *)vector_2.m128_u64,
                                                              *(double *)vector_3.m128_u64, *(double *)vector_4.m128_u64);
                    vector_5 = vector_49;
                    if (is_finite_float_118b6f_3) {
                        vector_6.m128_i32[0] = 1055286886;
                        vector_6.m128_i32[1] = 1055286886;
                        vector_6.m128_i32[2] = 1055286886;
                        vector_6.m128_i32[3] = 1055286886;
                        vector_4.m128_i32[0] = -1073741824;
                        vector_4.m128_i32[1] = -1073741824;
                        vector_4.m128_i32[2] = -1073741824;
                        vector_4.m128_i32[3] = -1073741824;
                        vector_7.m128_i32[0] = 0x40000000;
                        vector_7.m128_i32[1] = 0x40000000;
                        vector_7.m128_i32[2] = 0x40000000;
                        vector_7.m128_i32[3] = 0x40000000;
                        vector_8 = vector_47;
                        vector_8.m128_i32[1] = vector_50.m128_i32[0];
                        vector_9 = v_mulps(vector_8, vector_6);
                        vector_44 = v_addps(vector_49, v_blendvps(v_minps(vector_7, vector_9), vector_4, v_cmpltps(vector_9, vector_4)));
                        *(uint64 *)&wide_5 = vector_44.m128_u64[0];
                        vector_10 = vector_50;
                        vector_10.m128_i32[0] = sqrtf((float)(vector_47.m128_f32[0] * vector_47.m128_f32[0]) +
                                                      (float)(vector_50.m128_f32[0] * vector_50.m128_f32[0]));
                        vector_48 = vector_10;
                    }
                } else {
                    vector_5 = vector_49;
                }
                vector_11 = (Vec128)(uint64)wide_6;
                vector_3.m128_u64[0] = DWORD2(wide_6);
                value_179 = remote_player_record_21;
                if (*((uint8 *)remote_player_record_7 + 104)) {
                    value_180 = 1;
                    if ((uint32)(remote_player_record_21 - *((uint32 *)remote_player_record_7 + 31)) >= 0x3E8) {
                        *((uint8 *)remote_player_record_7 + 104) = 0;
                        if (*((uint8 *)remote_player_record_7 + 37))
                            value_181 = pointer_1[3] != 0;
                        else
                            value_181 = 0;
                        *((uint8 *)remote_player_record_7 + 37) = value_181;
                        goto LABEL_630;
                    }
                } else {
                LABEL_630:
                    value_180 = 0;
                }
                vector_23.m128_i32[0] = vector_11.m128_i32[1];
                *(uint64 *)((char *)vector_23.m128_u64 + 4) = JOIN64(vector_11.m128_u32[3], vector_11.m128_u32[1]);
                vector_23.m128_i32[3] = vector_11.m128_i32[3];
                vector_49 = vector_11;
                vector_24 = v_subps(vector_11, vector_5);
                pointer_17 = pointer_1;
                pointer_18 = pointer_1 + 20;
                vector_50 = vector_23;
                value_19 = pointer_17[2] == 0;
                vector_2.m128_i32[1] = v_mulps(vector_24, vector_24).m128_i32[1];
                vector_2.m128_f32[0] = (float)(vector_24.m128_f32[0] * vector_24.m128_f32[0]) + vector_2.m128_f32[1];
                vector_47.m128_i32[0] = sqrtf(vector_2.m128_f32[0]);
                if (!value_19 || pointer_17[7])
                    goto LABEL_717;
                value_19 = pointer_17[4] == 0;
                pointer_24 = pointer_18;
                value_200 = !value_19;
                if (!value_19)
                    goto LABEL_634;
                remote_player_record_14 = remote_player_record_7;
                value_203 = 1;
                if (!*(uint8 *)(vector_51.m128_u64[0] + 5) && AS_FLOAT(*(uint32 *)(vector_51.m128_u64[0] + 48) & 0x7FFFFFFF) <= 1.5) {
                    remote_player_record_7 = remote_player_record_14;
                    if (*(uint8 *)(vector_51.m128_u64[0] + 6) == *((uint8 *)remote_player_record_14 + 36) &&
                        (uint32)(value_179 - *((uint32 *)remote_player_record_14 + 21)) < 0x3E8)
                        goto LABEL_653;
                    vector_49.m128_i32[0] = vector_3.m128_i32[0];
                    is_ped_shooting_native_2 = is_ped_shooting_native((int128 *)remote_player_record_14);
                    value_204 = vector_51.m128_u64[0];
                    value_205 = *(uint8 *)(vector_51.m128_u64[0] + 6);
                    if (is_ped_shooting_native_2 < 2 && is_ped_shooting_native_2 != value_205) {
                        *(uint128 *)vector_36.m256_f32 = *(uint128 *)remote_player_record_14;
                        *(uint128 *)&vector_36.m256_f32[4] = value_205;
                        call_native_no_result_buffer(NATIVE_SET_PED_MODE_TYPE, &vector_36, 4);
                        value_204 = vector_51.m128_u64[0];
                        ++AT(uint32, online_player_table, 12888);
                        value_205 = AT(uint8, value_204, 6);
                    }
                    value_179 = remote_player_record_21;
                    vector_3.m128_i32[0] = vector_49.m128_i32[0];
                    *((uint8 *)remote_player_record_14 + 36) = value_205;
                    *((uint32 *)remote_player_record_14 + 21) = value_179;
                    if (AT(uint8, value_204, 4)) {
                    LABEL_634:
                        if (*((uint8 *)remote_player_record_7 + 32)) {
                            remote_player_record_14 = remote_player_record_7;
                        } else {
                            vector_49.m128_i32[0] = vector_3.m128_i32[0];
                            call_native_if_allowed((int128 *)remote_player_record_7, NATIVE_TASK_JUMP, 0);
                            vector_3.m128_i32[0] = vector_49.m128_i32[0];
                            value_179 = remote_player_record_21;
                            remote_player_record_14 = remote_player_record_7;
                            ++AT(uint32, online_player_table, 12856);
                            *((uint8 *)remote_player_record_7 + 39) = 0;
                            *((uint8 *)remote_player_record_7 + 37) = 0;
                        }
                        value_203 = value_200;
                    } else {
                    LABEL_653:
                        value_203 = 0;
                    }
                }
                value_206 = *(uint8 *)(vector_51.m128_u64[0] + 5);
                if (value_206) {
                    if (!*((uint8 *)remote_player_record_14 + 33)) {
                        vector_49.m128_i32[0] = vector_3.m128_i32[0];
                        call_native_if_allowed((int128 *)remote_player_record_14, NATIVE_TASK_CLIMB, 0);
                        vector_3.m128_i32[0] = vector_49.m128_i32[0];
                        value_179 = remote_player_record_21;
                        ++AT(uint32, online_player_table, 12860);
                        value_207 = vector_51.m128_u64[0];
                        *((uint8 *)remote_player_record_14 + 39) = 0;
                        *((uint8 *)remote_player_record_14 + 37) = 0;
                        value_206 = AT(uint8, value_207, 5);
                    }
                } else {
                    value_206 = 0;
                }
                remote_player_record_12 = (int64)remote_player_record_14;
                value_42 = vector_48.m128_f32[0] < 0.5;
                value_19 = vector_48.m128_f32[0] == 0.5;
                *((uint8 *)remote_player_record_14 + 32) = *(uint8 *)(vector_51.m128_u64[0] + 4);
                *((uint8 *)remote_player_record_14 + 33) = value_206;
                if ((((uint8)value_203 ^ 1) & (value_42 || value_19)) == 0)
                    *((uint8 *)remote_player_record_14 + 31) = 0;
                pointer_18 = pointer_24;
                amount_18 = maxf(AS_FLOAT(AS_UINT32(vector_3.m128_f32[0] - *(float *)&pointer_25) ^ wide_4),
                                 vector_3.m128_f32[0] - *(float *)&pointer_25);
                if (vector_47.m128_f32[0] >= 3.0 || (amount_18 <= 0.44999999) | (uint8)value_203) {
                    remote_player_record_7 = (uint64 *)remote_player_record_12;
                    AT(uint8, remote_player_record_12, 40) = 0;
                LABEL_672:
                    if (*((uint8 *)remote_player_record_7 + 31) && (amount_18 > 0.15000001 || vector_47.m128_f32[0] > 0.30000001))
                        goto LABEL_678;
                    goto LABEL_679;
                }
                if (AT(uint8, remote_player_record_12, 40)) {
                    value_208 = AT(uint32, remote_player_record_12, 64);
                } else {
                    AT(uint8, remote_player_record_12, 40) = 1;
                    AT(uint32, remote_player_record_12, 64) = value_179;
                    value_208 = value_179;
                }
                remote_player_record_7 = (uint64 *)remote_player_record_12;
                if ((uint32)(value_179 - value_208) <= 0x18F)
                    goto LABEL_672;
                value_209 = AT(uint8, remote_player_record_12, 41) &&
                            (uint32)(value_179 - AT(uint32, remote_player_record_12, 68)) <= 0x7CF && vector_48.m128_f32[0] <= 0.5;
                AT(uint8, remote_player_record_12, 31) = value_209;
                AT(uint8, remote_player_record_12, 41) = 1;
                AT(uint32, remote_player_record_12, 68) = value_179;
                ++AT(uint32, online_player_table, 12864);
            LABEL_678:
                remote_player_record_12 = (int64)pointer_18;
                warp_remote_ped((int128 *)remote_player_record_7, (int64 *)pointer_18);
                set_ped_heading((int128 *)remote_player_record_7, *(float *)(vector_51.m128_u64[0] + 32));
                value_179 = remote_player_record_21;
                DWORD2(wide_6) = *((uint32 *)pointer_18 + 2);
                *(uint64 *)&wide_6 = *(uint64 *)pointer_18;
                *(uint32 *)((char *)remote_player_record_7 + 37) = 0;
                vector_3.m128_i32[0] = DWORD2(wide_6);
            LABEL_679:
                vector_4.m128_i32[0] = 0x7FFFFFFF;
                vector_4.m128_i32[1] = 0x7FFFFFFF;
                vector_4.m128_i32[2] = 0x7FFFFFFF;
                vector_4.m128_i32[3] = 0x7FFFFFFF;
                amount_19 = vector_48.m128_f32[0] + 1.2;
                if (vector_47.m128_f32[0] > (float)(vector_48.m128_f32[0] + 1.2) ||
                    fabs(vector_3.m128_f32[0] - *(float *)(vector_51.m128_u64[0] + 28)) > 3.0) {
                    if (*((uint8 *)remote_player_record_7 + 38)) {
                        value_211 = *((uint32 *)remote_player_record_7 + 14);
                    } else {
                        value_211 = value_179;
                        *((uint8 *)remote_player_record_7 + 38) = 1;
                        *((uint32 *)remote_player_record_7 + 14) = value_179;
                    }
                    value_210 = (uint32)(value_179 - value_211) >= 0x7D0;
                } else {
                    *((uint8 *)remote_player_record_7 + 38) = 0;
                    value_210 = 0;
                }
                vector_45 = vector_4;
                if (vector_47.m128_f32[0] > maxf(8.0, amount_19 + amount_19) || value_210) {
                    remote_player_record_12 = (int64)pointer_18;
                    warp_remote_ped((int128 *)remote_player_record_7, (int64 *)pointer_18);
                    set_ped_heading((int128 *)remote_player_record_7, *(float *)(vector_51.m128_u64[0] + 32));
                    DWORD2(wide_6) = *((uint32 *)pointer_18 + 2);
                    *(uint64 *)&wide_6 = *(uint64 *)pointer_18;
                    *((uint8 *)remote_player_record_7 + 39) = 0;
                    *(uint16 *)((char *)remote_player_record_7 + 37) = 0;
                    ++AT(uint32, online_player_table, 12868);
                }
                vector_3 = (Vec128)(uint64)wide_6;
                vector_3.m128_f32[0] = *(float *)&wide_6 - *(float *)(vector_51.m128_u64[0] + 20);
                value_19 = *(uint8 *)(vector_51.m128_u64[0] + 3) == 0;
                vector_25.m128_i32[0] = DWORD1(wide_6);
                vector_25.m128_i32[1] = DWORD1(wide_6);
                vector_25.m128_i32[2] = (uint128)(uint64)wide_6 >> 96;
                vector_25.m128_i32[3] = vector_25.m128_i32[2];
                vector_49 = (Vec128)(uint64)wide_6;
                vector_50 = vector_25;
                amount_20 = *((float *)&wide_6 + 1) - *(float *)(vector_51.m128_u64[0] + 24);
                if ((value_19 & (uint8)~value_180) != 0) {
                    is_body_task_feature_enabled_2 = 0;
                } else {
                    vector_47.m128_i32[0] = vector_3.m128_i32[0];
                    *(float *)&ped_items_to_buffer_7 = amount_20;
                    is_body_task_feature_enabled_2 = is_body_task_feature_enabled();
                    amount_20 = *(float *)&ped_items_to_buffer_7;
                    vector_3 = (Vec128)vector_47.m128_u32[0];
                }
                amount_21 = amount_20 * amount_20;
                vector_2 = v_cmpnltss(vector_48, (Vec128)0x3E99999Au);
                vector_3.m128_f32[0] = (float)(vector_3.m128_f32[0] * vector_3.m128_f32[0]) + amount_21;
                vector_26 = vector_3;
                vector_26.m128_i32[0] = sqrtf(vector_3.m128_f32[0]);
                vector_47.m128_i32[0] = vector_26.m128_i32[0];
                vector_27 = v_cmpnless(vector_26, (Vec128)0x3F19999Au);
                LOW32(amount_22) = vector_2.m128_i32[0] | vector_27.m128_i32[0];
                vector_27.m128_u64[1] |= vector_2.m128_u64[1];
                if (((is_body_task_feature_enabled_2 | (uint8)(vector_2.m128_i8[0] | vector_27.m128_i8[0])) & 1) != 0) {
                    value_212 = 219;
                    *((uint8 *)remote_player_record_7 + 39) = 0;
                    goto LABEL_716;
                }
                value_213 = remote_player_record_7[2];
                get_entity_heading(value_213);
                LOW32(value_297) = *(uint32 *)(vector_51.m128_u64[0] + 32);
                vector_2.m128_u64[0] = (uint32)value_297;
                *(double *)vector_27.m128_u64 =
                    AS(double, ((vec_f4 (*)())wrap_angle_difference)(value_213, remote_player_record_12, amount_22, *(float *)&value_297));
                vector_3.m128_u64[0] = vector_45.m128_u64[0];
                value_19 = *((uint8 *)remote_player_record_7 + 218) == 0;
                wrap_angle_difference_3 = *(uint128 *)&vector_27 & *(uint128 *)&vector_45;
                ped_items_to_buffer_7 = wrap_angle_difference_3;
                if (value_19) {
                    remote_player_record_12 = remote_player_record_21;
                    if (*(float *)&wrap_angle_difference_3 > 0.2094)
                        goto LABEL_699;
                LABEL_700:
                    *((uint8 *)remote_player_record_7 + 218) = 0;
                    goto LABEL_701;
                }
                remote_player_record_12 = remote_player_record_21;
                if (*(float *)&wrap_angle_difference_3 <= 0.2094)
                    goto LABEL_700;
                vector_2.m128_u64[0] = (uint32)value_297;
                *(double *)&wrap_angle_difference_3 =
                    AS(double, ((vec_f4 (*)())wrap_angle_difference)(value_213, remote_player_record_21,
                                                                     *((float *)remote_player_record_7 + 52), *(float *)&value_297));
                remote_player_record_12 = remote_player_record_21;
                value_104 = AS_FLOAT(wrap_angle_difference_3 & vector_45.m128_i32[0]) <= 0.2094;
                LOW32(wrap_angle_difference_3) = ped_items_to_buffer_7;
                if (value_104)
                    goto LABEL_701;
            LABEL_699:
                vector_2.m128_u64[0] = (uint32)value_297;
                *((uint8 *)remote_player_record_7 + 218) = 1;
                *((uint32 *)remote_player_record_7 + 53) = remote_player_record_12;
                *((uint32 *)remote_player_record_7 + 52) = vector_2.m128_i32[0];
            LABEL_701:
                if (!*((uint8 *)remote_player_record_7 + 39) ||
                    (value_214 = remote_player_record_12 - *((uint32 *)remote_player_record_7 + 15), value_214 > 0x7CF) ||
                    value_214 >= 0x1F4 && *(float *)&wrap_angle_difference_3 > 0.2094) {
                    if (*(float *)&wrap_angle_difference_3 <= 0.2094)
                        goto LABEL_712;
                    value_215 = remote_player_record_12 - *((uint32 *)remote_player_record_7 + 53);
                    *((uint8 *)remote_player_record_7 + 219) = value_215 < 0x7D0;
                    if (value_215 >= 0x7D0) {
                    LABEL_713:
                        remote_player_record_12 = NATIVE_TASK_STAND_STILL;
                        call_native_if_allowed((int128 *)remote_player_record_7, NATIVE_TASK_STAND_STILL, 2600);
                        ped_items_to_buffer_6 = ped_items_to_buffer_7;
                        ++AT(uint32, online_player_table, 12872);
                        if (*(float *)&ped_items_to_buffer_6 > 0.2094) {
                            set_ped_heading((int128 *)remote_player_record_7, *(float *)(vector_51.m128_u64[0] + 32));
                            *((uint8 *)remote_player_record_7 + 218) = 0;
                        }
                    } else {
                        vector_2.m128_u64[0] = (uint32)value_297;
                        *(uint128 *)vector_36.m256_f32 = *(uint128 *)remote_player_record_7;
                        *(uint128 *)&vector_36.m256_f32[4] = (uint32)value_297;
                        if ((uint32)require_task_support(remote_player_record_7)) {
                            remote_player_record_12 = (int64)&vector_36;
                            call_native_no_result_buffer(NATIVE_TASK_ACHIEVE_HEADING, &vector_36, 4);
                        }
                        ++AT(uint32, online_player_table, 12892);
                    }
                    value_216 = remote_player_record_21;
                    *((uint8 *)remote_player_record_7 + 39) = 1;
                    *((uint32 *)remote_player_record_7 + 15) = value_216;
                    value_212 = 37;
                LABEL_716:
                    *((uint8 *)remote_player_record_7 + value_212) = 0;
                } else if (*(float *)&wrap_angle_difference_3 <= 0.2094 && *((uint8 *)remote_player_record_7 + 219)) {
                LABEL_712:
                    *((uint8 *)remote_player_record_7 + 219) = 0;
                    goto LABEL_713;
                }
            LABEL_717:
                value_217 = *((uint8 *)remote_player_record_7 + 39);
                is_body_task_feature_enabled_3 = is_body_task_feature_enabled();
                value_220 = *(uint8 *)(vector_51.m128_u64[0] + 3);
                if (is_body_task_feature_enabled_3)
                    value_221 = (value_220 != 0) | value_180;
                else
                    value_221 = 0;
                remote_player_record_15 = remote_player_record_19;
                value_222 = remote_player_record_21;
                if (value_220 && *((uint32 *)remote_player_record_7 + 22)) {
                    remote_player_record_12 = (int64)&wide_6;
                    queue_heading_fix(remote_player_record_7[2], &wide_6, *(float *)(vector_51.m128_u64[0] + 32));
                    remote_player_record_15 = remote_player_record_19;
                    value_222 = remote_player_record_21;
                }
                if (value_221) {
                    value_223 = *(uint8 *)(vector_51.m128_u64[0] + 3);
                    if (value_223) {
                        value_19 = *(uint8 *)(vector_51.m128_u64[0] + 8) == 0;
                        remote_player_record_20 = remote_player_record_7;
                        if (value_19)
                            value_224 = 0;
                        else
                            value_224 = *(uint32 *)(vector_51.m128_u64[0] + 52);
                        vector_47.m128_i32[0] = value_224;
                        value_228 = vector_51.m128_u64[0];
                        ((void (*)())sin_cos_approx)(
                            &point_distance_6, buffer_1, remote_player_record_15,
                            AS_DOUBLE((uint64) * (uint32 *)(vector_51.m128_u64[0] + 32)), *(double *)vector_2.m128_u64,
                            vector_51.m128_u64[0], value_218, value_219, value_283, value_285, *(uint64 *)vector_36.m256_f32,
                            *(uint64 *)&vector_36.m256_f32[2], *(uint64 *)&vector_36.m256_f32[4], *(uint64 *)&vector_36.m256_f32[6],
                            *(uint64 *)vector_37.m256_f32, *(uint64 *)&vector_37.m256_f32[2], *(uint64 *)&vector_37.m256_f32[4],
                            *(uint64 *)&vector_37.m256_f32[6], *(uint64 *)vector_38.m256_f32);
                        ((void (*)())sin_cos_approx)(
                            &text_10, buffer_2, remote_player_record_16, AS_DOUBLE((uint64)vector_47.m128_u32[0]),
                            *(double *)vector_2.m128_u64, value_229, value_230, value_231, value_284, value_286,
                            *(uint64 *)vector_36.m256_f32, *(uint64 *)&vector_36.m256_f32[2], *(uint64 *)&vector_36.m256_f32[4],
                            *(uint64 *)&vector_36.m256_f32[6], *(uint64 *)vector_37.m256_f32, *(uint64 *)&vector_37.m256_f32[2],
                            *(uint64 *)&vector_37.m256_f32[4], *(uint64 *)&vector_37.m256_f32[6], *(uint64 *)vector_38.m256_f32);
                        vector_3.m128_u64[0] = (uint32)point_distance_6;
                        remote_player_record_7 = remote_player_record_20;
                        remote_player_record_15 = remote_player_record_19;
                        LOW32(value_232) = LOW32(buffer_2[0]) ^ wide_4;
                        *((float *)&value_232 + 1) = buffer_1[0];
                        point_distance_4 = (Vec128)(uint32)point_distance_6;
                        point_distance_4.m128_i32[1] = buffer_2[0];
                        vector_28 = v_mulps(point_distance_4, (Vec128)value_232);
                        value_233 = 0x41A0000041A00000LL;
                        vector_2.m128_i32[2] = 1101004800;
                        vector_2.m128_i32[3] = 1101004800;
                        vector_28.m128_u64[0] = v_fmadd213ps(vector_28, vector_2, vector_44).m128_u64[0];
                        vector_2.m128_u64[0] = 1101004800;
                        *(uint64 *)vector_36.m256_f32 = vector_28.m128_u64[0];
                        vector_36.m256_f32[2] = (float)(20.0 * *(float *)&text_10) + (float)(*(float *)&pointer_25 + 0.60000002);
                    } else {
                        value_228 = vector_51.m128_u64[0];
                        vector_36.m256_f32[2] = *((float *)remote_player_record_7 + 35);
                        *(uint64 *)vector_36.m256_f32 = *(uint64 *)((char *)remote_player_record_7 + 132);
                    }
                    pointer_19 = (uint32 *)(value_228 + 32);
                    remote_player_record_17 = remote_player_record_15;
                    if (!value_223)
                        pointer_19 = (uint32 *)(remote_player_record_15 + 148);
                    ((void (*)())sin_cos_approx)(
                        buffer_1, &text_10, remote_player_record_15, AS_DOUBLE((uint64)*pointer_19), *(double *)vector_2.m128_u64,
                        remote_player_record_15 + 148, value_218, value_219, value_283, value_285, *(uint64 *)vector_36.m256_f32,
                        *(uint64 *)&vector_36.m256_f32[2], *(uint64 *)&vector_36.m256_f32[4], *(uint64 *)&vector_36.m256_f32[6],
                        *(uint64 *)vector_37.m256_f32, *(uint64 *)&vector_37.m256_f32[2], *(uint64 *)&vector_37.m256_f32[4],
                        *(uint64 *)&vector_37.m256_f32[6], *(uint64 *)vector_38.m256_f32);
                    value_234 = 1082130432;
                    value_235 = 1082130432;
                    vector_2.m128_i32[2] = 1082130432;
                    vector_2.m128_i32[3] = 1082130432;
                    point_distance_5 = (Vec128 *)&wide_5;
                    value_236 = 1;
                    LOW32(value_237) = LOW32(buffer_1[0]) ^ wide_4;
                    HIGH32(value_237) = text_10;
                    *(uint64 *)&point_distance = v_fmadd213ps((Vec128)value_237, vector_2, vector_49).m128_u64[0];
                    vector_2.m128_u64[0] = DWORD2(wide_6);
                    if (vector_48.m128_f32[0] < 0.30000001)
                        point_distance_5 = (Vec128 *)&point_distance_6;
                    point_distance_6 = point_distance;
                    amount_28 = *((float *)&wide_6 + 2);
                    if (*((uint8 *)remote_player_record_7 + 43)) {
                        *(float *)&point_distance = get_point_distance((float *)(remote_player_record_17 + 176), vector_36.m256_f32);
                        if (*(float *)&point_distance <= 1.5) {
                            *(float *)&point_distance =
                                get_point_distance((float *)(remote_player_record_17 + 188), point_distance_5->m128_f32);
                            value_236 = *(float *)&point_distance > 0.60000002;
                        }
                    }
                    value_238 = vector_51.m128_u64[0];
                    if (!*((uint8 *)remote_player_record_7 + 37) ||
                        (value_239 = remote_player_record_21 - *((uint32 *)remote_player_record_7 + 13), value_239 > 0xBB7) ||
                        value_239 >= 0x15E && value_236) {
                        value_104 = vector_48.m128_f32[0] >= 0.30000001;
                        *((uint32 *)remote_player_record_7 + 46) = LOW32(vector_36.m256_f32[2]);
                        *(uint64 *)&point_distance = 0;
                        remote_player_record_7[22] = *(uint64 *)vector_36.m256_f32;
                        *(uint64 *)((char *)remote_player_record_7 + 188) = point_distance_5->m128_u64[0];
                        *((uint32 *)remote_player_record_7 + 49) = point_distance_5->m128_i32[2];
                        *((uint8 *)remote_player_record_7 + 43) = 1;
                        if (value_104) {
                            vector_2.m128_u64[0] = AT(uint32, value_238, 36);
                            *(uint64 *)&point_distance = 1065353216;
                            if (vector_2.m128_f32[0] > 1.0)
                                *(uint64 *)&point_distance = AT(uint32, value_238, 36);
                        }
                        task_body_move_to_point((int128 *)remote_player_record_7, (int64 *)point_distance_5, (int64 *)&vector_36,
                                                *(float *)&point_distance);
                        *((uint32 *)remote_player_record_7 + 43) = DWORD2(wide_5);
                        *(uint64 *)((char *)remote_player_record_7 + 164) = wide_5;
                        *((uint32 *)remote_player_record_7 + 13) = remote_player_record_21;
                        *((uint8 *)remote_player_record_7 + 37) = 1;
                        *((uint8 *)remote_player_record_7 + 216) = 2;
                        ++AT(uint32, online_player_table, 12852);
                    }
                    goto LABEL_759;
                }
                if (vector_48.m128_f32[0] < 0.30000001 || value_217 || *(uint8 *)(vector_51.m128_u64[0] + 4) ||
                    *(uint8 *)(vector_51.m128_u64[0] + 5) || *(uint8 *)(vector_51.m128_u64[0] + 7)) {
                    *(uint64 *)&point_distance = 1050253722;
                    if (vector_48.m128_f32[0] < 0.30000001 && !value_217 && !*(uint8 *)(vector_51.m128_u64[0] + 4) &&
                        !*(uint8 *)(vector_51.m128_u64[0] + 5) && !*(uint8 *)(vector_51.m128_u64[0] + 7)) {
                        vector_4.m128_i32[1] = vector_50.m128_i32[1];
                        vector_2.m128_u64[0] = *(uint32 *)(vector_51.m128_u64[0] + 24);
                        *(uint64 *)&point_distance = *(uint32 *)(vector_51.m128_u64[0] + 20);
                        vector_4.m128_f32[0] = (float)((float)(vector_49.m128_f32[0] - *(float *)&point_distance) *
                                                       (float)(vector_49.m128_f32[0] - *(float *)&point_distance)) +
                                               (float)((float)(vector_50.m128_f32[0] - vector_2.m128_f32[0]) *
                                                       (float)(vector_50.m128_f32[0] - vector_2.m128_f32[0]));
                        vector_3.m128_i32[1] = vector_50.m128_i32[1];
                        vector_3.m128_i32[0] = sqrtf(vector_4.m128_f32[0]);
                        if (vector_3.m128_f32[0] > 0.44999999) {
                            if (!*((uint8 *)remote_player_record_7 + 37) || *((uint8 *)remote_player_record_7 + 216) ||
                                (value_225 = value_222 - *((uint32 *)remote_player_record_7 + 13), value_225 > 0xBB7) ||
                                value_225 >= 0x1C2 &&
                                    (vector_4.m128_u64[0] = *((uint32 *)remote_player_record_7 + 42),
                                     vector_3.m128_u64[0] = *((uint32 *)remote_player_record_7 + 41),
                                     vector_2.m128_i32[1] = vector_4.m128_i32[1],
                                     vector_2.m128_f32[0] = (float)((float)(vector_3.m128_f32[0] - *(float *)&point_distance) *
                                                                    (float)(vector_3.m128_f32[0] - *(float *)&point_distance)) +
                                                            (float)((float)(vector_4.m128_f32[0] - vector_2.m128_f32[0]) *
                                                                    (float)(vector_4.m128_f32[0] - vector_2.m128_f32[0])),
                                     DWORD1(point_distance) = 0, LOW32(point_distance) = sqrtf(vector_2.m128_f32[0]),
                                     *(float *)&point_distance > 0.44999999)) {
                                value_226 = 0x40000000;
                                value_227 = 0x40000000;
                                vector_2.m128_i32[2] = 0x40000000;
                                vector_2.m128_i32[3] = 0x40000000;
                                vector_3.m128_i32[0] = 1065353216;
                                vector_3.m128_i32[1] = 1065353216;
                                vector_3.m128_i32[2] = 1065353216;
                                vector_3.m128_i32[3] = 1065353216;
                                *(uint64 *)&point_distance =
                                    v_blendvps(vector_3, vector_2, v_cmpltss((Vec128)0x40400000u, (Vec128)vector_47.m128_u32[0]))
                                        .m128_u64[0];
                                vector_2.m128_u64[0] = *(uint32 *)(vector_51.m128_u64[0] + 32);
                                task_ped_go_to_point_146042(remote_player_record_7, pointer_18, AS(vec_f4, *(float *)&point_distance),
                                                            vector_2.m128_f32[0]);
                                *((uint32 *)remote_player_record_7 + 43) = *((uint32 *)pointer_18 + 2);
                                *(uint64 *)((char *)remote_player_record_7 + 164) = *(uint64 *)pointer_18;
                                *((uint32 *)remote_player_record_7 + 13) = remote_player_record_21;
                                *((uint8 *)remote_player_record_7 + 37) = 1;
                                *((uint8 *)remote_player_record_7 + 216) = 0;
                                ++AT(uint32, online_player_table, 12844);
                            }
                        }
                    }
                    goto LABEL_759;
                }
                vector_29 = (Vec128)0x3F933333u;
                value_242 = vector_51.m128_u64[0];
                vector_29.m128_f32[0] = (float)(vector_48.m128_f32[0] * 1.15) + 0.5;
                value_243 = vector_51.m128_u64[0] + 40;
                vector_30.m128_i32[0] = 1056964608;
                vector_30.m128_i32[1] = 1056964608;
                vector_30.m128_i32[2] = 1056964608;
                vector_30.m128_i32[3] = 1056964608;
                vector_31 = v_blendvps(vector_30, vector_29, v_cmpltss((Vec128)0, vector_48));
                vector_32 = (Vec128)0x41200000u;
                vector_30.m128_i32[0] = 1069547520;
                vector_30.m128_i32[1] = 1069547520;
                vector_30.m128_i32[2] = 1069547520;
                vector_30.m128_i32[3] = 1069547520;
                vector_32.m128_i32[0] = minf(10.0, vector_31.m128_f32[0]);
                vector_33 = v_blendvps(vector_32, vector_30, v_cmpltss(vector_31, (Vec128)0x3FC00000u));
                vector_47 = vector_33;
                get_heading_from_vector((float *)(vector_51.m128_u64[0] + 40));
                vector_34 = (Vec128)AT(uint64, value_242, 40);
                vector_30.m128_i32[0] = vector_48.m128_i32[0];
                vector_30.m128_i32[1] = vector_48.m128_i32[0];
                vector_30.m128_i32[2] = vector_48.m128_i32[0];
                vector_30.m128_i32[3] = vector_48.m128_i32[0];
                LOW32(remote_player_record_19) = vector_33.m128_i32[0];
                vector_3 = v_divps(vector_34, vector_30);
                vector_34.m128_i32[0] = vector_47.m128_i32[0];
                vector_34.m128_i32[1] = vector_47.m128_i32[0];
                vector_34.m128_i32[2] = vector_47.m128_i32[0];
                vector_34.m128_i32[3] = vector_47.m128_i32[0];
                value_244 = v_fmadd213ps(vector_34, vector_3, (Vec128)AT(uint64, value_242, 20)).m128_u64[0];
                vector_47 = vector_3;
                *(uint64 *)vector_36.m256_f32 = value_244;
                vector_36.m256_f32[2] = AT(float, value_242, 28);
                if (!*((uint8 *)remote_player_record_7 + 37))
                    goto LABEL_771;
                if (*((uint8 *)remote_player_record_7 + 216) != 1)
                    goto LABEL_771;
                amount_23 = *((float *)remote_player_record_7 + 50);
                value_245 = remote_player_record_21 - *((uint32 *)remote_player_record_7 + 13);
                vector_44.m128_i32[0] = *((uint32 *)remote_player_record_7 + 51);
                LOW32(pointer_25) = AT(uint32, value_242, 36);
                vector_2.m128_u64[0] = (uint32)remote_player_record_19;
                *(double *)&point_distance = AS(double, ((vec_f4 (*)())wrap_angle_difference)(value_243, remote_player_record_12, amount_23,
                                                                                              *(float *)&remote_player_record_19));
                if (value_245 > 0x3E7 || value_245 >= 0x78 && (vector_44.m128_f32[0] != *(float *)&pointer_25 ||
                                                               (vector_2.m128_i32[0] = 0x7FFFFFFF, vector_2.m128_i32[1] = 0x7FFFFFFF,
                                                                *(uint64 *)&point_distance = point_distance & vector_2.m128_u64[0],
                                                                *(float *)&point_distance > 0.34900001))) {
                LABEL_771:
                    vector_2.m128_u64[0] = 1193033728;
                    task_ped_go_to_point_146042(remote_player_record_7, &vector_36, AS(vec_f4, AT(float, value_242, 36)), 40000.0);
                    remote_player_record_18 = remote_player_record_19;
                    *((uint32 *)remote_player_record_7 + 43) = LOW32(vector_36.m256_f32[2]);
                    *(uint64 *)((char *)remote_player_record_7 + 164) = *(uint64 *)vector_36.m256_f32;
                    *((uint32 *)remote_player_record_7 + 13) = remote_player_record_21;
                    *((uint8 *)remote_player_record_7 + 37) = 1;
                    *((uint8 *)remote_player_record_7 + 216) = 1;
                    *((uint32 *)remote_player_record_7 + 50) = remote_player_record_18;
                    *(uint64 *)&point_distance = AT(uint32, value_242, 36);
                    *((uint32 *)remote_player_record_7 + 51) = point_distance;
                    ++AT(uint32, online_player_table, 12844);
                }
                if (*((uint8 *)remote_player_record_7 + 31))
                    goto LABEL_759;
                vector_2.m128_u64[0] = vector_48.m128_u64[0];
                *(uint64 *)&point_distance = 0;
                if (vector_48.m128_f32[0] <= 0.0)
                    goto LABEL_759;
                vector_4.m128_u64[0] = vector_47.m128_u64[0];
                vector_3.m128_u64[0] = AT(uint32, value_242, 20);
                vector_3.m128_f32[0] = AT(float, value_242, 20) - vector_49.m128_f32[0];
                LOW32(value_246) = vector_47.m128_i32[1];
                HIGH32(value_246) = vector_47.m128_i32[1];
                vector_2.m128_u64[0] = value_246;
                DWORD1(point_distance) = vector_47.m128_i32[1];
                *(float *)&point_distance = (float)(vector_47.m128_f32[0] * vector_3.m128_f32[0]) +
                                            (float)(vector_47.m128_f32[1] * (float)(AT(float, value_242, 24) - vector_50.m128_f32[0]));
                if (*(float *)&point_distance <= 0.80000001)
                    goto LABEL_759;
                vector_4 = vector_48;
                vector_2 = (Vec128)0x3FB33333u;
                vector_35 = vector_48;
                vector_35.m128_f32[0] = (float)(*(float *)&point_distance * 0.60000002) + vector_48.m128_f32[0];
                vector_4.m128_f32[0] = vector_48.m128_f32[0] * 0.5;
                vector_2.m128_i32[0] = minf(minf((float)(vector_48.m128_f32[0] * 1.4) + 1.0, 9.5), vector_35.m128_f32[0]);
                vector_3 = v_cmpltss(vector_35, vector_4);
                vector_2.m128_u64[0] = v_blendvps(vector_2, vector_4, vector_3).m128_u64[0];
                vector_4.m128_u64[0] = 1085485875;
                if (vector_2.m128_f32[0] < 5.5999999 ||
                    (vector_3.m128_u64[0] = 1065353216, vector_2.m128_u64[0] = 0,
                     amount_24 = (float)(*(float *)&point_distance + -0.80000001) / 1.5, value_104 = amount_24 >= 0.0,
                     DWORD1(point_distance) = 0, *(float *)&point_distance = (float)(minf(1.0, amount_24) * 0.15000001) + 1.0,
                     !value_104) ||
                    *(float *)&point_distance <= 1.0) {
                LABEL_759:
                    restore_body_movement_rate(remote_player_record_7, 1);
                } else {
                    AT(uint32, online_player_table, 12896) += *((uint8 *)remote_player_record_7 + 217) == 0;
                    ((int64 (*)())set_ped_movement_rate)(remote_player_record_7);
                    *((uint8 *)remote_player_record_7 + 217) = 1;
                }
                value_240 = vector_51.m128_u64[0];
                value_52 = value_298;
                value_20 = remote_player_record_21;
                if (*(uint8 *)(vector_51.m128_u64[0] + 3)) {
                    *(uint64 *)&point_distance = *(uint32 *)(vector_51.m128_u64[0] + 32);
                    value_241 = value_290;
                    *((uint32 *)remote_player_record_7 + 37) = point_distance;
                    *((uint32 *)remote_player_record_7 + 20) = value_241;
                    *((uint8 *)remote_player_record_7 + 44) = 1;
                } else {
                    if (!*((uint8 *)remote_player_record_7 + 44))
                        goto LABEL_545;
                    value_241 = *((uint32 *)remote_player_record_7 + 20);
                }
                if (value_20 - value_241 < 0) {
                    DWORD1(point_distance) = vector_50.m128_i32[1];
                    LOW32(point_distance) = sqrtf((float)((float)(vector_49.m128_f32[0] - AT(float, value_240, 20)) *
                                                          (float)(vector_49.m128_f32[0] - AT(float, value_240, 20))) +
                                                  (float)((float)(vector_50.m128_f32[0] - AT(float, value_240, 24)) *
                                                          (float)(vector_50.m128_f32[0] - AT(float, value_240, 24))));
                    vector_2.m128_u64[0] = 1065353216;
                    if (*(float *)&point_distance <= 1.0) {
                        *(uint64 *)&point_distance = *((uint32 *)remote_player_record_7 + 37);
                        set_ped_heading((int128 *)remote_player_record_7, *(float *)&point_distance);
                        value_20 = remote_player_record_21;
                        ++AT(uint32, online_player_table, 12848);
                    }
                } else {
                    *((uint8 *)remote_player_record_7 + 44) = 0;
                }
            LABEL_545:
                current_online_player_table_4 = online_player_table;
                ++current_remote_interpolation_data_2;
                LOW32(value_45) = AT(uint32, online_player_table, 12808);
                goto LABEL_153;
            }
            value_119 = *(uint32 *)&pointer_25[8 * value_116 + 892];
            value_120 = value_118;
            for (i12 = 0; value_117 != i12; ++i12) {
                if (*(uint64 *)(value_120 - 4) == *(uint64 *)&pointer_25[8 * value_116 + 892])
                    goto LABEL_355;
                value_120 += 16;
            }
            LOW32(i12) = value_117;
        LABEL_355:
            if ((uint32)i12 == ped_items_to_buffer_2) {
                ped_items_to_buffer_3 = ped_items_to_buffer_2;
                value_121 = value_115;
                if (is_local_model_category_two(value_119)) {
                    ++value_292;
                    value_118 = ped_items_to_buffer_7;
                    value_115 = value_121;
                    ped_items_to_buffer_2 = ped_items_to_buffer_3;
                    goto LABEL_360;
                }
                value_118 = ped_items_to_buffer_7;
                LOW32(value_115) = value_121;
                LOW32(value_119) = *(uint32 *)&pointer_25[8 * value_116 + 892];
                ped_items_to_buffer_2 = ped_items_to_buffer_3;
            }
            pointer_9 = pointer_25;
            value_122 = (int)value_115;
            value_115 = (uint32)(value_115 + 1);
            *(uint32 *)&pointer_25[8 * value_122 + 892] = value_119;
            *(uint32 *)&pointer_9[8 * value_122 + 896] = *(uint32 *)&pointer_9[8 * value_116 + 896];
        LABEL_360:
            ++value_116;
        }
    }
    online_current_step_name = "bodies: pvp";
    if (AT(uint8, value_52, 50) && online_local_packet) {
        value_247 = AT(uint64, value_52, 8);
        value_248 = value_52;
        value_249 = 0;
        value_250 = 0;
        vector_49.m128_u64[0] = value_247;
        while (value_250 != 9472) {
            if (*(uint8 *)(online_player_table + value_250 + 29) &&
                (uint32)is_remote_body_valid(value_250 + online_player_table, AT(uint64, value_248, 24)) &&
                *(uint8 *)(online_player_table + value_250 + 266) && !*(uint8 *)(online_player_table + value_250 + 30)) {
                value_251 = value_249++;
                *(uint64 *)&vector_36.m256_f32[2 * value_251] = value_250 + online_player_table;
            }
            value_250 += 296;
        }
        current_online_local_packet_2 = online_local_packet;
        value_252 = value_249 & (uint32) ~(value_249 >> 31);
        value_253 = 0;
        value_254 = online_local_packet + 7232;
        value_255 = online_local_packet + 7744;
        while (value_253 != 32) {
            value_256 = 0;
            value_257 = 0;
            value_258 = 0;
            value_259 = value_254 + 16 * value_253;
            value_260 = value_255 + 16 * value_253;
            while (value_252 != value_257) {
                value_261 = *(uint64 *)&vector_36.m256_f32[2 * value_257];
                value_262 = AT(uint8, value_261, 28);
                if (*(uint8 *)value_259 == value_262)
                    value_256 |= AT(uint64, value_259, 8) == AT(uint64, value_261, 16);
                if (*(uint8 *)value_260 == value_262)
                    value_258 |= AT(uint64, value_260, 8) == AT(uint64, value_261, 16);
                ++value_257;
            }
            if (!value_256)
                *(uint128 *)value_259 = 0u;
            if (!value_258)
                *(uint128 *)value_260 = 0u;
            ++value_253;
        }
        for (i13 = 0; i13 != value_252; ++i13) {
            text_7 = *(uint64 *)&vector_36.m256_f32[2 * i13];
            pointer_20 = (uint64 *)(current_online_local_packet_2 + 7752);
            value_263 = 0;
            value_264 = 0;
            value_265 = -1;
            while (value_264 != 32) {
                value_266 = *((uint8 *)pointer_20 - 8);
                if (value_266 == AT(uint8, text_7, 28))
                    value_263 |= *pointer_20 == AT(uint64, text_7, 16);
                value_267 = value_265;
                if (!value_266)
                    value_267 = value_264;
                if (value_265 < 0)
                    value_265 = value_267;
                ++value_264;
                pointer_20 += 2;
            }
            if (!value_263 && value_265 >= 0) {
                call_entity_value_native(NATIVE_SET_PED_CAN_RAGDOLL, *(int128 **)&vector_36.m256_f32[2 * i13], 0);
                call_entity_value_native(NATIVE_SET_PED_CAN_RAGDOLL_FROM_PLAYER_IMPACT, (int128 *)text_7, 0);
                current_online_local_packet_2 = online_local_packet;
                value_268 = 16LL * (uint32)value_265;
                *(uint8 *)(online_local_packet + value_268 + 7744) = AT(uint8, text_7, 28);
                *(uint64 *)(current_online_local_packet_2 + value_268 + 7752) = AT(uint64, text_7, 16);
            }
        }
        if ((uint32)(vector_49.m128_i32[0] - AT(uint32, current_online_local_packet_2, 8264)) > 0x3E8) {
            value_269 = vector_49.m128_i32[0];
            pvp_group = choose_pvp_group(value_298, vector_49.m128_i32[0]);
            AT(uint32, online_local_packet, 8264) = value_269;
            if (pvp_group) {
                for (i14 = 0; value_252 != i14; ++i14) {
                    pointer_21 = *(int128 **)&vector_36.m256_f32[2 * i14];
                    if ((uint32)get_ped_model_native(pointer_21) != pvp_group)
                        reset_ped_task_value(pointer_21, pvp_group);
                }
            }
        }
        value_270 = 0;
        while (2) {
            if (value_270 == value_252)
                return;
            text_8 = *(uint64 *)&vector_36.m256_f32[2 * value_270];
            value_271 = AT(uint8, text_8, 28);
            value_272 = AT(uint8, value_298, 53);
            vector_51.m128_i32[0] = value_271;
            can_players_interact_2 = can_players_interact(value_272, value_271);
            value_273 = 0;
            for (i15 = 0; i15 != 512; i15 += 16) {
                value_274 = *(uint8 *)(online_local_packet + i15 + 7232) == value_271;
                value_273 |= value_274;
            }
            if (can_players_interact_2 != value_273) {
                LOW32(current_remote_interpolation_data_3) = can_players_interact_2;
                if (can_players_interact_2) {
                    pvp_group_2 = choose_pvp_group(value_298, vector_49.m128_i32[0]);
                    if (!pvp_group_2)
                        goto LABEL_874;
                } else {
                    pvp_group_2 = 0;
                }
                LOW32(remote_player_record_19) = pvp_group_2;
                vector_48.m128_u64[0] = value_270;
                value_275 = 0;
                LOW32(vector_46.m128d_f64[0]) = get_ped_model_native((int128 *)text_8);
                LOW32(remote_player_record_21) = 1900671690;
                while (value_275 != 19) {
                    wide_6 = *(uint128 *)text_8;
                    *(uint64 *)&wide_7 = value_275;
                    LOW32(amount_25) = call_native_no_result_buffer(NATIVE_GET_DAMAGE_MODIFIER_FOR_DAMAGE_TYPE, &wide_6, 3);
                    ++value_275;
                    LOW32(remote_player_record_21) = minf(amount_25, *(float *)&remote_player_record_21);
                }
                value_276 = 0;
                pointer_22 = (uint8 *)(online_local_packet + 7232);
                value_277 = -1;
                while (value_276 != 32) {
                    if (*pointer_22 == value_271)
                        value_277 = value_276;
                    ++value_276;
                    pointer_22 += 16;
                }
                if ((uint32)current_remote_interpolation_data_3) {
                    if ((uint32)remote_player_record_19 != LOW32(vector_46.m128d_f64[0]))
                        reset_ped_task_value((int128 *)text_8, remote_player_record_19);
                    call_entity_value_native(NATIVE_SET_ENTITY_CAN_BE_DAMAGED, (int128 *)text_8, 1u);
                    call_entity_value_native(NATIVE_SET_ENTITY_INVINCIBLE, (int128 *)text_8, 0);
                    wide_5 = *(uint128 *)text_8;
                    value_294 = 1;
                    value_295 = 1862763509;
                    call_native_no_result_buffer(NATIVE_SET_ENTITY_CAN_BE_DAMAGED_BY_RELATIONSHIP_GROUP, &wide_5, 4);
                    if (*(float *)&remote_player_record_21 < 0.5) {
                        for (i16 = 0; i16 != 19; ++i16) {
                            wide_6 = *(uint128 *)text_8;
                            *(uint64 *)&wide_7 = i16;
                            *((uint64 *)&wide_7 + 1) = 1065353216;
                            call_native_no_result_buffer(NATIVE_SET_DAMAGE_MODIFIER_FOR_DAMAGE_TYPE, &wide_6, 4);
                        }
                    }
                    current_online_local_packet_3 = online_local_packet;
                    value_278 = 0;
                    pointer_23 = (uint8 *)(online_local_packet + 7232);
                    while (value_277 < 0 && value_278 < 0x20) {
                        if (!*pointer_23)
                            value_277 = value_278;
                        ++value_278;
                        pointer_23 += 16;
                    }
                    if (value_277 >= 0) {
                        value_279 = LOW32(vector_46.m128d_f64[0]);
                        value_280 = 16LL * (uint32)value_277;
                        *(uint8 *)(online_local_packet + 7232 + value_280) = value_271;
                        *(uint64 *)(current_online_local_packet_3 + value_280 + 7240) = AT(uint64, text_8, 16);
                        *(uint32 *)(current_online_local_packet_3 + value_280 + 7236) = value_279;
                    }
                    ++AT(uint32, current_online_local_packet_3, 8360);
                    text_9 = "open to our shots";
                } else {
                    if (value_277 >= 0) {
                        value_281 = 16LL * (uint32)value_277;
                        value_282 = *(uint32 *)(online_local_packet + value_281 + 7236);
                        *(uint128 *)(online_local_packet + 7232 + value_281) = 0u;
                        if (value_282) {
                            if (value_282 != LOW32(vector_46.m128d_f64[0]))
                                reset_ped_task_value((int128 *)text_8, value_282);
                        }
                    }
                    call_entity_value_native(NATIVE_SET_ENTITY_CAN_BE_DAMAGED, (int128 *)text_8, 0);
                    text_9 = "closed";
                    ++AT(uint32, online_local_packet, 8364);
                }
                ped_model_native = get_ped_model_native((int128 *)text_8);
                write_log_line("rv pvp body #%d: %s | group %x -> %x, min damage mult %d%%", vector_51.m128_i32[0], text_9,
                               LOW32(vector_46.m128d_f64[0]), ped_model_native, (int)(float)(*(float *)&remote_player_record_21 * 100.0));
                value_270 = vector_48.m128_u64[0];
            }
        LABEL_874:
            ++value_270;
            continue;
        }
    }
}

// Handles joining, seating, waypoints, teleports and death messages with other players.
int64 update_online_player_actions(int64 arg_1, double amount_1) {
    Vec128 vector_1, vector_2, current_online_tag_text_size, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9,
        vector_10, vector_11, vector_12, vector_13;
    Vec128 vector_14, vector_15, vector_16, vector_17, vector_18, vector_19, vector_20, vector_21, vector_22, vector_23, vector_24,
        vector_25, vector_26, vector_27;
    Vec128 vector_28, vector_29, vector_30;
    int64 result, value_2, value_3, value_4, value_5, value_7, value_14, value_16, value_19, value_20, j, value_24, value_25, value_27;
    int64 value_28, value_29, value_30, k, value_38, value_41, value_42, value_43, current_online_blip_records, value_48, value_49,
        value_50, m, entity_component_checked;
    int64 value_58, value_59, value_60, entry, game_global_pointer, value_61, current_online_player_table, current_synced_vehicle_table,
        value_62, value_63, value_64, value_67, value_70, value_73;
    int64 current_online_blip_records_3, value_74, value_77, value_78, current_online_blip_records_4, current_game_world_state, entity,
        current_online_blip_records_5, current_game_world_state_2, nn, current_online_blip_records_6, value_83, value_84, value_88;
    int64 value_89, value_90, value_95, value_96, value_97, value_101, blip_entry, blip_entry_2, i2, current_online_blip_records_7,
        value_103, value_105, i3, current_online_blip_records_8;
    int64 menu_texture, value_113, value_114, current_shared_helper_state, value_115, value_117, value_120, value_121,
        current_game_world_state_4, value_123, current_online_blip_records_9, current_online_blip_records_10, value_130, value_131;
    int64 current_online_blip_records_12, value_136, value_137, i5, value_140, value_141, value_144, value_149,
        current_online_blip_records_13, value_151, value_152, i7, i8, value_155;
    int64 value_158, value_159, value_162, value_164, player_slot_index_4, value_169, value_176, value_180, current_online_blip_records_14;
    uint64 value_1, i, value_8, value_12, value_17, value_18, value_23, value_26, value_54, n, ii, jj, value_65, value_71;
    uint64 value_72, value_79, value_80, i1, value_106, value_110, value_111, value_112, value_128, value_129, value_133, value_139,
        value_146, value_157;
    uint64 value_161, value_171, value_173, value_175, current_game_world_state_5;
    double amount_2, amount_12, amount_14, amount_24, amount_52;
    char value_6, value_10, value_11, value_31, value_32, value_34, value_35, value_39, value_40, value_44, value_57, is_ped_a_cop,
        value_69, value_76;
    char value_109, value_132, value_143, value_167, value_170;
    float amount_3, amount_4, amount_5, amount_6, amount_7, amount_8, amount_9, amount_10, amount_11, amount_13, amount_15, amount_16,
        amount_17, amount_18;
    float amount_19, amount_20, amount_21, amount_22, amount_23, amount_25, amount_26, amount_27, amount_28, amount_29, text_width,
        text_width_2, amount_30, amount_31;
    float amount_32, amount_33, amount_34, amount_35, amount_36, amount_37, amount_38, absolute_float_2, absolute_float_3, amount_39,
        amount_40, amount_41, amount_42, absolute_float_4;
    float amount_43, amount_44, text_width_3, amount_45, amount_46, amount_47, amount_48, amount_49, amount_50, amount_51;
    int16 value_9;
    int is_finite_float_118b6f_2, value_13, is_finite_float_118b6f_3, is_within_symmetric_range_2, value_33, value_45, value_46, value_47,
        value_51, player_hit_time, value_56, is_valid, is_remote_body_valid_2, is_remote_entity_still_ours_2;
    int is_remote_entity_still_ours_3, value_68, kk, vehicle_max_number, value_81, ground_height, is_online_feature_enabled_2, value_87,
        value_94, adjust_blip_color_2, value_107, free_draw_slots, value_116, value_119;
    int value_124, value_125, value_126, current_online_blip_records_11, is_finite_float_118b6f_4, value_134, value_135, value_138,
        value_145, value_147, value_150, value_153, value_156, value_165;
    int is_finite_float_118b6f_5, value_174, value_177, value_178, value_179;
    uint32 value_15, value_37, value_86, valid_new_blip, valid_new_blip_2, valid_new_blip_3, value_93, theme_accent_color, add_blip,
        add_blip_2, add_blip_3, value_104, value_108, value_118;
    uint32 value_122, blend_color_toward_accent_2, theme_accent_color_2, value_142, player_slot_index, player_slot_index_2,
        player_slot_index_3, value_166, value_168;
    uint8 value_21, value_52, value_53, value_66, value_85, value_91, value_99, value_100, value_102;
    bool value_22, value_75, value_82, value_98, value_127;
    uint16 value_36;
    int32 value_55, value_92, value_148, value_163, value_172;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11, wide_12, wide_13, i6;
    int is_ped_in_vehicle_2, is_game_in_single_session_2, value_154;
    int8 value_160;
    uint8 *pointer_1;
    int128 *pointer_2;
    uint8 *current_online_blip_records_2;
    uint8 *pointer_3;
    int64 *car_copy;
    char *text_1;
    uint8 *entry_2;
    char *text;
    char *text_2;
    uint8 *mm;
    Vec128 *pointer_4;
    Vec128 *pointer_5;
    char *text_3;
    int64 *car_copy_2;
    int64 *car_copy_3;
    uint8 *text_4;
    uint8 *string;
    uint8 *string_2;
    uint8 *write_number_text_2;
    uint8 *string_3;
    int128 *pointer_6;
    char *text_5;
    uint8 *text_6;
    char *text_7;
    int128 *current_game_world_state_3;
    uint64 *pointer_7;
    uint8 *text_8;
    uint8 *pointer_8;
    uint8 *pointer_9;
    int64 *car_copy_4;
    int64 *car_copy_5;
    uint32 *pointer_10;
    uint32 *pointer_11;
    uint8 *pointer_12;
    uint8 *pointer_13;
    uint8 *text_9;
    uint8 *write_number_text_3;
    uint8 *write_number_text_4;
    char *text_10;
    char *text_11;
    uint8 *text_12;
    uint8 *i4;
    char *string_4;
    uint8 *text_13;
    char *hash_table_entry;
    int128 *pointer_14;
    int128 *pointer_15;
    uint8 *text_14;
    uint8 *string_5;
    uint8 *string_6;
    uint8 *text_15;
    uint8 *string_7;
    uint8 *string_8;
    uint8 *text_16;
    uint8 *string_9;
    uint8 *string_10;
    uint8 *write_number_text_5;
    uint8 *string_11;
    uint8 *text_17;
    uint8 *string_12;
    uint8 *string_13;
    uint8 *text_18;
    uint8 *string_14;
    uint8 *string_15;
    uint8 *write_number_text_6;
    uint8 *string_16;
    uint8 *write_number_text_7;
    uint8 *pointer_16;
    uint8 *pointer_17;
    char *text_19;
    char *text_20;
    uint32 *pointer_18;
    float *pointer_19;
    uint32 *pointer_20;
    char *text_21;
    uint8 *pointer_21;
    int32 buffer_1[16];
    uint32 buffer_2[32];
    char string_17[159];
    uint64 buffer_3[4];
    uint128 buffer_4[99];
    uint64 buffer_5[16];
    float buffer_6[38];
    float buffer_7[9];
    uint64 buffer_8[64];
    uint64 buffer_9[33];
    char string_18[8];
    uint8 string_19[12];

    // Never set in the original either: leftovers of the registers.
    memset_zero(vector_1);
    result = online_blip_records;
    if (!online_blip_records)
        return result;
    value_1 = AT(uint64, arg_1, 8);
    current_online_blip_records_14 = online_blip_records;
    value_2 = arg_1;
    amount_2 = 0.0;
    vector_30.m128_u64[0] = online_blip_records + 4304;
    vector_25.m128_u64[0] = value_1;
    value_3 = 120;
    for (i = 0;; ++i) {
        value_4 = AT(uint64, arg_1, 152);
        value_5 = LOW_INT32(amount_2);
        if (!value_4 || i > 0x1F)
            break;
        value_6 = *(uint8 *)(value_4 + value_3 - 104);
        if (value_6 && *(uint8 *)(value_4 + value_3 - 103) && value_6 != AT(uint8, arg_1, 53)) {
            amount_3 = *(double *)(value_4 + value_3 - 64);
            amount_52 = amount_2;
            if (!(uint32)((int64 (*)())is_finite_float_118b6f)(amount_3) ||
                (amount_4 = *(double *)(value_4 + value_3 - 56), !(uint32)((int64 (*)())is_finite_float_118b6f)(amount_4)) ||
                (amount_5 = *(double *)(value_4 + value_3 - 48), !(uint32)((int64 (*)())is_finite_float_118b6f)(amount_5)) ||
                !(uint32)((int64 (*)())is_finite_float_118b6f)(*(float *)(value_4 + value_3 - 68))) {
                amount_2 = amount_52;
                goto LABEL_17;
            }
            value_7 = 88 * value_5;
            value_8 = vector_30.m128_u64[0];
            *(uint128 *)(vector_30.m128_u64[0] + value_7 + 56) = 0u;
            *(uint128 *)(value_8 + value_7 + 72) = 0u;
            *(uint128 *)(value_8 + value_7 + 32) = 0u;
            *(uint128 *)(value_8 + value_7 + 48) = 0u;
            AT(uint128, value_8, value_7) = 0u;
            *(uint128 *)(value_8 + value_7 + 16) = 0u;
            AT(uint8, value_8, value_7) = *(uint8 *)(value_4 + value_3 - 104);
            value_9 = *(uint16 *)(value_4 + value_3 - 96);
            *(uint8 *)(value_8 + value_7 + 1) = (value_9 & 0x10) != 0;
            *(uint8 *)(value_8 + value_7 + 2) = *(uint8 *)(value_4 + value_3 - 103) == 4;
            value_10 = *(uint8 *)(value_4 + value_3 - 89);
            *(uint8 *)(value_8 + value_7 + 3) = value_10;
            if ((value_9 & 0x10) != 0) {
                value_11 = 0;
            } else {
                value_11 = *(uint8 *)(value_4 + value_3 - 93);
                if ((uint8)(value_11 - 101) < 0x9Cu)
                    value_11 = 100;
            }
            value_12 = vector_30.m128_u64[0] + value_7;
            AT(uint8, value_12, 4) = value_11;
            AT(uint32, value_12, 12) = *(uint32 *)(value_4 + value_3 - 68);
            if (value_10) {
                vector_29.m128_f32[0] = (float)(*(float *)(value_4 + value_3 + 12) * *(float *)(value_4 + value_3 + 12)) +
                                        (float)((float)(*(float *)(value_4 + value_3 + 8) * *(float *)(value_4 + value_3 + 8)) +
                                                (float)((float)(AT(float, value_4, value_3) * AT(float, value_4, value_3)) +
                                                        (float)(*(float *)(value_4 + value_3 + 4) * *(float *)(value_4 + value_3 + 4))));
                is_finite_float_118b6f_2 = ((int64 (*)())is_finite_float_118b6f)(vector_29.m128_f32[0]);
                value_13 = 1067030938;
                if (vector_29.m128_f32[0] < 1.2 && is_finite_float_118b6f_2 && vector_29.m128_f32[0] > 0.80000001) {
                    get_heading_from_quaternion((float *)(value_4 + value_3));
                    goto LABEL_27;
                }
            } else if ((value_9 & 4) != 0) {
                if (*(uint8 *)(value_4 + value_3 - 87)) {
                    vector_29.m128_i32[0] = *(uint32 *)(value_4 + value_3 + 40);
                    value_13 = vector_29.m128_i32[0];
                    if ((uint32)((int64 (*)())is_finite_float_118b6f)(vector_29.m128_f32[0]))
                    LABEL_27:
                        AT(uint32, value_12, 12) = value_13;
                }
            }
            value_14 = value_4 + value_3 - 64;
            value_15 = LOW32(amount_52) + 1;
            AT(uint64, value_12, 32) = AT(uint64, value_14, 16);
            AT(uint128, value_12, 16) = *(uint128 *)value_14;
            AT(uint128, value_12, 40) = AT(uint128, value_14, 40);
            AT(uint64, value_12, 56) = AT(uint64, value_14, 56);
            fill_player_tag_info(arg_1, (uint8 *)value_12);
            *(uint64 *)&amount_2 = value_15;
        }
    LABEL_17:
        value_3 += 168;
    }
    amount_52 = amount_2;
    *(uint64 *)&wide_13 = vector_30.m128_u64[0] + 88LL * LOW_INT32(amount_2);
    value_16 = game_world_state + 8760;
    value_17 = 0;
    value_18 = 0;
    current_game_world_state_5 = game_world_state;
    vector_29.m128_u64[0] = arg_1;
    vector_26.m128_i32[0] = 64 - LOW32(amount_2);
    value_180 = game_world_state + 8752;
    value_19 = current_online_blip_records_14 + 9936;
    value_176 = current_online_blip_records_14 + 88LL * LOW_INT32(amount_2) + 4344;
    while (2) {
        vector_27.m128_u64[0] = value_17;
        if (value_18 != 64 && value_18 < AT(uint8, current_game_world_state_5, 8740) && (int)value_17 < vector_26.m128_i32[0]) {
            value_20 = 24 * value_18;
            vector_28.m128_u64[0] = value_18;
            value_21 = *(uint8 *)(value_180 + 24 * value_18);
            *(uint64 *)&i6 = value_180 + value_20;
            is_finite_float_118b6f_3 = 1;
            if (value_21 && value_21 != AT(uint8, value_2, 53))
                is_finite_float_118b6f_3 = ((int64 (*)())is_finite_float_118b6f)(AT(float, i6, 4)) ^ 1;
            for (j = 0; j != 3; ++j) {
                is_within_symmetric_range_2 = is_within_symmetric_range(AS(vec_f4, *(float *)(value_16 + 4 * j)), AS(vec_f4, 20000.0));
                is_finite_float_118b6f_3 |= is_within_symmetric_range_2 ^ 1;
            }
            value_2 = vector_29.m128_u64[0];
            value_22 = is_finite_float_118b6f_3 == 0;
            value_23 = 0;
            value_24 = *(uint64 *)(vector_29.m128_u64[0] + 152);
            pointer_1 = (uint8 *)(value_24 + 16);
            while (value_24 && value_23 <= 0x1F && value_22) {
                value_22 = *pointer_1 != value_21;
                ++value_23;
                pointer_1 += 168;
            }
            if (value_22) {
                value_25 = wide_13;
                value_26 = vector_28.m128_u64[0];
                value_27 = 0;
                value_28 = 0;
                value_17 = (uint32)(vector_27.m128_i32[0] + 1);
                value_29 = 88LL * vector_27.m128_i32[0];
                *(uint128 *)(wide_13 + value_29 + 56) = 0u;
                *(uint128 *)(value_25 + value_29 + 72) = 0u;
                value_30 = value_25 + value_29;
                *(uint128 *)(value_25 + value_29 + 32) = 0u;
                *(uint128 *)(value_25 + value_29 + 48) = 0u;
                AT(uint128, value_25, value_29) = 0u;
                *(uint128 *)(value_25 + value_29 + 16) = 0u;
                value_31 = *(uint8 *)i6;
                while (value_27 != 2304) {
                    value_32 = AT(uint8, value_19, value_27);
                    if (value_32 == value_31) {
                        value_33 = AT(uint32, i6, 20);
                        value_28 = value_19 + value_27;
                        goto LABEL_58;
                    }
                    if (!value_28 ||
                        *(uint8 *)value_28 && (!value_32 || *(uint32 *)(value_19 + value_27 + 8) - AT(uint32, value_28, 8) < 0))
                        value_28 = value_19 + value_27;
                    value_27 += 36;
                }
                value_33 = AT(uint32, i6, 20);
                if (*(uint8 *)value_28 != value_31) {
                    value_34 = 1;
                    value_35 = 0;
                    goto LABEL_61;
                }
            LABEL_58:
                value_36 = AT(uint16, value_28, 2);
                value_35 = 1;
                if (value_36) {
                    amount_6 = (float)value_36;
                    value_34 = 0;
                    amount_7 = (float)(uint32)(vector_25.m128_i32[0] - AT(uint32, value_28, 8)) / amount_6;
                    goto LABEL_62;
                }
                value_34 = 0;
            LABEL_61:
                amount_7 = 1.0;
            LABEL_62:
                amount_8 = minf(1.0, amount_7);
                amount_9 = 0.0;
                for (k = 0; k != 3; ++k) {
                    amount_10 = (float)(amount_8 * (float)(*(float *)(value_28 + 4 * k + 24) - *(float *)(value_28 + 4 * k + 12))) +
                                *(float *)(value_28 + 4 * k + 12);
                    *((float *)&wide_10 + k) = amount_10;
                    amount_11 = *(float *)(value_16 + 4 * k);
                    amount_9 = (float)((float)(amount_11 - amount_10) * (float)(amount_11 - amount_10)) + amount_9;
                }
                LOW16(value_37) = 200;
                if (value_35) {
                    value_37 = value_33 - AT(uint32, value_28, 4);
                    if (value_33 == AT(uint32, value_28, 4))
                        goto LABEL_67;
                    if (value_37 < 0xC9)
                        value_37 = 200;
                    if (value_37 >= 0x5DC)
                        LOW16(value_37) = 1500;
                }
                *(uint8 *)value_28 = value_31;
                AT(uint32, value_28, 4) = value_33;
                AT(uint32, value_28, 8) = vector_25.m128_i32[0];
                AT(uint16, value_28, 2) = value_37;
                value_43 = 0;
                value_44 = (amount_9 >= 160000.0) | value_34;
                while (value_43 != 12) {
                    pointer_2 = &wide_10;
                    if (value_44)
                        pointer_2 = (int128 *)value_16;
                    value_45 = *(uint32 *)((char *)pointer_2 + value_43);
                    *(uint32 *)((char *)&wide_10 + value_43) = value_45;
                    *(uint32 *)(value_28 + value_43 + 12) = value_45;
                    *(uint32 *)(value_28 + value_43 + 24) = AT(uint32, value_16, value_43);
                    value_43 += 4;
                }
            LABEL_67:
                value_38 = i6;
                *(uint8 *)value_30 = value_31;
                AT(uint8, value_30, 5) = 1;
                value_39 = AT(uint8, value_38, 1);
                AT(uint8, value_30, 3) = value_39 & 1;
                AT(uint8, value_30, 1) = (value_39 & 2) != 0;
                value_40 = 0;
                if ((value_39 & 2) == 0)
                    value_40 = 100;
                value_41 = value_176 + value_29;
                AT(uint8, value_30, 4) = value_40;
                value_42 = 0;
                AT(uint32, value_30, 12) = AT(uint32, value_38, 4);
                while (value_42 != 3) {
                    amount_12 = *((float *)&wide_10 + value_42);
                    *(double *)(value_41 + 8 * value_42) = amount_12;
                    *(double *)(value_41 + 8 * value_42++ - 24) = amount_12;
                }
                fill_player_tag_info(value_2, (uint8 *)value_30);
            } else {
                value_17 = vector_27.m128_u64[0];
                value_26 = vector_28.m128_u64[0];
            }
            value_18 = value_26 + 1;
            value_16 += 24;
            continue;
        }
        break;
    }
    current_online_blip_records = current_online_blip_records_14;
    AT(uint32, current_online_blip_records_14, 8) = vector_25.m128_i32[0];
    value_46 = LOW32(amount_52);
    ++AT(uint32, current_online_blip_records, 12);
    value_47 = value_46 & ~(value_46 >> 31);
    value_48 = 32;
    LOW32(wide_13) = value_47;
    if (value_47 < 32)
        value_48 = (uint32)value_47;
    value_49 = 0;
LABEL_86:
    current_online_blip_records_2 = (uint8 *)online_blip_records;
    while (value_49 != value_48) {
        pointer_3 = (uint8 *)(vector_30.m128_u64[0] + 88 * value_49);
        value_50 = 0;
        value_51 = -1;
        while (*current_online_blip_records_2 != value_50) {
            if (current_online_blip_records_2[2 * value_50 + 16] == *pointer_3)
                value_51 = current_online_blip_records_2[2 * value_50 + 17];
            ++value_50;
        }
        value_52 = *pointer_3;
        *((uint8 *)&wide_10 + value_49) = *pointer_3;
        value_53 = pointer_3[1];
        *((uint8 *)buffer_8 + value_49++) = value_53;
        if (value_53 && !value_51) {
            LOW32(i6) = value_52;
            player_hit_time = get_player_hit_time(value_52);
            ++*((uint32 *)current_online_blip_records_2 + 3067);
            add_online_feed_message((player_hit_time != 0 && (uint32)(vector_25.m128_i32[0] - player_hit_time) < 0xBB8) + 3, i6, 0,
                                    (int64)(pointer_3 + 64));
            goto LABEL_86;
        }
    }
    value_54 = vector_29.m128_u64[0];
    for (m = 0; value_48 != m; ++m) {
        current_online_blip_records_2[2 * m + 16] = *((uint8 *)&wide_10 + m);
        current_online_blip_records_2[2 * m + 17] = *((uint8 *)buffer_8 + m);
    }
    *current_online_blip_records_2 = value_48;
    value_55 = vector_27.m128_i32[0];
    if (online_local_packet) {
        value_56 = AT(uint32, online_local_packet, 6960);
        if (value_56) {
            if (value_56 == AT(uint32, online_local_packet, 6968)) {
                value_57 = AT(uint8, online_local_packet, 6940);
                entity_component_checked = get_entity_component_checked(GAME_CODE_6864E0, AT(uint64, value_54, 24));
                if (entity_component_checked)
                    value_58 = AT(uint64, entity_component_checked, 32);
                else
                    value_58 = 0;
                if ((uint32)is_valid_pointer(value_58))
                    value_59 = AT(uint64, value_58, 216);
                else
                    value_59 = 0;
                is_valid = is_valid_pointer(value_59);
                value_60 = 0;
                *(uint64 *)&i6 = value_59;
                if (is_valid)
                    value_60 = value_59;
                if (value_57) {
                LABEL_111:
                    entry = find_entry_by_id(vector_30.m128_i64[0], LOW_INT32(amount_52), value_57);
                    if (!entry)
                        entry = (int64)find_player_name_by_id(value_57);
                } else {
                    if (value_60) {
                        value_54 = vector_29.m128_u64[0];
                        game_global_pointer = *(uint64 *)(vector_29.m128_u64[0] + 24);
                        value_61 = 28;
                        current_online_player_table = online_player_table;
                        for (n = 0;; ++n) {
                            if (!current_online_player_table || n >= 0x20) {
                                current_synced_vehicle_table = synced_vehicle_table;
                                value_55 = vector_27.m128_i32[0];
                                value_62 = 0;
                                for (ii = 0; current_synced_vehicle_table && ii < 0x20; ++ii) {
                                    if (*(uint8 *)(current_synced_vehicle_table + value_62 + 72)) {
                                        if (AT(uint64, current_synced_vehicle_table, value_62) == value_60) {
                                            is_remote_entity_still_ours_2 =
                                                is_remote_entity_still_ours((int64 *)(current_synced_vehicle_table + value_62));
                                            current_synced_vehicle_table = synced_vehicle_table;
                                            if (is_remote_entity_still_ours_2) {
                                                text_1 = (char *)(synced_vehicle_table + value_62 + 79);
                                                goto LABEL_141;
                                            }
                                        }
                                    }
                                    value_62 += 200;
                                }
                                for (jj = 0;; jj = vector_28.m128_u64[0] + 1) {
                                    entry = 0;
                                    value_57 = 0;
                                    if (!current_synced_vehicle_table || jj > 0x1F)
                                        break;
                                    value_63 = 200 * jj;
                                    value_64 = 16024;
                                    value_65 = 0;
                                    vector_28.m128_u64[0] = jj;
                                    while (*(uint8 *)(current_synced_vehicle_table + value_63 + 6472)) {
                                        car_copy = (int64 *)(current_synced_vehicle_table + value_63 + 6400);
                                        if (*car_copy != value_60)
                                            break;
                                        is_remote_entity_still_ours_3 = is_remote_entity_still_ours(car_copy);
                                        current_synced_vehicle_table = synced_vehicle_table;
                                        if (!is_remote_entity_still_ours_3 || value_65 > 0x1F)
                                            break;
                                        value_57 = *(uint8 *)(synced_vehicle_table + value_64 - 24);
                                        if (value_57 && AT(uint64, synced_vehicle_table, value_64) == value_60)
                                            goto LABEL_111;
                                        ++value_65;
                                        value_64 += 96;
                                    }
                                    value_54 = vector_29.m128_u64[0];
                                    value_55 = vector_27.m128_i32[0];
                                }
                                goto LABEL_144;
                            }
                            if (*(uint64 *)(current_online_player_table + value_61 - 12) == value_60) {
                                is_remote_body_valid_2 =
                                    is_remote_body_valid(current_online_player_table + value_61 - 28, game_global_pointer);
                                current_online_player_table = online_player_table;
                                if (is_remote_body_valid_2)
                                    break;
                            }
                            value_61 += 296;
                        }
                        text_1 = (char *)(value_61 + online_player_table);
                    LABEL_141:
                        value_57 = *text_1;
                        if (*text_1)
                            goto LABEL_111;
                    }
                    value_57 = 0;
                    entry = 0;
                }
                value_54 = vector_29.m128_u64[0];
                value_55 = vector_27.m128_i32[0];
            LABEL_144:
                ++AT(uint32, online_blip_records, 12268);
                value_66 = value_57;
                entry_2 = (uint8 *)entry;
                if (!entry)
                    value_66 = 0;
                add_online_feed_message((entry == 0) + 5, value_66, 0, entry);
                if (!entry_2 && value_60) {
                    value_67 = i6;
                    if (value_60 == AT(uint64, value_54, 24)) {
                        is_ped_a_cop = 0;
                        goto LABEL_160;
                    }
                    if (value_60 != AT(uint64, value_54, 112)) {
                        if (!(uint32)is_ped_safe_to_use(i6) || (get_entity_script_handle(value_67, &wide_10), wide_10 == 0))
                            is_ped_a_cop = 0;
                        else
                            is_ped_a_cop = call_native_int(NATIVE_IS_PED_A_COP, &wide_10, 2, 0, 0, 0) & 1;
                        value_67 = AT(uint64, value_54, 24);
                    LABEL_160:
                        text = "Killed by the police";
                        entry_2 = data_265828;
                        if (value_60 == value_67 || value_60 == AT(uint64, value_54, 112)) {
                            text = "You killed yourself";
                            goto LABEL_164;
                        }
                        if (is_ped_a_cop)
                            goto LABEL_164;
                    LABEL_163:
                        text = "You died";
                        entry_2 = data_265828;
                        goto LABEL_164;
                    }
                LABEL_156:
                    is_ped_a_cop = 0;
                    value_67 = AT(uint64, value_54, 24);
                    goto LABEL_160;
                }
                if (!entry_2) {
                    if (!value_60)
                        goto LABEL_163;
                    goto LABEL_156;
                }
                text = "Killed by %s";
            LABEL_164:
                value_68 = AT(uint32, online_blip_records, 8);
                text_2 = translate_text(text);
                for (kk = 0;; kk = value_70) {
                    value_69 = *text_2;
                    value_70 = kk;
                    if (!*text_2 || kk > 190)
                        break;
                    if (value_69 == 37 && text_2[1] == 115) {
                        ++text_2;
                        for (mm = entry_2; *mm && value_70 <= 190; ++mm) {
                            *((uint8 *)&online_player_action_data + value_70 + 12) = *mm;
                            ++value_70;
                        }
                    } else {
                        *((uint8 *)&online_player_action_data + kk + 12) = value_69;
                        LOW32(value_70) = kk + 1;
                    }
                    ++text_2;
                }
                *((uint8 *)&online_player_action_data + kk + 12) = 0;
                online_players_int_2e8ea8 = (value_68 == 0) + value_68;
                is_player_action_active = 1;
                atomic_or(buffer_1, 0);
                ++online_player_action_data;
            }
        }
    }
    value_71 = (uint32)(LOW32(amount_52) + value_55);
    if (is_player_action_active && (!AT(uint8, value_54, 49) || (uint32)(vector_25.m128_i32[0] - online_players_int_2e8ea8) >= 0x4E21)) {
        is_player_action_active = 0;
        ++online_player_action_data;
    }
    value_72 = 0;
    vector_27.m128_u64[0] = value_71;
    current_game_world_state_5 = value_54 + 32;
    value_73 = (uint32)value_71 & ~((int)value_71 >> 31);
    value_179 = 2;
    *(uint64 *)&i6 = value_73;
    while (2) {
        if (AT(uint8, value_54, 50)) {
            current_online_blip_records_3 = online_blip_records;
            if (value_72 >= AT(uint8, online_blip_records, 1)) {
                AT(uint8, online_blip_records, 1) = 0;
                if (!AT(uint8, current_online_blip_records_3, 2))
                    break;
                wide_1 = AT(uint32, current_online_blip_records_3, 12260);
                value_82 = AT(uint8, current_online_blip_records_3, 3) == 0;
                vector_26.m128_i32[0] = AT(uint32, current_online_blip_records_3, 12256);
                LOW32(value_180) = wide_1;
                if (value_82)
                    amount_20 = 1500.0;
                else
                    amount_20 = AT(float, current_online_blip_records_3, 12264) + 3.0;
                vector_28.m128_f32[0] = amount_20;
                buffer_6[0] = 0.0;
                call_vehicle_query_native((int64 *)(current_online_blip_records_3 + 12256));
                ground_height = get_ground_height_at((int64)buffer_6, AS_DOUBLE((uint64)vector_26.m128_u32[0]),
                                                     AS_DOUBLE((uint64)(uint32)value_180), vector_28.m128_f32[0]);
                current_online_blip_records_5 = online_blip_records;
                if (ground_height == 2 &&
                    ((amount_21 = buffer_6[0], !AT(uint8, online_blip_records, 3)) ||
                     (amount_22 = buffer_6[0] - AT(float, current_online_blip_records_3, 12264), vector_28.m128_f32[0] = buffer_6[0],
                      amount_23 = absolute_float(amount_22), amount_21 = vector_28.m128_f32[0], amount_23 <= 6.0))) {
                    current_game_world_state_2 = current_game_world_state_5;
                    buffer_8[0] = AT(uint64, current_online_blip_records_3, 12256);
                    buffer_9[0] = buffer_8[0];
                    *(float *)&buffer_8[1] = amount_21 + 0.2;
                    *(float *)&buffer_9[1] = amount_21 + 1.2;
                    is_ped_in_vehicle_2 = is_ped_in_vehicle(current_game_world_state_5, &wide_10);
                    value_73 = i6;
                    if (is_ped_in_vehicle_2) {
                        current_game_world_state_3 = &wide_10;
                        pointer_7 = buffer_9;
                    } else {
                        pointer_7 = buffer_8;
                        current_game_world_state_3 = (int128 *)current_game_world_state_2;
                    }
                    set_entity_coords(current_game_world_state_3, pointer_7);
                    text_7 = "Teleported";
                    AT(uint8, online_blip_records, 2) = 0;
                } else {
                    value_73 = i6;
                    if ((uint32)(AT(uint32, current_online_blip_records_5, 8) - AT(uint32, current_online_blip_records_5, 4)) < 0x2710)
                        break;
                    text_7 = "Destination didn't load in 10 s; stayed here";
                    AT(uint8, current_online_blip_records_5, 2) = 0;
                }
                text_8 = translate_text(text_7);
                set_game_text_translated(text_8);
                break;
            }
            pointer_4 = (Vec128 *)vector_30.m128_u64[0];
            value_74 = value_73;
            pointer_5 = 0;
            while (1) {
                value_75 = value_74-- == 0;
                if (value_75)
                    break;
                if (pointer_4->m128_i8[0] == *(uint8 *)(online_blip_records + 4 * value_72 + 12241))
                    pointer_5 = pointer_4;
                pointer_4 = (Vec128 *)((char *)pointer_4 + 88);
            }
            ++AT(uint32, online_blip_records, 12296);
            value_76 = *(uint8 *)(current_online_blip_records_3 + 4 * value_72 + 12240);
            if (value_76 == 2) {
                text_3 = "They have no car here";
                if (synced_vehicle_table) {
                    car_copy_2 = (int64 *)find_car_copy_of_player(*(uint8 *)(current_online_blip_records_3 + 4 * value_72 + 12241));
                    text_3 = "They have no car here";
                    if (car_copy_2) {
                        car_copy_3 = car_copy_2;
                        text_3 = "They have no car here";
                        if ((uint32)is_remote_entity_still_ours(car_copy_2)) {
                            value_77 = car_copy_3[1];
                            buffer_8[0] = value_77;
                            value_78 = car_copy_3[2];
                            value_169 = 0;
                            buffer_8[1] = value_78;
                            vehicle_max_number =
                                call_native_with_arguments(NATIVE_GET_VEHICLE_MAX_NUMBER_OF_PASSENGERS, 2u, value_77, value_78, 0, 0);
                            value_79 = vehicle_max_number & (uint32) ~(vehicle_max_number >> 31);
                            if ((int)value_79 >= 15)
                                value_79 = 15;
                            value_80 = 0;
                            value_81 = -1;
                            while (value_80 < value_79 && value_81 < 0) {
                                value_169 = 0;
                                value_81 =
                                    (call_native_with_arguments(NATIVE_IS_VEHICLE_SEAT_FREE, 3u, value_77, value_78, value_80, 0) & 1) == 0
                                        ? -1
                                        : value_80;
                                ++value_80;
                            }
                            value_54 = vector_29.m128_u64[0];
                            text_3 = "No free seat in their car";
                            if (value_81 >= 0) {
                                current_game_world_state = current_game_world_state_5;
                                wide_10 = *(uint128 *)current_game_world_state_5;
                                *(uint64 *)&wide_11 = value_77;
                                *((uint64 *)&wide_11 + 1) = value_78;
                                buffer_3[0] = (uint32)value_81;
                                call_native_no_result_buffer(NATIVE_SET_PED_INTO_VEHICLE, &wide_10, 5);
                                if (!is_ped_in_vehicle(current_game_world_state, &wide_10) || !get_entity_from_handle(&wide_10) ||
                                    (entity = get_entity_from_handle(&wide_10), text_3 = "In their car",
                                     entity != get_entity_from_handle(buffer_8)))
                                    text_3 = "The game didn't seat you in their car";
                            }
                        }
                    }
                }
                text_6 = translate_text(text_3);
                set_game_text_translated(text_6);
                value_73 = i6;
                goto LABEL_224;
            }
            if (pointer_5) {
                buffer_8[0] = v_cvtpd2ps(pointer_5[1]).m128_u64[0];
                amount_13 = *(double *)pointer_5[2].m128_u64;
                LOW32(buffer_9[0]) = 0;
                buffer_6[0] = 0.0;
                *(float *)&buffer_8[1] = amount_13;
                if (pointer_5->m128_i8[5])
                    goto LABEL_203;
                if (!(uint32)get_player_marker_data(pointer_5->m128_u8[0], buffer_8, buffer_9, buffer_6) || !LOW32(buffer_9[0])) {
                    text_5 = "Their body is still loading";
                    goto LABEL_222;
                }
                value_76 = *(uint8 *)(current_online_blip_records_3 + 4 * value_72 + 12240);
            LABEL_203:
                if (value_76 == 3) {
                    value_169 = 0;
                    call_native_with_arguments(NATIVE_SET_NEW_WAYPOINT_AT_COORD, 4u, LOW32(buffer_8[0]), HIGH32(buffer_8[0]), 0, 0);
                    text_5 = "Waypoint set";
                    goto LABEL_222;
                }
                if (value_76 == 1) {
                    value_180 = AT(int64, value_54, 72);
                    amount_14 = AT(double, value_54, 80);
                    amount_51 = *(float *)buffer_8;
                    amount_52 = amount_14;
                    value_176 = AT(int64, value_54, 88);
                    vector_28.m128_i32[0] = HIGH32(buffer_8[0]);
                    vector_26.m128_i32[0] = buffer_8[1];
                    if ((uint32)((int64 (*)())is_finite_float_118b6f)(*(float *)buffer_8) &&
                        (uint32)((int64 (*)())is_finite_float_118b6f)(vector_28.m128_f32[0]) &&
                        (uint32)((int64 (*)())is_finite_float_118b6f)(vector_26.m128_f32[0])) {
                        amount_15 = *(double *)&value_180;
                        amount_16 = amount_52;
                        amount_17 = *(double *)&value_176;
                        amount_18 = amount_51 - amount_15;
                        amount_19 = vector_26.m128_f32[0] - amount_17;
                        vector_28.m128_i32[0] =
                            sqrtf((float)(amount_19 * amount_19) +
                                  (float)((float)(amount_18 * amount_18) + (float)((float)(vector_28.m128_f32[0] - amount_16) *
                                                                                   (float)(vector_28.m128_f32[0] - amount_16))));
                        if (vector_28.m128_f32[0] > 35.0 || absolute_float(amount_19) > 3.0 || AT(uint8, value_54, 59)) {
                            current_online_blip_records_4 = online_blip_records;
                            AT(uint16, online_blip_records, 2) = 257;
                            AT(uint32, current_online_blip_records_4, 4) = AT(uint32, current_online_blip_records_4, 8);
                            AT(uint64, current_online_blip_records_4, 12256) = buffer_8[0];
                            AT(uint32, current_online_blip_records_4, 12264) = buffer_8[1];
                            text_4 = translate_text("Loading the destination");
                            string = copy_string(&wide_10, text_4);
                            string_2 = copy_string(string, " (");
                            write_number_text_2 = write_number_text(string_2, (int64)(float)(vector_28.m128_f32[0] + 0.5));
                            string_3 = copy_string(write_number_text_2, " m");
                            copy_string(string_3, ")...");
                            pointer_6 = &wide_10;
                            goto LABEL_223;
                        }
                        set_entity_coords(current_game_world_state_5, buffer_8);
                        text_5 = "Teleported";
                    } else {
                        text_5 = "Destination is not a valid position";
                    }
                LABEL_222:
                    pointer_6 = (int128 *)translate_text(text_5);
                LABEL_223:
                    set_game_text_translated(pointer_6);
                }
            LABEL_224:
                ++value_72;
                continue;
            }
            text_5 = "They left";
            goto LABEL_222;
        }
        break;
    }
    is_online_feature_enabled_2 = is_online_feature_enabled(7);
    pointer_8 = (uint8 *)vector_30.m128_u64[0];
    if (is_online_feature_enabled_2) {
        if (is_blip_pool_ready()) {
            for (nn = 0; nn != 3840; nn += 60) {
                current_online_blip_records_6 = online_blip_records;
                if (*(uint8 *)(online_blip_records + nn + 473) &&
                    !find_entry_by_id(pointer_8, vector_27.m128_i32[0], *(uint8 *)(online_blip_records + nn + 472)) &&
                    (uint32)(vector_25.m128_i32[0] - *(uint32 *)(current_online_blip_records_6 + nn + 492)) >= 0xBB9) {
                    count_and_drop_blip_record((uint32 *)(current_online_blip_records_6 + nn + 464));
                }
            }
            amount_24 = 0.0;
            value_83 = current_online_blip_records_14 + 4368;
            LOW32(amount_52) = vector_25.m128_i32[0] + 1000;
            while (2) {
                if (*(uint64 *)&amount_24 == value_73)
                    goto LABEL_368;
                value_84 = (int64)&pointer_8[88 * *(uint64 *)&amount_24 + 16];
                pointer_9 = &pointer_8[88 * *(uint64 *)&amount_24];
                value_85 = pointer_9[3];
                if (value_85)
                    value_84 = (int64)(pointer_9 + 40);
                vector_2 = v_cvtpd2ps(*(Vec128 *)value_84);
                buffer_9[0] = vector_2.m128_u64[0];
                amount_25 = AT(double, value_84, 16);
                *(float *)&buffer_9[1] = amount_25;
                if (!pointer_9[2] && !pointer_9[1] && !pointer_9[5]) {
                    value_86 = *pointer_9;
                    if (value_85 && synced_vehicle_table) {
                        value_87 = *pointer_9;
                        *(double *)&value_180 = amount_24;
                        car_copy_4 = (int64 *)find_car_copy_of_player(value_87);
                        LOW32(buffer_8[0]) = 0;
                        if (car_copy_4) {
                            car_copy_5 = car_copy_4;
                            if (*car_copy_4) {
                                if (is_live_vehicle_pointer(*car_copy_4, buffer_8) && LOW32(buffer_8[0]) == *((uint32 *)car_copy_5 + 14)) {
                                    get_entity_coords_3d(*car_copy_5, &wide_10);
                                    if ((uint32)((int64 (*)())is_finite_float_118b6f)(*(float *)&wide_10)) {
                                        if ((uint32)((int64 (*)())is_finite_float_118b6f)(*((float *)&wide_10 + 1)) &&
                                            (uint32)((int64 (*)())is_finite_float_118b6f)(*((float *)&wide_10 + 2))) {
                                            value_73 = i6;
                                            amount_24 = *(double *)&value_180;
                                            LOW32(buffer_9[1]) = DWORD2(wide_10);
                                            buffer_9[0] = wide_10;
                                            goto LABEL_274;
                                        }
                                    }
                                }
                            }
                        }
                        amount_24 = *(double *)&value_180;
                    }
                    LOW32(buffer_8[0]) = 0;
                    if ((uint32)get_player_marker_data(value_86, &wide_10, buffer_8, buffer_6) && LOW32(buffer_8[0]) &&
                        (uint32)((int64 (*)())is_finite_float_118b6f)(*(float *)&wide_10) &&
                        (uint32)((int64 (*)())is_finite_float_118b6f)(*((float *)&wide_10 + 1)) &&
                        (uint32)((int64 (*)())is_finite_float_118b6f)(*((float *)&wide_10 + 2))) {
                        LOW32(buffer_9[1]) = DWORD2(wide_10);
                        buffer_9[0] = wide_10;
                    }
                    value_73 = i6;
                LABEL_274:
                    vector_2 = (Vec128)LOW32(buffer_9[0]);
                }
                vector_28 = vector_2;
                if ((uint32)((int64 (*)())is_finite_float_118b6f)(vector_2.m128_f32[0])) {
                    LOW32(current_game_world_state_5) = HIGH32(buffer_9[0]);
                    if ((uint32)((int64 (*)())is_finite_float_118b6f)(*((float *)buffer_9 + 1))) {
                        vector_26.m128_i32[0] = buffer_9[1];
                        if ((uint32)((int64 (*)())is_finite_float_118b6f)(*(float *)&buffer_9[1])) {
                            value_88 = online_blip_records + 464;
                            value_89 = 64;
                            pointer_10 = 0;
                            pointer_11 = 0;
                            while (1) {
                                value_75 = value_89-- == 0;
                                if (value_75)
                                    break;
                                if (AT(uint8, value_88, 9)) {
                                    if (AT(uint8, value_88, 8) == *pointer_9)
                                        pointer_10 = (uint32 *)value_88;
                                } else if (!pointer_11) {
                                    pointer_11 = (uint32 *)value_88;
                                }
                                value_88 += 60;
                            }
                            if (pointer_10) {
                                if (pointer_9[5] && (LOW32(amount_24) + AT(uint32, online_blip_records, 12)) % 3u) {
                                    pointer_10[7] = vector_25.m128_i32[0];
                                    goto LABEL_297;
                                }
                                if (has_waypoint(*pointer_10)) {
                                    if (*((uint8 *)pointer_10 + 10) == pointer_9[3] && (!*((uint8 *)pointer_10 + 11) || pointer_9[1])) {
                                        *(double *)&value_180 = amount_24;
                                        pointer_11 = pointer_10;
                                        goto LABEL_316;
                                    }
                                    count_and_drop_blip_record(pointer_10);
                                } else {
                                    ++AT(uint32, online_blip_records, 12288);
                                    remove_or_refresh_blip(pointer_10[1]);
                                    release_remote_blip_record(pointer_10);
                                }
                                if (!pointer_11)
                                    pointer_11 = pointer_10;
                            LABEL_302:
                                *(double *)&value_180 = amount_24;
                                valid_new_blip = get_valid_new_blip(2889493035LL, buffer_9);
                                if (valid_new_blip) {
                                    valid_new_blip_2 = valid_new_blip;
                                LABEL_308:
                                    set_blip_name(valid_new_blip_2, (int64)(pointer_9 + 64));
                                    if (!valid_new_blip)
                                        set_blip_attribute(valid_new_blip_2, -89429847);
                                    if (pointer_9[1]) {
                                        set_blip_attribute(valid_new_blip_2, -1672873478);
                                        value_91 = pointer_9[1];
                                    } else {
                                        value_91 = 0;
                                    }
                                    *pointer_11 = valid_new_blip_2;
                                    *((uint8 *)pointer_11 + 8) = *pointer_9;
                                    *((uint8 *)pointer_11 + 9) = 1;
                                    *((uint8 *)pointer_11 + 10) = pointer_9[3];
                                    *((uint8 *)pointer_11 + 11) = value_91;
                                    value_92 = vector_25.m128_i32[0];
                                    *((uint8 *)pointer_11 + 12) = valid_new_blip != 0;
                                    pointer_11[7] = value_92;
                                    *((uint64 *)pointer_11 + 2) = buffer_9[0];
                                    pointer_11[6] = buffer_9[1];
                                    copy_name_capped((int64)(pointer_11 + 9), (int64)(pointer_9 + 64));
                                    store_blip_attachment((uint64 *)pointer_11);
                                    if (valid_new_blip)
                                        enlarge_waypoint_blip(valid_new_blip_2);
                                    ++AT(uint32, online_blip_records, 12276);
                                    vector_28 = (Vec128)LOW32(buffer_9[0]);
                                    LOW32(current_game_world_state_5) = HIGH32(buffer_9[0]);
                                    vector_26.m128_i32[0] = buffer_9[1];
                                LABEL_316:
                                    pointer_11[7] = vector_25.m128_i32[0];
                                    value_93 = *pointer_11;
                                    value_94 = *((uint32 *)pointer_9 + 2);
                                    theme_accent_color = get_theme_accent_color();
                                    adjust_blip_color_2 = adjust_blip_color(value_94, theme_accent_color);
                                    set_blip_custom_color(value_93, adjust_blip_color_2);
                                    amount_26 = *(float *)&current_game_world_state_5;
                                    vector_26.m128_f32[0] =
                                        (float)((float)(vector_26.m128_f32[0] - *((float *)pointer_11 + 6)) *
                                                (float)(vector_26.m128_f32[0] - *((float *)pointer_11 + 6))) +
                                        (float)((float)((float)(vector_28.m128_f32[0] - *((float *)pointer_11 + 4)) *
                                                        (float)(vector_28.m128_f32[0] - *((float *)pointer_11 + 4))) +
                                                (float)((float)(*(float *)&current_game_world_state_5 - *((float *)pointer_11 + 5)) *
                                                        (float)(*(float *)&current_game_world_state_5 - *((float *)pointer_11 + 5))));
                                    if (vector_26.m128_f32[0] > 0.00039999999) {
                                        set_blip_position(*pointer_11, buffer_9);
                                        amount_26 = *(float *)&current_game_world_state_5;
                                        pointer_11[6] = buffer_9[1];
                                        *((uint64 *)pointer_11 + 2) = buffer_9[0];
                                        ++AT(uint32, online_blip_records, 12284);
                                    }
                                    value_73 = i6;
                                    if (*((uint8 *)pointer_11 + 12)) {
                                        value_95 = *pointer_11;
                                        *(float *)&current_game_world_state_5 = amount_26;
                                        enlarge_waypoint_blip(value_95);
                                        amount_26 = *(float *)&current_game_world_state_5;
                                    }
                                    if (!*(uint8 *)(vector_29.m128_u64[0] + 50) || !*(uint8 *)(vector_29.m128_u64[0] + 48) ||
                                        pointer_9[1] || pointer_9[2] ||
                                        (amount_27 = *(double *)(vector_29.m128_u64[0] + 72),
                                         amount_28 = *(double *)(vector_29.m128_u64[0] + 80),
                                         vector_28.m128_f32[0] = (float)((float)(vector_28.m128_f32[0] - amount_27) *
                                                                         (float)(vector_28.m128_f32[0] - amount_27)) +
                                                                 (float)((float)(amount_26 - amount_28) * (float)(amount_26 - amount_28)),
                                         !(uint32)((int64 (*)())is_finite_float_118b6f)(vector_28.m128_f32[0])) ||
                                        (value_101 = pointer_11[1],
                                         online_players_data_242790[(uint32)value_101 == 0] <= vector_28.m128_f32[0])) {
                                        value_96 = pointer_11[1];
                                        if ((uint32)value_96) {
                                            remove_or_refresh_blip(value_96);
                                            pointer_11[1] = 0;
                                            store_blip_attachment((uint64 *)pointer_11);
                                        }
                                        goto LABEL_326;
                                    }
                                    if ((uint32)value_101) {
                                        if (!has_waypoint(value_101)) {
                                            pointer_11[1] = 0;
                                            store_blip_attachment((uint64 *)pointer_11);
                                        }
                                        add_blip = pointer_11[1];
                                        if (add_blip) {
                                        LABEL_348:
                                            if (vector_26.m128_f32[0] > 0.00039999999) {
                                                set_blip_position(add_blip, buffer_9);
                                                add_blip = pointer_11[1];
                                            }
                                            vector_28.m128_i32[0] = *((uint32 *)pointer_9 + 3);
                                            blip_entry = get_blip_entry(add_blip);
                                            if (blip_entry) {
                                                blip_entry_2 = blip_entry;
                                                if ((uint32)((int64 (*)())is_finite_float_118b6f)(vector_28.m128_f32[0])) {
                                                    sin_cos_approx((float *)&wide_10, (float *)buffer_8,
                                                                   AS(vec_f4, (Vec128)vector_28.m128_u32[0]));
                                                    if ((uint32)set_blip_rotation(blip_entry_2,
                                                                                  AS_DOUBLE((uint32)wide_10 ^ 0x8000000080000000LL),
                                                                                  *(float *)buffer_8)) {
                                                        set_blip_scale_if_sprite(blip_entry_2, 2031478856, 1.65);
                                                        set_blip_custom_color(add_blip, 0xFFFFFF);
                                                    }
                                                }
                                            }
                                            value_73 = i6;
                                            goto LABEL_326;
                                        }
                                    }
                                    if (value_179 > 0 && (int)(vector_25.m128_i32[0] - pointer_11[8]) >= 0) {
                                        --value_179;
                                        add_blip_2 = add_blip_at_position(0xA2CCB1C2, buffer_9);
                                        if (add_blip_2) {
                                            add_blip_3 = add_blip_2;
                                            if (get_blip_entry(add_blip_2)) {
                                                buffer_8[0] = add_blip_3;
                                                buffer_8[1] = 2031478856;
                                                buffer_8[2] = 0;
                                                wide_10 = 0u;
                                                wide_11 = 0u;
                                                call_native_guarded(NATIVE_SET_BLIP_SPRITE, buffer_8, 3u, &wide_10);
                                                pointer_11[1] = add_blip_3;
                                                store_blip_attachment((uint64 *)pointer_11);
                                                add_blip = pointer_11[1];
                                                if (add_blip)
                                                    goto LABEL_348;
                                                goto LABEL_326;
                                            }
                                            remove_blip(add_blip_3);
                                        }
                                        pointer_11[1] = 0;
                                        pointer_11[8] = LOW32(amount_52);
                                    }
                                LABEL_326:
                                    if (!*((uint8 *)pointer_11 + 11) && pointer_9[1]) {
                                        set_blip_attribute(*pointer_11, -1672873478);
                                        *((uint8 *)pointer_11 + 11) = 1;
                                    }
                                    value_97 = (int64)(pointer_9 + 64);
                                    value_98 = 1;
                                    for (i1 = 0; i1 <= 0x17 && value_98; ++i1) {
                                        value_99 = *((uint8 *)pointer_11 + i1 + 36);
                                        value_100 = AT(uint8, value_83, i1);
                                        if (!(value_100 | value_99))
                                            goto LABEL_336;
                                        value_98 = value_99 == value_100;
                                    }
                                    if (!value_98) {
                                        set_blip_name(*pointer_11, value_97);
                                        copy_name_capped((int64)(pointer_11 + 9), value_97);
                                    }
                                LABEL_336:
                                    pointer_8 = (uint8 *)vector_30.m128_u64[0];
                                } else {
                                    value_90 = 2892655483LL;
                                    if (!pointer_9[3])
                                        value_90 = 4205537449LL;
                                    valid_new_blip_3 = get_valid_new_blip(value_90, buffer_9);
                                    if (valid_new_blip_3 ||
                                        pointer_9[3] && (valid_new_blip_3 = get_valid_new_blip(4205537449LL, buffer_9)) != 0) {
                                        valid_new_blip_2 = valid_new_blip_3;
                                        goto LABEL_308;
                                    }
                                    pointer_8 = (uint8 *)vector_30.m128_u64[0];
                                    value_73 = i6;
                                    ++AT(uint32, online_blip_records, 12292);
                                }
                                amount_24 = *(double *)&value_180;
                            } else {
                                if (pointer_11)
                                    goto LABEL_302;
                            LABEL_297:
                                pointer_8 = (uint8 *)vector_30.m128_u64[0];
                                value_73 = i6;
                            }
                        }
                    }
                }
                value_54 = vector_29.m128_u64[0];
                ++*(uint64 *)&amount_24;
                value_83 += 88;
                continue;
            }
        }
        for (i2 = 473; i2 != 4313; i2 += 60) {
            current_online_blip_records_7 = online_blip_records;
            if (AT(uint8, online_blip_records, i2)) {
                ++AT(uint32, online_blip_records, 12288);
                release_remote_blip_record((uint128 *)(current_online_blip_records_7 + i2 - 9));
            }
        }
    }
LABEL_368:
    value_102 = AT(uint8, value_54, 53);
    value_103 = AT(uint64, value_54, 144);
    value_104 = -1;
    if (value_103) {
        value_105 = AT(uint64, value_103, 32);
        if (value_105) {
            value_106 = value_105 + 500;
            value_104 = 9999;
            if (value_106 < 0x989298)
                value_104 = value_106 / 0x3E8;
        }
    }
    value_107 = 0;
    value_108 = *(uint8 *)(vector_29.m128_u64[0] + 54);
    value_109 = *(uint8 *)(vector_29.m128_u64[0] + 55);
    value_170 = 0;
    string_19[0] = 0;
    string_18[0] = 0;
    LOW8(buffer_6[0]) = 0;
    if (vector_27.m128_i32[0]) {
        pointer_12 = (uint8 *)(current_online_blip_records_14 + 4392);
        for (i3 = 1; i3 < vector_27.m128_i32[0]; ++i3) {
            pointer_13 = pointer_12;
            if (*pointer_12 >= *pointer_8)
                pointer_13 = pointer_8;
            pointer_12 += 88;
            pointer_8 = pointer_13;
        }
        if (value_102) {
            if (*pointer_8 >= value_102)
                text_9 = translate_text("You");
            else
                text_9 = pointer_8 + 64;
            copy_string(buffer_6, text_9);
        }
        write_number_text_3 = write_number_text(string_18, vector_27.m128_i32[0] + 1);
        copy_string(write_number_text_3, "/8");
        if (value_104 != -1) {
            write_number_text_4 = write_number_text(string_19, value_104);
            copy_string(write_number_text_4, " ms");
        }
        if (value_108 && value_109) {
            text_10 = &value_170;
            text_11 = "Your area";
            goto LABEL_398;
        }
        if (value_108) {
            text_12 = 0;
            for (i4 = (uint8 *)(current_online_blip_records_14 + 4368);; i4 += 88) {
                value_75 = (uint64)i6 == 0;
                *(uint64 *)&i6 = i6 - 1;
                if (value_75)
                    break;
                if (*(i4 - 64) == (uint8)value_108)
                    text_12 = i4;
            }
            if (text_12) {
                string_4 = copy_string(&value_170, text_12);
            } else {
                value_170 = 35;
                string_4 = write_number_text(string_17, value_108);
            }
            text_10 = string_4;
            text_11 = "'s area";
        LABEL_398:
            text_13 = translate_text(text_11);
            copy_string(text_10, text_13);
        }
    }
    hash_table_entry = find_hash_table_entry(0x72F68459u);
    if (hash_table_entry)
        value_107 = *((uint32 *)hash_table_entry + 1);
    is_draw_overridden = value_107;
    free_draw_slots = get_free_draw_slots();
    value_110 = vector_29.m128_u64[0];
    esp_box_style = free_draw_slots;
    selection_box_color_index = -1;
    if (*(uint8 *)(vector_29.m128_u64[0] + 48)) {
        is_game_in_single_session_2 = is_game_in_single_session();
        current_online_blip_records_8 = current_online_blip_records_14;
        if (is_game_in_single_session_2) {
            menu_texture = get_menu_texture();
            goto LABEL_406;
        }
    } else {
        current_online_blip_records_8 = current_online_blip_records_14;
    }
    menu_texture = 0;
LABEL_406:
    current_game_world_state_5 = menu_texture;
    current_online_tag_text_size = (Vec128)(uint32)online_tag_text_size;
    vector_3.m128_i32[0] = 1042536202;
    vector_3.m128_i32[1] = 1042536202;
    vector_3.m128_i32[2] = 1042536202;
    vector_3.m128_i32[3] = 1042536202;
    current_online_tag_text_size.m128_f32[0] = (float)(*(float *)&online_tag_text_size / 2160.0) + 0.050000001;
    int_2ca920 = maxf(
        0.16, v_blendvps(vector_3, current_online_tag_text_size, v_cmpltss((Vec128)0, (Vec128)(uint32)online_tag_text_size)).m128_f32[0]);
    if (menu_texture) {
        value_111 = 0;
        value_112 = value_110;
        if ((*(uint64 *)0x9200000800))
            value_113 = (*(uint64 *)0x9200000800) + 64800LL;
        else
            value_113 = 0;
        pointer_14 = &wide_10;
        value_114 = 128;
        current_shared_helper_state = shared_helper_state;
        while (value_114) {
            *(uint32 *)pointer_14 = 0;
            pointer_14 = (int128 *)((char *)pointer_14 + 4);
            --value_114;
        }
        value_115 = AT(uint64, value_112, 144);
        if (value_115)
            value_111 = AT(uint32, value_115, 84);
        pointer_15 = &wide_10;
        vector_30.m128_u64[0] = value_111;
        copy_string(&wide_10, "VI2GETHER");
        value_116 = 1;
        if (current_shared_helper_state && AT(uint8, current_shared_helper_state, 24)) {
            value_117 = current_shared_helper_state + 24;
            *(uint64 *)((char *)buffer_4 + 15) = AT(uint64, value_117, 31);
            wide_2 = AT(uint128, value_117, 16);
            wide_12 = *(uint128 *)value_117;
            buffer_4[0] = wide_2;
            value_116 = 2;
        }
        if (value_113 && AT(uint8, value_113, 348)) {
            text_14 = translate_text("Server");
            string_5 = copy_string((uint8 *)&wide_10 + (uint32)(value_116 << 6), text_14);
            string_6 = copy_string(string_5, " ");
            ++value_116;
            value_112 = vector_29.m128_u64[0];
            *(uint128 *)string_6 = AT(uint128, value_113, 348);
            AT(uint64, string_6, 15) = AT(uint64, value_113, 363);
        }
        if (LOW8(buffer_6[0])) {
            text_15 = translate_text("Host");
            string_7 = copy_string((uint8 *)&wide_10 + (uint32)(value_116 << 6), text_15);
            string_8 = copy_string(string_7, ": ");
            copy_string(string_8, buffer_6);
            ++value_116;
            value_112 = vector_29.m128_u64[0];
        }
        text_16 = translate_text("Players");
        string_9 = copy_string((uint8 *)&wide_10 + (uint32)(value_116 << 6), text_16);
        string_10 = copy_string(string_9, ": ");
        write_number_text_5 = write_number_text(string_10, (uint32)AT(uint8, value_112, 58) + 1);
        string_11 = copy_string(write_number_text_5, "/");
        if (value_113) {
            value_118 = 32;
            if (AT(uint8, value_113, 53))
                value_118 = AT(uint8, value_113, 53);
        } else {
            value_118 = 32;
        }
        value_119 = value_116 + 1;
        write_number_text(string_11, value_118);
        if (string_19[0]) {
            text_17 = translate_text("Ping");
            string_12 = copy_string((uint8 *)&wide_10 + (uint32)(value_119 << 6), text_17);
            string_13 = copy_string(string_12, ": ");
            copy_string(string_13, string_19);
            value_119 = value_116 + 2;
        }
        value_120 = (uint32)(value_119 + 1);
        text_18 = translate_text("Packet loss");
        string_14 = copy_string((uint8 *)&wide_10 + (uint32)(value_119 << 6), text_18);
        string_15 = copy_string(string_14, ": ");
        value_121 = 0;
        value_122 = vector_30.m128_i32[0] % 0xAu;
        write_number_text_6 = write_number_text(string_15, vector_30.m128_i32[0] / 0xAu);
        string_16 = copy_string(write_number_text_6, ".");
        write_number_text_7 = write_number_text(string_16, value_122);
        copy_string(write_number_text_7, " %");
        *(double *)vector_27.m128_u64 = (double)value_119;
        amount_29 = 66.0;
        while (value_120 != value_121) {
            vector_30.m128_f32[0] = amount_29;
            current_game_world_state_4 = current_game_world_state_5;
            if (value_121) {
                draw_long_text(current_game_world_state_5, "|", 0xB58CA2u, 0xFFu, amount_29, 2129.0, 27.0);
                text_width = measure_text_width("|", 27.0);
                vector_30.m128_f32[0] = vector_30.m128_f32[0] + (float)(text_width + 14.0);
            }
            blend_color_toward_accent_2 = blend_color_toward_accent(0xE98FC0u, (double)(int)value_121 / *(double *)vector_27.m128_u64);
            draw_long_text(current_game_world_state_4, pointer_15, blend_color_toward_accent_2, 0xFFu, vector_30.m128_f32[0], 2129.0, 27.0);
            text_width_2 = measure_text_width(pointer_15, 27.0);
            ++value_121;
            pointer_15 += 4;
            amount_29 = vector_30.m128_f32[0] + (float)(text_width_2 + 14.0);
        }
        current_online_blip_records_8 = current_online_blip_records_14;
        value_110 = vector_29.m128_u64[0];
    }
    LOW32(i6) = (*(uint64 *)GAME_EAB6FE8);
    if ((*(uint64 *)GAME_EAB6FE8) <= 1u) {
        get_camera_view_matrix(buffer_7, i6, 0.0);
        box_world_position_z = 0;
        box_world_position_xy = 0;
    }
    value_123 = (uint32)wide_13;
    pointer_16 = (uint8 *)(current_online_blip_records_8 + 4368);
    value_124 = 0;
    LOW32(amount_52) = value_174;
    vector_25 = (Vec128)value_173;
    LOW32(wide_3) = HIGH32(value_173);
    DWORD1(wide_3) = HIGH32(value_173);
    DWORD2(wide_3) = (uint128)value_173 >> 96;
    HIGH32(wide_3) = DWORD2(wide_3);
    wide_13 = wide_3;
    while (2) {
        value_75 = value_123-- == 0;
        if (!value_75 && AT(uint8, value_110, 50) && online_players_int_2ca928) {
            buffer_5[0] = 0;
            value_177 = 0;
            value_178 = 0;
            LOW32(current_online_blip_records_9) = get_player_marker_data((uint8) * (pointer_16 - 64), buffer_8, &value_177, &value_178);
            current_online_blip_records_14 = (int64)pointer_16;
            if ((uint32)current_online_blip_records_9 && value_177) {
                value_125 = value_178;
                if (value_178) {
                    vector_4 = (Vec128)buffer_8[0];
                    amount_30 = 0.30000001;
                    goto LABEL_445;
                }
                current_online_blip_records_9 = current_online_blip_records_14;
                if (*(uint8 *)(current_online_blip_records_14 - 61)) {
                LABEL_453:
                    vector_4 = v_cvtpd2ps(*(Vec128 *)(current_online_blip_records_9 - 24));
                    value_175 = vector_4.m128_u64[0];
                    vector_7.m128_i32[0] = vector_4.m128_i32[1];
                    *(uint64 *)((char *)vector_7.m128_u64 + 4) = JOIN64(vector_4.m128_u32[3], vector_4.m128_u32[1]);
                    vector_7.m128_i32[3] = vector_4.m128_i32[3];
                    vector_5 = vector_7;
                    amount_32 = *(double *)(current_online_blip_records_9 - 8);
                    amount_31 = amount_32 + 1.4;
                    goto LABEL_454;
                }
                if (!synced_vehicle_table ||
                    (value_126 = *(uint8 *)(current_online_blip_records_14 - 64),
                     (pointer_17 = get_player_vehicle_slot(*(uint8 *)(current_online_blip_records_14 - 64), 0)) == 0) ||
                    (pointer_16 = pointer_17, !find_car_copy_of_player(value_126)) &&
                        (!pointer_16[1] || AT(uint64, synced_vehicle_table, 19168) - *((uint64 *)pointer_16 + 5) > 0x9C3u)) {
                    current_online_blip_records_9 = current_online_blip_records_14;
                    if (*(uint8 *)(current_online_blip_records_14 - 61))
                        goto LABEL_453;
                    vector_4 = (Vec128)buffer_8[0];
                    amount_30 = 0.89999998;
                LABEL_445:
                    vector_6.m128_i32[0] = vector_4.m128_i32[1];
                    *(uint64 *)((char *)vector_6.m128_u64 + 4) = JOIN64(vector_4.m128_u32[3], vector_4.m128_u32[1]);
                    vector_6.m128_i32[3] = vector_4.m128_i32[3];
                    vector_5 = vector_6;
                    value_175 = vector_4.m128_u64[0];
                    amount_31 = amount_30 + *(float *)&buffer_8[1];
                LABEL_454:
                    amount_48 = amount_31;
                    if ((uint32)i6 > 1) {
                        current_online_blip_records_10 = current_online_blip_records_14;
                        LOW8(pointer_16) = 1;
                        value_127 = 1;
                        vector_28 = AS(Vec128, 0u);
                        amount_33 = NAN;
                        goto LABEL_461;
                    }
                    vector_26 = vector_5;
                    vector_30 = vector_4;
                    vector_27.m128_f32[0] = amount_31;
                    LOW32(current_online_blip_records_9) =
                        project_world_to_screen(buffer_7, (float *)&value_175, (float *)buffer_5, (float *)buffer_5 + 1);
                    amount_34 = vector_30.m128_f32[0];
                    vector_8.m128_i32[0] = 0x40000000;
                    vector_8.m128_i32[1] = 0x40000000;
                    vector_8.m128_i32[2] = 0x40000000;
                    vector_8.m128_i32[3] = 0x40000000;
                    amount_35 = vector_27.m128_f32[0];
                    current_online_blip_records_11 = current_online_blip_records_9;
                    LOW8(pointer_16) = 1;
                    value_171 = v_fmsub231ps(vector_30, vector_8, vector_25).m128_u64[0];
                    vector_9 = AS(Vec128, 0u);
                    value_172 = vector_27.m128_i32[0];
                    if ((uint32)current_online_blip_records_9 | value_125) {
                        current_online_blip_records_10 = current_online_blip_records_14;
                        goto LABEL_458;
                    }
                    current_online_blip_records_10 = current_online_blip_records_14;
                    vector_28 = AS(Vec128, 0u);
                    if (!*(uint8 *)(current_online_blip_records_14 - 61)) {
                        LOW32(current_online_blip_records_9) =
                            project_world_to_screen(buffer_7, (float *)&value_171, &amount_50, &amount_49);
                        amount_35 = vector_27.m128_f32[0];
                        amount_34 = vector_30.m128_f32[0];
                        if ((uint32)current_online_blip_records_9) {
                            vector_20 = (Vec128)0x3F800000u;
                            LOW32(pointer_16) = 0;
                            vector_21 = (Vec128)0x3F800000u;
                            vector_21.m128_f32[0] = 1.0 - amount_50;
                            vector_20.m128_i32[0] = minf(1.0, 1.0 - amount_50);
                            vector_9 = v_andnps(v_cmpltss(vector_21, (Vec128)0), vector_20);
                        LABEL_458:
                            vector_28 = vector_9;
                        }
                    }
                    value_127 = current_online_blip_records_11 == 0;
                    amount_33 =
                        sqrtf((float)((float)(amount_35 - *(float *)&amount_52) * (float)(amount_35 - *(float *)&amount_52)) +
                              (float)((float)((float)(amount_34 - vector_25.m128_f32[0]) * (float)(amount_34 - vector_25.m128_f32[0])) +
                                      (float)((float)(vector_26.m128_f32[0] - *(float *)&wide_13) *
                                              (float)(vector_26.m128_f32[0] - *(float *)&wide_13))));
                LABEL_461:
                    if (*(uint8 *)(current_online_blip_records_10 - 63)) {
                        vector_26.m128_i32[0] = 0;
                    } else {
                        LOW8(current_online_blip_records_9) = *(uint8 *)(current_online_blip_records_10 - 62) == 0;
                        vector_26.m128_i32[0] = current_online_blip_records_9;
                    }
                    vector_27.m128_i32[0] = (int)pointer_16;
                    vector_30.m128_f32[0] = amount_33;
                    is_finite_float_118b6f_4 = ((int64 (*)())is_finite_float_118b6f)(amount_33);
                    vector_10.m128_i32[0] = 1065353216;
                    vector_10.m128_i32[1] = 1065353216;
                    vector_10.m128_i32[2] = 1065353216;
                    vector_10.m128_i32[3] = 1065353216;
                    value_128 = vector_10.m128_u64[0];
                    if (is_finite_float_118b6f_4) {
                        vector_11 = (Vec128)vector_30.m128_u32[0];
                        *(float *)&value_129 = (float)(vector_30.m128_f32[0] / -200.0) + 1.1;
                        vector_11.m128_f32[0] = (float)((float)(vector_30.m128_f32[0] + -150.0) / -350.0) + 1.0;
                        vector_12.m128_u64[0] = 0x3F0CCCCD3F19999ALL;
                        vector_12.m128_u64[1] = 0x3F0CCCCD3F19999ALL;
                        HIGH32(value_129) =
                            v_blendvps((Vec128)0x3F800000u, vector_11, v_cmpltss((Vec128)0x43160000u, (Vec128)vector_30.m128_u32[0]))
                                .m128_u32[0];
                        value_128 = v_blendvps(v_minps(vector_10, (Vec128)value_129), vector_12, v_cmpltps((Vec128)value_129, vector_12))
                                        .m128_u64[0];
                    }
                    value_130 = value_124;
                    text_19 = (char *)&wide_10 + 52 * value_124;
                    *((uint32 *)text_19 + 7) = 0;
                    value_131 = (int64)(text_19 + 28);
                    *((uint64 *)text_19 + 5) = 0x3F59999A00000000LL;
                    *((uint32 *)text_19 + 12) = 1065353216;
                    if (!value_127) {
                        vector_16 = (Vec128)buffer_5[0];
                        if (*(float *)buffer_5 < 0.0 || *(float *)buffer_5 > 1.0 || *((float *)buffer_5 + 1) < 0.0 ||
                            *((float *)buffer_5 + 1) > 1.0) {
                            vector_17.m128_i32[0] = -1090519040;
                            vector_17.m128_i32[1] = -1090519040;
                            vector_17.m128_i32[2] = -1090519040;
                            vector_17.m128_i32[3] = -1090519040;
                            *((uint32 *)text_19 + 7) = 2;
                            vector_28 = vector_16;
                            vector_27 = v_addps(vector_16, vector_17);
                            LOW32(value_180) = absolute_float(vector_27.m128_f32[0]);
                            vector_26 = v_movshdup(vector_27);
                            vector_18.m128_i32[0] = 1056964608;
                            vector_18.m128_i32[1] = 1056964608;
                            vector_18.m128_i32[2] = 1056964608;
                            vector_18.m128_i32[3] = 1056964608;
                            vector_17.m128_f32[0] = 0.5 / maxf(maxf(*(float *)&value_180, absolute_float(vector_26.m128_f32[0])), 0.000001);
                            vector_17.m128_f32[1] = vector_17.m128_f32[0];
                            vector_17.m128_f32[2] = vector_17.m128_f32[0];
                            vector_17.m128_f32[3] = vector_17.m128_f32[0];
                            vector_19 = v_fmadd213ps(vector_17, vector_27, vector_18);
                            vector_18.m128_u64[0] = 0x3D8F5C293D3851ECLL;
                            vector_18.m128_u64[1] = 0x3D8F5C293D3851ECLL;
                            vector_19.m128_u64[0] =
                                v_blendvps(v_minps((Vec128)0x3F6E147B3F747AE1uLL, vector_19), vector_18, v_cmpltps(vector_19, vector_18))
                                    .m128_u64[0];
                            vector_18.m128_i32[0] = vector_27.m128_i32[0];
                            *((uint64 *)text_19 + 4) = vector_19.m128_u64[0];
                            vector_19.m128_i32[1] = vector_26.m128_i32[1];
                            vector_19.m128_f32[0] = (float)(vector_26.m128_f32[0] * 9.0) * 0.0625;
                            *(double *)vector_19.m128_u64 =
                                AS(double, atan2_approx(AS(vec_f4, *(double *)vector_19.m128_u64), AS(vec_f4, vector_18.m128_f32[0])));
                            *((float *)text_19 + 10) = vector_19.m128_f32[0] * 57.295776;
                            keep_label_clear_of_area(value_131);
                            vector_16.m128_u64[0] = vector_28.m128_u64[0];
                        } else {
                            if (((uint8)is_finite_float_118b6f_4 & (vector_30.m128_f32[0] > 500.0)) != 0)
                                goto LABEL_479;
                            *((uint32 *)text_19 + 7) = 1;
                            *((uint64 *)text_19 + 4) = vector_16.m128_u64[0];
                            *((uint32 *)text_19 + 11) = value_128;
                            amount_36 = *((float *)&value_128 + 1);
                            if (!vector_26.m128_i8[0])
                                amount_36 = *((float *)&value_128 + 1) * 0.5;
                            *((float *)text_19 + 12) = amount_36;
                        }
                    LABEL_478:
                        current_online_blip_records_12 = current_online_blip_records_14;
                        wide_4 = vector_30.m128_u32[0];
                        *text_19 = *(uint8 *)(current_online_blip_records_14 - 64);
                        value_132 = *(uint8 *)(current_online_blip_records_12 - 60);
                        buffer_9[value_124] = current_online_blip_records_12;
                        text_19[2] = value_132;
                        value_133 = value_175;
                        *((uint32 *)text_19 + 1) = wide_4;
                        AT(uint64, text_19, 20) = vector_16.m128_u64[0];
                        *((uint64 *)text_19 + 1) = value_133;
                        *((float *)text_19 + 4) = amount_48;
                        value_134 = *(uint32 *)(current_online_blip_records_12 - 56);
                        theme_accent_color_2 = get_theme_accent_color();
                        ++value_124;
                        buffer_2[value_130] = adjust_blip_color(value_134, theme_accent_color_2);
                        goto LABEL_479;
                    }
                    if (!vector_27.m128_i8[0]) {
                        vector_13 = (Vec128)0x3F747AE1u;
                        vector_14 = vector_28;
                        vector_15.m128_i32[0] = 1027101164;
                        vector_15.m128_i32[1] = 1027101164;
                        vector_15.m128_i32[2] = 1027101164;
                        vector_15.m128_i32[3] = 1027101164;
                        *((uint32 *)text_19 + 7) = 2;
                        vector_13.m128_i32[0] = minf(0.95499998, vector_14.m128_f32[0]);
                        *((uint32 *)text_19 + 8) = v_blendvps(vector_13, vector_15, v_cmpltss(vector_14, (Vec128)0x3D3851ECu)).m128_u32[0];
                        AT(uint64, text_19, 36) = 0x42B400003F6E147BLL;
                        keep_label_clear_of_area(value_131);
                        vector_16.m128_u64[0] = buffer_5[0];
                        goto LABEL_478;
                    }
                }
            }
        LABEL_479:
            value_110 = vector_29.m128_u64[0];
            pointer_16 = (uint8 *)(current_online_blip_records_14 + 88);
            continue;
        }
        break;
    }
    value_135 = value_124 & ~(value_124 >> 31);
    value_136 = 32;
    if (value_135 < 32)
        value_136 = (uint32)value_135;
    value_137 = 0;
    vector_26.m128_i32[0] = value_124 & ~(value_124 >> 31);
    while (value_137 != value_136) {
        vector_30.m128_i32[0] = *((uint32 *)&wide_10 + 13 * value_137 + 1);
        amount_37 = 3.4e38;
        if ((uint32)((int64 (*)())is_finite_float_118b6f)(vector_30.m128_f32[0]))
            amount_37 = vector_30.m128_f32[0];
        for (i5 = value_137; i5 > 0; --i5) {
            amount_38 = *((float *)&buffer_4[98] + i5 + 3);
            if (amount_38 <= amount_37)
                goto LABEL_494;
            value_138 = *((uint32 *)&buffer_8[63] + i5 + 1);
            *((float *)&value_171 + i5) = amount_38;
            *((uint32 *)&value_175 + i5) = value_138;
        }
        LOW32(i5) = 0;
    LABEL_494:
        *((uint32 *)&value_175 + (int)i5) = value_137;
        *((float *)&value_171 + (int)i5) = amount_37;
        ++value_137;
    }
    vector_28.m128_i32[0] = value_124;
    value_139 = 0;
    vector_25.m128_u64[0] = value_136;
    while (value_139 != value_136) {
        value_140 = *((int *)&value_175 + value_139);
        value_141 = 52 * value_140;
        text_20 = (char *)buffer_9[value_140];
        pointer_18 = (uint32 *)((char *)&wide_10 + value_141);
        value_142 = 0;
        vector_30.m128_i32[0] = pointer_18[8];
        vector_27.m128_i32[0] = pointer_18[9];
        while (1) {
            value_143 = *text_20;
            if (!*text_20)
                break;
            ++text_20;
            value_142 += value_143 >= -64;
        }
        value_144 = value_142;
        value_145 = 0;
        vector_22 = vector_1;
        vector_23.m128_i32[1] = pointer_18[11];
        vector_23.m128_i32[2] = vector_23.m128_i32[1];
        vector_23.m128_i32[3] = vector_23.m128_i32[1];
        vector_22.m128_f32[0] = maxf((float)((float)value_144 * 11.1) * 1.15, 60.0) * 1.8;
        vector_23.m128_i32[0] = vector_23.m128_i32[1];
        vector_29 = v_divps(v_mulps(vector_23, v_blendps(vector_22, (Vec128)(*(int128 *)0x240D60LL), 14)), (Vec128)block_241dd0);
        LOW32(wide_5) = vector_29.m128_i32[1];
        *(uint64 *)((char *)&wide_5 + 4) = JOIN64(vector_29.m128_u32[3], vector_29.m128_u32[1]);
        HIGH32(wide_5) = vector_29.m128_i32[3];
        for (i6 = wide_5; value_145 != 8;
             vector_27.m128_f32[0] = (float)((float)((float)(*(float *)&i6 + *((float *)&buffer_8[2 * (uint32)value_147 + 1] + 1)) * -0.5) +
                                             *((float *)&buffer_8[2 * (uint32)value_147] + 1)) +
                                     -0.0040000002) {
            pointer_19 = (float *)&buffer_8[1] + 1;
            value_146 = 0;
            LOW32(current_online_blip_records_14) = value_145;
            value_147 = -1;
            while (value_146 < value_139 && value_147 < 0) {
                if (*((uint32 *)buffer_5 + value_146) == pointer_18[7]) {
                    absolute_float_2 = absolute_float(vector_30.m128_f32[0] - *(pointer_19 - 3));
                    if ((float)((float)(vector_29.m128_f32[0] + *(pointer_19 - 1)) * 0.5) > absolute_float_2) {
                        absolute_float_3 = absolute_float(vector_27.m128_f32[0] - *(pointer_19 - 2));
                        if ((float)((float)(*(float *)&i6 + *pointer_19) * 0.5) > absolute_float_3)
                            value_147 = value_146;
                    }
                }
                ++value_146;
                pointer_19 += 4;
            }
            if (value_147 < 0)
                break;
            value_145 = current_online_blip_records_14 + 1;
        }
        value_148 = vector_27.m128_i32[0];
        wide_6 = vector_30.m128_u32[0];
        value_149 = 2 * value_139;
        pointer_18[9] = vector_27.m128_i32[0];
        LOW32(buffer_8[value_149]) = wide_6;
        HIGH32(buffer_8[value_149]) = value_148;
        vector_24 = vector_29;
        value_150 = pointer_18[7];
        value_136 = vector_25.m128_u64[0];
        *((uint32 *)buffer_5 + value_139++) = value_150;
        buffer_8[value_149 + 1] = vector_24.m128_u64[0];
    }
    current_online_blip_records_13 = online_blip_records;
    value_151 = 52LL * vector_26.m128_u32[0];
    value_152 = online_blip_records + 80;
    for (i7 = 0; i7 != 32; ++i7) {
        value_153 = 0;
        for (i8 = 0; value_151 != i8; i8 += 52) {
            value_154 = *((uint8 *)&wide_10 + i8) == *(uint8 *)(value_152 + 12 * i7);
            value_153 |= value_154;
        }
        if (!value_153)
            *(uint8 *)(current_online_blip_records_13 + 12 * i7 + 82) = 0;
    }
    value_155 = 0;
    vector_29.m128_u64[0] = current_online_blip_records_13;
    *(uint64 *)&i6 = value_152;
    while (value_151 != value_155) {
        vector_30.m128_i8[0] = *((uint8 *)&wide_10 + value_155);
        player_slot_index = find_player_slot_index(vector_30.m128_i8[0]);
        value_156 = *(uint32 *)((char *)&wide_11 + value_155 + 12);
        if (value_156 == 1) {
            amount_39 = 0.0;
            amount_40 = *(float *)((char *)buffer_3 + value_155 + 4) - *(float *)((char *)&buffer_3[-1] + value_155);
        } else {
            amount_40 = *(float *)((char *)buffer_3 + value_155 + 4);
            amount_39 = 3840.0 * *(float *)((char *)buffer_3 + value_155);
        }
        amount_41 = amount_40 * 2160.0;
        value_157 = vector_29.m128_u64[0];
        value_158 = 12LL * player_slot_index;
        value_159 = value_152 + value_158;
        if (*(uint8 *)(vector_29.m128_u64[0] + value_158 + 82)) {
            if (value_156 == *(uint8 *)(vector_29.m128_u64[0] + value_158 + 81)) {
                wide_7 = AT(uint32, value_159, 4);
                vector_27.m128_f32[0] = amount_40 * 2160.0;
                *(float *)&current_online_blip_records_14 = amount_39;
                vector_26.m128_i32[0] = wide_7;
                *(float *)&value_180 = amount_39 - *(float *)&wide_7;
                vector_25.m128_i32[0] = absolute_float(amount_39 - *(float *)&wide_7);
                amount_42 = vector_27.m128_f32[0] - AT(float, value_159, 8);
                LOW32(amount_52) = AT(uint32, value_159, 8);
                *(float *)&wide_13 = amount_42;
                absolute_float_4 = absolute_float(amount_42);
                amount_39 = *(float *)&current_online_blip_records_14;
                amount_41 = vector_27.m128_f32[0];
                value_157 = vector_29.m128_u64[0];
                if ((float)(absolute_float_4 + vector_25.m128_f32[0]) <= 468.0) {
                    amount_39 = (float)(0.60000002 * *(float *)&value_180) + vector_26.m128_f32[0];
                    amount_41 = (float)(0.60000002 * *(float *)&wide_13) + *(float *)&amount_52;
                }
            }
        }
        AT(float, value_159, 4) = amount_39;
        value_160 = vector_30.m128_i8[0];
        value_161 = value_157 + value_158;
        AT(float, value_159, 8) = amount_41;
        value_155 += 52;
        *(uint8 *)value_159 = value_160;
        AT(uint8, value_161, 82) = 1;
        AT(uint8, value_161, 81) = value_156;
        ++AT(uint32, value_157, 12272);
        value_152 = i6;
    }
    result = vector_28.m128_u32[0];
    if (current_game_world_state_5) {
        value_162 = vector_28.m128_u32[0];
        while (1) {
            result = vector_28.m128_u32[0];
            if (vector_28.m128_i32[0] <= 0)
                break;
            value_163 = -1082130432;
            value_164 = 0;
            pointer_20 = (uint32 *)&wide_10 + 1;
            value_165 = 0;
            --vector_28.m128_i32[0];
            while (value_162 != value_164) {
                if (*((uint8 *)pointer_20 - 4)) {
                    wide_8 = *pointer_20;
                    vector_30.m128_i32[0] = value_163;
                    vector_29.m128_i32[0] = wide_8;
                    is_finite_float_118b6f_5 = ((int64 (*)())is_finite_float_118b6f)(*(float *)&wide_8);
                    value_163 = vector_30.m128_i32[0];
                    if (vector_30.m128_f32[0] < 0.0)
                        goto LABEL_541;
                    amount_43 = 3.4e38;
                    if (is_finite_float_118b6f_5)
                        amount_43 = vector_29.m128_f32[0];
                    if (amount_43 > vector_30.m128_f32[0]) {
                    LABEL_541:
                        value_163 = 2139081118;
                        if (is_finite_float_118b6f_5)
                            value_163 = vector_29.m128_i32[0];
                        value_165 = value_164;
                    }
                }
                ++value_164;
                pointer_20 += 13;
            }
            text_21 = (char *)&wide_10 + 52 * value_165;
            player_slot_index_2 = find_player_slot_index(*text_21);
            if (*((uint32 *)text_21 + 7) == 1) {
                wide_9 = *((uint32 *)text_21 + 6);
                player_slot_index_3 = player_slot_index_2;
                vector_29.m128_i32[0] = *((uint32 *)text_21 + 5);
                vector_30.m128_i32[0] = wide_9;
                set_world_draw_origin((float *)text_21 + 2, vector_29.m128_f32[0], *(float *)&wide_9);
                player_slot_index_4 = player_slot_index_3;
                pointer_21 = (uint8 *)buffer_9[value_165];
                value_166 = buffer_2[value_165];
                value_167 = text_21[2];
                vector_29.m128_f32[0] = vector_29.m128_f32[0] * 3840.0;
                amount_44 = (float)(2160.0 * vector_30.m128_f32[0]) + *(float *)(online_blip_records + 12 * player_slot_index_4 + 88);
                *(float *)&current_online_blip_records_14 = 1.8 * *((float *)text_21 + 11);
                vector_30.m128_f32[0] = amount_44;
                vector_27.m128_f32[0] = *(float *)&current_online_blip_records_14 * 5.0;
                *(float *)&i6 = *(float *)&current_online_blip_records_14 * 20.0;
                text_width_3 = measure_text_width(pointer_21, *(float *)&current_online_blip_records_14 * 20.0);
                amount_45 = maxf(text_width_3 * 1.15, *(float *)&current_online_blip_records_14 * 60.0);
                vector_25.m128_f32[0] = *(float *)&current_online_blip_records_14 * 30.0;
                amount_46 = (float)(*(float *)&current_online_blip_records_14 * -6.0) + vector_30.m128_f32[0];
                amount_47 = amount_46 - (float)(*(float *)&current_online_blip_records_14 * 30.0);
                if ((uint8)value_167 >= 0x64u)
                    value_167 = 100;
                vector_30.m128_f32[0] = amount_45;
                vector_26.m128_f32[0] = amount_46 - (float)(*(float *)&current_online_blip_records_14 * 30.0);
                *(float *)&current_online_blip_records_14 = (float)(amount_45 * (float)value_167) / 100.0;
                value_168 = (int)(float)(255.0 * *((float *)text_21 + 12));
                if ((uint32)draw_long_text(current_game_world_state_5, pointer_21, 0xFFFFFFu, value_168,
                                           vector_29.m128_f32[0] - (float)(text_width_3 * 0.5), amount_47, *(float *)&i6)) {
                    *(float *)&i6 = (float)(vector_26.m128_f32[0] + vector_25.m128_f32[0]) - (float)(vector_27.m128_f32[0] * 0.5);
                    draw_sprite_pixels(vector_29.m128_f32[0], *(float *)&i6, vector_30.m128_f32[0] + 2.0, vector_27.m128_f32[0] + 2.0, 0,
                                       (uint32)((int)(35 * value_168) / 100));
                    draw_sprite_pixels(vector_29.m128_f32[0], *(float *)&i6, vector_30.m128_f32[0], vector_27.m128_f32[0], value_166,
                                       (uint32)((int)(35 * value_168) / 100));
                    if (*(float *)&current_online_blip_records_14 > 0.5)
                        draw_sprite_pixels((float)(vector_29.m128_f32[0] - (float)(0.5 * vector_30.m128_f32[0])) +
                                               (float)(*(float *)&current_online_blip_records_14 * 0.5),
                                           *(float *)&i6, *(float *)&current_online_blip_records_14, vector_27.m128_f32[0], value_166,
                                           value_168);
                }
            }
            selection_box_color_index = -1;
            *text_21 = 0;
        }
    }
    return result;
}

// Returns a ped's component of one type if flagged present.
int64 get_ped_network_object(int64 arg_1) {
    int64 entity_component_checked, value_1, value_2;
    int is_valid;

    entity_component_checked = get_entity_component_checked(GAME_CODE_411560, arg_1);
    if (entity_component_checked && (AT(uint8, entity_component_checked, 16) & 0x20) != 0)
        value_1 = AT(uint64, entity_component_checked, 2216);
    else
        value_1 = 0;
    is_valid = is_valid_pointer(value_1);
    value_2 = 0;
    if (is_valid)
        return value_1;
    return value_2;
}

// Finds or allocates one of 32 per-player model slots.
int64 find_player_model_slot(char arg_1, int arg_2) {
    int64 current_online_player_table, value_1, value_3, value_5, value_8;
    int value_2, value_4, value_6, value_7;
    uint8 *pointer_1;

    current_online_player_table = online_player_table;
    value_1 = online_player_table + 9728;
    value_2 = -1;
    value_3 = 0;
    pointer_1 = (uint8 *)(online_player_table + 9728);
    while (value_3 != 32) {
        if (*pointer_1 == arg_1)
            return (uint32)value_3;
        value_4 = value_2;
        if (!*pointer_1)
            value_4 = value_3;
        if (value_2 < 0)
            value_2 = value_4;
        ++value_3;
        pointer_1 += 16;
    }
    if (arg_2) {
        if (value_2 < 0) {
            value_2 = 0;
            value_5 = 9748;
            value_6 = 1;
            while (value_5 != 10244) {
                value_7 = value_6;
                if (AT(uint32, online_player_table, value_5) - *(uint32 *)(value_1 + 16LL * (uint32)value_2 + 4) >= 0)
                    value_7 = value_2;
                value_5 += 16;
                ++value_6;
                value_2 = value_7;
            }
            value_8 = 16LL * (uint32)value_2;
            if (*(uint8 *)(value_1 + value_8 + 1)) {
                release_model_by_hash(*(uint64 *)(value_8 + value_1 + 8));
                current_online_player_table = online_player_table;
            }
        }
        *(uint128 *)(current_online_player_table + 16LL * value_2 + 9728) = 0u;
    } else {
        return (uint32)-1;
    }
    return (uint32)value_2;
}

// Returns the ped handle of a remote player by number.
int64 get_remote_player_ped(int64 arg_1) {
    int64 remote_player_record, value_1;

    remote_player_record = find_remote_player_record(arg_1);
    if (remote_player_record &&
        (value_1 = remote_player_record, (uint32)is_remote_body_valid(remote_player_record, AT(uint64, online_player_table, 12816))))
        return AT(uint64, value_1, 16);
    else
        return 0;
}

// Copies the entity handle of a remote player by number.
int64 get_remote_player_handle(int64 arg_1, uint64 *pointer_1) {
    int64 result;
    uint64 *pointer_2;

    result = find_remote_player_record(arg_1);
    if (result) {
        pointer_2 = (uint64 *)result;
        result = is_remote_body_valid(result, AT(uint64, online_player_table, 12816));
        if ((uint32)result) {
            *pointer_1 = *pointer_2;
            result = pointer_2[1];
            pointer_1[1] = result;
        }
    }
    return result;
}

// Finds the record of a remote player by number among 32.
int64 find_remote_player_record(int arg_1) {
    int64 result, i;

    if (arg_1 == 0 || online_player_table == 0)
        return 0;
    result = 0;
    for (i = 0; i != 9472; i += 296) {
        if (*(uint8 *)(online_player_table + i + 29) && *(uint8 *)(online_player_table + i + 28) == (uint8)arg_1)
            return i + online_player_table;
    }
    return result;
}

extern _UNKNOWN inside_11fa82;

// Chooses a slot of the 64 entry name table for a player. Careful: it goes on inside of another function, and
// this C does not show what it hands over; the ELF uses the exact code.
void assign_player_name_slot(int arg_1, uint8 *pointer_1) {
    uint64 value_1, i;
    int value_2, value_3;
    uint8 *current_player_name_slots;
    uint8 *current_player_name_slots_2;

    if (arg_1 && *pointer_1) {
        current_player_name_slots = &player_name_slots;
        value_1 = 0;
        value_2 = -1;
        while (value_1 <= 0x3F && value_2 < 0) {
            value_2 = -1;
            if (*current_player_name_slots == (uint8)arg_1)
                value_2 = value_1;
            ++value_1;
            current_player_name_slots += 25;
        }
        current_player_name_slots_2 = &player_name_slots;
        for (i = 0; i <= 0x3F && value_2 < 0; ++i) {
            value_3 = -(*current_player_name_slots_2 != 0);
            current_player_name_slots_2 += 25;
            value_2 = i | value_3;
        }
        *((uint8 *)&online_feed_state + 25 * (value_2 & (uint32) ~(value_2 >> 31)) + 980) = arg_1;
        continue_at(inside_11fa82);
    }
}

// Returns the stored name of a player number.
char *find_player_name_by_id(char arg_1) {
    int64 value_1;
    bool value_2;
    char *text_1;
    char *result;

    text_1 = (char *)&online_players_data_2ea20c;
    value_1 = 65;
    while (--value_1) {
        result = text_1 + 25;
        value_2 = text_1[24] == arg_1;
        text_1 += 25;
        if (value_2)
            return result;
    }
    return 0;
}

// Looks up a byte stored for a player number.
int64 get_player_color_index(uint8 arg_1) {
    int64 result, i, value_1;

    result = 0;
    for (i = 0;; i += 16) {
        value_1 = i + 16;
        if (16 * (uint32)AT(uint8, online_sync_data, 90) + 16LL == i + 16)
            break;
        if (*(uint8 *)(online_sync_data + i + 104) == arg_1)
            return *(uint8 *)(online_sync_data + value_1 + 89);
    }
    return result;
}

// Returns the nearest remote player record within a range.
int64 find_nearest_player_to_point(int64 text, int arg_1, float *pointer_1, float amount_1) {
    int64 game_global_pointer, value_1, current_online_player_table, value_3, value_4, value_7;
    uint64 value_2;
    float distance, amount_2;
    bool value_5;
    int value_6;
    float buffer_1[3];
    float *pointer_2;
    float *pointer_3;

    pointer_2 = (float *)text;
    pointer_3 = pointer_1;
    amount_2 = amount_1;
    value_6 = arg_1;
    game_global_pointer = read_game_global_pointer(GAME_E0DBCB0);
    value_1 = 0;
    value_2 = 0;
    value_7 = 0;
    while (1) {
        current_online_player_table = online_player_table;
        if (!online_player_table || value_2 >= 0x20)
            break;
        value_3 = online_player_table + value_1;
        if ((uint32)is_remote_body_valid(online_player_table + value_1, game_global_pointer) &&
            (!value_6 || *(uint32 *)(current_online_player_table + value_1 + 88))) {
            get_entity_coords_3d(*(uint64 *)(current_online_player_table + value_1 + 16), buffer_1);
            distance = get_distance_for_sync(buffer_1, pointer_2);
            value_4 = value_7;
            value_5 = amount_2 <= distance;
            amount_2 = minf(distance, amount_2);
            if (!value_5)
                value_4 = value_3;
            value_7 = value_4;
        }
        ++value_2;
        value_1 += 296;
    }
    if (pointer_3)
        *pointer_3 = amount_2;
    return value_7;
}

// Returns the player number whose body is the given ped.
int64 find_player_number_of_ped(int64 arg_1) {
    int64 game_global_pointer, game_global_pointer_2, value_2;
    uint32 value_1;
    uint64 i;

    game_global_pointer = read_game_global_pointer(GAME_E0DBCB0);
    if (arg_1) {
        game_global_pointer_2 = game_global_pointer;
        value_1 = 0;
        value_2 = 0;
        for (i = 0; online_player_table && i <= 0x1F; ++i) {
            if ((uint32)is_remote_body_valid(value_2 + online_player_table, game_global_pointer_2) &&
                *(uint64 *)(online_player_table + value_2 + 16) == arg_1)
                return *(uint8 *)(online_player_table + value_2 + 28);
            value_2 += 296;
        }
    } else {
        return 0;
    }
    return value_1;
}

// Tells whether the player or a remote body is in that vehicle.
int64 is_entity_used_by_player(int64 arg_1) {
    int64 game_global_pointer, value_1, current_online_player_table, value_2;
    bool ped_network_object, ped_network_object_2;
    uint64 i;

    game_global_pointer = read_game_global_pointer(GAME_E0DBCB0);
    ped_network_object = get_ped_network_object(game_global_pointer) == arg_1;
    value_1 = 29;
    current_online_player_table = online_player_table;
    for (i = 0; current_online_player_table && i <= 0x1F && !ped_network_object; ++i) {
        if (AT(uint8, current_online_player_table, value_1) && (value_2 = *(uint64 *)(current_online_player_table + value_1 - 13)) != 0) {
            ped_network_object_2 = get_ped_network_object(value_2) == arg_1;
            current_online_player_table = online_player_table;
            ped_network_object = ped_network_object_2;
        } else {
            ped_network_object = 0;
        }
        value_1 += 296;
    }
    return ped_network_object;
}

// Returns a non-null entity's network object.
int64 get_network_object_if_entity(int64 game_global_pointer) {
    if (game_global_pointer)
        return get_ped_network_object(game_global_pointer);
    else
        return 0;
}

// Checks whether a player slot was stamped less than 1500 ms ago.
int64 was_player_recently_active(char arg_1) {
    int64 result;
    int64 i;

    result = 0;
    if (online_session_data) {
        for (i = 5156; i != 89636; i += 2640) {
            if (*(uint8 *)(online_session_data + i - 2612) == arg_1 && *(uint32 *)(online_session_data + i - 4))
                return (uint32)(AT(uint32, world_copy_table, 376748) - AT(uint32, online_session_data, i)) < 0x5DC;
        }
    }
    return result;
}

// Checks that the current handle is still listed in the shared slot table.
int64 is_own_handle_registered(int64 arg_1) {
    int vehicle_pool_handle;

    vehicle_pool_handle = get_vehicle_pool_handle(arg_1);
    return vehicle_pool_handle && *(uint32 *)(synced_vehicle_table + 4LL * (vehicle_pool_handle & 0x3FF) + 247204) == vehicle_pool_handle;
}

// Finds the sync record of an entity and returns its key and 16-byte id.
int64 find_entity_network_key(int64 arg_1, uint64 *pointer_1) {
    int64 car_copy, value_1, value_2, value_3, current_synced_vehicle_table;
    uint64 i;
    uint8 *player_vehicle_slot;

    car_copy = find_car_copy_of_player(arg_1);
    player_vehicle_slot = get_player_vehicle_slot(arg_1, 0);
    if (car_copy) {
        if (AT(uint8, car_copy, 97))
            return 0;
        if ((uint32)is_remote_entity_still_ours((int64 *)car_copy) && (AT(uint64, car_copy, 32) || AT(uint8, car_copy, 75))) {
            *pointer_1 = AT(uint64, car_copy, 8);
            pointer_1[1] = AT(uint64, car_copy, 16);
            return *(uint64 *)car_copy;
        }
    }
    if (!player_vehicle_slot)
        return 0;
    value_2 = 6400;
    value_1 = 0;
    for (i = 0;; ++i) {
        value_3 = *((uint64 *)player_vehicle_slot + 3);
        if (!value_3 || i > 0x1F)
            break;
        if (*(uint8 *)(synced_vehicle_table + value_2 + 72) && AT(uint64, value_2, synced_vehicle_table) == value_3 &&
            (uint32)is_remote_entity_still_ours((int64 *)(value_2 + synced_vehicle_table))) {
            current_synced_vehicle_table = synced_vehicle_table;
            *pointer_1 = *(uint64 *)(synced_vehicle_table + value_2 + 8);
            pointer_1[1] = *(uint64 *)(current_synced_vehicle_table + value_2 + 16);
            return AT(uint64, current_synced_vehicle_table, value_2);
        }
        value_2 += 200;
    }
    return value_1;
}

// Returns the object held in a ped or vehicle slot of the shared tables.
int64 get_network_slot_object(int arg_1, uint16 *pointer_1, uint32 *pointer_2) {
    int64 current_world_copy_table, value_1, value_3;
    uint16 value_2;
    int64 *car_copy;

    *pointer_2 = arg_1 >= 208;
    current_world_copy_table = world_copy_table;
    if (world_copy_table) {
        if (arg_1 <= 207) {
            value_3 = 520LL * arg_1;
            *pointer_1 = *(uint16 *)(world_copy_table + value_3 + 368);
            if (*(uint8 *)(current_world_copy_table + value_3 + 370) == 1 &&
                (uint32)is_synced_ped_alive_local(value_3 + current_world_copy_table))
                return *(uint64 *)(world_copy_table + value_3 + 16);
        } else {
            value_1 = 304LL * (uint32)arg_1;
            value_2 = *(uint16 *)(world_copy_table + value_1 + 45196);
            *pointer_1 = value_2;
            if (is_state_one_or_two(*(uint8 *)(current_world_copy_table + value_1 + 45198)) && value_2 < 0xF000u) {
                car_copy = (int64 *)(current_world_copy_table + value_1 + 44928);
                if ((uint32)is_remote_entity_still_ours(car_copy))
                    return *car_copy;
            }
        }
    }
    return 0;
}

// Checks a per-player ready byte for the owner of an id.
int64 is_player_slot_ready(int arg_1, uint32 arg_2) {
    if ((arg_1 ||
         ((uint16)arg_2 < 0xF000u ? (LOW8(arg_1) = AT(uint8, online_receive_state, 615829)) : (LOW8(arg_1) = arg_2 >> 2), (uint8)arg_1)) &&
        (uint32)is_player_link_ready((uint8)arg_1)) {
        return *(uint8 *)(online_receive_state + (uint8)arg_1 + 615864) != 0;
    } else {
        return 0;
    }
}

// Drives a remote player's ped: position, movement, carrying and car seat.
#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/menu/online_players.s.
int64 apply_remote_player_body(uint64 arg_1, uint32 arg_2, int64 arg_3, uint64 arg_4, uint64 arg_5) {
    uint32 value_1, value_33, entity_network_id;
    char value_2, value_24, value_32;
    uint64 player_pose_time, session_time_us, value_4, value_5, value_6, value_9, value_11, value_12, value_13, value_17, value_34,
        value_36;
    bool value_3, value_25, value_26;
    int64 current_synced_vehicle_table, value_7, i, current_player_buffer, value_8, value_14, value_18, value_19, value_20, value_22, j,
        value_27, value_28, value_29;
    int64 ped_weapon_object, ped_weapon_object_2, ped_motion_component, k, usable_network_entity, usable_network_entity_2, value_35, text,
        text_2, value_37, value_38;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_8, vector_9, normalize_vector4_4, vector_10, vector_11,
        normalize_vector4_5, vector_12, vector_13;
    Vec128 vector_14, vector_16, normalize_vector4_6, vector_17, vector_18, vector_19, vector_20, vector_21, clamp_vector_length_2,
        vector_22, vector_23, normalize_vector4_7, vector_24, vector_25;
    Vec128 vector_26, vector_27, vector_28, vector_29, vector_30, vector_31, vector_32, vector_33, clamp_vector_length_3, vector_34,
        vector_35, normalize_vector4_9, vector_36, normalize_vector4_10;
    Vec128 vector_37, vector_38, clamp_vector_length_4, vector_39, vector_40, vector_41, vector_42, vector_44, vector_46,
        normalize_vector4_11, normalize_vector4_12, vector_47, vector_48, clamp_vector_length_5;
    Vec128 normalize_vector4_13, vector_49, vector_50;
    int32 value_10, value_30, value_31;
    float dot_product_4d_2, amount_1, amount_2, amount_3, amount_4, sweep_box_against_box_2, dot_product_4d_3, amount_5, dot_product_4d_4,
        dot_product_4d_5, amount_6, amount_7, amount_8, amount_9;
    float amount_10, amount_11, amount_13, amount_14, amount_15, amount_16, amount_17, amount_19, amount_20, dot_product_4d_6, amount_21,
        amount_22;
    double normalize_vector4_2, normalize_vector4_3, multiply_quaternions_2, amount_12, sanitize_float_2, sanitize_float_3,
        sanitize_float_4, amount_18, normalize_vector4_8;
    int is_vehicle_with_physics_2, entity_sync_value, sample_player_pose, value_15, value_16, ped_task_list, value_23, ped_task_list_2,
        is_ped_motion_state_kind_2;
    Vec256 vector_7, vector_43, vector_45;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11, wide_12, wide_13, wide_14;
    int128 wide_15, wide_16, wide_17;
    Vec128 vector_15;
    uint8 value_21;
    char *remote_body_slot;
    char *remote_body_slot_2;
    char *remote_body_slot_3;
    double *pointer_1;
    Vec128 *remote_body_slot_4;
    Vec128 *remote_body_slot_5;
    int128 *pointer_2;
    float *pointer_3;
    Vec128 *remote_body_slot_6;
    int128 *tracked_entity_slot;
    uint8 job_entity[80];
    uint8 job_entity_2[80];
    uint128 buffer_1[10];
    double buffer_2[8];
    float buffer_3[3];
    uint8 buffer_4[12];
    uint8 buffer_5[12];
    char *remote_body_slot_7;

    normalize_vector4_13.m128_u64[0] = arg_5;
    vector_46.m128_u64[0] = arg_4;
    vector_50.m128_u64[0] = arg_1;
    online_current_step_name = "body: carry";
    value_1 = 1;
    remote_body_slot = find_remote_body_slot(arg_2, 1);
    value_2 = arg_2;
    if (!remote_body_slot)
        goto LABEL_79;
    remote_body_slot_2 = remote_body_slot;
    player_pose_time = get_player_pose_time((uint8)arg_2);
    session_time_us = get_session_time_us();
    value_3 = session_time_us < player_pose_time;
    value_4 = session_time_us - player_pose_time;
    value_5 = 0;
    clamp_vector_length_5.m128_u64[0] = 0;
    if (!value_3)
        value_5 = value_4;
    if (*(uint64 *)remote_body_slot_2 == arg_3) {
        value_6 = (uint32)(*((uint32 *)remote_body_slot_2 + 33) + 3);
        LOW8(value_6) = (uint32)value_6 > online_update_counter;
        clamp_vector_length_5.m128_u64[0] = value_6;
    }
    remote_body_slot_7 = remote_body_slot_2;
    vector_49.m128_i32[0] = is_vehicle_recently_hit(arg_3);
    current_synced_vehicle_table = synced_vehicle_table;
    value_7 = 300000;
    vector_1.m128_i32[0] = 0;
    vector_1.m128_u64[1] = 0;
    if (value_5 < 0x493E0)
        value_7 = value_5;
    if (arg_3 && synced_vehicle_table != 0 && online_hit_table != 0) {
        for (i = 0;; ++i) {
            if (i == 32) {
                vector_1.m128_i32[0] = 0;
                vector_1.m128_u64[1] = 0;
                goto LABEL_17;
            }
            if (AT(uint8, current_synced_vehicle_table, 72) && *(uint64 *)current_synced_vehicle_table == arg_3)
                break;
            current_synced_vehicle_table += 200;
        }
        vector_1 = (Vec128) * (uint32 *)(online_hit_table + 4 * i + 8384);
    }
LABEL_17:
    vector_48.m128_i32[0] = vector_1.m128_i32[0];
    LOW32(current_player_buffer) = is_automobile_entity((int64 *)arg_3);
    value_37 = (uint8)arg_2;
    if ((uint32)current_player_buffer &&
        (!clamp_vector_length_5.m128_i8[0] ? (value_38 = 0) : (value_38 = *((uint64 *)remote_body_slot_7 + 2)),
         (current_player_buffer = get_current_player_buffer((uint8)arg_2)) != 0 &&
             (value_8 = current_player_buffer, (AT(uint8, current_player_buffer, 4248) & 0x21) != 0) &&
             (LOW32(current_player_buffer) = try_lock_spinlock((volatile int32 *)(current_player_buffer + 8)),
              (uint32)current_player_buffer))) {
        vector_2 = (Vec128)0x3F800000u;
        vector_2.m128_i32[0] = minf(1.0, vector_48.m128_f32[0]);
        vector_1 = v_andnps(v_cmpltss((Vec128)vector_48.m128_u32[0], (Vec128)0), vector_2);
        value_9 = AT(uint64, value_8, 34784) + ((int64)(float)(vector_1.m128_f32[0] * (float)value_7) |
                                                ((int64)(float)(vector_1.m128_f32[0] * (float)value_7) >> 63) &
                                                    (int64)(float)((float)(vector_1.m128_f32[0] * (float)value_7) - 9.223372e18));
        if ((uint32)sample_remote_player_motion(value_8 + 7632, value_9, &vector_43, &vector_43.m256_f32[4], &vector_44, &wide_16)) {
            if (!value_38 ||
                !(uint32)sample_remote_player_motion(value_8 + 7632, value_38, &vector_45, &vector_45.m256_f32[4], &wide_15, buffer_2)) {
                vector_1.m128_u64[1] = *(uint64 *)&vector_43.m256_f32[2];
                vector_45 = vector_43;
            }
        } else {
            value_9 = 0;
        }
        sample_player_pose = sample_player_pose_at(value_8 + 7632, AT(uint64, value_8, 34784), buffer_1);
        value_15 = BYTE1(buffer_1[0]) | 0x80;
        if (!sample_player_pose)
            value_15 = 0;
        LOW32(value_38) = value_15;
        BYTE1(buffer_1[0]) = value_15;
        AT(uint32, value_8, 8) = 0;
    } else {
        value_9 = 0;
        LOW32(value_38) = current_player_buffer;
    }
    value_10 = vector_49.m128_i32[0];
    *(double *)vector_1.m128_u64 = get_entity_position(arg_3 + 64);
    vector_49 = vector_1;
    get_entity_rotation_quaternion((double *)(arg_3 + 64));
    remote_body_slot_3 = remote_body_slot_7;
    if (value_10) {
        *(uint64 *)remote_body_slot_7 = arg_3;
        vector_48 = vector_1;
        *((uint32 *)remote_body_slot_3 + 2) = get_entity_sync_value(arg_3);
        *((uint64 *)remote_body_slot_3 + 2) = value_9;
        vector_3 = vector_49;
        vector_4 = vector_48;
        *((uint32 *)remote_body_slot_3 + 33) = online_update_counter;
        value_11 = vector_50.m128_u64[0];
        *((Vec128 *)remote_body_slot_3 + 2) = vector_3;
        *((Vec128 *)remote_body_slot_3 + 3) = vector_4;
        *((uint32 *)remote_body_slot_3 + 34) = (AT(uint32, value_11, 8) == 0) + AT(uint32, value_11, 8);
        if (value_9)
            copy_memory(remote_body_slot_3 + 144, buffer_1, 0xA0u);
        goto LABEL_37;
    }
    if (!value_9) {
        *((uint32 *)remote_body_slot_7 + 33) = online_update_counter - 3;
        goto LABEL_36;
    }
    vector_48 = vector_1;
    normalize_vector4_12 = vector_44;
    dot_product_4d_2 = dot_product_4d(*(double *)vector_44.m128_u64, *(double *)vector_44.m128_u64);
    value_12 = normalize_vector4_13.m128_u64[0];
    vector_5 = (Vec128) * (uint32 *)normalize_vector4_13.m128_u64[0];
    normalize_vector4_13 = *(Vec128 *)vector_43.m256_f32;
    amount_21 = sqrtf(dot_product_4d_2);
    vector_6 = v_shufps(vector_5, (Vec128)AT(uint64, value_12, 4), 76);
    *(uint64 *)&normalize_vector4_2 = v_subps(*(Vec128 *)vector_43.m256_f32, v_shufps(vector_6, vector_6, 120)).m128_u64[0];
    vector_6.m128_f32[0] = dot_product_4d(normalize_vector4_2, normalize_vector4_2);
    if (vector_6.m128_f32[0] > (float)((float)((float)(amount_21 * 0.5) + 10.0) * (float)((float)(amount_21 * 0.5) + 10.0))) {
        *(uint64 *)remote_body_slot_3 = 0;
    LABEL_36:
        *(float *)&value_1 = 0.0;
    LABEL_37:
        value_2 = value_37;
        goto LABEL_80;
    }
    if (clamp_vector_length_5.m128_i8[0]) {
        is_vehicle_with_physics_2 = is_vehicle_with_physics(arg_3);
        dot_product_4d_6 = 0.0;
        if (is_vehicle_with_physics_2) {
            if ((uint32)get_camera_ray(&wide_15, job_entity_2)) {
                *(uint128 *)vector_7.m256_f32 = wide_15;
                *(uint64 *)&vector_7.m256_f32[4] = 0;
                *(uint64 *)&vector_7.m256_f32[6] = 0;
                amount_1 = buffer_2[0];
                vector_8.m128_u64[0] = v256_cvtpd2ps(vector_7).m128_u64[0];
                vector_8.m128_f32[2] = amount_1;
                vector_8.m128_i32[3] = 0;
                *(uint64 *)&normalize_vector4_3 = v_subps(vector_8, vector_49).m128_u64[0];
                dot_product_4d_6 = dot_product_4d(normalize_vector4_3, normalize_vector4_3);
                if (dot_product_4d_6 > 1600.0 && (((uint8)online_update_counter + (uint8)value_37) & 1) != 0) {
                    *((uint32 *)remote_body_slot_3 + 33) = online_update_counter;
                    value_1 = *((uint32 *)remote_body_slot_3 + 32);
                    goto LABEL_37;
                }
            }
        }
        value_13 = value_9 - *((uint64 *)remote_body_slot_3 + 2);
        if (value_9 <= *((uint64 *)remote_body_slot_3 + 2)) {
            amount_3 = (float)*(uint32 *)(vector_50.m128_u64[0] + 16) * 0.001;
        } else {
            if ((int64)(value_9 - *((uint64 *)remote_body_slot_3 + 2)) < 0)
                amount_2 = (float)((value_13 >> 1) | value_13 & 1) + (float)((value_13 >> 1) | value_13 & 1);
            else
                amount_2 = (float)(int64)value_13;
            amount_3 = amount_2 * 0.000001;
        }
        amount_22 = amount_3;
    } else {
        value_14 = *(uint32 *)(vector_50.m128_u64[0] + 16);
        *(uint64 *)remote_body_slot_3 = arg_3;
        amount_22 = (float)value_14 * 0.001;
        entity_sync_value = get_entity_sync_value(arg_3);
        vector_9 = vector_49;
        *((uint32 *)remote_body_slot_3 + 2) = entity_sync_value;
        *((Vec128 *)remote_body_slot_3 + 2) = vector_9;
        *((Vec128 *)remote_body_slot_3 + 3) = vector_48;
        *(Vec128 *)vector_45.m256_f32 = normalize_vector4_13;
        *(uint128 *)&vector_45.m256_f32[4] = *(uint128 *)&vector_43.m256_f32[4];
        *((uint32 *)remote_body_slot_3 + 34) = 0;
        dot_product_4d_6 = 0.0;
    }
    normalize_vector4_4 = normalize_vector4_12;
    *((uint64 *)remote_body_slot_3 + 2) = value_9;
    *((uint32 *)remote_body_slot_3 + 33) = online_update_counter;
    *((Vec128 *)remote_body_slot_3 + 4) = normalize_vector4_4;
    wide_1 = wide_16;
    *((uint128 *)remote_body_slot_3 + 5) = wide_16;
    copy_memory(remote_body_slot_3 + 144, buffer_1, 0xA0u);
    wide_14 = wide_1;
    value_16 = *((uint32 *)remote_body_slot_3 + 34);
    if (value_16)
        amount_4 = online_players_data_243000[(uint32)(*(uint32 *)(vector_50.m128_u64[0] + 8) - value_16) < 0x258];
    else
        amount_4 = 0.07;
    vector_10 = *((Vec128 *)remote_body_slot_3 + 2);
    vector_47.m128_f32[0] = amount_4;
    value_2 = value_37;
    amount_20 = amount_4 + amount_22;
    wide_2 = *((uint128 *)remote_body_slot_3 + 3);
    normalize_vector4_12 = v_subps(vector_10, *(Vec128 *)vector_45.m256_f32);
    *(double *)vector_11.m128_u64 =
        multiply_quaternions(*(double *)&wide_2, *(double *)v_mulps(*(Vec128 *)&vector_45.m256_f32[4], (Vec128)block_240d20).m128_u64);
    vector_42 = vector_11;
    vector_11.m128_f32[0] = dot_product_4d(*(double *)normalize_vector4_12.m128_u64, *(double *)normalize_vector4_12.m128_u64);
    vector_11.m128_u64[1] = 0x3F80000000000000LL;
    multiply_quaternions_2 = 0.0;
    if (vector_11.m128_f32[0] <= 144.0)
        multiply_quaternions_2 = *(double *)vector_42.m128_u64;
    normalize_vector4_5 = 0u;
    if (vector_11.m128_f32[0] <= 144.0)
        normalize_vector4_5 = normalize_vector4_12;
    vector_12.m128_f32[0] = vector_47.m128_f32[0] / amount_20;
    vector_12.m128_f32[1] = vector_47.m128_f32[0] / amount_20;
    vector_12.m128_f32[2] = vector_47.m128_f32[0] / amount_20;
    vector_12.m128_f32[3] = vector_47.m128_f32[0] / amount_20;
    normalize_vector4_13 = v_fmadd213ps(vector_12, normalize_vector4_5, normalize_vector4_13);
    *(double *)vector_11.m128_u64 = slerp_quaternions(0.0, multiply_quaternions_2, vector_47.m128_f32[0] / amount_20);
    *(double *)vector_11.m128_u64 = multiply_quaternions(*(double *)vector_11.m128_u64, *(double *)&vector_43.m256_f32[4]);
    normalize_vector4_12 = normalize_vector4(vector_11);
    if (amount_21 >= 0.029999999 || dot_product_4d(*(double *)&wide_14, *(double *)&wide_14) >= 0.00039999999) {
        *(float *)&value_1 = 0.0;
    } else {
        LOW8(value_1) = 1;
        *((uint128 *)remote_body_slot_3 + 4) = 0u;
        *((uint128 *)remote_body_slot_3 + 5) = 0u;
    }
    value_17 = vector_50.m128_u64[0];
    *((Vec128 *)remote_body_slot_3 + 2) = normalize_vector4_13;
    *((Vec128 *)remote_body_slot_3 + 3) = normalize_vector4_12;
    vector_13 = (Vec128)0x42C60000u;
    value_18 = AT(uint64, value_17, 112);
    if (value_18 && value_18 != arg_3) {
        *(double *)vector_13.m128_u64 = get_entity_position(value_18 + 64);
        vector_13 = v_subps(normalize_vector4_13, vector_13);
    }
    if (dot_product_4d(*(double *)vector_13.m128_u64, *(double *)vector_13.m128_u64) < 400.0) {
        if ((uint32)read_bounds_with_height_check(value_18, buffer_4, buffer_5)) {
            pointer_1 = (double *)(*(uint64 *)(vector_50.m128_u64[0] + 112) + 64LL);
            *(double *)vector_13.m128_u64 = get_entity_position(pointer_1);
            vector_47 = vector_13;
            get_entity_rotation_quaternion(pointer_1);
            build_oriented_box(job_entity_2, buffer_4, buffer_5, *(double *)vector_47.m128_u64, *(double *)vector_13.m128_u64);
            remote_body_slot_3 = remote_body_slot_7;
            if ((uint32)read_bounds_with_height_check(arg_3, buffer_4, buffer_5)) {
                build_oriented_box(job_entity, buffer_4, buffer_5, *(double *)normalize_vector4_13.m128_u64,
                                   *(double *)normalize_vector4_12.m128_u64);
                vector_47.m128_i32[0] = sweep_box_against_box(job_entity_2, job_entity);
                remote_body_slot_3 = remote_body_slot_7;
                build_oriented_box(job_entity, buffer_4, buffer_5, *(double *)vector_49.m128_u64, *(double *)vector_48.m128_u64);
                if (vector_47.m128_f32[0] > 0.0) {
                    sweep_box_against_box_2 = sweep_box_against_box(job_entity_2, job_entity);
                    if (vector_47.m128_f32[0] > (float)(sweep_box_against_box_2 + 0.050000001)) {
                        wide_3 = *((uint128 *)remote_body_slot_3 + 5);
                        vector_14.m128_i32[0] = -1073741824;
                        vector_14.m128_i32[1] = -1073741824;
                        vector_14.m128_i32[2] = -1073741824;
                        vector_14.m128_i32[3] = -1073741824;
                        vector_15 = v_pmovsxbd((Vec128)0x3020100u);
                        vector_16 = vector_49;
                        normalize_vector4_6 = normalize_vector4_13;
                        value_19 = 0;
                        normalize_vector4_11.m128_u64[0] = *((uint64 *)remote_body_slot_3 + 10);
                        normalize_vector4_11.m128_i32[2] = DWORD2(wide_3);
                        vector_17 = *((Vec128 *)remote_body_slot_3 + 4);
                        while (value_19 != 3) {
                            vector_36 = vector_17;
                            normalize_vector4_9 = normalize_vector4_6;
                            value_20 = value_19 & 3;
                            vector_18 = (Vec128)normalize_vector4_9.m128_u32[value_20];
                            vector_35 = vector_16;
                            vector_18.m128_f32[0] = (float)(vector_18.m128_f32[0] - vector_35.m128_f32[value_20]) +
                                                    (float)(vector_18.m128_f32[0] - vector_35.m128_f32[value_20]);
                            vector_19 = (Vec128)0x40000000u;
                            vector_19.m128_i32[0] = minf(2.0, vector_18.m128_f32[0]);
                            vector_18.m128_f32[0] = v_blendvps(vector_19, vector_14, v_cmpltss(vector_18, (Vec128)0xC0000000)).m128_f32[0] +
                                                    vector_36.m128_f32[value_20];
                            vector_19.m128_i32[0] = value_19;
                            vector_19.m128_i32[1] = value_19;
                            vector_19.m128_i32[2] = value_19;
                            vector_19.m128_i32[3] = value_19;
                            *((uint32 *)&buffer_2[-2] + value_19) = vector_18.m128_i32[0];
                            vector_18.m128_i32[1] = vector_18.m128_i32[0];
                            vector_18.m128_i32[2] = vector_18.m128_i32[0];
                            vector_18.m128_i32[3] = vector_18.m128_i32[0];
                            ++value_19;
                            vector_17 = v_blendvps(vector_17, vector_18, (Vec128)v_pcmpeqd((Vec128)vector_19, vector_15));
                        }
                        *((Vec128 *)remote_body_slot_3 + 4) = vector_17;
                        tracked_entity_slot = (int128 *)vector_46.m128_u64[0];
                        call_native_with_position(NATIVE_SET_ENTITY_VELOCITY, (int128 *)vector_46.m128_u64[0], 4, (int64 *)&wide_15, 0, 0);
                        call_native_with_position(NATIVE_SET_ENTITY_ANGULAR_VELOCITY, tracked_entity_slot, 4,
                                                  (int64 *)&normalize_vector4_11, 0, 0);
                        value_36 = vector_50.m128_u64[0];
                        *((Vec128 *)remote_body_slot_3 + 2) = vector_49;
                        *((Vec128 *)remote_body_slot_3 + 3) = vector_48;
                        *((uint32 *)remote_body_slot_3 + 34) = (AT(uint32, value_36, 8) == 0) + AT(uint32, value_36, 8);
                        *((uint128 *)remote_body_slot_3 + 6) = 0u;
                        *((uint128 *)remote_body_slot_3 + 7) = 0u;
                        *((uint32 *)remote_body_slot_3 + 32) = 1;
                        value_1 = 1;
                        goto LABEL_80;
                    }
                }
            }
        }
    }
    vector_50 = v_subps(normalize_vector4_13, vector_49);
    dot_product_4d_3 = dot_product_4d(*(double *)vector_50.m128_u64, *(double *)vector_50.m128_u64);
    if (dot_product_4d_3 > 400.0) {
        *(uint64 *)remote_body_slot_3 = 0;
    LABEL_79:
        *(float *)&value_1 = 0.0;
        goto LABEL_80;
    }
    vector_47.m128_f32[0] = dot_product_4d_3;
    vector_20.m128_u64[1] = normalize_vector4_12.m128_u64[1];
    *(double *)vector_20.m128_u64 =
        multiply_quaternions(*(double *)normalize_vector4_12.m128_u64, *(double *)v_mulps(vector_48, (Vec128)block_240d20).m128_u64);
    if (v_shufps(vector_20, vector_20, 255).m128_f32[0] < 0.0) {
        LOW32(wide_4) = 0x80000000;
        DWORD1(wide_4) = 0x80000000;
        DWORD2(wide_4) = 0x80000000;
        HIGH32(wide_4) = 0x80000000;
        *(uint128 *)&vector_20 ^= wide_4;
    }
    vector_21 = 0u;
    value_21 = value_1 ^ 1;
    vector_49 = v_blendps(vector_20, (Vec128)0, 8);
    vector_48.m128_i32[0] = maxf(amount_22, 0.0099999998);
    clamp_vector_length_2 = 0u;
    if (((vector_47.m128_f32[0] < 0.25) & ((uint8)value_1 ^ 1) & clamp_vector_length_5.m128_i8[0]) == 1) {
        remote_body_slot_4 = (Vec128 *)remote_body_slot_7;
        vector_22.m128_f32[0] = 0.40000001 / vector_48.m128_f32[0];
        vector_22.m128_f32[1] = 0.40000001 / vector_48.m128_f32[0];
        vector_22.m128_f32[2] = 0.40000001 / vector_48.m128_f32[0];
        vector_22.m128_f32[3] = 0.40000001 / vector_48.m128_f32[0];
        clamp_vector_length_5 = clamp_vector_length(v_fmadd213ps(vector_22, vector_50, *((Vec128 *)remote_body_slot_7 + 6)), 3.0);
        vector_23.m128_f32[0] = 0.80000001 / vector_48.m128_f32[0];
        vector_23.m128_f32[1] = 0.80000001 / vector_48.m128_f32[0];
        vector_23.m128_f32[2] = 0.80000001 / vector_48.m128_f32[0];
        vector_23.m128_f32[3] = 0.80000001 / vector_48.m128_f32[0];
        clamp_vector_length_2 = clamp_vector_length(v_fmadd213ps(vector_23, vector_49, remote_body_slot_4[7]), 4.0);
        vector_21 = clamp_vector_length_5;
    }
    remote_body_slot_5 = (Vec128 *)remote_body_slot_7;
    *((Vec128 *)remote_body_slot_7 + 6) = vector_21;
    remote_body_slot_5[7] = clamp_vector_length_2;
    ped_task_list = copy_ped_task_list(arg_3, &wide_15);
    normalize_vector4_7 = normalize_vector4_13;
    vector_24 = vector_50;
    vector_25 = vector_49;
    value_22 = 0;
    value_23 = 0;
    while ((ped_task_list & ~(ped_task_list >> 31)) != value_22)
        value_23 -= (*(uint32 *)(*(uint64 *)&buffer_2[value_22++ - 2] + 160LL) == 0) - 1;
    amount_22 = *(float *)&value_1;
    if (ped_task_list && value_23 == ped_task_list)
        *((uint32 *)remote_body_slot_7 + 26) = 0;
    value_24 = 1;
    if (dot_product_4d_6 <= 225.0) {
        amount_5 = vector_47.m128_f32[0];
    } else {
        vector_26 = (Vec128)LOW32(amount_21);
        vector_27 = (Vec128)0x3CA3D70Au;
        vector_26.m128_f32[0] = amount_21 * 0.00050000002;
        vector_27.m128_f32[0] = minf(0.02, amount_21 * 0.00050000002) + 0.0020000001;
        vector_28.m128_i32[0] = 990057071;
        vector_28.m128_i32[1] = 990057071;
        vector_28.m128_i32[2] = 990057071;
        vector_28.m128_i32[3] = 990057071;
        vector_26.m128_f32[0] = v_blendvps(vector_27, vector_28, v_cmpltss(vector_26, (Vec128)0)).m128_f32[0];
        value_25 = (float)(vector_26.m128_f32[0] * vector_26.m128_f32[0]) <= vector_47.m128_f32[0];
        amount_5 = vector_47.m128_f32[0];
        if (!value_25) {
            clamp_vector_length_5.m128_f32[0] = (float)((float)(amount_21 * 0.000099999997) + 0.00089999998) * 0.5;
            dot_product_4d_4 = dot_product_4d(*(double *)vector_25.m128_u64, *(double *)vector_25.m128_u64);
            vector_25 = vector_49;
            vector_24 = vector_50;
            normalize_vector4_7 = normalize_vector4_13;
            value_3 = (float)(clamp_vector_length_5.m128_f32[0] * clamp_vector_length_5.m128_f32[0]) < dot_product_4d_4;
            value_26 = (float)(clamp_vector_length_5.m128_f32[0] * clamp_vector_length_5.m128_f32[0]) == dot_product_4d_4;
            amount_5 = vector_47.m128_f32[0];
            value_24 = LOW8(amount_22) | (value_3 || value_26);
        }
    }
    if ((amount_5 > 0.0000040000004) | value_21 ||
        (dot_product_4d_5 = dot_product_4d(*(double *)vector_25.m128_u64, *(double *)vector_25.m128_u64), vector_25 = vector_49,
         vector_24 = vector_50, normalize_vector4_7 = normalize_vector4_13, dot_product_4d_5 > 0.00000020249999)) {
        amount_6 = 0.0;
        normalize_vector4_11 = normalize_vector4_12;
        if (!value_24)
            amount_6 = 1.0 / vector_48.m128_f32[0];
        wide_5 = *((uint128 *)remote_body_slot_7 + 4);
        wide_6 = *((uint128 *)remote_body_slot_7 + 5);
        wide_7 = *((uint128 *)remote_body_slot_7 + 6);
        wide_8 = *((uint128 *)remote_body_slot_7 + 7);
        for (j = 0; j != 3; ++j) {
            wide_13 = wide_5;
            amount_7 = *(float *)((char *)&wide_13 + ((4 * (uint8)j) & 0xC));
            wide_12 = wide_7;
            amount_8 = amount_7 + *(float *)((char *)&wide_12 + ((4 * (uint8)j) & 0xC));
            vector_38 = vector_24;
            amount_9 = (float)(amount_6 * *(float *)((char *)vector_38.m128_f32 + ((4 * (uint8)j) & 0xC))) + amount_8;
            *((float *)&wide_17 + j) = amount_9;
            wide_11 = wide_6;
            amount_10 = *(float *)((char *)&wide_11 + ((4 * (uint8)j) & 0xC));
            wide_10 = wide_8;
            amount_11 = amount_10 + *(float *)((char *)&wide_10 + ((4 * (uint8)j) & 0xC));
            vector_37 = vector_25;
            *((float *)&text + j) =
                (float)((float)(amount_6 + amount_6) * *(float *)((char *)vector_37.m128_f32 + ((4 * (uint8)j) & 0xC))) + amount_11;
            normalize_vector4_10 = normalize_vector4_7;
            *(float *)&buffer_5[4 * j - 4] = (float)(amount_9 * (float)((*(uint64 *)GAME_EB9961C) * -0.0)) +
                                             *(float *)((char *)normalize_vector4_10.m128_f32 + ((4 * (uint8)j) & 0xC));
        }
        vector_50.m128_f32[0] = amount_6;
        build_world_matrix((uint128 *)arg_3, (float *)&text_2, (uint64 *)&normalize_vector4_11, &wide_15);
        pointer_2 = 0;
        if (vector_50.m128_f32[0] <= 0.0)
            pointer_2 = &wide_15;
        apply_vehicle_transform_and_speed(arg_3, (int128 *)vector_46.m128_u64[0], pointer_2, (int64 *)&wide_17, &text);
    }
    if ((value_38 & 0x80u) != 0LL) {
        ped_task_list_2 = copy_ped_task_list(arg_3, &wide_15);
        if (ped_task_list_2 == LOW8(buffer_1[0])) {
            vector_29.m128_i32[0] = 0x7FFFFFFF;
            vector_29.m128_i32[1] = 0x7FFFFFFF;
            vector_29.m128_i32[2] = 0x7FFFFFFF;
            vector_29.m128_i32[3] = 0x7FFFFFFF;
            value_27 = 0;
            value_28 = ped_task_list_2 & (uint32) ~(ped_task_list_2 >> 31);
            clamp_vector_length_5 = vector_29;
            while (value_28 != value_27) {
                amount_12 = buffer_2[value_27 - 2];
                value_29 = *(uint64 *)(*(uint64 *)&amount_12 + 4488LL);
                if ((uint32)is_valid_pointer(value_29)) {
                    sanitize_float_2 = sanitize_float(value_29 + 20);
                    amount_13 = *((float *)&buffer_1[2] + value_27);
                    if (*(float *)&sanitize_float_2 != amount_13) {
                        AT(uint32, value_29, 24) = AT(uint32, value_29, 20);
                        AT(float, value_29, 20) = amount_13;
                    }
                }
                pointer_3 = (float *)(*(uint64 *)&amount_12 + 4736LL);
                sanitize_float_3 = sanitize_float(pointer_3);
                wide_9 = *((uint32 *)&buffer_1[4] + value_27 + 2);
                vector_50.m128_i32[0] = LOW32(sanitize_float_3);
                amount_14 = *(float *)&wide_9 - *(float *)&sanitize_float_3;
                wrap_angle_delta(*(float *)&wide_9 - *(float *)&sanitize_float_3);
                if (amount_21 < 3.0 && AS_FLOAT(LOW32(amount_14) & clamp_vector_length_5.m128_i32[0]) > 0.02) {
                    amount_15 = (float)(amount_14 * 0.30000001) + vector_50.m128_f32[0];
                    wrap_angle_delta(amount_15);
                    *pointer_3 = amount_15;
                }
                ++value_27;
            }
        }
        ped_weapon_object = get_ped_weapon_object(arg_3, (int *)&normalize_vector4_11);
        value_30 = normalize_vector4_11.m128_i32[0];
        ped_weapon_object_2 = ped_weapon_object;
        value_31 = 0;
        vector_50.m128_i32[0] = buffer_1[1];
        while (ped_weapon_object_2 && value_31 < value_30) {
            sanitize_float_4 = sanitize_float(ped_weapon_object_2 + 112);
            amount_16 = *(float *)&sanitize_float_4 * vector_50.m128_f32[0];
            if (amount_16 > 0.0)
                AT(float, ped_weapon_object_2, 52) = amount_16;
            ++value_31;
            ped_weapon_object_2 += 288;
        }
        is_ped_motion_state_kind_2 = is_ped_motion_state_kind(arg_3);
        ped_motion_component = get_ped_motion_component_13bc89(arg_3);
        value_32 = value_38;
        if (ped_motion_component) {
            for (k = 0; k != 3; ++k) {
                value_33 = online_players_data_272ee0[3 * (is_ped_motion_state_kind_2 ^ 1u) + k];
                if (!value_33)
                    break;
                if (read_motion_parameter(ped_motion_component, value_33, &wide_17)) {
                    amount_17 = *((float *)&buffer_1[1] + k + 1);
                    if (*(float *)&wide_17 != amount_17)
                        set_vehicle_named_parameter(ped_motion_component, value_33, amount_17);
                }
            }
            value_32 = BYTE1(buffer_1[0]);
        }
        value_2 = value_37;
        if ((value_32 & 8) != 0) {
            entity_network_id = LOW16(buffer_1[7]);
            usable_network_entity = get_usable_network_entity(LOW16(buffer_1[7]));
            if (usable_network_entity) {
                usable_network_entity_2 = usable_network_entity;
                if (usable_network_entity != *(uint64 *)remote_body_slot_7 && usable_network_entity != *(uint64 *)ymmword_2E6340.m256_f32) {
                    vector_50 = (Vec128)buffer_1[8];
                    if ((!(uint32)is_network_id_current(entity_network_id) || !is_vehicle_occupied(usable_network_entity_2, 1)) &&
                        is_automobile_entity((int64 *)usable_network_entity_2) &&
                        dot_product_4d(*(double *)vector_50.m128_u64, *(double *)vector_50.m128_u64) <= 1600.0) {
                        remote_body_slot_6 = (Vec128 *)remote_body_slot_7;
                        clamp_vector_length_5 = *((Vec128 *)remote_body_slot_7 + 2);
                        vector_49 = *((Vec128 *)remote_body_slot_7 + 3);
                        vector_30.m128_u64[1] = vector_49.m128_u64[1];
                        *(double *)vector_30.m128_u64 =
                            rotate_vector_by_quaternion(*(double *)vector_49.m128_u64, *(double *)vector_50.m128_u64);
                        vector_50 = v_addps(vector_30, clamp_vector_length_5);
                        vector_30.m128_u64[1] = vector_49.m128_u64[1];
                        *(double *)vector_30.m128_u64 = multiply_quaternions(*(double *)vector_49.m128_u64, *(double *)&buffer_1[9]);
                        normalize_vector4_13 = normalize_vector4(vector_30);
                        *(uint64 *)&amount_18 = v_subps(vector_50, clamp_vector_length_5).m128_u64[0];
                        vector_49 = remote_body_slot_6[4];
                        clamp_vector_length_5 = remote_body_slot_6[5];
                        value_34 = clamp_vector_length_5.m128_u64[1];
                        *(double *)vector_31.m128_u64 = cross_product(*(double *)clamp_vector_length_5.m128_u64, amount_18);
                        vector_46 = vector_31;
                        get_entity_rotation_quaternion((double *)(usable_network_entity_2 + 64));
                        vector_48 = vector_31;
                        vector_31.m128_u64[1] = vector_49.m128_u64[1];
                        if (dot_product_4d(*(double *)vector_49.m128_u64, *(double *)vector_49.m128_u64) != 0.0 ||
                            (*(double *)vector_31.m128_u64 = get_entity_position(usable_network_entity_2 + 64),
                             *(uint64 *)&normalize_vector4_8 = v_subps(vector_50, vector_31).m128_u64[0],
                             dot_product_4d(normalize_vector4_8, normalize_vector4_8) >= 0.0000040000004) ||
                            AS_FLOAT(AS_UINT32(dot_product_4d(*(double *)vector_48.m128_u64, *(double *)normalize_vector4_13.m128_u64)) &
                                     0x7FFFFFFF) <= 0.99999982) {
                            vector_32 = vector_50;
                            vector_33 = vector_49;
                            clamp_vector_length_3 = clamp_vector_length_5;
                            vector_34 = vector_46;
                            value_35 = 0;
                            normalize_vector4_11 = normalize_vector4_13;
                            while (value_35 != 3) {
                                vector_41 = vector_32;
                                buffer_3[value_35] = *(float *)((char *)vector_41.m128_f32 + ((4 * (uint8)value_35) & 0xC));
                                vector_40 = vector_33;
                                amount_19 = *(float *)((char *)vector_40.m128_f32 + ((4 * (uint8)value_35) & 0xC));
                                vector_39 = vector_34;
                                *((float *)&text + value_35) =
                                    amount_19 + *(float *)((char *)vector_39.m128_f32 + ((4 * (uint8)value_35) & 0xC));
                                clamp_vector_length_4 = clamp_vector_length_3;
                                *(uint32 *)&buffer_5[4 * value_35 - 4] =
                                    *(int32 *)((char *)clamp_vector_length_4.m128_i32 + ((4 * (uint8)value_35) & 0xC));
                                ++value_35;
                            }
                            get_entity_script_handle(usable_network_entity_2, &wide_17);
                            build_world_matrix((uint128 *)usable_network_entity_2, buffer_3, (uint64 *)&normalize_vector4_11, &wide_15);
                            apply_vehicle_transform_and_speed(usable_network_entity_2, &wide_17, &wide_15, &text, &text_2);
                        }
                    }
                }
            }
        }
    }
    value_1 = LOW8(amount_22) + 1;
    *((float *)remote_body_slot_7 + 32) = *(float *)&value_1;
LABEL_80:
    online_current_step_name = "body: car";
    find_remote_body_slot(value_2, 0);
    return value_1;
}
#endif

// Finds, or creates, the 320-byte record of a player id.
char *find_remote_body_slot(char arg_1, int arg_2) {
    uint64 i;
    char value_1;
    int64 value_2;
    char *result;
    char *text_1;
    char *text_2;
    char *text_3;

    result = (char *)&remote_vehicle_records;
    text_1 = 0;
    for (i = 0; arg_1 && i <= 0x1F; ++i) {
        value_1 = result[12];
        if (value_1 == arg_1)
            return result;
        text_2 = text_1;
        if (!value_1)
            text_2 = result;
        if (!text_1)
            text_1 = text_2;
        result += 320;
    }
    if (arg_2 && text_1) {
        value_2 = 80;
        text_3 = text_1;
        while (value_2) {
            *(uint32 *)text_3 = 0;
            text_3 += 4;
            --value_2;
        }
        text_1[12] = arg_1;
    }
    result = 0;
    if (arg_2)
        return text_1;
    return result;
}

// Spreads per-player work over every fourth frame.
int64 is_player_turn_this_frame(char arg_1) {
    return (((uint8)online_update_counter + arg_1) & 3) == 0;
}

// Looks up a player's color and name, using a number when there is no name.
int64 fill_player_tag_info(int64 arg_1, uint8 *pointer_1) {
    int64 value_1, value_2, result;
    uint64 i;

    value_1 = 36;
    for (i = 0;; ++i) {
        value_2 = AT(uint64, arg_1, 160);
        if (!value_2 || i >= 0x40)
            break;
        if (*(uint8 *)(value_2 + value_1 - 20) == *pointer_1) {
            copy_name_capped((int64)(pointer_1 + 64), value_2 + value_1);
            *((uint32 *)pointer_1 + 2) =
                (*(uint8 *)(value_2 + value_1 - 15) << 16) | (*(uint8 *)(value_2 + value_1 - 14) << 8) | *(uint8 *)(value_2 + value_1 - 13);
        }
        value_1 += 48;
    }
    result = (int64)(pointer_1 + 64);
    if (!pointer_1[64]) {
        pointer_1[64] = 35;
        return (int64)write_number_text(pointer_1 + 65, *pointer_1);
    }
    return result;
}

// Returns a matching player's position and two status bytes.
int64 get_player_marker_data(int64 arg_1, int64 text, uint32 *pointer_1, uint32 *pointer_2) {
    int64 remote_player_record, remote_player_record_2;
    uint32 value_1;

    remote_player_record = find_remote_player_record(arg_1);
    value_1 = 0;
    if (remote_player_record) {
        remote_player_record_2 = remote_player_record;
        if ((uint32)is_remote_body_valid(remote_player_record, AT(uint64, online_player_table, 12816))) {
            *pointer_1 = AT(uint8, remote_player_record_2, 266);
            *pointer_2 = AT(uint8, remote_player_record_2, 30);
            get_entity_coords_3d(AT(uint64, remote_player_record_2, 16), text);
            return 1;
        }
    }
    return value_1;
}

// Finds the slot of a player id, or a free one.
int64 find_player_slot_index(char arg_1) {
    int value_1;
    int64 result;
    uint8 *pointer_1;

    pointer_1 = (uint8 *)(online_blip_records + 82);
    value_1 = -1;
    for (result = 0; result != 32; ++result) {
        if (*pointer_1) {
            if (*(pointer_1 - 2) == arg_1)
                return result;
        } else if (value_1 < 0) {
            value_1 = result;
        }
        pointer_1 += 12;
    }
    return value_1 & (uint32) ~(value_1 >> 31);
}

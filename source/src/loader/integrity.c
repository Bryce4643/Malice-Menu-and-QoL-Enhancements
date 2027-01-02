// ============================================================================
//  Integrity
//  Hashes and Ed25519 signature checks, the seal of the carried menu and the
//  AirPlay crypto self test.
//
//  In this file:
//    Menu Seal                                    3
//    SHA 256                                      7
//    SHA 512                                      2
//    Signature Checks                             9
//    Built Again For Game 1.003.001               6
// ============================================================================

#include "functions.h"

// ============================================================================
//  Menu Seal
// ============================================================================

extern Vec256 ymmword_AEBBA0;

// Probably: builds 32 bytes by XORing built in constants into the output.
// LEOSTRIP: removed (anti-tamper: hidden public key).
void decode_hidden_32_bytes(uint128 *pointer_1) {
}

// Finds the seal section in the carried menu image and copies out its checked record.
// LEOSTRIP: removed (anti-tamper: menu seal (E-31)).
int64 read_menu_seal_record(uint32 *pointer_1) {
    return 0;
}

// Probably: checks the menu image's section count and stored values against the seal.
// LEOSTRIP: removed (anti-tamper: menu seal (E-31)).
int64 verify_menu_seal_record(int64 arg_1, int64 arg_2) {
    return 0;
}

// ============================================================================
//  SHA 256
// ============================================================================

// Hashes a buffer with SHA-256 in one call.
int64 compute_sha256(int64 arg_1, int64 arg_2, int64 arg_3) {
    int64 value_1;
    Vec256 vector_1;
    int value_2;

    value_1 = 0;
    value_2 = 0;
    vector_1 = block_ae98e0;
    update_sha256(&value_1, arg_1, arg_2);
    return ((int64 (*)())finish_sha256)(&value_1, arg_3, -1.56712498683446e-22);
}

// Feeds more data into a running SHA-256 hash.
int64 update_sha256(void *pointer_1, int64 arg_1, int64 arg_2) {
    int64 result, value_3, i, value_16;
    uint64 value_1, value_2, value_15, value_17;
    Vec128 vector_1, vector_2, vector_7, vector_8, vector_13, vector_14, vector_15;
    Vec256 vector_3, vector_4, vector_5, vector_6, vector_9, vector_10, vector_11, vector_12;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9;
    int32 value_4, value_5, value_6, value_7, value_8, value_9, value_10, value_11, value_12, value_13;
    int value_14;
    char *text_1;
    uint128 buffer_1[16];
    uint32 buffer_2[2];

    *(uint64 *)pointer_1 += arg_2;
    if (arg_2) {
        LOW32(result) = *((uint32 *)pointer_1 + 26);
        value_1 = arg_2;
        text_1 = (char *)pointer_1 + 40;
        do {
            value_2 = (uint32)(64 - result);
            if (value_1 < value_2)
                value_2 = value_1;
            memcpy(&text_1[(uint32)result], (void *)arg_1, value_2);
            result = (uint32)(value_2 + *((uint32 *)pointer_1 + 26));
            *((uint32 *)pointer_1 + 26) = result;
            if ((uint32)result == 64) {
                vector_1 = *(Vec128 *)((char *)pointer_1 + 40);
                vector_2 = *(Vec128 *)((char *)pointer_1 + 56);
                value_3 = 16;
                value_17 = value_2;
                value_16 = arg_1;
                value_15 = value_1;
                vector_3 = v256_pmovzxbd(v_punpckldq(v_pshufb(vector_1, (Vec128)0xF0B0703u), v_pshufb(vector_2, (Vec128)0xF0B0703u)));
                vector_4 = v256_pslld(
                    v256_pmovzxbd(v_punpckldq(v_pshufb(vector_1, (Vec128)0xD090501u), v_pshufb(vector_2, (Vec128)0xD090501u))), 16);
                vector_5 = v256_pslld(*(Vec256 *)((char *)pointer_1 + 40), 24);
                *(uint64 *)&wide_1 = vector_4.m256i_i64[0] | vector_5.m256i_i64[0];
                *((uint64 *)&wide_1 + 1) = vector_4.m256i_i64[1] | vector_5.m256i_i64[1];
                *(uint64 *)&wide_2 = vector_4.m256i_i64[2] | vector_5.m256i_i64[2];
                *((uint64 *)&wide_2 + 1) = vector_4.m256i_i64[3] | vector_5.m256i_i64[3];
                *(uint128 *)vector_5.m256i_i8 = wide_1;
                *(uint128 *)&vector_5.m256i_u64[2] = wide_2;
                vector_6 = v256_pslld(
                    v256_pmovzxbd(v_punpckldq(v_pshufb(vector_1, (Vec128)0xE0A0602u), v_pshufb(vector_2, (Vec128)0xE0A0602u))), 8);
                *(uint64 *)&wide_3 = vector_6.m256i_i64[0] | vector_3.m256i_i64[0];
                *((uint64 *)&wide_3 + 1) = vector_6.m256i_i64[1] | vector_3.m256i_i64[1];
                *(uint64 *)&wide_4 = vector_6.m256i_i64[2] | vector_3.m256i_i64[2];
                *((uint64 *)&wide_4 + 1) = vector_6.m256i_i64[3] | vector_3.m256i_i64[3];
                *(uint128 *)vector_3.m256i_i8 = wide_3;
                *(uint128 *)&vector_3.m256i_u64[2] = wide_4;
                buffer_1[0] = JOIN128(vector_5.m256i_u64[1], wide_1) | JOIN128(vector_3.m256i_u64[1], wide_3);
                buffer_1[1] = JOIN128(vector_5.m256i_u64[3], wide_2) | JOIN128(vector_3.m256i_u64[3], wide_4);
                vector_7 = *(Vec128 *)((char *)pointer_1 + 72);
                vector_8 = *(Vec128 *)((char *)pointer_1 + 88);
                *(Vec128 *)vector_5.m256i_i8 = vector_7;
                *(Vec128 *)&vector_5.m256i_u64[2] = vector_8;
                vector_9 = v256_pmovzxbd(v_punpckldq(v_pshufb(vector_7, (Vec128)0xF0B0703u), v_pshufb(vector_8, (Vec128)0xF0B0703u)));
                vector_10 = v256_pslld(
                    v256_pmovzxbd(v_punpckldq(v_pshufb(vector_7, (Vec128)0xD090501u), v_pshufb(vector_8, (Vec128)0xD090501u))), 16);
                vector_11 = v256_pslld(
                    v256_pmovzxbd(v_punpckldq(v_pshufb(vector_7, (Vec128)0xE0A0602u), v_pshufb(vector_8, (Vec128)0xE0A0602u))), 8);
                *(uint64 *)&wide_5 = vector_11.m256i_i64[0] | vector_9.m256i_i64[0];
                *((uint64 *)&wide_5 + 1) = vector_11.m256i_i64[1] | vector_9.m256i_i64[1];
                *(uint64 *)&wide_6 = vector_11.m256i_i64[2] | vector_9.m256i_i64[2];
                *((uint64 *)&wide_6 + 1) = vector_11.m256i_i64[3] | vector_9.m256i_i64[3];
                *(uint128 *)vector_9.m256i_i8 = wide_5;
                *(uint128 *)&vector_9.m256i_u64[2] = wide_6;
                vector_12 = v256_pslld(vector_5, 24);
                *(uint64 *)&wide_7 = vector_10.m256i_i64[0] | vector_12.m256i_i64[0];
                *((uint64 *)&wide_7 + 1) = vector_10.m256i_i64[1] | vector_12.m256i_i64[1];
                *(uint64 *)&wide_8 = vector_10.m256i_i64[2] | vector_12.m256i_i64[2];
                *((uint64 *)&wide_8 + 1) = vector_10.m256i_i64[3] | vector_12.m256i_i64[3];
                *(uint128 *)vector_12.m256i_i8 = wide_7;
                *(uint128 *)&vector_12.m256i_u64[2] = wide_8;
                *(uint64 *)&wide_9 = wide_7 | wide_5;
                *((uint64 *)&wide_9 + 1) = vector_12.m256i_i64[1] | vector_9.m256i_i64[1];
                buffer_1[2] = wide_9;
                buffer_1[3] = JOIN128(vector_12.m256i_u64[3], wide_8) | JOIN128(vector_9.m256i_u64[3], wide_6);
                do {
                    *((uint32 *)buffer_1 + value_3) =
                        (__ROR4__(buffer_2[value_3 - 82], 17) ^ __ROR4__(buffer_2[value_3 - 82], 19) ^ (buffer_2[value_3 - 82] >> 10)) +
                        buffer_2[value_3 - 87] + buffer_2[value_3 - 96] +
                        (__ROR4__(buffer_2[value_3 - 95], 7) ^ __ROR4__(buffer_2[value_3 - 95], 18) ^ (buffer_2[value_3 - 95] >> 3));
                    ++value_3;
                } while (value_3 != 64);
                vector_13 = *(Vec128 *)((char *)pointer_1 + 24);
                value_4 = *((uint32 *)pointer_1 + 2);
                value_5 = *((uint32 *)pointer_1 + 3);
                value_6 = *((uint32 *)pointer_1 + 4);
                value_7 = *((uint32 *)pointer_1 + 5);
                value_8 = *((uint32 *)pointer_1 + 6);
                value_9 = *((uint32 *)pointer_1 + 7);
                value_10 = *((uint32 *)pointer_1 + 8);
                value_11 = *((uint32 *)pointer_1 + 9);
                for (i = 0; i != 256; i += 4) {
                    value_12 = value_11;
                    value_11 = value_10;
                    value_10 = value_9;
                    value_9 = value_8;
                    value_13 = value_7;
                    value_7 = value_6;
                    value_6 = value_5;
                    value_5 = value_4;
                    value_14 = *(uint32 *)((char *)buffer_1 + i) + *(uint32 *)((char *)&integrity_data_b02950 + i) +
                               (__ROR4__(value_9, 6) ^ __ROR4__(value_9, 11) ^ __ROR4__(value_9, 25)) + value_12 +
                               (value_9 & value_10 | value_11 & ~value_9);
                    value_8 = value_14 + value_13;
                    value_4 = value_14 + (__ROR4__(value_4, 2) ^ __ROR4__(value_4, 13) ^ __ROR4__(value_4, 22)) +
                              (value_4 & (value_6 ^ value_7) ^ value_6 & value_7);
                }
                vector_14.m128i_i32[0] = value_4;
                value_1 = value_15;
                arg_1 = value_16;
                value_2 = value_17;
                vector_14.m128i_i32[1] = value_5;
                vector_14.m128i_i32[2] = value_6;
                vector_14.m128i_i32[3] = value_7;
                *(Vec128 *)((char *)pointer_1 + 8) = v_paddd(vector_14, *(Vec128 *)((char *)pointer_1 + 8));
                vector_15.m128i_i32[0] = value_8;
                result = 0;
                vector_15.m128i_i32[1] = value_9;
                vector_15.m128i_i32[2] = value_10;
                text_1 = (char *)pointer_1 + 40;
                vector_15.m128i_i32[3] = value_11;
                *(Vec128 *)((char *)pointer_1 + 24) = v_paddd(vector_15, vector_13);
                *((uint32 *)pointer_1 + 26) = 0;
            }
            arg_1 += value_2;
            value_1 -= value_2;
        } while (value_1);
    }
    return result;
}

// Pads the SHA-256 state and writes out the 32 byte digest.
int64 finish_sha256(int64 *pointer_1, uint8 *pointer_2) {
    int64 value_1, result;
    uint64 value_2;
    uint8 buffer_1[33];

    value_1 = *pointer_1;
    buffer_1[0] = 0x80;
    update_sha256(pointer_1, buffer_1, 1);
    buffer_1[0] = 0;
    while (*((uint32 *)pointer_1 + 26) != 56)
        update_sha256(pointer_1, buffer_1, 1);
    value_2 = swap_bytes64(8 * value_1);
    update_sha256(pointer_1, &value_2, 8);
    *pointer_2 = *((uint8 *)pointer_1 + 11);
    pointer_2[1] = *((uint8 *)pointer_1 + 10);
    pointer_2[2] = *((uint8 *)pointer_1 + 9);
    pointer_2[3] = *((uint8 *)pointer_1 + 8);
    pointer_2[4] = *((uint8 *)pointer_1 + 15);
    pointer_2[5] = *((uint8 *)pointer_1 + 14);
    pointer_2[6] = *((uint8 *)pointer_1 + 13);
    pointer_2[7] = *((uint8 *)pointer_1 + 12);
    pointer_2[8] = *((uint8 *)pointer_1 + 19);
    pointer_2[9] = *((uint8 *)pointer_1 + 18);
    pointer_2[10] = *((uint8 *)pointer_1 + 17);
    pointer_2[11] = *((uint8 *)pointer_1 + 16);
    pointer_2[12] = *((uint8 *)pointer_1 + 23);
    pointer_2[13] = *((uint8 *)pointer_1 + 22);
    pointer_2[14] = *((uint8 *)pointer_1 + 21);
    pointer_2[15] = *((uint8 *)pointer_1 + 20);
    pointer_2[16] = *((uint8 *)pointer_1 + 27);
    pointer_2[17] = *((uint8 *)pointer_1 + 26);
    pointer_2[18] = *((uint8 *)pointer_1 + 25);
    pointer_2[19] = *((uint8 *)pointer_1 + 24);
    pointer_2[20] = *((uint8 *)pointer_1 + 31);
    pointer_2[21] = *((uint8 *)pointer_1 + 30);
    pointer_2[22] = *((uint8 *)pointer_1 + 29);
    pointer_2[23] = *((uint8 *)pointer_1 + 28);
    pointer_2[24] = *((uint8 *)pointer_1 + 35);
    pointer_2[25] = *((uint8 *)pointer_1 + 34);
    pointer_2[26] = *((uint8 *)pointer_1 + 33);
    pointer_2[27] = *((uint8 *)pointer_1 + 32);
    pointer_2[28] = *((uint8 *)pointer_1 + 39);
    pointer_2[29] = *((uint8 *)pointer_1 + 38);
    pointer_2[30] = *((uint8 *)pointer_1 + 37);
    result = *((uint8 *)pointer_1 + 36);
    pointer_2[31] = result;
    return result;
}

// Probably: hashes a plugin related file and compares it with a given SHA-256.
int64 check_plugin_file_hash(int plugin_config_dir, const char *text, uint128 *pointer_1) {
    uint64 value_1;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9;
    Vec256 vector_10, vector_11, vector_12, vector_13, vector_14, vector_16;
    Vec256 vector_15, vector_17, vector_18;
    BOOL value_2;
    int openat_2, openat_3, fd;
    int128 wide_1, wide_2;
    int64 value_3, value_4, value_5, value_6, value_7, value_8, value_9, value_10, value_11, value_12, value_13, value_14, value_15,
        value_16;
    int64 value_17, value_18, value_19, value_20, value_21, value_22;
    uint64 buf[19];
    char buffer_1[16];
    uint128 *pointer_2;

    fd = plugin_config_dir;
    pointer_2 = pointer_1;
    value_1 = strlen(text);
    buf[0] = 0;
    LOW32(buf[13]) = 0;
    *(Vec256 *)&buf[1] = block_ae98e0;
    sha256_update(buf, text, value_1);
    ((int64 (*)())sha256_final)(buf, &vector_18, -1.56712498683446e-22);
    value_3 = LOW8(vector_18.m256_f32[4]);
    value_4 = BYTE1(vector_18.m256_f32[4]);
    value_5 = BYTE2(vector_18.m256_f32[4]);
    value_6 = HIGH8(vector_18.m256_f32[4]);
    value_7 = LOW8(vector_18.m256_f32[5]);
    value_8 = BYTE1(vector_18.m256_f32[5]);
    value_9 = BYTE2(vector_18.m256_f32[5]);
    value_10 = HIGH8(vector_18.m256_f32[5]);
    value_11 = LOW8(vector_18.m256_f32[6]);
    value_12 = BYTE1(vector_18.m256_f32[6]);
    value_13 = BYTE2(vector_18.m256_f32[6]);
    vector_1 = v_pinsrb(
        v_pinsrb(
            v_pinsrb(
                v_pinsrb(
                    v_pinsrb(
                        v_pinsrb(v_pinsrb(v_pinsrb(v_pinsrb(v_pinsrb((Vec128)(uint8)a0123456789abcd[LOW8(vector_18.m256_f32[4]) >> 4],
                                                                     (Vec128)(uint8)a0123456789abcd[BYTE1(vector_18.m256_f32[4]) >> 4], 1),
                                                            (Vec128)(uint8)a0123456789abcd[BYTE2(vector_18.m256_f32[4]) >> 4], 2),
                                                   (Vec128)(uint8)a0123456789abcd[HIGH8(vector_18.m256_f32[4]) >> 4], 3),
                                          (Vec128)(uint8)a0123456789abcd[LOW8(vector_18.m256_f32[5]) >> 4], 4),
                                 (Vec128)(uint8)a0123456789abcd[BYTE1(vector_18.m256_f32[5]) >> 4], 5),
                        (Vec128)(uint8)a0123456789abcd[BYTE2(vector_18.m256_f32[5]) >> 4], 6),
                    (Vec128)(uint8)a0123456789abcd[HIGH8(vector_18.m256_f32[5]) >> 4], 7),
                (Vec128)(uint8)a0123456789abcd[LOW8(vector_18.m256_f32[6]) >> 4], 8),
            (Vec128)(uint8)a0123456789abcd[BYTE1(vector_18.m256_f32[6]) >> 4], 9),
        (Vec128)(uint8)a0123456789abcd[BYTE2(vector_18.m256_f32[6]) >> 4], 10);
    value_14 = HIGH8(vector_18.m256_f32[6]);
    vector_2 = v_pinsrb(vector_1, (Vec128)(uint8)a0123456789abcd[HIGH8(vector_18.m256_f32[6]) >> 4], 11);
    value_15 = LOW8(vector_18.m256_f32[7]);
    vector_3 = v_pinsrb(vector_2, (Vec128)(uint8)a0123456789abcd[LOW8(vector_18.m256_f32[7]) >> 4], 12);
    value_16 = BYTE1(vector_18.m256_f32[7]);
    vector_4 = v_pinsrb(vector_3, (Vec128)(uint8)a0123456789abcd[BYTE1(vector_18.m256_f32[7]) >> 4], 13);
    value_17 = BYTE2(vector_18.m256_f32[7]);
    vector_5 = v_pinsrb(vector_4, (Vec128)(uint8)a0123456789abcd[BYTE2(vector_18.m256_f32[7]) >> 4], 14);
    value_18 = HIGH8(vector_18.m256_f32[7]);
    vector_6 = v_pinsrb(vector_5, (Vec128)(uint8)a0123456789abcd[HIGH8(vector_18.m256_f32[7]) >> 4], 15);
    value_19 = LOW8(vector_18.m256_f32[0]);
    vector_7 = (Vec128)(uint8)a0123456789abcd[LOW8(vector_18.m256_f32[0]) >> 4];
    value_20 = BYTE1(vector_18.m256_f32[0]);
    vector_8 = v_pinsrb(vector_7, (Vec128)(uint8)a0123456789abcd[BYTE1(vector_18.m256_f32[0]) >> 4], 1);
    value_21 = BYTE2(vector_18.m256_f32[0]);
    vector_9 = v_pinsrb(vector_8, (Vec128)(uint8)a0123456789abcd[BYTE2(vector_18.m256_f32[0]) >> 4], 2);
    value_22 = HIGH8(vector_18.m256_f32[0]);
    *(Vec128 *)vector_10.m256i_i8 = v_pinsrb(
        v_pinsrb(
            v_pinsrb(
                v_pinsrb(
                    v_pinsrb(
                        v_pinsrb(
                            v_pinsrb(
                                v_pinsrb(
                                    v_pinsrb(
                                        v_pinsrb(
                                            v_pinsrb(
                                                v_pinsrb(v_pinsrb(vector_9,
                                                                  (Vec128)(uint8)a0123456789abcd[HIGH8(vector_18.m256_f32[0]) >> 4], 3),
                                                         (Vec128)(uint8)a0123456789abcd[LOW8(vector_18.m256_f32[1]) >> 4], 4),
                                                (Vec128)(uint8)a0123456789abcd[BYTE1(vector_18.m256_f32[1]) >> 4], 5),
                                            (Vec128)(uint8)a0123456789abcd[BYTE2(vector_18.m256_f32[1]) >> 4], 6),
                                        (Vec128)(uint8)a0123456789abcd[HIGH8(vector_18.m256_f32[1]) >> 4], 7),
                                    (Vec128)(uint8)a0123456789abcd[LOW8(vector_18.m256_f32[2]) >> 4], 8),
                                (Vec128)(uint8)a0123456789abcd[BYTE1(vector_18.m256_f32[2]) >> 4], 9),
                            (Vec128)(uint8)a0123456789abcd[BYTE2(vector_18.m256_f32[2]) >> 4], 10),
                        (Vec128)(uint8)a0123456789abcd[HIGH8(vector_18.m256_f32[2]) >> 4], 11),
                    (Vec128)(uint8)a0123456789abcd[LOW8(vector_18.m256_f32[3]) >> 4], 12),
                (Vec128)(uint8)a0123456789abcd[BYTE1(vector_18.m256_f32[3]) >> 4], 13),
            (Vec128)(uint8)a0123456789abcd[BYTE2(vector_18.m256_f32[3]) >> 4], 14),
        (Vec128)(uint8)a0123456789abcd[HIGH8(vector_18.m256_f32[3]) >> 4], 15);
    *(Vec128 *)&vector_10.m256i_u64[2] = vector_6;
    *(Vec128 *)vector_11.m256i_i8 = v_pinsrb(
        v_pinsrb(
            v_pinsrb(
                v_pinsrb(
                    v_pinsrb(
                        v_pinsrb(
                            v_pinsrb(
                                v_pinsrb(
                                    v_pinsrb(
                                        v_pinsrb(
                                            v_pinsrb(
                                                v_pinsrb(
                                                    v_pinsrb(
                                                        v_pinsrb(
                                                            v_pinsrb((Vec128)(uint8)a0123456789abcd[LOW8(vector_18.m256_f32[0]) & 0xF],
                                                                     (Vec128)(uint8)a0123456789abcd[BYTE1(vector_18.m256_f32[0]) & 0xF], 1),
                                                            (Vec128)(uint8)a0123456789abcd[BYTE2(vector_18.m256_f32[0]) & 0xF], 2),
                                                        (Vec128)(uint8)a0123456789abcd[HIGH8(vector_18.m256_f32[0]) & 0xF], 3),
                                                    (Vec128)(uint8)a0123456789abcd[LOW8(vector_18.m256_f32[1]) & 0xF], 4),
                                                (Vec128)(uint8)a0123456789abcd[BYTE1(vector_18.m256_f32[1]) & 0xF], 5),
                                            (Vec128)(uint8)a0123456789abcd[BYTE2(vector_18.m256_f32[1]) & 0xF], 6),
                                        (Vec128)(uint8)a0123456789abcd[HIGH8(vector_18.m256_f32[1]) & 0xF], 7),
                                    (Vec128)(uint8)a0123456789abcd[LOW8(vector_18.m256_f32[2]) & 0xF], 8),
                                (Vec128)(uint8)a0123456789abcd[BYTE1(vector_18.m256_f32[2]) & 0xF], 9),
                            (Vec128)(uint8)a0123456789abcd[BYTE2(vector_18.m256_f32[2]) & 0xF], 10),
                        (Vec128)(uint8)a0123456789abcd[HIGH8(vector_18.m256_f32[2]) & 0xF], 11),
                    (Vec128)(uint8)a0123456789abcd[LOW8(vector_18.m256_f32[3]) & 0xF], 12),
                (Vec128)(uint8)a0123456789abcd[BYTE1(vector_18.m256_f32[3]) & 0xF], 13),
            (Vec128)(uint8)a0123456789abcd[BYTE2(vector_18.m256_f32[3]) & 0xF], 14),
        (Vec128)(uint8)a0123456789abcd[HIGH8(vector_18.m256_f32[3]) & 0xF], 15);
    *(Vec128 *)&vector_11.m256i_u64[2] = v_pinsrb(
        v_pinsrb(
            v_pinsrb(
                v_pinsrb(
                    v_pinsrb(
                        v_pinsrb(
                            v_pinsrb(
                                v_pinsrb(
                                    v_pinsrb(
                                        v_pinsrb(
                                            v_pinsrb(
                                                v_pinsrb(
                                                    v_pinsrb(
                                                        v_pinsrb(
                                                            v_pinsrb((Vec128)(uint8)a0123456789abcd[LOW8(vector_18.m256_f32[4]) & 0xF],
                                                                     (Vec128)(uint8)a0123456789abcd[BYTE1(vector_18.m256_f32[4]) & 0xF], 1),
                                                            (Vec128)(uint8)a0123456789abcd[BYTE2(vector_18.m256_f32[4]) & 0xF], 2),
                                                        (Vec128)(uint8)a0123456789abcd[HIGH8(vector_18.m256_f32[4]) & 0xF], 3),
                                                    (Vec128)(uint8)a0123456789abcd[LOW8(vector_18.m256_f32[5]) & 0xF], 4),
                                                (Vec128)(uint8)a0123456789abcd[BYTE1(vector_18.m256_f32[5]) & 0xF], 5),
                                            (Vec128)(uint8)a0123456789abcd[BYTE2(vector_18.m256_f32[5]) & 0xF], 6),
                                        (Vec128)(uint8)a0123456789abcd[HIGH8(vector_18.m256_f32[5]) & 0xF], 7),
                                    (Vec128)(uint8)a0123456789abcd[LOW8(vector_18.m256_f32[6]) & 0xF], 8),
                                (Vec128)(uint8)a0123456789abcd[BYTE1(vector_18.m256_f32[6]) & 0xF], 9),
                            (Vec128)(uint8)a0123456789abcd[BYTE2(vector_18.m256_f32[6]) & 0xF], 10),
                        (Vec128)(uint8)a0123456789abcd[HIGH8(vector_18.m256_f32[6]) & 0xF], 11),
                    (Vec128)(uint8)a0123456789abcd[LOW8(vector_18.m256_f32[7]) & 0xF], 12),
                (Vec128)(uint8)a0123456789abcd[BYTE1(vector_18.m256_f32[7]) & 0xF], 13),
            (Vec128)(uint8)a0123456789abcd[BYTE2(vector_18.m256_f32[7]) & 0xF], 14),
        (Vec128)(uint8)a0123456789abcd[HIGH8(vector_18.m256_f32[7]) & 0xF], 15);
    vector_12 = v256_punpckhbw(vector_10, vector_11);
    vector_13 = v256_punpcklbw(vector_10, vector_11);
    vector_14 = v256_perm2i128(vector_13, vector_12, 32);
    vector_15 = (Vec256)v256_perm2i128(vector_13, vector_12, 49);
    vector_17 = vector_15;
    *(Vec256 *)&buf[15] = vector_14;
    strcpy(buffer_1, ".allow");
    if (fd < 0) {
        return 0;
    } else {
        value_2 = 0;
        openat_2 = openat((uint32)fd, &buf[15], 260, *(double *)vector_15.m256_f32, *(double *)vector_14.m256i_i64);
        if (openat_2 >= 0) {
            openat_3 = openat_2;
            value_2 = 0;
            if (!fstat(openat_2, buf) && LOW_INT16(buf[1]) <= -28673 && buf[9] == 32 && read(openat_3, &vector_18, 0x20u) == 32) {
                if (pointer_2) {
                    wide_1 = *(uint128 *)vector_18.m256_f32;
                    wide_2 = *(uint128 *)&vector_18.m256_f32[4];
                    *(uint128 *)vector_16.m256i_i8 = JOIN128(*((uint64 *)&wide_1 + 1), *(uint64 *)vector_18.m256_f32) ^ *pointer_2;
                    *(uint128 *)&vector_16.m256i_u64[2] =
                        JOIN128(*((uint64 *)&wide_2 + 1), *(uint64 *)&vector_18.m256_f32[4]) ^ pointer_2[1];
                    value_2 = v256_ptestz(vector_16, vector_16) != 0;
                } else {
                    value_2 = 1;
                }
            }
            close(openat_3);
        }
    }
    return value_2;
}

// Computes the SHA-256 of one buffer.
int64 sha256_hash(int64 text, int64 arg_1, int64 arg_2) {
    int64 value_1;
    Vec256 vector_1;
    int value_2;

    value_1 = 0;
    value_2 = 0;
    vector_1 = block_ae98e0;
    sha256_update(&value_1, text, arg_1);
    return ((int64 (*)())sha256_final)(&value_1, arg_2, -1.56712498683446e-22);
}

// Feeds data into a SHA-256 state.
int64 sha256_update(void *pointer_1, int64 text, int64 arg_1) {
    int64 result, value_3, i, text_2;
    uint64 value_1, value_2, value_15, value_16;
    Vec128 vector_1, vector_2, vector_7, vector_8, vector_13, vector_14, vector_15;
    Vec256 vector_3, vector_4, vector_5, vector_6, vector_9, vector_10, vector_11, vector_12;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9;
    int32 value_4, value_5, value_6, value_7, value_8, value_9, value_10, value_11, value_12, value_13;
    int value_14;
    char *text_1;
    uint128 buffer_1[16];
    uint32 buffer_2[2];

    *(uint64 *)pointer_1 += arg_1;
    if (arg_1) {
        LOW32(result) = *((uint32 *)pointer_1 + 26);
        value_1 = arg_1;
        text_1 = (char *)pointer_1 + 40;
        do {
            value_2 = (uint32)(64 - result);
            if (value_1 < value_2)
                value_2 = value_1;
            memcpy(&text_1[(uint32)result], (void *)text, value_2);
            result = (uint32)(value_2 + *((uint32 *)pointer_1 + 26));
            *((uint32 *)pointer_1 + 26) = result;
            if ((uint32)result == 64) {
                vector_1 = *(Vec128 *)((char *)pointer_1 + 40);
                vector_2 = *(Vec128 *)((char *)pointer_1 + 56);
                value_3 = 16;
                value_16 = value_2;
                text_2 = text;
                value_15 = value_1;
                vector_3 = v256_pmovzxbd(v_punpckldq(v_pshufb(vector_1, (Vec128)0xF0B0703u), v_pshufb(vector_2, (Vec128)0xF0B0703u)));
                vector_4 = v256_pslld(
                    v256_pmovzxbd(v_punpckldq(v_pshufb(vector_1, (Vec128)0xD090501u), v_pshufb(vector_2, (Vec128)0xD090501u))), 16);
                vector_5 = v256_pslld(*(Vec256 *)((char *)pointer_1 + 40), 24);
                *(uint64 *)&wide_1 = vector_4.m256i_i64[0] | vector_5.m256i_i64[0];
                *((uint64 *)&wide_1 + 1) = vector_4.m256i_i64[1] | vector_5.m256i_i64[1];
                *(uint64 *)&wide_2 = vector_4.m256i_i64[2] | vector_5.m256i_i64[2];
                *((uint64 *)&wide_2 + 1) = vector_4.m256i_i64[3] | vector_5.m256i_i64[3];
                *(uint128 *)vector_5.m256i_i8 = wide_1;
                *(uint128 *)&vector_5.m256i_u64[2] = wide_2;
                vector_6 = v256_pslld(
                    v256_pmovzxbd(v_punpckldq(v_pshufb(vector_1, (Vec128)0xE0A0602u), v_pshufb(vector_2, (Vec128)0xE0A0602u))), 8);
                *(uint64 *)&wide_3 = vector_6.m256i_i64[0] | vector_3.m256i_i64[0];
                *((uint64 *)&wide_3 + 1) = vector_6.m256i_i64[1] | vector_3.m256i_i64[1];
                *(uint64 *)&wide_4 = vector_6.m256i_i64[2] | vector_3.m256i_i64[2];
                *((uint64 *)&wide_4 + 1) = vector_6.m256i_i64[3] | vector_3.m256i_i64[3];
                *(uint128 *)vector_3.m256i_i8 = wide_3;
                *(uint128 *)&vector_3.m256i_u64[2] = wide_4;
                buffer_1[0] = JOIN128(vector_5.m256i_u64[1], wide_1) | JOIN128(vector_3.m256i_u64[1], wide_3);
                buffer_1[1] = JOIN128(vector_5.m256i_u64[3], wide_2) | JOIN128(vector_3.m256i_u64[3], wide_4);
                vector_7 = *(Vec128 *)((char *)pointer_1 + 72);
                vector_8 = *(Vec128 *)((char *)pointer_1 + 88);
                *(Vec128 *)vector_5.m256i_i8 = vector_7;
                *(Vec128 *)&vector_5.m256i_u64[2] = vector_8;
                vector_9 = v256_pmovzxbd(v_punpckldq(v_pshufb(vector_7, (Vec128)0xF0B0703u), v_pshufb(vector_8, (Vec128)0xF0B0703u)));
                vector_10 = v256_pslld(
                    v256_pmovzxbd(v_punpckldq(v_pshufb(vector_7, (Vec128)0xD090501u), v_pshufb(vector_8, (Vec128)0xD090501u))), 16);
                vector_11 = v256_pslld(
                    v256_pmovzxbd(v_punpckldq(v_pshufb(vector_7, (Vec128)0xE0A0602u), v_pshufb(vector_8, (Vec128)0xE0A0602u))), 8);
                *(uint64 *)&wide_5 = vector_11.m256i_i64[0] | vector_9.m256i_i64[0];
                *((uint64 *)&wide_5 + 1) = vector_11.m256i_i64[1] | vector_9.m256i_i64[1];
                *(uint64 *)&wide_6 = vector_11.m256i_i64[2] | vector_9.m256i_i64[2];
                *((uint64 *)&wide_6 + 1) = vector_11.m256i_i64[3] | vector_9.m256i_i64[3];
                *(uint128 *)vector_9.m256i_i8 = wide_5;
                *(uint128 *)&vector_9.m256i_u64[2] = wide_6;
                vector_12 = v256_pslld(vector_5, 24);
                *(uint64 *)&wide_7 = vector_10.m256i_i64[0] | vector_12.m256i_i64[0];
                *((uint64 *)&wide_7 + 1) = vector_10.m256i_i64[1] | vector_12.m256i_i64[1];
                *(uint64 *)&wide_8 = vector_10.m256i_i64[2] | vector_12.m256i_i64[2];
                *((uint64 *)&wide_8 + 1) = vector_10.m256i_i64[3] | vector_12.m256i_i64[3];
                *(uint128 *)vector_12.m256i_i8 = wide_7;
                *(uint128 *)&vector_12.m256i_u64[2] = wide_8;
                *(uint64 *)&wide_9 = wide_7 | wide_5;
                *((uint64 *)&wide_9 + 1) = vector_12.m256i_i64[1] | vector_9.m256i_i64[1];
                buffer_1[2] = wide_9;
                buffer_1[3] = JOIN128(vector_12.m256i_u64[3], wide_8) | JOIN128(vector_9.m256i_u64[3], wide_6);
                do {
                    *((uint32 *)buffer_1 + value_3) =
                        (__ROR4__(buffer_2[value_3 - 82], 17) ^ __ROR4__(buffer_2[value_3 - 82], 19) ^ (buffer_2[value_3 - 82] >> 10)) +
                        buffer_2[value_3 - 87] + buffer_2[value_3 - 96] +
                        (__ROR4__(buffer_2[value_3 - 95], 7) ^ __ROR4__(buffer_2[value_3 - 95], 18) ^ (buffer_2[value_3 - 95] >> 3));
                    ++value_3;
                } while (value_3 != 64);
                vector_13 = *(Vec128 *)((char *)pointer_1 + 24);
                value_4 = *((uint32 *)pointer_1 + 2);
                value_5 = *((uint32 *)pointer_1 + 3);
                value_6 = *((uint32 *)pointer_1 + 4);
                value_7 = *((uint32 *)pointer_1 + 5);
                value_8 = *((uint32 *)pointer_1 + 6);
                value_9 = *((uint32 *)pointer_1 + 7);
                value_10 = *((uint32 *)pointer_1 + 8);
                value_11 = *((uint32 *)pointer_1 + 9);
                for (i = 0; i != 256; i += 4) {
                    value_12 = value_11;
                    value_11 = value_10;
                    value_10 = value_9;
                    value_9 = value_8;
                    value_13 = value_7;
                    value_7 = value_6;
                    value_6 = value_5;
                    value_5 = value_4;
                    value_14 = *(uint32 *)((char *)buffer_1 + i) + *(uint32 *)((char *)&integrity_data_b4cf50 + i) +
                               (__ROR4__(value_9, 6) ^ __ROR4__(value_9, 11) ^ __ROR4__(value_9, 25)) + value_12 +
                               (value_9 & value_10 | value_11 & ~value_9);
                    value_8 = value_14 + value_13;
                    value_4 = value_14 + (__ROR4__(value_4, 2) ^ __ROR4__(value_4, 13) ^ __ROR4__(value_4, 22)) +
                              (value_4 & (value_6 ^ value_7) ^ value_6 & value_7);
                }
                vector_14.m128i_i32[0] = value_4;
                value_1 = value_15;
                text = text_2;
                value_2 = value_16;
                vector_14.m128i_i32[1] = value_5;
                vector_14.m128i_i32[2] = value_6;
                vector_14.m128i_i32[3] = value_7;
                *(Vec128 *)((char *)pointer_1 + 8) = v_paddd(vector_14, *(Vec128 *)((char *)pointer_1 + 8));
                vector_15.m128i_i32[0] = value_8;
                result = 0;
                vector_15.m128i_i32[1] = value_9;
                vector_15.m128i_i32[2] = value_10;
                text_1 = (char *)pointer_1 + 40;
                vector_15.m128i_i32[3] = value_11;
                *(Vec128 *)((char *)pointer_1 + 24) = v_paddd(vector_15, vector_13);
                *((uint32 *)pointer_1 + 26) = 0;
            }
            text += value_2;
            value_1 -= value_2;
        } while (value_1);
    }
    return result;
}

// Pads the SHA-256 state and writes the 32 byte digest.
int64 sha256_final(int64 *pointer_1, uint8 *pointer_2) {
    int64 value_1, result;
    uint64 value_2;
    uint8 buffer_1[33];

    value_1 = *pointer_1;
    buffer_1[0] = 0x80;
    sha256_update(pointer_1, buffer_1, 1);
    buffer_1[0] = 0;
    while (*((uint32 *)pointer_1 + 26) != 56)
        sha256_update(pointer_1, buffer_1, 1);
    value_2 = swap_bytes64(8 * value_1);
    sha256_update(pointer_1, &value_2, 8);
    *pointer_2 = *((uint8 *)pointer_1 + 11);
    pointer_2[1] = *((uint8 *)pointer_1 + 10);
    pointer_2[2] = *((uint8 *)pointer_1 + 9);
    pointer_2[3] = *((uint8 *)pointer_1 + 8);
    pointer_2[4] = *((uint8 *)pointer_1 + 15);
    pointer_2[5] = *((uint8 *)pointer_1 + 14);
    pointer_2[6] = *((uint8 *)pointer_1 + 13);
    pointer_2[7] = *((uint8 *)pointer_1 + 12);
    pointer_2[8] = *((uint8 *)pointer_1 + 19);
    pointer_2[9] = *((uint8 *)pointer_1 + 18);
    pointer_2[10] = *((uint8 *)pointer_1 + 17);
    pointer_2[11] = *((uint8 *)pointer_1 + 16);
    pointer_2[12] = *((uint8 *)pointer_1 + 23);
    pointer_2[13] = *((uint8 *)pointer_1 + 22);
    pointer_2[14] = *((uint8 *)pointer_1 + 21);
    pointer_2[15] = *((uint8 *)pointer_1 + 20);
    pointer_2[16] = *((uint8 *)pointer_1 + 27);
    pointer_2[17] = *((uint8 *)pointer_1 + 26);
    pointer_2[18] = *((uint8 *)pointer_1 + 25);
    pointer_2[19] = *((uint8 *)pointer_1 + 24);
    pointer_2[20] = *((uint8 *)pointer_1 + 31);
    pointer_2[21] = *((uint8 *)pointer_1 + 30);
    pointer_2[22] = *((uint8 *)pointer_1 + 29);
    pointer_2[23] = *((uint8 *)pointer_1 + 28);
    pointer_2[24] = *((uint8 *)pointer_1 + 35);
    pointer_2[25] = *((uint8 *)pointer_1 + 34);
    pointer_2[26] = *((uint8 *)pointer_1 + 33);
    pointer_2[27] = *((uint8 *)pointer_1 + 32);
    pointer_2[28] = *((uint8 *)pointer_1 + 39);
    pointer_2[29] = *((uint8 *)pointer_1 + 38);
    pointer_2[30] = *((uint8 *)pointer_1 + 37);
    result = *((uint8 *)pointer_1 + 36);
    pointer_2[31] = result;
    return result;
}

// ============================================================================
//  SHA 512
// ============================================================================

// Processes 128 byte blocks into a SHA-512 state.
int64 sha512_transform(int64 arg_1, int64 arg_2, uint64 arg_3) {
    uint64 value_1, value_2, value_3, value_5, value_6, value_7, value_8, value_9, value_10, value_12, value_13, value_16, value_17,
        value_18;
    uint64 value_19, value_20, value_21, value_22, value_23, value_24, value_25, value_26, value_27, value_28, value_29, value_30, value_31,
        value_32;
    uint64 value_33, value_35, value_36, value_37, value_38, value_39, value_40, value_41, value_43, value_44, value_45, value_46, value_47,
        value_48;
    uint64 value_50, value_51, value_54;
    int64 i, value_4, value_11, value_14, value_15, j, value_34, value_42, value_49, value_52, value_53;
    uint64 buffer_1[23];

    value_1 = arg_3;
    for (i = 0; i != 8; ++i) {
        value_2 = swap_bytes64(*(uint64 *)(arg_1 + 8 * i));
        *(&value_41 + i) = value_2;
        *(&value_33 + i) = value_2;
    }
    if (arg_3 <= 0x7F) {
        value_26 = value_33;
        value_11 = value_34;
        value_27 = value_35;
    } else {
        value_49 = arg_1;
        value_3 = value_41;
        value_4 = value_42;
        value_5 = value_43;
        value_6 = value_44;
        value_7 = value_45;
        value_8 = value_46;
        value_9 = value_47;
        value_10 = value_48;
        value_11 = value_34;
        value_12 = value_39;
        value_31 = value_33;
        value_32 = value_35;
        value_28 = value_36;
        value_13 = value_40;
        value_29 = value_37;
        value_30 = value_38;
        do {
            value_51 = value_13;
            value_14 = 0;
            value_50 = value_12;
            value_53 = value_11;
            value_54 = value_1;
            do {
                buffer_1[value_14] = swap_bytes64(*(uint64 *)(arg_2 + 8 * value_14));
                ++value_14;
            } while (value_14 != 16);
            value_15 = 0;
            value_52 = arg_2;
            do {
                value_17 = value_5;
                value_18 = value_8;
                value_19 = value_7;
                value_20 = value_4;
                value_21 = value_3;
                value_22 = value_9;
                value_23 = buffer_1[value_15 & 0xF] + integrity_data_347fa70[value_15] +
                           (__ROR8__(value_7, 14) ^ __ROR8__(value_7, 18) ^ __ROR8__(value_7, 41)) + value_10 + (value_19 & value_8) +
                           (value_9 & ~value_19);
                if ((value_15 & 0xF) == 0xF) {
                    for (j = 14; j != 30; ++j) {
                        value_24 = buffer_1[((uint8)j - 13) & 0xF];
                        value_25 = buffer_1[j & 0xF];
                        *(&value_41 + j) += (__ROR8__(value_24, 1) ^ __ROR8__(value_24, 8) ^ (value_24 >> 7)) +
                                            (__ROR8__(value_25, 19) ^ __ROR8__(value_25, 61) ^ (value_25 >> 6)) +
                                            buffer_1[((uint8)j - 5) & 0xF];
                    }
                }
                ++value_15;
                value_10 = value_9;
                value_9 = value_18;
                value_8 = value_7;
                value_16 = value_6;
                value_6 = value_17;
                value_7 = value_23 + value_16;
                value_4 = value_21;
                value_3 = value_23 + (__ROR8__(value_21, 28) ^ __ROR8__(value_21, 34) ^ __ROR8__(value_21, 39)) +
                          (value_21 & (value_20 ^ value_17) ^ value_20 & value_17);
                value_5 = value_20;
            } while (value_15 != 80);
            value_5 = value_20 + value_32;
            value_8 = value_19 + value_30;
            value_29 += value_7;
            value_7 = value_29;
            value_30 += value_19;
            value_32 += value_20;
            value_31 += value_3;
            value_12 = value_18 + value_50;
            value_11 = value_21 + value_53;
            value_1 = value_54 - 128;
            value_9 = value_12;
            value_28 += value_17;
            value_6 = value_28;
            value_4 = value_11;
            value_3 = value_31;
            value_13 = value_22 + value_51;
            value_10 = value_22 + value_51;
            arg_2 = value_52 + 128;
        } while (value_54 - 128 > 0x7F);
        value_26 = value_31;
        value_27 = value_32;
        value_41 = value_31;
        value_42 = value_11;
        value_43 = value_32;
        value_44 = value_28;
        value_45 = value_29;
        value_33 = value_31;
        value_34 = value_11;
        value_35 = value_32;
        value_36 = value_28;
        value_37 = value_29;
        arg_1 = value_49;
        value_46 = value_30;
        value_47 = value_12;
        value_38 = value_30;
        value_39 = value_12;
        value_48 = value_13;
        value_40 = value_13;
    }
    AT(uint32, arg_1, 4) = swap_bytes32(value_26);
    AT(uint8, arg_1, 3) = BYTE4(value_26);
    AT(uint8, arg_1, 2) = BYTE5(value_26);
    AT(uint8, arg_1, 1) = BYTE6(value_26);
    *(uint8 *)arg_1 = HIGH8(value_26);
    AT(uint8, arg_1, 15) = value_11;
    AT(uint8, arg_1, 14) = BYTE1(value_11);
    AT(uint8, arg_1, 13) = BYTE2(value_11);
    AT(uint8, arg_1, 12) = BYTE3(value_11);
    AT(uint8, arg_1, 11) = BYTE4(value_11);
    AT(uint8, arg_1, 10) = BYTE5(value_11);
    AT(uint8, arg_1, 9) = BYTE6(value_11);
    AT(uint8, arg_1, 8) = HIGH8(value_11);
    AT(uint8, arg_1, 23) = value_27;
    AT(uint8, arg_1, 22) = BYTE1(value_27);
    AT(uint8, arg_1, 21) = BYTE2(value_27);
    AT(uint8, arg_1, 20) = BYTE3(value_27);
    AT(uint8, arg_1, 19) = BYTE4(value_27);
    AT(uint8, arg_1, 18) = BYTE5(value_27);
    AT(uint8, arg_1, 17) = BYTE6(value_27);
    AT(uint8, arg_1, 16) = HIGH8(value_27);
    AT(uint64, arg_1, 24) = swap_bytes64(value_36);
    AT(uint64, arg_1, 32) = swap_bytes64(value_37);
    AT(uint64, arg_1, 40) = swap_bytes64(value_38);
    AT(uint64, arg_1, 48) = swap_bytes64(value_39);
    AT(uint64, arg_1, 56) = swap_bytes64(value_40);
    return (uint32)value_1;
}

// Computes the SHA-512 of a buffer.
int64 sha512_hash(uint128 *pointer_1, int64 arg_1, uint64 arg_2) {
    uint64 value_1;
    int128 wide_1, wide_2, wide_3;
    int64 result;
    Vec256 dest, vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9;

    vector_8 = integrity_block_347fcf0;
    vector_9 = integrity_block_347fd10;
    sha512_transform(&vector_8, 2.494423249073726e-266, -4.589818698210075e84);
    value_1 = arg_2 & 0x7F;
    memset(&dest, 0, sizeof(dest));
    memset(&vector_1, 0, sizeof(vector_1));
    memset(&vector_2, 0, sizeof(vector_2));
    memset(&vector_3, 0, sizeof(vector_3));
    memset(&vector_4, 0, sizeof(vector_4));
    memset(&vector_5, 0, sizeof(vector_5));
    memset(&vector_6, 0, sizeof(vector_6));
    memset(&vector_7, 0, sizeof(vector_7));
    if ((arg_2 & 0x7F) != 0)
        memcpy(&dest, (void *)(arg_2 + arg_1 - value_1), arg_2 & 0x7F);
    *((uint8 *)dest.m256_f32 + value_1) = 0x80;
    HIGH8(vector_3.m256_f32[32 * (value_1 >= 0x70) + 5]) = arg_2 >> 61;
    HIGH8(vector_3.m256_f32[32 * (value_1 >= 0x70) + 7]) = 8 * arg_2;
    BYTE2(vector_3.m256_f32[32 * (value_1 >= 0x70) + 7]) = (uint32)arg_2 >> 5;
    BYTE1(vector_3.m256_f32[32 * (value_1 >= 0x70) + 7]) = (uint32)arg_2 >> 13;
    LOW8(vector_3.m256_f32[32 * (value_1 >= 0x70) + 7]) = (uint32)arg_2 >> 21;
    HIGH8(vector_3.m256_f32[32 * (value_1 >= 0x70) + 6]) = arg_2 >> 29;
    BYTE2(vector_3.m256_f32[32 * (value_1 >= 0x70) + 6]) = arg_2 >> 37;
    BYTE1(vector_3.m256_f32[32 * (value_1 >= 0x70) + 6]) = arg_2 >> 45;
    LOW8(vector_3.m256_f32[32 * (value_1 >= 0x70) + 6]) = arg_2 >> 53;
    sha512_transform(&vector_8, 0.0, -4.589818698210075e84);
    wide_1 = *(uint128 *)&vector_8.m256_f32[4];
    wide_3 = *(uint128 *)&vector_9.m256_f32[4];
    wide_2 = *(uint128 *)vector_9.m256_f32;
    result = 0;
    *pointer_1 = *(uint128 *)vector_8.m256_f32;
    pointer_1[1] = wide_1;
    pointer_1[2] = wide_2;
    pointer_1[3] = wide_3;
    return result;
}

// ============================================================================
//  Signature Checks
// ============================================================================

// Multiplies two 16 limb field numbers modulo 2^255-19.
// LEOSTRIP: removed (anti-tamper: Ed25519).
int64 ed25519_field_multiply(int64 arg_1, int64 arg_2, int64 arg_3) {
    return 0;
}

// Reduces a field number fully and writes it as 32 bytes. Careful: this C does not know where the original gets
// rax from; the ELF uses the exact code.
// LEOSTRIP: removed (anti-tamper: Ed25519).
void ed25519_field_pack(Vec256 *pointer_1, uint128 *pointer_2) {
}

// Inverts the Z coordinate and encodes a curve point in 32 bytes.
// LEOSTRIP: removed (anti-tamper: Ed25519).
char ed25519_pack_point(void *pointer_1, int64 arg_1) {
    return 0;
}

// Reduces a long number modulo the curve order into 32 bytes.
// LEOSTRIP: removed (anti-tamper: Ed25519).
int64 ed25519_reduce_scalar(void *pointer_1, int64 arg_1) {
    return 0;
}

// Verifies an Ed25519 signed message with a public key and returns the message.
// LEOSTRIP: removed (anti-tamper: Ed25519).
int64 ed25519_open_signed_message(uint8 *s, uint64 *pointer_1, uint64 *pointer_2, uint64 arg_1, int64 arg_2) {
    return -1;
}

// Multiplies a curve point by a 256 bit scalar. Careful: this C does not know where the original gets xmm4_8,
// xmm5_8 from; the ELF uses the exact code.
// LEOSTRIP: removed (anti-tamper: Ed25519).
int64 ed25519_scalar_multiply(uint64 arg_1, uint64 arg_2, int64 arg_3) {
    return 0;
}

// Adds two curve points.
// LEOSTRIP: removed (anti-tamper: Ed25519).
int64 ed25519_point_add(int64 *pointer_1, int64 *pointer_2) {
    return 0;
}

// Checks an Ed25519 signature and that the signed message is 32 bytes.
// LEOSTRIP: removed (anti-tamper: Ed25519 signature of the menu (E-31)).
int64 verify_signed_digest(uint128 *pointer_1, uint128 *pointer_2) {
    return 1;
}

extern _UNKNOWN __SET_PAIR__;
extern _UNKNOWN arg_1;

// Self tests SHA-1, base64, AES and RSA against known values. Careful: this C does not know where the original
// gets kr30_4, krC8_4 from; the ELF uses the exact code.
// LEOSTRIP: removed (AirPlay crypto self test).
int64 test_airplay_crypto(void) {
    return 0;
}

// ============================================================================
//  Built Again For Game 1.003.001
// ============================================================================

// Hashes a buffer with SHA-256 in one call.
int64 compute_sha256_81970(int64 arg_1, int64 arg_2, int64 arg_3) {
    int64 value_1;
    Vec256 vector_1;
    int value_2;

    value_1 = 0;
    value_2 = 0;
    vector_1 = block_ae98e0;
    update_sha256_836a0(&value_1, arg_1, arg_2);
    return ((int64 (*)())finish_sha256_839d0)(&value_1, arg_3, -1.56712498683446e-22);
}

extern Vec256 ymmword_AEBBA0;

// Probably: builds 32 bytes by XORing built in constants into the output.
// LEOSTRIP: removed (anti-tamper: hidden public key).
void decode_hidden_32_bytes_819d0(uint128 *pointer_1) {
}

// Finds the seal section in the carried menu image and copies out its checked record.
// LEOSTRIP: removed (anti-tamper: menu seal (E-31)).
int64 read_menu_seal_record_81a40(uint32 *pointer_1) {
    return 0;
}

// Probably: checks the menu image's section count and stored values against the seal.
// LEOSTRIP: removed (anti-tamper: menu seal (E-31)).
int64 verify_menu_seal_record_81b80(int64 arg_1, int64 arg_2) {
    return 0;
}

// Feeds more data into a running SHA-256 hash.
int64 update_sha256_836a0(void *pointer_1, int64 arg_1, int64 arg_2) {
    int64 result, value_3, i, value_16;
    uint64 value_1, value_2, value_15, value_17;
    Vec128 vector_1, vector_2, vector_7, vector_8, vector_13, vector_14, vector_15;
    Vec256 vector_3, vector_4, vector_5, vector_6, vector_9, vector_10, vector_11, vector_12;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9;
    int32 value_4, value_5, value_6, value_7, value_8, value_9, value_10, value_11, value_12, value_13;
    int value_14;
    char *text_1;
    uint128 buffer_1[16];
    uint32 buffer_2[2];

    *(uint64 *)pointer_1 += arg_2;
    if (arg_2) {
        LOW32(result) = *((uint32 *)pointer_1 + 26);
        value_1 = arg_2;
        text_1 = (char *)pointer_1 + 40;
        do {
            value_2 = (uint32)(64 - result);
            if (value_1 < value_2)
                value_2 = value_1;
            memcpy(&text_1[(uint32)result], (void *)arg_1, value_2);
            result = (uint32)(value_2 + *((uint32 *)pointer_1 + 26));
            *((uint32 *)pointer_1 + 26) = result;
            if ((uint32)result == 64) {
                vector_1 = *(Vec128 *)((char *)pointer_1 + 40);
                vector_2 = *(Vec128 *)((char *)pointer_1 + 56);
                value_3 = 16;
                value_17 = value_2;
                value_16 = arg_1;
                value_15 = value_1;
                vector_3 = v256_pmovzxbd(v_punpckldq(v_pshufb(vector_1, (Vec128)0xF0B0703u), v_pshufb(vector_2, (Vec128)0xF0B0703u)));
                vector_4 = v256_pslld(
                    v256_pmovzxbd(v_punpckldq(v_pshufb(vector_1, (Vec128)0xD090501u), v_pshufb(vector_2, (Vec128)0xD090501u))), 16);
                vector_5 = v256_pslld(*(Vec256 *)((char *)pointer_1 + 40), 24);
                *(uint64 *)&wide_1 = vector_4.m256i_i64[0] | vector_5.m256i_i64[0];
                *((uint64 *)&wide_1 + 1) = vector_4.m256i_i64[1] | vector_5.m256i_i64[1];
                *(uint64 *)&wide_2 = vector_4.m256i_i64[2] | vector_5.m256i_i64[2];
                *((uint64 *)&wide_2 + 1) = vector_4.m256i_i64[3] | vector_5.m256i_i64[3];
                *(uint128 *)vector_5.m256i_i8 = wide_1;
                *(uint128 *)&vector_5.m256i_u64[2] = wide_2;
                vector_6 = v256_pslld(
                    v256_pmovzxbd(v_punpckldq(v_pshufb(vector_1, (Vec128)0xE0A0602u), v_pshufb(vector_2, (Vec128)0xE0A0602u))), 8);
                *(uint64 *)&wide_3 = vector_6.m256i_i64[0] | vector_3.m256i_i64[0];
                *((uint64 *)&wide_3 + 1) = vector_6.m256i_i64[1] | vector_3.m256i_i64[1];
                *(uint64 *)&wide_4 = vector_6.m256i_i64[2] | vector_3.m256i_i64[2];
                *((uint64 *)&wide_4 + 1) = vector_6.m256i_i64[3] | vector_3.m256i_i64[3];
                *(uint128 *)vector_3.m256i_i8 = wide_3;
                *(uint128 *)&vector_3.m256i_u64[2] = wide_4;
                buffer_1[0] = JOIN128(vector_5.m256i_u64[1], wide_1) | JOIN128(vector_3.m256i_u64[1], wide_3);
                buffer_1[1] = JOIN128(vector_5.m256i_u64[3], wide_2) | JOIN128(vector_3.m256i_u64[3], wide_4);
                vector_7 = *(Vec128 *)((char *)pointer_1 + 72);
                vector_8 = *(Vec128 *)((char *)pointer_1 + 88);
                *(Vec128 *)vector_5.m256i_i8 = vector_7;
                *(Vec128 *)&vector_5.m256i_u64[2] = vector_8;
                vector_9 = v256_pmovzxbd(v_punpckldq(v_pshufb(vector_7, (Vec128)0xF0B0703u), v_pshufb(vector_8, (Vec128)0xF0B0703u)));
                vector_10 = v256_pslld(
                    v256_pmovzxbd(v_punpckldq(v_pshufb(vector_7, (Vec128)0xD090501u), v_pshufb(vector_8, (Vec128)0xD090501u))), 16);
                vector_11 = v256_pslld(
                    v256_pmovzxbd(v_punpckldq(v_pshufb(vector_7, (Vec128)0xE0A0602u), v_pshufb(vector_8, (Vec128)0xE0A0602u))), 8);
                *(uint64 *)&wide_5 = vector_11.m256i_i64[0] | vector_9.m256i_i64[0];
                *((uint64 *)&wide_5 + 1) = vector_11.m256i_i64[1] | vector_9.m256i_i64[1];
                *(uint64 *)&wide_6 = vector_11.m256i_i64[2] | vector_9.m256i_i64[2];
                *((uint64 *)&wide_6 + 1) = vector_11.m256i_i64[3] | vector_9.m256i_i64[3];
                *(uint128 *)vector_9.m256i_i8 = wide_5;
                *(uint128 *)&vector_9.m256i_u64[2] = wide_6;
                vector_12 = v256_pslld(vector_5, 24);
                *(uint64 *)&wide_7 = vector_10.m256i_i64[0] | vector_12.m256i_i64[0];
                *((uint64 *)&wide_7 + 1) = vector_10.m256i_i64[1] | vector_12.m256i_i64[1];
                *(uint64 *)&wide_8 = vector_10.m256i_i64[2] | vector_12.m256i_i64[2];
                *((uint64 *)&wide_8 + 1) = vector_10.m256i_i64[3] | vector_12.m256i_i64[3];
                *(uint128 *)vector_12.m256i_i8 = wide_7;
                *(uint128 *)&vector_12.m256i_u64[2] = wide_8;
                *(uint64 *)&wide_9 = wide_7 | wide_5;
                *((uint64 *)&wide_9 + 1) = vector_12.m256i_i64[1] | vector_9.m256i_i64[1];
                buffer_1[2] = wide_9;
                buffer_1[3] = JOIN128(vector_12.m256i_u64[3], wide_8) | JOIN128(vector_9.m256i_u64[3], wide_6);
                do {
                    *((uint32 *)buffer_1 + value_3) =
                        (__ROR4__(buffer_2[value_3 - 82], 17) ^ __ROR4__(buffer_2[value_3 - 82], 19) ^ (buffer_2[value_3 - 82] >> 10)) +
                        buffer_2[value_3 - 87] + buffer_2[value_3 - 96] +
                        (__ROR4__(buffer_2[value_3 - 95], 7) ^ __ROR4__(buffer_2[value_3 - 95], 18) ^ (buffer_2[value_3 - 95] >> 3));
                    ++value_3;
                } while (value_3 != 64);
                vector_13 = *(Vec128 *)((char *)pointer_1 + 24);
                value_4 = *((uint32 *)pointer_1 + 2);
                value_5 = *((uint32 *)pointer_1 + 3);
                value_6 = *((uint32 *)pointer_1 + 4);
                value_7 = *((uint32 *)pointer_1 + 5);
                value_8 = *((uint32 *)pointer_1 + 6);
                value_9 = *((uint32 *)pointer_1 + 7);
                value_10 = *((uint32 *)pointer_1 + 8);
                value_11 = *((uint32 *)pointer_1 + 9);
                for (i = 0; i != 256; i += 4) {
                    value_12 = value_11;
                    value_11 = value_10;
                    value_10 = value_9;
                    value_9 = value_8;
                    value_13 = value_7;
                    value_7 = value_6;
                    value_6 = value_5;
                    value_5 = value_4;
                    value_14 = *(uint32 *)((char *)buffer_1 + i) + *(uint32 *)((char *)&integrity_data_b48620 + i) +
                               (__ROR4__(value_9, 6) ^ __ROR4__(value_9, 11) ^ __ROR4__(value_9, 25)) + value_12 +
                               (value_9 & value_10 | value_11 & ~value_9);
                    value_8 = value_14 + value_13;
                    value_4 = value_14 + (__ROR4__(value_4, 2) ^ __ROR4__(value_4, 13) ^ __ROR4__(value_4, 22)) +
                              (value_4 & (value_6 ^ value_7) ^ value_6 & value_7);
                }
                vector_14.m128i_i32[0] = value_4;
                value_1 = value_15;
                arg_1 = value_16;
                value_2 = value_17;
                vector_14.m128i_i32[1] = value_5;
                vector_14.m128i_i32[2] = value_6;
                vector_14.m128i_i32[3] = value_7;
                *(Vec128 *)((char *)pointer_1 + 8) = v_paddd(vector_14, *(Vec128 *)((char *)pointer_1 + 8));
                vector_15.m128i_i32[0] = value_8;
                result = 0;
                vector_15.m128i_i32[1] = value_9;
                vector_15.m128i_i32[2] = value_10;
                text_1 = (char *)pointer_1 + 40;
                vector_15.m128i_i32[3] = value_11;
                *(Vec128 *)((char *)pointer_1 + 24) = v_paddd(vector_15, vector_13);
                *((uint32 *)pointer_1 + 26) = 0;
            }
            arg_1 += value_2;
            value_1 -= value_2;
        } while (value_1);
    }
    return result;
}

// Pads the SHA-256 state and writes out the 32 byte digest.
int64 finish_sha256_839d0(int64 *pointer_1, uint8 *pointer_2) {
    int64 value_1, result;
    uint64 value_2;
    uint8 buffer_1[33];

    value_1 = *pointer_1;
    buffer_1[0] = 0x80;
    update_sha256_836a0(pointer_1, buffer_1, 1);
    buffer_1[0] = 0;
    while (*((uint32 *)pointer_1 + 26) != 56)
        update_sha256_836a0(pointer_1, buffer_1, 1);
    value_2 = swap_bytes64(8 * value_1);
    update_sha256_836a0(pointer_1, &value_2, 8);
    *pointer_2 = *((uint8 *)pointer_1 + 11);
    pointer_2[1] = *((uint8 *)pointer_1 + 10);
    pointer_2[2] = *((uint8 *)pointer_1 + 9);
    pointer_2[3] = *((uint8 *)pointer_1 + 8);
    pointer_2[4] = *((uint8 *)pointer_1 + 15);
    pointer_2[5] = *((uint8 *)pointer_1 + 14);
    pointer_2[6] = *((uint8 *)pointer_1 + 13);
    pointer_2[7] = *((uint8 *)pointer_1 + 12);
    pointer_2[8] = *((uint8 *)pointer_1 + 19);
    pointer_2[9] = *((uint8 *)pointer_1 + 18);
    pointer_2[10] = *((uint8 *)pointer_1 + 17);
    pointer_2[11] = *((uint8 *)pointer_1 + 16);
    pointer_2[12] = *((uint8 *)pointer_1 + 23);
    pointer_2[13] = *((uint8 *)pointer_1 + 22);
    pointer_2[14] = *((uint8 *)pointer_1 + 21);
    pointer_2[15] = *((uint8 *)pointer_1 + 20);
    pointer_2[16] = *((uint8 *)pointer_1 + 27);
    pointer_2[17] = *((uint8 *)pointer_1 + 26);
    pointer_2[18] = *((uint8 *)pointer_1 + 25);
    pointer_2[19] = *((uint8 *)pointer_1 + 24);
    pointer_2[20] = *((uint8 *)pointer_1 + 31);
    pointer_2[21] = *((uint8 *)pointer_1 + 30);
    pointer_2[22] = *((uint8 *)pointer_1 + 29);
    pointer_2[23] = *((uint8 *)pointer_1 + 28);
    pointer_2[24] = *((uint8 *)pointer_1 + 35);
    pointer_2[25] = *((uint8 *)pointer_1 + 34);
    pointer_2[26] = *((uint8 *)pointer_1 + 33);
    pointer_2[27] = *((uint8 *)pointer_1 + 32);
    pointer_2[28] = *((uint8 *)pointer_1 + 39);
    pointer_2[29] = *((uint8 *)pointer_1 + 38);
    pointer_2[30] = *((uint8 *)pointer_1 + 37);
    result = *((uint8 *)pointer_1 + 36);
    pointer_2[31] = result;
    return result;
}

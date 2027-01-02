// ============================================================================
//  Wav
//  The dr_wav library (WAV decoding).
//
//  In this file:
//    Opening Files                                10
//    Reading And Seeking                          8
//    Metadata                                     11
// ============================================================================

#include "functions.h"

// ============================================================================
//  Opening Files
// ============================================================================

// Reads a WAVE or similar header and sets up the decoder.
int64 drwav_init__internal(uint64 *pointer_1, int64 (*pointer_2)(uint64 *, uint64, uint64, uint64, uint64 *, uint64, uint8 *),
                           uint64 *pointer_3, int arg_1) {
    __int64 _CX;
    __int64 _ECX;
    __int64 _R12W;
    __int64 _AX;
    __int64 _R12;
    BOOL value_1, value_74, value_151, value_156;
    uint32 value_2, value_27, value_87, value_113, value_118, value_121, value_139;
    int value_3, value_5, value_7, drwav_guid_equal, value_38, value_49, value_69, value_76, value_95, value_110, value_112, value_142,
        value_148, value_154;
    bool value_4, value_53, value_89, value_128, value_157, value_158;
    int64 value_6, value_8, value_9, value_10, value_12, value_14, value_16, value_17, value_19, value_22, value_23, value_24, value_25,
        value_26;
    int64 value_30, value_32, value_36, value_39, value_40, value_42, value_43, value_44, value_46, value_54, value_57, value_61, value_62,
        value_64;
    int64 value_66, value_72, value_75, value_85, value_86, value_88, value_98, value_102, value_108, drwav_metadata_process_chunk,
        value_119, value_143, value_146;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5;
    uint64 value_11, value_18, value_20, value_21, value_28, value_31, value_34, value_37, extended_to_s64, value_41, value_45, value_47,
        value_48, value_50;
    uint64 value_51, value_52, value_55, value_56, value_58, value_59, value_60, value_63, value_65, value_67, value_68, value_70, value_71,
        value_73;
    uint64 value_77, value_78, value_79, value_80, value_81, value_82, value_83, value_96, value_99, value_100, value_104, value_105,
        value_106, value_107;
    uint64 value_111, value_115, value_116, value_123, value_124, value_125, value_126, value_127, value_129, value_130, value_131,
        value_132, value_133, value_134;
    uint64 value_135, value_136, value_137, value_138, value_140, value_141, value_147, value_150, value_152, value_155, value_159,
        value_160, value_165;
    int128 wide_1, wide_2, wide_3, wide_4;
    float amount_1, amount_5;
    uint8 value_35, value_90, value_91, value_92, value_93, value_94, value_162, value_163, value_164;
    double amount_2, amount_3, amount_4;
    uint16 value_84, value_109, value_114, value_153;
    Vec256 vector_6, vector_7;
    int16 value_144, value_145;
    char value_161;
    uint32 *pointer_4;
    int64 (*value_13)(int64, Vec256 *, int64);
    int64 (*value_15)(int64, Vec256 *, int64);
    uint32 (*value_29)(int64, int64, int64);
    uint32 (*value_33)(int64, int64, int64);
    uint32 *pointer_5;
    uint32 (*value_97)(int64, int64, int64);
    uint32 (*value_101)(int64, uint64, int64);
    uint32 (*value_103)(int64, uint64, int64);
    uint32 (*value_117)(uint64, uint64, uint64, double);
    void (*value_120)(int64, uint64, double);
    void (*value_122)(uint64, uint64, double);
    int64 (*value_149)(uint64 *, uint64, uint64, uint64, uint64 *, uint64, uint8 *);
    uint8 buffer_1[40];
    uint64 *pointer_6;
    uint32 *pointer_7;
    uint8 buffer_2[22];
    uint64 buffer_3[6];

    value_1 = 0;
    value_149 = pointer_2;
    value_141 = 0;
    value_154 = arg_1;
    if ((arg_1 & 1) == 0 && pointer_1[3]) {
        value_2 = 0;
        value_1 = 0;
        if (((uint32 (*)(uint64, uint64, int64))pointer_1[2])(pointer_1[4], 0, 2)) {
            value_3 = ((int64 (*)(uint64, uint64 *))pointer_1[3])(pointer_1[4], &value_141);
            value_1 = value_3 != 0 && (value_141 & 0x8000000000000000LL) == 0LL;
        }
        if (!((uint32 (*)(uint64, uint64, uint64))pointer_1[2])(pointer_1[4], 0, 0))
            return value_2;
    }
    memset(buffer_1, 0, sizeof(buffer_1));
    if (!*pointer_1)
        goto LABEL_390;
    value_2 = 0;
    if (((int64 (*)(uint64, char *, int64, double))*pointer_1)(pointer_1[4], &value_161, 4, 0.0) != 4)
        return value_2;
    switch (value_161) {
    case 'F':
        if (value_162 != 79 || value_163 != 82 || value_164 != 77)
            return value_2;
        *((uint32 *)pointer_1 + 18) = 4;
        value_6 = 4;
        pointer_7 = pointer_1 + 9;
    LABEL_48:
        if (!*pointer_1)
            goto LABEL_390;
        if (((int64 (*)(uint64, uint64 *, int64))*pointer_1)(pointer_1[4], &value_137, 4) != 4 || swap_bytes32(value_137) < 0x12)
            return 0;
        if (!*pointer_1)
            goto LABEL_390;
        value_23 = ((int64 (*)(uint64, Vec256 *, int64))*pointer_1)(pointer_1[4], &vector_6, 4);
        value_146 = value_23 + value_6 + 4;
        buffer_3[0] = value_146;
        if (value_23 != 4)
            return 0;
        if (LOW8(vector_6.m256_f32[0]) != 65)
            return value_2;
        value_7 = BYTE2(vector_6.m256_f32[0]);
        if ((BYTE1(vector_6.m256_f32[0]) ^ 0x49 | BYTE2(vector_6.m256_f32[0]) ^ 0x46) == 0 && HIGH8(vector_6.m256_f32[0]) == 70) {
            LOW8(value_7) = 1;
        } else {
            if (BYTE1(vector_6.m256_f32[0]) ^ 0x49 | BYTE2(vector_6.m256_f32[0]) ^ 0x46)
                return value_2;
            value_7 = 0;
            value_2 = 0;
            if (HIGH8(vector_6.m256_f32[0]) != 67)
                return value_2;
        }
        break;
    case 'r':
        if (value_162 != 105 || value_163 != 102 || value_164 != 102)
            return value_2;
        *((uint32 *)pointer_1 + 18) = 2;
        pointer_6 = pointer_3;
        if (*pointer_1) {
            if (((int64 (*)(uint64, uint64 *, int64))*pointer_1)(pointer_1[4], &value_137, 12) == 12) {
                vector_2 = v_pcmpeqb((Vec128)value_137, (Vec128)wav_block_ab74e0);
                vector_3 = v_psllw(
                    v_punpckhqdq(v_pshufb((Vec128)(*(uint128 *)&vector_2 & *(uint128 *)&PUT_DOWN(v_pcmpeqb((Vec128) * (uint64 *)&amount_4,
                                                                                                           (Vec128)wav_block_ab7d20))),
                                          (Vec128)wav_block_ab7b40),
                                 v_pmovzxbw(vector_2)),
                    15);
                if ((uint8)mm_movemask_epi8(v_packsswb(vector_3, vector_3)) == 0xFF) {
                    value_22 = *((uint32 *)pointer_1 + 18);
                    value_6 = 16;
                    pointer_7 = pointer_1 + 9;
                    switch (value_22) {
                    case 0LL:
                    case 1LL:
                    case 3LL:
                        pointer_3 = pointer_6;
                        pointer_4 = pointer_1 + 9;
                        goto LABEL_15;
                    case 2LL:
                        if (!*pointer_1)
                            goto LABEL_390;
                        if (((int64 (*)(uint64, Vec256 *, int64))*pointer_1)(pointer_1[4], &vector_6, 8) != 8 ||
                            *(uint64 *)vector_6.m256_f32 < 0x50u)
                            return 0;
                        if (!*pointer_1)
                            goto LABEL_390;
                        value_26 = ((int64 (*)(uint64, uint64 *, int64))*pointer_1)(pointer_1[4], &value_137, 16);
                        buffer_3[0] = value_26 + 24;
                        if (value_26 != 16)
                            return 0;
                        value_146 = 40;
                        drwav_guid_equal = drwav__guid_equal(&value_137, &wav_data_3483020);
                        pointer_3 = pointer_6;
                        LOW8(value_7) = 1;
                        if (!drwav_guid_equal)
                            return value_2;
                        goto LABEL_21;
                    case 4LL:
                        pointer_3 = pointer_6;
                        goto LABEL_48;
                    default:
                        return value_2;
                    }
                }
            }
            return value_2;
        }
        goto LABEL_390;
    case 'R':
        value_4 = (value_162 ^ 0x49 | value_163 ^ 0x46) == 0;
        value_5 = 0;
        if (value_164 != 70 || !value_4) {
            value_5 = 1;
            if (value_164 != 88 || !value_4) {
                value_2 = 0;
                value_5 = 3;
                if (value_162 ^ 0x46 | value_163 ^ 0x36 | value_164 ^ 0x34)
                    return value_2;
            }
        }
        pointer_4 = pointer_1 + 9;
        *((uint32 *)pointer_1 + 18) = value_5;
        value_6 = 4;
    LABEL_15:
        if (!*pointer_1)
            goto LABEL_390;
        if (((int64 (*)(uint64, uint64 *, int64))*pointer_1)(pointer_1[4], &value_137, 4) != 4 ||
            *pointer_4 >= 2u && (*pointer_4 != 3 || (uint32)value_137 != -1))
            return 0;
        if (!*pointer_1)
            goto LABEL_390;
        vector_1.m128i_i64[0] = ((int64 (*)(uint64, Vec256 *, int64))*pointer_1)(pointer_1[4], &vector_6, 4);
        value_146 = vector_1.m128i_i64[0] + value_6 + 4;
        buffer_3[0] = value_146;
        if (vector_1.m128i_i64[0] != 4)
            return 0;
        vector_1.m128i_i64[0] = HIGH8(vector_6.m256_f32[0]);
        pointer_7 = pointer_4;
        LOW8(value_7) = 1;
        value_2 = 0;
        if (v_pinsrb(v_pinsrb((Vec128)LOW32(vector_6.m256_f32[0]), (Vec128)BYTE2(vector_6.m256_f32[0]), 2), vector_1, 3).m128i_u32[0] !=
            1163280727)
            return value_2;
        break;
    default:
        return value_2;
    }
LABEL_21:
    value_148 = value_7;
    value_8 = (uint32)*pointer_7;
    if ((uint32)value_8 != 3) {
        value_156 = value_1;
        value_21 = 0;
        value_152 = 0;
        goto LABEL_61;
    }
    value_9 = *pointer_1;
    value_10 = pointer_1[4];
    pointer_6 = pointer_3;
    if ((uint32)drwav__read_chunk_header(value_9, value_10, 3, buffer_3, &value_137))
        return 0;
    if ((uint32)value_137 != 875983716)
        return 0;
    value_11 = value_138;
    value_12 = value_139;
    if (!((uint32 (*)(uint64, int64, int64))pointer_1[2])(pointer_1[4], 8, 1))
        return 0;
    value_13 = (int64 (*)(int64, Vec256 *, int64))*pointer_1;
    if (!*pointer_1)
        goto LABEL_390;
    value_14 = pointer_1[4];
    value_155 = buffer_3[0];
    if (value_13(value_14, &vector_6, 8) != 8)
        return 0;
    value_15 = (int64 (*)(int64, Vec256 *, int64))*pointer_1;
    if (!*pointer_1)
    LABEL_390:
        assert_fail("drwav__on_read", "../tools/airplay_rx/../../vendor/dr_libs/dr_wav.h", 2065, "onRead != ((void *)0)");
    value_16 = pointer_1[4];
    value_152 = *(uint64 *)vector_6.m256_f32;
    value_146 = value_15(value_16, &vector_6, 8);
    if (value_146 != 8)
        return 0;
    value_17 = value_12 + value_11;
    value_159 = value_17 - 24;
    value_160 = *(uint64 *)vector_6.m256_f32;
    if (value_17 != 24) {
        LOW32(value_18) = value_159;
        value_19 = pointer_1[4];
        value_165 = pointer_1[2];
        value_20 = value_159 >> 31;
        if (value_159 >> 31) {
            value_18 = value_159;
            do {
                if (!((uint32 (*)(int64, int64, int64, uint64))value_165)(value_19, 0x7FFFFFFF, 1, value_20))
                    return 0;
                value_18 -= 0x7FFFFFFFLL;
            } while (value_18 > 0x7FFFFFFF);
        }
        if (!((uint32 (*)(int64, uint64, int64, uint64))value_165)(value_19, (uint32)value_18, 1, value_20))
            return 0;
    }
    value_156 = value_1;
    pointer_3 = pointer_6;
    value_21 = value_160;
    buffer_3[0] = value_159 + value_155 + 16 + value_146;
    value_146 = buffer_3[0];
    value_8 = (uint32)*pointer_7;
LABEL_61:
    *(uint64 *)&wide_1 = 0;
    wide_4 = 0u;
    memset(&vector_7, 0, sizeof(vector_7));
    memset(&vector_6, 0, sizeof(vector_6));
    value_24 = *pointer_1;
    value_25 = pointer_1[4];
    if (((uint32)value_8 == 3 || !(uint32)value_8) && (value_154 & 3) == 2) {
        *(uint64 *)vector_6.m256_f32 = *pointer_1;
        *(uint64 *)&vector_6.m256_f32[2] = pointer_1[2];
        amount_1 = vector_6.m256_f32[2];
        LOW8(amount_1) = 1;
        *(uint64 *)&vector_6.m256_f32[4] = value_25;
        amount_5 = amount_1;
    } else {
        amount_5 = 0.0;
    }
    if ((uint32)drwav__read_chunk_header(value_24, value_25, value_8, buffer_3, &value_137)) {
        value_147 = 0;
        value_155 = 0;
        value_151 = 0;
        value_159 = 0;
        goto LABEL_76;
    }
    LOW32(wide_1) = 102;
    DWORD1(wide_1) = 102;
    DWORD2(wide_1) = 102;
    HIGH32(wide_1) = 102;
    pointer_6 = pointer_3;
    value_155 = 0;
    value_159 = 0;
    value_147 = 0;
    value_151 = 0;
    wide_3 = wide_1;
    value_157 = (value_154 & 1) == 0 && value_149 != 0;
    value_158 = !(LOW8(amount_5) & ((value_154 & 1) == 0));
    while (2) {
        value_28 = value_21;
        value_165 = value_138;
        if (value_157 && value_149(pointer_6, *pointer_1, pointer_1[2], pointer_1[4], &value_137, *((uint32 *)pointer_1 + 18), buffer_1)) {
            value_29 = (uint32 (*)(int64, int64, int64))pointer_1[2];
            value_30 = pointer_1[4];
            value_31 = buffer_3[0];
            value_32 = 0;
            if (buffer_3[0] >= 0x80000000) {
                value_33 = (uint32 (*)(int64, int64, int64))pointer_1[2];
                if (!value_29(pointer_1[4], 0x7FFFFFFF, 0))
                    return 0;
                for (value_31 -= 0x7FFFFFFFLL; value_31 >= 0x80000000; value_31 -= 0x7FFFFFFFLL) {
                    if (!value_33(value_30, 0x7FFFFFFF, 1))
                        return 0;
                }
                value_32 = 1;
                value_29 = value_33;
            }
            if (!value_29(value_30, (uint32)value_31, value_32))
                return 0;
        }
        pointer_5 = pointer_7;
        value_34 = (uint32)*pointer_7;
        switch (*pointer_7) {
        case 0:
        case 1:
        case 3:
            wide_1 = value_137;
            if ((uint32)value_137 == 544501094)
                goto LABEL_125;
            if ((uint32)value_34 != 2) {
                if (((BYTE1(value_137) == 97) & v_pcmpeqb((Vec128)value_137, (Vec128)wav_block_ab6ec0).m128i_u8[2] &
                     ((uint8)value_137 == 100 && BYTE3(value_137) == 97)) != 0)
                    goto LABEL_142;
                if ((uint32)value_34 > 3 ||
                    (wide_1 = (int128)AS(long, v_pmovsxbq(v_pcmpeqb(v_psrld((Vec128)value_137, 16), (Vec128)wav_block_ab83a0))),
                     value_35 = mm_movemask_pd((Vec128)wide_1),
                     ((value_35 >> 1) & value_35 & (BYTE1(value_137) == 97) & v_pcmpeqb((Vec128)value_137, (Vec128)wide_3).m128i_u8[0]) ==
                         0)) {
                LABEL_157:
                    if (LOW8(amount_5)) {
                        if (value_156 && value_138 > value_141)
                            return 0;
                        drwav__metadata_process_chunk(&vector_6, &value_137);
                        if (!(uint32)drwav__seek_forward(pointer_1[2], buffer_3[0], pointer_1[4]))
                            goto LABEL_288;
                    }
                    value_65 = value_139 + value_165;
                    if (value_65) {
                        value_66 = pointer_1[4];
                        value_67 = value_139 + value_165;
                        value_68 = value_65 >> 31;
                        value_165 = pointer_1[2];
                        if (value_65 >> 31) {
                            while (((uint32 (*)(int64, int64, int64, uint64))value_165)(value_66, 0x7FFFFFFF, 1, value_68)) {
                                value_65 -= 0x7FFFFFFFLL;
                                if (value_65 <= 0x7FFFFFFF)
                                    goto LABEL_165;
                            }
                            goto LABEL_288;
                        }
                    LABEL_165:
                        value_69 = ((int64 (*)(int64, uint64, int64, uint64))value_165)(value_66, (uint32)value_65, 1, value_68);
                        value_65 = value_67;
                        if (!value_69)
                            goto LABEL_288;
                    }
                    value_60 = buffer_3[0] + value_65;
                    goto LABEL_167;
                }
                if ((uint32)value_34 >= 2) {
                    value_37 = value_165;
                } else {
                    if (value_165 < 4)
                        return 0;
                    if (!*pointer_1)
                        goto LABEL_390;
                    value_36 = ((int64 (*)(uint64, uint8 *, int64))*pointer_1)(pointer_1[4], buffer_2, 4);
                    buffer_3[0] += value_36;
                    if (value_36 != 4)
                        return 0;
                    value_37 = value_165 - 4;
                    if (*pointer_5 == 4 || *pointer_5 == 1)
                        value_28 = swap_bytes32(*(uint32 *)buffer_2);
                    else
                        value_28 = *(uint32 *)buffer_2;
                }
                goto LABEL_136;
            }
        LABEL_121:
            *(uint64 *)&amount_2 = HIGH32(value_137);
            amount_3 = amount_4;
            if ((uint8)wide_1 == 102) {
                vector_4 =
                    v_pcmpeqb(v_pblendvb(v_psllq((Vec128)HIGH32(value_137), 24),
                                         v_pshufb(v_punpcklbw((Vec128)wide_1, (Vec128) * (uint64 *)&amount_4), (Vec128)wav_block_ab91a0),
                                         (Vec128)0xFF00000000FFFFFFLL),
                              (Vec128)wav_block_ab7900);
                vector_5 =
                    v_psllw(v_punpckhqdq(v_pshufb((Vec128)(*(uint128 *)&vector_4 &
                                                           *(uint128 *)&PUT_DOWN(v_pcmpeqb(v_psrlq((Vec128) * (uint64 *)&amount_4, 8),
                                                                                           (Vec128)wav_block_ab95c0))),
                                                  (Vec128)wav_block_ab7b40),
                                         v_pmovzxbw(vector_4)),
                            15);
                if ((uint8)mm_movemask_epi8(v_packsswb(vector_5, vector_5)) == 0xFF && *(uint16 *)((char *)&amount_4 + 5) == 0xDB8E &&
                    HIGH8(amount_4) == 0x8A) {
                LABEL_125:
                    value_38 = 1;
                    if (value_138 < 0x10) {
                        value_21 = value_28;
                        goto LABEL_91;
                    }
                    value_40 = ((int64 (*)(uint64, int *, int64))*pointer_1)(pointer_1[4], &value_142, 16);
                    LOW8(value_41) = 1;
                    value_21 = value_28;
                    value_155 = value_41;
                    if (value_40 != 16)
                        goto LABEL_285;
                    value_42 = buffer_3[0];
                    value_43 = buffer_3[0] + 16LL;
                    buffer_3[0] += 16LL;
                    if (*pointer_5 == 4 || *pointer_5 == 1) {
                        _AX = value_142;
                        _CX = HIGH16(value_142);
                        *(uint16 *)((char *)&buffer_1 + 0) = __builtin_bswap16(_AX);
                        *(uint16 *)((char *)&buffer_1 + 2) = __builtin_bswap16(_CX);
                        *(uint64 *)&buffer_1[4] = JOIN64(swap_bytes32(HIGH32(value_143)), swap_bytes32(value_143));
                        _AX = value_144;
                        *(uint16 *)((char *)&buffer_1 + 12) = __builtin_bswap16(_AX);
                        _AX = __builtin_bswap16(*(uint16 *)((char *)&value_145 + 0));
                    } else {
                        *(uint32 *)buffer_1 = value_142;
                        *(uint64 *)&buffer_1[4] = value_143;
                        _AX = value_145;
                        *(uint16 *)&buffer_1[12] = value_144;
                    }
                    *(uint16 *)&buffer_1[14] = _AX;
                    *(uint64 *)&wide_1 = 0;
                    memset(&buffer_1[16], 0, 24);
                    if (value_138 >= 0x11) {
                        if (((int64 (*)(uint64, uint16 *, int64))*pointer_1)(pointer_1[4], &value_153, 2) != 2)
                            goto LABEL_285;
                        value_72 = value_42 + 18;
                        buffer_3[0] = value_72;
                        if (*pointer_7 == 4 || *pointer_7 == 1)
                            _AX = __builtin_bswap16(*(uint16 *)((char *)&value_153 + 0));
                        else
                            _AX = value_153;
                        *(uint16 *)&buffer_1[16] = _AX;
                        if (_AX) {
                            if (*(uint16 *)buffer_1 == 0xFFFE && _AX != 22)
                                goto LABEL_285;
                            if (*(uint16 *)buffer_1 == 0xFFFE) {
                                value_85 = ((int64 (*)(uint64, uint8 *, uint64))*pointer_1)(pointer_1[4], buffer_2, _AX);
                                value_86 = *(uint16 *)&buffer_1[16];
                                if (value_85 != *(uint16 *)&buffer_1[16])
                                    goto LABEL_285;
                                if (*pointer_7 == 4 || *pointer_7 == 1) {
                                    _AX = *(uint16 *)buffer_2;
                                    *(uint16 *)((char *)&buffer_1 + 18) = __builtin_bswap16(_AX);
                                    value_87 = swap_bytes32(*(uint32 *)&buffer_2[2]);
                                } else {
                                    *(uint16 *)&buffer_1[18] = *(uint16 *)buffer_2;
                                    value_87 = *(uint32 *)&buffer_2[2];
                                }
                                *(uint32 *)&buffer_1[20] = value_87;
                                *(uint64 *)&wide_1 = *(uint64 *)&buffer_2[6];
                                *(uint128 *)&buffer_1[24] = *(uint128 *)&buffer_2[6];
                            } else {
                                if (!((uint32 (*)(uint64, uint64, int64))pointer_1[2])(pointer_1[4], _AX, 1))
                                    goto LABEL_285;
                                value_86 = *(uint16 *)&buffer_1[16];
                            }
                            value_72 += value_86;
                            value_88 = value_86 + 18;
                            buffer_3[0] = value_72;
                        } else {
                            value_88 = 18;
                        }
                        value_99 = value_138 - value_88;
                        if (value_138 - value_88 > 0x7FFFFFFF ||
                            !((uint32 (*)(uint64, uint64, int64))pointer_1[2])(pointer_1[4], (uint32)value_99, 1)) {
                        LABEL_285:
                            value_38 = 1;
                            goto LABEL_91;
                        }
                        value_43 = value_99 + value_72;
                        buffer_3[0] = value_99 + value_72;
                    }
                    value_100 = value_139;
                    value_38 = 6;
                    if (value_139) {
                        value_101 = (uint32 (*)(int64, uint64, int64))pointer_1[2];
                        value_102 = pointer_1[4];
                        if ((value_139 & 0x80000000) == 0) {
                        LABEL_283:
                            if (value_101(value_102, (uint32)value_100, 1)) {
                                value_38 = 6;
                                buffer_3[0] = value_139 + value_43;
                            } else {
                                value_38 = 5;
                            }
                        } else {
                            value_160 = value_21;
                            while (1) {
                                value_103 = value_101;
                                if (!value_101(value_102, 0x7FFFFFFF, 1))
                                    break;
                                value_100 -= 0x7FFFFFFFLL;
                                value_101 = value_103;
                                if (value_100 <= 0x7FFFFFFF) {
                                    value_21 = value_160;
                                    goto LABEL_283;
                                }
                            }
                            value_21 = value_160;
                            value_38 = 5;
                        }
                    }
                LABEL_91:
                    if (value_38 != 6) {
                        if (value_38 == 5)
                            goto LABEL_76;
                        return 0;
                    }
                LABEL_92:
                    if ((uint32)drwav__read_chunk_header(*pointer_1, pointer_1[4], *((uint32 *)pointer_1 + 18), buffer_3, &value_137))
                        goto LABEL_76;
                    continue;
                }
            }
            wide_1 = *(uint128 *)&PUT_DOWN(
                         v_punpcklqdq(v_punpckldq((Vec128)wide_1, (Vec128)HIGH32(value_137)), (Vec128) * (uint64 *)&amount_4)) ^
                     wav_block_ab8230;
            if (!v_ptestz((Vec128)wide_1, (Vec128)wide_1)) {
                if (!(uint32)drwav__guid_equal(&value_137, &wav_data_3483030))
                    goto LABEL_157;
                if (value_165 < 8)
                    return 0;
                if (!*pointer_1)
                    goto LABEL_390;
                value_44 = ((int64 (*)(uint64, uint8 *, int64, double, double, double))*pointer_1)(pointer_1[4], buffer_2, 8,
                                                                                                   *(double *)&wide_1, amount_2, amount_3);
                buffer_3[0] += value_44;
                if (value_44 != 8)
                    return 0;
                value_28 = *(uint64 *)buffer_2;
                value_37 = value_165 - 8;
            LABEL_136:
                value_89 = value_37 + value_139 == 0;
                value_45 = value_37 + value_139;
                value_21 = value_28;
                if (!value_89) {
                    value_46 = pointer_1[4];
                    value_47 = value_45;
                    value_48 = value_45 >> 31;
                    value_165 = pointer_1[2];
                    if (value_45 >> 31) {
                        while (((uint32 (*)(int64, int64, int64, uint64))value_165)(value_46, 0x7FFFFFFF, 1, value_48)) {
                            value_45 -= 0x7FFFFFFFLL;
                            if (value_45 <= 0x7FFFFFFF)
                                goto LABEL_140;
                        }
                        goto LABEL_76;
                    }
                LABEL_140:
                    value_49 = ((int64 (*)(int64, uint64, int64, uint64))value_165)(value_46, (uint32)value_45, 1, value_48);
                    value_45 = value_47;
                    if (!value_49)
                        goto LABEL_76;
                }
                buffer_3[0] += value_45;
                goto LABEL_92;
            }
        LABEL_142:
            value_50 = value_152;
            value_51 = value_165;
            value_52 = buffer_3[0];
            if ((uint32)value_34 != 3)
                value_50 = value_165;
            pointer_1[18] = buffer_3[0];
            value_152 = value_50;
            value_53 = (uint32)value_34 < 2 && value_50 == 0xFFFFFFFF;
            LOW8(value_34) = 1;
            value_159 = value_34;
            value_151 = value_53;
            if (value_53 || value_158)
                goto LABEL_288;
            value_54 = value_139;
            value_55 = value_139 + value_51;
            if (!value_55) {
            LABEL_150:
                LOW8(value_54) = 1;
                value_60 = value_52 + value_55;
                value_159 = value_54;
            LABEL_167:
                buffer_3[0] = value_60;
                value_21 = value_28;
                goto LABEL_92;
            }
            value_56 = pointer_1[2];
            value_57 = pointer_1[4];
            value_58 = value_55;
            value_150 = value_52;
            value_59 = value_55 >> 31;
            value_165 = value_56;
            if (!(value_55 >> 31)) {
            LABEL_149:
                value_54 = ((int64 (*)(int64, uint64, int64, uint64))value_165)(value_57, (uint32)value_55, 1, value_59);
                value_52 = value_150;
                value_55 = value_58;
                if (!(uint32)value_54)
                    goto LABEL_288;
                goto LABEL_150;
            }
            while (((uint32 (*)(int64, int64, int64, uint64))value_165)(value_57, 0x7FFFFFFF, 1, value_59)) {
                value_55 -= 0x7FFFFFFFLL;
                if (value_55 <= 0x7FFFFFFF)
                    goto LABEL_149;
            }
        LABEL_288:
            value_21 = value_28;
        LABEL_76:
            value_2 = 0;
            if (!(uint8)value_155 || !(uint8)value_159 || (uint32)(*(uint32 *)&buffer_1[4] - 384001) < 0xFFFA2400 ||
                (uint16)(*(uint16 *)&buffer_1[2] - 257) < 0xFF00u || (uint16)(*(uint16 *)&buffer_1[14] - 65) < 0xFFC0u ||
                !*(uint16 *)&buffer_1[12]) {
                return 0;
            }
            _ECX = *(uint16 *)buffer_1;
            value_27 = *pointer_7;
            if (*(uint16 *)buffer_1 == 0xFFFE) {
                if (value_27 == 4 || value_27 == 1)
                    _CX = __builtin_bswap16(*(uint16 *)((char *)&buffer_1 + 24));
                else
                    _ECX = *(uint16 *)&buffer_1[24];
            }
            if (value_27 <= 3 && value_27 != 2) {
                value_104 = 0;
                if ((uint16)_ECX == 17)
                    value_104 = value_21;
                if ((uint16)_ECX != 2)
                    value_21 = value_104;
            }
            if (value_156) {
                value_105 = value_141 - pointer_1[18];
                value_106 = value_152;
                if (value_141 >= pointer_1[18]) {
                    LOW32(pointer_7) = _ECX;
                    if (value_152 >= value_105)
                        value_106 = value_105;
                    if (value_151)
                        value_106 = value_105;
                    goto LABEL_307;
                }
                return 0;
            }
            value_106 = value_152;
            LOW32(pointer_7) = _ECX;
            if ((value_154 & 1) == 0 && value_151) {
                value_106 = 0;
                do {
                    value_107 =
                        ((int64 (*)(uint64, uint64 *, int64, double))*pointer_1)(pointer_1[4], &value_137, 4096, *(double *)&wide_1);
                    value_106 += value_107;
                } while (value_107 > 0xFFF);
            }
        LABEL_307:
            if (((DWORD2(wide_4) != 0) & LOW8(amount_5)) == 1) {
                value_108 = value_146;
                if (!(uint32)drwav__seek_forward(pointer_1[2], value_146, pointer_1[4]))
                    return 0;
                buffer_3[0] = value_108;
                if ((uint32)drwav__metadata_alloc(&vector_6, (int64)(pointer_1 + 5)))
                    return 0;
                LOW32(vector_6.m256_f32[6]) = 1;
                pointer_6 = pointer_1 + 5;
                if (!(uint32)drwav__read_chunk_header(*pointer_1, pointer_1[4], *((uint32 *)pointer_1 + 18), buffer_3, &value_137)) {
                    value_152 = value_106;
                    do {
                        drwav_metadata_process_chunk = drwav__metadata_process_chunk(&vector_6, &value_137);
                        if (*(uint64 *)&vector_7.m256_f32[4] == DWORD2(wide_4))
                            break;
                        value_149 = (int64 (*)(uint64 *, uint64, uint64, uint64, uint64 *, uint64, uint8 *))pointer_1[4];
                        value_116 = value_139 + value_138 - drwav_metadata_process_chunk;
                        if (value_116) {
                            value_117 = (uint32 (*)(uint64, uint64, uint64, double))pointer_1[2];
                            if (value_116 >> 31) {
                                while (value_117(value_149, 0x7FFFFFFF, 1, *(double *)&wide_1)) {
                                    value_116 -= 0x7FFFFFFFLL;
                                    if (value_116 <= 0x7FFFFFFF)
                                        goto LABEL_329;
                                }
                            LABEL_359:
                                if ((uint64)wide_4) {
                                    value_122 = (void (*)(uint64, uint64, double))pointer_1[8];
                                    if (value_122)
                                        value_122(wide_4, *pointer_6, *(double *)&wide_1);
                                }
                                return 0;
                            }
                        LABEL_329:
                            if (!((uint32 (*)(uint64, uint64, uint64))value_117)(value_149, (uint32)value_116, 1))
                                goto LABEL_359;
                            value_149 = (int64 (*)(uint64 *, uint64, uint64, uint64, uint64 *, uint64, uint8 *))pointer_1[4];
                        }
                        value_106 = value_152;
                    } while (!(uint32)drwav__read_chunk_header(*pointer_1, value_149, *((uint32 *)pointer_1 + 18), buffer_3, &value_137));
                }
                pointer_1[23] = wide_4;
                *((uint32 *)pointer_1 + 48) = LOW32(vector_7.m256_f32[4]);
            }
            if ((value_154 & 1) == 0 && !(uint32)drwav__seek_forward(pointer_1[2], pointer_1[18], pointer_1[4]))
                goto LABEL_354;
            value_109 = (uint16)pointer_7;
            *(uint64 *)((char *)pointer_1 + 108) = *(uint64 *)&buffer_1[32];
            value_110 = value_109;
            wide_2 = *(uint128 *)&buffer_1[16];
            *(uint64 *)&wide_1 = *(uint64 *)buffer_1;
            *(uint128 *)((char *)pointer_1 + 76) = *(uint128 *)buffer_1;
            *(uint128 *)((char *)pointer_1 + 92) = wide_2;
            *((uint32 *)pointer_1 + 29) = *(uint32 *)&buffer_1[4];
            value_111 = *(uint16 *)&buffer_1[2];
            *((uint16 *)pointer_1 + 60) = *(uint16 *)&buffer_1[2];
            value_112 = *(uint16 *)&buffer_1[14];
            *((uint16 *)pointer_1 + 61) = *(uint16 *)&buffer_1[14];
            *((uint16 *)pointer_1 + 62) = value_109;
            if (value_109 != 2 && value_109 != 17) {
                if ((value_112 & 7) != 0)
                    value_113 = *((uint16 *)pointer_1 + 44);
                else
                    value_113 = (value_112 * (uint32) * ((uint16 *)pointer_1 + 39)) >> 3;
                value_114 = value_109;
                if ((value_109 & 0xFFFE) == 6) {
                    if (!value_113 || value_113 != *((uint16 *)pointer_1 + 39))
                        goto LABEL_340;
                } else if (!value_113) {
                    goto LABEL_340;
                }
                if (HIGH32(value_106))
                    value_115 = value_106 % value_113;
                else
                    value_115 = (uint32)value_106 % value_113;
                value_106 -= value_115;
            LABEL_340:
                value_109 = value_114;
            }
            pointer_1[19] = value_106;
            pointer_1[17] = value_106;
            if (!value_21) {
                value_21 = value_147;
                if (!value_147) {
                    if ((value_112 & 7) != 0)
                        value_121 = *((uint16 *)pointer_1 + 44);
                    else
                        value_121 = (value_112 * (uint32) * ((uint16 *)pointer_1 + 39)) >> 3;
                    if ((value_109 & 0xFFFE) == 6) {
                        if (value_121 && value_121 == *((uint16 *)pointer_1 + 39)) {
                            if (HIGH32(value_106))
                                value_21 = value_106 / value_121;
                            else
                                value_21 = (uint32)value_106 / value_121;
                            goto LABEL_343;
                        }
                    LABEL_371:
                        value_119 = pointer_1[23];
                        if (!value_119)
                            return value_2;
                        value_120 = (void (*)(int64, uint64, double))pointer_1[8];
                        if (!value_120)
                            return value_2;
                    LABEL_356:
                        value_120(value_119, pointer_1[5], *(double *)&wide_1);
                        return 0;
                    }
                    if (!value_121)
                        goto LABEL_371;
                    value_123 = HIGH32(value_106);
                    if (HIGH32(value_106))
                        value_124 = value_106 / value_121;
                    else
                        value_124 = (uint32)value_106 / value_121;
                    pointer_1[16] = value_124;
                    if (value_109 == 17) {
                        if (value_123)
                            value_126 = value_106 / *(uint16 *)&buffer_1[12];
                        else
                            value_126 = (uint32)value_106 / *(uint16 *)&buffer_1[12];
                        value_132 = (value_126 * *(uint16 *)&buffer_1[12] < value_106) + value_126;
                        value_133 = 4 * value_132 * value_111;
                        value_128 = value_106 <= value_133;
                        value_134 = value_106 - value_133;
                        if (value_128)
                            goto LABEL_354;
                        value_135 = 2 * value_134;
                        if ((2 * value_134) >> 32)
                            value_136 = value_135 / value_111;
                        else
                            value_136 = (uint32)value_135 / (uint32)value_111;
                        value_131 = value_132 + value_136;
                        goto LABEL_394;
                    }
                    if (value_110 != 2)
                        goto LABEL_346;
                    if (value_123)
                        value_125 = value_106 / *(uint16 *)&buffer_1[12];
                    else
                        value_125 = (uint32)value_106 / *(uint16 *)&buffer_1[12];
                    value_127 = 6 * value_111 * ((value_125 * *(uint16 *)&buffer_1[12] < value_106) + value_125);
                    value_128 = value_106 <= value_127;
                    value_129 = value_106 - value_127;
                    if (!value_128) {
                        value_130 = 2 * value_129;
                        if ((2 * value_129) >> 32)
                            value_131 = value_130 / value_111;
                        else
                            value_131 = (uint32)value_130 / (uint32)value_111;
                    LABEL_394:
                        pointer_1[16] = value_131;
                        if ((uint16)value_111 < 3u)
                            goto LABEL_346;
                    }
                LABEL_354:
                    value_119 = pointer_1[23];
                    if (!value_119)
                        return 0;
                    value_120 = (void (*)(int64, uint64, double))pointer_1[8];
                    if (!value_120)
                        return 0;
                    goto LABEL_356;
                }
            }
        LABEL_343:
            pointer_1[16] = value_21;
            if ((value_109 == 2 || value_110 == 17) && (uint16)value_111 >= 3u)
                goto LABEL_354;
        LABEL_346:
            if ((value_112 & 7) != 0)
                value_118 = *((uint16 *)pointer_1 + 44);
            else
                value_118 = (value_112 * (uint32) * ((uint16 *)pointer_1 + 39)) >> 3;
            if ((value_109 & 0xFFFE) != 6) {
                value_2 = 1;
                if (value_118)
                    return value_2;
                goto LABEL_354;
            }
            if (!value_118)
                goto LABEL_354;
            value_2 = 1;
            if (value_118 != *((uint16 *)pointer_1 + 39))
                goto LABEL_354;
            return value_2;
        case 2:
            wide_1 = value_137;
            goto LABEL_121;
        case 4:
            *(uint64 *)&wide_1 = value_137;
            if ((uint32)value_137 == 1296912195) {
                extended_to_s64 = value_138;
                if ((uint8)value_148) {
                    value_38 = 1;
                    value_39 = 18;
                    if (value_138 != 18)
                        goto LABEL_268;
                } else {
                    value_39 = 24;
                    value_38 = 1;
                    if (value_138 < 0x18) {
                    LABEL_268:
                        LOW8(extended_to_s64) = 1;
                        value_21 = value_28;
                        value_155 = extended_to_s64;
                        goto LABEL_91;
                    }
                }
                if (!*pointer_1)
                    goto LABEL_390;
                extended_to_s64 = ((int64 (*)(uint64, uint8 *, int64))*pointer_1)(pointer_1[4], buffer_2, value_39);
                value_38 = 1;
                value_70 = extended_to_s64 + buffer_3[0];
                buffer_3[0] += extended_to_s64;
                if (extended_to_s64 != value_39)
                    goto LABEL_268;
                value_140 = value_70;
                if (*pointer_7 == 4 || *pointer_7 == 1) {
                    _AX = __builtin_bswap16(*(uint16 *)((char *)&buffer_2 + 0));
                    _R12W = __builtin_bswap16(*(uint16 *)((char *)&buffer_2 + 6));
                    LOW16(value_155) = _AX;
                    value_71 = swap_bytes32(*(uint32 *)&buffer_2[2]);
                } else {
                    _R12 = *(uint16 *)&buffer_2[6];
                    LOW16(value_155) = *(uint16 *)buffer_2;
                    value_71 = *(uint32 *)&buffer_2[2];
                }
                value_150 = value_71;
                extended_to_s64 = ((int64 (*)())drwav__aiff_extended_to_s64)(&buffer_2[8], buffer_2, 1);
                if (HIGH32(extended_to_s64)) {
                    value_38 = 1;
                    goto LABEL_268;
                }
                value_84 = 1;
                if (!(uint8)value_148) {
                    switch (buffer_2[18]) {
                    case 'A':
                        if (buffer_2[19] != 76 || buffer_2[20] != 65)
                            goto LABEL_269;
                        value_84 = 6;
                        goto LABEL_247;
                    case 'F':
                        value_90 = buffer_2[20];
                        value_91 = buffer_2[21];
                        value_84 = 3;
                        value_92 = buffer_2[20];
                        value_93 = buffer_2[21];
                        value_94 = buffer_2[19] ^ 0x4C;
                        goto LABEL_232;
                    case 'N':
                        if (buffer_2[19] != 79 || buffer_2[20] != 78)
                            goto LABEL_269;
                        value_89 = buffer_2[21] == 69;
                        goto LABEL_254;
                    case 'U':
                        if (buffer_2[19] != 76 || buffer_2[20] != 65)
                            goto LABEL_269;
                        value_84 = 7;
                    LABEL_247:
                        value_89 = buffer_2[21] == 87;
                        goto LABEL_254;
                    case 'a':
                        if (buffer_2[19] != 108 || buffer_2[20] != 97)
                            goto LABEL_269;
                        value_89 = buffer_2[21] == 119;
                        value_84 = 6;
                        goto LABEL_254;
                    case 'f':
                        value_90 = buffer_2[20];
                        value_91 = buffer_2[21];
                        value_84 = 3;
                        value_92 = buffer_2[20];
                        value_93 = buffer_2[21];
                        value_94 = buffer_2[19] ^ 0x6C;
                    LABEL_232:
                        if (!(value_94 | value_92 ^ 0x33 | value_93 ^ 0x32))
                            break;
                        value_89 = (value_90 ^ 0x36 | value_94 | value_91 ^ 0x34) == 0;
                        goto LABEL_254;
                    case 'r':
                        if (buffer_2[19] != 97 || buffer_2[20] != 119)
                            goto LABEL_269;
                        value_38 = 1;
                        if (buffer_2[21] != 32)
                            goto LABEL_268;
                        if (_R12 == 8)
                            *((uint8 *)pointer_1 + 405) = 1;
                        break;
                    case 's':
                        if (buffer_2[19] != 111 || buffer_2[20] != 119)
                            goto LABEL_269;
                        value_38 = 1;
                        if (buffer_2[21] != 116)
                            goto LABEL_268;
                        *((uint8 *)pointer_1 + 404) = 1;
                        break;
                    case 'u':
                        if (buffer_2[19] != 108 || buffer_2[20] != 97)
                            goto LABEL_269;
                        value_89 = buffer_2[21] == 119;
                        value_84 = 7;
                    LABEL_254:
                        value_38 = 1;
                        if (value_89)
                            break;
                        goto LABEL_268;
                    default:
                    LABEL_269:
                        value_38 = 1;
                        goto LABEL_268;
                    }
                }
                *(uint16 *)buffer_1 = value_84;
                value_160 = value_28;
                value_95 = (_R12 + 7) & 0xFFF8;
                *(uint16 *)&buffer_1[2] = value_155;
                *(uint32 *)&buffer_1[4] = extended_to_s64;
                *(uint16 *)&buffer_1[14] = value_95;
                *(uint16 *)&buffer_1[12] = (value_95 * (uint32)(uint16)value_155) >> 3;
                *(uint32 *)&buffer_1[8] = extended_to_s64 * *(uint16 *)&buffer_1[12];
                if ((~value_84 & 6) == 0 && (uint16)value_95 >= 9u) {
                    *(uint16 *)&buffer_1[14] = 8;
                    *(uint16 *)&buffer_1[12] = value_155;
                }
                if (!(uint8)value_148) {
                    value_165 -= value_39;
                    if (value_165) {
                        LOW32(value_96) = value_165;
                        value_97 = (uint32 (*)(int64, int64, int64))pointer_1[2];
                        value_98 = pointer_1[4];
                        if (value_165 >> 31) {
                            value_96 = value_165;
                            while (value_97(value_98, 0x7FFFFFFF, 1)) {
                                value_96 -= 0x7FFFFFFFLL;
                                if (value_96 <= 0x7FFFFFFF)
                                    goto LABEL_264;
                            }
                            goto LABEL_270;
                        }
                    LABEL_264:
                        if (!value_97(value_98, (uint32)value_96, 1)) {
                        LABEL_270:
                            extended_to_s64 = value_150;
                            value_28 = value_160;
                            value_38 = 1;
                            goto LABEL_267;
                        }
                    }
                    buffer_3[0] = value_165 + value_140;
                }
                extended_to_s64 = value_150;
                value_28 = value_160;
                value_38 = 6;
            LABEL_267:
                value_147 = extended_to_s64;
                goto LABEL_268;
            }
            if ((uint32)value_137 != 1145983827)
                goto LABEL_157;
            if (!*pointer_1)
                goto LABEL_390;
            value_61 = ((int64 (*)(uint64, uint8 *, int64))*pointer_1)(pointer_1[4], buffer_2, 8);
            value_38 = 1;
            value_62 = value_61 + buffer_3[0];
            buffer_3[0] += value_61;
            if (value_61 != 8) {
                value_21 = value_28;
            LABEL_226:
                LOW8(value_61) = 1;
                value_159 = value_61;
                goto LABEL_91;
            }
            value_63 = value_165;
            if (*pointer_7 == 4 || *pointer_7 == 1)
                value_64 = swap_bytes32(*(uint32 *)buffer_2);
            else
                value_64 = *(uint32 *)buffer_2;
            value_73 = 0;
            value_74 = value_156;
            value_75 = value_64 + value_62;
            value_160 = value_28;
            value_61 = value_165 - value_64;
            pointer_1[18] = value_64 + value_62;
            if (value_63 >= value_64)
                value_73 = value_63 - value_64;
            value_152 = value_73;
            value_156 = value_74;
            if ((value_154 & 1) != 0) {
                if (!(uint8)value_155)
                    goto LABEL_225;
                value_76 = 5;
                if (value_64) {
                    value_77 = pointer_1[4];
                    value_165 = pointer_1[2];
                    value_159 = value_77;
                    if ((int)value_64 < 0) {
                        value_61 = ((int64 (*)(uint64, int64, int64))value_165)(value_159, 0x7FFFFFFF, 1);
                        if (!(uint32)value_61)
                            goto LABEL_225;
                        if (value_64 <= 4294967294LL) {
                            LOW32(value_64) = value_64 - 0x7FFFFFFF;
                        } else {
                            value_61 = ((int64 (*)(uint64, int64, int64))value_165)(value_159, 0x7FFFFFFF, 1);
                            LOW32(value_64) = 1;
                            if (!(uint32)value_61)
                                goto LABEL_225;
                        }
                    }
                    value_61 = ((int64 (*)(uint64, uint64, int64))value_165)(value_159, (uint32)value_64, 1);
                    if ((uint32)value_61)
                        goto LABEL_223;
                LABEL_225:
                    value_21 = value_160;
                    value_38 = 1;
                    goto LABEL_226;
                }
            LABEL_223:
                value_38 = value_76;
                buffer_3[0] = value_75;
                goto LABEL_224;
            }
            value_61 = value_139;
            value_78 = value_139 + value_63 - 8;
            if (!value_78)
                goto LABEL_199;
            value_79 = pointer_1[4];
            value_80 = value_78;
            LOW32(value_81) = value_78;
            value_82 = value_78 >> 31;
            value_165 = pointer_1[2];
            value_159 = value_79;
            if (value_78 >> 31) {
                value_81 = value_78;
                while (1) {
                    value_61 = ((int64 (*)(uint64, int64, int64, uint64))value_165)(value_159, 0x7FFFFFFF, 1, value_82);
                    if (!(uint32)value_61)
                        break;
                    value_81 -= 0x7FFFFFFFLL;
                    if (value_81 <= 0x7FFFFFFF)
                        goto LABEL_198;
                }
            } else {
            LABEL_198:
                value_61 = ((int64 (*)(uint64, uint64, int64, uint64))value_165)(value_159, (uint32)value_81, 1, value_82);
                value_78 = value_80;
                if ((uint32)value_61) {
                LABEL_199:
                    value_83 = value_62 + value_78;
                    value_76 = 6;
                    value_75 = value_83;
                    goto LABEL_223;
                }
            }
            value_38 = 5;
        LABEL_224:
            value_21 = value_160;
            goto LABEL_226;
        default:
            goto LABEL_157;
        }
    }
}

// Opens a file and maps errno to a result code.
int64 drwav_fopen(uint64 *pointer_1, const char *text_1, const char *text_2) {
    int64 result;
    int value_1;
    uint32 value_2;
    void *pointer_2;

    result = 4294967294LL;
    *pointer_1 = 0;
    if (text_1) {
        if (text_2) {
            pointer_2 = fopen(text_1, text_2);
            *pointer_1 = pointer_2;
            result = 0;
            if (!pointer_2) {
                value_1 = *__error();
                result = 0xFFFFFFFFLL;
                value_2 = value_1 - 1;
                if (value_2 <= 0x58)
                    return wav_data_3483e20[value_2];
            }
        }
    }
    return result;
}

// File read callback.
uint64 drwav__on_read_stdio(FILE *stream, void *ptr_, uint64 arg_1) {
    return fread(ptr_, 1u, arg_1, stream);
}

// File write callback.
uint64 drwav__on_write_stdio(FILE *s, void *ptr_, uint64 arg_1) {
    return fwrite(ptr_, 1u, arg_1, s);
}

// Compares two 16 byte GUIDs.
int64 drwav__guid_equal(uint8 *pointer_1, uint8 *pointer_2) {
    int64 result;

    result = 0;
    if (*pointer_1 == *pointer_2 && pointer_1[1] == pointer_2[1] && pointer_1[2] == pointer_2[2] && pointer_1[3] == pointer_2[3] &&
        pointer_1[4] == pointer_2[4] && pointer_1[5] == pointer_2[5] && pointer_1[6] == pointer_2[6] && pointer_1[7] == pointer_2[7] &&
        pointer_1[8] == pointer_2[8] && pointer_1[9] == pointer_2[9] && pointer_1[10] == pointer_2[10] && pointer_1[11] == pointer_2[11] &&
        pointer_1[12] == pointer_2[12] && pointer_1[13] == pointer_2[13] && pointer_1[14] == pointer_2[14]) {
        return pointer_1[15] == pointer_2[15];
    }
    return result;
}

// Reads the next chunk's id and size.
int64 drwav__read_chunk_header(int64 (*pointer_1)(int64, int64, int64), int64 arg_1, uint32 arg_2, uint64 *pointer_2, int64 arg_3) {
    int64 value_1, result, value_2, value_4, value_5;
    uint32 value_3, value_8;
    uint64 value_6, value_7;

    if (arg_2 > 4)
        return 4294967286LL;
    if (arg_2 == 2) {
        value_4 = pointer_1(arg_1, arg_3, 16);
        result = 4294967243LL;
        if (value_4 == 16) {
            value_5 = pointer_1(arg_1, &value_7, 8);
            result = 4294967286LL;
            if (value_5 == 8) {
                value_6 = value_7;
                AT(uint64, arg_3, 16) = value_7;
                if (value_6 > 0x17) {
                    AT(uint64, arg_3, 16) = value_6 - 24;
                    AT(uint32, arg_3, 24) = value_6 & 7;
                    *pointer_2 += 24LL;
                    return 0;
                }
            }
        }
    } else {
        value_1 = pointer_1(arg_1, arg_3, 4);
        result = 4294967243LL;
        if (value_1 == 4) {
            value_2 = pointer_1(arg_1, &value_8, 4);
            result = 4294967286LL;
            if (value_2 == 4) {
                if (arg_2 == 4 || arg_2 == 1)
                    value_3 = swap_bytes32(value_8);
                else
                    value_3 = value_8;
                AT(uint64, arg_3, 16) = value_3;
                AT(uint32, arg_3, 24) = value_3 & 1;
                *pointer_2 += 8LL;
                return 0;
            }
        }
    }
    return result;
}

// Seeks forward in steps of at most 2 GB.
int64 drwav__seek_forward(int64 (*pointer_1)(int64, uint64, uint64), uint64 arg_1, int64 arg_2) {
    uint32 value_1;
    uint64 value_2;
    int64 (*value_3)(int64, uint64, uint64);

    value_1 = 0;
    LOW32(value_2) = arg_1;
    value_3 = pointer_1;
    if (arg_1 >> 31) {
        if (!(uint32)pointer_1(arg_2, 0x7FFFFFFF, 0))
            return 0;
        value_2 = arg_1 - 0x7FFFFFFF;
        value_1 = 1;
        while (value_2 >= 0x80000000) {
            value_2 -= 0x7FFFFFFFLL;
            if (!(uint32)pointer_1(arg_2, 0x7FFFFFFF, 1))
                return 0;
        }
        value_3 = pointer_1;
    }
    return value_3(arg_2, (uint32)value_2, value_1);
}

// Converts an 80 bit AIFF float to an integer.
int64 drwav__aiff_extended_to_s64(uint8 *pointer_1) {
    uint64 value_1;
    int value_2;
    int64 result, value_3;

    value_1 = swap_bytes64(AT(uint64, pointer_1, 2));
    value_2 = pointer_1[1] | ((*pointer_1 & 0x7F) << 8);
    if (!value_2 && !value_1)
        return 0;
    if (value_2 == 0x7FFF || (uint32)(value_2 - 0x3FFF) >= 0x3F) {
        value_3 = 0x7FFFFFFFFFFFFFFFLL;
        result = 0x8000000000000000LL;
    } else {
        if (value_2 == 0x3FFF)
            return 0;
        value_3 = value_1 >> (62 - pointer_1[1]);
        result = -value_3;
    }
    if (!(*pointer_1 >> 7))
        return value_3;
    return result;
}

// File seek callback.
int64 drwav__on_seek_stdio(void *pointer_1, int arg_1, int arg_2) {
    if (arg_2 != 1)
        arg_2 = 2 * (arg_2 == 2);
    return fseek(pointer_1, arg_1, arg_2) == 0;
}

// File position callback.
int64 drwav__on_tell_stdio(void *pointer_1, int64 *pointer_2) {
    int64 value_1;

    if (!pointer_1)
        assert_fail("drwav__on_tell_stdio", "../tools/airplay_rx/../../vendor/dr_libs/dr_wav.h", 5441, "pFileStdio != ((void *)0)");
    if (!pointer_2)
        assert_fail("drwav__on_tell_stdio", "../tools/airplay_rx/../../vendor/dr_libs/dr_wav.h", 5442, "pCursor != ((void *)0)");
    value_1 = ftell(pointer_1);
    if (value_1 < 0)
        return 0;
    *pointer_2 = value_1;
    return 1;
}

// ============================================================================
//  Reading And Seeking
// ============================================================================

// Reads raw little endian sample frames.
uint64 drwav_read_pcm_frames_le(int64 arg_1, uint64 arg_2, int64 arg_3) {
    uint64 value_1, value_2, value_3, value_6, value_7, value_9, value_10, value_11, value_12, value_13;
    int value_4, value_8;
    uint32 value_5, value_14;
    char buffer_1[4100];

    value_1 = 0;
    if (!arg_1)
        return value_1;
    value_2 = arg_2;
    if (!arg_2)
        return value_1;
    value_3 = AT(uint64, arg_1, 152);
    if (arg_2 >= value_3)
        value_2 = AT(uint64, arg_1, 152);
    if (!value_3)
        return 0;
    value_4 = AT(uint16, arg_1, 122);
    if ((value_4 & 7) != 0)
        value_5 = AT(uint16, arg_1, 88);
    else
        value_5 = (value_4 * (uint32)AT(uint16, arg_1, 78)) >> 3;
    if ((AT(uint16, arg_1, 124) & 0xFFFE) == 6) {
        value_1 = 0;
        if (!value_5 || value_5 != AT(uint16, arg_1, 78))
            return value_1;
        goto LABEL_14;
    }
    if (!value_5)
        return 0;
LABEL_14:
    value_14 = value_5;
    if (arg_3) {
        value_1 = (*(int64(**)(uint64, int64, uint64))arg_1)(AT(uint64, arg_1, 32), arg_3, value_2);
    } else {
        value_6 = 0;
        do {
            value_1 = value_6;
            value_7 = value_2 - value_6;
            if (value_2 <= value_1)
                break;
            if (value_7 >= 0x7FFFFFFF)
                value_7 = 0x7FFFFFFF;
            value_8 = (*(int64(**)(uint64, uint64, int64))(arg_1 + 16))(AT(uint64, arg_1, 32), (uint32)value_7, 1);
            value_6 = value_1 + value_7;
        } while (value_8);
        do {
            value_9 = value_2 - value_1;
            if (value_2 <= value_1)
                break;
            if (value_9 >= 0x1000)
                value_9 = 4096;
            value_10 = (*(int64(**)(uint64, char *, uint64))arg_1)(AT(uint64, arg_1, 32), buffer_1, value_9);
            value_1 += value_10;
        } while (value_10 >= value_9);
    }
    value_11 = AT(uint64, arg_1, 152) - value_1;
    value_12 = AT(uint64, arg_1, 136) - value_11;
    AT(uint64, arg_1, 152) = value_11;
    if (HIGH32(value_12))
        value_13 = value_12 / value_14;
    else
        value_13 = (uint32)value_12 / value_14;
    AT(uint64, arg_1, 160) = value_13;
    return value_1;
}

extern _UNKNOWN _SI;

// Reads sample frames and swaps their byte order.
// clang-format off
uint64  drwav_read_pcm_frames_be(int64 arg_1, uint64 arg_2, int64 arg_3)
{
  __int64 _RAX;
  __int64 _RDX;
  uint64 value_1, value_3, value_6, value_7, pcm_frames_le, result, value_13, value_15, value_20, value_22, value_25, value_27, value_29;
  int value_2, value_4, value_9;
  uint32 value_5, value_10, value_14;
  int64 value_8, value_11, value_12, i, value_16, value_18, value_21, value_23, value_24, value_26, value_28;
  char value_17, value_19;
  Vec256 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9;
  uint8 *pointer_1;

  value_1 = 0;
  if ( arg_1 )
  {
    if ( arg_2 )
    {
      value_2 = AT(uint16, arg_1, 124);
      value_1 = 0;
      if ( value_2 != 2 && value_2 != 17 )
      {
        value_3 = AT(uint64, arg_1, 128) - AT(uint64, arg_1, 160);
        if ( arg_2 < value_3 )
          value_3 = arg_2;
        value_4 = AT(uint16, arg_1, 122);
        if ( (value_4 & 7) != 0 )
          value_5 = AT(uint16, arg_1, 88);
        else
          value_5 = (value_4 * (uint32)AT(uint16, arg_1, 78)) >> 3;
        if ( (value_2 & 0xFFFE) == 6 )
        {
          value_1 = 0;
          if ( !value_5 || value_5 != AT(uint16, arg_1, 78) )
            goto LABEL_19;
        }
        else if ( !value_5 )
        {
LABEL_18:
          value_1 = 0;
          goto LABEL_19;
        }
        value_6 = value_5;
        value_7 = value_5 * value_3;
        if ( value_7 )
        {
          value_8 = arg_3;
          pcm_frames_le = drwav_read_pcm_frames_le(arg_1, value_7, arg_3);
          if ( HIGH32(pcm_frames_le) )
            value_1 = pcm_frames_le / value_6;
          else
            value_1 = (uint32)pcm_frames_le / (uint32)value_6;
          arg_3 = value_8;
          if ( !value_8 )
            return value_1;
          goto LABEL_20;
        }
        goto LABEL_18;
      }
    }
  }
LABEL_19:
  if ( !arg_3 )
    return value_1;
LABEL_20:
  value_9 = AT(uint16, arg_1, 122);
  if ( (value_9 & 7) != 0 )
    value_10 = AT(uint16, arg_1, 88);
  else
    value_10 = (value_9 * (uint32)AT(uint16, arg_1, 78)) >> 3;
  if ( (AT(uint16, arg_1, 124) & 0xFFFE) != 6 )
  {
    if ( !value_10 )
      return 0;
LABEL_28:
    value_11 = AT(uint16, arg_1, 120);
    value_12 = arg_3;
    value_13 = value_11 * value_1;
    value_14 = value_10 / (uint32)value_11;
    switch ( value_10 / (uint32)value_11 )
    {
      case 1u:
        return value_1;
      case 2u:
        if ( !value_13 )
          return value_1;
        if ( value_13 < 8 )
        {
          _RDX = 0;
          _RAX = value_12;
          do
          {
LABEL_83:
            _SI = *(uint16 *)(_RAX + 2 * _RDX);
            __asm { movbe   [rax+rdx*2], si }
            ++_RDX;
LABEL_82:
            ;
          }
          while ( value_13 != _RDX );
          return value_1;
        }
        _RAX = arg_3;
        if ( value_13 < 0x40 )
        {
          _RDX = 0;
          goto LABEL_63;
        }
        value_24 = 0;
        _RDX = value_13 & 0xFFFFFFFFFFFFFFC0LL;
        do
        {
          vector_1 = v256_pshufb(*(Vec256 *)(value_12 + 2 * value_24 + 32), (Vec256)wav_block_aea5c0);
          vector_2 = v256_pshufb(*(Vec256 *)(value_12 + 2 * value_24 + 64), (Vec256)wav_block_aea5c0);
          vector_3 = v256_pshufb(*(Vec256 *)(value_12 + 2 * value_24 + 96), (Vec256)wav_block_aea5c0);
          *(Vec256 *)(value_12 + 2 * value_24) = v256_pshufb(*(Vec256 *)(value_12 + 2 * value_24), (Vec256)wav_block_aea5c0);
          *(Vec256 *)(value_12 + 2 * value_24 + 32) = vector_1;
          *(Vec256 *)(value_12 + 2 * value_24 + 64) = vector_2;
          *(Vec256 *)(value_12 + 2 * value_24 + 96) = vector_3;
          value_24 += 64;
        }
        while ( _RDX != value_24 );
        if ( value_13 != _RDX )
        {
          if ( (value_13 & 0x38) == 0 )
            goto LABEL_83;
LABEL_63:
          value_25 = _RDX;
          _RDX = value_13 & 0xFFFFFFFFFFFFFFF8LL;
          do
          {
            *(Vec128 *)(value_12 + 2 * value_25) = v_pshufb(*(Vec128 *)(value_12 + 2 * value_25), (Vec128)block_ab6960);
            value_25 += 8LL;
          }
          while ( _RDX != value_25 );
          goto LABEL_82;
        }
        return value_1;
      case 3u:
        if ( value_13 )
        {
          pointer_1 = (uint8 *)(arg_3 + 2);
          do
          {
            value_19 = *(pointer_1 - 2);
            *(pointer_1 - 2) = *pointer_1;
            *pointer_1 = value_19;
            pointer_1 += 3;
            --value_13;
          }
          while ( value_13 );
        }
        return value_1;
      case 4u:
        if ( !value_13 )
          return value_1;
        if ( value_13 < 8 )
        {
          value_20 = 0;
          value_21 = value_12;
          goto LABEL_85;
        }
        value_21 = arg_3;
        if ( value_13 < 0x20 )
        {
          value_20 = 0;
          goto LABEL_70;
        }
        value_26 = 0;
        value_20 = value_13 & 0xFFFFFFFFFFFFFFE0LL;
        do
        {
          vector_4 = v256_pshufb(*(Vec256 *)(value_12 + 4 * value_26 + 32), (Vec256)block_aec8a0);
          vector_5 = v256_pshufb(*(Vec256 *)(value_12 + 4 * value_26 + 64), (Vec256)block_aec8a0);
          vector_6 = v256_pshufb(*(Vec256 *)(value_12 + 4 * value_26 + 96), (Vec256)block_aec8a0);
          *(Vec256 *)(value_12 + 4 * value_26) = v256_pshufb(*(Vec256 *)(value_12 + 4 * value_26), (Vec256)block_aec8a0);
          *(Vec256 *)(value_12 + 4 * value_26 + 32) = vector_4;
          *(Vec256 *)(value_12 + 4 * value_26 + 64) = vector_5;
          *(Vec256 *)(value_12 + 4 * value_26 + 96) = vector_6;
          value_26 += 32;
        }
        while ( value_20 != value_26 );
        if ( value_13 != value_20 )
        {
          if ( (value_13 & 0x18) == 0 )
          {
            while ( 1 )
            {
LABEL_85:
              *(uint32 *)(value_21 + 4 * value_20) = swap_bytes32(*(uint32 *)(value_21 + 4 * value_20));
              ++value_20;
LABEL_84:
              if ( value_13 == value_20 )
                return value_1;
            }
          }
LABEL_70:
          value_27 = value_20;
          value_20 = value_13 & 0xFFFFFFFFFFFFFFF8LL;
          do
          {
            *(Vec256 *)(value_12 + 4 * value_27) = v256_pshufb(*(Vec256 *)(value_12 + 4 * value_27), (Vec256)block_aec8a0);
            value_27 += 8LL;
          }
          while ( value_20 != value_27 );
          goto LABEL_84;
        }
        return value_1;
      case 8u:
        if ( !value_13 )
          return value_1;
        if ( value_13 < 4 )
        {
          value_22 = 0;
          value_23 = value_12;
          goto LABEL_87;
        }
        value_23 = arg_3;
        if ( value_13 < 0x10 )
        {
          value_22 = 0;
          goto LABEL_77;
        }
        value_28 = 0;
        value_22 = value_13 & 0xFFFFFFFFFFFFFFF0LL;
        do
        {
          vector_7 = v256_pshufb(*(Vec256 *)(value_12 + 8 * value_28 + 32), (Vec256)wav_block_aed1a0);
          vector_8 = v256_pshufb(*(Vec256 *)(value_12 + 8 * value_28 + 64), (Vec256)wav_block_aed1a0);
          vector_9 = v256_pshufb(*(Vec256 *)(value_12 + 8 * value_28 + 96), (Vec256)wav_block_aed1a0);
          *(Vec256 *)(value_12 + 8 * value_28) = v256_pshufb(*(Vec256 *)(value_12 + 8 * value_28), (Vec256)wav_block_aed1a0);
          *(Vec256 *)(value_12 + 8 * value_28 + 32) = vector_7;
          *(Vec256 *)(value_12 + 8 * value_28 + 64) = vector_8;
          *(Vec256 *)(value_12 + 8 * value_28 + 96) = vector_9;
          value_28 += 16;
        }
        while ( value_22 != value_28 );
        if ( value_13 != value_22 )
        {
          if ( (value_13 & 0xC) == 0 )
          {
            while ( 1 )
            {
LABEL_87:
              *(uint64 *)(value_23 + 8 * value_22) = swap_bytes64(*(uint64 *)(value_23 + 8 * value_22));
              ++value_22;
LABEL_86:
              if ( value_13 == value_22 )
                return value_1;
            }
          }
LABEL_77:
          value_29 = value_22;
          value_22 = value_13 & 0xFFFFFFFFFFFFFFFCLL;
          do
          {
            *(Vec256 *)(value_12 + 8 * value_29) = v256_pshufb(*(Vec256 *)(value_12 + 8 * value_29), (Vec256)wav_block_aed1a0);
            value_29 += 4LL;
          }
          while ( value_22 != value_29 );
          goto LABEL_86;
        }
        break;
      default:
        if ( value_13 )
        {
          for ( i = 0; i != value_13; ++i )
          {
            if ( value_14 >> 1 )
            {
              value_15 = 0;
              value_16 = arg_3 + value_14 * i;
              do
              {
                value_17 = AT(uint8, value_16, value_15);
                value_18 = value_14 + ~(uint32)value_15;
                *(uint8 *)(value_16 + value_15++) = AT(uint8, value_16, value_18);
                AT(uint8, value_16, value_18) = value_17;
              }
              while ( value_15 < value_14 >> 1 );
            }
          }
        }
        return value_1;
    }
    return value_1;
  }
  result = 0;
  if ( value_10 && value_10 == AT(uint16, arg_1, 78) )
    goto LABEL_28;
  return result;
}
// clang-format on

// Reads frames according to the container's byte order.
int64 drwav_read_pcm_frames(int64 arg_1, uint64 arg_2, int64 arg_3) {
    int value_1, value_2, value_4;
    int64 result;
    uint64 value_3, value_6, value_7, pcm_frames_le, value_8;
    uint32 value_5;

    value_1 = AT(uint32, arg_1, 72);
    if (value_1 == 1 || value_1 == 4 && !AT(uint8, arg_1, 404)) {
        result = drwav_read_pcm_frames_be(arg_1, arg_2, arg_3);
        if (AT(uint32, arg_1, 72) != 4)
            return result;
        goto LABEL_25;
    }
    if (!arg_2)
        goto LABEL_23;
    value_2 = AT(uint16, arg_1, 124);
    result = 0;
    if (value_2 == 2 || value_2 == 17) {
    LABEL_24:
        if (AT(uint32, arg_1, 72) != 4)
            return result;
        goto LABEL_25;
    }
    value_3 = AT(uint64, arg_1, 128) - AT(uint64, arg_1, 160);
    if (arg_2 < value_3)
        value_3 = arg_2;
    value_4 = AT(uint16, arg_1, 122);
    if ((value_4 & 7) != 0)
        value_5 = AT(uint16, arg_1, 88);
    else
        value_5 = (value_4 * (uint32)AT(uint16, arg_1, 78)) >> 3;
    if ((value_2 & 0xFFFE) != 6) {
        if (value_5)
            goto LABEL_19;
    LABEL_23:
        result = 0;
        goto LABEL_24;
    }
    result = 0;
    if (!value_5 || value_5 != AT(uint16, arg_1, 78))
        goto LABEL_24;
LABEL_19:
    value_6 = value_5;
    value_7 = value_5 * value_3;
    if (!value_7)
        goto LABEL_23;
    pcm_frames_le = drwav_read_pcm_frames_le(arg_1, value_7, arg_3);
    if (HIGH32(pcm_frames_le)) {
        result = pcm_frames_le / value_6;
        if (AT(uint32, arg_1, 72) != 4)
            return result;
    } else {
        result = (uint32)pcm_frames_le / (uint32)value_6;
        if (AT(uint32, arg_1, 72) != 4)
            return result;
    }
LABEL_25:
    if (AT(uint16, arg_1, 124) == 1 && AT(uint16, arg_1, 122) == 8 && arg_3 && !AT(uint8, arg_1, 405) && result * AT(uint16, arg_1, 120)) {
        value_8 = 0;
        do
            *(uint8 *)(arg_3 + value_8++) ^= 0x80u;
        while (value_8 < result * (uint64)AT(uint16, arg_1, 120));
    }
    return result;
}

// Seeks a WAV to a frame.
int64 drwav_seek_to_pcm_frame(int64 arg_1, uint64 arg_2) {
    int64 result, value_14, value_15, pcm_frames_s16__ima;
    uint64 value_2, value_4, value_9, value_10, value_11, value_12, value_13, value_16, value_18, value_19;
    int value_3, value_5, value_6, value_7, value_20;
    uint32 value_8;
    bool first_pcm_frame, value_17;
    int64 (*value_1)(uint64, uint64, uint64);
    uint8 buffer_1[4128];

    result = 0;
    if (arg_1) {
        value_1 = *(int64(**)(uint64, uint64, uint64))(arg_1 + 16);
        if (value_1) {
            if (!AT(uint64, arg_1, 8)) {
                value_2 = AT(uint64, arg_1, 128);
                if (!value_2)
                    return 1;
                if (arg_2 < value_2)
                    value_2 = arg_2;
                value_3 = AT(uint16, arg_1, 124);
                if (value_3 == 17 || value_3 == 2) {
                    value_4 = AT(uint64, arg_1, 160);
                    if (value_2 < value_4) {
                        value_5 = value_1(AT(uint64, arg_1, 32), AT(uint32, arg_1, 144), 0);
                        result = 0;
                        if (!value_5)
                            return result;
                        value_6 = AT(uint16, arg_1, 124);
                        if (value_6 == 17) {
                            AT(uint128, arg_1, 372) = 0u;
                            AT(uint128, arg_1, 388) = 0u;
                            AT(uint128, arg_1, 348) = 0u;
                            AT(uint128, arg_1, 364) = 0u;
                            AT(uint128, arg_1, 316) = 0u;
                            AT(uint128, arg_1, 332) = 0u;
                        } else if (value_6 == 2) {
                            AT(uint128, arg_1, 284) = 0u;
                            AT(uint128, arg_1, 300) = 0u;
                            AT(uint128, arg_1, 264) = 0u;
                            AT(uint128, arg_1, 280) = 0u;
                        }
                        AT(uint64, arg_1, 160) = 0;
                        AT(uint64, arg_1, 152) = AT(uint64, arg_1, 136);
                        value_4 = 0;
                    }
                    value_17 = value_2 <= value_4;
                    value_18 = value_2 - value_4;
                    result = 1;
                    if (!value_17) {
                        while (value_18) {
                            value_19 = 0x800u / AT(uint16, arg_1, 120);
                            value_20 = AT(uint16, arg_1, 124);
                            if (value_18 < value_19)
                                value_19 = value_18;
                            if (value_20 == 17) {
                                pcm_frames_s16__ima = drwav_read_pcm_frames_s16__ima(arg_1, value_19, buffer_1);
                            } else {
                                if (value_20 != 2)
                                    assert_fail("drwav_seek_to_pcm_frame", "../tools/airplay_rx/../../vendor/dr_libs/dr_wav.h", 6204, "0");
                                pcm_frames_s16__ima = drwav_read_pcm_frames_s16__msadpcm(arg_1, value_19, buffer_1);
                            }
                            value_18 -= pcm_frames_s16__ima;
                            if (pcm_frames_s16__ima != value_19)
                                return 0;
                        }
                        return 1;
                    }
                } else {
                    value_7 = AT(uint16, arg_1, 122);
                    if ((value_7 & 7) != 0)
                        value_8 = AT(uint16, arg_1, 88);
                    else
                        value_8 = (value_7 * (uint32)AT(uint16, arg_1, 78)) >> 3;
                    if ((value_3 & 0xFFFE) == 6) {
                        if (!value_8 || value_8 != AT(uint16, arg_1, 78))
                            return result;
                    } else if (!value_8) {
                        return result;
                    }
                    value_9 = AT(uint64, arg_1, 136) - AT(uint64, arg_1, 152);
                    value_10 = value_8;
                    value_11 = value_8 * value_2;
                    if (HIGH32(value_9))
                        value_12 = value_9 / value_8;
                    else
                        value_12 = (uint32)value_9 / value_8;
                    AT(uint64, arg_1, 160) = value_12;
                    if (value_11 <= value_9) {
                        first_pcm_frame = (uint32)drwav_seek_to_first_pcm_frame(arg_1) == 0;
                        result = 0;
                        if (first_pcm_frame)
                            return result;
                    } else {
                        value_11 -= value_9;
                    }
                    result = 1;
                    if (value_11) {
                        while (1) {
                            value_14 = 0x7FFFFFFF;
                            if (value_11 < 0x7FFFFFFF)
                                value_14 = value_11;
                            if (!(*(uint32(**)(uint64, uint64, int64))(arg_1 + 16))(AT(uint64, arg_1, 32), (uint32)value_14, 1))
                                break;
                            value_15 = AT(uint64, arg_1, 152) - value_14;
                            value_16 = AT(uint64, arg_1, 136) - value_15;
                            AT(uint64, arg_1, 152) = value_15;
                            if (HIGH32(value_16))
                                value_13 = value_16 / value_10;
                            else
                                value_13 = (uint32)value_16 / (uint32)value_10;
                            AT(uint64, arg_1, 160) = value_13;
                            value_11 -= value_14;
                            result = 1;
                            if (!value_11)
                                return result;
                        }
                        return 0;
                    }
                }
            }
        }
    }
    return result;
}

// Returns a WAV to its first frame and resets ADPCM state.
int64 drwav_seek_to_first_pcm_frame(int64 arg_1) {
    uint32 value_1;
    int value_2;

    value_1 = 0;
    if (!AT(uint64, arg_1, 8)) {
        value_1 = 0;
        if ((*(uint32(**)(uint64, uint64, uint64))(arg_1 + 16))(AT(uint64, arg_1, 32), AT(uint32, arg_1, 144), 0)) {
            value_2 = AT(uint16, arg_1, 124);
            if (value_2 == 17) {
                AT(uint128, arg_1, 372) = 0u;
                AT(uint128, arg_1, 388) = 0u;
                AT(uint128, arg_1, 348) = 0u;
                AT(uint128, arg_1, 364) = 0u;
                AT(uint128, arg_1, 316) = 0u;
                AT(uint128, arg_1, 332) = 0u;
            } else if (value_2 == 2) {
                AT(uint128, arg_1, 284) = 0u;
                AT(uint128, arg_1, 300) = 0u;
                AT(uint128, arg_1, 264) = 0u;
                AT(uint128, arg_1, 280) = 0u;
            }
            AT(uint64, arg_1, 160) = 0;
            value_1 = 1;
            AT(uint64, arg_1, 152) = AT(uint64, arg_1, 136);
        }
    }
    return value_1;
}

// Decodes Microsoft ADPCM to 16 bit.
int64 drwav_read_pcm_frames_s16__msadpcm(int64 arg_1, int64 arg_2, int64 arg_3) {
    uint32 value_1;
    int64 value_2, value_3, value_4, value_14, value_15, value_16, result, value_19, value_20, value_21, value_26, value_29, value_31,
        value_34;
    int64 value_36, value_37, value_43, value_46, value_48, value_49, value_53;
    uint16 value_5, value_8, value_18;
    int value_6, value_7, value_10, value_11, value_12, value_13, value_23, value_24, value_27, value_28, value_30, value_32, value_33,
        value_35;
    int value_38, value_39, value_41, value_42, value_45, value_47, value_50, value_51, value_52, value_54;
    uint8 value_9, value_22, value_55;
    uint64 value_17, i, value_44;
    int value_25;
    int64 value_40;
    int16 value_56, value_57, value_58;
    uint8 buffer_1[7];

    if (!arg_2)
        assert_fail("drwav_read_pcm_frames_s16__msadpcm", "../tools/airplay_rx/../../vendor/dr_libs/dr_wav.h", 6453, "framesToRead > 0");
    if (AT(uint64, arg_1, 160) >= AT(uint64, arg_1, 128))
        return 0;
    value_1 = AT(uint32, arg_1, 296);
    value_2 = arg_1 + 296;
    value_3 = 0;
    while (2) {
        if (!value_1) {
            value_1 = 0;
            if (!AT(uint32, arg_1, 264)) {
                value_4 = arg_2;
                if (AT(uint16, arg_1, 120) == 1) {
                    if ((*(int64(**)(uint64, uint8 *, int64, uint64))arg_1)(AT(uint64, arg_1, 32), &value_55, 7, 0) != 7)
                        return value_3;
                    AT(uint32, arg_1, 264) = AT(uint16, arg_1, 88) - 7;
                    value_5 = value_55;
                    AT(uint16, arg_1, 268) = value_55;
                    AT(uint32, arg_1, 272) = *(int16 *)buffer_1;
                    value_6 = *(int16 *)&buffer_1[2];
                    AT(uint32, arg_1, 304) = *(int16 *)&buffer_1[2];
                    value_7 = *(int16 *)&buffer_1[4];
                    AT(uint32, arg_1, 300) = *(int16 *)&buffer_1[4];
                    AT(uint32, arg_1, 288) = value_7;
                    AT(uint32, arg_1, 292) = value_6;
                    value_1 = 2;
                    AT(uint32, arg_1, 296) = 2;
                    if (value_5 >= 7u)
                        return value_3;
                } else {
                    if ((*(int64(**)(uint64, uint8 *, int64, uint64))arg_1)(AT(uint64, arg_1, 32), &value_55, 14, 0) != 14)
                        return value_3;
                    AT(uint32, arg_1, 264) = AT(uint16, arg_1, 88) - 14;
                    value_8 = value_55;
                    AT(uint16, arg_1, 268) = value_55;
                    value_9 = buffer_1[0];
                    AT(uint16, arg_1, 270) = buffer_1[0];
                    AT(uint64, arg_1, 272) = v_pmovsxwd((Vec128) * (uint32 *)&buffer_1[1]).m128i_u64[0];
                    value_10 = *(int16 *)&buffer_1[5];
                    AT(uint32, arg_1, 304) = *(int16 *)&buffer_1[5];
                    value_11 = value_56;
                    AT(uint32, arg_1, 312) = value_56;
                    value_12 = value_57;
                    AT(uint32, arg_1, 300) = value_57;
                    value_13 = value_58;
                    AT(uint32, arg_1, 308) = value_58;
                    AT(uint32, arg_1, 280) = value_12;
                    AT(uint32, arg_1, 284) = value_13;
                    AT(uint32, arg_1, 288) = value_10;
                    AT(uint32, arg_1, 292) = value_11;
                    AT(uint32, arg_1, 296) = 2;
                    if (value_8 >= 7u)
                        return value_3;
                    value_1 = 2;
                    arg_2 = value_4;
                    if (value_9 > 6u)
                        return value_3;
                }
            }
        }
        value_14 = arg_2;
        value_15 = value_3;
        value_16 = arg_2 - value_1;
        result = value_3 + value_1;
        while (value_1) {
            value_17 = AT(uint64, arg_1, 160);
            if (value_17 >= AT(uint64, arg_1, 128)) {
                value_16 = value_14;
                result = value_15;
                goto LABEL_91;
            }
            if (arg_3) {
                value_18 = AT(uint16, arg_1, 120);
                if (value_18) {
                    for (i = 0; i < value_18; ++i) {
                        *(uint16 *)(arg_3 + 2 * i) = *(uint16 *)(value_2 - 4LL * value_1 * value_18 + 4 * i);
                        value_18 = AT(uint16, arg_1, 120);
                        value_19 = value_18;
                    }
                } else {
                    value_19 = 0;
                }
                arg_3 += 2 * value_19;
            } else {
                arg_3 = 0;
            }
            ++value_15;
            --value_1;
            --value_14;
            AT(uint64, arg_1, 160) = value_17 + 1;
            AT(uint32, arg_1, 296) = value_1;
            if (!value_14)
                return value_3 + arg_2;
        }
        if (AT(uint32, arg_1, 264)) {
            value_20 = result;
            value_21 = (*(int64(**)(uint64, uint8 *, int64))arg_1)(AT(uint64, arg_1, 32), &value_55, 1);
            result = value_20;
            if (value_21 != 1)
                return result;
            --AT(uint32, arg_1, 264);
            value_22 = value_55;
            value_23 = AT(uint16, arg_1, 268);
            value_24 = (char)((value_55 >> 4) - 16);
            if ((value_55 & 0x80u) == 0)
                value_24 = value_55 >> 4;
            value_25 = value_55 & 0xF | (value_55 << 28 >> 31) & 0xFFFFFFF0;
            if (AT(uint16, arg_1, 120) == 1) {
                if ((uint16)value_23 > 6u)
                    return result;
                value_26 = (uint32)(4 * value_23);
                value_27 = *(uint32 *)((char *)&wav_data_3483080 + value_26);
                value_28 = *(uint32 *)((char *)&wav_data_34830a0 + value_26);
                value_29 = AT(int, arg_1, 272);
                value_54 = AT(uint32, arg_1, 304);
                value_30 = (value_54 * value_27 + value_28 * AT(uint32, arg_1, 300)) >> 8;
                if (value_29 < 268423168) {
                    value_32 = value_29 * value_24 + value_30;
                    if (value_32 < -32767)
                        value_32 = -32768;
                    if (value_32 >= 0x7FFF)
                        value_32 = 0x7FFF;
                } else {
                    value_31 = value_30 + value_29 * value_24;
                    value_32 = -32768;
                    if (value_31 >= -32768) {
                        if (value_31 >= 0x8000)
                            LOW32(value_31) = 0x7FFF;
                        value_32 = value_31;
                    }
                }
                value_37 = (value_29 * wav_data_3483040[value_55 >> 4]) >> 8;
                value_38 = 0x7FFFFFFF;
                if (value_37 < 0x80000000LL)
                    value_38 = (value_29 * wav_data_3483040[value_55 >> 4]) >> 8;
                if (value_37 < 16)
                    value_38 = 16;
                value_39 = (value_32 * value_27 + value_54 * value_28) >> 8;
                if (value_38 < 268423168) {
                    value_41 = value_39 + value_38 * value_25;
                    if (value_41 < -32767)
                        value_41 = -32768;
                    if (value_41 >= 0x7FFF)
                        value_41 = 0x7FFF;
                } else {
                    value_40 = value_39 + value_25 * (uint64)(uint32)value_38;
                    value_41 = -32768;
                    if (value_40 >= -32768) {
                        if (value_40 >= 0x8000)
                            LOW32(value_40) = 0x7FFF;
                        value_41 = value_40;
                    }
                }
                value_49 = (wav_data_3483040[value_55 & 0xF] * (int64)value_38) >> 8;
                value_50 = 0x7FFFFFFF;
                if (value_49 < 0x80000000LL)
                    value_50 = value_49;
                if (value_49 < 16)
                    value_50 = 16;
                AT(uint32, arg_1, 272) = value_50;
                AT(uint32, arg_1, 300) = value_32;
                AT(uint32, arg_1, 304) = value_41;
                value_1 = 2;
            } else {
                if ((uint16)value_23 > 6u)
                    return result;
                value_33 = AT(uint32, arg_1, 304);
                value_34 = AT(int, arg_1, 272);
                value_35 = (value_33 * *(uint32 *)((char *)&wav_data_3483080 + (uint32)(4 * value_23)) +
                            AT(uint32, arg_1, 300) * *(uint32 *)((char *)&wav_data_34830a0 + (uint32)(4 * value_23))) >>
                           8;
                if (value_34 < 268423168) {
                    value_32 = value_34 * value_24 + value_35;
                    if (value_32 < -32767)
                        value_32 = -32768;
                    if (value_32 >= 0x7FFF)
                        value_32 = 0x7FFF;
                } else {
                    value_36 = value_35 + value_34 * value_24;
                    value_32 = -32768;
                    if (value_36 >= -32768) {
                        if (value_36 >= 0x8000)
                            LOW32(value_36) = 0x7FFF;
                        value_32 = value_36;
                    }
                }
                value_42 = 0x7FFFFFFF;
                value_43 = (value_34 * wav_data_3483040[value_55 >> 4]) >> 8;
                if (value_43 < 0x80000000LL)
                    value_42 = (value_34 * wav_data_3483040[value_55 >> 4]) >> 8;
                if (value_43 < 16)
                    value_42 = 16;
                AT(uint32, arg_1, 272) = value_42;
                AT(uint32, arg_1, 300) = value_33;
                AT(uint32, arg_1, 304) = value_32;
                value_44 = AT(uint16, arg_1, 270);
                if (value_44 > 6)
                    return result;
                value_45 = AT(uint32, arg_1, 312);
                value_46 = AT(int, arg_1, 276);
                value_47 = (value_45 * *(uint32 *)((char *)&wav_data_3483080 + (uint32)(4 * value_44)) +
                            AT(uint32, arg_1, 308) * *(uint32 *)((char *)&wav_data_34830a0 + (uint32)(4 * value_44))) >>
                           8;
                if (value_46 < 268423168) {
                    value_51 = value_46 * value_25 + value_47;
                    if (value_51 < -32767)
                        value_51 = -32768;
                    if (value_51 >= 0x7FFF)
                        value_51 = 0x7FFF;
                    value_41 = value_51;
                } else {
                    value_48 = value_47 + value_46 * value_25;
                    value_41 = -32768;
                    if (value_48 >= -32768) {
                        if (value_48 >= 0x8000)
                            LOW32(value_48) = 0x7FFF;
                        value_41 = value_48;
                    }
                }
                value_52 = 0x7FFFFFFF;
                value_53 = (value_46 * wav_data_3483040[value_22 & 0xF]) >> 8;
                if (value_53 < 0x80000000LL)
                    value_52 = value_53;
                if (value_53 < 16)
                    value_52 = 16;
                value_1 = 1;
                AT(uint32, arg_1, 276) = value_52;
                AT(uint32, arg_1, 308) = value_45;
                AT(uint32, arg_1, 312) = value_41;
            }
            AT(uint32, arg_1, 288) = value_32;
            AT(uint32, arg_1, 292) = value_41;
            AT(uint32, arg_1, 296) = value_1;
        } else {
            value_1 = 0;
        }
    LABEL_91:
        arg_2 = value_16;
        value_3 = result;
        if (AT(uint64, arg_1, 160) < AT(uint64, arg_1, 128))
            continue;
        return result;
    }
}

// Decodes IMA ADPCM to 16 bit.
int64 drwav_read_pcm_frames_s16__ima(int64 arg_1, int64 arg_2, int64 arg_3) {
    int64 value_1, value_10, result, value_13, value_14, value_15, value_18, value_24, value_27, value_28, value_29;
    uint32 value_2, value_3, value_19;
    int value_4, value_5, value_6, value_8, value_9, value_17, value_20, value_21, value_22, value_23, value_25, value_26;
    uint8 value_7, value_31, value_33;
    uint64 value_11, i, value_16;
    uint16 value_12;
    int16 value_30, value_32;
    uint32 *pointer_1;
    uint32 *pointer_2;
    uint32 *pointer_3;
    uint32 *pointer_4;
    uint32 *pointer_5;

    if (!arg_2)
        assert_fail("drwav_read_pcm_frames_s16__ima", "../tools/airplay_rx/../../vendor/dr_libs/dr_wav.h", 6649, "framesToRead > 0");
    if (AT(uint64, arg_1, 160) >= AT(uint64, arg_1, 128))
        return 0;
    pointer_1 = (uint32 *)(arg_1 + 400);
    value_1 = 0;
    while (2) {
        value_2 = *pointer_1;
        if (*pointer_1)
            goto LABEL_15;
        value_2 = 0;
        if (AT(uint32, arg_1, 316))
            goto LABEL_15;
        pointer_2 = pointer_1;
        if (AT(uint16, arg_1, 120) != 1) {
            if ((*(int64(**)(uint64, int16 *, int64, uint64))arg_1)(AT(uint64, arg_1, 32), &value_30, 8, 0) == 8) {
                value_3 = AT(uint16, arg_1, 88) - 8;
                AT(uint32, arg_1, 316) = value_3;
                value_6 = value_31;
                if (value_31 <= 0x58u) {
                    value_7 = value_33;
                    if (value_33 < 0x59u) {
                        value_8 = value_30;
                        pointer_1 = pointer_2;
                        AT(uint32, arg_1, 320) = value_30;
                        AT(uint32, arg_1, 328) = value_6;
                        value_9 = value_32;
                        AT(uint32, arg_1, 324) = value_32;
                        AT(uint32, arg_1, 332) = value_7;
                        AT(uint32, arg_1, 392) = value_8;
                        AT(uint32, arg_1, 396) = value_9;
                        goto LABEL_14;
                    }
                }
                goto LABEL_57;
            }
            return value_1;
        }
        if ((*(int64(**)(uint64, int16 *, int64, uint64))arg_1)(AT(uint64, arg_1, 32), &value_30, 4, 0) != 4)
            return value_1;
        value_3 = AT(uint16, arg_1, 88) - 4;
        AT(uint32, arg_1, 316) = value_3;
        value_4 = value_31;
        if (value_31 >= 0x59u) {
        LABEL_57:
            (*(void (**)(uint64, uint64, int64))(arg_1 + 16))(AT(uint64, arg_1, 32), value_3, 1);
            AT(uint32, arg_1, 316) = 0;
            return value_1;
        }
        value_5 = value_30;
        pointer_1 = pointer_2;
        AT(uint32, arg_1, 320) = value_30;
        AT(uint32, arg_1, 328) = value_4;
        AT(uint32, arg_1, 396) = value_5;
    LABEL_14:
        value_2 = 1;
        AT(uint32, arg_1, 400) = 1;
    LABEL_15:
        value_28 = arg_2 - value_2;
        value_29 = value_1 + value_2;
        value_10 = arg_2;
        result = value_1;
        while (value_2) {
            value_11 = AT(uint64, arg_1, 160);
            if (value_11 >= AT(uint64, arg_1, 128))
                goto LABEL_52;
            if (arg_3) {
                value_12 = AT(uint16, arg_1, 120);
                if (value_12) {
                    for (i = 0; i < value_12; ++i) {
                        *(uint16 *)(arg_3 + 2 * i) = pointer_1[i - value_2 * value_12];
                        value_12 = AT(uint16, arg_1, 120);
                        value_13 = value_12;
                    }
                } else {
                    value_13 = 0;
                }
                arg_3 += 2 * value_13;
            } else {
                arg_3 = 0;
            }
            ++result;
            --value_2;
            --value_10;
            AT(uint64, arg_1, 160) = value_11 + 1;
            AT(uint32, arg_1, 400) = value_2;
            if (!value_10)
                return value_1 + arg_2;
        }
        if (AT(uint32, arg_1, 316)) {
            AT(uint32, arg_1, 400) = 8;
            if (AT(uint16, arg_1, 120)) {
                value_14 = 0;
                pointer_4 = pointer_1;
                pointer_5 = pointer_1;
                while ((*(int64(**)(uint64, int16 *, int64))arg_1)(AT(uint64, arg_1, 32), &value_30, 4) == 4) {
                    AT(uint32, arg_1, 316) -= 4;
                    pointer_3 = pointer_5;
                    value_15 = 0;
                    value_16 = AT(uint16, arg_1, 120);
                    do {
                        value_18 = *(int *)(arg_1 + 4 * value_14 + 328);
                        value_19 = *((uint8 *)&value_30 + value_15);
                        value_20 = *((uint8 *)&value_30 + value_15) & 0xF;
                        value_21 = -((wav_data_3483100[value_18] >> 3) +
                                     (-(*((uint8 *)&value_30 + value_15) & 1) & (wav_data_3483100[value_18] >> 2)) +
                                     ((value_20 << 30 >> 31) & (wav_data_3483100[value_18] >> 1)) +
                                     (wav_data_3483100[value_18] & (value_20 << 29 >> 31)));
                        if ((uint8)value_20 < 8u)
                            value_21 = (wav_data_3483100[value_18] >> 3) +
                                       (-(*((uint8 *)&value_30 + value_15) & 1) & (wav_data_3483100[value_18] >> 2)) +
                                       (((*((uint8 *)&value_30 + value_15) & 0xF) << 30 >> 31) & (wav_data_3483100[value_18] >> 1)) +
                                       (wav_data_3483100[value_18] & ((*((uint8 *)&value_30 + value_15) & 0xF) << 29 >> 31));
                        value_22 = *(uint32 *)(arg_1 + 4 * value_14 + 320) + value_21;
                        if (value_22 < -32767)
                            value_22 = -32768;
                        if (value_22 >= 0x7FFF)
                            value_22 = 0x7FFF;
                        *(uint32 *)(arg_1 + 4 * value_14 + 320) = value_22;
                        value_23 = (wav_data_34830c0[value_20] + value_18) & ~((wav_data_34830c0[value_20] + (int)value_18) >> 31);
                        if (value_23 >= 88)
                            value_23 = 88;
                        *(uint32 *)(arg_1 + 4 * value_14 + 328) = value_23;
                        pointer_3[-(uint32)(value_16 * AT(uint32, arg_1, 400))] = value_22;
                        value_24 = *(int *)(arg_1 + 4 * value_14 + 328);
                        value_25 = -((((int)(value_19 << 26) >> 31) & (wav_data_3483100[value_24] >> 1)) +
                                     ((value_19 & 0x10) != 0 ? wav_data_3483100[value_24] >> 2 : 0) + (wav_data_3483100[value_24] >> 3) +
                                     (wav_data_3483100[value_24] & ((int)(value_19 << 25) >> 31)));
                        if ((value_19 & 0x80u) == 0)
                            value_25 = (((int)(value_19 << 26) >> 31) & (wav_data_3483100[value_24] >> 1)) +
                                       ((value_19 & 0x10) != 0 ? wav_data_3483100[value_24] >> 2 : 0) + (wav_data_3483100[value_24] >> 3) +
                                       (wav_data_3483100[value_24] & ((int)(value_19 << 25) >> 31));
                        value_26 = *(uint32 *)(arg_1 + 4 * value_14 + 320) + value_25;
                        if (value_26 < -32767)
                            value_26 = -32768;
                        value_27 = value_19 >> 4;
                        if (value_26 >= 0x7FFF)
                            value_26 = 0x7FFF;
                        *(uint32 *)(arg_1 + 4 * value_14 + 320) = value_26;
                        value_17 = (wav_data_34830c0[value_27] + value_24) & ~((wav_data_34830c0[value_27] + (int)value_24) >> 31);
                        if (value_17 >= 88)
                            value_17 = 88;
                        ++value_15;
                        *(uint32 *)(arg_1 + 4 * value_14 + 328) = value_17;
                        *(uint32 *)((char *)pointer_3 + (uint32)(4 * value_16) - 4LL * (uint32)(value_16 * AT(uint32, arg_1, 400))) =
                            value_26;
                        pointer_3 = (uint32 *)((char *)pointer_3 + (uint32)(8 * value_16));
                    } while (value_15 != 4);
                    ++pointer_5;
                    if (++value_14 >= value_16) {
                        value_10 = value_28;
                        result = value_29;
                        pointer_1 = (uint32 *)(arg_1 + 400);
                        goto LABEL_52;
                    }
                }
                *pointer_4 = 0;
                return value_29;
            }
        }
        value_10 = value_28;
        result = value_29;
    LABEL_52:
        arg_2 = value_10;
        value_1 = result;
        if (AT(uint64, arg_1, 160) < AT(uint64, arg_1, 128))
            continue;
        return result;
    }
}

extern Vec256 ymmword_AEAE60;

// Reads frames of any WAV format as 16 bit.
// clang-format off
int64  drwav_read_pcm_frames_s16(uint16 *pointer_1, uint64 arg_1, int64 arg_2)
{
  Vec128 _XMM10;
  Vec128 _XMM1;
  Vec128 _XMM0;
  int64 value_1, value_16, value_31, value_38, value_44, value_46, value_51, value_56, value_58, value_59, value_60, value_61, value_70, value_71;
  uint64 value_2, value_15, drwav_read_pcm_frames_2, drwav_read_pcm_frames_3, value_17, value_20, value_23, value_24, value_25, value_26, value_30, drwav_read_pcm_frames_4, value_32, value_33;
  uint64 value_34, value_35, value_37, drwav_read_pcm_frames_5, value_39, value_40, value_41, value_42, value_45, pcm_frames, value_47, value_48, value_49, value_50;
  uint64 value_53, value_54, value_55, value_62, value_63, value_65, value_66, value_67, value_68, value_69, current_pcm_frames, value_73, value_74;
  int value_3, value_4, value_5, value_7, value_9, value_10, value_12, value_27, value_28, value_52, value_72;
  uint32 value_6, value_8, value_11, value_13, value_14, value_29, value_36, value_43;
  Vec256 vector_1, vector_2, vector_3, vector_13, vector_14, vector_15, vector_17, vector_19, vector_21, vector_23, vector_25;
  Vec256 vector_4, vector_12, vector_40, vector_41, vector_48, vector_49, vector_50, vector_53, vector_54, vector_55, vector_56, vector_57, vector_58, vector_59;
  Vec256 vector_60;
  bool value_18, value_19, value_21, value_22, value_57;
  Vec256 vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_29, vector_30, vector_31, vector_32, vector_33, vector_34, vector_35;
  Vec256 vector_36, vector_37, vector_38, vector_39;
  Vec128 vector_16, vector_18, vector_20, vector_22, vector_24, vector_26, vector_27, vector_28, vector_42, vector_43, vector_44, vector_45, vector_46, vector_47;
  Vec128 vector_51, vector_52, vector_61, vector_62;
  int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11, wide_12, wide_13, wide_14;
  int16 value_64;
  char *text_1;
  uint16 *pointer_2;
  uint16 *pointer_3;
  uint16 *pointer_4;
  uint16 *pointer_5;
  uint16 *pointer_6;
  Vec256 *pointer_7;
  uint16 *pointer_8;
  uint16 *pointer_9;
  int16 *pointer_10;
  Vec256 s[128];
  uint16 *pointer_11;

  value_1 = 0;
  if ( !pointer_1 )
    return value_1;
  value_2 = arg_1;
  if ( !arg_1 )
    return value_1;
  value_3 = pointer_1[62];
  text_1 = (char *)arg_2;
  if ( arg_2 )
  {
    value_1 = 0;
    pointer_11 = pointer_1;
    switch ( value_3 )
    {
      case 1:
        memset(s, 0, sizeof(s));
        pointer_2 = pointer_11;
        value_4 = pointer_11[61];
        if ( value_4 == 16 )
          return drwav_read_pcm_frames(pointer_11, arg_1, text_1);
        if ( (value_4 & 7) != 0 )
          value_13 = pointer_11[44];
        else
          value_13 = (value_4 * (uint32)pointer_11[39]) >> 3;
        if ( !value_13 )
          return 0;
        value_43 = pointer_11[60];
        value_1 = 0;
        value_74 = value_13 / value_43;
        if ( value_13 < value_43 || value_13 % value_43 )
          return value_1;
        vector_44.m128i_i32[0] = 32;
        vector_44.m128i_i32[1] = 32;
        vector_44.m128i_i32[2] = 32;
        vector_44.m128i_i32[3] = 32;
        value_1 = 0;
        value_69 = 0x1000 / value_13;
        value_44 = (uint32)value_74;
        value_73 = value_74 & 0xC;
        value_72 = 64 - 8 * value_74 + 8 * value_73;
        value_70 = (uint32)(64 - 8 * value_74);
        vector_45.m128i_i32[0] = 64 - 8 * value_74;
        vector_45.m128i_i32[1] = vector_45.m128i_i32[0];
        vector_45.m128i_i32[2] = vector_45.m128i_i32[0];
        vector_45.m128i_i32[3] = vector_45.m128i_i32[0];
        vector_62 = v_paddd(vector_45, (Vec128)wav_block_ab70e0);
        value_71 = (uint32)(value_74 - 1);
        vector_61 = vector_44;
        while ( 2 )
        {
          value_45 = value_69;
          if ( value_2 < value_69 )
            value_45 = value_2;
          pcm_frames = drwav_read_pcm_frames(pointer_2, value_45, s);
          if ( !pcm_frames )
            return value_1;
          if ( pcm_frames > value_45 )
            assert_fail("drwav_read_pcm_frames_s16__pcm", "../tools/airplay_rx/../../vendor/dr_libs/dr_wav.h", 6939, "framesRead <= framesToReadThisIteration");
          pointer_2 = pointer_11;
          vector_46 = vector_61;
          wide_1 = *(uint128 *)ymmword_AEAE60.m256_f32;
          wide_2 = *(uint128 *)&ymmword_AEAE60.m256_f32[4];
          value_46 = pointer_11[60];
          value_47 = value_46 * pcm_frames;
          if ( value_44 * value_46 * pcm_frames >= 0x1001 )
            assert_fail("drwav_read_pcm_frames_s16__pcm", "../tools/airplay_rx/../../vendor/dr_libs/dr_wav.h", 6944, "0");
          current_pcm_frames = pcm_frames;
          switch ( (int)value_71 )
          {
            case 0:
              if ( !value_46 )
                goto LABEL_128;
              if ( value_47 < 8 )
              {
                value_48 = 0;
                goto LABEL_188;
              }
              if ( value_47 < 0x40 )
              {
                value_48 = 0;
                goto LABEL_185;
              }
              value_67 = 0;
              value_48 = value_47 & 0xFFFFFFFFFFFFFFC0LL;
              do
              {
                vector_57 = v256_psllw(v256_pmovzxbw(*(Vec128 *)s[value_67 / 0x20].m256_f32), 8);
                vector_58 = v256_psllw(v256_pmovzxbw(*(Vec128 *)&s[value_67 / 0x20].m256_f32[4]), 8);
                vector_59 = v256_psllw(v256_pmovzxbw(*(Vec128 *)s[value_67 / 0x20 + 1].m256_f32), 8);
                vector_60 = v256_psllw(v256_pmovzxbw(*(Vec128 *)&s[value_67 / 0x20 + 1].m256_f32[4]), 8);
                *(uint64 *)&wide_7 = vector_57.m256i_i64[0] ^ 0x8000800080008000LL;
                *((uint64 *)&wide_7 + 1) = vector_57.m256i_i64[1] ^ *((uint64 *)&wide_1 + 1);
                *(uint64 *)&wide_8 = vector_57.m256i_i64[2] ^ 0x8000800080008000LL;
                *((uint64 *)&wide_8 + 1) = vector_57.m256i_i64[3] ^ *((uint64 *)&wide_2 + 1);
                *(uint64 *)&wide_9 = vector_58.m256i_i64[0] ^ 0x8000800080008000LL;
                *((uint64 *)&wide_9 + 1) = vector_58.m256i_i64[1] ^ *((uint64 *)&wide_1 + 1);
                *(uint64 *)&wide_10 = vector_58.m256i_i64[2] ^ 0x8000800080008000LL;
                *((uint64 *)&wide_10 + 1) = vector_58.m256i_i64[3] ^ *((uint64 *)&wide_2 + 1);
                *(uint64 *)&wide_11 = vector_59.m256i_i64[0] ^ 0x8000800080008000LL;
                *((uint64 *)&wide_11 + 1) = vector_59.m256i_i64[1] ^ *((uint64 *)&wide_1 + 1);
                *(uint64 *)&wide_12 = vector_59.m256i_i64[2] ^ 0x8000800080008000LL;
                *((uint64 *)&wide_12 + 1) = vector_59.m256i_i64[3] ^ *((uint64 *)&wide_2 + 1);
                *(uint64 *)&wide_13 = vector_60.m256i_i64[0] ^ 0x8000800080008000LL;
                *((uint64 *)&wide_13 + 1) = vector_60.m256i_i64[1] ^ *((uint64 *)&wide_1 + 1);
                *(uint64 *)&wide_14 = vector_60.m256i_i64[2] ^ 0x8000800080008000LL;
                *((uint64 *)&wide_14 + 1) = vector_60.m256i_i64[3] ^ *((uint64 *)&wide_2 + 1);
                *(uint128 *)&text_1[2 * value_67] = wide_7;
                *(uint128 *)&text_1[2 * value_67 + 16] = wide_8;
                *(uint128 *)&text_1[2 * value_67 + 32] = wide_9;
                *(uint128 *)&text_1[2 * value_67 + 48] = wide_10;
                *(uint128 *)&text_1[2 * value_67 + 64] = wide_11;
                *(uint128 *)&text_1[2 * value_67 + 80] = wide_12;
                *(uint128 *)&text_1[2 * value_67 + 96] = wide_13;
                *(uint128 *)&text_1[2 * value_67 + 112] = wide_14;
                value_67 += 64LL;
              }
              while ( value_48 != value_67 );
              if ( value_47 != value_48 )
              {
                if ( (value_47 & 0x38) != 0 )
                {
LABEL_185:
                  value_68 = value_48;
                  value_48 = value_47 & 0xFFFFFFFFFFFFFFF8LL;
                  do
                  {
                    *(uint128 *)&text_1[2 * value_68] = *(uint128 *)&PUT_DOWN(v_psllw(v_pmovzxbw((Vec128)*(uint64 *)((char *)s[0].m256_f32 + value_68)), 8)) ^ wav_block_ab8240;
                    value_68 += 8LL;
                  }
                  while ( value_48 != value_68 );
                  goto LABEL_187;
                }
                do
                {
LABEL_188:
                  *(uint16 *)&text_1[2 * value_48] = (*((uint8 *)s[0].m256_f32 + value_48) << 8) ^ 0x8000;
                  ++value_48;
LABEL_187:
                  ;
                }
                while ( value_47 != value_48 );
              }
              goto LABEL_128;
            case 1:
              if ( value_46 )
              {
                memcpy(text_1, s, 2 * value_47);
                goto LABEL_127;
              }
              goto LABEL_128;
            case 2:
              if ( !value_46 )
                goto LABEL_128;
              if ( value_47 < 4 )
              {
                value_49 = 0;
                goto LABEL_171;
              }
              if ( value_47 >= 0x10 )
              {
                pointer_8 = (uint16 *)&s[1].m256_f32[3] + 1;
                value_61 = 0;
                value_49 = value_47 & 0xFFFFFFFFFFFFFFF0LL;
                do
                {
                  vector_51 = v_pinsrw(
                           v_pinsrw(
                             v_pinsrw(
                               v_pinsrw(
                                 v_pinsrw(
                                   v_pinsrw(
                                     v_pinsrw((Vec128)*(uint16 *)((char *)pointer_8 - 45), (Vec128)*(pointer_8 - 21), 1),
                                     (Vec128)*(uint16 *)((char *)pointer_8 - 39),
                                     2),
                                   (Vec128)*(pointer_8 - 18),
                                   3),
                                 (Vec128)*(uint16 *)((char *)pointer_8 - 33),
                                 4),
                               (Vec128)*(pointer_8 - 15),
                               5),
                             (Vec128)*(uint16 *)((char *)pointer_8 - 27),
                             6),
                           (Vec128)*(pointer_8 - 12),
                           7);
                  vector_52 = v_pinsrw(
                           v_pinsrw(
                             v_pinsrw(
                               v_pinsrw(
                                 v_pinsrw(
                                   v_pinsrw(
                                     v_pinsrw((Vec128)*(uint16 *)((char *)pointer_8 - 21), (Vec128)*(pointer_8 - 9), 1),
                                     (Vec128)*(uint16 *)((char *)pointer_8 - 15),
                                     2),
                                   (Vec128)*(pointer_8 - 6),
                                   3),
                                 (Vec128)*(uint16 *)((char *)pointer_8 - 9),
                                 4),
                               (Vec128)*(pointer_8 - 3),
                               5),
                             (Vec128)*(uint16 *)((char *)pointer_8 - 3),
                             6),
                           (Vec128)*pointer_8,
                           7);
                  pointer_8 += 24;
                  *(Vec128 *)&text_1[2 * value_61 + 16] = vector_52;
                  *(Vec128 *)&text_1[2 * value_61] = vector_51;
                  value_61 += 16;
                }
                while ( value_49 != value_61 );
                if ( value_47 == value_49 )
                  goto LABEL_128;
                if ( (value_47 & 0xC) == 0 )
                {
LABEL_171:
                  pointer_10 = (int16 *)((char *)s[0].m256_f32 + 3 * value_49 + 1);
                  do
                  {
                    value_64 = *pointer_10;
                    pointer_10 = (int16 *)((char *)pointer_10 + 3);
                    *(uint16 *)&text_1[2 * value_49++] = value_64;
                  }
                  while ( value_47 != value_49 );
                  goto LABEL_128;
                }
              }
              else
              {
                value_49 = 0;
              }
              value_62 = value_49;
              value_49 = value_47 & 0xFFFFFFFFFFFFFFFCLL;
              pointer_9 = (uint16 *)((char *)&s[0].m256_f32[2] + 3 * value_62 + 2);
              do
              {
                value_63 = v_pinsrw(
                         v_pinsrw(
                           v_pinsrw((Vec128)*(uint16 *)((char *)pointer_9 - 9), (Vec128)*(pointer_9 - 3), 1),
                           (Vec128)*(uint16 *)((char *)pointer_9 - 3),
                           2),
                         (Vec128)*pointer_9,
                         3).m128i_u64[0];
                pointer_9 += 6;
                *(uint64 *)&text_1[2 * value_62] = value_63;
                value_62 += 4LL;
              }
              while ( value_49 != value_62 );
              if ( value_47 != value_49 )
                goto LABEL_171;
              goto LABEL_128;
            case 3:
              if ( !value_46 )
                goto LABEL_128;
              if ( value_47 < 4 )
              {
                value_50 = 0;
                goto LABEL_190;
              }
              if ( value_47 < 0x20 )
              {
                value_50 = 0;
                goto LABEL_178;
              }
              value_65 = 0;
              value_50 = value_47 & 0xFFFFFFFFFFFFFFE0LL;
              do
              {
                vector_53 = v256_psrld((Vec256)s[value_65 / 8 + 1], 16);
                vector_54 = v256_psrld((Vec256)s[value_65 / 8], 16);
                vector_55 = v256_psrld((Vec256)s[value_65 / 8 + 2], 16);
                vector_56 = v256_psrld((Vec256)s[value_65 / 8 + 3], 16);
                *(Vec128 *)&text_1[2 * value_65] = v_packusdw(*(Vec128 *)vector_54.m256i_i8, *(Vec128 *)&vector_54.m256i_u64[2]);
                *(Vec128 *)&text_1[2 * value_65 + 16] = v_packusdw(*(Vec128 *)vector_53.m256i_i8, *(Vec128 *)&vector_53.m256i_u64[2]);
                *(Vec128 *)&text_1[2 * value_65 + 32] = v_packusdw(*(Vec128 *)vector_55.m256i_i8, *(Vec128 *)&vector_55.m256i_u64[2]);
                *(Vec128 *)&text_1[2 * value_65 + 48] = v_packusdw(*(Vec128 *)vector_56.m256i_i8, *(Vec128 *)&vector_56.m256i_u64[2]);
                value_65 += 32LL;
              }
              while ( value_50 != value_65 );
              if ( value_47 != value_50 )
              {
                if ( (value_47 & 0x1C) == 0 )
                {
                  while ( 1 )
                  {
LABEL_190:
                    *(uint16 *)&text_1[2 * value_50] = HIGH16(s[0].m256_f32[value_50]);
                    ++value_50;
LABEL_189:
                    if ( value_47 == value_50 )
                      goto LABEL_128;
                  }
                }
LABEL_178:
                value_66 = value_50;
                value_50 = value_47 & 0xFFFFFFFFFFFFFFFCLL;
                do
                {
                  *(uint64 *)&text_1[2 * value_66] = v_pshufb(*(Vec128 *)&s[0].m256_f32[value_66], (Vec128)0xF0E0B0A07060302uLL).m128i_u64[0];
                  value_66 += 4LL;
                }
                while ( value_50 != value_66 );
                goto LABEL_189;
              }
              goto LABEL_128;
            default:
              if ( (uint32)value_74 > 8 )
              {
                memset(text_1, 0, 2 * value_47);
LABEL_127:
                pointer_2 = pointer_11;
LABEL_128:
                text_1 += 2 * value_47;
                value_1 += current_pcm_frames;
                value_2 -= current_pcm_frames;
                if ( !value_2 )
                  return value_1;
                continue;
              }
              if ( !value_46 )
                goto LABEL_128;
              value_51 = 0;
              pointer_6 = text_1;
              pointer_7 = s;
              break;
          }
          break;
        }
        while ( 1 )
        {
          if ( (uint32)value_74 >= 4 )
          {
            vector_47 = vector_62;
            value_55 = value_73;
            wide_3 = 0u;
            wide_4 = 0u;
            value_56 = 0;
            do
            {
              vector_48 = v256_pmovzxbq(*(Vec128 *)&pointer_7->m256_f32[value_56]);
              vector_49 = v256_pmovzxdq(vector_47);
              ++value_56;
              vector_47 = v_paddd(vector_47, vector_46);
              value_57 = value_55 == 4;
              value_55 -= 4LL;
              vector_50 = v256_psllvq(vector_48, vector_49);
              *(uint64 *)&wide_5 = vector_50.m256i_i64[0] | wide_3;
              *((uint64 *)&wide_5 + 1) = vector_50.m256i_i64[1] | *((uint64 *)&wide_3 + 1);
              *(uint64 *)&wide_6 = vector_50.m256i_i64[2] | wide_4;
              *((uint64 *)&wide_6 + 1) = vector_50.m256i_i64[3] | *((uint64 *)&wide_4 + 1);
              wide_3 = wide_5;
              wide_4 = wide_6;
            }
            while ( !value_57 );
            value_52 = value_72;
            value_54 = wide_5 | wide_6 | v_pshufd((Vec128)(wide_5 | wide_6), 238).m128i_u64[0];
            value_53 = value_73;
            if ( (uint32)value_73 == (uint32)value_44 )
              goto LABEL_149;
          }
          else
          {
            value_52 = value_70;
            value_53 = 0;
            HIGH16(value_54) = 0;
          }
          value_58 = value_44 - value_53;
          do
          {
            value_59 = *((uint8 *)pointer_7->m256_f32 + value_53++);
            value_60 = value_59 << value_52;
            value_52 += 8;
            HIGH16(value_54) |= HIGH16(value_60);
            --value_58;
          }
          while ( value_58 );
LABEL_149:
          pointer_7 = (Vec256 *)((char *)pointer_7 + value_44);
          ++value_51;
          *pointer_6++ = HIGH16(value_54);
          if ( value_51 == value_47 )
            goto LABEL_128;
        }
      case 2:
        return drwav_read_pcm_frames_s16__msadpcm(pointer_1, arg_1, arg_2);
      case 3:
        memset(s, 0, sizeof(s));
        pointer_3 = pointer_11;
        value_5 = pointer_11[61];
        if ( (value_5 & 7) != 0 )
        {
          value_6 = pointer_11[44];
          if ( !pointer_11[44] )
            return 0;
        }
        else
        {
          value_6 = (value_5 * (uint32)pointer_11[39]) >> 3;
          if ( !value_6 )
            return 0;
        }
        value_14 = pointer_11[60];
        value_1 = 0;
        LOW32(value_74) = value_6 / value_14;
        if ( value_6 < value_14 || value_6 % value_14 )
          return value_1;
        value_1 = 0;
        value_73 = 0x1000 / value_6;
        current_pcm_frames = (uint32)value_74;
        while ( 1 )
        {
          value_15 = value_73;
          if ( value_2 < value_73 )
            value_15 = value_2;
          drwav_read_pcm_frames_2 = drwav_read_pcm_frames(pointer_3, value_15, s);
          if ( !drwav_read_pcm_frames_2 )
            return value_1;
          drwav_read_pcm_frames_3 = drwav_read_pcm_frames_2;
          if ( drwav_read_pcm_frames_2 > value_15 )
            assert_fail("drwav_read_pcm_frames_s16__ieee", "../tools/airplay_rx/../../vendor/dr_libs/dr_wav.h", 6989, "framesRead <= framesToReadThisIteration");
          pointer_3 = pointer_11;
          _XMM1 = AS(Vec128, 0xBFF0000000000000LL);
          vector_1.m256d_f64[0] = -1.0;
          vector_1.m256d_f64[1] = -1.0;
          vector_1.m256d_f64[2] = -1.0;
          vector_1.m256d_f64[3] = -1.0;
          vector_2.m256d_f64[0] = 1.0;
          vector_2.m256d_f64[1] = 1.0;
          vector_2.m256d_f64[2] = 1.0;
          vector_2.m256d_f64[3] = 1.0;
          vector_3.m256d_f64[0] = 32768.0;
          vector_3.m256d_f64[1] = 32768.0;
          vector_3.m256d_f64[2] = 32768.0;
          vector_3.m256d_f64[3] = 32768.0;
          _XMM10 = AS(Vec128, 0xBF800000);
          *(uint128 *)vector_4.m256i_i8 = 0u;
          vector_4.m256i_i64[2] = 0;
          vector_4.m256i_i64[3] = 0;
          value_16 = pointer_11[60];
          value_17 = value_16 * drwav_read_pcm_frames_3;
          if ( current_pcm_frames * value_16 * drwav_read_pcm_frames_3 >= 0x1001 )
            assert_fail("drwav_read_pcm_frames_s16__ieee", "../tools/airplay_rx/../../vendor/dr_libs/dr_wav.h", 6994, "0");
          if ( (uint32)value_74 == 8 )
          {
            if ( (uint16)value_16 )
            {
              if ( value_17 < 8 )
              {
                value_21 = 0;
                value_22 = __SETP__(0, 0);
                value_23 = 0;
                do
                {
LABEL_56:
                  _XMM0 = AS(Vec128, *(uint64 *)&s[0].m256_f32[2 * value_23]);
                  __asm { vucomisd xmm0, xmm0 }
                  if ( value_22 )
                  {
                    LOW16(value_27) = 0;
                  }
                  else
                  {
                    __asm { vucomisd xmm1, xmm0 }
                    LOW16(value_27) = 0x8000;
                    if ( value_21 )
                    {
                      __asm { vucomisd xmm0, cs:long_aee840 }
                      value_27 = (int)(*(double *)&_XMM0 * 32768.0);
                    }
                  }
                  *(uint16 *)&text_1[2 * value_23++] = value_27;
                  value_21 = value_17 < value_23;
                  value_22 = __SETP__(value_17, value_23);
                }
                while ( value_17 != value_23 );
                goto LABEL_26;
              }
              value_25 = 0;
              value_23 = value_17 & 0xFFFFFFFFFFFFFFF8LL;
              do
              {
                vector_13 = (Vec256)s[value_25 / 4];
                vector_14 = (Vec256)s[value_25 / 4 + 1];
                vector_15 = v256_cmpordpd((Vec256)vector_4, vector_13);
                vector_16 = v_packssdw(*(Vec128 *)vector_15.m256d_f64, *(Vec128 *)&vector_15.m256d_f64[2]);
                vector_17 = v256_cmpordpd((Vec256)vector_4, vector_14);
                vector_18 = v_packssdw(*(Vec128 *)vector_17.m256d_f64, *(Vec128 *)&vector_17.m256d_f64[2]);
                vector_19 = v256_cmplepd(vector_13, vector_1);
                vector_20 = v_packssdw(*(Vec128 *)vector_19.m256d_f64, *(Vec128 *)&vector_19.m256d_f64[2]);
                vector_21 = v256_cmplepd(vector_14, vector_1);
                vector_22 = v_packssdw(*(Vec128 *)vector_21.m256d_f64, *(Vec128 *)&vector_21.m256d_f64[2]);
                vector_23 = v256_cmplepd(vector_2, vector_13);
                vector_24 = v_packssdw(*(Vec128 *)vector_23.m256d_f64, *(Vec128 *)&vector_23.m256d_f64[2]);
                vector_25 = v256_cmplepd(vector_2, vector_14);
                vector_26 = v256_cvttpd2dq((Vec256)v256_mulpd(vector_3, vector_13));
                vector_27 = v_packssdw(*(Vec128 *)vector_25.m256d_f64, *(Vec128 *)&vector_25.m256d_f64[2]);
                vector_28 = v256_cvttpd2dq((Vec256)v256_mulpd(vector_3, vector_14));
                *(Vec128 *)&text_1[2 * value_25] = v_punpcklqdq(
                                             v_pblendvb(
                                               (Vec128)0LL,
                                               v_pblendvb(
                                                 v_pblendvb(v_packssdw(vector_26, vector_26), (Vec128)wav_block_ab88e0, v_packssdw(vector_24, vector_24)),
                                                 (Vec128)wav_block_ab5f70,
                                                 v_packssdw(vector_20, vector_20)),
                                               v_packssdw(vector_16, vector_16)),
                                             v_pblendvb(
                                               (Vec128)0LL,
                                               v_pblendvb(
                                                 v_pblendvb(v_packssdw(vector_28, vector_28), (Vec128)wav_block_ab88e0, v_packssdw(vector_27, vector_27)),
                                                 (Vec128)wav_block_ab5f70,
                                                 v_packssdw(vector_22, vector_22)),
                                               v_packssdw(vector_18, vector_18)));
                value_25 += 8LL;
              }
              while ( value_23 != value_25 );
              _XMM1 = AS(Vec128, 0xBFF0000000000000LL);
              value_21 = value_17 < value_23;
              value_22 = __SETP__(value_17, value_23);
              if ( value_17 != value_23 )
                goto LABEL_56;
            }
          }
          else if ( (uint32)value_74 == 4 )
          {
            if ( (uint16)value_16 )
            {
              if ( value_17 < 8 )
              {
                value_18 = 0;
                value_19 = __SETP__(0, 0);
                value_20 = 0;
                goto LABEL_60;
              }
              if ( value_17 < 0x10 )
              {
                value_20 = 0;
LABEL_42:
                vector_5.m256_f32[0] = -1.0;
                vector_5.m256_f32[1] = -1.0;
                vector_5.m256_f32[2] = -1.0;
                vector_5.m256_f32[3] = -1.0;
                vector_5.m256_f32[4] = -1.0;
                vector_5.m256_f32[5] = -1.0;
                vector_5.m256_f32[6] = -1.0;
                vector_5.m256_f32[7] = -1.0;
                vector_6.m256_f32[0] = 1.0;
                vector_6.m256_f32[1] = 1.0;
                vector_6.m256_f32[2] = 1.0;
                vector_6.m256_f32[3] = 1.0;
                vector_6.m256_f32[4] = 1.0;
                vector_6.m256_f32[5] = 1.0;
                vector_6.m256_f32[6] = 1.0;
                vector_6.m256_f32[7] = 1.0;
                vector_7.m256_f32[0] = 32768.0;
                vector_7.m256_f32[1] = 32768.0;
                vector_7.m256_f32[2] = 32768.0;
                vector_7.m256_f32[3] = 32768.0;
                vector_7.m256_f32[4] = 32768.0;
                vector_7.m256_f32[5] = 32768.0;
                vector_7.m256_f32[6] = 32768.0;
                vector_7.m256_f32[7] = 32768.0;
                value_24 = value_20;
                value_20 = value_17 & 0xFFFFFFFFFFFFFFF8LL;
                do
                {
                  vector_8 = *(Vec256 *)((char *)s + 4 * value_24);
                  vector_9 = v256_cmpordps((Vec256)vector_4, vector_8);
                  vector_10 = v256_cmpleps(vector_8, vector_5);
                  vector_11 = v256_cmpleps(vector_6, vector_8);
                  vector_12 = v256_cvttps2dq(v256_mulps(vector_8, vector_7));
                  *(uint128 *)&text_1[2 * value_24] = *(uint128 *)&PUT_DOWN(v_packssdw(*(Vec128 *)vector_9.m256_f32, *(Vec128 *)&vector_9.m256_f32[4]))
                                          & *(uint128 *)&PUT_DOWN(v_pblendvb(
                                                          v_pblendvb(
                                                            v_packssdw(*(Vec128 *)vector_12.m256i_i8, *(Vec128 *)&vector_12.m256i_u64[2]),
                                                            (Vec128)wav_block_ab74f0,
                                                            v_packssdw(*(Vec128 *)vector_11.m256_f32, *(Vec128 *)&vector_11.m256_f32[4])),
                                                          (Vec128)wav_block_ab8240,
                                                          v_packssdw(*(Vec128 *)vector_10.m256_f32, *(Vec128 *)&vector_10.m256_f32[4])));
                  value_24 += 8LL;
                }
                while ( value_20 != value_24 );
                goto LABEL_59;
              }
              vector_29.m256_f32[0] = -1.0;
              vector_29.m256_f32[1] = -1.0;
              vector_29.m256_f32[2] = -1.0;
              vector_29.m256_f32[3] = -1.0;
              vector_29.m256_f32[4] = -1.0;
              vector_29.m256_f32[5] = -1.0;
              vector_29.m256_f32[6] = -1.0;
              vector_29.m256_f32[7] = -1.0;
              vector_30.m256_f32[0] = 1.0;
              vector_30.m256_f32[1] = 1.0;
              vector_30.m256_f32[2] = 1.0;
              vector_30.m256_f32[3] = 1.0;
              vector_30.m256_f32[4] = 1.0;
              vector_30.m256_f32[5] = 1.0;
              vector_30.m256_f32[6] = 1.0;
              vector_30.m256_f32[7] = 1.0;
              vector_31.m256_f32[0] = 32768.0;
              vector_31.m256_f32[1] = 32768.0;
              vector_31.m256_f32[2] = 32768.0;
              vector_31.m256_f32[3] = 32768.0;
              vector_31.m256_f32[4] = 32768.0;
              vector_31.m256_f32[5] = 32768.0;
              vector_31.m256_f32[6] = 32768.0;
              vector_31.m256_f32[7] = 32768.0;
              value_26 = 0;
              value_20 = value_17 & 0xFFFFFFFFFFFFFFF0LL;
              do
              {
                vector_32 = s[value_26 / 8];
                vector_33 = s[value_26 / 8 + 1];
                vector_34 = v256_cmpordps((Vec256)vector_4, vector_32);
                vector_35 = v256_cmpordps((Vec256)vector_4, vector_33);
                vector_36 = v256_cmpleps(vector_32, vector_29);
                vector_37 = v256_cmpleps(vector_33, vector_29);
                vector_38 = v256_cmpleps(vector_30, vector_32);
                vector_39 = v256_cmpleps(vector_30, vector_33);
                vector_40 = v256_cvttps2dq(v256_mulps(vector_31, vector_32));
                vector_41 = v256_cvttps2dq(v256_mulps(vector_31, vector_33));
                *(uint128 *)&text_1[2 * value_26] = *(uint128 *)&PUT_DOWN(v_packssdw(*(Vec128 *)vector_34.m256_f32, *(Vec128 *)&vector_34.m256_f32[4]))
                                        & *(uint128 *)&PUT_DOWN(v_pblendvb(
                                                        v_pblendvb(
                                                          v_packssdw(*(Vec128 *)vector_40.m256i_i8, *(Vec128 *)&vector_40.m256i_u64[2]),
                                                          (Vec128)wav_block_ab74f0,
                                                          v_packssdw(*(Vec128 *)vector_38.m256_f32, *(Vec128 *)&vector_38.m256_f32[4])),
                                                        (Vec128)wav_block_ab8240,
                                                        v_packssdw(*(Vec128 *)vector_36.m256_f32, *(Vec128 *)&vector_36.m256_f32[4])));
                *(uint128 *)&text_1[2 * value_26 + 16] = *(uint128 *)&PUT_DOWN(v_packssdw(*(Vec128 *)vector_35.m256_f32, *(Vec128 *)&vector_35.m256_f32[4]))
                                             & *(uint128 *)&PUT_DOWN(v_pblendvb(
                                                             v_pblendvb(
                                                               v_packssdw(*(Vec128 *)vector_41.m256i_i8, *(Vec128 *)&vector_41.m256i_u64[2]),
                                                               (Vec128)wav_block_ab74f0,
                                                               v_packssdw(*(Vec128 *)vector_39.m256_f32, *(Vec128 *)&vector_39.m256_f32[4])),
                                                             (Vec128)wav_block_ab8240,
                                                             v_packssdw(*(Vec128 *)vector_37.m256_f32, *(Vec128 *)&vector_37.m256_f32[4])));
                value_26 += 16LL;
              }
              while ( value_20 != value_26 );
              if ( value_17 != value_20 )
              {
                value_18 = 0;
                value_19 = __SETP__(value_17 & 8, 0);
                if ( (value_17 & 8) != 0 )
                  goto LABEL_42;
                do
                {
LABEL_60:
                  _XMM0 = AS(Vec128, LOW32(s[0].m256_f32[value_20]));
                  __asm { vucomiss xmm0, xmm0 }
                  if ( value_19 )
                  {
                    LOW16(value_28) = 0;
                  }
                  else
                  {
                    __asm { vucomiss xmm10, xmm0 }
                    LOW16(value_28) = 0x8000;
                    if ( value_18 )
                    {
                      __asm { vucomiss xmm0, cs:int_aedad8 }
                      value_28 = (int)(float)(*(float *)&_XMM0 * 32768.0);
                    }
                  }
                  *(uint16 *)&text_1[2 * value_20++] = value_28;
LABEL_59:
                  value_18 = value_17 < value_20;
                  value_19 = __SETP__(value_17, value_20);
                }
                while ( value_17 != value_20 );
              }
            }
          }
          else
          {
            memset(text_1, 0, 2 * value_17);
            pointer_3 = pointer_11;
          }
LABEL_26:
          value_1 += drwav_read_pcm_frames_3;
          text_1 += 2 * value_17;
          value_2 -= drwav_read_pcm_frames_3;
          if ( !value_2 )
            return value_1;
        }
      case 6:
        memset(s, 0, sizeof(s));
        pointer_4 = pointer_11;
        value_7 = pointer_11[61];
        if ( (value_7 & 7) != 0 )
        {
          value_8 = pointer_11[44];
          value_9 = pointer_11[39];
        }
        else
        {
          value_9 = pointer_11[39];
          value_8 = (uint32)(value_9 * value_7) >> 3;
        }
        value_1 = 0;
        if ( !value_8 )
          return value_1;
        if ( value_8 != value_9 )
          return value_1;
        value_29 = pointer_11[60];
        value_1 = 0;
        if ( value_8 < value_29 || (uint16)value_8 % (uint16)value_29 )
          return value_1;
        value_1 = 0;
        value_74 = 0x1000u / (uint16)value_8;
        value_73 = (uint16)((uint16)value_8 / (uint16)value_29);
        while ( 2 )
        {
          value_30 = value_74;
          if ( value_2 < value_74 )
            value_30 = value_2;
          drwav_read_pcm_frames_4 = drwav_read_pcm_frames(pointer_4, value_30, s);
          if ( !drwav_read_pcm_frames_4 )
            return value_1;
          if ( drwav_read_pcm_frames_4 > value_30 )
            assert_fail("drwav_read_pcm_frames_s16__alaw", "../tools/airplay_rx/../../vendor/dr_libs/dr_wav.h", 7039, "framesRead <= framesToReadThisIteration");
          pointer_4 = pointer_11;
          value_31 = pointer_11[60];
          value_32 = value_31 * drwav_read_pcm_frames_4;
          if ( value_73 * value_31 * drwav_read_pcm_frames_4 >= 0x1001 )
            assert_fail("drwav_read_pcm_frames_s16__alaw", "../tools/airplay_rx/../../vendor/dr_libs/dr_wav.h", 7044, "0");
          if ( !(uint16)value_31 )
            goto LABEL_71;
          if ( value_32 < 4 )
          {
            value_33 = 0;
            goto LABEL_89;
          }
          if ( value_32 < 0x10 )
          {
            value_33 = 0;
            goto LABEL_86;
          }
          value_34 = 0;
          value_33 = value_32 & 0xFFFFFFFFFFFFFFF0LL;
          do
          {
            vector_42 = v_pinsrw(
                    v_pinsrw(
                      v_pinsrw(
                        v_pinsrw(
                          v_pinsrw(
                            v_pinsrw(
                              v_pinsrw((Vec128)wav_data_3483270[LOW8(s[0].m256_f32[value_34 / 4 + 2])], (Vec128)wav_data_3483270[BYTE1(s[0].m256_f32[value_34 / 4 + 2])], 1),
                              (Vec128)wav_data_3483270[BYTE2(s[0].m256_f32[value_34 / 4 + 2])],
                              2),
                            (Vec128)wav_data_3483270[HIGH8(s[0].m256_f32[value_34 / 4 + 2])],
                            3),
                          (Vec128)wav_data_3483270[LOW8(s[0].m256_f32[value_34 / 4 + 3])],
                          4),
                        (Vec128)wav_data_3483270[BYTE1(s[0].m256_f32[value_34 / 4 + 3])],
                        5),
                      (Vec128)wav_data_3483270[BYTE2(s[0].m256_f32[value_34 / 4 + 3])],
                      6),
                    (Vec128)wav_data_3483270[HIGH8(s[0].m256_f32[value_34 / 4 + 3])],
                    7);
            *(Vec128 *)&text_1[2 * value_34] = v_pinsrw(
                                         v_pinsrw(
                                           v_pinsrw(
                                             v_pinsrw(
                                               v_pinsrw(
                                                 v_pinsrw(
                                                   v_pinsrw(
                                                     (Vec128)wav_data_3483270[LOW8(s[0].m256_f32[value_34 / 4])],
                                                     (Vec128)wav_data_3483270[BYTE1(s[0].m256_f32[value_34 / 4])],
                                                     1),
                                                   (Vec128)wav_data_3483270[BYTE2(s[0].m256_f32[value_34 / 4])],
                                                   2),
                                                 (Vec128)wav_data_3483270[HIGH8(s[0].m256_f32[value_34 / 4])],
                                                 3),
                                               (Vec128)wav_data_3483270[LOW8(s[0].m256_f32[value_34 / 4 + 1])],
                                               4),
                                             (Vec128)wav_data_3483270[BYTE1(s[0].m256_f32[value_34 / 4 + 1])],
                                             5),
                                           (Vec128)wav_data_3483270[BYTE2(s[0].m256_f32[value_34 / 4 + 1])],
                                           6),
                                         (Vec128)wav_data_3483270[HIGH8(s[0].m256_f32[value_34 / 4 + 1])],
                                         7);
            *(Vec128 *)&text_1[2 * value_34 + 16] = vector_42;
            value_34 += 16LL;
          }
          while ( value_33 != value_34 );
          if ( value_32 != value_33 )
          {
            if ( (value_32 & 0xC) != 0 )
            {
LABEL_86:
              value_35 = value_33;
              value_33 = value_32 & 0xFFFFFFFFFFFFFFFCLL;
              do
              {
                *(uint64 *)&text_1[2 * value_35] = v_pinsrw(
                                            v_pinsrw(
                                              v_pinsrw(
                                                (Vec128)wav_data_3483270[*((uint8 *)s[0].m256_f32 + value_35)],
                                                (Vec128)wav_data_3483270[*((uint8 *)s[0].m256_f32 + value_35 + 1)],
                                                1),
                                              (Vec128)wav_data_3483270[*((uint8 *)s[0].m256_f32 + value_35 + 2)],
                                              2),
                                            (Vec128)wav_data_3483270[*((uint8 *)s[0].m256_f32 + value_35 + 3)],
                                            3).m128i_u64[0];
                value_35 += 4LL;
              }
              while ( value_33 != value_35 );
              goto LABEL_90;
            }
            do
            {
LABEL_89:
              *(uint16 *)&text_1[2 * value_33] = wav_data_3483270[*((uint8 *)s[0].m256_f32 + value_33)];
              ++value_33;
LABEL_90:
              ;
            }
            while ( value_32 != value_33 );
          }
LABEL_71:
          value_1 += drwav_read_pcm_frames_4;
          text_1 += 2 * value_32;
          value_2 -= drwav_read_pcm_frames_4;
          if ( !value_2 )
            return value_1;
          continue;
        }
      case 7:
        memset(s, 0, sizeof(s));
        pointer_5 = pointer_11;
        value_10 = pointer_11[61];
        if ( (value_10 & 7) != 0 )
        {
          value_11 = pointer_11[44];
          value_12 = pointer_11[39];
        }
        else
        {
          value_12 = pointer_11[39];
          value_11 = (uint32)(value_12 * value_10) >> 3;
        }
        value_1 = 0;
        if ( !value_11 )
          return value_1;
        if ( value_11 != value_12 )
          return value_1;
        value_36 = pointer_11[60];
        value_1 = 0;
        if ( value_11 < value_36 || (uint16)value_11 % (uint16)value_36 )
          return value_1;
        value_1 = 0;
        value_74 = 0x1000u / (uint16)value_11;
        value_73 = (uint16)((uint16)value_11 / (uint16)value_36);
        while ( 2 )
        {
          value_37 = value_74;
          if ( value_2 < value_74 )
            value_37 = value_2;
          drwav_read_pcm_frames_5 = drwav_read_pcm_frames(pointer_5, value_37, s);
          if ( !drwav_read_pcm_frames_5 )
            return value_1;
          if ( drwav_read_pcm_frames_5 > value_37 )
            assert_fail(
              "drwav_read_pcm_frames_s16__mulaw",
              "../tools/airplay_rx/../../vendor/dr_libs/dr_wav.h",
              7089,
              "framesRead <= framesToReadThisIteration");
          pointer_5 = pointer_11;
          value_38 = pointer_11[60];
          value_39 = value_38 * drwav_read_pcm_frames_5;
          if ( value_73 * value_38 * drwav_read_pcm_frames_5 >= 0x1001 )
            assert_fail("drwav_read_pcm_frames_s16__mulaw", "../tools/airplay_rx/../../vendor/dr_libs/dr_wav.h", 7094, "0");
          if ( !(uint16)value_38 )
            goto LABEL_98;
          if ( value_39 < 4 )
          {
            value_40 = 0;
            goto LABEL_116;
          }
          if ( value_39 < 0x10 )
          {
            value_40 = 0;
            goto LABEL_113;
          }
          value_41 = 0;
          value_40 = value_39 & 0xFFFFFFFFFFFFFFF0LL;
          do
          {
            vector_43 = v_pinsrw(
                     v_pinsrw(
                       v_pinsrw(
                         v_pinsrw(
                           v_pinsrw(
                             v_pinsrw(
                               v_pinsrw((Vec128)wav_data_3483470[LOW8(s[0].m256_f32[value_41 / 4 + 2])], (Vec128)wav_data_3483470[BYTE1(s[0].m256_f32[value_41 / 4 + 2])], 1),
                               (Vec128)wav_data_3483470[BYTE2(s[0].m256_f32[value_41 / 4 + 2])],
                               2),
                             (Vec128)wav_data_3483470[HIGH8(s[0].m256_f32[value_41 / 4 + 2])],
                             3),
                           (Vec128)wav_data_3483470[LOW8(s[0].m256_f32[value_41 / 4 + 3])],
                           4),
                         (Vec128)wav_data_3483470[BYTE1(s[0].m256_f32[value_41 / 4 + 3])],
                         5),
                       (Vec128)wav_data_3483470[BYTE2(s[0].m256_f32[value_41 / 4 + 3])],
                       6),
                     (Vec128)wav_data_3483470[HIGH8(s[0].m256_f32[value_41 / 4 + 3])],
                     7);
            *(Vec128 *)&text_1[2 * value_41] = v_pinsrw(
                                         v_pinsrw(
                                           v_pinsrw(
                                             v_pinsrw(
                                               v_pinsrw(
                                                 v_pinsrw(
                                                   v_pinsrw(
                                                     (Vec128)wav_data_3483470[LOW8(s[0].m256_f32[value_41 / 4])],
                                                     (Vec128)wav_data_3483470[BYTE1(s[0].m256_f32[value_41 / 4])],
                                                     1),
                                                   (Vec128)wav_data_3483470[BYTE2(s[0].m256_f32[value_41 / 4])],
                                                   2),
                                                 (Vec128)wav_data_3483470[HIGH8(s[0].m256_f32[value_41 / 4])],
                                                 3),
                                               (Vec128)wav_data_3483470[LOW8(s[0].m256_f32[value_41 / 4 + 1])],
                                               4),
                                             (Vec128)wav_data_3483470[BYTE1(s[0].m256_f32[value_41 / 4 + 1])],
                                             5),
                                           (Vec128)wav_data_3483470[BYTE2(s[0].m256_f32[value_41 / 4 + 1])],
                                           6),
                                         (Vec128)wav_data_3483470[HIGH8(s[0].m256_f32[value_41 / 4 + 1])],
                                         7);
            *(Vec128 *)&text_1[2 * value_41 + 16] = vector_43;
            value_41 += 16LL;
          }
          while ( value_40 != value_41 );
          if ( value_39 != value_40 )
          {
            if ( (value_39 & 0xC) != 0 )
            {
LABEL_113:
              value_42 = value_40;
              value_40 = value_39 & 0xFFFFFFFFFFFFFFFCLL;
              do
              {
                *(uint64 *)&text_1[2 * value_42] = v_pinsrw(
                                             v_pinsrw(
                                               v_pinsrw(
                                                 (Vec128)wav_data_3483470[*((uint8 *)s[0].m256_f32 + value_42)],
                                                 (Vec128)wav_data_3483470[*((uint8 *)s[0].m256_f32 + value_42 + 1)],
                                                 1),
                                               (Vec128)wav_data_3483470[*((uint8 *)s[0].m256_f32 + value_42 + 2)],
                                               2),
                                             (Vec128)wav_data_3483470[*((uint8 *)s[0].m256_f32 + value_42 + 3)],
                                             3).m128i_u64[0];
                value_42 += 4LL;
              }
              while ( value_40 != value_42 );
              goto LABEL_117;
            }
            do
            {
LABEL_116:
              *(uint16 *)&text_1[2 * value_40] = wav_data_3483470[*((uint8 *)s[0].m256_f32 + value_40)];
              ++value_40;
LABEL_117:
              ;
            }
            while ( value_39 != value_40 );
          }
LABEL_98:
          value_1 += drwav_read_pcm_frames_5;
          text_1 += 2 * value_39;
          value_2 -= drwav_read_pcm_frames_5;
          if ( !value_2 )
            return value_1;
          continue;
        }
      case 17:
        return drwav_read_pcm_frames_s16__ima(pointer_1, arg_1, arg_2);
      default:
        return value_1;
    }
  }
  arg_2 = 0;
  if ( value_3 == 17 )
    return drwav_read_pcm_frames_s16__ima(pointer_1, arg_1, arg_2);
  if ( value_3 == 2 )
    return drwav_read_pcm_frames_s16__msadpcm(pointer_1, arg_1, arg_2);
  return drwav_read_pcm_frames(pointer_1, arg_1, 0);
}
// clang-format on

// ============================================================================
//  Metadata
// ============================================================================

// Handles one WAV metadata chunk.
int64 drwav__metadata_process_chunk(int64 arg_1, int64 arg_2) {
    uint64 value_1, value_9, value_14, list_labelled_cue_region_to_metadata_obj, value_21, value_22, value_26, value_35, value_37, value_40,
        value_43, value_44, value_48, value_49;
    uint64 value_50, value_51, value_64;
    Vec128 vector_1;
    int value_2, value_3, value_11, value_54, value_55, value_56, value_57, value_58, value_60;
    int64 value_4, value_5, value_6, value_7, value_8, value_10, cue_to_metadata_obj, value_12, value_13, value_15, value_17, value_23,
        value_24, value_25;
    int64 value_27, value_28, value_29, value_30, value_31, value_32, value_33, value_34, value_36, value_38, value_39, value_41, value_45,
        value_46;
    int64 value_47, value_53, value_62, value_63;
    uint8 value_16, value_19;
    char value_18, value_61;
    bool value_20, value_42, value_65;
    uint32 value_59;
    uint128 *next_object;
    uint128 *get_next_object;
    uint128 *get_next_object_2;
    uint128 *get_next_object_3;
    uint32 *pointer_1;
    uint32 (*value_52)(int64, int64, int64);
    char s[4];
    int buffer_1[8];
    uint64 buffer_2[6];

    buffer_2[0] = 0;
    switch (*(uint8 *)arg_2) {
    case 'L':
        if (AT(uint8, arg_2, 1) != 73 || AT(uint8, arg_2, 2) != 83 || AT(uint8, arg_2, 3) != 84)
            goto LABEL_55;
        goto LABEL_9;
    case 'a':
        if (AT(uint8, arg_2, 1) != 99 || AT(uint8, arg_2, 2) != 105 || AT(uint8, arg_2, 3) != 100)
            goto LABEL_55;
        if (AT(uint64, arg_2, 16) != 24)
            return buffer_2[0];
        value_2 = AT(uint32, arg_1, 24);
        if (value_2 != 1) {
            if (value_2)
            LABEL_194:
                assert_fail("drwav__metadata_get_next_object", "../tools/airplay_rx/../../vendor/dr_libs/dr_wav.h", 2207,
                            "pParser->stage == drwav__metadata_parser_stage_read");
            goto LABEL_54;
        }
        value_22 = AT(uint64, arg_1, 64);
        if (value_22 >= AT(uint32, arg_1, 40))
            goto LABEL_162;
        value_23 = AT(uint64, arg_1, 32);
        value_24 = 112 * value_22;
        *(uint128 *)(value_23 + value_24 + 80) = 0u;
        *(uint128 *)(value_23 + 112 * value_22 + 96) = 0u;
        *(uint128 *)(value_23 + value_24 + 64) = 0u;
        *(uint128 *)(value_23 + 112 * value_22 + 80) = 0u;
        *(uint128 *)(value_23 + value_24 + 32) = 0u;
        *(uint128 *)(value_23 + 112 * value_22 + 48) = 0u;
        AT(uint128, value_23, value_24) = 0u;
        *(uint128 *)(value_23 + 112 * value_22 + 16) = 0u;
        value_25 = (*(int64(**)(uint64, char *, int64, double))arg_1)(AT(uint64, arg_1, 16), s, 24, 0.0);
        if (AT(uint32, arg_1, 24) != 1)
            assert_fail("drwav__read_acid_to_metadata_obj", "../tools/airplay_rx/../../vendor/dr_libs/dr_wav.h", 2438,
                        "pParser->stage == drwav__metadata_parser_stage_read");
        if (value_25 == 24) {
            pointer_1 = (uint32 *)(value_24 + value_23);
            *pointer_1 = 16;
            pointer_1[2] = *(uint32 *)s;
            pointer_1[3] = value_54;
            pointer_1[4] = value_55;
            pointer_1[5] = value_56;
            pointer_1[6] = value_57;
            value_25 = 24;
            pointer_1[7] = value_58;
        }
        goto LABEL_163;
    case 'b':
        if (AT(uint8, arg_2, 1) != 101 || AT(uint8, arg_2, 2) != 120 || AT(uint8, arg_2, 3) != 116)
            goto LABEL_55;
        if (AT(uint64, arg_2, 16) >= 0x25Au) {
            if (AT(uint32, arg_1, 24)) {
                next_object = drwav__metadata_get_next_object(arg_1);
                buffer_2[0] = drwav__read_bext_to_metadata_obj(arg_1, next_object, AT(uint64, arg_2, 16));
                if (buffer_2[0] == AT(uint64, arg_2, 16))
                    ++AT(uint64, arg_1, 64);
            } else {
                value_61 = 0;
                if (drwav__metadata_parser_read((void *)arg_1, s, 256, buffer_2) == 256) {
                    value_48 = s[0] ? strlen(&s[1]) - 533 : -534LL;
                    LOW8(value_60) = 0;
                    if (drwav__metadata_parser_read((void *)arg_1, s, 32, buffer_2) == 32) {
                        value_49 = s[0] ? strlen(&s[1]) + 1 : 0LL;
                        LOW8(value_60) = 0;
                        if (drwav__metadata_parser_read((void *)arg_1, s, 32, buffer_2) == 32) {
                            if (s[0])
                                value_50 = strlen(&s[1]) + 1;
                            else
                                value_50 = 0;
                            AT(uint64, arg_1, 72) += AT(uint64, arg_2, 16) + value_50 + value_49 + value_48;
                            ++AT(uint32, arg_1, 40);
                        }
                    }
                }
            }
        }
        return buffer_2[0];
    case 'c':
        if (AT(uint8, arg_2, 1) != 117 || AT(uint8, arg_2, 2) != 101 || AT(uint8, arg_2, 3) != 32)
            goto LABEL_55;
        value_9 = AT(uint64, arg_2, 16);
        if (value_9 < 4)
            return buffer_2[0];
        if (!AT(uint32, arg_1, 24)) {
            ++AT(uint32, arg_1, 40);
            AT(uint64, arg_1, 72) += value_9 + ~(value_9 - 24 * ((uint64)(((value_9 - 4) * (uint128)0LL) >> 64) >> 4) - 4) + 4;
            return buffer_2[0];
        }
        get_next_object = drwav__metadata_get_next_object(arg_1);
        value_10 = arg_1;
        cue_to_metadata_obj = drwav__read_cue_to_metadata_obj(arg_1, arg_2, get_next_object, s);
        buffer_2[0] = cue_to_metadata_obj;
        if (!*(uint32 *)s && cue_to_metadata_obj == AT(uint64, arg_2, 16))
            goto LABEL_47;
        return buffer_2[0];
    case 'i':
        if (AT(uint8, arg_2, 1) != 110 || AT(uint8, arg_2, 2) != 115 || AT(uint8, arg_2, 3) != 116)
            goto LABEL_55;
        if (AT(uint64, arg_2, 16) != 7)
            return buffer_2[0];
        value_11 = AT(uint32, arg_1, 24);
        if (value_11 == 1) {
            value_44 = AT(uint64, arg_1, 64);
            if (value_44 >= AT(uint32, arg_1, 40)) {
            LABEL_162:
                value_25 = 0;
            } else {
                value_45 = AT(uint64, arg_1, 32);
                value_46 = 112 * value_44;
                *(uint128 *)(value_45 + value_46 + 80) = 0u;
                *(uint128 *)(value_45 + 112 * value_44 + 96) = 0u;
                *(uint128 *)(value_45 + value_46 + 64) = 0u;
                *(uint128 *)(value_45 + 112 * value_44 + 80) = 0u;
                *(uint128 *)(value_45 + value_46 + 32) = 0u;
                *(uint128 *)(value_45 + 112 * value_44 + 48) = 0u;
                AT(uint128, value_45, value_46) = 0u;
                *(uint128 *)(value_45 + 112 * value_44 + 16) = 0u;
                value_25 = (*(int64(**)(uint64, char *, int64, double))arg_1)(AT(uint64, arg_1, 16), s, 7, 0.0);
                if (AT(uint32, arg_1, 24) != 1)
                    assert_fail("drwav__read_inst_to_metadata_obj", "../tools/airplay_rx/../../vendor/dr_libs/dr_wav.h", 2411,
                                "pParser->stage == drwav__metadata_parser_stage_read");
                if (value_25 == 7) {
                    value_47 = value_46 + value_45;
                    *(uint32 *)value_47 = 4;
                    AT(uint8, value_47, 8) = s[0];
                    AT(uint8, value_47, 9) = s[1];
                    AT(uint8, value_47, 10) = s[2];
                    AT(uint8, value_47, 11) = s[3];
                    AT(uint16, value_47, 12) = value_54;
                    AT(uint8, value_47, 14) = BYTE2(value_54);
                    value_25 = 7;
                }
            }
        LABEL_163:
            buffer_2[0] = value_25;
            if (value_25 == AT(uint64, arg_2, 16))
                ++AT(uint64, arg_1, 64);
        } else {
            if (value_11)
                goto LABEL_194;
        LABEL_54:
            ++AT(uint32, arg_1, 40);
        }
        return buffer_2[0];
    case 'l':
        if (AT(uint8, arg_2, 1) != 105 || AT(uint8, arg_2, 2) != 115 || AT(uint8, arg_2, 3) != 116)
            goto LABEL_55;
    LABEL_9:
        value_1 = AT(uint64, arg_2, 16);
        if (!value_1)
            return buffer_2[0];
        vector_1.m128i_i64[1] = 0;
        value_63 = 0;
        while (2) {
            if (value_1 - vector_1.m128i_i64[1] < 4)
                return buffer_2[0];
            if (!*(uint64 *)arg_1)
                goto LABEL_192;
            value_13 = (*(int64(**)(uint64, char *, int64))arg_1)(AT(uint64, arg_1, 16), s, 4);
            vector_1.m128i_i64[1] += value_13;
            buffer_2[0] = vector_1.m128i_i64[1];
            if (value_13 != 4)
                return buffer_2[0];
            if (s[0] == 73) {
                if (s[1] != 78 || s[2] != 70 || s[3] != 79) {
                LABEL_73:
                    if (AT(uint64, arg_2, 16) - vector_1.m128i_i64[1] < 4uLL)
                        return buffer_2[0];
                    if (drwav__metadata_parser_read((void *)arg_1, buffer_1, 4, buffer_2) != 4)
                        return buffer_2[0];
                    value_14 = (uint32)buffer_1[0];
                    vector_1.m128i_i64[1] = buffer_2[0];
                    value_15 = buffer_1[0] & 1;
                    if (value_15 + (uint64)(uint32)buffer_1[0] > AT(uint64, arg_2, 16) - buffer_2[0])
                        return buffer_2[0];
                    switch (s[0]) {
                    case 'I':
                        if (!(s[1] ^ 0x53 | s[2] ^ 0x46 | s[3] ^ 0x54)) {
                            list_labelled_cue_region_to_metadata_obj =
                                drwav__metadata_process_info_text_chunk(arg_1, (uint32)buffer_1[0], 512);
                            goto LABEL_125;
                        }
                        value_16 = s[1] ^ 0x43;
                        if (!(s[1] ^ 0x43 | s[2] ^ 0x4F | s[3] ^ 0x50)) {
                            list_labelled_cue_region_to_metadata_obj =
                                drwav__metadata_process_info_text_chunk(arg_1, (uint32)buffer_1[0], 1024);
                            goto LABEL_125;
                        }
                        if (!(s[1] ^ 0x4E | s[2] ^ 0x41 | s[3] ^ 0x4D)) {
                            list_labelled_cue_region_to_metadata_obj =
                                drwav__metadata_process_info_text_chunk(arg_1, (uint32)buffer_1[0], 2048);
                            goto LABEL_125;
                        }
                        value_18 = s[2] ^ 0x52;
                        if ((s[2] ^ 0x52 | s[1] ^ 0x41) == 0 && s[3] == 84) {
                            list_labelled_cue_region_to_metadata_obj =
                                drwav__metadata_process_info_text_chunk(arg_1, (uint32)buffer_1[0], 4096);
                            goto LABEL_125;
                        }
                        LOW8(value_64) = (s[2] ^ 0x52 | s[1] ^ 0x41) == 0;
                        if ((value_16 | s[2] ^ 0x4D) == 0 && s[3] == 84) {
                            list_labelled_cue_region_to_metadata_obj =
                                drwav__metadata_process_info_text_chunk(arg_1, (uint32)buffer_1[0], 0x2000);
                            goto LABEL_125;
                        }
                        value_65 = (value_16 | s[2] ^ 0x4D) == 0;
                        value_19 = s[3] ^ 0x44;
                        if (!(s[3] ^ 0x44 | (uint8)(value_18 | value_16))) {
                            list_labelled_cue_region_to_metadata_obj =
                                drwav__metadata_process_info_text_chunk(arg_1, (uint32)buffer_1[0], 0x4000);
                            goto LABEL_125;
                        }
                        if (!(s[1] ^ 0x47 | s[2] ^ 0x4E | s[3] ^ 0x52)) {
                            list_labelled_cue_region_to_metadata_obj =
                                drwav__metadata_process_info_text_chunk(arg_1, (uint32)buffer_1[0], 0x8000);
                            goto LABEL_125;
                        }
                        if (!(value_19 | (uint8)(value_18 | s[1] ^ 0x50))) {
                            list_labelled_cue_region_to_metadata_obj =
                                drwav__metadata_process_info_text_chunk(arg_1, (uint32)buffer_1[0], 0x10000);
                            goto LABEL_125;
                        }
                        if (!((uint8)(value_18 | s[1] ^ 0x54) | s[3] ^ 0x4B)) {
                            list_labelled_cue_region_to_metadata_obj =
                                drwav__metadata_process_info_text_chunk(arg_1, (uint32)buffer_1[0], 0x20000);
                            goto LABEL_125;
                        }
                        if (((s[3] == 76) & (uint8)value_64) == 1) {
                            list_labelled_cue_region_to_metadata_obj =
                                drwav__metadata_process_info_text_chunk(arg_1, (uint32)buffer_1[0], 0x40000);
                            goto LABEL_125;
                        }
                        if (s[3] == 83 && value_65) {
                            list_labelled_cue_region_to_metadata_obj =
                                drwav__metadata_process_info_text_chunk(arg_1, (uint32)buffer_1[0], 0x80000);
                            goto LABEL_125;
                        }
                        if (!(s[2] ^ 0x45 | s[1] ^ 0x4B | s[3] ^ 0x59)) {
                            list_labelled_cue_region_to_metadata_obj =
                                drwav__metadata_process_info_text_chunk(arg_1, (uint32)buffer_1[0], 0x100000);
                            goto LABEL_125;
                        }
                        if (!(value_19 | s[2] ^ 0x45 | s[1] ^ 0x4D)) {
                            list_labelled_cue_region_to_metadata_obj =
                                drwav__metadata_process_info_text_chunk(arg_1, (uint32)buffer_1[0], 0x200000);
                            goto LABEL_125;
                        }
                        if (!(s[2] ^ 0x42 | s[1] ^ 0x53 | s[3] ^ 0x4A)) {
                            list_labelled_cue_region_to_metadata_obj =
                                drwav__metadata_process_info_text_chunk(arg_1, (uint32)buffer_1[0], 0x400000);
                            goto LABEL_125;
                        }
                        break;
                    case 'n':
                        if (s[1] == 111 && s[2] == 116 && s[3] == 101)
                            goto LABEL_87;
                        break;
                    case 'l':
                        if (s[1] ^ 0x61 | s[2] ^ 0x62 | s[3] ^ 0x6C) {
                            if (!(s[1] ^ 0x74 | s[2] ^ 0x78 | s[3] ^ 0x74)) {
                                if (buffer_1[0] >= 0x14u) {
                                    if (AT(uint32, arg_1, 24)) {
                                        value_62 = arg_1;
                                        get_next_object_2 = drwav__metadata_get_next_object(arg_1);
                                        list_labelled_cue_region_to_metadata_obj =
                                            drwav__read_list_labelled_cue_region_to_metadata_obj(value_62, get_next_object_2, value_14);
                                        goto LABEL_90;
                                    }
                                    value_17 = -19;
                                    goto LABEL_100;
                                }
                                goto LABEL_94;
                            }
                            break;
                        }
                    LABEL_87:
                        if (buffer_1[0] >= 4u) {
                            if (AT(uint32, arg_1, 24)) {
                                value_62 = arg_1;
                                get_next_object_3 = drwav__metadata_get_next_object(arg_1);
                                vector_1.m128i_i64[0] = (uint8)s[3];
                                list_labelled_cue_region_to_metadata_obj = drwav__read_list_label_or_note_to_metadata_obj(
                                    value_62, (int64)get_next_object_3, value_14,
                                    ((uint8)(v_pinsrb(v_pinsrb((Vec128) * (uint32 *)s, (Vec128)(uint8)s[2], 2), vector_1, 3).m128i_u32[0] !=
                                             1818386796)
                                     << 6) +
                                        64);
                            LABEL_90:
                                if (list_labelled_cue_region_to_metadata_obj == value_14) {
                                    ++AT(uint64, arg_1, 64);
                                    vector_1.m128i_i64[1] += value_14;
                                LABEL_129:
                                    buffer_2[0] = vector_1.m128i_i64[1];
                                    goto LABEL_130;
                                }
                                goto LABEL_125;
                            }
                            value_17 = -3;
                        LABEL_100:
                            ++AT(uint32, arg_1, 40);
                            AT(uint64, arg_1, 72) += value_14 + value_17;
                            list_labelled_cue_region_to_metadata_obj = 0;
                            goto LABEL_126;
                        }
                    LABEL_94:
                        list_labelled_cue_region_to_metadata_obj = 0;
                        goto LABEL_126;
                    }
                    list_labelled_cue_region_to_metadata_obj =
                        drwav__metadata_process_unknown_chunk((void *)arg_1, s, buffer_1[0], value_63);
                LABEL_125:
                    vector_1.m128i_i64[1] += list_labelled_cue_region_to_metadata_obj;
                    buffer_2[0] = vector_1.m128i_i64[1];
                    if (list_labelled_cue_region_to_metadata_obj > value_14)
                        assert_fail("drwav__metadata_process_chunk", "../tools/airplay_rx/../../vendor/dr_libs/dr_wav.h", 3106,
                                    "subchunkBytesRead <= subchunkDataSize");
                LABEL_126:
                    value_20 = value_14 <= list_labelled_cue_region_to_metadata_obj;
                    value_21 = value_14 - list_labelled_cue_region_to_metadata_obj;
                    if (value_20) {
                    LABEL_130:
                        if (!value_15)
                            goto LABEL_59;
                        if ((*(uint32(**)(uint64, int64, int64))(arg_1 + 8))(AT(uint64, arg_1, 16), 1, 1)) {
                            buffer_2[0] = ++vector_1.m128i_i64[1];
                        LABEL_59:
                            value_1 = AT(uint64, arg_2, 16);
                            if (vector_1.m128i_i64[1] >= value_1)
                                return buffer_2[0];
                            continue;
                        }
                        return buffer_2[0];
                    }
                    if ((*(uint32(**)(uint64, uint64, int64))(arg_1 + 8))(AT(uint64, arg_1, 16), (uint32)value_21, 1)) {
                        vector_1.m128i_i64[1] += value_21;
                        goto LABEL_129;
                    }
                    return buffer_2[0];
                }
                value_12 = 2;
            } else {
                if (s[0] != 97 || s[1] != 100 || s[2] != 116 || s[3] != 108)
                    goto LABEL_73;
                value_12 = 3;
            }
            break;
        }
        value_63 = value_12;
        goto LABEL_59;
    case 's':
        if (AT(uint8, arg_2, 1) != 109 || AT(uint8, arg_2, 2) != 112 || AT(uint8, arg_2, 3) != 108)
            goto LABEL_55;
        if (AT(uint64, arg_2, 16) < 0x24u)
            return buffer_2[0];
        value_3 = AT(uint32, arg_1, 24);
        if (value_3 == 1) {
            value_26 = AT(uint64, arg_1, 64);
            if (value_26 >= AT(uint32, arg_1, 40)) {
                value_30 = 0;
                goto LABEL_170;
            }
            value_27 = 112 * value_26;
            value_28 = AT(uint64, arg_1, 32);
            value_63 = arg_2;
            *(uint128 *)(value_28 + value_27 + 80) = 0u;
            *(uint128 *)(value_28 + 112 * value_26 + 96) = 0u;
            *(uint128 *)(value_28 + value_27 + 64) = 0u;
            *(uint128 *)(value_28 + 112 * value_26 + 80) = 0u;
            *(uint128 *)(value_28 + value_27 + 32) = 0u;
            *(uint128 *)(value_28 + 112 * value_26 + 48) = 0u;
            AT(uint128, value_28, value_27) = 0u;
            *(uint128 *)(value_28 + 112 * value_26 + 16) = 0u;
            if (!*(uint64 *)arg_1)
                goto LABEL_192;
            value_10 = arg_1;
            value_29 = (*(int64(**)(uint64, char *, int64, double))arg_1)(AT(uint64, arg_1, 16), s, 36, 0.0);
            if (AT(uint32, arg_1, 24) != 1)
                assert_fail("drwav__read_smpl_to_metadata_obj", "../tools/airplay_rx/../../vendor/dr_libs/dr_wav.h", 2270,
                            "pParser->stage == drwav__metadata_parser_stage_read");
            value_30 = value_29;
            if (value_29 != 36 || (value_30 = 36, AT(uint64, value_63, 16) < 0x24u) || (value_31 = value_59) != 0 || value_60) {
            LABEL_170:
                buffer_2[0] = value_30;
                return buffer_2[0];
            }
            value_32 = value_27 + value_28;
            value_64 = -24LL * value_59;
            value_33 = arg_1;
            *(uint32 *)value_32 = 2;
            AT(uint32, value_32, 8) = *(uint32 *)s;
            AT(uint32, value_32, 12) = value_54;
            AT(uint32, value_32, 16) = value_55;
            AT(uint32, value_32, 20) = value_56;
            AT(uint32, value_32, 24) = value_57;
            AT(uint32, value_32, 28) = value_58;
            AT(uint32, value_32, 36) = value_31;
            AT(uint32, value_32, 40) = 0;
            value_34 = AT(uint64, arg_1, 56);
            if ((value_34 & 7) != 0) {
                value_34 = value_34 - (AT(uint64, arg_1, 56) & 7LL) + 8;
                AT(uint64, arg_1, 56) = value_34;
            }
            value_35 = value_34 + 24 * value_31;
            if (value_35 <= AT(uint64, arg_1, 72) + AT(uint64, arg_1, 48) + 112 * (uint64)AT(uint32, arg_1, 40)) {
                AT(uint64, arg_1, 56) = value_35;
                AT(uint64, value_32, 48) = value_34;
                if (AT(uint32, value_32, 36)) {
                    value_36 = 0;
                    value_37 = 0;
                    while (*(uint64 *)value_33) {
                        value_38 = (*(int64(**)(uint64, int *, int64))value_33)(AT(uint64, value_33, 16), buffer_1, 24);
                        value_30 += value_38;
                        if (value_38 != 24)
                            goto LABEL_170;
                        ++value_37;
                        *(uint32 *)(AT(uint64, value_32, 48) + value_36) = buffer_1[0];
                        *(uint32 *)(AT(uint64, value_32, 48) + value_36 + 4) = buffer_1[1];
                        *(uint32 *)(AT(uint64, value_32, 48) + value_36 + 8) = buffer_1[2];
                        *(uint32 *)(AT(uint64, value_32, 48) + value_36 + 12) = buffer_1[3];
                        *(uint32 *)(AT(uint64, value_32, 48) + value_36 + 16) = buffer_1[4];
                        *(uint32 *)(AT(uint64, value_32, 48) + value_36 + 20) = buffer_1[5];
                        value_36 += 24;
                        value_33 = arg_1;
                        if (value_37 >= AT(uint32, value_32, 36))
                            goto LABEL_152;
                    }
                    goto LABEL_192;
                }
            LABEL_152:
                if (!AT(uint32, value_32, 40)) {
                    value_43 = value_64;
                LABEL_183:
                    if (!value_43)
                        goto LABEL_190;
                    LOW32(value_51) = value_64;
                    value_52 = *(uint32(**)(int64, int64, int64))(arg_1 + 8);
                    value_53 = AT(uint64, arg_1, 16);
                    if (value_64 >> 31) {
                        value_51 = value_64;
                        while (value_52(value_53, 0x7FFFFFFF, 1)) {
                            value_51 -= 0x7FFFFFFFLL;
                            if (value_51 <= 0x7FFFFFFF)
                                goto LABEL_188;
                        }
                        goto LABEL_170;
                    }
                LABEL_188:
                    if (value_52(value_53, (uint32)value_51, 1)) {
                        value_30 += value_64;
                    LABEL_190:
                        buffer_2[0] = value_30;
                        if (value_30 == AT(uint64, value_63, 16))
                        LABEL_47:
                            ++AT(uint64, value_10, 64);
                        return buffer_2[0];
                    }
                    goto LABEL_170;
                }
                value_39 = AT(uint64, value_33, 56);
                value_40 = value_39 + AT(uint32, value_32, 40);
                if (value_40 <= AT(uint64, value_33, 72) + AT(uint64, value_33, 48) + 112 * (uint64)AT(uint32, value_33, 40)) {
                    AT(uint64, arg_1, 56) = value_40;
                    AT(uint64, value_32, 56) = value_39;
                    if (!value_39)
                        assert_fail("drwav__read_smpl_to_metadata_obj", "../tools/airplay_rx/../../vendor/dr_libs/dr_wav.h", 2321,
                                    "pMetadata->data.smpl.pSamplerSpecificData != ((void *)0)");
                    if (!*(uint64 *)arg_1)
                        goto LABEL_192;
                    value_41 = (*(int64(**)(uint64, int64, uint64))arg_1)(AT(uint64, arg_1, 16), value_39, AT(uint32, value_32, 40));
                    value_30 += value_41;
                    value_42 = value_41 == AT(uint32, value_32, 40);
                    value_43 = value_64;
                    if (!value_42)
                        goto LABEL_170;
                    goto LABEL_183;
                }
            }
            assert_fail("drwav__metadata_get_memory", "../tools/airplay_rx/../../vendor/dr_libs/dr_wav.h", 2158,
                        "(pResult + size) <= (pParser->pData + drwav__metadata_memory_capacity(pParser))");
        }
        if (value_3)
            goto LABEL_194;
        if ((*(uint32(**)(uint64, int64, int64))(arg_1 + 8))(AT(uint64, arg_1, 16), 28, 1)) {
            if (*(uint64 *)arg_1) {
                value_4 = (*(int64(**)(uint64, char *, int64))arg_1)(AT(uint64, arg_1, 16), s, 4);
                value_5 = value_4 + 28;
                buffer_2[0] = value_4 + 28;
                if (value_4 != 4)
                    return buffer_2[0];
                if (*(uint64 *)arg_1) {
                    value_6 = *(uint32 *)s;
                    value_7 = (*(int64(**)(uint64, char *, int64))arg_1)(AT(uint64, arg_1, 16), s, 4);
                    buffer_2[0] = value_7 + value_5;
                    if (value_7 == 4 && AT(uint64, arg_2, 16) >= 0x24u && !value_6) {
                        value_8 = *(uint32 *)s;
                        if (!*(uint32 *)s) {
                            ++AT(uint32, arg_1, 40);
                            AT(uint64, arg_1, 72) += value_8 + 7;
                        }
                    }
                    return buffer_2[0];
                }
            }
        LABEL_192:
            assert_fail("drwav__on_read", "../tools/airplay_rx/../../vendor/dr_libs/dr_wav.h", 2065, "onRead != ((void *)0)");
        }
        return 0;
    default:
    LABEL_55:
        buffer_2[0] = drwav__metadata_process_unknown_chunk((void *)arg_1, arg_2, AT(uint64, arg_2, 16), 1);
        return buffer_2[0];
    }
}

// Allocates the block that holds all metadata.
int64 drwav__metadata_alloc(void *pointer_1, int64 arg_1) {
    int64 value_1, value_4, value_5;
    uint32 value_2, value_3;
    uint64 value_6;

    value_1 = *((uint64 *)pointer_1 + 9);
    value_2 = *((uint32 *)pointer_1 + 10);
    value_3 = 0;
    if (value_2 != 0 || value_1 != 0) {
        value_3 = -4;
        value_4 = value_1 + 112LL * value_2;
        if (value_4) {
            (*(void (**)(uint64, uint64))(arg_1 + 24))(*((uint64 *)pointer_1 + 6), *(uint64 *)arg_1);
            value_5 = (*(int64(**)(int64, uint64))(arg_1 + 8))(value_4, *(uint64 *)arg_1);
            value_3 = -4;
            *((uint64 *)pointer_1 + 6) = value_5;
            *((uint64 *)pointer_1 + 7) = value_5;
            if (value_5) {
                value_6 = value_5 + 112LL * *((uint32 *)pointer_1 + 10);
                if (value_6 > value_6 + *((uint64 *)pointer_1 + 9))
                    assert_fail("drwav__metadata_get_memory", "../tools/airplay_rx/../../vendor/dr_libs/dr_wav.h", 2158,
                                "(pResult + size) <= (pParser->pData + drwav__metadata_memory_capacity(pParser))");
                *((uint64 *)pointer_1 + 7) = value_6;
                value_3 = 0;
                *((uint64 *)pointer_1 + 4) = value_5;
                *((uint64 *)pointer_1 + 8) = 0;
            }
        }
    }
    return value_3;
}

// Reads through the callback and counts the bytes.
int64 drwav__metadata_parser_read(void *pointer_1, int64 arg_1, int64 arg_2, int64 arg_3) {
    int64 result;
    int64 (*value_1)(uint64, int64, int64);

    value_1 = *(int64(**)(uint64, int64, int64))pointer_1;
    if (!arg_3)
        return value_1(*((uint64 *)pointer_1 + 2), arg_1, arg_2);
    if (!value_1)
        assert_fail("drwav__on_read", "../tools/airplay_rx/../../vendor/dr_libs/dr_wav.h", 2065, "onRead != ((void *)0)");
    result = value_1(*((uint64 *)pointer_1 + 2), arg_1, arg_2);
    *(uint64 *)arg_3 += result;
    return result;
}

// Returns the next cleared metadata record.
uint128 *drwav__metadata_get_next_object(int64 arg_1) {
    uint64 value_1;
    uint128 *result;

    if (AT(uint32, arg_1, 24) != 1)
        assert_fail("drwav__metadata_get_next_object", "../tools/airplay_rx/../../vendor/dr_libs/dr_wav.h", 2207,
                    "pParser->stage == drwav__metadata_parser_stage_read");
    value_1 = AT(uint64, arg_1, 64);
    if (value_1 >= AT(uint32, arg_1, 40))
        return 0;
    result = (uint128 *)(AT(uint64, arg_1, 32) + 112 * value_1);
    result[5] = 0u;
    result[6] = 0u;
    result[4] = 0u;
    result[5] = 0u;
    result[2] = 0u;
    result[3] = 0u;
    *result = 0u;
    result[1] = 0u;
    return result;
}

// Reads cue points into metadata.
int64 drwav__read_cue_to_metadata_obj(int64 arg_1, int64 arg_2, uint32 *pointer_1, uint32 *pointer_2) {
    int64 value_1, value_2, value_3, value_4, value_5, value_7, value_9;
    int128 wide_1;
    uint64 value_6, value_8;
    uint32 buffer_1[2];
    uint32 buffer_2[11];

    *pointer_2 = -33;
    if (!pointer_1)
        return 0;
    if (!*(uint64 *)arg_1)
        goto LABEL_18;
    value_1 = (*(int64(**)(uint64, uint32 *, int64))arg_1)(AT(uint64, arg_1, 16), buffer_2, 4);
    if (AT(uint32, arg_1, 24) != 1)
        assert_fail("drwav__read_cue_to_metadata_obj", "../tools/airplay_rx/../../vendor/dr_libs/dr_wav.h", 2356,
                    "pParser->stage == drwav__metadata_parser_stage_read");
    value_2 = value_1;
    if (value_1 == 4) {
        *pointer_1 = 8;
        value_2 = 4;
        value_3 = buffer_2[0];
        pointer_1[2] = buffer_2[0];
        *(uint64 *)&wide_1 = AT(uint64, arg_2, 16) - 4LL;
        *((uint64 *)&wide_1 + 1) = 0;
        if ((uint64)((wide_1 * (uint128)0LL) >> 64) >> 4 == value_3) {
            value_4 = 24 * value_3;
            value_5 = AT(uint64, arg_1, 56);
            if ((value_5 & 7) != 0) {
                value_5 = value_5 - (AT(uint64, arg_1, 56) & 7LL) + 8;
                AT(uint64, arg_1, 56) = value_5;
            }
            value_6 = value_5 + value_4;
            if (value_6 > AT(uint64, arg_1, 72) + AT(uint64, arg_1, 48) + 112 * (uint64)AT(uint32, arg_1, 40))
                assert_fail("drwav__metadata_get_memory", "../tools/airplay_rx/../../vendor/dr_libs/dr_wav.h", 2158,
                            "(pResult + size) <= (pParser->pData + drwav__metadata_memory_capacity(pParser))");
            AT(uint64, arg_1, 56) = value_6;
            (*(uint64 *)0x10LL) = value_5;
            if (!value_5)
                assert_fail("drwav__read_cue_to_metadata_obj", "../tools/airplay_rx/../../vendor/dr_libs/dr_wav.h", 2368,
                            "pMetadata->data.cue.pCuePoints != ((void *)0)");
            if (*(uint32 *)((char *)&loc_7 + 1)) {
                value_7 = 0;
                value_8 = 0;
                while (*(uint64 *)arg_1) {
                    value_9 = (*(int64(**)(uint64, uint32 *, int64))arg_1)(AT(uint64, arg_1, 16), buffer_1, 24);
                    value_2 += value_9;
                    if (value_9 != 24)
                        return value_2;
                    ++value_8;
                    *(uint32 *)((*(uint64 *)0x10LL) + value_7) = buffer_1[0];
                    *(uint32 *)((*(uint64 *)0x10LL) + value_7 + 4) = buffer_1[1];
                    value_7 += 24;
                    if (value_8 >= *(uint32 *)((char *)&loc_7 + 1))
                        goto LABEL_15;
                }
            LABEL_18:
                assert_fail("drwav__on_read", "../tools/airplay_rx/../../vendor/dr_libs/dr_wav.h", 2065, "onRead != ((void *)0)");
            }
        LABEL_15:
            *pointer_2 = 0;
        }
    }
    return value_2;
}

// Reads a broadcast extension chunk into metadata.
int64 drwav__read_bext_to_metadata_obj(int64 arg_1, int64 arg_2, int64 arg_3) {
    int64 result, value_1, value_2, value_10;
    bool value_3;
    uint64 value_4, value_5, value_6, value_7, value_8, value_9, value_11;
    int128 wide_1, wide_2, wide_3;
    uint32 value_12;
    Vec256 vector_1, vector_2;
    char *text_1;
    void *pointer_1;
    void *pointer_2;
    uint128 *pointer_3;
    uint8 src[256];
    uint8 buffer_1[32];
    uint8 buffer_2[32];

    if (!arg_2)
        return 0;
    result = (*(int64(**)(uint64, uint8 *, int64))arg_1)(AT(uint64, arg_1, 16), src, 602);
    if (AT(uint32, arg_1, 24) != 1)
        assert_fail("drwav__read_bext_to_metadata_obj", "../tools/airplay_rx/../../vendor/dr_libs/dr_wav.h", 2626,
                    "pParser->stage == drwav__metadata_parser_stage_read");
    if (result == 602) {
        *(uint32 *)arg_2 = 32;
        if (src[0]) {
            value_1 = 1;
            do {
                value_2 = value_1 + 1;
                if (!src[value_1])
                    break;
                value_3 = (uint64)(value_1++ - 1) < 0xFF;
            } while (value_3);
            text_1 = *(char **)(arg_1 + 56);
            if ((uint64)&text_1[value_2] > AT(uint64, arg_1, 72) + AT(uint64, arg_1, 48) + 112 * (uint64)AT(uint32, arg_1, 40))
                goto LABEL_38;
            AT(uint64, arg_1, 56) = &text_1[value_2];
            if (!text_1)
                goto LABEL_40;
            memcpy(text_1, src, value_2 - 1);
            text_1[value_2 - 1] = 0;
        } else {
            text_1 = 0;
        }
        AT(uint64, arg_2, 8) = text_1;
        if (buffer_1[0]) {
            value_4 = 0;
            do {
                value_5 = value_4 + 1;
                if (!buffer_1[value_4 + 1])
                    break;
                value_3 = value_4++ < 0x1F;
            } while (value_3);
            pointer_1 = *(void **)(arg_1 + 56);
            value_6 = (uint64)pointer_1 + value_5 + 1;
            if (value_6 > AT(uint64, arg_1, 72) + AT(uint64, arg_1, 48) + 112 * (uint64)AT(uint32, arg_1, 40))
                goto LABEL_38;
            AT(uint64, arg_1, 56) = value_6;
            if (!pointer_1)
                goto LABEL_40;
            memcpy(pointer_1, buffer_1, value_5);
            *((uint8 *)pointer_1 + value_5) = 0;
        } else {
            pointer_1 = 0;
        }
        AT(uint64, arg_2, 16) = pointer_1;
        if (!buffer_2[0]) {
            pointer_2 = 0;
            goto LABEL_29;
        }
        value_7 = 0;
        do {
            value_8 = value_7 + 1;
            if (!buffer_2[value_7 + 1])
                break;
            value_3 = value_7++ < 0x1F;
        } while (value_3);
        pointer_2 = *(void **)(arg_1 + 56);
        value_9 = (uint64)pointer_2 + value_8 + 1;
        if (value_9 > AT(uint64, arg_1, 72) + AT(uint64, arg_1, 48) + 112 * (uint64)AT(uint32, arg_1, 40))
            goto LABEL_38;
        AT(uint64, arg_1, 56) = value_9;
        if (pointer_2) {
            memcpy(pointer_2, buffer_2, value_8);
            *((uint8 *)pointer_2 + value_8) = 0;
        LABEL_29:
            AT(uint64, arg_2, 24) = pointer_2;
            pointer_3 = *(uint128 **)(arg_1 + 56);
            if ((uint64)(pointer_3 + 4) <= AT(uint64, arg_1, 72) + AT(uint64, arg_1, 48) + 112 * (uint64)AT(uint32, arg_1, 40)) {
                AT(uint64, arg_1, 56) = pointer_3 + 4;
                AT(uint64, arg_2, 88) = pointer_3;
                if (pointer_3) {
                    wide_2 = *(uint128 *)&vector_1.m256_f32[4];
                    wide_1 = *(uint128 *)vector_1.m256_f32;
                    wide_3 = *(uint128 *)&vector_2.m256_f32[4];
                    pointer_3[2] = *(uint128 *)vector_2.m256_f32;
                    pointer_3[3] = wide_3;
                    *pointer_3 = wide_1;
                    pointer_3[1] = wide_2;
                }
                if (arg_3 == 602) {
                    result = 602;
                    AT(uint64, arg_2, 72) = 0;
                    AT(uint32, arg_2, 80) = 0;
                    return result;
                }
                value_10 = AT(uint64, arg_1, 56);
                value_11 = value_10 + arg_3 - 601;
                if (value_11 <= AT(uint64, arg_1, 72) + AT(uint64, arg_1, 48) + 112 * (uint64)AT(uint32, arg_1, 40)) {
                    AT(uint64, arg_1, 56) = value_11;
                    AT(uint64, arg_2, 72) = value_10;
                    if (!value_10)
                        assert_fail("drwav__read_bext_to_metadata_obj", "../tools/airplay_rx/../../vendor/dr_libs/dr_wav.h", 2669,
                                    "pMetadata->data.bext.pCodingHistory != ((void *)0)");
                    value_12 = (*(int64(**)(uint64, int64, int64))arg_1)(AT(uint64, arg_1, 16), value_10, arg_3 - 602);
                    AT(uint32, arg_2, 80) = value_12;
                    *(uint8 *)(AT(uint64, arg_2, 72) + value_12) = 0;
                    return AT(uint32, arg_2, 80) + 602LL;
                }
            }
        LABEL_38:
            assert_fail("drwav__metadata_get_memory", "../tools/airplay_rx/../../vendor/dr_libs/dr_wav.h", 2158,
                        "(pResult + size) <= (pParser->pData + drwav__metadata_memory_capacity(pParser))");
        }
    LABEL_40:
        assert_fail("drwav__metadata_copy_string", "../tools/airplay_rx/../../vendor/dr_libs/dr_wav.h", 2483, "result != ((void *)0)");
    }
    return result;
}

// Reads a label or note entry.
int64 drwav__read_list_label_or_note_to_metadata_obj(int64 arg_1, int64 arg_2, int arg_3, int arg_4) {
    int64 result, value_3, value_4, value_6;
    bool value_1;
    uint32 value_2;
    uint64 value_5;
    int value_7;
    uint32 buffer_1[9];

    if (!arg_2)
        return 0;
    if (!*(uint64 *)arg_1)
        assert_fail("drwav__on_read", "../tools/airplay_rx/../../vendor/dr_libs/dr_wav.h", 2065, "onRead != ((void *)0)");
    result = (*(int64(**)(uint64, uint32 *, int64))arg_1)(AT(uint64, arg_1, 16), buffer_1, 4);
    if (AT(uint32, arg_1, 24) != 1)
        assert_fail("drwav__read_list_label_or_note_to_metadata_obj", "../tools/airplay_rx/../../vendor/dr_libs/dr_wav.h", 2726,
                    "pParser->stage == drwav__metadata_parser_stage_read");
    if (result == 4) {
        *(uint32 *)arg_2 = arg_4;
        value_1 = arg_3 == 4;
        value_2 = arg_3 - 4;
        AT(uint32, arg_2, 8) = buffer_1[0];
        AT(uint64, arg_2, 16) = 0;
        AT(uint32, arg_2, 12) = 0;
        if (value_1) {
            return 4;
        } else {
            value_3 = value_2;
            value_4 = AT(uint64, arg_1, 56);
            value_5 = value_4 + value_3 + 1;
            if (value_5 > AT(uint64, arg_1, 72) + AT(uint64, arg_1, 48) + 112 * (uint64)AT(uint32, arg_1, 40))
                assert_fail("drwav__metadata_get_memory", "../tools/airplay_rx/../../vendor/dr_libs/dr_wav.h", 2158,
                            "(pResult + size) <= (pParser->pData + drwav__metadata_memory_capacity(pParser))");
            AT(uint64, arg_1, 56) = value_5;
            value_6 = (*(int64(**)(uint64, int64))arg_1)(AT(uint64, arg_1, 16), value_4);
            AT(uint8, value_4, value_6) = 0;
            if (value_6)
                value_7 = value_6 - (*(uint8 *)(value_4 + value_6 - 1) == 0);
            else
                value_7 = 0;
            result = value_6 + 4;
            AT(uint64, arg_2, 16) = value_4;
            AT(uint32, arg_2, 12) = value_7;
        }
    }
    return result;
}

// Reads a labelled cue region entry.
int64 drwav__read_list_labelled_cue_region_to_metadata_obj(int64 arg_1, int64 arg_2, int arg_3) {
    int64 result, value_3, value_4, value_6, value_8;
    bool value_1;
    uint32 value_2;
    uint64 value_5;
    int value_7;

    if (!arg_2)
        return 0;
    if (!*(uint64 *)arg_1)
        assert_fail("drwav__on_read", "../tools/airplay_rx/../../vendor/dr_libs/dr_wav.h", 2065, "onRead != ((void *)0)");
    result = (*(int64(**)(uint64, int64 *, int64))arg_1)(AT(uint64, arg_1, 16), &value_8, 20);
    if (AT(uint32, arg_1, 24) != 1)
        assert_fail("drwav__read_list_labelled_cue_region_to_metadata_obj", "../tools/airplay_rx/../../vendor/dr_libs/dr_wav.h", 2750,
                    "pParser->stage == drwav__metadata_parser_stage_read");
    if (result == 20) {
        *(uint32 *)arg_2 = 256;
        value_1 = arg_3 == 20;
        value_2 = arg_3 - 20;
        AT(uint64, arg_2, 8) = value_8;
        AT(uint64, arg_2, 32) = 0;
        AT(uint32, arg_2, 28) = 0;
        if (value_1) {
            return 20;
        } else {
            value_3 = value_2;
            value_4 = AT(uint64, arg_1, 56);
            value_5 = value_4 + value_3 + 1;
            if (value_5 > AT(uint64, arg_1, 72) + AT(uint64, arg_1, 48) + 112 * (uint64)AT(uint32, arg_1, 40))
                assert_fail("drwav__metadata_get_memory", "../tools/airplay_rx/../../vendor/dr_libs/dr_wav.h", 2158,
                            "(pResult + size) <= (pParser->pData + drwav__metadata_memory_capacity(pParser))");
            AT(uint64, arg_1, 56) = value_5;
            value_6 = (*(int64(**)(uint64, int64))arg_1)(AT(uint64, arg_1, 16), value_4);
            AT(uint8, value_4, value_6) = 0;
            if (value_6)
                value_7 = value_6 - (*(uint8 *)(value_4 + value_6 - 1) == 0);
            else
                value_7 = 0;
            result = value_6 + 20;
            AT(uint64, arg_2, 32) = value_4;
            AT(uint32, arg_2, 28) = value_7;
        }
    }
    return result;
}

// Counts or stores one LIST INFO text entry.
int64 drwav__metadata_process_info_text_chunk(int64 arg_1, int64 arg_2, int arg_3) {
    int value_1, value_8;
    int64 result, value_3, value_4, value_5, value_7;
    uint64 value_2, value_6;

    value_1 = AT(uint32, arg_1, 24);
    if (value_1 == 1) {
        value_2 = AT(uint64, arg_1, 64);
        if (value_2 >= AT(uint32, arg_1, 40)) {
            return 0;
        } else {
            value_3 = AT(uint64, arg_1, 32);
            value_4 = 112 * value_2;
            AT(uint128, value_3, value_4) = 0u;
            *(uint128 *)(value_3 + value_4 + 16) = 0u;
            *(uint128 *)(value_3 + value_4 + 80) = 0u;
            *(uint128 *)(value_3 + value_4 + 96) = 0u;
            *(uint128 *)(value_3 + value_4 + 64) = 0u;
            *(uint128 *)(value_3 + value_4 + 80) = 0u;
            *(uint128 *)(value_3 + value_4 + 32) = 0u;
            *(uint128 *)(value_3 + value_4 + 48) = 0u;
            AT(uint32, value_3, value_4) = arg_3;
            *(uint32 *)(value_3 + value_4 + 8) = 0;
            if (!arg_2)
                goto LABEL_13;
            value_5 = AT(uint64, arg_1, 56);
            value_6 = value_5 + arg_2 + 1;
            if (value_6 > AT(uint64, arg_1, 72) + AT(uint64, arg_1, 48) + 112 * (uint64)AT(uint32, arg_1, 40))
                assert_fail("drwav__metadata_get_memory", "../tools/airplay_rx/../../vendor/dr_libs/dr_wav.h", 2158,
                            "(pResult + size) <= (pParser->pData + drwav__metadata_memory_capacity(pParser))");
            AT(uint64, arg_1, 56) = value_6;
            value_7 = value_4 + value_3;
            result = (*(int64(**)(uint64, int64, int64, double))arg_1)(AT(uint64, arg_1, 16), value_5, arg_2, 0.0);
            AT(uint8, value_5, result) = 0;
            value_8 = result ? result - (*(uint8 *)(value_5 + result - 1) == 0) : 0;
            AT(uint64, value_7, 16) = value_5;
            AT(uint32, value_7, 8) = value_8;
            if (result == arg_2) {
            LABEL_13:
                ++AT(uint64, arg_1, 64);
                return arg_2;
            }
        }
    } else {
        if (value_1)
            assert_fail("drwav__metadata_get_next_object", "../tools/airplay_rx/../../vendor/dr_libs/dr_wav.h", 2207,
                        "pParser->stage == drwav__metadata_parser_stage_read");
        ++AT(uint32, arg_1, 40);
        AT(uint64, arg_1, 72) += arg_2 + 1;
        return 0;
    }
    return result;
}

// Counts or stores an unknown chunk.
int64 drwav__metadata_process_unknown_chunk(void *pointer_1, int64 arg_1, int arg_2, int64 arg_3) {
    int value_1, value_2, value_3;
    uint64 value_4, memory;
    int64 value_5, value_6, value_7, result;

    if (!(uint32)arg_3)
        return 0;
    value_1 = *(uint8 *)arg_1;
    if (value_1 == 102) {
        value_2 = AT(uint8, arg_1, 1);
        if (value_2 == 97) {
            if (AT(uint8, arg_1, 2) == 99 && AT(uint8, arg_1, 3) == 116)
                return 0;
        } else if (value_2 == 109 && AT(uint8, arg_1, 2) == 116 && AT(uint8, arg_1, 3) == 32) {
            return 0;
        }
    } else if (value_1 == 100 && AT(uint8, arg_1, 1) == 97 && AT(uint8, arg_1, 2) == 116 && AT(uint8, arg_1, 3) == 97) {
        return 0;
    }
    value_3 = *((uint32 *)pointer_1 + 6);
    if (value_3 != 1) {
        if (value_3)
            assert_fail("drwav__metadata_get_next_object", "../tools/airplay_rx/../../vendor/dr_libs/dr_wav.h", 2207,
                        "pParser->stage == drwav__metadata_parser_stage_read");
        ++*((uint32 *)pointer_1 + 10);
        *((uint64 *)pointer_1 + 9) += *(uint64 *)&arg_2;
        return 0;
    }
    value_4 = *((uint64 *)pointer_1 + 8);
    if (value_4 >= *((uint32 *)pointer_1 + 10))
        return 0;
    value_5 = *((uint64 *)pointer_1 + 4);
    value_6 = 112 * value_4;
    AT(uint128, value_5, value_6) = 0u;
    *(uint128 *)(value_5 + 112 * value_4 + 16) = 0u;
    *(uint128 *)(value_5 + value_6 + 80) = 0u;
    *(uint128 *)(value_5 + 112 * value_4 + 96) = 0u;
    *(uint128 *)(value_5 + value_6 + 64) = 0u;
    *(uint128 *)(value_5 + 112 * value_4 + 80) = 0u;
    *(uint128 *)(value_5 + value_6 + 32) = 0u;
    *(uint128 *)(value_5 + 112 * value_4 + 48) = 0u;
    AT(uint32, value_5, value_6) = 1;
    *(uint32 *)(value_5 + value_6 + 12) = arg_3;
    *(uint8 *)(value_5 + value_6 + 8) = *(uint8 *)arg_1;
    *(uint8 *)(value_5 + value_6 + 9) = AT(uint8, arg_1, 1);
    *(uint8 *)(value_5 + value_6 + 10) = AT(uint8, arg_1, 2);
    *(uint8 *)(value_5 + value_6 + 11) = AT(uint8, arg_1, 3);
    *(uint32 *)(value_5 + value_6 + 16) = arg_2;
    memory = drwav__metadata_get_memory(pointer_1, *(int64 *)&arg_2, 1u);
    *(uint64 *)(value_5 + value_6 + 24) = memory;
    if (!memory)
        assert_fail("drwav__metadata_process_unknown_chunk", "../tools/airplay_rx/../../vendor/dr_libs/dr_wav.h", 2828,
                    "pMetadata->data.unknown.pData != ((void *)0)");
    value_7 = value_6 + value_5;
    result = (*(int64(**)(uint64, uint64, uint64, double))pointer_1)(*((uint64 *)pointer_1 + 2), memory, AT(uint32, value_7, 16), 0.0);
    if (result == AT(uint32, value_7, 16))
        ++*((uint64 *)pointer_1 + 8);
    return result;
}

// Takes an aligned piece of the metadata block.
uint64 drwav__metadata_get_memory(int64 arg_1, int64 arg_2, uint64 arg_3) {
    uint64 value_1, value_2, value_3, result;

    value_1 = AT(uint64, arg_1, 56);
    if (HIGH32(value_1)) {
        value_2 = value_1 % arg_3;
        if (!(value_1 % arg_3))
            goto LABEL_4;
        goto LABEL_3;
    }
    value_2 = (uint32)value_1 % (uint32)arg_3;
    if ((uint32)value_2) {
    LABEL_3:
        value_1 += arg_3 - value_2;
        AT(uint64, arg_1, 56) = value_1;
    }
LABEL_4:
    value_3 = value_1 + arg_2;
    if (value_3 > AT(uint64, arg_1, 72) + AT(uint64, arg_1, 48) + 112 * (uint64)AT(uint32, arg_1, 40))
        assert_fail("drwav__metadata_get_memory", "../tools/airplay_rx/../../vendor/dr_libs/dr_wav.h", 2158,
                    "(pResult + size) <= (pParser->pData + drwav__metadata_memory_capacity(pParser))");
    result = value_1;
    AT(uint64, arg_1, 56) = value_3;
    return result;
}

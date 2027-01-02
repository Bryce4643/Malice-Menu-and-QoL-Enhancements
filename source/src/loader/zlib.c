// ============================================================================
//  Zlib
//  The zlib library (decompression and checksums) and the gzip unpacking of
//  downloads.
//
//  In this file:
//    Decompression Streams                        7
//    Fast Decoding                                3
//    Checksums And Memory                         4
//    Built Again For Game 1.003.001               1
// ============================================================================

#include "functions.h"

// ============================================================================
//  Decompression Streams
// ============================================================================

// Inflates a gzip compressed download into a new buffer. Careful: this C does not know where the original gets
// r8, r9 from; the ELF uses the exact code.
void *gunzip_http_body(void *pointer_1, int64 arg_1, int64 arg_2) {
    int64 value_1, value_2;
    int inflate_2, value_4;
    uint32 value_3;
    Vec256 vector_1, vector_2, vector_3;
    int128 wide_1;
    void *malloc_thunk_2;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    malloc_thunk_2 = (void *)malloc_thunk(0x200000);
    wide_1 = 0u;
    memset(&vector_3, 0, sizeof(vector_3));
    memset(&vector_2, 0, sizeof(vector_2));
    memset(&vector_1, 0, sizeof(vector_1));
    if (!malloc_thunk_2)
        goto LABEL_3;
    if ((uint32)((int64 (*)(Vec256 *, int64, char *, int64, int64, int64, double))0x153E20LL)(&vector_1, 31, "1.3.2", 112, value_1, value_2,
                                                                                              0.0))
        goto LABEL_3;
    *(uint64 *)vector_1.m256_f32 = pointer_1;
    LOW32(vector_1.m256_f32[2]) = arg_1;
    *(uint64 *)&vector_1.m256_f32[6] = malloc_thunk_2;
    LOW32(vector_2.m256_f32[0]) = 0x200000;
    inflate_2 = inflate((uint8 **)&vector_1, 4u);
    *(float *)arg_2 = vector_2.m256_f32[2];
    inflateEnd(&vector_1);
    value_3 = inflate_2 + 5;
    if (value_3 > 6 || (value_4 = 97, !_bittest(&value_4, value_3))) {
    LABEL_3:
        free_thunk(malloc_thunk_2);
        return 0;
    }
    return malloc_thunk_2;
}

// Frees a compression stream.
int64 deflateEnd(uint64 *pointer_1) {
    int64 result, value_2, value_5;
    int value_3;
    uint64 value_4;
    void (*value_1)(uint64, int64);

    result = 4294967294LL;
    if (pointer_1) {
        if (pointer_1[8]) {
            value_1 = (void (*)(uint64, int64))pointer_1[9];
            if (value_1) {
                value_2 = pointer_1[7];
                if (value_2) {
                    if (*(uint64 **)value_2 == pointer_1) {
                        if ((value_3 = AT(uint32, value_2, 8), value_4 = (uint32)(value_3 - 57), (uint32)value_4 <= 0x38) &&
                                (value_5 = 0x100400400011001LL, _bittest64(&value_5, value_4)) ||
                            value_3 == 666 || value_3 == 42) {
                            if (AT(uint64, value_2, 16)) {
                                value_1(pointer_1[10], AT(uint64, value_2, 16));
                                value_2 = pointer_1[7];
                                value_1 = (void (*)(uint64, int64))pointer_1[9];
                            }
                            if (AT(uint64, value_2, 120)) {
                                value_1(pointer_1[10], AT(uint64, value_2, 120));
                                value_2 = pointer_1[7];
                                value_1 = (void (*)(uint64, int64))pointer_1[9];
                            }
                            if (AT(uint64, value_2, 112)) {
                                value_1(pointer_1[10], AT(uint64, value_2, 112));
                                value_2 = pointer_1[7];
                                value_1 = (void (*)(uint64, int64))pointer_1[9];
                            }
                            if (AT(uint64, value_2, 96)) {
                                value_1(pointer_1[10], AT(uint64, value_2, 96));
                                value_2 = pointer_1[7];
                                value_1 = (void (*)(uint64, int64))pointer_1[9];
                            }
                            value_1(pointer_1[10], value_2);
                            pointer_1[7] = 0;
                            return 3 * (uint32)(value_3 != 113) - 3;
                        }
                    }
                }
            }
        }
    }
    return result;
}

// Resets a decompression stream.
int64 inflateReset(int64 arg_1) {
    int64 result, value_1;
    int value_2;

    result = 4294967294LL;
    if (arg_1) {
        if (AT(uint64, arg_1, 64)) {
            if (AT(uint64, arg_1, 72)) {
                value_1 = AT(uint64, arg_1, 56);
                if (value_1) {
                    if (*(uint64 *)value_1 == arg_1 && (uint32)(AT(uint32, value_1, 8) - 16180) <= 0x1F) {
                        AT(uint64, value_1, 60) = 0;
                        AT(uint32, value_1, 68) = 0;
                        AT(uint64, value_1, 40) = 0;
                        AT(uint64, arg_1, 16) = 0;
                        AT(uint32, arg_1, 88) = 0;
                        AT(uint128, arg_1, 40) = 0u;
                        value_2 = AT(uint32, value_1, 16);
                        if (value_2)
                            AT(uint64, arg_1, 96) = value_2 & 1;
                        AT(uint64, value_1, 8) = 16180;
                        AT(uint64, value_1, 20) = 0xFFFFFFFF00000000LL;
                        AT(uint32, value_1, 28) = 0x8000;
                        AT(uint64, value_1, 48) = 0;
                        AT(uint64, value_1, 80) = 0;
                        AT(uint32, value_1, 88) = 0;
                        AT(uint64, value_1, 144) = value_1 + 1368;
                        AT(uint64, value_1, 112) = value_1 + 1368;
                        AT(uint64, value_1, 104) = value_1 + 1368;
                        AT(uint64, value_1, 7144) = 0xFFFFFFFF00000001LL;
                        return 0;
                    }
                }
            }
        }
    }
    return result;
}

// Resets a stream with a new window size.
int64 inflateReset2(int64 arg_1, uint32 arg_2) {
    int64 result, value_2, value_7;
    uint32 value_3, value_4, value_5;
    bool value_6;
    int value_8;
    void (*value_1)(uint64);

    result = 4294967294LL;
    if (arg_1) {
        if (AT(uint64, arg_1, 64)) {
            value_1 = *(void (**)(uint64))(arg_1 + 72);
            if (value_1) {
                value_2 = AT(uint64, arg_1, 56);
                if (value_2) {
                    if (*(uint64 *)value_2 == arg_1 && (uint32)(AT(uint32, value_2, 8) - 16180) <= 0x1F) {
                        if ((arg_2 & 0x80000000) != 0) {
                            if (arg_2 < 0xFFFFFFF1)
                                return result;
                            value_5 = -arg_2;
                            value_4 = 0;
                        } else {
                            value_3 = arg_2 & 0xF;
                            value_4 = (arg_2 >> 4) + 5;
                            if (arg_2 >= 0x30)
                                value_3 = arg_2;
                            value_5 = value_3;
                        }
                        if (value_5 - 8 < 8 || !value_5) {
                            if (AT(uint64, value_2, 72) && AT(uint32, value_2, 56) != value_5) {
                                value_1(AT(uint64, arg_1, 80));
                                AT(uint64, value_2, 72) = 0;
                                result = 4294967294LL;
                                value_6 = AT(uint64, arg_1, 64) == 0;
                                AT(uint32, value_2, 16) = value_4;
                                AT(uint32, value_2, 56) = value_5;
                                if (value_6)
                                    return result;
                            } else {
                                AT(uint32, value_2, 16) = value_4;
                                AT(uint32, value_2, 56) = value_5;
                            }
                            if (AT(uint64, arg_1, 72)) {
                                value_7 = AT(uint64, arg_1, 56);
                                if (value_7) {
                                    if (*(uint64 *)value_7 == arg_1 && (uint32)(AT(uint32, value_7, 8) - 16180) <= 0x1F) {
                                        AT(uint64, value_7, 60) = 0;
                                        AT(uint32, value_7, 68) = 0;
                                        AT(uint64, value_7, 40) = 0;
                                        AT(uint64, arg_1, 16) = 0;
                                        AT(uint32, arg_1, 88) = 0;
                                        AT(uint128, arg_1, 40) = 0u;
                                        value_8 = AT(uint32, value_7, 16);
                                        if (value_8)
                                            AT(uint64, arg_1, 96) = value_8 & 1;
                                        AT(uint64, value_7, 8) = 16180;
                                        AT(uint64, value_7, 20) = 0xFFFFFFFF00000000LL;
                                        AT(uint32, value_7, 28) = 0x8000;
                                        AT(uint64, value_7, 48) = 0;
                                        AT(uint64, value_7, 80) = 0;
                                        AT(uint32, value_7, 88) = 0;
                                        AT(uint64, value_7, 144) = value_7 + 1368;
                                        AT(uint64, value_7, 112) = value_7 + 1368;
                                        AT(uint64, value_7, 104) = value_7 + 1368;
                                        AT(uint64, value_7, 7144) = 0xFFFFFFFF00000001LL;
                                        return 0;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    return result;
}

// Creates a decompression stream.
int64 inflateInit2_(uint64 *pointer_1, uint32 arg_1, uint8 *pointer_2, int arg_2) {
    int64 result, value_3, value_4;
    uint32 value_2, inflateReset2_2;
    void *(*value_1)(int64, int, int);

    result = 4294967290LL;
    if (pointer_2 && arg_2 == 112 && *pointer_2 == 49) {
        if (!pointer_1)
            return 4294967294LL;
        pointer_1[6] = 0;
        value_1 = (void *(*)(int64, int, int))pointer_1[8];
        if (value_1) {
            value_2 = arg_1;
            if (pointer_1[9])
                goto LABEL_7;
        } else {
            value_1 = zcalloc;
            pointer_1[8] = zcalloc;
            pointer_1[10] = 0;
            value_2 = arg_1;
            if (pointer_1[9])
                goto LABEL_7;
        }
        pointer_1[9] = zcfree;
    LABEL_7:
        value_3 = (int64)value_1(pointer_1[10], 1, 7160);
        if (value_3) {
            value_4 = value_3;
            memset((void *)(value_3 + 8), 0, 0x1BF0u);
            pointer_1[7] = value_4;
            *(uint64 *)value_4 = pointer_1;
            AT(uint32, value_4, 8) = 16180;
            inflateReset2_2 = inflateReset2(pointer_1, value_2);
            result = 0;
            if (inflateReset2_2) {
                ((void (*)(uint64, int64))pointer_1[9])(pointer_1[10], value_4);
                result = inflateReset2_2;
                pointer_1[7] = 0;
            }
        } else {
            return 4294967292LL;
        }
    }
    return result;
}

// Decompresses data.
int64 inflate(uint8 **pointer_1, uint32 arg_1) {
    int64 result, value_7, value_11, crc32_2, crc32_3, value_18, value_19, value_21, value_26, value_28, value_31, value_32, value_35,
        value_36;
    int64 value_41, value_43, value_44, value_45, value_48, value_49, value_55, value_62, value_63, value_64, value_66, value_67, value_69,
        value_71;
    int64 value_72, value_73, value_74, value_75, value_80, value_86, value_87, value_88, value_89, value_97, value_99, value_104,
        value_105, value_107;
    int64 value_108, value_113, value_117, value_123, value_128, value_132, value_139, value_140, value_141, value_145, value_151,
        value_152, value_153, value_154;
    int64 value_163, value_164, value_167, value_174, value_175, value_176, value_179, crc32_6, value_182, value_183, crc32_7, value_185,
        value_186, crc32_8;
    int64 value_188, value_189, value_190, crc32_9, value_196, value_198, crc32_10, crc32_11, value_204, value_207, value_208, value_209,
        crc32_12, crc32_13;
    int64 value_211, value_214, value_215, value_216, crc32_14, crc32_15, value_219, value_220, value_224, adler32_3, value_231, value_235,
        value_244, value_245;
    int64 value_256;
    int value_1, value_8, value_33, value_38, value_39, value_46, value_53, value_54, value_58, value_60, value_65, value_70,
        inflate_table_2, value_79;
    int value_81, value_82, value_84, value_90, value_92, value_94, value_98, value_120, inflate_table_3, value_126, value_127, value_131,
        value_135, value_137;
    int value_144, value_146, value_147, value_149, value_155, value_156, value_157, value_159, value_166, value_192, value_197, value_199,
        value_203, value_205;
    int value_212, value_240, value_242, value_243, value_246, value_249, value_253, inflate_table_6;
    uint64 value_2, value_5, value_6, value_9, value_20, value_51, value_57, value_59, value_78, value_83, value_101, value_102, value_109,
        value_112;
    uint64 value_118, value_134, value_136, value_148, value_177, value_194, value_202, value_222, value_223, value_225, value_226,
        value_230, value_236, value_238;
    uint64 value_255, value_257;
    uint32 value_3, value_4, value_13, value_14, value_15, value_16, value_17, value_22, value_23, value_24, value_25, value_27, value_29,
        value_30;
    uint32 value_37, value_40, value_42, value_50, value_52, value_56, value_61, value_68, value_85, value_91, value_93, value_95,
        value_103, value_106;
    uint32 value_111, value_114, value_116, value_121, value_122, value_124, value_125, value_130, value_133, value_138, value_143,
        value_150, value_160, value_161;
    uint32 value_162, value_165, value_168, value_169, value_170, value_171, value_172, value_173, value_178, value_180, value_181,
        value_184, value_187, value_191;
    uint32 value_193, value_195, value_200, value_201, value_210, value_217, value_218, value_221, value_227, value_228, value_229,
        value_232, value_233, value_234;
    uint32 value_237, value_239, value_241, inflate_table_4, inflate_table_5, value_247, value_248, value_250, value_251, value_252,
        value_254, value_258;
    bool value_10, value_12;
    char value_34, value_47, value_110, value_115, value_119, value_158;
    uint16 value_76, value_142;
    uint8 value_77, value_96, value_100, value_129, value_206, value_213;
    Vec256 vector_1;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7;
    uint8 *pointer_2;
    uint8 *pointer_3;
    uint8 *pointer_4;
    uint8 *pointer_5;
    uint8 *pointer_6;
    char *text;
    uint8 *pointer_7;
    uint8 *pointer_8;
    uint8 *adler32_2;
    uint8 **pointer_9;
    uint8 *pointer_10;
    char *text_1;
    void *crc32_4;
    uint8 *crc32_5;
    uint16 *pointer_11;
    uint8 *pointer_12;
    uint8 *pointer_13;
    uint8 *pointer_14;
    uint8 *pointer_15;
    char *text_2;
    uint8 *pointer_16;
    uint8 *pointer_17;
    uint8 *pointer_18;
    uint8 *pointer_19;
    uint8 *pointer_20;
    char *text_3;
    char *text_4;
    uint8 *pointer_21;
    uint8 *pointer_22;
    uint8 *pointer_23;
    uint8 *pointer_24;
    uint8 *pointer_25;
    uint8 *pointer_26;
    uint8 *pointer_27;
    uint32 *pointer_28;
    void *pointer_29;
    uint8 *crc32_16;
    uint8 *pointer_30;
    uint8 *pointer_31;
    uint8 *pointer_32;
    char *text_5;
    uint8 *pointer_33;
    uint8 *pointer_34;
    void *crc32_17;
    uint8 *crc32_18;
    uint8 *pointer_35;
    uint8 *pointer_36;
    uint8 *pointer_37;
    uint8 *pointer_38;
    uint8 *pointer_39;
    uint8 *pointer_40;
    uint8 **pointer_41;
    uint8 *pointer_42;
    uint8 *pointer_43;

    result = 4294967294LL;
    if (!pointer_1)
        return result;
    if (!pointer_1[8])
        return result;
    if (!pointer_1[9])
        return result;
    pointer_2 = pointer_1[7];
    if (!pointer_2)
        return result;
    if (*(uint8 ***)pointer_2 != pointer_1)
        return result;
    value_1 = *((uint32 *)pointer_2 + 2);
    if ((uint32)(value_1 - 16180) > 0x1F)
        return result;
    pointer_3 = pointer_1[3];
    if (!pointer_3)
        return result;
    pointer_4 = *pointer_1;
    value_2 = arg_1;
    if (!*pointer_1) {
        if (*((uint32 *)pointer_1 + 2))
            return result;
    }
    if (value_1 == 16191) {
        value_1 = 16192;
        *((uint32 *)pointer_2 + 2) = 16192;
    }
    value_3 = *((uint32 *)pointer_1 + 2);
    value_4 = *((uint32 *)pointer_1 + 8);
    value_5 = *((uint64 *)pointer_2 + 10);
    value_6 = *((uint32 *)pointer_2 + 22);
    inflate_table_6 = 0;
    pointer_41 = pointer_1;
    pointer_42 = pointer_2;
    value_255 = arg_1;
    pointer_38 = pointer_2 + 144;
    pointer_37 = pointer_2 + 120;
    value_251 = arg_1 - 5;
    pointer_36 = pointer_2 + 1368;
    pointer_39 = pointer_2 + 152;
    pointer_40 = pointer_2 + 792;
    pointer_35 = pointer_2 + 124;
    value_7 = value_3;
    value_250 = value_3;
    value_254 = value_4;
LABEL_12:
    while (2) {
        switch (value_1) {
        case 16180:
            value_8 = *((uint32 *)pointer_2 + 4);
            if (!value_8) {
                *((uint32 *)pointer_2 + 2) = 16192;
            LABEL_191:
                value_1 = *((uint32 *)pointer_2 + 2);
                continue;
            }
            if ((uint32)value_6 <= 0xF) {
                value_9 = (uint32)value_6;
                do {
                    value_10 = (uint32)value_7 == 0;
                    value_7 = (uint32)(value_7 - 1);
                    if (value_10)
                        goto LABEL_414;
                    value_11 = *pointer_4;
                    value_6 = value_9 + 8;
                    ++pointer_4;
                    value_5 += value_11 << value_9;
                    value_10 = value_9 < 8;
                    value_9 += 8LL;
                } while (value_10);
            }
            if ((value_8 & 2) != 0 && value_5 == 35615) {
                value_12 = *((uint32 *)pointer_2 + 14) == 0;
                value_13 = value_4;
                value_256 = value_7;
                if (value_12)
                    *((uint32 *)pointer_2 + 14) = 15;
                value_5 = 0;
                crc32_2 = crc32(0, 0, 0);
                *((uint64 *)pointer_42 + 4) = crc32_2;
                LOW16(value_253) = -29921;
                crc32_3 = crc32(crc32_2, &value_253, 2u);
                pointer_2 = pointer_42;
                value_4 = value_13;
                pointer_1 = pointer_41;
                value_2 = value_255;
                value_6 = 0;
                *((uint64 *)pointer_42 + 4) = crc32_3;
                *((uint32 *)pointer_2 + 2) = 16181;
                goto LABEL_23;
            }
            value_128 = *((uint64 *)pointer_2 + 6);
            if (value_128)
                AT(uint32, value_128, 72) = -1;
            if ((value_8 & 1) == 0 || 0xEF7BDEF7BDEF7BDFLL * ((uint16)((uint16)value_5 << 8) + (value_5 >> 8)) >= 0x842108421084211LL) {
                text = "incorrect header check";
                goto LABEL_395;
            }
            value_225 = value_2;
            pointer_30 = pointer_3;
            value_256 = value_7;
            value_258 = value_4;
            value_226 = value_225;
            if ((value_5 & 0xF) == 8) {
                value_227 = *((uint32 *)pointer_2 + 14);
                value_228 = (uint8)value_5 >> 4;
                value_229 = value_228 + 8;
                if (!value_227) {
                    *((uint32 *)pointer_42 + 14) = value_229;
                    value_227 = value_228 + 8;
                }
                if (value_228 <= 7 && value_229 <= value_227) {
                    pointer_31 = pointer_42;
                    *((uint32 *)pointer_42 + 7) = 256 << value_228;
                    *((uint32 *)pointer_31 + 6) = 0;
                    adler32_3 = adler32(0, 0, 0);
                    pointer_1 = pointer_41;
                    *((uint64 *)pointer_31 + 4) = adler32_3;
                    value_6 = 0;
                    pointer_2 = pointer_31;
                    pointer_1[12] = (uint8 *)adler32_3;
                    LOW32(adler32_3) = (value_5 & 0x2000) == 0;
                    value_5 = 0;
                    *((uint32 *)pointer_31 + 2) = 2 * adler32_3 + 16189;
                LABEL_409:
                    value_4 = value_258;
                    value_230 = value_226;
                    pointer_3 = pointer_30;
                    value_2 = value_230;
                LABEL_23:
                    value_7 = value_256;
                    value_1 = *((uint32 *)pointer_2 + 2);
                    continue;
                }
                pointer_1 = pointer_41;
                pointer_2 = pointer_42;
                value_6 = (uint32)(value_6 - 4);
                value_5 >>= 4;
                pointer_41[6] = "invalid window size";
            } else {
                pointer_1 = pointer_41;
                pointer_41[6] = "unknown compression method";
            }
            *((uint32 *)pointer_2 + 2) = 16209;
            goto LABEL_409;
        case 16181:
            if ((uint32)value_6 > 0xF)
                goto LABEL_51;
            value_20 = (uint32)value_6;
            do {
                value_10 = (uint32)value_7 == 0;
                value_7 = (uint32)(value_7 - 1);
                if (value_10)
                    goto LABEL_417;
                value_31 = *pointer_4;
                value_6 = value_20 + 8;
                ++pointer_4;
                value_5 += value_31 << value_20;
                value_10 = value_20 < 8;
                value_20 += 8LL;
            } while (value_10);
        LABEL_51:
            *((uint32 *)pointer_2 + 6) = value_5;
            if ((uint8)value_5 != 8) {
                text = "unknown compression method";
                goto LABEL_395;
            }
            if ((value_5 & 0xE000) != 0) {
                text = "unknown header flags set";
            LABEL_395:
                pointer_1[6] = (uint8 *)text;
                *((uint32 *)pointer_2 + 2) = 16209;
                value_1 = *((uint32 *)pointer_2 + 2);
                continue;
            }
            pointer_28 = (uint32 *)*((uint64 *)pointer_2 + 6);
            if (pointer_28)
                *pointer_28 = ((uint32)value_5 >> 8) & 1;
            if ((value_5 & 0x200) != 0 && (pointer_2[16] & 4) != 0) {
                LOW16(value_253) = value_5;
                pointer_43 = pointer_3;
                value_181 = value_4;
                crc32_6 = crc32(*((uint64 *)pointer_2 + 4), &value_253, 2u);
                pointer_2 = pointer_42;
                pointer_3 = pointer_43;
                pointer_1 = pointer_41;
                value_4 = value_181;
                *((uint64 *)pointer_42 + 4) = crc32_6;
            }
            *((uint32 *)pointer_2 + 2) = 16182;
            LOW32(value_6) = 0;
            value_5 = 0;
        LABEL_283:
            value_6 = (uint32)value_6;
            do {
                value_10 = (uint32)value_7 == 0;
                LOW32(value_7) = value_7 - 1;
                if (value_10)
                    goto LABEL_413;
                value_182 = *pointer_4++;
                value_5 += value_182 << value_6;
                value_10 = value_6 < 0x18;
                value_6 += 8LL;
            } while (value_10);
        LABEL_286:
            value_183 = *((uint64 *)pointer_2 + 6);
            if (value_183)
                AT(uint64, value_183, 8) = value_5;
            if ((pointer_2[25] & 2) != 0 && (pointer_2[16] & 4) != 0) {
                value_253 = value_5;
                pointer_43 = pointer_3;
                value_184 = value_4;
                crc32_7 = crc32(*((uint64 *)pointer_2 + 4), &value_253, 4u);
                pointer_2 = pointer_42;
                pointer_3 = pointer_43;
                pointer_1 = pointer_41;
                value_4 = value_184;
                *((uint64 *)pointer_42 + 4) = crc32_7;
            }
            *((uint32 *)pointer_2 + 2) = 16183;
            LOW32(value_6) = 0;
            value_5 = 0;
        LABEL_292:
            value_6 = (uint32)value_6;
            do {
                value_10 = (uint32)value_7 == 0;
                value_7 = (uint32)(value_7 - 1);
                if (value_10)
                    goto LABEL_413;
                value_185 = *pointer_4++;
                value_5 += value_185 << value_6;
                value_10 = value_6 < 8;
                value_6 += 8LL;
            } while (value_10);
        LABEL_295:
            value_186 = *((uint64 *)pointer_2 + 6);
            if (value_186) {
                AT(uint32, value_186, 16) = (uint8)value_5;
                AT(uint32, value_186, 20) = value_5 >> 8;
            }
            if ((pointer_2[25] & 2) != 0 && (pointer_2[16] & 4) != 0) {
                LOW16(value_253) = value_5;
                pointer_43 = pointer_3;
                value_187 = value_4;
                crc32_8 = crc32(*((uint64 *)pointer_2 + 4), &value_253, 2u);
                pointer_2 = pointer_42;
                pointer_3 = pointer_43;
                pointer_1 = pointer_41;
                value_4 = value_187;
                *((uint64 *)pointer_42 + 4) = crc32_8;
            }
            *((uint32 *)pointer_2 + 2) = 16184;
            value_5 = 0;
            LOW32(value_6) = 0;
            value_40 = 0;
            value_39 = *((uint32 *)pointer_2 + 6);
            if ((value_39 & 0x400) == 0)
                goto LABEL_301;
            goto LABEL_303;
        case 16182:
            if ((uint32)value_6 > 0x1F)
                goto LABEL_286;
            goto LABEL_283;
        case 16183:
            if ((uint32)value_6 > 0xF)
                goto LABEL_295;
            goto LABEL_292;
        case 16184:
            value_39 = *((uint32 *)pointer_2 + 6);
            if ((value_39 & 0x400) != 0) {
                if ((uint32)value_6 <= 0xF) {
                LABEL_303:
                    value_6 = (uint32)value_6;
                    do {
                        value_10 = (uint32)value_7 == 0;
                        value_7 = (uint32)(value_7 - 1);
                        if (value_10)
                            goto LABEL_413;
                        value_189 = *pointer_4++;
                        value_5 += value_189 << value_6;
                        value_10 = value_6 < 8;
                        value_6 += 8LL;
                    } while (value_10);
                }
                *((uint32 *)pointer_2 + 23) = value_5;
                value_190 = *((uint64 *)pointer_2 + 6);
                if (value_190)
                    AT(uint32, value_190, 32) = value_5;
                if ((value_39 & 0x200) != 0 && (pointer_2[16] & 4) != 0) {
                    LOW16(value_253) = value_5;
                    pointer_43 = pointer_3;
                    value_191 = value_4;
                    crc32_9 = crc32(*((uint64 *)pointer_2 + 4), &value_253, 2u);
                    pointer_2 = pointer_42;
                    pointer_3 = pointer_43;
                    pointer_1 = pointer_41;
                    value_4 = value_191;
                    *((uint64 *)pointer_42 + 4) = crc32_9;
                }
                value_5 = 0;
                value_40 = 0;
            } else {
                value_40 = value_6;
            LABEL_301:
                value_188 = *((uint64 *)pointer_2 + 6);
                if (value_188)
                    AT(uint64, value_188, 24) = 0;
            }
            value_6 = value_40;
            *((uint32 *)pointer_2 + 2) = 16185;
        LABEL_313:
            value_192 = *((uint32 *)pointer_2 + 6);
            if ((value_192 & 0x400) != 0) {
                value_193 = *((uint32 *)pointer_2 + 23);
                value_194 = value_2;
                value_195 = value_7;
                if (value_193 < (uint32)value_7)
                    value_195 = *((uint32 *)pointer_2 + 23);
                if (value_195) {
                    value_258 = value_4;
                    value_196 = *((uint64 *)pointer_2 + 6);
                    pointer_43 = pointer_3;
                    value_197 = value_7;
                    if (value_196) {
                        value_198 = AT(uint64, value_196, 24);
                        if (value_198) {
                            value_199 = AT(uint32, value_196, 32);
                            value_200 = AT(uint32, value_196, 36);
                            value_201 = value_199 - value_193;
                            value_202 = value_200 - value_201;
                            if (value_200 > value_201) {
                                value_257 = value_6;
                                pointer_29 = (void *)(value_201 + value_198);
                                if (value_195 + value_201 <= value_200)
                                    value_202 = value_195;
                                memcpy(pointer_29, pointer_4, value_202);
                                pointer_2 = pointer_42;
                                value_6 = value_257;
                                pointer_1 = pointer_41;
                                value_192 = *((uint32 *)pointer_42 + 6);
                            }
                        }
                    }
                    if ((value_192 & 0x200) != 0 && (pointer_2[16] & 4) != 0) {
                        crc32_10 = *((uint64 *)pointer_2 + 4);
                        value_257 = value_6;
                        crc32_11 = crc32(crc32_10, pointer_4, value_195);
                        pointer_2 = pointer_42;
                        value_6 = value_257;
                        pointer_1 = pointer_41;
                        *((uint64 *)pointer_42 + 4) = crc32_11;
                    }
                    value_203 = value_197;
                    value_4 = value_258;
                    pointer_3 = pointer_43;
                    value_7 = value_203 - value_195;
                    pointer_4 += value_195;
                    value_193 = *((uint32 *)pointer_2 + 23) - value_195;
                    *((uint32 *)pointer_2 + 23) = value_193;
                }
                value_2 = value_194;
                if (value_193)
                    goto LABEL_430;
            }
            *((uint32 *)pointer_2 + 23) = 0;
            *((uint32 *)pointer_2 + 2) = 16186;
        LABEL_329:
            if ((pointer_2[25] & 8) != 0) {
                if (!(uint32)value_7)
                    goto LABEL_413;
                value_205 = value_7;
                value_2 = 0;
                value_258 = value_4;
                pointer_43 = pointer_3;
                do {
                    value_206 = pointer_4[value_2];
                    value_207 = *((uint64 *)pointer_2 + 6);
                    if (value_207) {
                        value_208 = AT(uint64, value_207, 40);
                        if (value_208) {
                            value_209 = *((uint32 *)pointer_2 + 23);
                            if ((uint32)value_209 < AT(uint32, value_207, 48)) {
                                *((uint32 *)pointer_2 + 23) = value_209 + 1;
                                AT(uint8, value_208, value_209) = value_206;
                            }
                        }
                    }
                    ++value_2;
                } while (value_206 && value_2 < (uint32)value_7);
                if ((pointer_2[25] & 2) != 0 && (pointer_2[16] & 4) != 0) {
                    crc32_12 = *((uint64 *)pointer_2 + 4);
                    value_256 = value_7;
                    value_257 = value_6;
                    crc32_13 = crc32(crc32_12, pointer_4, value_2);
                    pointer_2 = pointer_42;
                    LOW32(value_7) = value_256;
                    value_6 = value_257;
                    pointer_1 = pointer_41;
                    *((uint64 *)pointer_42 + 4) = crc32_13;
                }
                if (value_206)
                    goto LABEL_424;
                value_210 = value_205 - value_2;
                pointer_4 += value_2;
                value_2 = value_255;
                pointer_3 = pointer_43;
                value_4 = value_258;
                value_7 = value_210;
            } else {
                value_204 = *((uint64 *)pointer_2 + 6);
                if (value_204)
                    AT(uint64, value_204, 40) = 0;
            }
            *((uint32 *)pointer_2 + 23) = 0;
            *((uint32 *)pointer_2 + 2) = 16187;
        LABEL_346:
            if ((pointer_2[25] & 0x10) == 0) {
                value_211 = *((uint64 *)pointer_2 + 6);
                if (value_211)
                    AT(uint64, value_211, 56) = 0;
                goto LABEL_362;
            }
            if ((uint32)value_7) {
                value_212 = value_7;
                value_2 = 0;
                value_258 = value_4;
                pointer_43 = pointer_3;
                do {
                    value_213 = pointer_4[value_2];
                    value_214 = *((uint64 *)pointer_2 + 6);
                    if (value_214) {
                        value_215 = AT(uint64, value_214, 56);
                        if (value_215) {
                            value_216 = *((uint32 *)pointer_2 + 23);
                            if ((uint32)value_216 < AT(uint32, value_214, 64)) {
                                *((uint32 *)pointer_2 + 23) = value_216 + 1;
                                AT(uint8, value_215, value_216) = value_213;
                            }
                        }
                    }
                    ++value_2;
                } while (value_213 && value_2 < (uint32)value_7);
                if ((pointer_2[25] & 2) != 0 && (pointer_2[16] & 4) != 0) {
                    crc32_14 = *((uint64 *)pointer_2 + 4);
                    value_256 = value_7;
                    value_257 = value_6;
                    crc32_15 = crc32(crc32_14, pointer_4, value_2);
                    pointer_2 = pointer_42;
                    LOW32(value_7) = value_256;
                    value_6 = value_257;
                    pointer_1 = pointer_41;
                    *((uint64 *)pointer_42 + 4) = crc32_15;
                }
                if (!value_213) {
                    value_217 = value_212 - value_2;
                    pointer_4 += value_2;
                    value_2 = value_255;
                    pointer_3 = pointer_43;
                    value_4 = value_258;
                    value_7 = value_217;
                LABEL_362:
                    *((uint32 *)pointer_2 + 2) = 16188;
                LABEL_363:
                    value_218 = *((uint32 *)pointer_2 + 6);
                    if ((value_218 & 0x200) != 0) {
                        if ((uint32)value_6 <= 0xF) {
                            value_9 = (uint32)value_6;
                            while (1) {
                                value_10 = (uint32)value_7 == 0;
                                value_7 = (uint32)(value_7 - 1);
                                if (value_10)
                                    break;
                                value_219 = *pointer_4;
                                value_6 = value_9 + 8;
                                ++pointer_4;
                                value_5 += value_219 << value_9;
                                value_10 = value_9 < 8;
                                value_9 += 8LL;
                                if (!value_10)
                                    goto LABEL_368;
                            }
                        LABEL_414:
                            LOW32(value_7) = 0;
                            LOW32(value_6) = value_9;
                            goto LABEL_430;
                        }
                    LABEL_368:
                        if ((pointer_2[16] & 4) != 0 && value_5 != *((uint16 *)pointer_2 + 16)) {
                            text = "header crc mismatch";
                            goto LABEL_395;
                        }
                        value_5 = 0;
                        value_6 = 0;
                    }
                    pointer_43 = pointer_3;
                    value_220 = *((uint64 *)pointer_2 + 6);
                    value_221 = value_4;
                    value_222 = value_6;
                    value_256 = value_7;
                    if (value_220) {
                        AT(uint32, value_220, 68) = (value_218 >> 9) & 1;
                        AT(uint32, value_220, 72) = 1;
                    }
                    crc32_16 = (uint8 *)crc32(0, 0, 0);
                    pointer_2 = pointer_42;
                    pointer_1 = pointer_41;
                    value_4 = value_221;
                    pointer_3 = pointer_43;
                    value_6 = value_222;
                    *((uint64 *)pointer_42 + 4) = crc32_16;
                    pointer_1[12] = crc32_16;
                    *((uint32 *)pointer_2 + 2) = 16191;
                LABEL_374:
                    value_7 = value_256;
                    value_1 = *((uint32 *)pointer_2 + 2);
                    continue;
                }
            LABEL_424:
                pointer_4 += value_2;
                LOW32(value_7) = value_7 - value_2;
                LOW32(value_2) = value_255;
            LABEL_425:
                pointer_3 = pointer_43;
                value_4 = value_258;
                goto LABEL_430;
            }
        LABEL_413:
            LOW32(value_7) = 0;
            goto LABEL_430;
        case 16185:
            goto LABEL_313;
        case 16186:
            goto LABEL_329;
        case 16187:
            goto LABEL_346;
        case 16188:
            goto LABEL_363;
        case 16189:
            if ((uint32)value_6 > 0x1F)
                goto LABEL_62;
            value_6 = (uint32)value_6;
            do {
                value_10 = (uint32)value_7 == 0;
                value_7 = (uint32)(value_7 - 1);
                if (value_10)
                    goto LABEL_413;
                value_32 = *pointer_4++;
                value_5 += value_32 << value_6;
                value_10 = value_6 < 0x18;
                value_6 += 8LL;
            } while (value_10);
        LABEL_62:
            pointer_7 = (uint8 *)swap_bytes32(value_5);
            LOW32(value_6) = 0;
            *((uint64 *)pointer_2 + 4) = pointer_7;
            pointer_1[12] = pointer_7;
            value_5 = 0;
            *((uint32 *)pointer_2 + 2) = 16190;
        LABEL_63:
            if (!*((uint32 *)pointer_2 + 5)) {
                pointer_1[3] = pointer_3;
                *((uint32 *)pointer_1 + 8) = value_4;
                *pointer_1 = pointer_4;
                *((uint32 *)pointer_1 + 2) = value_7;
                *((uint64 *)pointer_2 + 10) = value_5;
                *((uint32 *)pointer_2 + 22) = value_6;
                return 2;
            }
            pointer_8 = pointer_3;
            value_256 = value_7;
            value_33 = value_6;
            value_258 = value_4;
            pointer_43 = pointer_8;
            adler32_2 = (uint8 *)adler32(0, 0, 0);
            pointer_2 = pointer_42;
            value_7 = value_256;
            value_4 = value_258;
            pointer_1 = pointer_41;
            LOW32(value_6) = value_33;
            pointer_3 = pointer_43;
            *((uint64 *)pointer_42 + 4) = adler32_2;
            pointer_1[12] = adler32_2;
            *((uint32 *)pointer_2 + 2) = 16191;
        LABEL_65:
            if (value_251 < 2)
                goto LABEL_430;
        LABEL_66:
            if (*((uint32 *)pointer_2 + 3)) {
                *((uint32 *)pointer_2 + 2) = 16206;
                value_34 = value_6;
                value_6 = (uint32)value_6 & 0xFFFFFFF8;
                value_1 = *((uint32 *)pointer_2 + 2);
                value_5 >>= value_34 & 7;
                continue;
            }
            if ((uint32)value_6 > 2)
                goto LABEL_71;
            if (!(uint32)value_7)
                goto LABEL_413;
            value_35 = *pointer_4;
            value_7 = (uint32)(value_7 - 1);
            ++pointer_4;
            value_36 = value_35 << value_6;
            LOW32(value_6) = value_6 | 8;
            value_5 += value_36;
        LABEL_71:
            *((uint32 *)pointer_2 + 3) = value_5 & 1;
            value_37 = ((uint32)value_5 >> 1) & 3;
            if (value_37) {
                if (value_37 == 2) {
                    value_127 = 16196;
                } else {
                    if (value_37 == 1) {
                        pointer_43 = pointer_3;
                        value_38 = value_6;
                        value_258 = value_4;
                        inflate_fixed(pointer_2);
                        pointer_2 = pointer_42;
                        value_4 = value_258;
                        pointer_3 = pointer_43;
                        pointer_1 = pointer_41;
                        LOW32(value_6) = value_38;
                        *((uint32 *)pointer_42 + 2) = 16199;
                        if ((uint32)value_2 == 6) {
                            value_5 >>= 3;
                            LOW32(value_6) = value_38 - 3;
                            goto LABEL_430;
                        }
                    LABEL_202:
                        value_1 = *((uint32 *)pointer_2 + 2);
                        value_5 >>= 3;
                        value_6 = (uint32)(value_6 - 3);
                        continue;
                    }
                    pointer_1[6] = "invalid block type";
                    value_127 = 16209;
                }
            } else {
                value_127 = 16193;
            }
            *((uint32 *)pointer_2 + 2) = value_127;
            goto LABEL_202;
        case 16190:
            goto LABEL_63;
        case 16191:
            goto LABEL_65;
        case 16192:
            goto LABEL_66;
        case 16193:
            value_5 >>= value_6 & 7;
            if ((value_6 & 0xFFFFFFF8) > 0x1F) {
                value_6 = (uint32)value_6 & 0xFFFFFFF8;
            } else {
                value_6 = (uint32)value_6 & 0xFFFFFFF8;
                do {
                    value_10 = (uint32)value_7 == 0;
                    value_7 = (uint32)(value_7 - 1);
                    if (value_10)
                        goto LABEL_413;
                    value_28 = *pointer_4++;
                    value_5 += value_28 << value_6;
                    value_29 = value_6 + 8;
                    value_10 = value_6 < 0x18;
                    value_6 += 8LL;
                } while (value_10);
                value_6 = value_29;
            }
            if (((uint16)value_5 ^ (value_5 >> 16)) == 0xFFFF) {
                value_51 = 0;
                value_6 = 0;
                *((uint32 *)pointer_2 + 23) = (uint16)value_5;
                *((uint32 *)pointer_2 + 2) = 16194;
                if ((uint32)value_2 == 6) {
                    LOW32(value_2) = value_255;
                    value_5 = 0;
                    LOW32(value_6) = 0;
                    goto LABEL_430;
                }
            LABEL_125:
                value_50 = value_4;
                value_5 = value_51;
                *((uint32 *)pointer_2 + 2) = 16195;
            LABEL_126:
                value_91 = *((uint32 *)pointer_2 + 23);
                if (value_91) {
                    if (value_91 >= (uint32)value_7)
                        value_91 = value_7;
                    if (value_91 >= value_50)
                        value_91 = value_50;
                    if (!value_91) {
                        value_4 = value_50;
                        LOW32(value_2) = value_255;
                        goto LABEL_430;
                    }
                    value_256 = value_7;
                    value_257 = value_6;
                    pointer_43 = (uint8 *)value_91;
                    memcpy(pointer_3, pointer_4, value_91);
                    pointer_2 = pointer_42;
                    value_92 = value_256;
                    pointer_16 = pointer_43;
                    value_6 = value_257;
                    pointer_1 = pointer_41;
                    value_50 -= value_91;
                    *((uint32 *)pointer_42 + 23) -= value_91;
                    value_7 = value_92 - value_91;
                    pointer_4 = &pointer_4[(uint64)pointer_16];
                    pointer_3 = &pointer_3[(uint64)pointer_16];
                } else {
                    *((uint32 *)pointer_2 + 2) = 16191;
                }
                value_4 = value_50;
                value_2 = value_255;
                value_1 = *((uint32 *)pointer_2 + 2);
                continue;
            }
            text = "invalid stored block lengths";
            goto LABEL_395;
        case 16194:
            value_51 = value_5;
            goto LABEL_125;
        case 16195:
            value_50 = value_4;
            goto LABEL_126;
        case 16196:
            if ((uint32)value_6 > 0xD)
                goto LABEL_34;
            value_20 = (uint32)value_6;
            do {
                value_10 = (uint32)value_7 == 0;
                value_7 = (uint32)(value_7 - 1);
                if (value_10) {
                LABEL_417:
                    LOW32(value_7) = 0;
                    LOW32(value_6) = value_20;
                    goto LABEL_430;
                }
                value_21 = *pointer_4;
                LOW32(value_6) = value_20 + 8;
                ++pointer_4;
                value_5 += value_21 << value_20;
                value_10 = value_20 < 6;
                value_20 += 8LL;
            } while (value_10);
        LABEL_34:
            value_6 = (uint32)(value_6 - 14);
            value_22 = value_5 & 0x1F;
            *((uint32 *)pointer_2 + 33) = value_22 + 257;
            value_23 = ((uint32)value_5 >> 5) & 0x1F;
            *((uint32 *)pointer_2 + 34) = value_23 + 1;
            value_24 = ((uint32)value_5 >> 10) & 0xF;
            value_5 >>= 14;
            value_25 = value_24 + 4;
            *((uint32 *)pointer_2 + 32) = value_25;
            if (value_22 > 0x1D || value_23 >= 0x1E) {
                text = "too many length or distance symbols";
                goto LABEL_395;
            }
            pointer_43 = pointer_3;
            *((uint32 *)pointer_2 + 35) = 0;
            value_26 = value_7;
            *((uint32 *)pointer_2 + 2) = 16197;
            value_27 = 0;
        LABEL_79:
            value_41 = value_27;
            value_258 = value_4;
            value_42 = value_27 + 1;
            value_43 = 0;
            value_44 = value_25 - value_41;
            value_45 = 2 * value_41;
            do {
                if ((uint32)value_6 > 2) {
                    value_46 = value_6;
                } else {
                    if (!(uint32)value_26) {
                        value_4 = value_258;
                        pointer_3 = pointer_43;
                        LOW32(value_7) = 0;
                        goto LABEL_430;
                    }
                    value_49 = *pointer_4;
                    value_26 = (uint32)(value_26 - 1);
                    ++pointer_4;
                    value_5 += value_49 << value_6;
                    value_46 = value_6 | 8;
                }
                value_47 = value_5;
                value_5 >>= 3;
                *((uint32 *)pointer_2 + 35) = value_42 + value_43;
                value_48 = value_45 + 2 * value_43++;
                pointer_2 = pointer_42;
                *(uint16 *)&pointer_42[2 * *(uint16 *)((char *)&zlib_data_349bf00 + value_48) + 152] = value_47 & 7;
                value_6 = (uint32)(value_46 - 3);
            } while (value_44 != value_43);
            value_4 = value_258;
            value_27 = value_25;
        LABEL_109:
            value_257 = value_6;
            if (value_27 <= 0x12) {
                value_72 = value_27;
                pointer_11 = (uint16 *)((char *)&zlib_data_349bf00 + 2 * value_27);
                value_73 = value_72 + 1;
                value_74 = value_73;
                do {
                    value_75 = *pointer_11;
                    ++value_74;
                    ++pointer_11;
                    *(uint16 *)&pointer_2[2 * value_75 + 152] = 0;
                    value_12 = (uint32)value_73 == 19;
                    LOW32(value_73) = value_74;
                } while (!value_12);
                *((uint32 *)pointer_2 + 35) = 19;
            }
            value_258 = value_4;
            pointer_12 = pointer_43;
            pointer_13 = pointer_2;
            *((uint64 *)pointer_2 + 18) = pointer_36;
            *((uint64 *)pointer_2 + 14) = pointer_36;
            *((uint64 *)pointer_2 + 13) = pointer_36;
            *((uint32 *)pointer_2 + 30) = 7;
            inflate_table_2 = inflate_table(0, pointer_39, 19, pointer_38, pointer_37, pointer_40);
            if (inflate_table_2) {
                pointer_1 = pointer_41;
                inflate_table_6 = inflate_table_2;
                pointer_2 = pointer_13;
                value_4 = value_258;
                value_6 = value_257;
                value_7 = value_26;
                pointer_41[6] = "invalid code lengths set";
                *((uint32 *)pointer_13 + 2) = 16209;
                pointer_14 = pointer_12;
                value_2 = value_255;
                value_1 = *((uint32 *)pointer_13 + 2);
                pointer_3 = pointer_14;
                continue;
            }
            pointer_1 = pointer_41;
            value_4 = value_258;
            value_6 = value_257;
            LOW32(value_7) = value_26;
            pointer_2 = pointer_13;
            pointer_3 = pointer_12;
            pointer_6 = 0;
            *((uint32 *)pointer_13 + 35) = 0;
            *((uint32 *)pointer_13 + 2) = 16198;
            inflate_table_6 = 0;
        LABEL_138:
            value_93 = *((uint32 *)pointer_2 + 33);
            value_94 = *((uint32 *)pointer_2 + 34);
            value_258 = value_4;
            value_257 = value_6;
            value_252 = value_93;
            LOW32(value_256) = value_93 + value_94;
            if ((uint32)pointer_6 >= value_93 + value_94) {
                value_2 = (uint64)pointer_4;
                value_103 = value_7;
            LABEL_186:
                if (!*((uint16 *)pointer_2 + 332)) {
                    text_4 = "invalid code -- missing end-of-block";
                LABEL_204:
                    pointer_1[6] = (uint8 *)text_4;
                    *((uint32 *)pointer_2 + 2) = 16209;
                    pointer_4 = (uint8 *)value_2;
                    value_2 = value_255;
                    value_6 = value_257;
                    value_4 = value_258;
                    value_7 = value_103;
                    value_1 = *((uint32 *)pointer_2 + 2);
                    continue;
                }
                LOW32(value_256) = value_103;
                pointer_20 = pointer_2;
                *((uint64 *)pointer_2 + 18) = pointer_36;
                *((uint64 *)pointer_2 + 13) = pointer_36;
                *((uint32 *)pointer_2 + 30) = 9;
                inflate_table_3 = inflate_table(1, pointer_39, value_252, pointer_38, pointer_37, pointer_40);
                if (inflate_table_3) {
                    inflate_table_6 = inflate_table_3;
                    text_3 = "invalid literal/lengths set";
                LABEL_276:
                    pointer_1 = pointer_41;
                    value_180 = value_256;
                    pointer_2 = pointer_20;
                    pointer_4 = (uint8 *)value_2;
                    value_4 = value_258;
                    value_2 = value_255;
                    value_6 = value_257;
                    pointer_41[6] = (uint8 *)text_3;
                    *((uint32 *)pointer_20 + 2) = 16209;
                    value_7 = value_180;
                    value_1 = *((uint32 *)pointer_20 + 2);
                    continue;
                }
                *((uint64 *)pointer_20 + 14) = *((uint64 *)pointer_20 + 18);
                *((uint32 *)pointer_20 + 31) = 6;
                inflate_table_6 = inflate_table(2, &pointer_39[2 * *((uint32 *)pointer_20 + 33)], *((uint32 *)pointer_20 + 34), pointer_38,
                                                pointer_35, pointer_40);
                if (inflate_table_6) {
                    text_3 = "invalid distances set";
                    goto LABEL_276;
                }
                value_12 = (uint32)value_255 == 6;
                pointer_1 = pointer_41;
                value_4 = value_258;
                value_6 = value_257;
                value_52 = value_256;
                *((uint32 *)pointer_20 + 2) = 16199;
                pointer_2 = pointer_20;
                inflate_table_6 = 0;
                if (value_12) {
                    pointer_4 = (uint8 *)value_2;
                    LOW32(value_2) = value_255;
                    LOW32(value_7) = value_52;
                    goto LABEL_430;
                }
            LABEL_88:
                pointer_4 = (uint8 *)value_2;
                value_2 = value_255;
                value_7 = value_52;
                *((uint32 *)pointer_2 + 2) = 16200;
            LABEL_89:
                if ((uint32)value_7 >= 6 && value_4 >= 0x102) {
                    pointer_1[3] = pointer_3;
                    *((uint32 *)pointer_1 + 8) = value_4;
                    *pointer_1 = pointer_4;
                    *((uint32 *)pointer_1 + 2) = value_7;
                    pointer_9 = pointer_41;
                    value_53 = value_254;
                    *((uint64 *)pointer_2 + 10) = value_5;
                    *((uint32 *)pointer_2 + 22) = value_6;
                    inflate_fast(pointer_9, value_53);
                    pointer_2 = pointer_42;
                    pointer_1 = pointer_41;
                    pointer_3 = pointer_41[3];
                    value_4 = *((uint32 *)pointer_41 + 8);
                    pointer_4 = *pointer_41;
                    value_7 = *((uint32 *)pointer_41 + 2);
                    value_5 = *((uint64 *)pointer_42 + 10);
                    value_6 = *((uint32 *)pointer_42 + 22);
                    if (*((uint32 *)pointer_42 + 2) == 16191) {
                        *((uint32 *)pointer_42 + 1787) = -1;
                        value_1 = *((uint32 *)pointer_2 + 2);
                        continue;
                    }
                    goto LABEL_191;
                }
                *((uint32 *)pointer_2 + 1787) = 0;
                value_256 = value_7;
                value_258 = value_4;
                value_54 = pointer_2[120];
                value_55 = *((uint64 *)pointer_2 + 13);
                value_56 = _bzhi_u32(value_5, value_54);
                LOW8(value_57) = *(uint8 *)(value_55 + 4LL * value_56 + 1);
                value_58 = (uint8)value_57;
                if ((uint32)value_6 < (uint8)value_57) {
                    value_59 = (uint32)value_6;
                    pointer_10 = pointer_4;
                    value_257 = value_6;
                    value_60 = ~(-1 << value_54);
                    value_61 = value_256;
                    while (1) {
                        value_10 = value_61-- == 0;
                        if (value_10)
                            break;
                        value_62 = *pointer_10++;
                        value_63 = value_62 << value_59;
                        value_59 += 8LL;
                        value_5 += value_63;
                        value_64 = (uint32)value_5 & value_60;
                        value_57 = *(uint8 *)(value_55 + 4 * value_64 + 1);
                        if (value_59 >= value_57) {
                            text_1 = (char *)(value_55 + 4 * value_64);
                            value_6 = (uint32)value_59;
                            pointer_4 = pointer_10;
                            value_58 = value_57;
                            value_256 = value_61;
                            goto LABEL_116;
                        }
                    }
                LABEL_415:
                    value_231 = (uint32)value_256;
                    LOW32(value_6) = value_257 + 8 * value_256;
                    goto LABEL_416;
                }
                text_1 = (char *)(value_55 + 4LL * value_56);
            LABEL_116:
                value_76 = *((uint16 *)text_1 + 1);
                value_77 = *text_1;
                if ((uint8)(value_77 - 1) > 0xEu) {
                    value_58 = 0;
                } else {
                    value_78 = value_6;
                    value_79 = value_58 + value_77;
                    value_80 = value_76 + ((uint32)_bzhi_u32(value_5, value_79) >> value_58);
                    value_81 = *(uint8 *)(value_55 + 4 * value_80 + 1);
                    if (value_58 + value_81 > (uint32)value_78) {
                        value_257 = value_78;
                        pointer_43 = pointer_3;
                        value_82 = -1 << value_79;
                        value_83 = (uint32)value_78;
                        pointer_15 = pointer_4;
                        value_84 = ~value_82;
                        value_85 = value_256;
                        while (1) {
                            value_10 = value_85-- == 0;
                            if (value_10)
                                break;
                            value_86 = *pointer_15++;
                            value_87 = value_86 << value_83;
                            value_83 += 8LL;
                            value_5 += value_87;
                            value_88 = value_76 + ((value_84 & (uint32)value_5) >> value_58);
                            value_81 = *(uint8 *)(value_55 + 4 * value_88 + 1);
                            if (value_83 >= (uint32)(value_58 + value_81)) {
                                value_89 = value_85;
                                text_2 = (char *)(value_55 + 4 * value_88);
                                value_2 = value_255;
                                pointer_2 = pointer_42;
                                pointer_3 = pointer_43;
                                pointer_4 = pointer_15;
                                value_90 = value_83;
                                value_256 = value_89;
                                goto LABEL_211;
                            }
                        }
                    LABEL_420:
                        LOW32(value_2) = value_255;
                        pointer_2 = pointer_42;
                        LOW32(value_7) = 0;
                        LOW32(value_6) = value_257 + 8 * value_256;
                        pointer_4 += (uint32)value_256;
                        goto LABEL_425;
                    }
                    pointer_2 = pointer_42;
                    text_2 = (char *)(value_55 + 4 * value_80);
                    value_90 = value_78;
                LABEL_211:
                    value_76 = *((uint16 *)text_2 + 1);
                    value_77 = *text_2;
                    value_5 >>= value_57;
                    LOW32(value_6) = value_90 - value_58;
                    LOW8(value_57) = value_81;
                }
                value_5 >>= value_57;
                value_6 = (uint32)value_6 - (uint8)value_57;
                *((uint32 *)pointer_2 + 1787) = (uint8)value_57 + value_58;
                *((uint32 *)pointer_2 + 23) = value_76;
                if (value_77) {
                    value_7 = value_256;
                    if ((value_77 & 0x20) != 0) {
                        *((uint32 *)pointer_2 + 1787) = -1;
                        *((uint32 *)pointer_2 + 2) = 16191;
                        value_4 = value_258;
                        value_1 = *((uint32 *)pointer_2 + 2);
                        continue;
                    }
                    if ((value_77 & 0x40) != 0) {
                        value_4 = value_258;
                        pointer_1[6] = "invalid literal/length code";
                        *((uint32 *)pointer_2 + 2) = 16209;
                        value_1 = *((uint32 *)pointer_2 + 2);
                        continue;
                    }
                    value_129 = value_77;
                    value_130 = value_258;
                    value_14 = value_129 & 0xF;
                    *((uint32 *)pointer_2 + 25) = value_14;
                    *((uint32 *)pointer_2 + 2) = 16201;
                    value_258 = value_130;
                    if (value_14) {
                    LABEL_25:
                        if ((uint32)value_6 < value_14) {
                            value_15 = value_6;
                            value_16 = value_7;
                            value_17 = value_7;
                            pointer_5 = pointer_4;
                            while (1) {
                                value_10 = value_17-- == 0;
                                if (value_10)
                                    break;
                                value_18 = *pointer_5++;
                                value_19 = value_18 << value_15;
                                value_15 += 8;
                                value_5 += value_19;
                                if (value_15 >= value_14)
                                    goto LABEL_197;
                            }
                            LOW32(value_6) = value_6 + 8 * value_16;
                            value_231 = value_16;
                        LABEL_416:
                            value_4 = value_258;
                            pointer_4 += value_231;
                            LOW32(value_7) = 0;
                            goto LABEL_430;
                        }
                        value_125 = value_7;
                        pointer_5 = pointer_4;
                        value_17 = value_125;
                        value_15 = value_6;
                    LABEL_197:
                        value_126 = *((uint32 *)pointer_2 + 23) + _bzhi_u32(value_5, value_14);
                        pointer_4 = pointer_5;
                        value_5 >>= value_14;
                        value_7 = value_17;
                        value_6 = value_15 - value_14;
                        *((uint32 *)pointer_2 + 23) = value_126;
                        *((uint32 *)pointer_2 + 1787) += value_14;
                    } else {
                    LABEL_216:
                        value_126 = *((uint32 *)pointer_2 + 23);
                    }
                    *((uint32 *)pointer_2 + 1788) = value_126;
                    value_256 = value_7;
                    *((uint32 *)pointer_2 + 2) = 16202;
                LABEL_218:
                    value_131 = pointer_2[124];
                    value_132 = *((uint64 *)pointer_2 + 14);
                    value_257 = value_6;
                    value_133 = _bzhi_u32(value_5, value_131);
                    LOW8(value_134) = *(uint8 *)(value_132 + 4LL * value_133 + 1);
                    value_135 = (uint8)value_134;
                    if ((uint32)value_6 >= (uint8)value_134) {
                        pointer_22 = (uint8 *)(value_132 + 4LL * value_133);
                    } else {
                        value_136 = (uint32)value_6;
                        pointer_21 = pointer_4;
                        value_137 = ~(-1 << value_131);
                        value_138 = value_256;
                        do {
                            value_10 = value_138-- == 0;
                            if (value_10)
                                goto LABEL_415;
                            value_139 = *pointer_21++;
                            value_140 = value_139 << value_136;
                            value_136 += 8LL;
                            value_5 += value_140;
                            value_141 = (uint32)value_5 & value_137;
                            value_134 = *(uint8 *)(value_132 + 4 * value_141 + 1);
                        } while (value_136 < value_134);
                        value_257 = value_136;
                        pointer_22 = (uint8 *)(value_132 + 4 * value_141);
                        pointer_4 = pointer_21;
                        value_135 = value_134;
                        value_256 = value_138;
                    }
                    value_142 = *((uint16 *)pointer_22 + 1);
                    value_143 = *pointer_22;
                    if (value_143 >= 0x10) {
                        value_156 = *((uint32 *)pointer_2 + 1787);
                        value_157 = value_257;
                    } else {
                        value_144 = value_135 + value_143;
                        value_145 = value_142 + ((uint32)_bzhi_u32(value_5, value_144) >> value_135);
                        value_146 = *(uint8 *)(value_132 + 4 * value_145 + 1);
                        if (value_135 + value_146 <= (uint32)value_257) {
                            value_154 = value_132 + 4 * value_145;
                            value_155 = value_257;
                        } else {
                            pointer_43 = pointer_3;
                            value_147 = -1 << value_144;
                            value_148 = (uint32)value_257;
                            pointer_23 = pointer_4;
                            value_149 = ~value_147;
                            value_150 = value_256;
                            do {
                                value_10 = value_150-- == 0;
                                if (value_10)
                                    goto LABEL_420;
                                value_151 = *pointer_23++;
                                value_152 = value_151 << value_148;
                                value_148 += 8LL;
                                value_5 += value_152;
                                value_153 = value_142 + ((value_149 & (uint32)value_5) >> value_135);
                                value_146 = *(uint8 *)(value_132 + 4 * value_153 + 1);
                            } while (value_148 < (uint32)(value_135 + value_146));
                            value_154 = value_132 + 4 * value_153;
                            value_2 = value_255;
                            pointer_3 = pointer_43;
                            pointer_4 = pointer_23;
                            value_155 = value_148;
                            value_256 = value_150;
                        }
                        pointer_2 = pointer_42;
                        value_157 = value_155 - value_135;
                        value_142 = AT(uint16, value_154, 2);
                        LOW8(value_143) = *(uint8 *)value_154;
                        value_5 >>= value_134;
                        LOW8(value_134) = value_146;
                        value_156 = *((uint32 *)pointer_42 + 1787) + value_135;
                    }
                    value_5 >>= value_134;
                    value_6 = value_157 - (uint32)(uint8)value_134;
                    *((uint32 *)pointer_2 + 1787) = (uint8)value_134 + value_156;
                    if ((value_143 & 0x40) == 0) {
                        value_158 = value_143;
                        value_159 = value_142;
                        value_4 = value_258;
                        value_7 = value_256;
                        value_30 = value_158 & 0xF;
                        *((uint32 *)pointer_2 + 24) = value_159;
                        *((uint32 *)pointer_2 + 25) = value_30;
                        *((uint32 *)pointer_2 + 2) = 16203;
                    LABEL_235:
                        if (value_30) {
                            value_160 = value_4;
                            if ((uint32)value_6 < value_30) {
                                value_161 = value_6;
                                value_256 = value_7;
                                value_162 = value_7;
                                pointer_24 = pointer_4;
                                while (1) {
                                    value_10 = value_162-- == 0;
                                    if (value_10)
                                        break;
                                    value_163 = *pointer_24++;
                                    value_164 = value_163 << value_161;
                                    value_161 += 8;
                                    value_5 += value_164;
                                    if (value_161 >= value_30)
                                        goto LABEL_243;
                                }
                                LOW32(value_7) = 0;
                                value_4 = value_160;
                                LOW32(value_6) = value_6 + 8 * value_256;
                                pointer_4 += (uint32)value_256;
                                goto LABEL_430;
                            }
                            value_165 = value_7;
                            pointer_24 = pointer_4;
                            value_162 = value_165;
                            value_161 = value_6;
                        LABEL_243:
                            value_166 = _bzhi_u32(value_5, value_30);
                            pointer_4 = pointer_24;
                            value_5 >>= value_30;
                            value_7 = value_162;
                            *((uint32 *)pointer_2 + 24) += value_166;
                            *((uint32 *)pointer_2 + 1787) += value_30;
                            value_6 = value_161 - value_30;
                            value_4 = value_160;
                        }
                        *((uint32 *)pointer_2 + 2) = 16204;
                    LABEL_245:
                        if (!value_4) {
                        LABEL_426:
                            value_4 = 0;
                            goto LABEL_430;
                        }
                        value_167 = *((uint32 *)pointer_2 + 24);
                        if ((uint32)value_167 <= value_254 - value_4) {
                            pointer_25 = &pointer_3[-value_167];
                            value_169 = *((uint32 *)pointer_2 + 23);
                            value_170 = value_169;
                        } else {
                            value_168 = value_167 - (value_254 - value_4);
                            if (value_168 > *((uint32 *)pointer_2 + 16) && *((uint32 *)pointer_2 + 1786)) {
                                text = "invalid distance too far back";
                                goto LABEL_395;
                            }
                            value_171 = *((uint32 *)pointer_2 + 17);
                            value_170 = value_168 - value_171;
                            if (value_168 <= value_171) {
                                value_172 = value_171 - value_168;
                                value_170 = value_168;
                            } else {
                                value_172 = *((uint32 *)pointer_2 + 15) - value_170;
                            }
                            value_169 = *((uint32 *)pointer_2 + 23);
                            pointer_25 = (uint8 *)(*((uint64 *)pointer_2 + 9) + value_172);
                            if (value_170 >= value_169)
                                value_170 = *((uint32 *)pointer_2 + 23);
                        }
                        value_173 = value_4;
                        value_256 = value_7;
                        if (value_170 >= value_4)
                            value_170 = value_4;
                        value_174 = value_170 - 1;
                        *((uint32 *)pointer_2 + 23) = value_169 - value_170;
                        if ((uint32)value_174 < 0x7F || (uint64)(pointer_3 - pointer_25) < 0x80) {
                            pointer_26 = pointer_3;
                            value_178 = value_170;
                            pointer_27 = pointer_25;
                        } else {
                            value_175 = value_174 + 1;
                            value_257 = value_6;
                            value_176 = 0;
                            value_177 = value_175 & 0xFFFFFFFFFFFFFF80LL;
                            pointer_26 = &pointer_3[value_175 & 0xFFFFFFFFFFFFFF80LL];
                            value_178 = value_170 - (value_175 & 0xFFFFFF80);
                            pointer_27 = &pointer_25[value_175 & 0xFFFFFFFFFFFFFF80LL];
                            do {
                                wide_1 = *(uint128 *)&pointer_25[value_176 + 16];
                                wide_3 = *(uint128 *)&pointer_25[value_176 + 48];
                                wide_2 = *(uint128 *)&pointer_25[value_176 + 32];
                                wide_5 = *(uint128 *)&pointer_25[value_176 + 80];
                                wide_4 = *(uint128 *)&pointer_25[value_176 + 64];
                                wide_7 = *(uint128 *)&pointer_25[value_176 + 112];
                                wide_6 = *(uint128 *)&pointer_25[value_176 + 96];
                                *(uint128 *)&pointer_3[value_176] = *(uint128 *)&pointer_25[value_176];
                                *(uint128 *)&pointer_3[value_176 + 16] = wide_1;
                                *(uint128 *)&pointer_3[value_176 + 32] = wide_2;
                                *(uint128 *)&pointer_3[value_176 + 48] = wide_3;
                                *(uint128 *)&pointer_3[value_176 + 64] = wide_4;
                                *(uint128 *)&pointer_3[value_176 + 80] = wide_5;
                                *(uint128 *)&pointer_3[value_176 + 96] = wide_6;
                                *(uint128 *)&pointer_3[value_176 + 112] = wide_7;
                                value_176 += 128;
                            } while (value_177 != value_176);
                            pointer_2 = pointer_42;
                            value_12 = value_175 == value_177;
                            value_6 = value_257;
                            if (value_12) {
                            LABEL_268:
                                value_4 = value_173 - value_170;
                                if (!*((uint32 *)pointer_2 + 23))
                                    *((uint32 *)pointer_2 + 2) = 16200;
                                pointer_3 = pointer_26;
                                goto LABEL_374;
                            }
                        }
                        value_179 = 0;
                        do {
                            pointer_26[value_179] = pointer_27[value_179];
                            ++value_179;
                        } while (value_178 != (uint32)value_179);
                        pointer_26 += value_179;
                        goto LABEL_268;
                    }
                    pointer_1[6] = "invalid distance code";
                    *((uint32 *)pointer_2 + 2) = 16209;
                } else {
                    *((uint32 *)pointer_2 + 2) = 16205;
                }
                value_4 = value_258;
                value_7 = value_256;
                value_1 = *((uint32 *)pointer_2 + 2);
                continue;
            }
            value_95 = value_7;
            value_96 = pointer_2[120];
            value_97 = *((uint64 *)pointer_2 + 13);
            pointer_43 = pointer_6;
            value_98 = ~(-1 << value_96);
            while (2) {
                value_99 = (uint32)value_5 & value_98;
                value_100 = *(uint8 *)(value_97 + 4 * value_99 + 1);
                LOW32(value_101) = value_100;
                if ((uint32)value_257 >= value_100) {
                    value_2 = (uint64)pointer_4;
                    value_103 = value_95;
                LABEL_146:
                    value_106 = *(uint16 *)(value_97 + 4 * value_99 + 2);
                    if (value_106 <= 0xF) {
                        value_5 >>= value_100;
                        value_257 = (uint32)(value_257 - value_101);
                        pointer_17 = (uint8 *)(uint32)((uint32)pointer_43 + 1);
                        value_107 = (uint32)pointer_43;
                        *((uint32 *)pointer_2 + 35) = (uint32)pointer_17;
                        *(uint16 *)&pointer_2[2 * value_107 + 152] = value_106;
                        pointer_18 = pointer_17;
                        goto LABEL_183;
                    }
                    if (value_106 != 16) {
                        if (value_106 == 17) {
                            if ((uint32)value_257 < (int)value_101 + 3) {
                                value_257 = (uint32)value_257;
                                do {
                                    value_10 = value_103-- == 0;
                                    if (value_10)
                                        goto LABEL_423;
                                    value_108 = *(uint8 *)value_2++;
                                    value_5 += value_108 << value_257;
                                    value_257 += 8LL;
                                } while (value_257 < (uint32)(value_101 + 3));
                                pointer_2 = pointer_42;
                            }
                            value_109 = value_5 >> value_100;
                            value_110 = value_109;
                            value_5 = value_109 >> 3;
                            value_111 = (value_110 & 7) + 3;
                            value_112 = (uint32)(value_257 - value_101 - 3);
                        } else {
                            if ((uint32)value_257 < (int)value_101 + 7) {
                                value_257 = (uint32)value_257;
                                do {
                                    value_10 = value_103-- == 0;
                                    if (value_10)
                                        goto LABEL_423;
                                    value_117 = *(uint8 *)value_2++;
                                    value_5 += value_117 << value_257;
                                    value_257 += 8LL;
                                } while (value_257 < (uint32)(value_101 + 7));
                                pointer_2 = pointer_42;
                            }
                            value_118 = value_5 >> value_100;
                            value_119 = value_118;
                            value_5 = value_118 >> 7;
                            value_111 = (value_119 & 0x7F) + 11;
                            value_112 = (uint32)(value_257 - value_101 - 7);
                        }
                        value_257 = value_112;
                        value_114 = (uint32)pointer_43;
                        value_116 = 0;
                    LABEL_170:
                        if (value_111 + value_114 > (uint32)value_256) {
                            text_4 = "invalid bit length repeat";
                            goto LABEL_204;
                        }
                        if (value_111 < 0x40) {
                            pointer_19 = pointer_2;
                        } else {
                            if (value_114 <= -value_111) {
                                pointer_43 = pointer_3;
                                value_120 = value_111 & 0x3F;
                                value_121 = value_114 + (value_111 & 0xFFFFFFC0);
                                value_122 = value_111 & 0xFFFFFFC0;
                                pointer_19 = pointer_42;
                                vector_1 = v256_pbroadcastw((Vec128)value_116);
                                do {
                                    value_123 = value_114;
                                    value_114 += 64;
                                    value_12 = value_122 == 64;
                                    value_122 -= 64;
                                    *(Vec256 *)&pointer_19[2 * value_123 + 152] = vector_1;
                                    *(Vec256 *)&pointer_19[2 * value_123 + 184] = vector_1;
                                    *(Vec256 *)&pointer_19[2 * value_123 + 216] = vector_1;
                                    *(Vec256 *)&pointer_19[2 * value_123 + 248] = vector_1;
                                } while (!value_12);
                                pointer_3 = pointer_43;
                                if (value_111 == (value_111 & 0xFFFFFFC0))
                                    goto LABEL_182;
                                goto LABEL_180;
                            }
                            pointer_19 = pointer_42;
                        }
                        value_120 = value_111;
                        value_121 = value_114;
                    LABEL_180:
                        value_124 = value_121;
                        do {
                            value_121 = value_124 + 1;
                            --value_120;
                            *(uint16 *)&pointer_19[2 * value_124++ + 152] = value_116;
                        } while (value_120);
                    LABEL_182:
                        *((uint32 *)pointer_19 + 35) = value_121;
                        pointer_18 = (uint8 *)value_121;
                        pointer_2 = pointer_19;
                    LABEL_183:
                        value_95 = value_103;
                        pointer_4 = (uint8 *)value_2;
                        pointer_43 = pointer_18;
                        if ((uint32)pointer_18 >= (uint32)value_256)
                            goto LABEL_186;
                        continue;
                    }
                    if ((uint32)value_257 >= (int)value_101 + 2)
                        goto LABEL_161;
                    value_257 = (uint32)value_257;
                    while (2) {
                        value_10 = value_103-- == 0;
                        if (value_10) {
                        LABEL_423:
                            pointer_4 = (uint8 *)value_2;
                            pointer_2 = pointer_42;
                            LOW32(value_2) = value_255;
                            LOW32(value_6) = value_257;
                            value_4 = value_258;
                            LOW32(value_7) = 0;
                            goto LABEL_430;
                        }
                        value_113 = *(uint8 *)value_2++;
                        value_5 += value_113 << value_257;
                        value_257 += 8LL;
                        if (value_257 < (uint32)(value_101 + 2))
                            continue;
                        break;
                    }
                    pointer_2 = pointer_42;
                LABEL_161:
                    value_114 = (uint32)pointer_43;
                    value_5 >>= value_100;
                    value_6 = (uint32)(value_257 - value_101);
                    if ((uint32)pointer_43) {
                        value_115 = value_5;
                        value_5 >>= 2;
                        value_116 = *(uint16 *)&pointer_2[2 * ((uint32)pointer_43 - 1) + 152];
                        value_257 = (uint32)(value_6 - 2);
                        value_111 = (value_115 & 3) + 3;
                        goto LABEL_170;
                    }
                    pointer_4 = (uint8 *)value_2;
                    value_2 = value_255;
                    value_4 = value_258;
                    value_7 = value_103;
                    pointer_1[6] = "invalid bit length repeat";
                    *((uint32 *)pointer_2 + 2) = 16209;
                    value_1 = *((uint32 *)pointer_2 + 2);
                    goto LABEL_12;
                }
                break;
            }
            value_102 = (uint32)value_257;
            value_103 = value_95;
            value_2 = (uint64)pointer_4;
            while (1) {
                value_10 = value_103-- == 0;
                if (value_10)
                    break;
                value_104 = *(uint8 *)value_2++;
                value_105 = value_104 << value_102;
                value_102 += 8LL;
                value_5 += value_105;
                value_99 = (uint32)value_5 & value_98;
                value_101 = *(uint8 *)(value_97 + 4 * value_99 + 1);
                if (value_102 >= value_101) {
                    value_257 = value_102;
                    value_100 = value_101;
                    goto LABEL_146;
                }
            }
            LOW32(value_2) = value_255;
            value_4 = value_258;
            LOW32(value_7) = 0;
            pointer_4 += value_95;
            LOW32(value_6) = value_257 + 8 * value_95;
        LABEL_430:
            pointer_1[3] = pointer_3;
            *((uint32 *)pointer_1 + 8) = value_4;
            *pointer_1 = pointer_4;
            *((uint32 *)pointer_1 + 2) = value_7;
            *((uint64 *)pointer_2 + 10) = value_5;
            *((uint32 *)pointer_2 + 22) = value_6;
            if (!*((uint32 *)pointer_2 + 15)) {
                if (value_254 == value_4)
                    goto LABEL_448;
                value_239 = *((uint32 *)pointer_2 + 2);
                if (value_239 > 0x3F50 || (uint32)value_2 == 4 && value_239 > 0x3F4D)
                    goto LABEL_448;
            }
            pointer_32 = pointer_1[7];
            text_5 = (char *)*((uint64 *)pointer_32 + 9);
            if (text_5 ||
                (value_232 = value_4,
                 text_5 = (char *)((int64 (*)(uint8 *, uint64, int64))pointer_41[8])(pointer_1[10], (uint32)(1 << pointer_32[56]), 1),
                 pointer_33 = pointer_42, value_4 = value_232, (*((uint64 *)pointer_32 + 9) = text_5) != 0)) {
                value_233 = *((uint32 *)pointer_32 + 15);
                value_234 = value_254 - value_4;
                if (!value_233) {
                    value_233 = 1 << pointer_32[56];
                    *((uint32 *)pointer_32 + 15) = value_233;
                    *((uint64 *)pointer_32 + 8) = 0;
                }
                if (value_233 <= value_234) {
                    memcpy(text_5, &pointer_3[-value_233], value_233);
                    *((uint32 *)pointer_32 + 17) = 0;
                LABEL_446:
                    value_240 = *((uint32 *)pointer_32 + 15);
                    pointer_1 = pointer_41;
                    pointer_2 = pointer_42;
                    LOW32(value_2) = value_255;
                LABEL_447:
                    *((uint32 *)pointer_32 + 16) = value_240;
                } else {
                    value_235 = *((uint32 *)pointer_32 + 17);
                    value_236 = value_234;
                    value_237 = value_233 - value_235;
                    if (value_237 < value_234)
                        value_236 = value_237;
                    memcpy(&text_5[value_235], &pointer_3[-value_234], value_236);
                    if (value_237 < value_234) {
                        value_238 = value_234 - (uint32)value_236;
                        memcpy(*((void **)pointer_32 + 9), &pointer_3[-value_238], value_238);
                        *((uint32 *)pointer_32 + 17) = value_238;
                        goto LABEL_446;
                    }
                    value_247 = *((uint32 *)pointer_32 + 15);
                    value_248 = *((uint32 *)pointer_32 + 16);
                    pointer_1 = pointer_41;
                    pointer_2 = pointer_42;
                    LOW32(value_2) = value_255;
                    value_249 = 0;
                    if ((uint32)value_236 + *((uint32 *)pointer_32 + 17) != value_247)
                        value_249 = value_236 + *((uint32 *)pointer_32 + 17);
                    *((uint32 *)pointer_32 + 17) = value_249;
                    if (value_248 < value_247) {
                        value_240 = value_236 + value_248;
                        goto LABEL_447;
                    }
                }
            LABEL_448:
                value_241 = value_254;
                value_242 = *((uint32 *)pointer_1 + 2);
                value_243 = *((uint32 *)pointer_1 + 8);
                value_244 = value_254 - value_243;
                pointer_1[2] += value_250 - value_242;
                pointer_1[5] += value_244;
                *((uint64 *)pointer_2 + 5) += value_244;
                if ((pointer_2[16] & 4) != 0 && value_241 != value_243) {
                    pointer_34 = pointer_1[3];
                    crc32_17 = (void *)*((uint64 *)pointer_2 + 4);
                    value_245 = (int64)&pointer_34[-value_244];
                    if (*((uint32 *)pointer_2 + 6))
                        crc32_18 = (uint8 *)crc32((uint32)crc32_17, value_245, value_244);
                    else
                        crc32_18 = (uint8 *)adler32(crc32_17, value_245, value_244);
                    pointer_2 = pointer_42;
                    pointer_1 = pointer_41;
                    *((uint64 *)pointer_42 + 4) = crc32_18;
                    pointer_1[12] = crc32_18;
                }
                value_246 = value_243 ^ value_241;
                inflate_table_4 = inflate_table_6;
                inflate_table_5 = -5;
                *((uint32 *)pointer_1 + 22) = *((uint32 *)pointer_2 + 22) + ((*((uint32 *)pointer_2 + 3) != 0) << 6) +
                                              ((*((uint32 *)pointer_2 + 2) == 16191) << 7) +
                                              ((*((uint32 *)pointer_2 + 2) == 16199 || *((uint32 *)pointer_2 + 2) == 16194) << 8);
                if (inflate_table_4)
                    inflate_table_5 = inflate_table_4;
                if (!(value_242 ^ value_250 | value_246))
                    inflate_table_4 = inflate_table_5;
                if ((uint32)value_2 == 4)
                    return inflate_table_5;
                return inflate_table_4;
            } else {
                *((uint32 *)pointer_33 + 2) = 16210;
                return 4294967292LL;
            }
        case 16197:
            value_25 = *((uint32 *)pointer_2 + 32);
            value_27 = *((uint32 *)pointer_2 + 35);
            pointer_43 = pointer_3;
            value_26 = value_7;
            if (value_27 < value_25)
                goto LABEL_79;
            goto LABEL_109;
        case 16198:
            pointer_6 = (uint8 *)*((uint32 *)pointer_2 + 35);
            goto LABEL_138;
        case 16199:
            value_2 = (uint64)pointer_4;
            value_52 = value_7;
            goto LABEL_88;
        case 16200:
            goto LABEL_89;
        case 16201:
            value_14 = *((uint32 *)pointer_2 + 25);
            value_258 = value_4;
            if (value_14)
                goto LABEL_25;
            goto LABEL_216;
        case 16202:
            value_256 = value_7;
            value_258 = value_4;
            goto LABEL_218;
        case 16203:
            value_30 = *((uint32 *)pointer_2 + 25);
            goto LABEL_235;
        case 16204:
            goto LABEL_245;
        case 16205:
            if (!value_4)
                goto LABEL_426;
            --value_4;
            *pointer_3 = pointer_2[92];
            *((uint32 *)pointer_2 + 2) = 16200;
            ++pointer_3;
            value_1 = *((uint32 *)pointer_2 + 2);
            continue;
        case 16206:
            value_65 = *((uint32 *)pointer_2 + 4);
            if (value_65) {
                if ((uint32)value_6 <= 0x1F) {
                    value_9 = (uint32)value_6;
                    do {
                        value_10 = (uint32)value_7 == 0;
                        value_7 = (uint32)(value_7 - 1);
                        if (value_10)
                            goto LABEL_414;
                        value_66 = *pointer_4;
                        value_6 = value_9 + 8;
                        ++pointer_4;
                        value_5 += value_66 << value_9;
                        value_10 = value_9 < 0x18;
                        value_9 += 8LL;
                    } while (value_10);
                }
                value_67 = value_7;
                value_68 = value_254;
                value_69 = value_254 - value_4;
                pointer_1[5] += value_69;
                *((uint64 *)pointer_2 + 5) += value_69;
                value_70 = value_65 & 4;
                if ((value_65 & 4) != 0 && value_68 != value_4) {
                    crc32_4 = (void *)*((uint64 *)pointer_2 + 4);
                    value_258 = value_4;
                    value_257 = value_6;
                    value_71 = (int64)&pointer_3[-value_69];
                    if (*((uint32 *)pointer_2 + 6))
                        crc32_5 = (uint8 *)crc32((uint32)crc32_4, value_71, value_69);
                    else
                        crc32_5 = (uint8 *)adler32(crc32_4, value_71, value_69);
                    pointer_2 = pointer_42;
                    pointer_1 = pointer_41;
                    value_6 = value_257;
                    value_4 = value_258;
                    *((uint64 *)pointer_42 + 4) = crc32_5;
                    pointer_1[12] = crc32_5;
                    value_65 = *((uint32 *)pointer_2 + 4);
                    value_70 = value_65 & 4;
                }
                value_7 = value_67;
                if (value_70) {
                    value_223 = swap_bytes32(value_5);
                    if (*((uint32 *)pointer_2 + 6))
                        value_223 = value_5;
                    if (value_223 != *((uint64 *)pointer_2 + 4)) {
                        value_254 = value_4;
                        pointer_1[6] = "incorrect data check";
                        *((uint32 *)pointer_2 + 2) = 16209;
                        value_1 = *((uint32 *)pointer_2 + 2);
                        continue;
                    }
                    value_5 = 0;
                    value_6 = 0;
                    value_254 = value_4;
                } else {
                    value_5 = 0;
                    value_6 = 0;
                    value_254 = value_4;
                }
            } else {
                value_65 = 0;
            }
            *((uint32 *)pointer_2 + 2) = 16207;
        LABEL_386:
            if (!value_65 || !*((uint32 *)pointer_2 + 6))
                goto LABEL_428;
            if ((uint32)value_6 > 0x1F) {
            LABEL_392:
                if ((value_65 & 4) != 0 && value_5 != *((uint32 *)pointer_2 + 10)) {
                    text = "incorrect length check";
                    goto LABEL_395;
                }
                value_5 = 0;
                LOW32(value_6) = 0;
            LABEL_428:
                *((uint32 *)pointer_2 + 2) = 16208;
            LABEL_429:
                inflate_table_6 = 1;
                goto LABEL_430;
            }
            value_9 = (uint32)value_6;
            while (1) {
                value_10 = (uint32)value_7 == 0;
                value_7 = (uint32)(value_7 - 1);
                if (value_10)
                    goto LABEL_414;
                value_224 = *pointer_4;
                value_6 = value_9 + 8;
                ++pointer_4;
                value_5 += value_224 << value_9;
                value_10 = value_9 < 0x18;
                value_9 += 8LL;
                if (!value_10)
                    goto LABEL_392;
            }
        case 16207:
            value_65 = *((uint32 *)pointer_2 + 4);
            goto LABEL_386;
        case 16208:
            goto LABEL_429;
        case 16209:
            inflate_table_6 = -3;
            goto LABEL_430;
        case 16210:
            return 4294967292LL;
        default:
            return 4294967294LL;
        }
    }
}

// Frees a decompression stream.
int64 inflateEnd(uint64 *pointer_1) {
    int64 result, value_2;
    void (*value_1)(uint64, int64);

    result = 4294967294LL;
    if (pointer_1) {
        if (pointer_1[8]) {
            value_1 = (void (*)(uint64, int64))pointer_1[9];
            if (value_1) {
                value_2 = pointer_1[7];
                if (value_2) {
                    if (*(uint64 **)value_2 == pointer_1 && (uint32)(AT(uint32, value_2, 8) - 16180) <= 0x1F) {
                        if (AT(uint64, value_2, 72)) {
                            value_1(pointer_1[10], AT(uint64, value_2, 72));
                            value_2 = pointer_1[7];
                            value_1 = (void (*)(uint64, int64))pointer_1[9];
                        }
                        value_1(pointer_1[10], value_2);
                        result = 0;
                        pointer_1[7] = 0;
                    }
                }
            }
        }
    }
    return result;
}

// ============================================================================
//  Fast Decoding
// ============================================================================

// Fast inner decoding loop.
int64 inflate_fast(uint8 **pointer_1, int arg_1) {
    int value_1, value_11, value_12, value_15, value_20, value_24, value_25, value_30, value_36, value_37, value_55, value_79, value_112,
        value_114;
    int value_138, value_146, value_151, value_154, value_155, value_157;
    uint64 value_2, value_22, value_33, value_62, value_63, value_64, value_65, value_67, value_68, value_70, value_84, value_85, value_86,
        value_87;
    uint64 value_88, value_89, value_90, value_103, value_109, value_139, value_142, value_144;
    uint32 value_3, value_13, value_16, value_17, value_27, value_31, value_32, value_38, value_39, value_42, value_43, value_49, value_50,
        value_52;
    uint32 value_53, value_56, value_57, value_113, value_148, value_152;
    int64 value_4, value_5, value_6, value_7, value_9, value_10, value_14, value_18, value_19, value_23, value_26, value_28, value_29,
        value_34;
    int64 value_35, value_40, value_41, value_44, value_45, value_46, value_47, value_48, value_54, value_58, value_59, value_60, value_61,
        value_66;
    int64 value_74, value_75, value_76, value_77, value_78, value_80, value_81, value_82, value_97, value_98, value_99, value_100,
        value_101, value_102;
    int64 value_104, value_105, value_106, value_107, value_108, value_110, value_111, result, value_141, value_147, value_153, value_156;
    char value_8, value_21;
    bool value_51, value_69, value_71, value_72, value_73, value_91, value_92, value_93, value_94, value_95, value_96, value_115, value_116,
        value_117;
    bool value_118, value_119, value_120, value_121, value_122, value_123, value_124, value_125, value_126, value_127, value_128, value_129,
        value_130, value_131;
    bool value_132, value_133, value_134, value_135, value_136, value_137, value_140, value_143, value_145, value_149, value_150;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11, wide_12, wide_13, wide_14;
    int128 wide_15, wide_16, wide_17, wide_18, wide_19, wide_20, wide_21, wide_22, wide_23, wide_24, wide_25, wide_26, wide_27, wide_28;
    int128 wide_29, wide_30, wide_31, wide_32, wide_33, wide_34;
    uint8 value_83;
    uint8 *pointer_2;
    uint8 *pointer_3;
    uint8 *pointer_4;
    uint8 *pointer_5;
    uint8 *pointer_6;
    uint8 *pointer_7;
    uint8 *pointer_8;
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
    uint8 *pointer_21;
    uint8 *pointer_22;
    uint8 *pointer_23;
    uint8 *pointer_24;
    char *text;
    uint8 *pointer_25;
    uint8 *pointer_26;
    uint8 **pointer_27;
    uint8 *pointer_28;
    uint8 *pointer_29;
    uint8 *pointer_30;
    uint8 *pointer_31;
    uint8 *pointer_32;

    pointer_2 = pointer_1[7];
    value_1 = *((uint32 *)pointer_1 + 8);
    pointer_3 = pointer_1[3];
    pointer_4 = *pointer_1;
    value_2 = *((uint64 *)pointer_2 + 10);
    value_3 = *((uint32 *)pointer_2 + 22);
    pointer_5 = &(*pointer_1)[*((uint32 *)pointer_1 + 2) - 5];
    pointer_6 = &pointer_3[value_1 - 257];
    value_146 = (uint32)pointer_3 + value_1 + ~arg_1;
    value_4 = *((uint64 *)pointer_2 + 13);
    value_147 = *((uint32 *)pointer_2 + 17);
    value_151 = (uint32)pointer_3 + value_1 + ~(uint32)value_147 - arg_1;
    value_153 = (uint32)value_147 & 0xFFFFFF80;
    value_155 = (uint32)pointer_3 - (arg_1 - value_1);
    value_152 = *((uint32 *)pointer_2 + 16);
    value_5 = (uint32) ~(-1 << pointer_2[120]);
    pointer_31 = (uint8 *)*((uint64 *)pointer_2 + 9);
    value_157 = ~(-1 << pointer_2[124]);
    pointer_32 = pointer_31 + 96;
    value_154 = *((uint32 *)pointer_2 + 15);
    value_156 = *((uint64 *)pointer_2 + 14);
    do {
        if (value_3 <= 0xE) {
            value_6 = *pointer_4;
            value_7 = pointer_4[1];
            value_8 = value_3 + 8;
            pointer_4 += 2;
            value_9 = value_6 << value_3;
            value_3 |= 0x10u;
            value_2 += value_9 + (value_7 << value_8);
        }
        value_10 = (uint32)value_5 & (uint32)value_2;
        value_11 = *(uint8 *)(value_4 + 4 * value_10 + 1);
        pointer_7 = (uint8 *)(value_4 + 4 * value_10);
        value_12 = *pointer_7;
        value_2 >>= value_11;
        value_3 -= value_11;
        if ((uint8)value_12) {
            while ((value_12 & 0x10) == 0) {
                if ((value_12 & 0x40) != 0) {
                    value_112 = 16191;
                    if ((value_12 & 0x20) == 0) {
                        text = "invalid literal/length code";
                        goto LABEL_144;
                    }
                LABEL_145:
                    *((uint32 *)pointer_2 + 2) = value_112;
                    goto LABEL_146;
                }
                value_13 = _bzhi_u32(value_2, value_12);
                value_14 = value_4 + 4LL * *((uint16 *)pointer_7 + 1);
                value_15 = *(uint8 *)(value_14 + 4LL * value_13 + 1);
                pointer_7 = (uint8 *)(value_14 + 4LL * value_13);
                value_12 = *pointer_7;
                value_2 >>= value_15;
                value_3 -= value_15;
                if (!(uint8)value_12)
                    goto LABEL_8;
            }
            value_141 = value_5;
            value_16 = *((uint16 *)pointer_7 + 1);
            pointer_29 = pointer_6;
            value_17 = value_12 & 0xF;
            if (value_17) {
                if (value_3 < value_17) {
                    value_18 = *pointer_4++;
                    value_19 = value_18 << value_3;
                    value_3 += 8;
                    value_2 += value_19;
                }
                value_20 = _bzhi_u32(value_2, value_17);
                value_2 >>= value_17;
                value_3 -= value_17;
                value_16 += value_20;
            }
            if (value_3 > 0xE) {
                pointer_30 = pointer_4;
            } else {
                value_21 = value_3 + 8;
                pointer_30 = pointer_4 + 2;
                value_22 = (uint64)*pointer_4 << value_3;
                value_3 |= 0x10u;
                value_2 += value_22 + ((uint64)pointer_4[1] << value_21);
            }
            value_23 = value_157 & (uint32)value_2;
            value_24 = *(uint8 *)(value_156 + 4 * value_23 + 1);
            value_25 = *(uint8 *)(value_156 + 4 * value_23);
            value_26 = value_156 + 4 * value_23;
            value_2 >>= value_24;
            value_27 = value_3 - value_24;
            if ((value_25 & 0x10) == 0) {
                while ((value_25 & 0x40) == 0) {
                    value_28 = (uint32)_bzhi_u32(value_2, value_25);
                    value_29 = value_156 + 4LL * AT(uint16, value_26, 2);
                    value_30 = *(uint8 *)(value_29 + 4 * value_28 + 1);
                    value_25 = *(uint8 *)(value_29 + 4 * value_28);
                    value_26 = value_29 + 4 * value_28;
                    value_2 >>= value_30;
                    value_27 -= value_30;
                    if ((value_25 & 0x10) != 0)
                        goto LABEL_20;
                }
                pointer_4 = pointer_30;
                LOW32(pointer_6) = (uint32)pointer_29;
                value_3 = value_27;
                text = "invalid distance code";
                goto LABEL_144;
            }
        LABEL_20:
            value_31 = value_25 & 0xF;
            pointer_28 = pointer_2;
            pointer_27 = pointer_1;
            pointer_26 = pointer_5;
            if (value_27 >= value_31) {
                value_32 = value_27;
                value_33 = value_2;
            } else {
                value_32 = value_27 + 8;
                value_33 = value_2 + ((uint64)*pointer_30 << value_27);
                if (value_27 + 8 >= value_31) {
                    ++pointer_30;
                } else {
                    value_34 = pointer_30[1];
                    pointer_30 += 2;
                    value_35 = value_34 << value_32;
                    value_32 = value_27 + 16;
                    value_33 += value_35;
                }
            }
            value_36 = AT(uint16, value_26, 2);
            value_37 = _bzhi_u32(value_33, value_31);
            value_2 = value_33 >> value_31;
            value_3 = value_32 - value_31;
            value_38 = value_37 + value_36;
            value_39 = value_37 + value_36 - ((uint32)pointer_3 - value_155);
            if (value_37 + value_36 > (uint32)((uint32)pointer_3 - value_155)) {
                if (value_39 > value_152 && *((uint32 *)pointer_28 + 1786)) {
                    pointer_2 = pointer_28;
                    pointer_1 = pointer_27;
                    LOW32(pointer_5) = (uint32)pointer_26;
                    pointer_4 = pointer_30;
                    LOW32(pointer_6) = (uint32)pointer_29;
                    text = "invalid distance too far back";
                LABEL_144:
                    value_112 = 16209;
                    pointer_1[6] = (uint8 *)text;
                    goto LABEL_145;
                }
                if ((uint32)value_147) {
                    value_40 = (uint32)value_147 - value_39;
                    if ((uint32)value_147 < value_39) {
                        value_41 = (uint32)value_147 + value_154 - value_39;
                        value_42 = value_39 - value_147;
                        pointer_8 = &pointer_31[value_41];
                        value_43 = value_16 - value_42;
                        if (value_16 > value_42) {
                            value_138 = value_37 + value_36;
                            value_44 = (uint32)(value_36 + value_151 + value_37 - (uint32)pointer_3);
                            if ((uint32)value_44 >= 0x3F && (uint64)(pointer_3 - pointer_31 - value_41) >= 0x40) {
                                value_104 = value_44 + 1;
                                pointer_23 = &pointer_31[value_41 + 32];
                                pointer_1 = pointer_27;
                                pointer_5 = pointer_26;
                                value_105 = 0;
                                value_106 = value_104 & 0x1FFFFFFC0LL;
                                pointer_9 = &pointer_3[value_104 & 0x1FFFFFFC0LL];
                                value_42 -= value_104 & 0xFFFFFFC0;
                                pointer_8 += value_104 & 0x1FFFFFFC0LL;
                                do {
                                    wide_18 = *(uint128 *)&pointer_23[value_105 - 16];
                                    wide_20 = *(uint128 *)&pointer_23[value_105 + 16];
                                    wide_19 = *(uint128 *)&pointer_23[value_105];
                                    *(uint128 *)&pointer_3[value_105] = *(uint128 *)&pointer_23[value_105 - 32];
                                    *(uint128 *)&pointer_3[value_105 + 16] = wide_18;
                                    *(uint128 *)&pointer_3[value_105 + 32] = wide_19;
                                    *(uint128 *)&pointer_3[value_105 + 48] = wide_20;
                                    value_105 += 64;
                                } while (value_106 != value_105);
                                if (value_104 == value_106) {
                                    value_48 = value_106 - 1;
                                    value_49 = value_147;
                                    value_50 = value_43;
                                    value_51 = value_43 <= (uint32)value_147;
                                    value_52 = value_43 - value_147;
                                    if (!value_51)
                                        goto LABEL_37;
                                    goto LABEL_125;
                                }
                                value_45 = value_104 & 0x1FFFFFFC0LL;
                            } else {
                                pointer_1 = pointer_27;
                                pointer_5 = pointer_26;
                                value_45 = 0;
                                pointer_9 = pointer_3;
                            }
                            value_46 = 0;
                            value_47 = 0;
                            do {
                                --value_47;
                                pointer_9[value_46] = pointer_8[value_46];
                                ++value_46;
                            } while (value_42 != (uint32)value_46);
                            pointer_9 -= value_47;
                            value_48 = ~value_47 + value_45;
                            value_49 = value_147;
                            value_50 = value_43;
                            value_51 = value_43 <= (uint32)value_147;
                            value_52 = value_43 - value_147;
                            if (!value_51) {
                            LABEL_37:
                                if (value_49 >= 0x80) {
                                    if ((uint64)(pointer_3 - pointer_31 + value_48 + 1) >= 0x80) {
                                        pointer_3 = &pointer_9[value_153];
                                        value_110 = 0;
                                        do {
                                            wide_28 = *(uint128 *)&pointer_31[value_110 + 16];
                                            wide_30 = *(uint128 *)&pointer_32[value_110 - 48];
                                            wide_29 = *(uint128 *)&pointer_32[value_110 - 64];
                                            wide_32 = *(uint128 *)&pointer_32[value_110 - 16];
                                            wide_31 = *(uint128 *)&pointer_32[value_110 - 32];
                                            wide_34 = *(uint128 *)&pointer_32[value_110 + 16];
                                            wide_33 = *(uint128 *)&pointer_32[value_110];
                                            *(uint128 *)&pointer_9[value_110] = *(uint128 *)&pointer_31[value_110];
                                            *(uint128 *)&pointer_9[value_110 + 16] = wide_28;
                                            *(uint128 *)&pointer_9[value_110 + 32] = wide_29;
                                            *(uint128 *)&pointer_9[value_110 + 48] = wide_30;
                                            *(uint128 *)&pointer_9[value_110 + 64] = wide_31;
                                            *(uint128 *)&pointer_9[value_110 + 80] = wide_32;
                                            *(uint128 *)&pointer_9[value_110 + 96] = wide_33;
                                            *(uint128 *)&pointer_9[value_110 + 112] = wide_34;
                                            value_110 += 128;
                                        } while (value_153 != value_110);
                                        value_53 = value_147 - value_153;
                                        pointer_10 = &pointer_31[value_153];
                                        if (value_153 == value_147)
                                            goto LABEL_139;
                                    } else {
                                        pointer_3 = pointer_9;
                                        value_53 = value_147;
                                        pointer_10 = pointer_31;
                                    }
                                } else {
                                    value_53 = value_49;
                                    pointer_10 = pointer_31;
                                    pointer_3 = pointer_9;
                                }
                                value_111 = 0;
                                do {
                                    pointer_3[value_111] = pointer_10[value_111];
                                    ++value_111;
                                } while (value_53 != (uint32)value_111);
                                pointer_3 += value_111;
                            LABEL_139:
                                pointer_8 = &pointer_3[-value_138];
                            LABEL_86:
                                if (value_52 < 3) {
                                    pointer_21 = pointer_3;
                                    pointer_20 = pointer_8;
                                    pointer_4 = pointer_30;
                                    if (!value_52) {
                                    LABEL_96:
                                        pointer_3 = pointer_21;
                                        goto LABEL_97;
                                    }
                                LABEL_93:
                                    *pointer_21 = *pointer_20;
                                    if (value_52 == 2) {
                                        pointer_21[1] = pointer_20[1];
                                        pointer_21 += 2;
                                    } else {
                                        ++pointer_21;
                                    }
                                    goto LABEL_96;
                                }
                                if (value_52 - 3 < 0x5D)
                                    goto LABEL_88;
                                value_84 = 3 * ((value_52 - 3) / 3uLL);
                                value_85 = (uint64)&pointer_3[value_84 + 2];
                                value_86 = (uint64)&pointer_3[value_84 + 1];
                                value_87 = (uint64)&pointer_3[value_84 + 3];
                                value_88 = (uint64)&pointer_8[value_84 + 1];
                                value_89 = (uint64)&pointer_8[value_84 + 2];
                                value_90 = (uint64)&pointer_8[value_84 + 3];
                                value_140 = (uint64)pointer_3 < value_85;
                                value_134 = (uint64)pointer_3 < value_88;
                                value_133 = (uint64)pointer_3 < value_89;
                                value_149 = (uint64)pointer_3 < value_90;
                                value_130 = (uint64)(pointer_3 + 1) < value_87;
                                value_129 = (uint64)(pointer_3 + 2) < value_85;
                                value_127 = (uint64)(pointer_3 + 1) < value_88;
                                value_126 = (uint64)pointer_8 < value_85;
                                value_124 = (uint64)(pointer_3 + 1) < value_89;
                                value_122 = (uint64)(pointer_8 + 1) < value_85;
                                value_120 = (uint64)(pointer_3 + 1) < value_90;
                                value_118 = (uint64)(pointer_8 + 2) < value_85;
                                value_91 = (uint64)(pointer_3 + 2) < value_88;
                                value_116 = (uint64)pointer_8 < value_87;
                                value_92 = (uint64)(pointer_3 + 2) < value_89;
                                value_93 = (uint64)(pointer_8 + 1) < value_87;
                                value_94 = (uint64)(pointer_3 + 2) < value_90;
                                value_95 = (uint64)(pointer_8 + 2) < value_87;
                                if ((uint64)(pointer_3 + 1) < value_86 && value_140 ||
                                    (uint64)(pointer_3 + 2) < value_86 && (uint64)pointer_3 < value_87) {
                                    pointer_1 = pointer_27;
                                    pointer_5 = pointer_26;
                                    pointer_20 = pointer_8;
                                    pointer_21 = pointer_3;
                                } else {
                                    value_96 = value_92;
                                    pointer_1 = pointer_27;
                                    pointer_5 = pointer_26;
                                    if ((uint64)pointer_8 < value_86 && value_134 || (uint64)(pointer_8 + 1) < value_86 && value_133 ||
                                        (uint64)(pointer_8 + 2) < value_86 && value_149 || value_129 && value_130 ||
                                        value_126 && value_127 || value_122 && value_124 || value_118 && value_120 ||
                                        value_116 && value_91 || value_93 && value_96 || value_95 && value_94) {
                                    LABEL_88:
                                        pointer_20 = pointer_8;
                                        pointer_21 = pointer_3;
                                        goto LABEL_89;
                                    }
                                    value_97 = 0;
                                    value_98 = (value_52 - 3) / 3 + 1;
                                    value_99 = (uint32)value_98 & 0xFFFFFFE0;
                                    pointer_20 = &pointer_8[3 * value_99];
                                    value_52 -= 3 * value_99;
                                    pointer_21 = &pointer_3[3 * value_99];
                                    value_100 = value_99;
                                    do {
                                        wide_7 = *(uint128 *)&pointer_8[value_97 + 16];
                                        wide_6 = *(uint128 *)&pointer_8[value_97];
                                        wide_9 = *(uint128 *)&pointer_8[value_97 + 48];
                                        wide_8 = *(uint128 *)&pointer_8[value_97 + 32];
                                        wide_10 = *(uint128 *)&pointer_8[value_97 + 80];
                                        *(uint128 *)&pointer_3[value_97 + 64] = *(uint128 *)&pointer_8[value_97 + 64];
                                        *(uint128 *)&pointer_3[value_97 + 80] = wide_10;
                                        *(uint128 *)&pointer_3[value_97 + 32] = wide_8;
                                        *(uint128 *)&pointer_3[value_97 + 48] = wide_9;
                                        *(uint128 *)&pointer_3[value_97] = wide_6;
                                        *(uint128 *)&pointer_3[value_97 + 16] = wide_7;
                                        value_97 += 96;
                                        value_100 -= 32;
                                    } while (value_100);
                                    if (value_99 == value_98) {
                                    LABEL_90:
                                        pointer_4 = pointer_30;
                                        if (!value_52)
                                            goto LABEL_96;
                                        goto LABEL_93;
                                    }
                                }
                                do {
                                LABEL_89:
                                    value_52 -= 3;
                                    *pointer_21 = *pointer_20;
                                    pointer_21[1] = pointer_20[1];
                                    value_83 = pointer_20[2];
                                    pointer_20 += 3;
                                    pointer_21[2] = value_83;
                                    pointer_21 += 3;
                                } while (value_52 > 2);
                                goto LABEL_90;
                            }
                        LABEL_125:
                            pointer_8 = pointer_31;
                            pointer_3 = pointer_9;
                            value_52 = value_50;
                            goto LABEL_86;
                        }
                    LABEL_85:
                        pointer_1 = pointer_27;
                        pointer_5 = pointer_26;
                        value_52 = value_16;
                        goto LABEL_86;
                    }
                    pointer_8 = &pointer_31[value_40];
                    value_52 = value_16 - value_39;
                    if (value_16 <= value_39)
                        goto LABEL_85;
                    value_79 = value_37 + value_36;
                    value_82 = (uint32)(value_36 + value_146 + value_37 - (uint32)pointer_3);
                    if ((uint32)value_82 >= 0x7F && (uint64)(pointer_3 - &pointer_31[value_40]) >= 0x80) {
                        pointer_24 = &pointer_32[value_40];
                        value_107 = value_82 + 1;
                        pointer_1 = pointer_27;
                        pointer_5 = pointer_26;
                        value_108 = 0;
                        value_109 = value_107 & 0xFFFFFFFFFFFFFF80LL;
                        pointer_19 = &pointer_3[value_107 & 0xFFFFFFFFFFFFFF80LL];
                        value_39 -= value_107 & 0xFFFFFF80;
                        pointer_8 += value_107 & 0xFFFFFFFFFFFFFF80LL;
                        do {
                            wide_21 = *(uint128 *)&pointer_24[value_108 - 80];
                            wide_23 = *(uint128 *)&pointer_24[value_108 - 48];
                            wide_22 = *(uint128 *)&pointer_24[value_108 - 64];
                            wide_25 = *(uint128 *)&pointer_24[value_108 - 16];
                            wide_24 = *(uint128 *)&pointer_24[value_108 - 32];
                            wide_27 = *(uint128 *)&pointer_24[value_108 + 16];
                            wide_26 = *(uint128 *)&pointer_24[value_108];
                            *(uint128 *)&pointer_3[value_108] = *(uint128 *)&pointer_24[value_108 - 96];
                            *(uint128 *)&pointer_3[value_108 + 16] = wide_21;
                            *(uint128 *)&pointer_3[value_108 + 32] = wide_22;
                            *(uint128 *)&pointer_3[value_108 + 48] = wide_23;
                            *(uint128 *)&pointer_3[value_108 + 64] = wide_24;
                            *(uint128 *)&pointer_3[value_108 + 80] = wide_25;
                            *(uint128 *)&pointer_3[value_108 + 96] = wide_26;
                            *(uint128 *)&pointer_3[value_108 + 112] = wide_27;
                            value_108 += 128;
                        } while (value_109 != value_108);
                        if (value_107 == value_109)
                            goto LABEL_84;
                    } else {
                        pointer_1 = pointer_27;
                        pointer_5 = pointer_26;
                        pointer_19 = pointer_3;
                    }
                    value_81 = 0;
                    do {
                        pointer_19[value_81] = pointer_8[value_81];
                        ++value_81;
                    } while (value_39 != (uint32)value_81);
                } else {
                    value_78 = value_154 - value_39;
                    pointer_8 = &pointer_31[value_78];
                    value_52 = value_16 - value_39;
                    if (value_16 <= value_39)
                        goto LABEL_85;
                    value_79 = value_37 + value_36;
                    value_80 = (uint32)(value_36 + value_146 + value_37 - (uint32)pointer_3);
                    if ((uint32)value_80 >= 0x7F && (uint64)(pointer_3 - &pointer_31[value_78]) >= 0x80) {
                        pointer_22 = &pointer_32[value_78];
                        value_101 = value_80 + 1;
                        pointer_1 = pointer_27;
                        pointer_5 = pointer_26;
                        value_102 = 0;
                        value_103 = value_101 & 0xFFFFFFFFFFFFFF80LL;
                        pointer_19 = &pointer_3[value_101 & 0xFFFFFFFFFFFFFF80LL];
                        value_39 -= value_101 & 0xFFFFFF80;
                        pointer_8 += value_101 & 0xFFFFFFFFFFFFFF80LL;
                        do {
                            wide_11 = *(uint128 *)&pointer_22[value_102 - 80];
                            wide_13 = *(uint128 *)&pointer_22[value_102 - 48];
                            wide_12 = *(uint128 *)&pointer_22[value_102 - 64];
                            wide_15 = *(uint128 *)&pointer_22[value_102 - 16];
                            wide_14 = *(uint128 *)&pointer_22[value_102 - 32];
                            wide_17 = *(uint128 *)&pointer_22[value_102 + 16];
                            wide_16 = *(uint128 *)&pointer_22[value_102];
                            *(uint128 *)&pointer_3[value_102] = *(uint128 *)&pointer_22[value_102 - 96];
                            *(uint128 *)&pointer_3[value_102 + 16] = wide_11;
                            *(uint128 *)&pointer_3[value_102 + 32] = wide_12;
                            *(uint128 *)&pointer_3[value_102 + 48] = wide_13;
                            *(uint128 *)&pointer_3[value_102 + 64] = wide_14;
                            *(uint128 *)&pointer_3[value_102 + 80] = wide_15;
                            *(uint128 *)&pointer_3[value_102 + 96] = wide_16;
                            *(uint128 *)&pointer_3[value_102 + 112] = wide_17;
                            value_102 += 128;
                        } while (value_103 != value_102);
                        if (value_101 == value_103)
                            goto LABEL_84;
                    } else {
                        pointer_1 = pointer_27;
                        pointer_5 = pointer_26;
                        pointer_19 = pointer_3;
                    }
                    value_81 = 0;
                    do {
                        pointer_19[value_81] = pointer_8[value_81];
                        ++value_81;
                    } while (value_39 != (uint32)value_81);
                }
                pointer_19 += value_81;
            LABEL_84:
                pointer_3 = pointer_19;
                pointer_8 = &pointer_19[-value_79];
                goto LABEL_86;
            }
            value_54 = value_38;
            value_55 = -3;
            value_56 = 2 - value_16;
            pointer_11 = &pointer_3[-value_38];
            if (2 - value_16 >= 0xFFFFFFFE)
                value_55 = 2 - value_16;
            value_57 = value_16 + value_55;
            if (value_57 < 0xBD)
                goto LABEL_42;
            value_148 = value_57;
            pointer_16 = pointer_3 + 1;
            pointer_17 = pointer_3 + 2;
            value_61 = -value_54;
            if (value_56 < 0xFFFFFFFE)
                value_56 = -3;
            value_62 = 3 * ((value_16 + value_56) / 3uLL);
            value_63 = (uint64)&pointer_3[value_62 + 2];
            value_64 = (uint64)&pointer_3[value_62 + 1];
            value_65 = (uint64)&pointer_3[value_62 + 3];
            value_66 = value_62 - value_54;
            value_135 = (uint64)pointer_3 < value_63;
            value_142 = (uint64)&pointer_3[value_66 + 2];
            value_144 = (uint64)&pointer_3[value_66 + 1];
            value_150 = (uint64)pointer_16 < value_64;
            value_139 = (uint64)&pointer_3[-value_54 + 2];
            value_67 = (uint64)&pointer_3[value_66 + 3];
            value_68 = (uint64)&pointer_3[value_61 + 1];
            value_132 = (uint64)pointer_3 < value_144;
            value_131 = (uint64)pointer_3 < value_142;
            value_128 = (uint64)pointer_3 < value_67;
            value_125 = (uint64)pointer_16 < value_65;
            value_123 = (uint64)pointer_17 < value_63;
            value_121 = (uint64)pointer_16 < value_144;
            value_119 = (uint64)pointer_11 < value_63;
            value_117 = (uint64)pointer_16 < value_142;
            value_115 = value_68 < value_63;
            value_69 = (uint64)pointer_16 < value_67;
            value_70 = (uint64)&pointer_3[value_61 + 2];
            value_137 = value_70 < value_63;
            value_145 = (uint64)pointer_17 < value_144;
            value_136 = (uint64)pointer_11 < value_65;
            value_143 = (uint64)pointer_17 < value_142;
            value_71 = value_68 < value_65;
            value_72 = (uint64)pointer_17 < value_67;
            value_73 = value_70 < value_65;
            if (value_150 && value_135 || (uint64)pointer_17 < value_64 && (uint64)pointer_3 < value_65) {
            LABEL_42:
                pointer_1 = pointer_27;
            } else {
                pointer_1 = pointer_27;
                pointer_5 = pointer_26;
                if ((uint64)pointer_11 < value_64 && value_132 || value_68 < value_64 && value_131 || value_139 < value_64 && value_128 ||
                    value_123 && value_125 || value_119 && value_121 || value_115 && value_117 || value_137 && value_69 ||
                    value_136 && value_145 || value_71 && value_143 || value_73 && value_72) {
                LABEL_44:
                    value_58 = 0;
                    do {
                        value_16 -= 3;
                        pointer_3[value_58] = pointer_11[value_58];
                        pointer_3[value_58 + 1] = pointer_11[value_58 + 1];
                        pointer_3[value_58 + 2] = pointer_11[value_58 + 2];
                        value_58 += 3;
                    } while (value_16 > 2);
                    value_59 = (int64)&pointer_3[value_58 - 3];
                    pointer_12 = &pointer_3[value_58];
                    pointer_13 = &pointer_11[value_58];
                    value_60 = (int64)&pointer_11[value_58 - 3];
                    pointer_14 = pointer_12;
                    pointer_4 = pointer_30;
                    if (!value_16)
                        goto LABEL_67;
                    goto LABEL_47;
                }
                pointer_18 = pointer_3;
                value_74 = value_148 / 3 + 1;
                value_75 = (uint32)value_74 & 0xFFFFFFE0;
                value_76 = 3 * value_75;
                value_16 -= 3 * value_75;
                pointer_14 = &pointer_3[3 * value_75];
                pointer_13 = &pointer_11[3 * value_75];
                value_77 = value_75;
                do {
                    wide_2 = *(uint128 *)&pointer_18[value_61 + 16];
                    wide_1 = *(uint128 *)&pointer_18[value_61];
                    wide_4 = *(uint128 *)&pointer_18[value_61 + 48];
                    wide_3 = *(uint128 *)&pointer_18[value_61 + 32];
                    wide_5 = *(uint128 *)&pointer_18[value_61 + 80];
                    *((uint128 *)pointer_18 + 4) = *(uint128 *)&pointer_18[value_61 + 64];
                    *((uint128 *)pointer_18 + 5) = wide_5;
                    *((uint128 *)pointer_18 + 2) = wide_3;
                    *((uint128 *)pointer_18 + 3) = wide_4;
                    *(uint128 *)pointer_18 = wide_1;
                    *((uint128 *)pointer_18 + 1) = wide_2;
                    pointer_18 += 96;
                    value_77 -= 32;
                } while (value_77);
                if (value_75 == value_74) {
                    pointer_5 = pointer_26;
                    value_59 = (int64)&pointer_3[value_76 - 3];
                    value_60 = (int64)&pointer_11[value_76 - 3];
                    pointer_1 = pointer_27;
                    pointer_4 = pointer_30;
                    if (!value_16) {
                    LABEL_67:
                        pointer_3 = pointer_14;
                        goto LABEL_97;
                    }
                LABEL_47:
                    *pointer_14 = *pointer_13;
                    if (value_16 == 2) {
                        AT(uint8, value_59, 4) = AT(uint8, value_60, 4);
                        pointer_15 = (uint8 *)(value_59 + 5);
                    } else {
                        pointer_15 = (uint8 *)(value_59 + 4);
                    }
                    pointer_3 = pointer_15;
                LABEL_97:
                    pointer_2 = pointer_28;
                    pointer_6 = pointer_29;
                    value_5 = value_141;
                    if (pointer_4 >= pointer_5)
                        break;
                    continue;
                }
                pointer_3 += 3 * value_75;
                pointer_11 += 3 * value_75;
                pointer_1 = pointer_27;
            }
            pointer_5 = pointer_26;
            goto LABEL_44;
        }
    LABEL_8:
        *pointer_3++ = pointer_7[2];
        if (pointer_4 >= pointer_5)
            break;
    } while (pointer_3 < pointer_6);
LABEL_146:
    value_113 = value_3;
    value_114 = value_3 & 7;
    pointer_25 = &pointer_4[-(value_113 >> 3)];
    result = (uint32)_bzhi_u32(value_2, value_114);
    *pointer_1 = pointer_25;
    pointer_1[3] = pointer_3;
    *((uint32 *)pointer_1 + 2) = (uint32)pointer_5 - (uint32)pointer_25 + 5;
    *((uint32 *)pointer_1 + 8) = (uint32)pointer_6 - (uint32)pointer_3 + 257;
    *((uint64 *)pointer_2 + 10) = result;
    *((uint32 *)pointer_2 + 22) = value_114;
    return result;
}

// Builds Huffman decoding tables.
int64 inflate_table(int arg_1, int64 arg_2, uint32 arg_3, int64 *pointer_1, uint32 *pointer_2, int64 arg_4) {
    int64 value_1, value_2, value_6, result, value_23, value_25, i, value_26, value_27, value_31, value_32, value_39, value_53, value_59;
    int64 value_60, value_61, value_62, value_63, value_68, value_69;
    uint16 value_3, value_33;
    uint32 value_4, value_5, value_8, value_9, value_10, value_11, value_12, value_13, value_14, value_15, value_16, value_17, value_18,
        value_19;
    uint32 value_20, value_21, value_28, value_30, value_35, value_41, value_42, value_43, value_44, value_46, value_50, value_54, value_57;
    char value_7, value_29, value_34, value_36;
    int value_22, value_37, value_38, value_45, value_47, value_49, value_55, value_56;
    int16 value_24, value_64, value_65, value_66, value_67;
    bool value_40, value_48, value_51, value_52;
    Vec256 vector_1;
    uint64 value_58;
    void *pointer_3;
    uint32 *pointer_4;
    uint32 *pointer_5;
    uint16 *pointer_6;
    uint8 *pointer_7;
    uint16 buffer_1[12];
    int64 *pointer_8;

    memset(&vector_1, 0, sizeof(vector_1));
    if (arg_3) {
        value_1 = 0;
        do {
            value_2 = *(uint16 *)(arg_2 + 2 * value_1++);
            ++*((uint16 *)vector_1.m256_f32 + value_2);
        } while (arg_3 != value_1);
        value_3 = HIGH16(vector_1.m256_f32[7]);
        value_4 = *pointer_2;
        value_5 = 15;
        if (HIGH16(vector_1.m256_f32[7]))
            goto LABEL_33;
        if (LOW16(vector_1.m256_f32[7]))
            goto LABEL_6;
    } else {
        value_4 = *pointer_2;
        if (LOW16(vector_1.m256_f32[7])) {
        LABEL_6:
            value_5 = 14;
        LABEL_32:
            value_3 = 0;
        LABEL_33:
            value_6 = 1;
            if (value_4 >= value_5)
                value_4 = value_5;
            while (!*((uint16 *)vector_1.m256_f32 + value_6)) {
                if (value_5 == ++value_6) {
                    value_7 = 1;
                    LOW32(value_6) = value_5;
                    goto LABEL_39;
                }
            }
            value_7 = 1;
            goto LABEL_39;
        }
    }
    if (HIGH16(vector_1.m256_f32[6])) {
        value_5 = 13;
        goto LABEL_32;
    }
    if (LOW16(vector_1.m256_f32[6])) {
        value_5 = 12;
        goto LABEL_32;
    }
    if (HIGH16(vector_1.m256_f32[5])) {
        value_5 = 11;
        goto LABEL_32;
    }
    if (LOW16(vector_1.m256_f32[5])) {
        value_5 = 10;
        goto LABEL_32;
    }
    if (HIGH16(vector_1.m256_f32[4])) {
        value_5 = 9;
        goto LABEL_32;
    }
    if (LOW16(vector_1.m256_f32[4])) {
        value_5 = 8;
        goto LABEL_32;
    }
    if (HIGH16(vector_1.m256_f32[3])) {
        value_5 = 7;
        goto LABEL_32;
    }
    if (LOW16(vector_1.m256_f32[3])) {
        value_5 = 6;
        goto LABEL_32;
    }
    if (HIGH16(vector_1.m256_f32[2])) {
        value_5 = 5;
        goto LABEL_32;
    }
    if (LOW16(vector_1.m256_f32[2])) {
        value_5 = 4;
        goto LABEL_32;
    }
    if (HIGH16(vector_1.m256_f32[1])) {
        value_5 = 3;
        goto LABEL_32;
    }
    if (LOW16(vector_1.m256_f32[1])) {
        value_5 = 2;
        goto LABEL_32;
    }
    if (!HIGH16(vector_1.m256_f32[0])) {
        pointer_4 = (uint32 *)*pointer_1;
        value_4 = 1;
        *pointer_1 += 4;
        *pointer_4 = 320;
        pointer_5 = (uint32 *)*pointer_1;
        *pointer_1 += 4;
        *pointer_5 = 320;
    LABEL_107:
        result = 0;
        *pointer_2 = value_4;
        return result;
    }
    value_5 = 1;
    LOW32(value_6) = 1;
    value_7 = 0;
    value_3 = 0;
    value_4 = value_4 != 0;
LABEL_39:
    result = 0xFFFFFFFFLL;
    if (value_4 <= (uint32)value_6)
        value_4 = value_6;
    if (HIGH16(vector_1.m256_f32[0]) > 2u)
        return result;
    value_8 = LOW16(vector_1.m256_f32[1]) + 2 * HIGH16(vector_1.m256_f32[0]);
    if (value_8 > 4)
        return result;
    value_68 = arg_4;
    pointer_8 = pointer_1;
    value_9 = HIGH16(vector_1.m256_f32[1]) + 2 * value_8;
    if (value_9 > 8)
        return result;
    value_10 = LOW16(vector_1.m256_f32[2]) + 2 * value_9;
    if (value_10 > 0x10)
        return result;
    value_61 = LOW16(vector_1.m256_f32[2]);
    value_11 = HIGH16(vector_1.m256_f32[2]) + 2 * value_10;
    if (value_11 > 0x20)
        return result;
    value_12 = LOW16(vector_1.m256_f32[3]) + 2 * value_11;
    if (value_12 > 0x40)
        return result;
    value_60 = LOW16(vector_1.m256_f32[3]);
    value_13 = HIGH16(vector_1.m256_f32[3]) + 2 * value_12;
    if (value_13 > 0x80)
        return result;
    value_14 = LOW16(vector_1.m256_f32[4]) + 2 * value_13;
    if (value_14 > 0x100)
        return result;
    value_15 = HIGH16(vector_1.m256_f32[4]) + 2 * value_14;
    value_63 = HIGH16(vector_1.m256_f32[4]);
    if (value_15 > 0x200)
        return result;
    value_16 = LOW16(vector_1.m256_f32[5]) + 2 * value_15;
    if (value_16 > 0x400)
        return result;
    value_62 = LOW16(vector_1.m256_f32[5]);
    value_17 = HIGH16(vector_1.m256_f32[5]) + 2 * value_16;
    pointer_7 = (uint8 *)HIGH16(vector_1.m256_f32[5]);
    if (value_17 > 0x800)
        return result;
    value_18 = LOW16(vector_1.m256_f32[6]) + 2 * value_17;
    if (value_18 > 0x1000)
        return result;
    value_59 = LOW16(vector_1.m256_f32[6]);
    value_19 = HIGH16(vector_1.m256_f32[6]) + 2 * value_18;
    value_58 = HIGH16(vector_1.m256_f32[6]);
    if (value_19 > 0x2000)
        return result;
    value_20 = LOW16(vector_1.m256_f32[7]) + 2 * value_19;
    value_69 = LOW16(vector_1.m256_f32[7]);
    if (value_20 > 0x4000)
        return result;
    value_21 = value_3 + 2 * value_20;
    if (value_21 > 0x8000 || value_21 != 0x8000 && (uint8)value_7 | (arg_1 == 0))
        return result;
    value_22 = HIGH16(vector_1.m256_f32[0]) + LOW16(vector_1.m256_f32[1]);
    buffer_1[1] = 0;
    buffer_1[2] = HIGH16(vector_1.m256_f32[0]);
    value_23 = value_68;
    buffer_1[3] = HIGH16(vector_1.m256_f32[0]) + LOW16(vector_1.m256_f32[1]);
    buffer_1[4] = value_22 + HIGH16(vector_1.m256_f32[1]);
    value_61 = value_22 + HIGH16(vector_1.m256_f32[1]) + (uint32)value_61;
    buffer_1[5] = value_61;
    value_60 = (uint32)value_61 + HIGH16(vector_1.m256_f32[2]) + (uint32)value_60;
    buffer_1[6] = value_61 + HIGH16(vector_1.m256_f32[2]);
    value_56 = value_60 + HIGH16(vector_1.m256_f32[3]);
    buffer_1[7] = value_60;
    value_55 = value_56 + LOW16(vector_1.m256_f32[4]);
    value_24 = value_55 + value_63;
    buffer_1[8] = value_60 + HIGH16(vector_1.m256_f32[3]);
    value_63 = (uint32)(value_55 + value_63);
    buffer_1[9] = value_56 + LOW16(vector_1.m256_f32[4]);
    buffer_1[10] = value_63;
    buffer_1[11] = value_24 + value_62;
    value_64 = value_24 + value_62 + (uint16)pointer_7;
    value_65 = value_64 + value_59;
    value_66 = value_64 + value_59 + value_58;
    value_67 = value_66 + value_69;
    if (arg_3) {
        value_25 = arg_3;
        for (i = 0; i != value_25; ++i) {
            value_26 = *(uint16 *)(arg_2 + 2 * i);
            if (*(uint16 *)(arg_2 + 2 * i)) {
                value_27 = (uint16)buffer_1[value_26];
                buffer_1[value_26] = value_27 + 1;
                *(uint16 *)(value_23 + 2 * value_27) = i;
            }
        }
    }
    if (arg_1 == 2) {
        result = 1;
        if (value_4 > 9)
            return result;
        pointer_3 = &zlib_data_349bff0;
        value_57 = 0;
        pointer_7 = &zlib_data_349bff0;
        LOW8(pointer_3) = 1;
        pointer_6 = &zlib_data_349bfb0;
        value_58 = (uint64)pointer_3;
    } else {
        if (arg_1 == 1) {
            result = 1;
            if (value_4 > 9)
                return result;
            LOW8(result) = 1;
            value_57 = 257;
            value_59 = result;
            pointer_7 = &zlib_data_349bf70;
            pointer_6 = &zlib_data_349bf30;
            value_58 = 0;
            goto LABEL_74;
        }
        if (arg_1)
            value_57 = 0;
        else
            value_57 = 20;
        value_58 = 0;
        pointer_6 = 0;
        pointer_7 = 0;
    }
    value_59 = 0;
LABEL_74:
    value_28 = 0;
    value_29 = value_4;
    value_30 = 0;
    value_54 = 0;
    LOW32(value_60) = -1;
    LOW32(value_62) = 1 << value_4;
    value_31 = *pointer_8;
    LOW32(value_63) = _bzhi_u32(-1, value_4);
    while (2) {
        value_32 = value_68;
        LOW32(value_61) = 1 << value_29;
        while (1) {
            value_33 = *(uint16 *)(value_32 + 2LL * value_28);
            if ((uint32)value_33 + 1 >= value_57) {
                value_35 = value_33 - value_57;
                if (value_33 >= value_57) {
                    value_33 = pointer_6[value_35];
                    value_34 = pointer_7[2 * value_35];
                } else {
                    value_34 = 96;
                    value_33 = 0;
                }
            } else {
                value_34 = 0;
            }
            value_36 = value_6 - value_54;
            value_37 = value_61;
            value_38 = -1 << (value_6 - value_54);
            do {
                value_39 = value_38 + (value_30 >> value_54) + value_37;
                value_40 = value_38 + value_37 == 0;
                value_37 += value_38;
                *(uint8 *)(value_31 + 4 * value_39) = value_34;
                *(uint8 *)(value_31 + 4 * value_39 + 1) = value_36;
                *(uint16 *)(value_31 + 4 * value_39 + 2) = value_33;
            } while (!value_40);
            value_41 = 1 << (value_6 - 1);
            do {
                value_42 = value_41;
                value_41 >>= 1;
            } while ((value_30 & value_42) != 0);
            value_30 = value_42 + (value_30 & (value_42 - 1));
            value_32 = value_68;
            if (!value_42)
                value_30 = 0;
            ++value_28;
            value_40 = (*((uint16 *)vector_1.m256_f32 + (uint32)value_6))-- == 1;
            if (value_40) {
                if ((uint32)value_6 == value_5) {
                    if (value_30) {
                        *(uint8 *)(value_31 + 4LL * value_30) = 64;
                        *(uint8 *)(value_31 + 4LL * value_30 + 1) = value_36;
                        *(uint16 *)(value_31 + 4LL * value_30 + 2) = 0;
                    }
                    *pointer_8 += 4LL * (uint32)value_62;
                    goto LABEL_107;
                }
                LOW32(value_6) = *(uint16 *)(arg_2 + 2LL * *(uint16 *)(value_32 + 2LL * value_28));
            }
            if ((uint32)value_6 > value_4) {
                value_43 = value_63 & value_30;
                if (((uint32)value_63 & value_30) != (uint32)value_60)
                    break;
            }
        }
        value_44 = value_54;
        if (!value_54)
            value_44 = value_4;
        value_54 = value_44;
        value_29 = value_6 - value_44;
        value_45 = 1 << (value_6 - value_44);
        if ((uint32)value_6 < value_5) {
            value_29 = value_5 - value_54;
            value_46 = value_6;
            while (1) {
                value_47 = *((uint16 *)vector_1.m256_f32 + value_46);
                value_48 = value_45 <= value_47;
                value_49 = value_45 - value_47;
                if (value_48)
                    break;
                value_45 = 2 * value_49;
                if (++value_46 >= value_5)
                    goto LABEL_100;
            }
            value_29 = value_46 - value_54;
        LABEL_100:
            value_45 = 1 << value_29;
        }
        value_50 = value_45 + value_62;
        result = 1;
        LOW32(value_62) = value_50;
        value_51 = value_50 >= 0x355;
        value_52 = value_50 >= 0x251;
        if ((value_51 & (uint8)value_59) == 0 && ((uint8)value_58 & value_52) == 0) {
            LOW32(value_60) = value_63 & value_30;
            value_31 += 4LL * (uint32)value_61;
            value_53 = *pointer_8;
            *(uint8 *)(value_53 + 4LL * value_43) = value_29;
            *(uint8 *)(value_53 + 4LL * value_43 + 1) = value_4;
            *(uint16 *)(value_53 + 4LL * value_43 + 2) = (uint32)(value_31 - value_53) >> 2;
            continue;
        }
        return result;
    }
}

// Selects the fixed Huffman tables.
void *inflate_fixed(uint64 *pointer_1) {
    void *result;

    result = &zlib_data_349c030;
    pointer_1[13] = &zlib_data_349c030;
    pointer_1[15] = 0x500000009LL;
    pointer_1[14] = &zlib_data_349c830;
    return result;
}

// ============================================================================
//  Checksums And Memory
// ============================================================================

// Computes the Adler-32 checksum.
#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/loader/zlib.s.
int64 adler32(void *crc32_2, uint32 arg_1, int64 arg_2) {
    uint32 crc32_3;
    uint64 value_1, value_2, value_3, value_4;
    int64 value_5;
    uint64 value_6; // rcx OVERLAPPED
    int64 value_7;
    int64 value_8;
    uint64 crc32_4; // rcx OVERLAPPED
    int64 value_9;
    char *text_1;
    char *text_2;
    char *text_3;
    char *text_4;
    char *text_5;
    char *text_6;
    char *text_7;
    char *text_8;
    char *text_9;
    char *text_10;
    char *text_11;
    char *text_12;
    char *text_13;
    char *text_14;
    char *text_15;
    int64 value_10;
    int64 value_11;
    char *text_16;
    int64 value_12;
    int64 value_13;
    char *text_17;
    int64 value_14;
    int64 value_15;
    char *text_18;
    char *text_19;
    char *text_20;
    char *text_21;
    char *text_22;
    char *text_23;
    char *text_24;
    char *text_25;
    char *text_26;
    char *text_27;
    char *text_28;
    char *text_29;
    char *text_30;
    char *text_31;
    char *text_32;
    int64 value_16;
    int64 value_17;
    char *text_33;
    int64 value_18;
    int64 value_19;
    char *text_34;
    int64 value_20;
    int64 value_21;
    int64 i;
    int64 value_22;
    int128 wide_1;

    crc32_3 = (uint32)crc32_2;
    crc32_2 = (void *)(uint16)crc32_2;
    value_1 = HIGH16(crc32_3);
    if ((uint32)arg_2 == 1) {
        value_2 = (uint16)crc32_2 + (uint64)(uint8) * *(uint8 **)&arg_1;
        value_3 = value_2 - 65521;
        if (value_2 < 0xFFF1)
            value_3 = (uint16)crc32_2 + (uint64)(uint8) * *(uint8 **)&arg_1;
        value_4 = value_3 + value_1;
        value_5 = (value_4 << 16) - 4293984256u;
        if (value_4 < 0xFFF1)
            value_5 = value_4 << 16;
        return value_3 | value_5;
    }
    if (!*(uint64 *)&arg_1)
        return 1;
    value_6 = (uint32)arg_2;
    if ((uint32)arg_2 >= 0x10uLL) {
        if ((uint32)arg_2 >= 0x15B0uLL) {
            do {
                value_9 = 0;
                do {
                    text_1 = (char *)crc32_2 + *(uint8 *)(*(uint64 *)&arg_1 + value_9);
                    text_2 = &text_1[*(uint8 *)(*(uint64 *)&arg_1 + value_9 + 1)];
                    text_3 = &text_1[value_1 + (uint64)text_2];
                    text_4 = &text_2[*(uint8 *)(*(uint64 *)&arg_1 + value_9 + 2)];
                    text_5 = &text_4[*(uint8 *)(*(uint64 *)&arg_1 + value_9 + 3)];
                    text_6 = &text_5[(uint64)&text_3[(uint64)text_4]];
                    text_7 = &text_5[*(uint8 *)(*(uint64 *)&arg_1 + value_9 + 4)];
                    text_8 = &text_7[*(uint8 *)(*(uint64 *)&arg_1 + value_9 + 5)];
                    text_9 = &text_8[(uint64)&text_6[(uint64)text_7]];
                    text_10 = &text_8[*(uint8 *)(*(uint64 *)&arg_1 + value_9 + 6)];
                    text_11 = &text_10[*(uint8 *)(*(uint64 *)&arg_1 + value_9 + 7)];
                    text_12 = &text_11[(uint64)&text_9[(uint64)text_10]];
                    text_13 = &text_11[*(uint8 *)(*(uint64 *)&arg_1 + value_9 + 8)];
                    text_14 = (int64)&text_13[*(uint8 *)(*(uint64 *)&arg_1 + value_9 + 9)];
                    text_15 = &text_12[(uint64)text_13 + text_14];
                    value_10 = text_14 + *(uint8 *)(*(uint64 *)&arg_1 + value_9 + 10);
                    value_11 = value_10 + *(uint8 *)(*(uint64 *)&arg_1 + value_9 + 11);
                    text_16 = &text_15[value_10 + value_11];
                    value_12 = value_11 + *(uint8 *)(*(uint64 *)&arg_1 + value_9 + 12);
                    value_13 = value_12 + *(uint8 *)(*(uint64 *)&arg_1 + value_9 + 13);
                    text_17 = &text_16[value_12 + value_13];
                    value_14 = value_13 + *(uint8 *)(*(uint64 *)&arg_1 + value_9 + 14);
                    value_15 = *(uint8 *)(*(uint64 *)&arg_1 + value_9 + 15);
                    value_9 += 16;
                    crc32_2 = (void *)(value_14 + value_15);
                    value_1 = (uint64)&text_17[value_14 + (uint64)crc32_2];
                } while ((uint32)value_9 != 5552);
                *(uint64 *)&arg_1 += 5552LL;
                crc32_2 =
                    (char *)crc32_2 - 65521 * ((uint64)((((uint64)crc32_2 * (uint128)0xF00E10D2FC5CDuLL) >> 64) +
                                                        ((uint64) - (int64)(((uint64)crc32_2 * (uint128)0xF00E10D2FC5CDuLL) >> 64) >> 1)) >>
                                               15);
                *(uint128 *)(&value_6 - 1) = value_1;
                value_1 -= 65521 * ((uint64)(((value_1 * (uint128)0xF00E10D2FC5CDuLL) >> 64) +
                                             ((uint64) - (int64)((value_1 * (uint128)0xF00E10D2FC5CDuLL) >> 64) >> 1)) >>
                                    15);
            } while (value_6 > 0x15AF);
            if (!value_6)
                return (uint64)crc32_2 | (value_1 << 16);
            if (value_6 < 0x10)
                goto LABEL_24;
        }
        do {
            value_6 -= 16LL;
            text_18 = (char *)crc32_2 + (uint8) * *(uint8 **)&arg_1;
            text_19 = &text_18[*(uint8 *)(*(uint64 *)&arg_1 + 1LL)];
            text_20 = &text_18[value_1 + (uint64)text_19];
            text_21 = &text_19[*(uint8 *)(*(uint64 *)&arg_1 + 2LL)];
            text_22 = &text_21[*(uint8 *)(*(uint64 *)&arg_1 + 3LL)];
            text_23 = &text_22[(uint64)&text_20[(uint64)text_21]];
            text_24 = &text_22[*(uint8 *)(*(uint64 *)&arg_1 + 4LL)];
            text_25 = &text_24[*(uint8 *)(*(uint64 *)&arg_1 + 5LL)];
            text_26 = &text_25[(uint64)&text_23[(uint64)text_24]];
            text_27 = &text_25[*(uint8 *)(*(uint64 *)&arg_1 + 6LL)];
            text_28 = &text_27[*(uint8 *)(*(uint64 *)&arg_1 + 7LL)];
            text_29 = &text_28[(uint64)&text_26[(uint64)text_27]];
            text_30 = &text_28[*(uint8 *)(*(uint64 *)&arg_1 + 8LL)];
            text_31 = (int64)&text_30[*(uint8 *)(*(uint64 *)&arg_1 + 9LL)];
            text_32 = &text_29[(uint64)text_30 + text_31];
            value_16 = text_31 + *(uint8 *)(*(uint64 *)&arg_1 + 10LL);
            value_17 = value_16 + *(uint8 *)(*(uint64 *)&arg_1 + 11LL);
            text_33 = &text_32[value_16 + value_17];
            value_18 = value_17 + *(uint8 *)(*(uint64 *)&arg_1 + 12LL);
            value_19 = value_18 + *(uint8 *)(*(uint64 *)&arg_1 + 13LL);
            text_34 = &text_33[value_18 + value_19];
            value_20 = value_19 + *(uint8 *)(*(uint64 *)&arg_1 + 14LL);
            value_21 = *(uint8 *)(*(uint64 *)&arg_1 + 15LL);
            *(uint64 *)&arg_1 += 16LL;
            crc32_2 = (void *)(value_20 + value_21);
            value_1 = (uint64)&text_34[value_20 + (uint64)crc32_2];
        } while (value_6 > 0xF);
        if (value_6) {
        LABEL_24:
            for (i = 0; i != value_6; ++i) {
                value_22 = *(uint8 *)(*(uint64 *)&arg_1 + i);
                crc32_2 = (char *)crc32_2 + value_22;
                value_1 += (uint64)crc32_2;
            }
        }
        crc32_2 = (char *)crc32_2 - 65521 * ((uint64)((((uint64)crc32_2 * (uint128)0LL) >> 64) +
                                                      ((uint64)((uint64)crc32_2 - (((uint64)crc32_2 * (uint128)0LL) >> 64)) >> 1)) >>
                                             15);
        *(uint64 *)&wide_1 = value_1;
        *((uint64 *)&wide_1 + 1) = 0;
        value_1 -= 65521 * ((uint64)(((wide_1 * (uint128)0LL) >> 64) + ((uint64)(value_1 - ((wide_1 * (uint128)0LL) >> 64)) >> 1)) >> 15);
        return (uint64)crc32_2 | (value_1 << 16);
    }
    if ((uint32)arg_2) {
        value_7 = 0;
        do {
            value_8 = *(uint8 *)(*(uint64 *)&arg_1 + value_7++);
            crc32_2 = (char *)crc32_2 + value_8;
            value_1 += (uint64)crc32_2;
        } while (value_6 != value_7);
    }
    *(uint128 *)(&crc32_4 - 1) = value_1;
    if ((uint64)crc32_2 < 0xFFF1)
        crc32_4 = (uint64)crc32_2;
    return crc32_4 | (((uint32)value_1 - 65521 * (((uint32)((value_1 * (uint128)0xF00E10D2FC5CDuLL) >> 64) +
                                                   (((uint32)value_1 - (uint32)((value_1 * (uint128)0xF00E10D2FC5CDuLL) >> 64)) >> 1)) >>
                                                  15))
                      << 16);
}
#endif

// Computes the CRC-32 checksum.
int64 crc32(uint32 crc32_2, int64 arg_1, uint32 arg_2) {
    uint64 value_1, value_2, value_4, value_6, value_8, value_10, value_15, value_27, value_32, value_33, value_34, value_35, value_36,
        value_37;
    uint64 value_38, value_39, value_40, value_41, value_42, value_43, value_44, value_45, value_46, value_47, value_48, value_49, value_50,
        value_51;
    uint64 value_52, value_53, value_54, value_55, value_56, value_57, value_58, value_59, value_60, value_61, value_62, value_63, value_64,
        value_65;
    uint64 value_66, value_67, value_68, value_69, value_70, value_71, value_72, value_73, value_74, value_75, value_76, value_77, value_79,
        value_81;
    uint64 value_84, value_86, value_87, value_88;
    int64 value_3, value_9, value_12, value_23, value_24, value_25, value_26, value_28, value_29, value_30, value_31, i, value_82, value_83;
    int64 value_85;
    uint8 value_5, value_78, value_80;
    char value_7;
    uint32 value_11, value_13, value_14, value_16, value_17, value_18, value_20, value_21;
    int value_19, value_22;

    if (!arg_1)
        return 0;
    value_1 = arg_2;
    value_2 = crc32_2 ^ 0xFFFFFFFFLL;
    if (arg_2 >= 0x2FuLL) {
        if ((arg_1 & 7) != 0) {
            value_3 = arg_1 + 1;
            do {
                value_4 = value_2;
                value_5 = *(uint8 *)arg_1 ^ value_2;
                value_6 = value_1--;
                ++arg_1;
                value_2 = (value_4 >> 8) ^ zlib_data_3499a80[value_5];
                if (value_6 == 1)
                    break;
                value_7 = value_3++;
            } while ((value_7 & 7) != 0);
        }
        value_8 = (uint64)((value_1 * (uint128)0LL) >> 64) >> 5;
        value_9 = 40 * value_8;
        value_10 = value_8 - 1;
        if (value_8 == 1) {
            value_12 = 0;
            value_24 = 0;
            value_25 = 0;
            value_26 = 0;
        } else {
            value_83 = 40 * value_8;
            value_11 = 0;
            LOW32(value_12) = 0;
            value_13 = 0;
            value_84 = value_1;
            value_85 = arg_1;
            value_82 = 40 * value_8 - 40;
            value_14 = 0;
            do {
                value_15 = AT(uint64, arg_1, 16);
                value_16 = *(uint64 *)arg_1 ^ value_2;
                value_17 = value_15 ^ value_13;
                value_88 = *(uint64 *)arg_1;
                value_18 = AT(uint64, arg_1, 8) ^ value_12;
                value_86 = AT(uint64, arg_1, 8);
                value_19 = *((uint32 *)&zlib_data_3499e80 + HIGH8(value_18) + 768) ^
                           *((uint32 *)&zlib_data_3499e80 + BYTE2(value_18) + 512) ^ *((uint32 *)&zlib_data_3499e80 + (uint8)value_18) ^
                           *((uint32 *)&zlib_data_3499e80 + BYTE1(value_18) + 256);
                value_20 = value_14;
                value_21 = AT(uint64, arg_1, 24) ^ value_11;
                value_81 = AT(uint64, arg_1, 24);
                value_87 = AT(uint64, arg_1, 32);
                arg_1 += 40;
                value_22 = *((uint32 *)&zlib_data_3499e80 + BYTE5(value_87) + 1280) ^
                           *((uint32 *)&zlib_data_3499e80 + BYTE4(value_87) + 1024) ^
                           *((uint32 *)&zlib_data_3499e80 + (((uint32)value_87 ^ value_20) >> 24) + 768) ^
                           *((uint32 *)&zlib_data_3499e80 + (uint8)(((uint32)value_87 ^ value_20) >> 16) + 512) ^
                           *((uint32 *)&zlib_data_3499e80 + (uint8)(value_87 ^ value_20)) ^
                           *((uint32 *)&zlib_data_3499e80 + (uint8)((uint16)(value_87 ^ value_20) >> 8) + 256);
                LOW32(value_12) = *((uint32 *)&zlib_data_3499e80 + HIGH8(value_86) + 1792) ^
                                  *((uint32 *)&zlib_data_3499e80 + BYTE6(value_86) + 1536) ^
                                  *((uint32 *)&zlib_data_3499e80 + BYTE5(value_86) + 1280) ^
                                  *((uint32 *)&zlib_data_3499e80 + BYTE4(value_86) + 1024) ^ value_19;
                value_13 =
                    *((uint32 *)&zlib_data_3499e80 + HIGH8(value_15) + 1792) ^ *((uint32 *)&zlib_data_3499e80 + BYTE6(value_15) + 1536) ^
                    *((uint32 *)&zlib_data_3499e80 + BYTE5(value_15) + 1280) ^ *((uint32 *)&zlib_data_3499e80 + BYTE4(value_15) + 1024) ^
                    *((uint32 *)&zlib_data_3499e80 + HIGH8(value_17) + 768) ^ *((uint32 *)&zlib_data_3499e80 + BYTE2(value_17) + 512) ^
                    *((uint32 *)&zlib_data_3499e80 + (uint8)value_17) ^ *((uint32 *)&zlib_data_3499e80 + BYTE1(value_17) + 256);
                LOW32(value_2) =
                    *((uint32 *)&zlib_data_3499e80 + HIGH8(value_88) + 1792) ^ *((uint32 *)&zlib_data_3499e80 + BYTE6(value_88) + 1536) ^
                    *((uint32 *)&zlib_data_3499e80 + BYTE5(value_88) + 1280) ^ *((uint32 *)&zlib_data_3499e80 + BYTE4(value_88) + 1024) ^
                    *((uint32 *)&zlib_data_3499e80 + HIGH8(value_16) + 768) ^ *((uint32 *)&zlib_data_3499e80 + BYTE2(value_16) + 512) ^
                    *((uint32 *)&zlib_data_3499e80 + (uint8)value_16) ^ *((uint32 *)&zlib_data_3499e80 + BYTE1(value_16) + 256);
                value_11 =
                    *((uint32 *)&zlib_data_3499e80 + HIGH8(value_81) + 1792) ^ *((uint32 *)&zlib_data_3499e80 + BYTE6(value_81) + 1536) ^
                    *((uint32 *)&zlib_data_3499e80 + BYTE5(value_81) + 1280) ^ *((uint32 *)&zlib_data_3499e80 + BYTE4(value_81) + 1024) ^
                    *((uint32 *)&zlib_data_3499e80 + HIGH8(value_21) + 768) ^ *((uint32 *)&zlib_data_3499e80 + BYTE2(value_21) + 512) ^
                    *((uint32 *)&zlib_data_3499e80 + (uint8)value_21) ^ *((uint32 *)&zlib_data_3499e80 + BYTE1(value_21) + 256);
                value_14 = *((uint32 *)&zlib_data_3499e80 + HIGH8(value_87) + 1792) ^
                           *((uint32 *)&zlib_data_3499e80 + BYTE6(value_87) + 1536) ^ value_22;
                --value_10;
            } while (value_10);
            arg_1 = value_82 + value_85;
            value_23 = value_13;
            value_1 = value_84;
            value_9 = value_83;
            value_24 = value_11;
            value_12 = (uint32)value_12;
            value_25 = value_14;
            value_26 = value_23;
        }
        value_27 = *(uint64 *)arg_1 ^ (uint32)value_2;
        value_28 = AT(uint64, arg_1, 8) ^ value_12;
        value_29 = AT(uint64, arg_1, 16) ^ value_26;
        value_30 = AT(uint64, arg_1, 24) ^ value_24;
        value_31 = AT(uint64, arg_1, 32) ^ value_25;
        value_1 -= value_9;
        arg_1 += 40;
        value_32 = (value_27 >> 8) ^ zlib_data_3499a80[(uint8)value_27];
        value_33 = (value_32 >> 8) ^ zlib_data_3499a80[(uint8)value_32];
        value_34 = (value_33 >> 8) ^ zlib_data_3499a80[(uint8)value_33];
        value_35 = (value_34 >> 8) ^ zlib_data_3499a80[(uint8)value_34];
        value_36 = (value_35 >> 8) ^ zlib_data_3499a80[(uint8)value_35];
        value_37 = (value_36 >> 8) ^ zlib_data_3499a80[(uint8)value_36];
        value_38 = (value_37 >> 8) ^ zlib_data_3499a80[(uint8)value_37];
        value_39 = zlib_data_3499a80[(uint8)value_38] ^ (uint32)(value_38 >> 8) ^ (uint64)value_28;
        value_40 = (value_39 >> 8) ^ zlib_data_3499a80[(uint8)value_39];
        value_41 = (value_40 >> 8) ^ zlib_data_3499a80[(uint8)value_40];
        value_42 = (value_41 >> 8) ^ zlib_data_3499a80[(uint8)value_41];
        value_43 = (value_42 >> 8) ^ zlib_data_3499a80[(uint8)value_42];
        value_44 = (value_43 >> 8) ^ zlib_data_3499a80[(uint8)value_43];
        value_45 = (value_44 >> 8) ^ zlib_data_3499a80[(uint8)value_44];
        value_46 = (value_45 >> 8) ^ zlib_data_3499a80[(uint8)value_45];
        value_47 = zlib_data_3499a80[(uint8)value_46] ^ (uint32)(value_46 >> 8) ^ (uint64)value_29;
        value_48 = (value_47 >> 8) ^ zlib_data_3499a80[(uint8)value_47];
        value_49 = (value_48 >> 8) ^ zlib_data_3499a80[(uint8)value_48];
        value_50 = (value_49 >> 8) ^ zlib_data_3499a80[(uint8)value_49];
        value_51 = (value_50 >> 8) ^ zlib_data_3499a80[(uint8)value_50];
        value_52 = (value_51 >> 8) ^ zlib_data_3499a80[(uint8)value_51];
        value_53 = (value_52 >> 8) ^ zlib_data_3499a80[(uint8)value_52];
        value_54 = (value_53 >> 8) ^ zlib_data_3499a80[(uint8)value_53];
        value_55 = zlib_data_3499a80[(uint8)value_54] ^ (uint32)(value_54 >> 8) ^ (uint64)value_30;
        value_56 = (value_55 >> 8) ^ zlib_data_3499a80[(uint8)value_55];
        value_57 = (value_56 >> 8) ^ zlib_data_3499a80[(uint8)value_56];
        value_58 = (value_57 >> 8) ^ zlib_data_3499a80[(uint8)value_57];
        value_59 = (value_58 >> 8) ^ zlib_data_3499a80[(uint8)value_58];
        value_60 = (value_59 >> 8) ^ zlib_data_3499a80[(uint8)value_59];
        value_61 = (value_60 >> 8) ^ zlib_data_3499a80[(uint8)value_60];
        value_62 = (value_61 >> 8) ^ zlib_data_3499a80[(uint8)value_61];
        value_63 = zlib_data_3499a80[(uint8)value_62] ^ (uint32)(value_62 >> 8) ^ (uint64)value_31;
        value_64 = (value_63 >> 8) ^ zlib_data_3499a80[(uint8)value_63];
        value_65 = (value_64 >> 8) ^ zlib_data_3499a80[(uint8)value_64];
        value_66 = (value_65 >> 8) ^ zlib_data_3499a80[(uint8)value_65];
        value_67 = (value_66 >> 8) ^ zlib_data_3499a80[(uint8)value_66];
        value_68 = (value_67 >> 8) ^ zlib_data_3499a80[(uint8)value_67];
        value_69 = (value_68 >> 8) ^ zlib_data_3499a80[(uint8)value_68];
        value_70 = (value_69 >> 8) ^ zlib_data_3499a80[(uint8)value_69];
        value_2 = zlib_data_3499a80[(uint8)value_70] ^ (uint32)(value_70 >> 8);
    }
    if (value_1 >= 8) {
        do {
            value_1 -= 8LL;
            value_71 = (value_2 >> 8) ^ zlib_data_3499a80[(uint8)(*(uint8 *)arg_1 ^ value_2)];
            value_72 = (value_71 >> 8) ^ zlib_data_3499a80[(uint8)(AT(uint8, arg_1, 1) ^ value_71)];
            value_73 = (value_72 >> 8) ^ zlib_data_3499a80[(uint8)(AT(uint8, arg_1, 2) ^ value_72)];
            value_74 = (value_73 >> 8) ^ zlib_data_3499a80[(uint8)(AT(uint8, arg_1, 3) ^ value_73)];
            value_75 = (value_74 >> 8) ^ zlib_data_3499a80[(uint8)(AT(uint8, arg_1, 4) ^ value_74)];
            value_76 = (value_75 >> 8) ^ zlib_data_3499a80[(uint8)(AT(uint8, arg_1, 5) ^ value_75)];
            value_77 = (value_76 >> 8) ^ zlib_data_3499a80[(uint8)(AT(uint8, arg_1, 6) ^ value_76)];
            value_78 = AT(uint8, arg_1, 7) ^ value_77;
            arg_1 += 8;
            value_2 = (value_77 >> 8) ^ zlib_data_3499a80[value_78];
        } while (value_1 > 7);
    }
    if (value_1) {
        for (i = 0; i != value_1; ++i) {
            value_79 = value_2;
            value_80 = AT(uint8, arg_1, i) ^ value_2;
            value_2 = (value_79 >> 8) ^ zlib_data_3499a80[value_80];
        }
    }
    return value_2 ^ 0xFFFFFFFF;
}

// Default zlib allocator.
void *zcalloc(int64 arg_1, int arg_2, int arg_3) {
    return (void *)malloc_thunk((uint32)(arg_3 * arg_2));
}

// Default zlib release function.
void zcfree(int64 arg_1, int64 arg_2) {
    free_thunk(arg_2);
}

// ============================================================================
//  Built Again For Game 1.003.001
// ============================================================================

// Inflates a gzip compressed download into a new buffer. Careful: this C does not know where the original gets
// r8, r9 from; the ELF uses the exact code.
void *gunzip_http_body_b3020(void *pointer_1, int64 arg_1, int64 arg_2) {
    int64 value_1, value_2;
    int inflate_2, value_4;
    uint32 value_3;
    Vec256 vector_1, vector_2, vector_3;
    int128 wide_1;
    void *malloc_thunk_2;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    malloc_thunk_2 = malloc_thunk(0x200000u);
    wide_1 = 0u;
    memset(&vector_3, 0, sizeof(vector_3));
    memset(&vector_2, 0, sizeof(vector_2));
    memset(&vector_1, 0, sizeof(vector_1));
    if (!malloc_thunk_2)
        goto LABEL_3;
    if ((uint32)((int64 (*)(Vec256 *, int64, char *, int64, int64, int64, double))0x153E20LL)(&vector_1, 31, "1.3.2", 112, value_1, value_2,
                                                                                              0.0))
        goto LABEL_3;
    *(uint64 *)vector_1.m256_f32 = pointer_1;
    LOW32(vector_1.m256_f32[2]) = arg_1;
    *(uint64 *)&vector_1.m256_f32[6] = malloc_thunk_2;
    LOW32(vector_2.m256_f32[0]) = 0x200000;
    inflate_2 = inflate((uint8 **)&vector_1, 4u);
    *(float *)arg_2 = vector_2.m256_f32[2];
    inflateEnd(&vector_1);
    value_3 = inflate_2 + 5;
    if (value_3 > 6 || (value_4 = 97, !_bittest(&value_4, value_3))) {
    LABEL_3:
        free_thunk(malloc_thunk_2);
        return 0;
    }
    return malloc_thunk_2;
}

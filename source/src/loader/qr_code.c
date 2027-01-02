// ============================================================================
//  Qr Code
//  The qrcodegen library (QR codes).
//
//  In this file:
//    Encoding Text                                8
//    Drawing The Grid                             6
//    Built Again For Game 1.003.001               2
// ============================================================================

#include "functions.h"

// ============================================================================
//  Encoding Text
// ============================================================================

// Turns a text into a QR code by choosing numeric, alphanumeric or byte mode.
char qrcodegen_encodeText(const char *text_1, int64 arg_1, uint8 *pointer_1, uint32 arg_2, int arg_3, int64 arg_4, vec_f4 vector_1_in,
                          int arg_5) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    uint64 value_1, value_4, value_8, value_10, value_12, value_16;
    int64 value_2, value_7, value_9, value_11, value_13, value_15;
    char value_3, value_5, result;
    int value_6, value_14, value_17, value_18;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7;
    char *text_2;
    uint8 *pointer_2;
    char *text_3;
    char *text_4;
    int buffer_1[2];
    void *s;
    int buffer_2[2];

    *(uint64 *)buffer_2 = arg_4;
    text_2 = text_1;
    value_1 = strlen(text_1);
    if (!value_1)
        return qrcodegen_encodeSegmentsAdvanced(0, 0, arg_2, arg_3, *(int64 *)buffer_2, (uint32)arg_5, AS(vec_f4, vector_1));
    value_2 = *(uint64 *)buffer_2;
    value_17 = arg_2;
    do
        value_3 = *text_2++;
    while ((uint8)(value_3 - 58) > 0xF5u);
    pointer_2 = pointer_1;
    value_4 = ((uint32)((4 * buffer_2[0] + 17) * (4 * buffer_2[0] + 17) + 7) >> 3) + 1;
    if (!value_3) {
        if (value_1 > 0x2666)
            goto LABEL_33;
        value_7 = ((10 * (int)value_1 + 2) / 3u + 7) >> 3;
        if ((uint32)value_7 > (uint32)value_4)
            goto LABEL_33;
        value_6 = arg_3;
        ((int64 (*)())qrcodegen_makeNumeric)(buffer_1, text_1, arg_1, value_7, *(uint64 *)buffer_2);
        return qrcodegen_encodeSegmentsAdvanced(buffer_1, 1, value_17, value_6, *(int64 *)buffer_2, (uint32)arg_5, AS(vec_f4, vector_1));
    }
    value_16 = value_1;
    value_5 = *text_1;
    value_15 = arg_1;
    text_3 = text_1;
    value_18 = arg_3;
    s = pointer_1;
    if (!value_5) {
    LABEL_9:
        pointer_2 = s;
        value_6 = value_18;
        if (value_16 > 0x1745 || (((11 * value_16 + 1) >> 1) + 7) >> 3 > value_4)
            goto LABEL_33;
        ((uint32 * (*)()) qrcodegen_makeAlphanumeric)(buffer_1, text_1, value_15, value_16, value_2);
        return qrcodegen_encodeSegmentsAdvanced(buffer_1, 1, value_17, value_6, *(int64 *)buffer_2, (uint32)arg_5, AS(vec_f4, vector_1));
    }
    text_4 = text_1 + 1;
    while (memchr("0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ $%*+-./:", value_5, 0x2Eu)) {
        value_5 = *text_4++;
        if (!value_5)
            goto LABEL_9;
    }
    value_8 = value_16;
    pointer_2 = s;
    value_9 = value_15;
    value_6 = value_18;
    if (value_16 > value_4)
        goto LABEL_33;
    if (value_16 < 8 || (uint64)(value_15 - (uint64)text_3) < 0x80) {
        value_10 = 0;
        goto LABEL_28;
    }
    if (value_16 < 0x80) {
        value_10 = 0;
        goto LABEL_25;
    }
    value_11 = 0;
    value_10 = value_16 & 0xFFFFFFFFFFFFFF80LL;
    do {
        wide_1 = *(uint128 *)&text_3[value_11 + 16];
        vector_1 = *(Vec128 *)&text_3[value_11];
        wide_3 = *(uint128 *)&text_3[value_11 + 48];
        wide_2 = *(uint128 *)&text_3[value_11 + 32];
        wide_5 = *(uint128 *)&text_3[value_11 + 80];
        wide_4 = *(uint128 *)&text_3[value_11 + 64];
        wide_7 = *(uint128 *)&text_3[value_11 + 112];
        wide_6 = *(uint128 *)&text_3[value_11 + 96];
        AT(Vec128, value_9, value_11) = vector_1;
        *(uint128 *)(value_9 + value_11 + 16) = wide_1;
        *(uint128 *)(value_9 + value_11 + 32) = wide_2;
        *(uint128 *)(value_9 + value_11 + 48) = wide_3;
        *(uint128 *)(value_9 + value_11 + 64) = wide_4;
        *(uint128 *)(value_9 + value_11 + 80) = wide_5;
        *(uint128 *)(value_9 + value_11 + 96) = wide_6;
        *(uint128 *)(value_9 + value_11 + 112) = wide_7;
        value_11 += 128;
    } while (value_10 != value_11);
    if (value_8 == value_10)
        goto LABEL_30;
    if ((value_8 & 0x78) != 0) {
    LABEL_25:
        value_12 = value_10;
        value_10 = value_8 & 0xFFFFFFFFFFFFFFF8LL;
        do {
            AT(uint64, value_9, value_12) = *(uint64 *)&text_3[value_12];
            value_12 += 8LL;
        } while (value_10 != value_12);
        goto LABEL_29;
    }
    do {
    LABEL_28:
        AT(uint8, value_9, value_10) = text_3[value_10];
        ++value_10;
    LABEL_29:;
    } while (value_8 != value_10);
LABEL_30:
    buffer_1[0] = 4;
    if (value_8 < 0x1000) {
        value_14 = 8 * value_8;
        buffer_1[1] = value_8;
        value_13 = value_9;
        return qrcodegen_encodeSegmentsAdvanced(buffer_1, 1, value_17, value_6, *(int64 *)buffer_2, (uint32)arg_5, AS(vec_f4, vector_1));
    }
LABEL_33:
    result = 0;
    *pointer_2 = 0;
    return result;
}

extern Vec256 ymmword_AE9600;

// Builds the QR code grid from data segments with error correction and masking.
char qrcodegen_encodeSegmentsAdvanced(uint32 *pointer_1, int64 arg_1, uint32 arg_2, int arg_3, int64 arg_4, int64 arg_5,
                                      vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11, wide_12, wide_13, wide_14;
    int128 wide_15, wide_16, wide_17, wide_18, wide_19, wide_20, wide_21, wide_22, wide_23, wide_24, wide_25, wide_26, wide_27, wide_28;
    int128 wide_29, wide_30, wide_31, wide_32, wide_33, wide_34, wide_35, wide_36, wide_37, wide_38, wide_39, wide_40, wide_41, wide_42;
    int128 wide_43, wide_44, wide_45, wide_46, wide_47, wide_48, wide_49, wide_50, wide_51, wide_52, wide_53, wide_54, wide_55, wide_56;
    int128 wide_57, wide_58, wide_59, wide_60, wide_61, wide_62, wide_63, wide_64, wide_65, wide_66, wide_67, wide_68, wide_69, wide_70;
    int128 wide_71, wide_72, wide_73, wide_74, wide_75, wide_76, wide_77, wide_78, wide_79, wide_80, wide_81, wide_82, wide_83, wide_84;
    int128 wide_85, wide_86, wide_87, wide_88, wide_89, wide_90, wide_91, wide_92, wide_93, wide_94, wide_95, wide_96, wide_97, wide_98;
    int128 wide_99, wide_100, wide_101, wide_102, wide_103, wide_104, wide_105, wide_106, wide_107;
    Vec128 vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_29, vector_45,
        vector_46, vector_47;
    Vec128 vector_48, vector_49, vector_50, vector_56, vector_64;
    uint64 value_1, value_6, value_8, value_19, value_50, value_80, value_85, value_93, value_95, value_96, value_97, value_98, value_99,
        value_134;
    uint64 value_138, value_139, value_140, value_141, i, value_187, value_213, value_249, value_258, value_317, value_322, value_323,
        value_337, na;
    uint64 value_340, value_356, value_357, value_358, value_362, value_367;
    int value_2, value_3, NumDataCodewords, value_5, value_11, value_12, value_13, value_14, getNumDataCodewords_2, value_15, value_24,
        value_26, value_29, value_30;
    int value_31, value_32, value_33, value_39, value_41, value_44, value_47, value_79, value_86, value_90, value_130, value_131, value_146,
        value_147;
    int value_148, value_151, value_156, value_158, value_160, value_165, value_167, value_170, value_171, value_172, value_176, value_177,
        value_178, value_179;
    int value_198, value_199, value_200, value_202, value_204, value_205, value_210, value_215, value_216, value_217, value_218, value_247,
        value_250, value_254;
    int value_256, value_260, value_268, value_273, value_275, value_277, value_283, value_284, value_287, value_314, value_316, value_325,
        value_326, value_328;
    int value_332, value_333, value_334, value_335, value_338, value_342, value_343, value_353, value_359;
    int64 value_4, value_7, value_16, value_18, value_34, value_43, value_45, value_48, value_52, value_81, value_82, value_83, value_84,
        value_89;
    int64 value_91, value_92, value_94, value_128, value_129, value_133, value_135, value_136, value_137, value_142, value_143, value_145,
        value_150, value_157;
    int64 value_164, value_185, value_190, value_191, value_192, value_193, value_194, value_195, value_201, value_219, value_223,
        value_227, value_231, value_235;
    int64 value_239, value_243, value_244, value_245, value_285, value_291, value_292, value_293, value_294, value_295, value_296,
        value_297, value_298, value_299;
    int64 value_300, value_301, value_303, value_304, value_305, value_306, value_307, value_308, value_310, value_311, value_312,
        value_313, value_318, value_319;
    int64 value_320, value_321, value_336, value_341, value_344, value_346, value_347, value_350, value_351, value_352, value_354,
        value_355, value_361, value_363;
    int64 value_364, value_365, value_366, value_368, value_369, value_370, value_372;
    uint32 value_9, value_10, value_17, value_20, value_21, value_23, value_25, value_27, value_40, value_42, value_152, value_153,
        value_155, value_159;
    uint32 value_163, value_174, value_175, value_180, value_181, j, value_182, value_183, value_184, value_186, value_197, value_203,
        value_206, value_207;
    uint32 value_208, value_209, value_211, value_212, value_214, value_246, value_248, value_252, value_253, value_261, value_265,
        value_266, value_269, value_271;
    uint32 value_272, value_278, value_280, value_281, value_302, value_315, value_324, value_327, value_329, value_330, value_331,
        value_339, nc, value_345;
    uint32 value_348, value_360;
    char value_22, value_28, value_35, value_36, value_37, value_38, value_46, value_49, value_51, value_53, value_54, value_55, value_56,
        value_57;
    char value_58, value_59, value_60, value_61, value_62, value_63, value_64, value_65, value_66, value_67, value_68, value_69, value_70,
        value_71;
    char value_72, value_73, value_74, value_75, value_76, value_77, value_78, value_88, value_100, value_101, value_102, value_103,
        value_104, value_105;
    char value_106, value_107, value_108, value_109, value_110, value_111, value_112, value_113, value_114, value_115, value_116, value_117,
        value_118, value_119;
    char value_120, value_121, value_122, value_123, value_124, value_125, value_126, value_127, value_132, value_144, value_161, value_162,
        value_166, value_168;
    char value_169, value_173, value_188, value_189, value_371;
    int64 value_87, value_251, value_257, value_270, value_276;
    Vec256 vector_12, vector_13, vector_14, vector_15, vector_16, vector_17, vector_18, vector_19, vector_20, vector_21, vector_22,
        vector_23, vector_24, vector_25;
    Vec256 vector_26, vector_27, vector_28, vector_30, vector_31, vector_32, vector_33, vector_34, vector_35, vector_36, vector_37,
        vector_38, vector_39, vector_40;
    Vec256 vector_41, vector_42, vector_43, vector_44, vector_51, vector_52, vector_53, vector_54, vector_55, vector_57, vector_58,
        vector_59, vector_60, vector_61;
    Vec256 vector_62, vector_63;
    uint8 value_149, value_196, value_220, value_221, value_222, value_224, value_225, value_226, value_228, value_229, value_230,
        value_232, value_233, value_234;
    uint8 value_236, value_237, value_238, value_240, value_241, value_242, nb;
    bool value_154, value_255, value_259, value_262, value_263, value_264, value_267, value_274, value_279, value_282, value_349;
    uint32 value_286;
    int32 value_288, value_289, value_290, value_309;
    Vec256 vector_65, vector_66, vector_67;
    uint32 *pointer_2;
    uint32 *pointer_3;
    uint32 *pointer_4;
    uint32 *pointer_5;
    char *text_1;
    uint8 *pointer_6;
    uint8 *pointer_7;
    uint8 *pointer_8;
    uint8 *pointer_9;
    uint8 *pointer_10;
    uint8 *pointer_11;
    uint8 *s;

    value_1 = (uint32)arg_3;
    value_348 = arg_2;
    if (pointer_1 == 0 && arg_1 != 0)
        ((void __noreturn (*)())assert_fail)("qrcodegen_encodeSegmentsAdvanced", "../vendor/qrcodegen/qrcodegen.c", 209,
                                             "segs != NULL || len == 0", arg_4, arg_5, *(double *)vector_1.m128i_i64);
    if (arg_3 <= 0 || (value_2 = arg_4, arg_3 > (int)arg_4) || (int)arg_4 >= 41)
        ((void __noreturn (*)())assert_fail)(
            "qrcodegen_encodeSegmentsAdvanced", "../vendor/qrcodegen/qrcodegen.c", 210,
            "qrcodegen_VERSION_MIN <= minVersion && minVersion <= maxVersion && maxVersion <= qrcodegen_VERSION_MAX", arg_4, arg_5,
            *(double *)vector_1.m128i_i64, pointer_1);
    if (value_348 > 3 || (uint32)(arg_5 + 1) > 8)
        ((void __noreturn (*)())assert_fail)("qrcodegen_encodeSegmentsAdvanced", "../vendor/qrcodegen/qrcodegen.c", 211,
                                             "0 <= (int)ecl && (int)ecl <= 3 && -1 <= (int)mask && (int)mask <= 7", arg_4, arg_5,
                                             *(double *)vector_1.m128i_i64, pointer_1);
    value_3 = 4 * arg_3;
    value_4 = arg_1;
    value_355 = arg_5;
    LOW8(value_3) = 4 * arg_3 + 10;
    LOW32(vector_66.m256_f32[0]) = 8 * arg_3 + 11;
    for (LOW32(value_352) = value_3;; LOW32(value_352) = value_11) {
        value_340 = value_1;
        NumDataCodewords = getNumDataCodewords(value_1, value_348);
        value_5 = value_340;
        LOW32(value_6) = 0;
        if (value_4) {
            pointer_2 = pointer_1;
            value_7 = value_4;
            value_6 = 0;
            while (2) {
                value_8 = (uint32)pointer_2[1];
                if (value_8 >= 0x8000)
                    ((void __noreturn (*)())assert_fail)("getTotalBits", "../vendor/qrcodegen/qrcodegen.c", 996,
                                                         "0 <= numChars && numChars <= INT16_MAX", *(double *)vector_1.m128i_i64);
                value_9 = pointer_2[4];
                if (value_9 >= 0x8000)
                    ((void __noreturn (*)())assert_fail)("getTotalBits", "../vendor/qrcodegen/qrcodegen.c", 997,
                                                         "0 <= bitLength && bitLength <= INT16_MAX", *(double *)vector_1.m128i_i64);
                if ((uint32)value_340 < 0x29) {
                    pointer_3 = &qr_code_data_b00994;
                    switch (*pointer_2) {
                    case 1:
                        goto LABEL_17;
                    case 2:
                        pointer_3 = &qr_code_data_b009a0;
                        goto LABEL_17;
                    case 4:
                        pointer_3 = &qr_code_data_b009ac;
                        goto LABEL_17;
                    case 7:
                        value_10 = 0;
                        goto LABEL_20;
                    case 8:
                        pointer_3 = &qr_code_data_b009b8;
                    LABEL_17:
                        value_10 = pointer_3[(uint8)(value_340 + 7) / 0x11u];
                        if (value_10 >= 0x11)
                            ((void __noreturn (*)())assert_fail)("getTotalBits", "../vendor/qrcodegen/qrcodegen.c", 999,
                                                                 "0 <= ccbits && ccbits <= 16", *(double *)vector_1.m128i_i64);
                    LABEL_20:
                        if (value_8 >> value_10)
                            goto LABEL_24;
                        value_6 += value_10 + value_9 + 4LL;
                        if (value_6 >= 0x8000)
                            goto LABEL_24;
                        pointer_2 += 6;
                        if (!--value_7)
                            goto LABEL_23;
                        continue;
                    default:
                    LABEL_381:
                        assert_fail("numCharCountBits", "../vendor/qrcodegen/qrcodegen.c", 1022, "false");
                    }
                }
                break;
            }
        LABEL_378:
            ((void __noreturn (*)())assert_fail)("numCharCountBits", "../vendor/qrcodegen/qrcodegen.c", 1014,
                                                 "qrcodegen_VERSION_MIN <= version && version <= qrcodegen_VERSION_MAX",
                                                 *(double *)vector_1.m128i_i64);
        }
    LABEL_23:
        if ((int)value_6 <= 8 * NumDataCodewords)
            break;
    LABEL_24:
        if ((uint32)value_340 == value_2) {
            *s = 0;
            return 0;
        }
        value_11 = value_352;
        LOW32(vector_66.m256_f32[0]) += 8;
        value_1 = (uint32)(value_340 + 1);
        LOW8(value_11) = value_352 + 4;
    }
    if (value_371) {
        value_12 = 1;
        value_13 = 2;
        if ((int)value_6 > (int)(8 * getNumDataCodewords(value_340, 1)))
            value_12 = value_348;
        if ((int)value_6 > (int)(8 * getNumDataCodewords(value_340, 2)))
            value_13 = value_12;
        value_14 = 3;
        getNumDataCodewords_2 = getNumDataCodewords(value_340, 3);
        value_5 = value_340;
        if ((int)value_6 > 8 * getNumDataCodewords_2)
            value_14 = value_13;
        value_348 = value_14;
    }
    value_15 = 0;
    memset(s, 0, ((uint32)((4 * value_5 + 17) * (4 * value_5 + 17) + 7) >> 3) + 1);
    if (value_4) {
        value_15 = 0;
        value_16 = 0;
        while (2) {
            value_17 = pointer_1[6 * value_16];
            if (value_17 > 0xF)
            LABEL_382:
                ((void __noreturn (*)())assert_fail)("appendBitsToBuffer", "../vendor/qrcodegen/qrcodegen.c", 189,
                                                     "0 <= numBits && numBits <= 16 && (unsigned long)val >> numBits == 0",
                                                     *(double *)vector_1.m128i_i64);
            value_18 = value_4;
            s[value_15 >> 3] |= value_17 >> 3 << (~(uint8)value_15 & 7);
            s[(value_15 + 1) >> 3] |= ((value_17 >> 2) & 1) << (~(value_15 + 1) & 7);
            s[(value_15 + 2) >> 3] |= ((value_17 >> 1) & 1) << (~(value_15 + 2) & 7);
            s[(value_15 + 3) >> 3] |= (value_17 & 1) << (~(value_15 + 3) & 7);
            if ((uint32)value_340 < 0x29) {
                pointer_4 = &pointer_1[6 * value_16];
                value_19 = (uint32)pointer_4[1];
                value_15 += 4;
                pointer_5 = &qr_code_data_b00994;
                switch (*pointer_4) {
                case 1:
                    goto LABEL_44;
                case 2:
                    pointer_5 = &qr_code_data_b009a0;
                    goto LABEL_44;
                case 4:
                    pointer_5 = &qr_code_data_b009ac;
                    goto LABEL_44;
                case 7:
                    if (!pointer_4[1])
                        goto LABEL_51;
                    goto LABEL_382;
                case 8:
                    pointer_5 = &qr_code_data_b009b8;
                LABEL_44:
                    value_20 = pointer_5[(uint8)(value_340 + 7) / 0x11u];
                    if (value_20 > 0x10 || value_19 >> value_20)
                        goto LABEL_382;
                    if (value_20) {
                        value_21 = value_20 + 1;
                        do {
                            value_22 = value_21-- - 2;
                            value_23 = (((uint32)value_19 >> value_22) & 1) << (~(uint8)value_15 & 7);
                            value_24 = value_15++;
                            s[value_24 >> 3] |= value_23;
                        } while (value_21 > 1);
                    }
                LABEL_51:
                    if ((int)pointer_4[4] > 0) {
                        value_25 = 0;
                        do {
                            value_26 = value_15 + value_25;
                            value_27 = *(uint8 *)(*((uint64 *)pointer_4 + 1) + (value_25 >> 3));
                            value_28 = value_25++;
                            s[value_26 >> 3] |= ((value_27 >> (~value_28 & 7)) & 1) << (~(uint8)value_26 & 7);
                        } while ((int)value_25 < pointer_4[4]);
                        value_15 += value_25;
                    }
                    ++value_16;
                    value_4 = value_18;
                    if (value_16 != value_18)
                        continue;
                    goto LABEL_55;
                default:
                    goto LABEL_381;
                }
            }
            goto LABEL_378;
        }
    }
LABEL_55:
    if (value_15 != (uint32)value_6)
        ((void __noreturn (*)())assert_fail)("qrcodegen_encodeSegmentsAdvanced", "../vendor/qrcodegen/qrcodegen.c", 245,
                                             "bitLen == dataUsedBits", *(double *)vector_1.m128i_i64);
    value_29 = 8 * getNumDataCodewords(value_340, value_348);
    if (value_29 < (int)value_6)
        ((void __noreturn (*)())assert_fail)("qrcodegen_encodeSegmentsAdvanced", "../vendor/qrcodegen/qrcodegen.c", 249,
                                             "bitLen <= dataCapacityBits", *(double *)vector_1.m128i_i64);
    if (value_29 != (uint32)value_6) {
        value_30 = 4;
        if (value_29 - (int)value_6 < 4)
            value_30 = value_29 - value_6;
        LOW32(value_6) = value_30 + value_6;
    }
    value_31 = value_6 + (-(int)value_6 & 7);
    if ((((uint8)value_6 + (-(char)value_6 & 7)) & 7) != 0)
        ((void __noreturn (*)())assert_fail)("qrcodegen_encodeSegmentsAdvanced", "../vendor/qrcodegen/qrcodegen.c", 255, "bitLen % 8 == 0",
                                             *(double *)vector_1.m128i_i64);
    if (value_31 < value_29) {
        value_32 = 236;
        do {
            value_33 = value_31;
            value_31 += 8;
            value_34 = value_33 >> 3;
            value_35 = s[value_34] | value_32 & 0x80;
            value_36 = value_32 & 0x7C;
            value_37 = value_32;
            value_38 = value_32 & 2;
            value_32 ^= 0xFDu;
            s[value_34] = value_35 | value_36 | value_38 | value_37 & 1;
        } while (value_31 < value_29);
    }
    if ((uint32)value_340 >= 0x29)
        ((void __noreturn (*)())assert_fail)(
            "addEccAndInterleave", "../vendor/qrcodegen/qrcodegen.c", 299,
            "0 <= (int)ecl && (int)ecl < 4 && qrcodegen_VERSION_MIN <= version && version <= qrcodegen_VERSION_MAX",
            *(double *)vector_1.m128i_i64);
    value_39 = value_340 * (16 * value_340 + 128);
    value_40 = value_39 + 64;
    value_342 = value_39 + 64;
    if ((uint32)value_340 >= 2) {
        value_41 = (uint8)((uint8)value_340 / 7u + 2) * (-25 * (uint8)((uint8)value_340 / 7u + 2) + 10);
        value_40 = value_39 + value_41 + 119;
        if ((uint32)value_340 >= 7)
            value_40 = value_39 + value_41 + 83;
    }
    if (value_40 - 208 >= 0x7301)
    LABEL_389:
        ((void __noreturn (*)())assert_fail)("getNumRawDataModules", "../vendor/qrcodegen/qrcodegen.c", 351,
                                             "208 <= result && result <= 29648", *(double *)vector_1.m128i_i64);
    value_368 = (uint32)(value_340 * (16 * value_340 + 128));
    value_42 = value_40 >> 3;
    value_363 = (uint32)value_340;
    value_43 = 41LL * value_348;
    value_44 = qr_code_data_b00840[value_43 + (uint32)value_340];
    value_45 = (uint32)qr_code_data_b008f0[value_43 + (uint32)value_340];
    LOW32(pointer_11) = getNumDataCodewords(value_340, value_348);
    LOW32(value_351) = value_45 - 1;
    if ((uint32)(value_45 - 1) >= 0x1E)
        ((void __noreturn (*)())assert_fail)("reedSolomonComputeDivisor", "../vendor/qrcodegen/qrcodegen.c", 362,
                                             "1 <= degree && degree <= qrcodegen_REED_SOLOMON_DEGREE_MAX", *(double *)vector_1.m128i_i64);
    value_353 = value_44;
    value_359 = value_44 - (uint16)((int16)value_42 % (int16)value_44);
    value_360 = (int16)((int16)value_42 / (int16)value_44) - (uint32)value_45;
    memset(&vector_65, 0, (uint32)value_45);
    value_46 = 1;
    value_47 = 0;
    *((uint8 *)&value_348 + (uint32)value_45 + 3) = 1;
    na = (uint32)value_45;
    value_361 = value_45;
    value_48 = -(int64)(uint32)value_45;
    do {
        value_50 = 1;
        LOW32(value_350) = value_47;
        value_51 = value_46 >> 7;
        do {
            value_53 = *((uint8 *)&value_348 + value_50 + 3);
            value_54 = value_53;
            if ((value_46 & 0x40) == 0)
                value_54 = 0;
            value_55 = (2 * (value_53 & value_51)) ^ value_54;
            value_56 = *((uint8 *)&value_348 + value_50 + 3);
            value_57 = 2 * (value_55 ^ ((char)(value_53 & value_51) >> 7) & 0x1D);
            value_58 = (value_55 >> 7) & 0x1D;
            if ((value_46 & 0x20) == 0)
                value_56 = 0;
            value_59 = value_57 ^ value_56;
            value_60 = *((uint8 *)&value_348 + value_50 + 3);
            value_61 = 2 * (value_59 ^ value_58);
            value_62 = (value_59 >> 7) & 0x1D;
            if ((value_46 & 0x10) == 0)
                value_60 = 0;
            value_63 = value_61 ^ value_60;
            value_64 = *((uint8 *)&value_348 + value_50 + 3);
            value_65 = 2 * (value_63 ^ value_62);
            value_66 = (value_63 >> 7) & 0x1D;
            if ((value_46 & 8) == 0)
                value_64 = 0;
            value_67 = value_65 ^ value_64;
            value_68 = *((uint8 *)&value_348 + value_50 + 3);
            value_69 = 2 * (value_67 ^ value_66);
            value_70 = (value_67 >> 7) & 0x1D;
            if ((value_46 & 4) == 0)
                value_68 = 0;
            value_71 = value_69 ^ value_68;
            value_72 = *((uint8 *)&value_348 + value_50 + 3);
            value_73 = 2 * (value_71 ^ value_70);
            value_74 = (value_71 >> 7) & 0x1D;
            if ((value_46 & 2) == 0)
                value_72 = 0;
            value_75 = value_73 ^ value_72;
            value_76 = 2 * (value_75 ^ value_74);
            value_77 = (value_75 >> 7) & 0x1D;
            if ((value_46 & 1) == 0)
                value_53 = 0;
            value_78 = value_77 ^ value_76 ^ value_53;
            *((uint8 *)&value_348 + value_50 + 3) = value_78;
            if (value_50 < na)
                *((uint8 *)&value_348 + value_50 + 3) = *((uint8 *)vector_65.m256_f32 + value_50) ^ value_78;
            value_52 = value_48 + value_50++ + 1;
        } while (value_52 != 1);
        value_49 = value_361;
        value_46 = (2 * value_46) ^ value_51 & 0x1D;
        value_47 = value_350 + 1;
    } while ((uint32)value_350 + 1 != (uint32)value_361);
    value_79 = value_359;
    value_80 = na;
    if ((char)value_353 <= 0)
        goto LABEL_172;
    value_81 = (int)pointer_11;
    value_364 = (int16)value_353;
    value_357 = na & 0x18;
    value_358 = (uint32)value_351;
    text_1 = &s[(int)pointer_11 + 1];
    pointer_6 = &s[(int)pointer_11];
    pointer_11 = s;
    value_369 = value_360;
    *(uint64 *)&wide_107 = text_1;
    value_370 = value_372 - (uint64)s;
    value_349 = (uint8)value_361 < 8u || (uint8)value_353 != 1;
    value_82 = value_372 + value_81 + 96;
    value_362 = na & 0x7FFFFF80;
    value_367 = (int16)value_353 * value_362;
    value_83 = value_372 + value_81;
    value_84 = value_81;
    value_85 = 0;
    do {
        value_86 = value_79;
        value_365 = value_82;
        value_354 = value_84;
        value_366 = value_83;
        value_356 = value_85;
        value_87 = (int)value_85 >= value_79;
        memset(pointer_6, 0, value_80);
        value_88 = ((int)(value_360 + value_87) < 0) ^ __OFADD__(value_360, value_87) | !(value_360 + value_87);
        value_89 = value_372;
        pointer_7 = pointer_11;
        LOW32(vector_67.m256_f32[0]) = value_360 + value_87;
        value_79 = value_86;
        value_90 = value_353;
        if (value_88)
            goto LABEL_138;
        value_91 = 0;
        value_351 = LOW32(vector_67.m256_f32[0]);
        do {
            value_93 = value_358;
            value_94 = (uint8)(pointer_7[value_91] ^ *pointer_6);
            value_350 = value_91;
            memmove(pointer_6, text_1, value_358);
            pointer_6[value_93] = 0;
            if ((uint8)value_49 < 8u) {
                value_95 = na;
                value_96 = 0;
                do {
                LABEL_118:
                    value_100 = *((uint8 *)vector_65.m256_f32 + value_96);
                    value_101 = value_94 & 0x40;
                    value_102 = value_94 & 2;
                    value_103 = value_94 & 4;
                    value_104 = value_94 & 8;
                    value_105 = value_94 & 0x10;
                    value_106 = value_94 & 0x20;
                    value_107 = value_100 & ((char)value_94 >> 7);
                    value_108 = 2 * value_107;
                    value_109 = (value_107 >> 7) & 0x1D;
                    if ((value_94 & 0x40) != 0)
                        value_101 = *((uint8 *)vector_65.m256_f32 + value_96);
                    value_110 = value_108 ^ value_101;
                    value_111 = 2 * (value_110 ^ value_109);
                    value_112 = (value_110 >> 7) & 0x1D;
                    if ((value_94 & 0x20) != 0)
                        value_106 = *((uint8 *)vector_65.m256_f32 + value_96);
                    value_113 = value_111 ^ value_106;
                    value_114 = 2 * (value_113 ^ value_112);
                    value_115 = (value_113 >> 7) & 0x1D;
                    if ((value_94 & 0x10) != 0)
                        value_105 = *((uint8 *)vector_65.m256_f32 + value_96);
                    value_116 = value_114 ^ value_105;
                    value_117 = 2 * (value_116 ^ value_115);
                    value_118 = (value_116 >> 7) & 0x1D;
                    if ((value_94 & 8) != 0)
                        value_104 = *((uint8 *)vector_65.m256_f32 + value_96);
                    value_119 = value_117 ^ value_104;
                    value_120 = 2 * (value_119 ^ value_118);
                    value_121 = (value_119 >> 7) & 0x1D;
                    if ((value_94 & 4) != 0)
                        value_103 = *((uint8 *)vector_65.m256_f32 + value_96);
                    value_122 = value_120 ^ value_103;
                    value_123 = 2 * (value_122 ^ value_121);
                    value_124 = (value_122 >> 7) & 0x1D;
                    if ((value_94 & 2) != 0)
                        value_102 = *((uint8 *)vector_65.m256_f32 + value_96);
                    value_125 = value_123 ^ value_102;
                    value_126 = 2 * (value_125 ^ value_124);
                    value_127 = (value_125 >> 7) & 0x1D;
                    if ((value_94 & 1) == 0)
                        value_100 = 0;
                    pointer_6[value_96++] ^= value_127 ^ value_126 ^ value_100;
                } while (value_95 != value_96);
                goto LABEL_95;
            }
            if ((uint8)value_49 > 0x1Fu) {
                wide_16 = *(uint128 *)ymmword_AE9600.m256_f32;
                wide_17 = *(uint128 *)&ymmword_AE9600.m256_f32[4];
                for (i = 0;; i += 32LL) {
                    wide_54 = *(uint128 *)&vector_65.m256_f32[i / 4];
                    wide_55 = *(uint128 *)&vector_65.m256_f32[i / 4 + 4];
                    *(uint128 *)vector_27.m256i_i8 = 0u;
                    vector_27.m256i_i64[2] = 0;
                    vector_27.m256i_i64[3] = 0;
                    *(uint128 *)vector_28.m256i_i8 = wide_54;
                    *(uint128 *)&vector_28.m256i_u64[2] = wide_55;
                    if ((value_94 & 0x80u) == 0LL) {
                        *(uint128 *)vector_28.m256i_i8 = 0u;
                        vector_28.m256i_i64[2] = 0;
                        vector_28.m256i_i64[3] = 0;
                    }
                    wide_56 = 0u;
                    wide_57 = 0u;
                    if ((value_94 & 0x40) != 0) {
                        wide_56 = wide_54;
                        wide_57 = wide_55;
                    }
                    wide_58 = 0u;
                    wide_59 = 0u;
                    if ((value_94 & 0x20) != 0) {
                        wide_58 = wide_54;
                        wide_59 = wide_55;
                    }
                    wide_60 = 0u;
                    wide_61 = 0u;
                    if ((value_94 & 0x10) != 0) {
                        wide_60 = wide_54;
                        wide_61 = wide_55;
                    }
                    wide_62 = 0u;
                    wide_63 = 0u;
                    if ((value_94 & 8) != 0) {
                        wide_62 = wide_54;
                        wide_63 = wide_55;
                    }
                    wide_64 = 0u;
                    wide_65 = 0u;
                    if ((value_94 & 4) != 0) {
                        wide_64 = wide_54;
                        wide_65 = wide_55;
                    }
                    wide_66 = 0u;
                    wide_67 = 0u;
                    if ((value_94 & 2) != 0) {
                        wide_66 = wide_54;
                        wide_67 = wide_55;
                    }
                    if ((value_94 & 1) == 0) {
                        wide_54 = 0u;
                        wide_55 = 0u;
                    }
                    vector_12 = v256_paddb(vector_28, vector_28);
                    vector_13 = v256_pcmpgtb(vector_27, vector_28);
                    *(uint64 *)&wide_20 = wide_54 ^ *(uint64 *)&pointer_6[i];
                    *((uint64 *)&wide_20 + 1) = *((uint64 *)&wide_54 + 1) ^ *(uint64 *)&pointer_6[i + 8];
                    *(uint64 *)&wide_21 = wide_55 ^ *(uint64 *)&pointer_6[i + 16];
                    *((uint64 *)&wide_21 + 1) = *((uint64 *)&wide_55 + 1) ^ *(uint64 *)&pointer_6[i + 24];
                    wide_18 = wide_20;
                    wide_19 = wide_21;
                    *(uint64 *)&wide_22 = vector_12.m256i_i64[0] ^ wide_56;
                    *((uint64 *)&wide_22 + 1) = vector_12.m256i_i64[1] ^ *((uint64 *)&wide_56 + 1);
                    *(uint64 *)&wide_23 = vector_12.m256i_i64[2] ^ wide_57;
                    *((uint64 *)&wide_23 + 1) = vector_12.m256i_i64[3] ^ *((uint64 *)&wide_57 + 1);
                    *(uint128 *)vector_14.m256i_i8 = wide_22;
                    *(uint128 *)&vector_14.m256i_u64[2] = wide_23;
                    *(uint64 *)&wide_24 = vector_13.m256i_i64[0] & 0x1D1D1D1D1D1D1D1DLL;
                    *((uint64 *)&wide_24 + 1) = vector_13.m256i_i64[1] & *((uint64 *)&wide_16 + 1);
                    *(uint64 *)&wide_25 = vector_13.m256i_i64[2] & 0x1D1D1D1D1D1D1D1DLL;
                    *((uint64 *)&wide_25 + 1) = vector_13.m256i_i64[3] & *((uint64 *)&wide_17 + 1);
                    *(uint128 *)vector_13.m256i_i8 = wide_24;
                    *(uint128 *)&vector_13.m256i_u64[2] = wide_25;
                    *(uint128 *)vector_13.m256i_i8 = JOIN128(vector_14.m256i_u64[1], wide_22) ^ JOIN128(vector_13.m256i_u64[1], wide_24);
                    *(uint128 *)&vector_13.m256i_u64[2] =
                        JOIN128(vector_14.m256i_u64[3], wide_23) ^ JOIN128(vector_13.m256i_u64[3], wide_25);
                    vector_15 = v256_pcmpgtb(vector_27, vector_14);
                    vector_16 = v256_paddb(vector_13, vector_13);
                    *(uint64 *)&wide_26 = vector_15.m256i_i64[0] & 0x1D1D1D1D1D1D1D1DLL;
                    *((uint64 *)&wide_26 + 1) = vector_15.m256i_i64[1] & *((uint64 *)&wide_16 + 1);
                    *(uint64 *)&wide_27 = vector_15.m256i_i64[2] & 0x1D1D1D1D1D1D1D1DLL;
                    *((uint64 *)&wide_27 + 1) = vector_15.m256i_i64[3] & *((uint64 *)&wide_17 + 1);
                    *(uint128 *)vector_15.m256i_i8 = wide_26;
                    *(uint128 *)&vector_15.m256i_u64[2] = wide_27;
                    *(uint64 *)&wide_28 = vector_16.m256i_i64[0] ^ wide_58;
                    *((uint64 *)&wide_28 + 1) = vector_16.m256i_i64[1] ^ *((uint64 *)&wide_58 + 1);
                    *(uint64 *)&wide_29 = vector_16.m256i_i64[2] ^ wide_59;
                    *((uint64 *)&wide_29 + 1) = vector_16.m256i_i64[3] ^ *((uint64 *)&wide_59 + 1);
                    *(uint128 *)vector_16.m256i_i8 = wide_28;
                    *(uint128 *)&vector_16.m256i_u64[2] = wide_29;
                    *(uint128 *)vector_15.m256i_i8 = JOIN128(vector_16.m256i_u64[1], wide_28) ^ JOIN128(vector_15.m256i_u64[1], wide_26);
                    *(uint128 *)&vector_15.m256i_u64[2] =
                        JOIN128(vector_16.m256i_u64[3], wide_29) ^ JOIN128(vector_15.m256i_u64[3], wide_27);
                    vector_17 = v256_pcmpgtb(vector_27, vector_16);
                    vector_18 = v256_paddb(vector_15, vector_15);
                    *(uint64 *)&wide_30 = vector_17.m256i_i64[0] & 0x1D1D1D1D1D1D1D1DLL;
                    *((uint64 *)&wide_30 + 1) = vector_17.m256i_i64[1] & *((uint64 *)&wide_16 + 1);
                    *(uint64 *)&wide_31 = vector_17.m256i_i64[2] & 0x1D1D1D1D1D1D1D1DLL;
                    *((uint64 *)&wide_31 + 1) = vector_17.m256i_i64[3] & *((uint64 *)&wide_17 + 1);
                    *(uint128 *)vector_17.m256i_i8 = wide_30;
                    *(uint128 *)&vector_17.m256i_u64[2] = wide_31;
                    *(uint64 *)&wide_32 = vector_18.m256i_i64[0] ^ wide_60;
                    *((uint64 *)&wide_32 + 1) = vector_18.m256i_i64[1] ^ *((uint64 *)&wide_60 + 1);
                    *(uint64 *)&wide_33 = vector_18.m256i_i64[2] ^ wide_61;
                    *((uint64 *)&wide_33 + 1) = vector_18.m256i_i64[3] ^ *((uint64 *)&wide_61 + 1);
                    *(uint128 *)vector_18.m256i_i8 = wide_32;
                    *(uint128 *)&vector_18.m256i_u64[2] = wide_33;
                    *(uint128 *)vector_17.m256i_i8 = JOIN128(vector_18.m256i_u64[1], wide_32) ^ JOIN128(vector_17.m256i_u64[1], wide_30);
                    *(uint128 *)&vector_17.m256i_u64[2] =
                        JOIN128(vector_18.m256i_u64[3], wide_33) ^ JOIN128(vector_17.m256i_u64[3], wide_31);
                    vector_19 = v256_pcmpgtb(vector_27, vector_18);
                    vector_20 = v256_paddb(vector_17, vector_17);
                    *(uint64 *)&wide_34 = vector_19.m256i_i64[0] & 0x1D1D1D1D1D1D1D1DLL;
                    *((uint64 *)&wide_34 + 1) = vector_19.m256i_i64[1] & *((uint64 *)&wide_16 + 1);
                    *(uint64 *)&wide_35 = vector_19.m256i_i64[2] & 0x1D1D1D1D1D1D1D1DLL;
                    *((uint64 *)&wide_35 + 1) = vector_19.m256i_i64[3] & *((uint64 *)&wide_17 + 1);
                    *(uint128 *)vector_19.m256i_i8 = wide_34;
                    *(uint128 *)&vector_19.m256i_u64[2] = wide_35;
                    *(uint64 *)&wide_36 = vector_20.m256i_i64[0] ^ wide_62;
                    *((uint64 *)&wide_36 + 1) = vector_20.m256i_i64[1] ^ *((uint64 *)&wide_62 + 1);
                    *(uint64 *)&wide_37 = vector_20.m256i_i64[2] ^ wide_63;
                    *((uint64 *)&wide_37 + 1) = vector_20.m256i_i64[3] ^ *((uint64 *)&wide_63 + 1);
                    *(uint128 *)vector_20.m256i_i8 = wide_36;
                    *(uint128 *)&vector_20.m256i_u64[2] = wide_37;
                    *(uint128 *)vector_19.m256i_i8 = JOIN128(vector_20.m256i_u64[1], wide_36) ^ JOIN128(vector_19.m256i_u64[1], wide_34);
                    *(uint128 *)&vector_19.m256i_u64[2] =
                        JOIN128(vector_20.m256i_u64[3], wide_37) ^ JOIN128(vector_19.m256i_u64[3], wide_35);
                    vector_21 = v256_pcmpgtb(vector_27, vector_20);
                    vector_22 = v256_paddb(vector_19, vector_19);
                    *(uint64 *)&wide_38 = vector_21.m256i_i64[0] & 0x1D1D1D1D1D1D1D1DLL;
                    *((uint64 *)&wide_38 + 1) = vector_21.m256i_i64[1] & *((uint64 *)&wide_16 + 1);
                    *(uint64 *)&wide_39 = vector_21.m256i_i64[2] & 0x1D1D1D1D1D1D1D1DLL;
                    *((uint64 *)&wide_39 + 1) = vector_21.m256i_i64[3] & *((uint64 *)&wide_17 + 1);
                    *(uint128 *)vector_21.m256i_i8 = wide_38;
                    *(uint128 *)&vector_21.m256i_u64[2] = wide_39;
                    *(uint64 *)&wide_40 = wide_64 ^ vector_22.m256i_i64[0];
                    *((uint64 *)&wide_40 + 1) = *((uint64 *)&wide_64 + 1) ^ vector_22.m256i_i64[1];
                    *(uint64 *)&wide_41 = wide_65 ^ vector_22.m256i_i64[2];
                    *((uint64 *)&wide_41 + 1) = *((uint64 *)&wide_65 + 1) ^ vector_22.m256i_i64[3];
                    *(uint128 *)vector_22.m256i_i8 = wide_40;
                    *(uint128 *)&vector_22.m256i_u64[2] = wide_41;
                    *(uint128 *)vector_21.m256i_i8 = JOIN128(vector_22.m256i_u64[1], wide_40) ^ JOIN128(vector_21.m256i_u64[1], wide_38);
                    *(uint128 *)&vector_21.m256i_u64[2] =
                        JOIN128(vector_22.m256i_u64[3], wide_41) ^ JOIN128(vector_21.m256i_u64[3], wide_39);
                    vector_23 = v256_pcmpgtb(vector_27, vector_22);
                    vector_24 = v256_paddb(vector_21, vector_21);
                    *(uint64 *)&wide_42 = vector_23.m256i_i64[0] & 0x1D1D1D1D1D1D1D1DLL;
                    *((uint64 *)&wide_42 + 1) = vector_23.m256i_i64[1] & *((uint64 *)&wide_16 + 1);
                    *(uint64 *)&wide_43 = vector_23.m256i_i64[2] & 0x1D1D1D1D1D1D1D1DLL;
                    *((uint64 *)&wide_43 + 1) = vector_23.m256i_i64[3] & *((uint64 *)&wide_17 + 1);
                    *(uint128 *)vector_23.m256i_i8 = wide_42;
                    *(uint128 *)&vector_23.m256i_u64[2] = wide_43;
                    *(uint64 *)&wide_44 = wide_66 ^ vector_24.m256i_i64[0];
                    *((uint64 *)&wide_44 + 1) = *((uint64 *)&wide_66 + 1) ^ vector_24.m256i_i64[1];
                    *(uint64 *)&wide_45 = wide_67 ^ vector_24.m256i_i64[2];
                    *((uint64 *)&wide_45 + 1) = *((uint64 *)&wide_67 + 1) ^ vector_24.m256i_i64[3];
                    *(uint128 *)vector_24.m256i_i8 = wide_44;
                    *(uint128 *)&vector_24.m256i_u64[2] = wide_45;
                    *(uint64 *)&wide_46 = wide_44 ^ wide_42;
                    *((uint64 *)&wide_46 + 1) = vector_24.m256i_i64[1] ^ vector_23.m256i_i64[1];
                    *(uint128 *)vector_23.m256i_i8 = wide_46;
                    *(uint128 *)&vector_23.m256i_u64[2] =
                        JOIN128(vector_24.m256i_u64[3], wide_45) ^ JOIN128(vector_23.m256i_u64[3], wide_43);
                    vector_25 = v256_pcmpgtb(vector_27, vector_24);
                    vector_26 = v256_paddb(vector_23, vector_23);
                    *(uint64 *)&wide_47 = vector_25.m256i_i64[0] & 0x1D1D1D1D1D1D1D1DLL;
                    *((uint64 *)&wide_47 + 1) = vector_25.m256i_i64[1] & *((uint64 *)&wide_16 + 1);
                    *(uint64 *)&wide_48 = vector_25.m256i_i64[2] & 0x1D1D1D1D1D1D1D1DLL;
                    *((uint64 *)&wide_48 + 1) = vector_25.m256i_i64[3] & *((uint64 *)&wide_17 + 1);
                    *(uint128 *)vector_25.m256i_i8 = wide_47;
                    *(uint128 *)&vector_25.m256i_u64[2] = wide_48;
                    *(uint64 *)&wide_51 = wide_20 ^ vector_26.m256i_i64[0];
                    *((uint64 *)&wide_51 + 1) = *((uint64 *)&wide_18 + 1) ^ vector_26.m256i_i64[1];
                    *(uint64 *)&wide_52 = wide_21 ^ vector_26.m256i_i64[2];
                    *((uint64 *)&wide_52 + 1) = *((uint64 *)&wide_19 + 1) ^ vector_26.m256i_i64[3];
                    wide_49 = wide_51;
                    wide_50 = wide_52;
                    *(uint64 *)&wide_53 = wide_20 ^ vector_26.m256i_i64[0] ^ wide_47;
                    *((uint64 *)&wide_53 + 1) = *((uint64 *)&wide_49 + 1) ^ vector_25.m256i_i64[1];
                    *(uint128 *)&pointer_6[i] = wide_53;
                    *(uint128 *)&pointer_6[i + 16] = JOIN128(*((uint64 *)&wide_50 + 1), (uint64)wide_21 ^ vector_26.m256i_i64[2]) ^
                                                     JOIN128(vector_25.m256i_u64[3], wide_48);
                }
            }
            value_95 = na;
            value_97 = value_357;
            value_98 = 0;
            do {
                value_99 = *(uint64 *)&vector_65.m256_f32[value_98 / 4];
                vector_11 = (Vec128)value_99;
                if ((value_94 & 0x80u) == 0LL)
                    vector_11 = AS(Vec128, 0u);
                wide_8 = 0u;
                if ((value_94 & 0x40) != 0)
                    wide_8 = *(uint64 *)&vector_65.m256_f32[value_98 / 4];
                wide_9 = 0u;
                if ((value_94 & 0x20) != 0)
                    wide_9 = *(uint64 *)&vector_65.m256_f32[value_98 / 4];
                wide_10 = 0u;
                if ((value_94 & 0x10) != 0)
                    wide_10 = *(uint64 *)&vector_65.m256_f32[value_98 / 4];
                wide_2 = 0u;
                if ((value_94 & 8) != 0)
                    wide_2 = *(uint64 *)&vector_65.m256_f32[value_98 / 4];
                wide_3 = 0u;
                if ((value_94 & 4) != 0)
                    wide_3 = *(uint64 *)&vector_65.m256_f32[value_98 / 4];
                wide_11 = 0u;
                if ((value_94 & 2) != 0)
                    wide_11 = *(uint64 *)&vector_65.m256_f32[value_98 / 4];
                if ((value_94 & 1) == 0)
                    value_99 = 0;
                vector_4 = v_paddb(vector_11, vector_11);
                vector_5 = v_pcmpgtb((Vec128)0LL, vector_11);
                wide_4 = *(uint128 *)&vector_4 ^ wide_8;
                vector_6 = v_pcmpgtb((Vec128)0LL, (Vec128)(*(uint128 *)&vector_4 ^ wide_8));
                vector_7 = (Vec128)(*(uint128 *)&PUT_DOWN(v_paddb((Vec128)(wide_4 ^ qr_code_block_ab9140 & *(uint128 *)&vector_5),
                                                                  (Vec128)(wide_4 ^ qr_code_block_ab9140 & *(uint128 *)&vector_5))) ^
                                    wide_9);
                vector_8 = (Vec128)(*(uint128 *)&PUT_DOWN(
                                        v_paddb((Vec128)(*(uint128 *)&vector_7 ^ qr_code_block_ab9140 & *(uint128 *)&vector_6),
                                                (Vec128)(*(uint128 *)&vector_7 ^ qr_code_block_ab9140 & *(uint128 *)&vector_6))) ^
                                    wide_10);
                wide_5 = *(uint128 *)&vector_8 ^ qr_code_block_ab9140 & *(uint128 *)&PUT_DOWN(v_pcmpgtb((Vec128)0LL, vector_7));
                vector_9 = (Vec128)(*(uint128 *)&PUT_DOWN(v_paddb((Vec128)wide_5, (Vec128)wide_5)) ^ wide_2);
                wide_6 = *(uint128 *)&vector_9 ^ qr_code_block_ab9140 & *(uint128 *)&PUT_DOWN(v_pcmpgtb((Vec128)0LL, vector_8));
                vector_10 = (Vec128)(*(uint128 *)&PUT_DOWN(v_paddb((Vec128)wide_6, (Vec128)wide_6)) ^ wide_3);
                wide_7 = *(uint128 *)&vector_10 ^ qr_code_block_ab9140 & *(uint128 *)&PUT_DOWN(v_pcmpgtb((Vec128)0LL, vector_9));
                vector_3 = v_pcmpgtb((Vec128)0LL, vector_10);
                vector_2 = (Vec128)(wide_11 ^ *(uint128 *)&PUT_DOWN(v_paddb((Vec128)wide_7, (Vec128)wide_7)));
                vector_3.m128i_i64[0] = v_paddb((Vec128)(*(uint128 *)&vector_2 ^ qr_code_block_ab9140 & *(uint128 *)&vector_3),
                                                (Vec128)(*(uint128 *)&vector_2 ^ qr_code_block_ab9140 & *(uint128 *)&vector_3))
                                            .m128i_u64[0];
                wide_1 = qr_code_block_ab9140 & *(uint128 *)&PUT_DOWN(v_pcmpgtb((Vec128)0LL, vector_2));
                vector_1.m128i_i64[0] = *(uint64 *)&pointer_6[value_98] ^ value_99 ^ vector_3.m128i_i64[0] ^ wide_1;
                *(uint64 *)&pointer_6[value_98] = vector_1.m128i_i64[0];
                value_98 += 8LL;
            } while (value_97 != value_98);
            value_96 = value_97;
            if ((uint32)value_97 != (uint32)na)
                goto LABEL_118;
        LABEL_95:
            value_92 = value_351;
            value_49 = value_361;
            text_1 = (char *)wide_107;
            pointer_7 = pointer_11;
            value_91 = value_350 + 1;
        } while (value_350 + 1 != value_351);
        value_89 = value_372;
        value_90 = value_353;
        value_79 = value_359;
        value_128 = value_369;
        value_129 = 0;
        value_130 = value_356;
        do {
            value_131 = 0;
            value_132 = pointer_7[value_129];
            if (value_128 == value_129)
                value_131 = value_79;
            ++value_129;
            value_133 = value_130 - value_131;
            AT(uint8, value_372, value_133) = value_132;
            value_130 = value_90 + value_133;
        } while (value_92 != value_129);
    LABEL_138:
        value_134 = value_356;
        if (value_349 || value_356 + value_370 < 0x80) {
            value_135 = value_354;
            value_80 = na;
            value_136 = value_364;
            value_137 = value_365;
            value_138 = 0;
            goto LABEL_149;
        }
        value_80 = na;
        value_139 = value_357;
        value_137 = value_365;
        if (value_49 < 0) {
            value_136 = value_364;
            value_141 = value_362;
            value_142 = 0;
            do {
                wide_12 = *(uint128 *)&text_1[value_142 + 15];
                vector_1 = *(Vec128 *)&text_1[value_142 - 1];
                wide_13 = *(uint128 *)&text_1[value_142 + 47];
                wide_1 = *(uint128 *)&text_1[value_142 + 31];
                wide_14 = *(uint128 *)&text_1[value_142 + 79];
                vector_2 = *(Vec128 *)&text_1[value_142 + 63];
                wide_15 = *(uint128 *)&text_1[value_142 + 111];
                vector_3 = *(Vec128 *)&text_1[value_142 + 95];
                *(Vec128 *)(value_137 + value_142 - 96) = vector_1;
                *(uint128 *)(value_137 + value_142 - 96 + 16) = wide_12;
                *(uint128 *)(value_137 + value_142 - 64) = wide_1;
                *(uint128 *)(value_137 + value_142 - 64 + 16) = wide_13;
                *(Vec128 *)(value_137 + value_142 - 32) = vector_2;
                *(uint128 *)(value_137 + value_142 - 32 + 16) = wide_14;
                AT(Vec128, value_137, value_142) = vector_3;
                *(uint128 *)(value_137 + value_142 + 16) = wide_15;
                value_142 += 128;
            } while (value_141 != value_142);
            if ((uint32)value_141 != (uint32)na) {
                value_140 = value_362;
                if ((na & 0x78) == 0) {
                    value_135 = value_354 + value_367;
                    value_138 = value_362;
                    goto LABEL_149;
                }
                goto LABEL_146;
            }
        } else {
            value_136 = value_364;
            value_140 = 0;
        LABEL_146:
            value_143 = value_366;
            value_135 = value_139 + value_354;
            do {
                AT(uint64, value_143, value_140) = *(uint64 *)&pointer_6[value_140];
                value_140 += 8LL;
            } while (value_139 != value_140);
            value_137 = value_365;
            value_134 = value_356;
            value_138 = value_139;
            if ((uint32)value_139 != (uint32)na) {
            LABEL_149:
                pointer_8 = (uint8 *)(value_89 + value_135);
                do {
                    value_144 = pointer_6[value_138++];
                    *pointer_8 = value_144;
                    pointer_8 += value_136;
                } while (value_80 != value_138);
            }
        }
        value_85 = value_134 + 1;
        value_82 = value_137 + 1;
        pointer_11 += LOW_INT32(vector_67.m256_f32[0]);
        value_84 = value_354 + 1;
        value_83 = value_366 + 1;
    } while ((uint32)value_85 != value_90);
LABEL_172:
    pointer_9 = s;
    initializeFunctionModules((void *)(uint32)value_340, s);
    if ((uint32)value_340 >= 2) {
        value_146 = (uint8)((uint8)value_340 / 7u + 2) * (-25 * (uint8)((uint8)value_340 / 7u + 2) + 10);
        value_147 = value_368 + value_146 + 83;
        value_148 = value_368 + value_146 + 119;
        if ((uint32)value_340 >= 7)
            value_148 = value_147;
        value_342 = value_148;
    }
    if ((uint32)(value_342 - 208) >= 0x7301)
        goto LABEL_389;
    value_149 = *s;
    if ((uint8)(*s - 21) >= 0x9Du)
    LABEL_383:
        ((void __noreturn (*)())assert_fail)("qrcodegen_getSize", "../vendor/qrcodegen/qrcodegen.c", 758,
                                             "(qrcodegen_VERSION_MIN * 4 + 17) <= result && result <= (qrcodegen_VERSION_MAX * 4 + 17)",
                                             *(double *)vector_1.m128i_i64);
    nb = *s;
    LOW32(value_150) = value_149 - 1;
    LOW32(value_350) = value_150;
    value_343 = value_342 & 0x7FF8;
    value_151 = 0;
    do {
        if ((uint32)value_150 == 6)
            LOW32(value_150) = 5;
        if ((uint32)value_150 >= value_149)
        LABEL_376:
            ((void __noreturn (*)())assert_fail)("getModuleBounded", "../vendor/qrcodegen/qrcodegen.c", 774,
                                                 "21 <= qrsize && qrsize <= 177 && 0 <= x && x < qrsize && 0 <= y && y < qrsize",
                                                 *(double *)vector_1.m128i_i64);
        value_152 = value_350;
        value_153 = 0;
        do {
            value_155 = value_153;
            if ((((uint8)value_150 + 1) & 2) == 0)
                value_155 = value_152;
            if (value_155 >= value_149)
                goto LABEL_376;
            value_156 = value_149 * value_155;
            value_157 = (uint32)(value_156 + value_150) >> 3;
            value_158 = pointer_9[value_157 + 1];
            if (_bittest(&value_158, ((uint8)value_156 + (uint8)value_150) & 7) || value_151 >= value_343) {
                pointer_10 = s;
            } else {
                value_159 = 1 << ((value_156 + value_150) & 7);
                value_145 = value_159;
                LOW8(value_145) = value_158 & ~(uint8)value_159;
                value_160 = *(uint8 *)(value_372 + (value_151 >> 3));
                value_161 = value_159 | value_158;
                value_162 = value_145;
                if (_bittest(&value_160, ~(uint8)value_151 & 7))
                    value_162 = value_161;
                pointer_10 = s;
                ++value_151;
                s[value_157 + 1] = value_162;
            }
            value_163 = value_150 - 1 + value_156;
            value_164 = value_163 >> 3;
            value_165 = (uint8)pointer_10[value_164 + 1];
            if (_bittest(&value_165, value_163 & 7) || value_151 >= value_343) {
                pointer_9 = s;
            } else {
                value_166 = value_163 & 7;
                value_145 = (uint32)(1 << value_166);
                value_167 = *(uint8 *)(value_372 + (value_151 >> 3));
                LOW8(value_145) = value_165 & ~(uint8)value_145;
                value_168 = (1 << value_166) | value_165;
                pointer_9 = s;
                value_154 = _bittest(&value_167, ~(uint8)value_151 & 7);
                value_169 = value_145;
                if (value_154)
                    value_169 = value_168;
                ++value_151;
                s[value_164 + 1] = value_169;
            }
            ++value_153;
            value_154 = value_152-- != 0;
        } while (value_154);
        value_88 = (int)value_150 <= 2;
        value_150 = (uint32)(value_150 - 2);
    } while (!value_88);
    if (value_151 != value_343)
        ((void __noreturn (*)())assert_fail)("drawCodewords", "../vendor/qrcodegen/qrcodegen.c", 601, "i == dataLen * 8", value_145,
                                             value_150, *(double *)vector_1.m128i_i64);
    value_170 = value_149 - 7;
    value_171 = 7;
    value_172 = 7 * value_149 + 6;
    do {
        value_173 = value_172;
        value_174 = value_172;
        value_172 += 2 * value_149;
        pointer_9[(value_174 >> 3) + 1] &= ~(uint8)(1 << (value_173 & 7));
        value_175 = 6 * value_149 + value_171;
        value_171 += 2;
        pointer_9[(value_175 >> 3) + 1] &= ~(uint8)(1 << (value_175 & 7));
    } while (value_171 < value_170);
    value_176 = -4;
    value_177 = -7;
    value_178 = -value_149;
    LOW32(value_350) = value_149 - 8;
    value_179 = value_149 * (uint32)value_350;
    do {
        value_180 = value_176 + 3;
        value_181 = -value_176;
        if (value_176 > 0)
            value_181 = value_176;
        if (nb >= 8u && value_180 < value_149 && value_181 < 5)
            pointer_9[(((uint32)value_350 + value_149 * value_180) >> 3) + 1] &= ~(uint8)(1 << ((value_350 + value_149 * value_180) & 7));
        for (j = 0; j != 8; ++j) {
            value_182 = 3 - j;
            if ((int)(3 - j) < 0)
                value_182 = j - 3;
            if (value_181 > value_182)
                value_182 = value_181;
            if (value_182 == 4 || value_182 == 2) {
                if (value_180 < value_149 && j < value_149)
                    s[((value_178 + j) >> 3) + 1] &= ~(uint8)(1 << ((value_178 + j) & 7));
                if ((int)(j + value_170) >= 0 && value_180 < value_149 && j + value_170 < value_149)
                    s[((value_177 + j) >> 3) + 1] &= ~(uint8)(1 << ((value_177 + j) & 7));
                if (j < value_149 && value_176 + (uint32)value_149 - 4 < value_149)
                    s[((value_179 + j) >> 3) + 1] &= ~(uint8)(1 << ((value_179 + j) & 7));
            }
        }
        pointer_9 = s;
        ++value_176;
        value_177 += value_149;
        value_179 += value_149;
        value_178 += value_149;
    } while (value_176 != 5);
    if ((uint32)value_340 != 1) {
        value_183 = ((uint64)(613566757 * value_363) >> 32) + ((uint32)(value_340 - ((uint64)(613566757 * value_363) >> 32)) >> 1);
        value_184 = value_183 & 0xFFFFFFFC;
        value_185 = value_183 >> 2;
        value_186 = value_185 + 2;
        value_187 = value_185 + 2;
        value_350 = (uint32)(value_185 + 1);
        value_188 = value_352;
        value_189 = 2 * ((3 * (int)value_185 + LOW32(vector_66.m256_f32[0])) / (value_184 + 4));
        do {
            *((uint8 *)&value_348 + value_187-- + 3) = value_188;
            value_188 -= value_189;
        } while (value_187 > 1);
        value_190 = 0;
        LOW8(vector_65.m256_f32[0]) = 6;
        value_352 = value_186;
        value_191 =
            (uint32)(((uint64)(613566757 * value_363) >> 32) + ((uint32)(value_340 - ((uint64)(613566757 * value_363) >> 32)) >> 1)) >> 2;
        value_192 = value_191 + 2;
        value_193 = value_191 + 1;
        value_344 = value_192;
        do {
            value_194 = value_350 ^ value_190;
            value_195 = 0;
            do {
                if ((uint32)value_190 | (uint32)value_195 && value_190 | value_195 ^ value_193 && value_195 | value_194) {
                    value_196 = *((uint8 *)vector_65.m256_f32 + value_195);
                    value_197 = value_196 - 1;
                    if (value_197 >= value_149)
                        goto LABEL_377;
                    value_198 = *((uint8 *)vector_65.m256_f32 + value_190);
                    if (!*((uint8 *)vector_65.m256_f32 + value_190))
                        goto LABEL_377;
                    value_199 = value_198 - 1;
                    if (value_198 - 1 >= (uint32)value_149)
                        goto LABEL_377;
                    value_200 = value_149 * value_197;
                    value_201 = value_194;
                    s[((uint32)(value_200 + value_199) >> 3) + 1] &= ~(uint8)(1 << ((value_200 + value_199) & 7));
                    if ((uint8)value_198 >= nb)
                        goto LABEL_377;
                    s[((uint32)(value_200 + value_198) >> 3) + 1] &= ~(uint8)(1 << ((value_200 + value_198) & 7));
                    value_202 = value_198 + 1;
                    if (value_198 + 1 >= (uint32)value_149)
                        goto LABEL_377;
                    s[((uint32)(value_202 + value_200) >> 3) + 1] &= ~(uint8)(1 << ((value_202 + value_200) & 7));
                    if (value_196 >= nb)
                        goto LABEL_377;
                    value_203 = value_196 + 1;
                    value_204 = value_149 * value_196;
                    s[((uint32)(value_204 + value_199) >> 3) + 1] &= ~(uint8)(1 << ((value_204 + value_199) & 7));
                    s[((uint32)(value_204 + value_198) >> 3) + 1] |= 1 << ((value_204 + value_198) & 7);
                    s[((uint32)(value_202 + value_204) >> 3) + 1] &= ~(uint8)(1 << ((value_202 + value_204) & 7));
                    if (value_203 >= value_149)
                        goto LABEL_377;
                    value_205 = value_149 * value_203;
                    value_206 = value_205 + value_199;
                    value_207 = value_205 + value_198;
                    value_208 = value_202 + value_205;
                    value_194 = value_201;
                    value_192 = value_344;
                    value_209 = value_206;
                    value_210 = 1 << (value_206 & 7);
                    pointer_9 = s;
                    s[(value_209 >> 3) + 1] &= ~(uint8)value_210;
                    s[(value_207 >> 3) + 1] &= ~(uint8)(1 << (value_207 & 7));
                    s[(value_208 >> 3) + 1] &= ~(uint8)(1 << (value_208 & 7));
                }
                ++value_195;
            } while (value_192 != value_195);
            ++value_190;
        } while (value_190 != value_352);
        if ((uint32)value_340 >= 7) {
            value_211 = (2 * (((uint32)value_340 << 7) ^ (7973 * ((uint32)value_340 >> 5)))) ^
                        (7973 * ((((uint32)value_340 << 7) ^ (7973 * ((uint32)value_340 >> 5))) >> 11));
            value_212 =
                (2 * ((2 * value_211) ^ (7973 * (value_211 >> 11)))) ^ (7973 * (((2 * value_211) ^ (7973 * (value_211 >> 11))) >> 11));
            value_213 = (value_363 << 12) | (2 * ((2 * value_212) ^ (7973 * (value_212 >> 11)))) ^
                                                (7973 * (((2 * value_212) ^ (7973 * (value_212 >> 11))) >> 11));
            if (value_213 >= 0x40000)
                ((void __noreturn (*)())assert_fail)("drawLightFunctionModules", "../vendor/qrcodegen/qrcodegen.c", 501, "bits >> 18 == 0",
                                                     1, *(double *)vector_1.m128i_i64);
            if (nb < 0xBu)
            LABEL_377:
                ((void __noreturn (*)())assert_fail)("setModuleBounded", "../vendor/qrcodegen/qrcodegen.c", 783,
                                                     "21 <= qrsize && qrsize <= 177 && 0 <= x && x < qrsize && 0 <= y && y < qrsize", 1,
                                                     *(double *)vector_1.m128i_i64);
            value_214 = value_149 - 11;
            value_215 = 0;
            value_216 = value_149 * (value_149 - 10);
            value_217 = value_149 * (value_149 - 9);
            value_218 = value_149 * value_214;
            do {
                value_219 = value_214 >> 3;
                value_220 = pointer_9[value_219 + 1];
                value_221 = (1 << (value_214 & 7)) | value_220;
                value_222 = value_220 & ~(uint8)(1 << (value_214 & 7));
                if ((value_213 & 1) != 0)
                    value_222 = value_221;
                pointer_9[value_219 + 1] = value_222;
                value_223 = (uint32)(value_218 + value_215) >> 3;
                value_224 = pointer_9[value_223 + 1];
                value_225 = value_224 & ~(uint8)(1 << ((value_218 + value_215) & 7));
                value_226 = (1 << ((value_218 + value_215) & 7)) | value_224;
                if ((value_213 & 1) == 0)
                    value_226 = value_225;
                pointer_9[value_223 + 1] = value_226;
                value_227 = (value_214 + 1) >> 3;
                value_228 = pointer_9[value_227 + 1];
                value_229 = value_228 & ~(uint8)(1 << ((value_214 + 1) & 7));
                value_230 = (1 << ((value_214 + 1) & 7)) | value_228;
                if ((value_213 & 2) == 0)
                    value_230 = value_229;
                pointer_9[value_227 + 1] = value_230;
                value_231 = (uint32)(value_216 + value_215) >> 3;
                value_232 = pointer_9[value_231 + 1];
                value_233 = value_232 & ~(uint8)(1 << ((value_216 + value_215) & 7));
                value_234 = (1 << ((value_216 + value_215) & 7)) | value_232;
                if ((value_213 & 2) == 0)
                    value_234 = value_233;
                pointer_9[value_231 + 1] = value_234;
                value_235 = (value_214 + 2) >> 3;
                value_236 = pointer_9[value_235 + 1];
                value_237 = value_236 & ~(uint8)(1 << ((value_214 + 2) & 7));
                value_238 = (1 << ((value_214 + 2) & 7)) | value_236;
                if ((value_213 & 4) == 0)
                    value_238 = value_237;
                pointer_9[value_235 + 1] = value_238;
                value_239 = (uint32)(value_217 + value_215) >> 3;
                value_240 = pointer_9[value_239 + 1];
                value_241 = value_240 & ~(uint8)(1 << ((value_217 + value_215) & 7));
                value_242 = (1 << ((value_217 + value_215) & 7)) | value_240;
                if ((value_213 & 4) == 0)
                    value_242 = value_241;
                value_213 >>= 3;
                ++value_215;
                value_214 += value_149;
                pointer_9[value_239 + 1] = value_242;
            } while (value_215 != 6);
        }
    }
    value_243 = value_372;
    initializeFunctionModules((void *)value_340, value_372);
    if ((uint32)value_355 != -1)
        goto LABEL_373;
    vector_29.m128i_i32[0] = 7;
    vector_29.m128i_i32[1] = 7;
    vector_29.m128i_i32[2] = 7;
    vector_29.m128i_i32[3] = 7;
    LOW32(wide_68) = 7;
    DWORD1(wide_68) = 7;
    DWORD2(wide_68) = 7;
    HIGH32(wide_68) = 7;
    vector_1 = vector_29;
    LOW32(wide_69) = 1;
    DWORD1(wide_69) = 1;
    DWORD2(wide_69) = 1;
    HIGH32(wide_69) = 1;
    LOW32(wide_70) = 1;
    DWORD1(wide_70) = 1;
    DWORD2(wide_70) = 1;
    HIGH32(wide_70) = 1;
    wide_1 = wide_69;
    value_244 = 0x7FFFFFFFFFFFFFFFLL;
    value_245 = 0;
    value_355 = 0xFFFFFFFFLL;
    *(Vec128 *)vector_67.m256_f32 = vector_29;
    *(uint128 *)&vector_67.m256_f32[4] = wide_68;
    *(uint128 *)vector_66.m256_f32 = wide_69;
    *(uint128 *)&vector_66.m256_f32[4] = wide_70;
    while (2) {
        value_356 = value_244;
        ((int64 (*)())applyMask)(value_243, pointer_9, (uint32)value_245, *(double *)vector_1.m128i_i64, *(double *)&wide_1);
        value_354 = value_245;
        drawFormatBits((void *)value_348, (uint32)value_245, pointer_9);
        value_246 = *pointer_9;
        if ((uint8)(value_246 - 21) >= 0x9Du)
            goto LABEL_383;
        wide_73 = *(uint128 *)vector_67.m256_f32;
        wide_74 = *(uint128 *)&vector_67.m256_f32[4];
        wide_75 = *(uint128 *)vector_66.m256_f32;
        wide_76 = *(uint128 *)&vector_66.m256_f32[4];
        value_247 = 3 * value_246;
        value_248 = 0;
        value_249 = 0;
        value_250 = 0;
        wide_1 = 0u;
        nc = *pointer_9;
        do {
            value_252 = value_246;
            value_253 = value_248;
            value_254 = 0;
            value_255 = 0;
            value_256 = 0;
            memset(&vector_65, 0, 28);
            value_345 = value_248;
            do {
                value_258 = value_249;
                value_260 = pointer_9[(value_253 >> 3) + 1] & (1 << (value_253 & 7));
                if (((value_255 ^ (value_260 != 0)) & 1) != 0) {
                    vector_1.m128i_i64[0] = *(uint64 *)vector_65.m256_f32;
                    value_259 = value_256 == 0;
                    value_261 = 0;
                    if (value_259)
                        value_261 = nc;
                    *(uint64 *)&vector_65.m256_f32[5] = *(uint64 *)&vector_65.m256_f32[4];
                    value_256 = value_254 + value_261;
                    *(uint128 *)&vector_65.m256_f32[1] = *(uint128 *)vector_65.m256_f32;
                    LOW32(vector_65.m256_f32[0]) = value_256;
                    if (!value_255) {
                        if (LOW_INT32(vector_65.m256_f32[1]) > value_247)
                            goto LABEL_375;
                        value_257 = 0;
                        value_262 = 0;
                        if (LOW_INT32(vector_65.m256_f32[1]) > 0 && LOW32(vector_65.m256_f32[2]) == LOW32(vector_65.m256_f32[1])) {
                            value_257 = 0;
                            value_262 = 0;
                            if (*(uint64 *)&vector_65.m256_f32[3] ==
                                    JOIN64(LOW32(vector_65.m256_f32[1]), 3 * LOW32(vector_65.m256_f32[1])) &&
                                LOW32(vector_65.m256_f32[5]) == LOW32(vector_65.m256_f32[1])) {
                                value_262 = value_256 >= 4 * LOW32(vector_65.m256_f32[1]) &&
                                            LOW_INT32(vector_65.m256_f32[6]) >= LOW_INT32(vector_65.m256_f32[1]);
                                value_257 = LOW_INT32(vector_65.m256_f32[6]) >= 4 * LOW32(vector_65.m256_f32[1]) &&
                                            value_256 >= LOW_INT32(vector_65.m256_f32[1]);
                            }
                        }
                        value_258 += 40 * (value_257 + value_262);
                    }
                    value_259 = value_260 == 0;
                    value_254 = 1;
                    value_249 = value_258;
                    value_255 = !value_259;
                } else if (value_254 == 4) {
                    value_254 = 5;
                    value_249 = value_258 + 3;
                } else {
                    value_264 = __OFSUB__(value_254, 5);
                    value_263 = value_254 - 5 < 0;
                    ++value_254;
                    value_249 = (value_263 == value_264) + value_258;
                }
                ++value_253;
                --value_252;
            } while (value_252);
            if (value_255) {
                value_246 = nc;
                value_259 = value_256 == 0;
                value_265 = 0;
                if (value_259)
                    value_265 = nc;
                *(uint64 *)&vector_65.m256_f32[5] = *(uint64 *)&vector_65.m256_f32[4];
                value_256 = value_254 + value_265;
                value_254 = 0;
                *(uint128 *)&vector_65.m256_f32[1] = *(uint128 *)vector_65.m256_f32;
                LOW32(vector_65.m256_f32[0]) = value_256;
            } else {
                value_246 = nc;
            }
            vector_1.m128i_i64[0] = *(uint64 *)vector_65.m256_f32;
            value_266 = 0;
            if (!value_256)
                value_266 = value_246;
            *(uint64 *)&vector_65.m256_f32[5] = *(uint64 *)&vector_65.m256_f32[4];
            *(uint128 *)&vector_65.m256_f32[1] = *(uint128 *)vector_65.m256_f32;
            if (LOW_INT32(vector_65.m256_f32[1]) > value_247)
            LABEL_375:
                ((void __noreturn (*)())assert_fail)("finderPenaltyCountPatterns", "../vendor/qrcodegen/qrcodegen.c", 720,
                                                     "n <= qrsize * 3", *(double *)vector_1.m128i_i64);
            value_251 = 0;
            value_267 = 0;
            if (LOW_INT32(vector_65.m256_f32[1]) > 0 && LOW32(vector_65.m256_f32[2]) == LOW32(vector_65.m256_f32[1])) {
                value_251 = 0;
                value_267 = 0;
                if (*(uint64 *)&vector_65.m256_f32[3] == JOIN64(LOW32(vector_65.m256_f32[1]), 3 * LOW32(vector_65.m256_f32[1])) &&
                    LOW32(vector_65.m256_f32[5]) == LOW32(vector_65.m256_f32[1])) {
                    value_268 = value_266 + value_246 + value_254;
                    value_267 = value_268 >= 4 * LOW32(vector_65.m256_f32[1]) &&
                                LOW_INT32(vector_65.m256_f32[6]) >= LOW_INT32(vector_65.m256_f32[1]);
                    value_251 = LOW_INT32(vector_65.m256_f32[6]) >= 4 * LOW32(vector_65.m256_f32[1]) &&
                                value_268 >= LOW_INT32(vector_65.m256_f32[1]);
                }
            }
            ++value_250;
            value_249 += 40 * (value_251 + value_267);
            value_248 = value_246 + value_345;
        } while (value_250 != value_246);
        value_269 = 0;
        do {
            value_271 = value_246;
            value_272 = value_269;
            value_273 = 0;
            value_274 = 0;
            value_275 = 0;
            memset(&vector_65, 0, 28);
            do {
                value_277 = pointer_9[(value_272 >> 3) + 1] & (1 << (value_272 & 7));
                if (((value_274 ^ (value_277 != 0)) & 1) != 0) {
                    vector_1.m128i_i64[0] = *(uint64 *)vector_65.m256_f32;
                    value_259 = value_275 == 0;
                    value_278 = 0;
                    if (value_259)
                        value_278 = nc;
                    *(uint64 *)&vector_65.m256_f32[5] = *(uint64 *)&vector_65.m256_f32[4];
                    value_275 = value_273 + value_278;
                    *(uint128 *)&vector_65.m256_f32[1] = *(uint128 *)vector_65.m256_f32;
                    LOW32(vector_65.m256_f32[0]) = value_275;
                    if (!value_274) {
                        if (LOW_INT32(vector_65.m256_f32[1]) > value_247)
                            goto LABEL_375;
                        value_276 = 0;
                        value_279 = 0;
                        if (LOW_INT32(vector_65.m256_f32[1]) > 0 && LOW32(vector_65.m256_f32[2]) == LOW32(vector_65.m256_f32[1])) {
                            value_276 = 0;
                            value_279 = 0;
                            if (*(uint64 *)&vector_65.m256_f32[3] ==
                                    JOIN64(LOW32(vector_65.m256_f32[1]), 3 * LOW32(vector_65.m256_f32[1])) &&
                                LOW32(vector_65.m256_f32[5]) == LOW32(vector_65.m256_f32[1])) {
                                value_279 = value_275 >= 4 * LOW32(vector_65.m256_f32[1]) &&
                                            LOW_INT32(vector_65.m256_f32[6]) >= LOW_INT32(vector_65.m256_f32[1]);
                                value_276 = LOW_INT32(vector_65.m256_f32[6]) >= 4 * LOW32(vector_65.m256_f32[1]) &&
                                            value_275 >= LOW_INT32(vector_65.m256_f32[1]);
                            }
                        }
                        value_249 += 40 * (value_276 + value_279);
                    }
                    value_273 = 1;
                    value_274 = value_277 != 0;
                } else if (value_273 == 4) {
                    value_249 += 3LL;
                    value_273 = 5;
                } else {
                    value_264 = __OFSUB__(value_273, 5);
                    value_263 = value_273 - 5 < 0;
                    ++value_273;
                    value_249 += value_263 == value_264;
                }
                value_272 += nc;
                --value_271;
            } while (value_271);
            if (value_274) {
                value_246 = nc;
                value_259 = value_275 == 0;
                value_280 = 0;
                if (value_259)
                    value_280 = nc;
                *(uint64 *)&vector_65.m256_f32[5] = *(uint64 *)&vector_65.m256_f32[4];
                value_275 = value_273 + value_280;
                value_273 = 0;
                *(uint128 *)&vector_65.m256_f32[1] = *(uint128 *)vector_65.m256_f32;
                LOW32(vector_65.m256_f32[0]) = value_275;
            } else {
                value_246 = nc;
            }
            vector_1.m128i_i64[0] = *(uint64 *)vector_65.m256_f32;
            value_281 = 0;
            if (!value_275)
                value_281 = value_246;
            *(uint64 *)&vector_65.m256_f32[5] = *(uint64 *)&vector_65.m256_f32[4];
            *(uint128 *)&vector_65.m256_f32[1] = *(uint128 *)vector_65.m256_f32;
            if (LOW_INT32(vector_65.m256_f32[1]) > value_247)
                goto LABEL_375;
            value_270 = 0;
            value_282 = 0;
            if (LOW_INT32(vector_65.m256_f32[1]) > 0 && LOW32(vector_65.m256_f32[2]) == LOW32(vector_65.m256_f32[1])) {
                value_270 = 0;
                value_282 = 0;
                if (*(uint64 *)&vector_65.m256_f32[3] == JOIN64(LOW32(vector_65.m256_f32[1]), 3 * LOW32(vector_65.m256_f32[1])) &&
                    LOW32(vector_65.m256_f32[5]) == LOW32(vector_65.m256_f32[1])) {
                    value_283 = value_281 + value_246 + value_273;
                    value_282 = value_283 >= 4 * LOW32(vector_65.m256_f32[1]) &&
                                LOW_INT32(vector_65.m256_f32[6]) >= LOW_INT32(vector_65.m256_f32[1]);
                    value_270 = LOW_INT32(vector_65.m256_f32[6]) >= 4 * LOW32(vector_65.m256_f32[1]) &&
                                value_283 >= LOW_INT32(vector_65.m256_f32[1]);
                }
            }
            ++value_269;
            value_249 += 40 * (value_270 + value_282);
        } while (value_269 != value_246);
        if ((uint8)value_246 >= 2u) {
            value_324 = value_246 - 1;
            value_325 = 0;
            value_326 = 1;
            value_327 = value_246;
            value_328 = (value_246 - 1) & ~((int)(value_246 - 1) >> 31);
            do {
                ++value_325;
                if ((uint8)value_246 > 1u) {
                    value_329 = value_326;
                    value_330 = value_324;
                    value_331 = value_327;
                    do {
                        value_332 = pointer_9[((value_329 - 1) >> 3) + 1] & (1 << ((value_329 - 1) & 7));
                        value_333 = pointer_9[(value_329 >> 3) + 1];
                        if ((value_332 != 0) == _bittest(&value_333, value_329 & 7)) {
                            value_334 = pointer_9[(value_331 >> 3) + 1];
                            if ((value_332 != 0) == _bittest(&value_334, value_331 & 7)) {
                                value_335 = pointer_9[((value_331 + 1) >> 3) + 1];
                                if ((value_332 != 0) == _bittest(&value_335, (value_331 + 1) & 7))
                                    value_249 += 3LL;
                            }
                        }
                        ++value_331;
                        ++value_329;
                        --value_330;
                    } while (value_330);
                    value_246 = nc;
                }
                value_327 += value_246;
                value_326 += value_246;
            } while (value_325 != value_328);
        }
        value_284 = 0;
        LOW32(value_285) = 0;
        value_286 = 0;
        value_357 = value_249;
        LOW32(value_361) = value_246 & 0xFFFFFFF8;
        LOW32(pointer_11) = value_246 & 0xFFFFFFE0;
        while (2) {
            if ((uint8)value_246 < 8u) {
                value_287 = 0;
                goto LABEL_349;
            }
            value_288 = 0;
            LOW32(value_351) = value_284;
            LOW32(value_358) = value_285;
            vector_1.m128i_i32[0] = value_246 * value_284;
            if ((uint8)value_246 < 0x20u) {
            LABEL_346:
                *(uint128 *)vector_57.m256i_i8 = value_286;
                vector_57.m256i_i64[2] = 0;
                vector_57.m256i_i64[3] = 0;
                vector_58.m256i_i32[0] = vector_1.m128i_i32[0];
                vector_58.m256i_i32[1] = vector_1.m128i_i32[0];
                vector_58.m256i_i32[2] = vector_1.m128i_i32[0];
                vector_58.m256i_i32[3] = vector_1.m128i_i32[0];
                vector_58.m256i_i32[4] = vector_1.m128i_i32[0];
                vector_58.m256i_i32[5] = vector_1.m128i_i32[0];
                vector_58.m256i_i32[6] = vector_1.m128i_i32[0];
                vector_58.m256i_i32[7] = vector_1.m128i_i32[0];
                do {
                    value_309 = value_288;
                    value_288 += 8;
                    vector_59.m256i_i32[0] = value_309;
                    vector_59.m256i_i32[1] = value_309;
                    vector_59.m256i_i32[2] = value_309;
                    vector_59.m256i_i32[3] = value_309;
                    vector_59.m256i_i32[4] = value_309;
                    vector_59.m256i_i32[5] = value_309;
                    vector_59.m256i_i32[6] = value_309;
                    vector_59.m256i_i32[7] = value_309;
                    vector_60 = v256_paddd((Vec256)block_ae9080, v256_paddd(vector_58, vector_59));
                    vector_61 = v256_psrld(vector_60, 3);
                    wide_101 = *(uint128 *)vector_61.m256i_i8;
                    *(uint64 *)&wide_102 = *(uint64 *)vector_67.m256_f32 & vector_60.m256i_i64[0];
                    *((uint64 *)&wide_102 + 1) = *((uint64 *)&wide_73 + 1) & vector_60.m256i_i64[1];
                    *(uint64 *)&wide_103 = *(uint64 *)&vector_67.m256_f32[4] & vector_60.m256i_i64[2];
                    *((uint64 *)&wide_103 + 1) = *((uint64 *)&wide_74 + 1) & vector_60.m256i_i64[3];
                    *(uint128 *)vector_60.m256i_i8 = wide_102;
                    *(uint128 *)&vector_60.m256i_u64[2] = wide_103;
                    value_310 = (uint32)wide_101;
                    value_311 = DWORD1(wide_101);
                    value_312 = DWORD2(wide_101);
                    value_313 = HIGH32(wide_101);
                    wide_104 = *(uint128 *)&vector_61.m256i_u64[2];
                    vector_62 =
                        v256_pmovzxbd(v_pinsrb(v_pinsrb(v_pinsrb(v_pinsrb(v_pinsrb(v_pinsrb(v_pinsrb((Vec128)pointer_9[value_310 + 1],
                                                                                                     (Vec128)pointer_9[value_311 + 1], 1),
                                                                                            (Vec128)pointer_9[value_312 + 1], 2),
                                                                                   (Vec128)pointer_9[value_313 + 1], 3),
                                                                          (Vec128)pointer_9[(uint32)wide_104 + 1], 4),
                                                                 (Vec128)pointer_9[DWORD1(wide_104) + 1], 5),
                                                        (Vec128)pointer_9[DWORD2(wide_104) + 1], 6),
                                               (Vec128)pointer_9[HIGH32(wide_104) + 1], 7));
                    vector_3 = *(Vec128 *)vector_62.m256i_i8;
                    vector_63 = v256_psrlvd(vector_62, vector_60);
                    *(uint64 *)&wide_105 = wide_75 & vector_63.m256i_i64[0];
                    *((uint64 *)&wide_105 + 1) = *((uint64 *)&wide_75 + 1) & vector_63.m256i_i64[1];
                    *(uint64 *)&wide_106 = wide_76 & vector_63.m256i_i64[2];
                    *((uint64 *)&wide_106 + 1) = *((uint64 *)&wide_76 + 1) & vector_63.m256i_i64[3];
                    *(uint128 *)vector_63.m256i_i8 = wide_105;
                    *(uint128 *)&vector_63.m256i_u64[2] = wide_106;
                    vector_2.m128i_i64[0] = wide_105;
                    vector_57 = v256_paddd(vector_63, vector_57);
                } while ((uint32)value_361 != value_288);
                value_284 = value_351;
                LOW32(value_285) = value_358;
                value_287 = value_361;
                vector_64 = v_paddd(*(Vec128 *)vector_57.m256i_i8, *(Vec128 *)&vector_57.m256i_u64[2]);
                vector_1 = v_paddd(vector_64, v_pshufd(vector_64, 238));
                wide_1 = (int128)AS(long, v_pshufd(vector_1, 85));
                vector_1.m128i_i64[0] = v_paddd(vector_1, (Vec128)wide_1).m128i_u64[0];
                value_286 = vector_1.m128i_i32[0];
                if ((uint32)value_361 != value_246) {
                LABEL_349:
                    value_314 = value_246 - value_287;
                    value_315 = value_285 + value_287;
                    do {
                        value_316 = pointer_9[(value_315 >> 3) + 1];
                        value_286 += _bittest(&value_316, value_315++ & 7);
                        --value_314;
                    } while (value_314);
                }
            } else {
                wide_107 = value_246 * value_284;
                vector_30.m256i_i32[0] = value_246 * value_284;
                vector_30.m256i_i32[1] = value_246 * value_284;
                vector_30.m256i_i32[2] = value_246 * value_284;
                vector_30.m256i_i32[3] = value_246 * value_284;
                vector_30.m256i_i32[4] = value_246 * value_284;
                vector_30.m256i_i32[5] = value_246 * value_284;
                vector_30.m256i_i32[6] = value_246 * value_284;
                vector_30.m256i_i32[7] = value_246 * value_284;
                vector_3 = *(Vec128 *)vector_30.m256i_i8;
                vector_1.m128i_i64[0] = 0x1900000018LL;
                *(uint128 *)vector_31.m256i_i8 = value_286;
                vector_31.m256i_i64[2] = 0;
                vector_31.m256i_i64[3] = 0;
                *(uint128 *)vector_32.m256i_i8 = 0u;
                vector_32.m256i_i64[2] = 0;
                vector_32.m256i_i64[3] = 0;
                value_289 = 0;
                *(uint128 *)vector_33.m256i_i8 = 0u;
                vector_33.m256i_i64[2] = 0;
                vector_33.m256i_i64[3] = 0;
                *(uint128 *)vector_34.m256i_i8 = 0u;
                vector_34.m256i_i64[2] = 0;
                vector_34.m256i_i64[3] = 0;
                do {
                    value_290 = value_289;
                    value_289 += 32;
                    vector_35.m256i_i32[0] = value_290;
                    vector_35.m256i_i32[1] = value_290;
                    vector_35.m256i_i32[2] = value_290;
                    vector_35.m256i_i32[3] = value_290;
                    vector_35.m256i_i32[4] = value_290;
                    vector_35.m256i_i32[5] = value_290;
                    vector_35.m256i_i32[6] = value_290;
                    vector_35.m256i_i32[7] = value_290;
                    vector_36 = v256_paddd(vector_30, vector_35);
                    vector_37 = v256_paddd(vector_36, (Vec256)block_ae7e60);
                    vector_38 = v256_paddd(vector_36, (Vec256)qr_code_block_aec060);
                    vector_39 = v256_paddd((Vec256)block_ae9080, vector_36);
                    vector_40 = v256_paddd(vector_36, (Vec256)qr_code_block_ae9620);
                    vector_41 = v256_psrld(vector_39, 3);
                    wide_77 = *(uint128 *)vector_41.m256i_i8;
                    vector_42 = v256_psrld(vector_40, 3);
                    wide_78 = *(uint128 *)vector_42.m256i_i8;
                    *(uint64 *)&wide_79 = vector_39.m256i_i64[0] & *(uint64 *)vector_67.m256_f32;
                    *((uint64 *)&wide_79 + 1) = vector_39.m256i_i64[1] & *((uint64 *)&wide_73 + 1);
                    *(uint64 *)&wide_80 = vector_39.m256i_i64[2] & *(uint64 *)&vector_67.m256_f32[4];
                    *((uint64 *)&wide_80 + 1) = vector_39.m256i_i64[3] & *((uint64 *)&wide_74 + 1);
                    *(uint128 *)vector_39.m256i_i8 = wide_79;
                    *(uint128 *)&vector_39.m256i_u64[2] = wide_80;
                    *(uint64 *)&wide_81 = *(uint64 *)vector_67.m256_f32 & vector_40.m256i_i64[0];
                    *((uint64 *)&wide_81 + 1) = *((uint64 *)&wide_73 + 1) & vector_40.m256i_i64[1];
                    *(uint64 *)&wide_82 = *(uint64 *)&vector_67.m256_f32[4] & vector_40.m256i_i64[2];
                    *((uint64 *)&wide_82 + 1) = *((uint64 *)&wide_74 + 1) & vector_40.m256i_i64[3];
                    *(uint128 *)vector_40.m256i_i8 = wide_81;
                    *(uint128 *)&vector_40.m256i_u64[2] = wide_82;
                    value_291 = (uint32)wide_77;
                    value_292 = DWORD1(wide_77);
                    value_293 = DWORD2(wide_77);
                    value_294 = HIGH32(wide_77);
                    wide_83 = *(uint128 *)&vector_41.m256i_u64[2];
                    value_295 = (uint32)wide_83;
                    value_296 = DWORD1(wide_83);
                    value_297 = DWORD2(wide_83);
                    value_298 = HIGH32(wide_83);
                    vector_43 = v256_psrld(vector_37, 3);
                    wide_84 = *(uint128 *)vector_43.m256i_i8;
                    vector_44 = v256_psrld(vector_38, 3);
                    wide_85 = *(uint128 *)vector_44.m256i_i8;
                    *(uint64 *)&wide_86 = vector_37.m256i_i64[0] & *(uint64 *)vector_67.m256_f32;
                    *((uint64 *)&wide_86 + 1) = vector_37.m256i_i64[1] & *((uint64 *)&wide_73 + 1);
                    *(uint64 *)&wide_87 = vector_37.m256i_i64[2] & *(uint64 *)&vector_67.m256_f32[4];
                    *((uint64 *)&wide_87 + 1) = vector_37.m256i_i64[3] & *((uint64 *)&wide_74 + 1);
                    *(uint128 *)vector_37.m256i_i8 = wide_86;
                    *(uint128 *)&vector_37.m256i_u64[2] = wide_87;
                    *(uint64 *)&wide_88 = *(uint64 *)vector_67.m256_f32 & vector_38.m256i_i64[0];
                    *((uint64 *)&wide_88 + 1) = *((uint64 *)&wide_73 + 1) & vector_38.m256i_i64[1];
                    *(uint64 *)&wide_89 = *(uint64 *)&vector_67.m256_f32[4] & vector_38.m256i_i64[2];
                    *((uint64 *)&wide_89 + 1) = *((uint64 *)&wide_74 + 1) & vector_38.m256i_i64[3];
                    *(uint128 *)vector_38.m256i_i8 = wide_88;
                    *(uint128 *)&vector_38.m256i_u64[2] = wide_89;
                    wide_90 = *(uint128 *)&vector_43.m256i_u64[2];
                    value_299 = (uint32)wide_84;
                    value_300 = DWORD1(wide_84);
                    value_301 = (uint32)wide_90;
                    value_346 = DWORD2(wide_84);
                    value_341 = HIGH32(wide_84);
                    value_302 = (uint8)s[value_291 + 1];
                    value_303 = DWORD1(wide_90);
                    vector_45 = v_pinsrb((Vec128)value_302, (Vec128)(uint8)s[value_292 + 1], 1);
                    value_304 = DWORD2(wide_90);
                    vector_46 = v_pinsrb(vector_45, (Vec128)(uint8)s[value_293 + 1], 2);
                    value_305 = HIGH32(wide_90);
                    vector_47 = v_pinsrb(vector_46, (Vec128)(uint8)s[value_294 + 1], 3);
                    wide_91 = *(uint128 *)&vector_44.m256i_u64[2];
                    vector_48 =
                        v_pinsrb(v_pinsrb(v_pinsrb(vector_47, (Vec128)(uint8)s[value_295 + 1], 4), (Vec128)(uint8)s[value_296 + 1], 5),
                                 (Vec128)(uint8)s[value_297 + 1], 6);
                    value_352 = HIGH32(wide_85);
                    LOW32(value_299) = (uint8)s[value_299 + 1];
                    *(Vec128 *)vector_44.m256i_i8 = v_pinsrb(vector_48, (Vec128)(uint8)s[value_298 + 1], 7);
                    value_350 = (uint32)wide_91;
                    value_306 = (uint32)wide_78;
                    vector_49 = v_pinsrb(v_pinsrb(v_pinsrb(v_pinsrb((Vec128)(uint32)value_299, (Vec128)(uint8)s[value_300 + 1], 1),
                                                           (Vec128)(uint8)s[value_346 + 1], 2),
                                                  (Vec128)(uint8)s[value_341 + 1], 3),
                                         (Vec128)(uint8)s[value_301 + 1], 4);
                    value_347 = DWORD1(wide_78);
                    value_307 = DWORD2(wide_78);
                    vector_50 = v_pinsrb(v_pinsrb(vector_49, (Vec128)(uint8)s[value_303 + 1], 5), (Vec128)(uint8)s[value_304 + 1], 6);
                    value_308 = HIGH32(wide_78);
                    wide_92 = *(uint128 *)&vector_42.m256i_u64[2];
                    vector_51 = v256_psrlvd(v256_pmovzxbd(*(Vec128 *)vector_44.m256i_i8), vector_39);
                    vector_52 = v256_psrlvd(v256_pmovzxbd(v_pinsrb(vector_50, (Vec128)(uint8)s[value_305 + 1], 7)), vector_37);
                    vector_53 =
                        v256_psrlvd(v256_pmovzxbd(v_pinsrb(
                                        v_pinsrb(v_pinsrb(v_pinsrb(v_pinsrb(v_pinsrb(v_pinsrb((Vec128)(uint8)s[(uint32)wide_85 + 1],
                                                                                              (Vec128)(uint8)s[DWORD1(wide_85) + 1], 1),
                                                                                     (Vec128)(uint8)s[DWORD2(wide_85) + 1], 2),
                                                                            (Vec128)(uint8)s[HIGH32(wide_85) + 1], 3),
                                                                   (Vec128)(uint8)s[(uint32)wide_91 + 1], 4),
                                                          (Vec128)(uint8)s[DWORD1(wide_91) + 1], 5),
                                                 (Vec128)(uint8)s[DWORD2(wide_91) + 1], 6),
                                        (Vec128)(uint8)s[HIGH32(wide_91) + 1], 7)),
                                    vector_38);
                    pointer_9 = s;
                    vector_54 = v256_psrlvd(
                        v256_pmovzxbd(v_pinsrb(v_pinsrb(v_pinsrb(v_pinsrb(v_pinsrb(v_pinsrb(v_pinsrb((Vec128)(uint8)s[value_306 + 1],
                                                                                                     (Vec128)(uint8)s[value_347 + 1], 1),
                                                                                            (Vec128)(uint8)s[value_307 + 1], 2),
                                                                                   (Vec128)(uint8)s[value_308 + 1], 3),
                                                                          (Vec128)(uint8)s[(uint32)wide_92 + 1], 4),
                                                                 (Vec128)(uint8)s[DWORD1(wide_92) + 1], 5),
                                                        (Vec128)(uint8)s[DWORD2(wide_92) + 1], 6),
                                               (Vec128)(uint8)s[HIGH32(wide_92) + 1], 7)),
                        vector_40);
                    wide_75 = *(uint128 *)vector_66.m256_f32;
                    wide_76 = *(uint128 *)&vector_66.m256_f32[4];
                    *(uint64 *)&wide_93 = vector_51.m256i_i64[0] & *(uint64 *)vector_66.m256_f32;
                    *((uint64 *)&wide_93 + 1) = vector_51.m256i_i64[1] & *((uint64 *)&wide_75 + 1);
                    *(uint64 *)&wide_94 = vector_51.m256i_i64[2] & *(uint64 *)&vector_66.m256_f32[4];
                    *((uint64 *)&wide_94 + 1) = vector_51.m256i_i64[3] & *((uint64 *)&wide_76 + 1);
                    *(uint128 *)vector_51.m256i_i8 = wide_93;
                    *(uint128 *)&vector_51.m256i_u64[2] = wide_94;
                    *(uint64 *)&wide_95 = vector_52.m256i_i64[0] & *(uint64 *)vector_66.m256_f32;
                    *((uint64 *)&wide_95 + 1) = vector_52.m256i_i64[1] & *((uint64 *)&wide_75 + 1);
                    *(uint64 *)&wide_96 = vector_52.m256i_i64[2] & *(uint64 *)&vector_66.m256_f32[4];
                    *((uint64 *)&wide_96 + 1) = vector_52.m256i_i64[3] & *((uint64 *)&wide_76 + 1);
                    *(uint128 *)vector_52.m256i_i8 = wide_95;
                    *(uint128 *)&vector_52.m256i_u64[2] = wide_96;
                    *(uint64 *)&wide_97 = *(uint64 *)vector_66.m256_f32 & vector_53.m256i_i64[0];
                    *((uint64 *)&wide_97 + 1) = *((uint64 *)&wide_75 + 1) & vector_53.m256i_i64[1];
                    *(uint64 *)&wide_98 = *(uint64 *)&vector_66.m256_f32[4] & vector_53.m256i_i64[2];
                    *((uint64 *)&wide_98 + 1) = *((uint64 *)&wide_76 + 1) & vector_53.m256i_i64[3];
                    *(uint128 *)vector_53.m256i_i8 = wide_97;
                    *(uint128 *)&vector_53.m256i_u64[2] = wide_98;
                    *(uint64 *)&wide_3 = wide_97;
                    *(uint64 *)&wide_99 = *(uint64 *)vector_66.m256_f32 & vector_54.m256i_i64[0];
                    *((uint64 *)&wide_99 + 1) = *((uint64 *)&wide_75 + 1) & vector_54.m256i_i64[1];
                    *(uint64 *)&wide_100 = *(uint64 *)&vector_66.m256_f32[4] & vector_54.m256i_i64[2];
                    *((uint64 *)&wide_100 + 1) = *((uint64 *)&wide_76 + 1) & vector_54.m256i_i64[3];
                    *(uint128 *)vector_54.m256i_i8 = wide_99;
                    *(uint128 *)&vector_54.m256i_u64[2] = wide_100;
                    *(uint64 *)&wide_2 = wide_99;
                    vector_31 = v256_paddd(vector_51, vector_31);
                    vector_32 = v256_paddd(vector_52, vector_32);
                    vector_33 = v256_paddd(vector_53, vector_33);
                    wide_71 = *(uint128 *)vector_33.m256i_i8;
                    vector_34 = v256_paddd(vector_54, vector_34);
                    wide_72 = *(uint128 *)vector_34.m256i_i8;
                } while ((uint32)pointer_11 != value_289);
                value_246 = nc;
                vector_55 = v256_paddd(vector_34, v256_paddd(vector_33, v256_paddd(vector_32, vector_31)));
                vector_56 = v_paddd(*(Vec128 *)vector_55.m256i_i8, *(Vec128 *)&vector_55.m256i_u64[2]);
                wide_1 = (int128)AS(long, v_paddd(vector_56, v_pshufd(vector_56, 238)));
                vector_2 = v_pshufd((Vec128)wide_1, 85);
                *(uint64 *)&wide_1 = v_paddd((Vec128)wide_1, vector_2).m128i_u64[0];
                value_286 = wide_1;
                if ((uint32)pointer_11 != nc) {
                    vector_1.m128i_i64[0] = wide_107;
                    value_249 = value_357;
                    value_284 = value_351;
                    LOW32(value_285) = value_358;
                    value_288 = (int)pointer_11;
                    value_287 = (int)pointer_11;
                    if ((nc & 0x18) == 0)
                        goto LABEL_349;
                    goto LABEL_346;
                }
                value_249 = value_357;
                value_284 = value_351;
                LOW32(value_285) = value_358;
            }
            ++value_284;
            value_285 = value_246 + (uint32)value_285;
            if (value_284 != value_246)
                continue;
            break;
        }
        value_317 = value_246 * value_246;
        value_318 = 20LL * (int)value_286;
        value_319 = 5LL * (uint32)(2 * value_317);
        value_320 = value_318 - value_319;
        value_88 = value_319 < value_318;
        value_321 = value_319 - value_318;
        if (value_88)
            value_321 = value_320;
        value_322 = value_317 + value_321 - 1;
        if (HIGH32(value_322))
            value_323 = value_322 / value_317;
        else
            value_323 = (uint32)value_322 / (uint32)value_317;
        value_336 = value_355;
        if (value_323 - 1 >= 0xA)
            ((void __noreturn (*)())assert_fail)("getPenaltyScore", "../vendor/qrcodegen/qrcodegen.c", 709, "0 <= k && k <= 9", value_285,
                                                 *(double *)vector_1.m128i_i64, *(double *)&wide_1, *(double *)vector_2.m128i_i64,
                                                 *(double *)vector_3.m128i_i64, *(double *)&wide_71, *(double *)&wide_72,
                                                 *(double *)&wide_2, *(double *)&wide_3);
        value_244 = value_356;
        value_337 = value_249 + (uint32)(10 * value_323 - 10);
        if (value_337 >= 0x2732B9)
            ((void __noreturn (*)())assert_fail)("getPenaltyScore", "../vendor/qrcodegen/qrcodegen.c", 711,
                                                 "0 <= result && result <= 2568888L", value_285, *(double *)vector_1.m128i_i64,
                                                 *(double *)&wide_1, *(double *)vector_2.m128i_i64, *(double *)vector_3.m128i_i64,
                                                 *(double *)&wide_71, *(double *)&wide_72, *(double *)&wide_2, *(double *)&wide_3);
        value_338 = value_354;
        value_243 = value_372;
        if (value_337 < value_356) {
            value_244 = value_337;
            value_336 = (uint32)value_354;
        }
        value_355 = value_336;
        ((int64 (*)())applyMask)(value_372, pointer_9, (uint32)value_354, *(double *)vector_1.m128i_i64, *(double *)&wide_1);
        value_245 = (uint32)(value_338 + 1);
        if ((uint32)value_245 != 8)
            continue;
        break;
    }
LABEL_373:
    value_339 = value_355;
    if ((uint32)value_355 >= 8)
        ((void __noreturn (*)())assert_fail)("qrcodegen_encodeSegmentsAdvanced", "../vendor/qrcodegen/qrcodegen.c", 283,
                                             "0 <= (int)mask && (int)mask <= 7", *(double *)vector_1.m128i_i64);
    ((int64 (*)())applyMask)(value_372, pointer_9, (uint32)value_355, *(double *)vector_1.m128i_i64, *(double *)&wide_1);
    drawFormatBits((void *)value_348, value_339, pointer_9);
    return 1;
}

// Packs a string of digits into a numeric QR data segment.
int64 qrcodegen_makeNumeric(int64 arg_1, const char *text_1, void *pointer_1) {
    uint64 value_1;
    uint32 value_2, value_5, value_16;
    char value_3, value_8, value_13;
    int value_4, value_6, value_9, value_10, value_11, value_12, value_14;
    uint8 value_7;
    bool value_15;
    char *text_2;

    if (!text_1)
        assert_fail("qrcodegen_makeNumeric", "../vendor/qrcodegen/qrcodegen.c", 894, "digits != NULL");
    value_1 = strlen(text_1);
    *(uint32 *)arg_1 = 1;
    if (value_1 > 0x2666)
        assert_fail("qrcodegen_makeNumeric", "../vendor/qrcodegen/qrcodegen.c", 899, "bitLen != LENGTH_OVERFLOW");
    AT(uint32, arg_1, 4) = value_1;
    value_2 = (10 * (int)value_1 + 2) / 3u;
    if (value_1)
        memset(pointer_1, 0, (value_2 + 7) >> 3);
    value_3 = *text_1;
    if (*text_1) {
        value_16 = value_2;
        text_2 = text_1 + 1;
        value_4 = 0;
        value_5 = 0;
        value_6 = 0;
        do {
            value_7 = value_3 - 48;
            if (value_7 >= 0xAu) {
                AT(uint32, arg_1, 16) = value_6;
                assert_fail("qrcodegen_makeNumeric", "../vendor/qrcodegen/qrcodegen.c", 909, "'0' <= c && c <= '9'");
            }
            ++value_4;
            value_5 = value_7 + 10 * value_5;
            if (value_4 == 3) {
                if (value_5 > 0x3FF) {
                    AT(uint32, arg_1, 16) = value_6;
                LABEL_24:
                    assert_fail("appendBitsToBuffer", "../vendor/qrcodegen/qrcodegen.c", 189,
                                "0 <= numBits && numBits <= 16 && (unsigned long)val >> numBits == 0");
                }
                value_8 = ~(uint8)value_6 & 7;
                *((uint8 *)pointer_1 + (value_6 >> 3)) |= value_5 >> 9 << value_8;
                *((uint8 *)pointer_1 + ((value_6 + 1) >> 3)) |= ((value_5 >> 8) & 1) << (~(value_6 + 1) & 7);
                *((uint8 *)pointer_1 + ((value_6 + 2) >> 3)) |= ((value_5 >> 7) & 1) << (~(value_6 + 2) & 7);
                *((uint8 *)pointer_1 + ((value_6 + 3) >> 3)) |= ((value_5 >> 6) & 1) << (~(value_6 + 3) & 7);
                *((uint8 *)pointer_1 + ((value_6 + 4) >> 3)) |= ((value_5 >> 5) & 1) << (~(value_6 + 4) & 7);
                *((uint8 *)pointer_1 + ((value_6 + 5) >> 3)) |= ((value_5 >> 4) & 1) << (~(value_6 + 5) & 7);
                value_9 = (value_5 >> 2) & 1;
                *((uint8 *)pointer_1 + ((value_6 + 6) >> 3)) |= ((value_5 >> 3) & 1) << (~(value_6 + 6) & 7);
                value_10 = ((value_5 >> 1) & 1) << value_8;
                value_4 = 0;
                *((uint8 *)pointer_1 + ((value_6 + 7) >> 3)) |= value_9 << (~(value_6 + 7) & 7);
                *((uint8 *)pointer_1 + ((value_6 + 8) >> 3)) |= value_10;
                value_11 = value_6 + 9;
                value_6 += 10;
                *((uint8 *)pointer_1 + (value_11 >> 3)) |= (value_7 & 1) << (~(uint8)value_11 & 7);
                value_5 = 0;
            }
            value_3 = *text_2++;
        } while (value_3);
        AT(uint32, arg_1, 16) = value_6;
        if (value_4 <= 0) {
            if (value_6 == value_16)
                goto LABEL_19;
        LABEL_21:
            assert_fail("qrcodegen_makeNumeric", "../vendor/qrcodegen/qrcodegen.c", 920, "result.bitLength == bitLen");
        }
        value_12 = 3 * value_4;
        if ((uint64)value_5 >> (3 * (uint8)value_4 + 1))
            goto LABEL_24;
        value_2 = value_16;
        do {
            value_13 = value_6;
            value_14 = value_6++;
            *((uint8 *)pointer_1 + (value_14 >> 3)) |= ((value_5 >> value_12) & 1) << (~value_13 & 7);
            value_15 = value_12 == -1 || value_12 == 0;
            --value_12;
        } while (!value_15);
    } else {
        value_6 = 0;
    }
    AT(uint32, arg_1, 16) = value_6;
    if (value_6 != value_2)
        goto LABEL_21;
LABEL_19:
    AT(uint64, arg_1, 8) = pointer_1;
    return arg_1;
}

// Packs text into an alphanumeric QR data segment.
uint32 *qrcodegen_makeAlphanumeric(uint32 *pointer_1, const char *text_1, void *pointer_2) {
    uint64 value_2, value_3;
    char value_4, value_11;
    int value_5, value_7, value_8, value_9, value_12, value_13, value_14, value_15, value_16;
    uint32 value_6, value_10;
    uint32 *value_1;
    char *text_2;
    void *pointer_3;

    if (!text_1)
        assert_fail("qrcodegen_makeAlphanumeric", "../vendor/qrcodegen/qrcodegen.c", 928, "text != NULL");
    value_1 = pointer_1;
    value_2 = strlen(text_1);
    *pointer_1 = 2;
    if (value_2 > 0x1745)
        assert_fail("qrcodegen_makeAlphanumeric", "../vendor/qrcodegen/qrcodegen.c", 933, "bitLen != LENGTH_OVERFLOW");
    pointer_1[1] = value_2;
    value_3 = (11 * value_2 + 1) >> 1;
    if (value_3)
        memset(pointer_2, 0, (value_3 + 7) >> 3);
    value_4 = *text_1;
    if (*text_1) {
        text_2 = text_1 + 1;
        value_5 = 0;
        value_6 = 0;
        value_7 = 0;
        value_16 = value_3;
        do {
            value_8 = value_5;
            pointer_3 = memchr("0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ $%*+-./:", value_4, 0x2Eu);
            if (!pointer_3) {
                pointer_1[4] = value_7;
                assert_fail("qrcodegen_makeAlphanumeric", "../vendor/qrcodegen/qrcodegen.c", 943, "temp != NULL");
            }
            value_9 = 9 * value_6;
            value_10 = (uint32)pointer_3 - AS(uint32, "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ $%*+-./:");
            value_5 = 1;
            value_6 = 5 * value_9 + value_10;
            if (value_8 == 1) {
                if (value_6 > 0x7FF) {
                    pointer_1[4] = value_7;
                LABEL_22:
                    assert_fail("appendBitsToBuffer", "../vendor/qrcodegen/qrcodegen.c", 189,
                                "0 <= numBits && numBits <= 16 && (unsigned long)val >> numBits == 0");
                }
                value_11 = ~(uint8)value_7 & 7;
                *((uint8 *)pointer_2 + (value_7 >> 3)) |= value_6 >> 10 << value_11;
                *((uint8 *)pointer_2 + ((value_7 + 1) >> 3)) |= ((value_6 >> 9) & 1) << (~(value_7 + 1) & 7);
                *((uint8 *)pointer_2 + ((value_7 + 2) >> 3)) |= ((value_6 >> 8) & 1) << (~(value_7 + 2) & 7);
                *((uint8 *)pointer_2 + ((value_7 + 3) >> 3)) |= ((value_6 >> 7) & 1) << (~(value_7 + 3) & 7);
                *((uint8 *)pointer_2 + ((value_7 + 4) >> 3)) |= ((value_6 >> 6) & 1) << (~(value_7 + 4) & 7);
                *((uint8 *)pointer_2 + ((value_7 + 5) >> 3)) |= ((value_6 >> 5) & 1) << (~(value_7 + 5) & 7);
                *((uint8 *)pointer_2 + ((value_7 + 6) >> 3)) |= ((value_6 >> 4) & 1) << (~(value_7 + 6) & 7);
                *((uint8 *)pointer_2 + ((value_7 + 7) >> 3)) |= ((value_6 >> 3) & 1) << (~(value_7 + 7) & 7);
                *((uint8 *)pointer_2 + ((value_7 + 8) >> 3)) |= ((value_6 >> 2) & 1) << value_11;
                *((uint8 *)pointer_2 + ((value_7 + 9) >> 3)) |= ((value_6 >> 1) & 1) << (~(value_7 + 9) & 7);
                value_12 = value_7 + 10;
                value_7 += 11;
                value_13 = (value_6 & 1) << (~(uint8)value_12 & 7);
                value_6 = 0;
                *((uint8 *)pointer_2 + (value_12 >> 3)) |= value_13;
                value_5 = 0;
            }
            value_4 = *text_2++;
        } while (value_4);
        pointer_1[4] = value_7;
        if (value_8 == 1) {
            value_1 = pointer_1;
            LOW32(value_3) = value_16;
            goto LABEL_18;
        }
        LOW32(value_3) = value_16;
        if (value_6 > 0x3F)
            goto LABEL_22;
        *((uint8 *)pointer_2 + (value_7 >> 3)) |= value_6 >> 5 << (~(uint8)value_7 & 7);
        *((uint8 *)pointer_2 + ((value_7 + 1) >> 3)) |= ((value_6 >> 4) & 1) << (~(value_7 + 1) & 7);
        *((uint8 *)pointer_2 + ((value_7 + 2) >> 3)) |= ((value_6 >> 3) & 1) << (~(value_7 + 2) & 7);
        *((uint8 *)pointer_2 + ((value_7 + 3) >> 3)) |= ((value_6 >> 2) & 1) << (~(value_7 + 3) & 7);
        *((uint8 *)pointer_2 + ((value_7 + 4) >> 3)) |= ((value_6 >> 1) & 1) << (~(value_7 + 4) & 7);
        value_14 = value_7 + 5;
        value_7 += 6;
        value_15 = (value_6 & 1) << (~(uint8)value_14 & 7);
        value_1 = pointer_1;
        *((uint8 *)pointer_2 + (value_14 >> 3)) |= value_15;
    } else {
        value_7 = 0;
    }
    value_1[4] = value_7;
LABEL_18:
    if (value_7 != (uint32)value_3)
        assert_fail("qrcodegen_makeAlphanumeric", "../vendor/qrcodegen/qrcodegen.c", 954, "result.bitLength == bitLen");
    *((uint64 *)value_1 + 1) = pointer_2;
    return value_1;
}

// Turns a text into a QR code by choosing numeric, alphanumeric or byte mode.
char qrcodegen_encodeText_74060(const char *text_1, int64 arg_1, uint8 *pointer_1, uint32 arg_2, int arg_3, int64 arg_4, vec_f4 vector_1_in,
                                int arg_5) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    uint64 value_1, value_4, value_8, value_10, value_12, value_16;
    int64 value_2, value_7, value_9, value_11, value_13, value_15;
    char value_3, value_5, result;
    int value_6, value_14, value_17, value_18;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7;
    char *text_2;
    uint8 *pointer_2;
    char *text_3;
    char *text_4;
    int buffer_1[2];
    void *s;
    int buffer_2[3];

    *(uint64 *)buffer_2 = arg_4;
    text_2 = text_1;
    value_1 = strlen(text_1);
    if (!value_1)
        return qrcodegen_encodeSegmentsAdvanced_74330(0, 0, arg_2, arg_3, buffer_2[0], (uint32)arg_5, AS(vec_f4, vector_1));
    value_2 = *(uint64 *)buffer_2;
    value_17 = arg_2;
    do
        value_3 = *text_2++;
    while ((uint8)(value_3 - 58) > 0xF5u);
    pointer_2 = pointer_1;
    value_4 = ((uint32)((4 * buffer_2[0] + 17) * (4 * buffer_2[0] + 17) + 7) >> 3) + 1;
    if (!value_3) {
        if (value_1 > 0x2666)
            goto LABEL_33;
        value_7 = ((10 * (int)value_1 + 2) / 3u + 7) >> 3;
        if ((uint32)value_7 > (uint32)value_4)
            goto LABEL_33;
        value_6 = arg_3;
        ((int64 (*)())qrcodegen_makeNumeric_76b00)(buffer_1, text_1, arg_1, value_7, *(uint64 *)buffer_2);
        return qrcodegen_encodeSegmentsAdvanced_74330(buffer_1, 1, value_17, value_6, buffer_2[0], (uint32)arg_5, AS(vec_f4, vector_1));
    }
    value_16 = value_1;
    value_5 = *text_1;
    value_15 = arg_1;
    text_3 = text_1;
    value_18 = arg_3;
    s = pointer_1;
    if (!value_5) {
    LABEL_9:
        pointer_2 = s;
        value_6 = value_18;
        if (value_16 > 0x1745 || (((11 * value_16 + 1) >> 1) + 7) >> 3 > value_4)
            goto LABEL_33;
        ((uint32 * (*)()) qrcodegen_makeAlphanumeric_76e90)(buffer_1, text_1, value_15, value_16, value_2);
        return qrcodegen_encodeSegmentsAdvanced_74330(buffer_1, 1, value_17, value_6, buffer_2[0], (uint32)arg_5, AS(vec_f4, vector_1));
    }
    text_4 = text_1 + 1;
    while (memchr("0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ $%*+-./:", value_5, 0x2Eu)) {
        value_5 = *text_4++;
        if (!value_5)
            goto LABEL_9;
    }
    value_8 = value_16;
    pointer_2 = s;
    value_9 = value_15;
    value_6 = value_18;
    if (value_16 > value_4)
        goto LABEL_33;
    if (value_16 < 8 || (uint64)(value_15 - (uint64)text_3) < 0x80) {
        value_10 = 0;
        goto LABEL_28;
    }
    if (value_16 < 0x80) {
        value_10 = 0;
        goto LABEL_25;
    }
    value_11 = 0;
    value_10 = value_16 & 0xFFFFFFFFFFFFFF80LL;
    do {
        wide_1 = *(uint128 *)&text_3[value_11 + 16];
        vector_1 = *(Vec128 *)&text_3[value_11];
        wide_3 = *(uint128 *)&text_3[value_11 + 48];
        wide_2 = *(uint128 *)&text_3[value_11 + 32];
        wide_5 = *(uint128 *)&text_3[value_11 + 80];
        wide_4 = *(uint128 *)&text_3[value_11 + 64];
        wide_7 = *(uint128 *)&text_3[value_11 + 112];
        wide_6 = *(uint128 *)&text_3[value_11 + 96];
        AT(Vec128, value_9, value_11) = vector_1;
        *(uint128 *)(value_9 + value_11 + 16) = wide_1;
        *(uint128 *)(value_9 + value_11 + 32) = wide_2;
        *(uint128 *)(value_9 + value_11 + 48) = wide_3;
        *(uint128 *)(value_9 + value_11 + 64) = wide_4;
        *(uint128 *)(value_9 + value_11 + 80) = wide_5;
        *(uint128 *)(value_9 + value_11 + 96) = wide_6;
        *(uint128 *)(value_9 + value_11 + 112) = wide_7;
        value_11 += 128;
    } while (value_10 != value_11);
    if (value_8 == value_10)
        goto LABEL_30;
    if ((value_8 & 0x78) != 0) {
    LABEL_25:
        value_12 = value_10;
        value_10 = value_8 & 0xFFFFFFFFFFFFFFF8LL;
        do {
            AT(uint64, value_9, value_12) = *(uint64 *)&text_3[value_12];
            value_12 += 8LL;
        } while (value_10 != value_12);
        goto LABEL_29;
    }
    do {
    LABEL_28:
        AT(uint8, value_9, value_10) = text_3[value_10];
        ++value_10;
    LABEL_29:;
    } while (value_8 != value_10);
LABEL_30:
    buffer_1[0] = 4;
    if (value_8 < 0x1000) {
        value_14 = 8 * value_8;
        buffer_1[1] = value_8;
        value_13 = value_9;
        return qrcodegen_encodeSegmentsAdvanced_74330(buffer_1, 1, value_17, value_6, buffer_2[0], (uint32)arg_5, AS(vec_f4, vector_1));
    }
LABEL_33:
    result = 0;
    *pointer_2 = 0;
    return result;
}

extern Vec256 ymmword_AE9600;

// Builds the QR code grid from data segments with error correction and masking.
char qrcodegen_encodeSegmentsAdvanced_74330(uint32 *pointer_1, int64 arg_1, uint32 arg_2, int arg_3, int arg_4, int64 arg_5,
                                            vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11, wide_12, wide_13, wide_14;
    int128 wide_15, wide_16, wide_17, wide_18, wide_19, wide_20, wide_21, wide_22, wide_23, wide_24, wide_25, wide_26, wide_27, wide_28;
    int128 wide_29, wide_30, wide_31, wide_32, wide_33, wide_34, wide_35, wide_36, wide_37, wide_38, wide_39, wide_40, wide_41, wide_42;
    int128 wide_43, wide_44, wide_45, wide_46, wide_47, wide_48, wide_49, wide_50, wide_51, wide_52, wide_53, wide_54, wide_55, wide_56;
    int128 wide_57, wide_58, wide_59, wide_60, wide_61, wide_62, wide_63, wide_64, wide_65, wide_66, wide_67, wide_68, wide_69, wide_70;
    int128 wide_71, wide_72, wide_73, wide_74, wide_75, wide_76, wide_77, wide_78, wide_79, wide_80, wide_81, wide_82, wide_83, wide_84;
    int128 wide_85, wide_86, wide_87, wide_88, wide_89, wide_90, wide_91, wide_92, wide_93, wide_94, wide_95, wide_96, wide_97, wide_98;
    int128 wide_99, wide_100, wide_101, wide_102, wide_103, wide_104, wide_105, wide_106, wide_107;
    Vec128 vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_29, vector_45,
        vector_46, vector_47;
    Vec128 vector_48, vector_49, vector_50, vector_56, vector_64;
    uint64 value_1, value_5, value_7, value_18, value_49, value_79, value_84, value_92, value_94, value_95, value_96, value_97, value_98,
        value_133;
    uint64 value_137, value_138, value_139, value_140, i, value_186, value_212, value_248, value_257, value_316, value_321, value_322,
        value_336, na;
    uint64 value_339, value_355, value_356, value_357, value_361, value_366;
    int value_2, NumDataCodewords_772f0, value_4, value_10, value_11, value_12, value_13, getNumDataCodewords_2, value_14, value_23,
        value_25, value_28, value_29, value_30;
    int value_31, value_32, value_38, value_40, value_43, value_46, value_78, value_85, value_89, value_129, value_130, value_145,
        value_146, value_147;
    int value_150, value_155, value_157, value_159, value_164, value_166, value_169, value_170, value_171, value_175, value_176, value_177,
        value_178, value_197;
    int value_198, value_199, value_201, value_203, value_204, value_209, value_214, value_215, value_216, value_217, value_246, value_249,
        value_253, value_255;
    int value_259, value_267, value_272, value_274, value_276, value_282, value_283, value_286, value_313, value_315, value_324, value_325,
        value_327, value_331;
    int value_332, value_333, value_334, value_337, value_341, value_342, value_352, value_358;
    int64 value_3, value_6, value_15, value_17, value_33, value_42, value_44, value_47, value_51, value_80, value_81, value_82, value_83,
        value_88;
    int64 value_90, value_91, value_93, value_127, value_128, value_132, value_134, value_135, value_136, value_141, value_142, value_144,
        value_149, value_156;
    int64 value_163, value_184, value_189, value_190, value_191, value_192, value_193, value_194, value_200, value_218, value_222,
        value_226, value_230, value_234;
    int64 value_238, value_242, value_243, value_244, value_284, value_290, value_291, value_292, value_293, value_294, value_295,
        value_296, value_297, value_298;
    int64 value_299, value_300, value_302, value_303, value_304, value_305, value_306, value_307, value_309, value_310, value_311,
        value_312, value_317, value_318;
    int64 value_319, value_320, value_335, value_340, value_343, value_345, value_346, value_349, value_350, value_351, value_353,
        value_354, value_360, value_362;
    int64 value_363, value_364, value_365, value_367, value_368, value_369, value_371;
    uint32 value_8, value_9, value_16, value_19, value_20, value_22, value_24, value_26, value_39, value_41, value_151, value_152,
        value_154, value_158;
    uint32 value_162, value_173, value_174, value_179, value_180, j, value_181, value_182, value_183, value_185, value_196, value_202,
        value_205, value_206;
    uint32 value_207, value_208, value_210, value_211, value_213, value_245, value_247, value_251, value_252, value_260, value_264,
        value_265, value_268, value_270;
    uint32 value_271, value_277, value_279, value_280, value_301, value_314, value_323, value_326, value_328, value_329, value_330,
        value_338, nc, value_344;
    uint32 value_347, value_359;
    char value_21, value_27, value_34, value_35, value_36, value_37, value_45, value_48, value_50, value_52, value_53, value_54, value_55,
        value_56;
    char value_57, value_58, value_59, value_60, value_61, value_62, value_63, value_64, value_65, value_66, value_67, value_68, value_69,
        value_70;
    char value_71, value_72, value_73, value_74, value_75, value_76, value_77, value_87, value_99, value_100, value_101, value_102,
        value_103, value_104;
    char value_105, value_106, value_107, value_108, value_109, value_110, value_111, value_112, value_113, value_114, value_115, value_116,
        value_117, value_118;
    char value_119, value_120, value_121, value_122, value_123, value_124, value_125, value_126, value_131, value_143, value_160, value_161,
        value_165, value_167;
    char value_168, value_172, value_187, value_188, value_370;
    int64 value_86, value_250, value_256, value_269, value_275;
    Vec256 vector_12, vector_13, vector_14, vector_15, vector_16, vector_17, vector_18, vector_19, vector_20, vector_21, vector_22,
        vector_23, vector_24, vector_25;
    Vec256 vector_26, vector_27, vector_28, vector_30, vector_31, vector_32, vector_33, vector_34, vector_35, vector_36, vector_37,
        vector_38, vector_39, vector_40;
    Vec256 vector_41, vector_42, vector_43, vector_44, vector_51, vector_52, vector_53, vector_54, vector_55, vector_57, vector_58,
        vector_59, vector_60, vector_61;
    Vec256 vector_62, vector_63;
    uint8 value_148, value_195, value_219, value_220, value_221, value_223, value_224, value_225, value_227, value_228, value_229,
        value_231, value_232, value_233;
    uint8 value_235, value_236, value_237, value_239, value_240, value_241, nb;
    bool value_153, value_254, value_258, value_261, value_262, value_263, value_266, value_273, value_278, value_281, value_348;
    uint32 value_285;
    int32 value_287, value_288, value_289, value_308;
    Vec256 vector_65, vector_66, vector_67;
    uint32 *pointer_2;
    uint32 *pointer_3;
    uint32 *pointer_4;
    uint32 *pointer_5;
    char *text_1;
    uint8 *pointer_6;
    uint8 *pointer_7;
    uint8 *pointer_8;
    uint8 *pointer_9;
    uint8 *pointer_10;
    uint8 *pointer_11;
    uint8 *s;

    value_1 = (uint32)arg_3;
    value_347 = arg_2;
    if (pointer_1 == 0 && arg_1 != 0)
        ((void __noreturn (*)())assert_fail)("qrcodegen_encodeSegmentsAdvanced", "../vendor/qrcodegen/qrcodegen.c", 209,
                                             "segs != NULL || len == 0", arg_4, arg_5, *(double *)vector_1.m128i_i64);
    if (arg_3 <= 0 || arg_3 > arg_4 || arg_4 >= 41)
        ((void __noreturn (*)())assert_fail)(
            "qrcodegen_encodeSegmentsAdvanced", "../vendor/qrcodegen/qrcodegen.c", 210,
            "qrcodegen_VERSION_MIN <= minVersion && minVersion <= maxVersion && maxVersion <= qrcodegen_VERSION_MAX", arg_4, arg_5,
            *(double *)vector_1.m128i_i64, pointer_1);
    if (value_347 > 3 || (uint32)(arg_5 + 1) > 8)
        ((void __noreturn (*)())assert_fail)("qrcodegen_encodeSegmentsAdvanced", "../vendor/qrcodegen/qrcodegen.c", 211,
                                             "0 <= (int)ecl && (int)ecl <= 3 && -1 <= (int)mask && (int)mask <= 7", arg_4, arg_5,
                                             *(double *)vector_1.m128i_i64, pointer_1);
    value_2 = 4 * arg_3;
    value_3 = arg_1;
    value_354 = arg_5;
    LOW8(value_2) = 4 * arg_3 + 10;
    LOW32(vector_66.m256_f32[0]) = 8 * arg_3 + 11;
    for (LOW32(value_351) = value_2;; LOW32(value_351) = value_10) {
        value_339 = value_1;
        NumDataCodewords_772f0 = getNumDataCodewords_772f0(value_1, value_347);
        value_4 = value_339;
        LOW32(value_5) = 0;
        if (value_3) {
            pointer_2 = pointer_1;
            value_6 = value_3;
            value_5 = 0;
            while (2) {
                value_7 = (uint32)pointer_2[1];
                if (value_7 >= 0x8000)
                    ((void __noreturn (*)())assert_fail)("getTotalBits", "../vendor/qrcodegen/qrcodegen.c", 996,
                                                         "0 <= numChars && numChars <= INT16_MAX", *(double *)vector_1.m128i_i64);
                value_8 = pointer_2[4];
                if (value_8 >= 0x8000)
                    ((void __noreturn (*)())assert_fail)("getTotalBits", "../vendor/qrcodegen/qrcodegen.c", 997,
                                                         "0 <= bitLength && bitLength <= INT16_MAX", *(double *)vector_1.m128i_i64);
                if ((uint32)value_339 < 0x29) {
                    pointer_3 = &qr_code_data_b46794;
                    switch (*pointer_2) {
                    case 1:
                        goto LABEL_17;
                    case 2:
                        pointer_3 = &qr_code_data_b467a0;
                        goto LABEL_17;
                    case 4:
                        pointer_3 = &qr_code_data_b467ac;
                        goto LABEL_17;
                    case 7:
                        value_9 = 0;
                        goto LABEL_20;
                    case 8:
                        pointer_3 = &qr_code_data_b467b8;
                    LABEL_17:
                        value_9 = pointer_3[(uint8)(value_339 + 7) / 0x11u];
                        if (value_9 >= 0x11)
                            ((void __noreturn (*)())assert_fail)("getTotalBits", "../vendor/qrcodegen/qrcodegen.c", 999,
                                                                 "0 <= ccbits && ccbits <= 16", *(double *)vector_1.m128i_i64);
                    LABEL_20:
                        if (value_7 >> value_9)
                            goto LABEL_24;
                        value_5 += value_9 + value_8 + 4LL;
                        if (value_5 >= 0x8000)
                            goto LABEL_24;
                        pointer_2 += 6;
                        if (!--value_6)
                            goto LABEL_23;
                        continue;
                    default:
                    LABEL_381:
                        assert_fail("numCharCountBits", "../vendor/qrcodegen/qrcodegen.c", 1022, "false");
                    }
                }
                break;
            }
        LABEL_378:
            ((void __noreturn (*)())assert_fail)("numCharCountBits", "../vendor/qrcodegen/qrcodegen.c", 1014,
                                                 "qrcodegen_VERSION_MIN <= version && version <= qrcodegen_VERSION_MAX",
                                                 *(double *)vector_1.m128i_i64);
        }
    LABEL_23:
        if ((int)value_5 <= 8 * NumDataCodewords_772f0)
            break;
    LABEL_24:
        if ((uint32)value_339 == arg_4) {
            *s = 0;
            return 0;
        }
        value_10 = value_351;
        LOW32(vector_66.m256_f32[0]) += 8;
        value_1 = (uint32)(value_339 + 1);
        LOW8(value_10) = value_351 + 4;
    }
    if (value_370) {
        value_11 = 1;
        value_12 = 2;
        if ((int)value_5 > (int)(8 * getNumDataCodewords_772f0(value_339, 1)))
            value_11 = value_347;
        if ((int)value_5 > (int)(8 * getNumDataCodewords_772f0(value_339, 2)))
            value_12 = value_11;
        value_13 = 3;
        getNumDataCodewords_2 = getNumDataCodewords_772f0(value_339, 3);
        value_4 = value_339;
        if ((int)value_5 > 8 * getNumDataCodewords_2)
            value_13 = value_12;
        value_347 = value_13;
    }
    value_14 = 0;
    memset(s, 0, ((uint32)((4 * value_4 + 17) * (4 * value_4 + 17) + 7) >> 3) + 1);
    if (value_3) {
        value_14 = 0;
        value_15 = 0;
        while (2) {
            value_16 = pointer_1[6 * value_15];
            if (value_16 > 0xF)
            LABEL_382:
                ((void __noreturn (*)())assert_fail)("appendBitsToBuffer", "../vendor/qrcodegen/qrcodegen.c", 189,
                                                     "0 <= numBits && numBits <= 16 && (unsigned long)val >> numBits == 0",
                                                     *(double *)vector_1.m128i_i64);
            value_17 = value_3;
            s[value_14 >> 3] |= value_16 >> 3 << (~(uint8)value_14 & 7);
            s[(value_14 + 1) >> 3] |= ((value_16 >> 2) & 1) << (~(value_14 + 1) & 7);
            s[(value_14 + 2) >> 3] |= ((value_16 >> 1) & 1) << (~(value_14 + 2) & 7);
            s[(value_14 + 3) >> 3] |= (value_16 & 1) << (~(value_14 + 3) & 7);
            if ((uint32)value_339 < 0x29) {
                pointer_4 = &pointer_1[6 * value_15];
                value_18 = (uint32)pointer_4[1];
                value_14 += 4;
                pointer_5 = &qr_code_data_b46794;
                switch (*pointer_4) {
                case 1:
                    goto LABEL_44;
                case 2:
                    pointer_5 = &qr_code_data_b467a0;
                    goto LABEL_44;
                case 4:
                    pointer_5 = &qr_code_data_b467ac;
                    goto LABEL_44;
                case 7:
                    if (!pointer_4[1])
                        goto LABEL_51;
                    goto LABEL_382;
                case 8:
                    pointer_5 = &qr_code_data_b467b8;
                LABEL_44:
                    value_19 = pointer_5[(uint8)(value_339 + 7) / 0x11u];
                    if (value_19 > 0x10 || value_18 >> value_19)
                        goto LABEL_382;
                    if (value_19) {
                        value_20 = value_19 + 1;
                        do {
                            value_21 = value_20-- - 2;
                            value_22 = (((uint32)value_18 >> value_21) & 1) << (~(uint8)value_14 & 7);
                            value_23 = value_14++;
                            s[value_23 >> 3] |= value_22;
                        } while (value_20 > 1);
                    }
                LABEL_51:
                    if ((int)pointer_4[4] > 0) {
                        value_24 = 0;
                        do {
                            value_25 = value_14 + value_24;
                            value_26 = *(uint8 *)(*((uint64 *)pointer_4 + 1) + (value_24 >> 3));
                            value_27 = value_24++;
                            s[value_25 >> 3] |= ((value_26 >> (~value_27 & 7)) & 1) << (~(uint8)value_25 & 7);
                        } while ((int)value_24 < pointer_4[4]);
                        value_14 += value_24;
                    }
                    ++value_15;
                    value_3 = value_17;
                    if (value_15 != value_17)
                        continue;
                    goto LABEL_55;
                default:
                    goto LABEL_381;
                }
            }
            goto LABEL_378;
        }
    }
LABEL_55:
    if (value_14 != (uint32)value_5)
        ((void __noreturn (*)())assert_fail)("qrcodegen_encodeSegmentsAdvanced", "../vendor/qrcodegen/qrcodegen.c", 245,
                                             "bitLen == dataUsedBits", *(double *)vector_1.m128i_i64);
    value_28 = 8 * getNumDataCodewords_772f0(value_339, value_347);
    if (value_28 < (int)value_5)
        ((void __noreturn (*)())assert_fail)("qrcodegen_encodeSegmentsAdvanced", "../vendor/qrcodegen/qrcodegen.c", 249,
                                             "bitLen <= dataCapacityBits", *(double *)vector_1.m128i_i64);
    if (value_28 != (uint32)value_5) {
        value_29 = 4;
        if (value_28 - (int)value_5 < 4)
            value_29 = value_28 - value_5;
        LOW32(value_5) = value_29 + value_5;
    }
    value_30 = value_5 + (-(int)value_5 & 7);
    if ((((uint8)value_5 + (-(char)value_5 & 7)) & 7) != 0)
        ((void __noreturn (*)())assert_fail)("qrcodegen_encodeSegmentsAdvanced", "../vendor/qrcodegen/qrcodegen.c", 255, "bitLen % 8 == 0",
                                             *(double *)vector_1.m128i_i64);
    if (value_30 < value_28) {
        value_31 = 236;
        do {
            value_32 = value_30;
            value_30 += 8;
            value_33 = value_32 >> 3;
            value_34 = s[value_33] | value_31 & 0x80;
            value_35 = value_31 & 0x7C;
            value_36 = value_31;
            value_37 = value_31 & 2;
            value_31 ^= 0xFDu;
            s[value_33] = value_34 | value_35 | value_37 | value_36 & 1;
        } while (value_30 < value_28);
    }
    if ((uint32)value_339 >= 0x29)
        ((void __noreturn (*)())assert_fail)(
            "addEccAndInterleave", "../vendor/qrcodegen/qrcodegen.c", 299,
            "0 <= (int)ecl && (int)ecl < 4 && qrcodegen_VERSION_MIN <= version && version <= qrcodegen_VERSION_MAX",
            *(double *)vector_1.m128i_i64);
    value_38 = value_339 * (16 * value_339 + 128);
    value_39 = value_38 + 64;
    value_341 = value_38 + 64;
    if ((uint32)value_339 >= 2) {
        value_40 = (uint8)((uint8)value_339 / 7u + 2) * (-25 * (uint8)((uint8)value_339 / 7u + 2) + 10);
        value_39 = value_38 + value_40 + 119;
        if ((uint32)value_339 >= 7)
            value_39 = value_38 + value_40 + 83;
    }
    if (value_39 - 208 >= 0x7301)
    LABEL_389:
        ((void __noreturn (*)())assert_fail)("getNumRawDataModules", "../vendor/qrcodegen/qrcodegen.c", 351,
                                             "208 <= result && result <= 29648", *(double *)vector_1.m128i_i64);
    value_367 = (uint32)(value_339 * (16 * value_339 + 128));
    value_41 = value_39 >> 3;
    value_362 = (uint32)value_339;
    value_42 = 41LL * value_347;
    value_43 = qr_code_data_b46640[value_42 + (uint32)value_339];
    value_44 = (uint32)qr_code_data_b466f0[value_42 + (uint32)value_339];
    LOW32(pointer_11) = getNumDataCodewords_772f0(value_339, value_347);
    LOW32(value_350) = value_44 - 1;
    if ((uint32)(value_44 - 1) >= 0x1E)
        ((void __noreturn (*)())assert_fail)("reedSolomonComputeDivisor", "../vendor/qrcodegen/qrcodegen.c", 362,
                                             "1 <= degree && degree <= qrcodegen_REED_SOLOMON_DEGREE_MAX", *(double *)vector_1.m128i_i64);
    value_352 = value_43;
    value_358 = value_43 - (uint16)((int16)value_41 % (int16)value_43);
    value_359 = (int16)((int16)value_41 / (int16)value_43) - (uint32)value_44;
    memset(&vector_65, 0, (uint32)value_44);
    value_45 = 1;
    value_46 = 0;
    *((uint8 *)&value_347 + (uint32)value_44 + 3) = 1;
    na = (uint32)value_44;
    value_360 = value_44;
    value_47 = -(int64)(uint32)value_44;
    do {
        value_49 = 1;
        LOW32(value_349) = value_46;
        value_50 = value_45 >> 7;
        do {
            value_52 = *((uint8 *)&value_347 + value_49 + 3);
            value_53 = value_52;
            if ((value_45 & 0x40) == 0)
                value_53 = 0;
            value_54 = (2 * (value_52 & value_50)) ^ value_53;
            value_55 = *((uint8 *)&value_347 + value_49 + 3);
            value_56 = 2 * (value_54 ^ ((char)(value_52 & value_50) >> 7) & 0x1D);
            value_57 = (value_54 >> 7) & 0x1D;
            if ((value_45 & 0x20) == 0)
                value_55 = 0;
            value_58 = value_56 ^ value_55;
            value_59 = *((uint8 *)&value_347 + value_49 + 3);
            value_60 = 2 * (value_58 ^ value_57);
            value_61 = (value_58 >> 7) & 0x1D;
            if ((value_45 & 0x10) == 0)
                value_59 = 0;
            value_62 = value_60 ^ value_59;
            value_63 = *((uint8 *)&value_347 + value_49 + 3);
            value_64 = 2 * (value_62 ^ value_61);
            value_65 = (value_62 >> 7) & 0x1D;
            if ((value_45 & 8) == 0)
                value_63 = 0;
            value_66 = value_64 ^ value_63;
            value_67 = *((uint8 *)&value_347 + value_49 + 3);
            value_68 = 2 * (value_66 ^ value_65);
            value_69 = (value_66 >> 7) & 0x1D;
            if ((value_45 & 4) == 0)
                value_67 = 0;
            value_70 = value_68 ^ value_67;
            value_71 = *((uint8 *)&value_347 + value_49 + 3);
            value_72 = 2 * (value_70 ^ value_69);
            value_73 = (value_70 >> 7) & 0x1D;
            if ((value_45 & 2) == 0)
                value_71 = 0;
            value_74 = value_72 ^ value_71;
            value_75 = 2 * (value_74 ^ value_73);
            value_76 = (value_74 >> 7) & 0x1D;
            if ((value_45 & 1) == 0)
                value_52 = 0;
            value_77 = value_76 ^ value_75 ^ value_52;
            *((uint8 *)&value_347 + value_49 + 3) = value_77;
            if (value_49 < na)
                *((uint8 *)&value_347 + value_49 + 3) = *((uint8 *)vector_65.m256_f32 + value_49) ^ value_77;
            value_51 = value_47 + value_49++ + 1;
        } while (value_51 != 1);
        value_48 = value_360;
        value_45 = (2 * value_45) ^ value_50 & 0x1D;
        value_46 = value_349 + 1;
    } while ((uint32)value_349 + 1 != (uint32)value_360);
    value_78 = value_358;
    value_79 = na;
    if ((char)value_352 <= 0)
        goto LABEL_172;
    value_80 = (int)pointer_11;
    value_363 = (int16)value_352;
    value_356 = na & 0x18;
    value_357 = (uint32)value_350;
    text_1 = &s[(int)pointer_11 + 1];
    pointer_6 = &s[(int)pointer_11];
    pointer_11 = s;
    value_368 = value_359;
    *(uint64 *)&wide_107 = text_1;
    value_369 = value_371 - (uint64)s;
    value_348 = (uint8)value_360 < 8u || (uint8)value_352 != 1;
    value_81 = value_371 + value_80 + 96;
    value_361 = na & 0x7FFFFF80;
    value_366 = (int16)value_352 * value_361;
    value_82 = value_371 + value_80;
    value_83 = value_80;
    value_84 = 0;
    do {
        value_85 = value_78;
        value_364 = value_81;
        value_353 = value_83;
        value_365 = value_82;
        value_355 = value_84;
        value_86 = (int)value_84 >= value_78;
        memset(pointer_6, 0, value_79);
        value_87 = ((int)(value_359 + value_86) < 0) ^ __OFADD__(value_359, value_86) | !(value_359 + value_86);
        value_88 = value_371;
        pointer_7 = pointer_11;
        LOW32(vector_67.m256_f32[0]) = value_359 + value_86;
        value_78 = value_85;
        value_89 = value_352;
        if (value_87)
            goto LABEL_138;
        value_90 = 0;
        value_350 = LOW32(vector_67.m256_f32[0]);
        do {
            value_92 = value_357;
            value_93 = (uint8)(pointer_7[value_90] ^ *pointer_6);
            value_349 = value_90;
            memmove(pointer_6, text_1, value_357);
            pointer_6[value_92] = 0;
            if ((uint8)value_48 < 8u) {
                value_94 = na;
                value_95 = 0;
                do {
                LABEL_118:
                    value_99 = *((uint8 *)vector_65.m256_f32 + value_95);
                    value_100 = value_93 & 0x40;
                    value_101 = value_93 & 2;
                    value_102 = value_93 & 4;
                    value_103 = value_93 & 8;
                    value_104 = value_93 & 0x10;
                    value_105 = value_93 & 0x20;
                    value_106 = value_99 & ((char)value_93 >> 7);
                    value_107 = 2 * value_106;
                    value_108 = (value_106 >> 7) & 0x1D;
                    if ((value_93 & 0x40) != 0)
                        value_100 = *((uint8 *)vector_65.m256_f32 + value_95);
                    value_109 = value_107 ^ value_100;
                    value_110 = 2 * (value_109 ^ value_108);
                    value_111 = (value_109 >> 7) & 0x1D;
                    if ((value_93 & 0x20) != 0)
                        value_105 = *((uint8 *)vector_65.m256_f32 + value_95);
                    value_112 = value_110 ^ value_105;
                    value_113 = 2 * (value_112 ^ value_111);
                    value_114 = (value_112 >> 7) & 0x1D;
                    if ((value_93 & 0x10) != 0)
                        value_104 = *((uint8 *)vector_65.m256_f32 + value_95);
                    value_115 = value_113 ^ value_104;
                    value_116 = 2 * (value_115 ^ value_114);
                    value_117 = (value_115 >> 7) & 0x1D;
                    if ((value_93 & 8) != 0)
                        value_103 = *((uint8 *)vector_65.m256_f32 + value_95);
                    value_118 = value_116 ^ value_103;
                    value_119 = 2 * (value_118 ^ value_117);
                    value_120 = (value_118 >> 7) & 0x1D;
                    if ((value_93 & 4) != 0)
                        value_102 = *((uint8 *)vector_65.m256_f32 + value_95);
                    value_121 = value_119 ^ value_102;
                    value_122 = 2 * (value_121 ^ value_120);
                    value_123 = (value_121 >> 7) & 0x1D;
                    if ((value_93 & 2) != 0)
                        value_101 = *((uint8 *)vector_65.m256_f32 + value_95);
                    value_124 = value_122 ^ value_101;
                    value_125 = 2 * (value_124 ^ value_123);
                    value_126 = (value_124 >> 7) & 0x1D;
                    if ((value_93 & 1) == 0)
                        value_99 = 0;
                    pointer_6[value_95++] ^= value_126 ^ value_125 ^ value_99;
                } while (value_94 != value_95);
                goto LABEL_95;
            }
            if ((uint8)value_48 > 0x1Fu) {
                wide_16 = *(uint128 *)ymmword_AE9600.m256_f32;
                wide_17 = *(uint128 *)&ymmword_AE9600.m256_f32[4];
                for (i = 0;; i += 32LL) {
                    wide_54 = *(uint128 *)&vector_65.m256_f32[i / 4];
                    wide_55 = *(uint128 *)&vector_65.m256_f32[i / 4 + 4];
                    *(uint128 *)vector_27.m256i_i8 = 0u;
                    vector_27.m256i_i64[2] = 0;
                    vector_27.m256i_i64[3] = 0;
                    *(uint128 *)vector_28.m256i_i8 = wide_54;
                    *(uint128 *)&vector_28.m256i_u64[2] = wide_55;
                    if ((value_93 & 0x80u) == 0LL) {
                        *(uint128 *)vector_28.m256i_i8 = 0u;
                        vector_28.m256i_i64[2] = 0;
                        vector_28.m256i_i64[3] = 0;
                    }
                    wide_56 = 0u;
                    wide_57 = 0u;
                    if ((value_93 & 0x40) != 0) {
                        wide_56 = wide_54;
                        wide_57 = wide_55;
                    }
                    wide_58 = 0u;
                    wide_59 = 0u;
                    if ((value_93 & 0x20) != 0) {
                        wide_58 = wide_54;
                        wide_59 = wide_55;
                    }
                    wide_60 = 0u;
                    wide_61 = 0u;
                    if ((value_93 & 0x10) != 0) {
                        wide_60 = wide_54;
                        wide_61 = wide_55;
                    }
                    wide_62 = 0u;
                    wide_63 = 0u;
                    if ((value_93 & 8) != 0) {
                        wide_62 = wide_54;
                        wide_63 = wide_55;
                    }
                    wide_64 = 0u;
                    wide_65 = 0u;
                    if ((value_93 & 4) != 0) {
                        wide_64 = wide_54;
                        wide_65 = wide_55;
                    }
                    wide_66 = 0u;
                    wide_67 = 0u;
                    if ((value_93 & 2) != 0) {
                        wide_66 = wide_54;
                        wide_67 = wide_55;
                    }
                    if ((value_93 & 1) == 0) {
                        wide_54 = 0u;
                        wide_55 = 0u;
                    }
                    vector_12 = v256_paddb(vector_28, vector_28);
                    vector_13 = v256_pcmpgtb(vector_27, vector_28);
                    *(uint64 *)&wide_20 = wide_54 ^ *(uint64 *)&pointer_6[i];
                    *((uint64 *)&wide_20 + 1) = *((uint64 *)&wide_54 + 1) ^ *(uint64 *)&pointer_6[i + 8];
                    *(uint64 *)&wide_21 = wide_55 ^ *(uint64 *)&pointer_6[i + 16];
                    *((uint64 *)&wide_21 + 1) = *((uint64 *)&wide_55 + 1) ^ *(uint64 *)&pointer_6[i + 24];
                    wide_18 = wide_20;
                    wide_19 = wide_21;
                    *(uint64 *)&wide_22 = vector_12.m256i_i64[0] ^ wide_56;
                    *((uint64 *)&wide_22 + 1) = vector_12.m256i_i64[1] ^ *((uint64 *)&wide_56 + 1);
                    *(uint64 *)&wide_23 = vector_12.m256i_i64[2] ^ wide_57;
                    *((uint64 *)&wide_23 + 1) = vector_12.m256i_i64[3] ^ *((uint64 *)&wide_57 + 1);
                    *(uint128 *)vector_14.m256i_i8 = wide_22;
                    *(uint128 *)&vector_14.m256i_u64[2] = wide_23;
                    *(uint64 *)&wide_24 = vector_13.m256i_i64[0] & 0x1D1D1D1D1D1D1D1DLL;
                    *((uint64 *)&wide_24 + 1) = vector_13.m256i_i64[1] & *((uint64 *)&wide_16 + 1);
                    *(uint64 *)&wide_25 = vector_13.m256i_i64[2] & 0x1D1D1D1D1D1D1D1DLL;
                    *((uint64 *)&wide_25 + 1) = vector_13.m256i_i64[3] & *((uint64 *)&wide_17 + 1);
                    *(uint128 *)vector_13.m256i_i8 = wide_24;
                    *(uint128 *)&vector_13.m256i_u64[2] = wide_25;
                    *(uint128 *)vector_13.m256i_i8 = JOIN128(vector_14.m256i_u64[1], wide_22) ^ JOIN128(vector_13.m256i_u64[1], wide_24);
                    *(uint128 *)&vector_13.m256i_u64[2] =
                        JOIN128(vector_14.m256i_u64[3], wide_23) ^ JOIN128(vector_13.m256i_u64[3], wide_25);
                    vector_15 = v256_pcmpgtb(vector_27, vector_14);
                    vector_16 = v256_paddb(vector_13, vector_13);
                    *(uint64 *)&wide_26 = vector_15.m256i_i64[0] & 0x1D1D1D1D1D1D1D1DLL;
                    *((uint64 *)&wide_26 + 1) = vector_15.m256i_i64[1] & *((uint64 *)&wide_16 + 1);
                    *(uint64 *)&wide_27 = vector_15.m256i_i64[2] & 0x1D1D1D1D1D1D1D1DLL;
                    *((uint64 *)&wide_27 + 1) = vector_15.m256i_i64[3] & *((uint64 *)&wide_17 + 1);
                    *(uint128 *)vector_15.m256i_i8 = wide_26;
                    *(uint128 *)&vector_15.m256i_u64[2] = wide_27;
                    *(uint64 *)&wide_28 = vector_16.m256i_i64[0] ^ wide_58;
                    *((uint64 *)&wide_28 + 1) = vector_16.m256i_i64[1] ^ *((uint64 *)&wide_58 + 1);
                    *(uint64 *)&wide_29 = vector_16.m256i_i64[2] ^ wide_59;
                    *((uint64 *)&wide_29 + 1) = vector_16.m256i_i64[3] ^ *((uint64 *)&wide_59 + 1);
                    *(uint128 *)vector_16.m256i_i8 = wide_28;
                    *(uint128 *)&vector_16.m256i_u64[2] = wide_29;
                    *(uint128 *)vector_15.m256i_i8 = JOIN128(vector_16.m256i_u64[1], wide_28) ^ JOIN128(vector_15.m256i_u64[1], wide_26);
                    *(uint128 *)&vector_15.m256i_u64[2] =
                        JOIN128(vector_16.m256i_u64[3], wide_29) ^ JOIN128(vector_15.m256i_u64[3], wide_27);
                    vector_17 = v256_pcmpgtb(vector_27, vector_16);
                    vector_18 = v256_paddb(vector_15, vector_15);
                    *(uint64 *)&wide_30 = vector_17.m256i_i64[0] & 0x1D1D1D1D1D1D1D1DLL;
                    *((uint64 *)&wide_30 + 1) = vector_17.m256i_i64[1] & *((uint64 *)&wide_16 + 1);
                    *(uint64 *)&wide_31 = vector_17.m256i_i64[2] & 0x1D1D1D1D1D1D1D1DLL;
                    *((uint64 *)&wide_31 + 1) = vector_17.m256i_i64[3] & *((uint64 *)&wide_17 + 1);
                    *(uint128 *)vector_17.m256i_i8 = wide_30;
                    *(uint128 *)&vector_17.m256i_u64[2] = wide_31;
                    *(uint64 *)&wide_32 = vector_18.m256i_i64[0] ^ wide_60;
                    *((uint64 *)&wide_32 + 1) = vector_18.m256i_i64[1] ^ *((uint64 *)&wide_60 + 1);
                    *(uint64 *)&wide_33 = vector_18.m256i_i64[2] ^ wide_61;
                    *((uint64 *)&wide_33 + 1) = vector_18.m256i_i64[3] ^ *((uint64 *)&wide_61 + 1);
                    *(uint128 *)vector_18.m256i_i8 = wide_32;
                    *(uint128 *)&vector_18.m256i_u64[2] = wide_33;
                    *(uint128 *)vector_17.m256i_i8 = JOIN128(vector_18.m256i_u64[1], wide_32) ^ JOIN128(vector_17.m256i_u64[1], wide_30);
                    *(uint128 *)&vector_17.m256i_u64[2] =
                        JOIN128(vector_18.m256i_u64[3], wide_33) ^ JOIN128(vector_17.m256i_u64[3], wide_31);
                    vector_19 = v256_pcmpgtb(vector_27, vector_18);
                    vector_20 = v256_paddb(vector_17, vector_17);
                    *(uint64 *)&wide_34 = vector_19.m256i_i64[0] & 0x1D1D1D1D1D1D1D1DLL;
                    *((uint64 *)&wide_34 + 1) = vector_19.m256i_i64[1] & *((uint64 *)&wide_16 + 1);
                    *(uint64 *)&wide_35 = vector_19.m256i_i64[2] & 0x1D1D1D1D1D1D1D1DLL;
                    *((uint64 *)&wide_35 + 1) = vector_19.m256i_i64[3] & *((uint64 *)&wide_17 + 1);
                    *(uint128 *)vector_19.m256i_i8 = wide_34;
                    *(uint128 *)&vector_19.m256i_u64[2] = wide_35;
                    *(uint64 *)&wide_36 = vector_20.m256i_i64[0] ^ wide_62;
                    *((uint64 *)&wide_36 + 1) = vector_20.m256i_i64[1] ^ *((uint64 *)&wide_62 + 1);
                    *(uint64 *)&wide_37 = vector_20.m256i_i64[2] ^ wide_63;
                    *((uint64 *)&wide_37 + 1) = vector_20.m256i_i64[3] ^ *((uint64 *)&wide_63 + 1);
                    *(uint128 *)vector_20.m256i_i8 = wide_36;
                    *(uint128 *)&vector_20.m256i_u64[2] = wide_37;
                    *(uint128 *)vector_19.m256i_i8 = JOIN128(vector_20.m256i_u64[1], wide_36) ^ JOIN128(vector_19.m256i_u64[1], wide_34);
                    *(uint128 *)&vector_19.m256i_u64[2] =
                        JOIN128(vector_20.m256i_u64[3], wide_37) ^ JOIN128(vector_19.m256i_u64[3], wide_35);
                    vector_21 = v256_pcmpgtb(vector_27, vector_20);
                    vector_22 = v256_paddb(vector_19, vector_19);
                    *(uint64 *)&wide_38 = vector_21.m256i_i64[0] & 0x1D1D1D1D1D1D1D1DLL;
                    *((uint64 *)&wide_38 + 1) = vector_21.m256i_i64[1] & *((uint64 *)&wide_16 + 1);
                    *(uint64 *)&wide_39 = vector_21.m256i_i64[2] & 0x1D1D1D1D1D1D1D1DLL;
                    *((uint64 *)&wide_39 + 1) = vector_21.m256i_i64[3] & *((uint64 *)&wide_17 + 1);
                    *(uint128 *)vector_21.m256i_i8 = wide_38;
                    *(uint128 *)&vector_21.m256i_u64[2] = wide_39;
                    *(uint64 *)&wide_40 = wide_64 ^ vector_22.m256i_i64[0];
                    *((uint64 *)&wide_40 + 1) = *((uint64 *)&wide_64 + 1) ^ vector_22.m256i_i64[1];
                    *(uint64 *)&wide_41 = wide_65 ^ vector_22.m256i_i64[2];
                    *((uint64 *)&wide_41 + 1) = *((uint64 *)&wide_65 + 1) ^ vector_22.m256i_i64[3];
                    *(uint128 *)vector_22.m256i_i8 = wide_40;
                    *(uint128 *)&vector_22.m256i_u64[2] = wide_41;
                    *(uint128 *)vector_21.m256i_i8 = JOIN128(vector_22.m256i_u64[1], wide_40) ^ JOIN128(vector_21.m256i_u64[1], wide_38);
                    *(uint128 *)&vector_21.m256i_u64[2] =
                        JOIN128(vector_22.m256i_u64[3], wide_41) ^ JOIN128(vector_21.m256i_u64[3], wide_39);
                    vector_23 = v256_pcmpgtb(vector_27, vector_22);
                    vector_24 = v256_paddb(vector_21, vector_21);
                    *(uint64 *)&wide_42 = vector_23.m256i_i64[0] & 0x1D1D1D1D1D1D1D1DLL;
                    *((uint64 *)&wide_42 + 1) = vector_23.m256i_i64[1] & *((uint64 *)&wide_16 + 1);
                    *(uint64 *)&wide_43 = vector_23.m256i_i64[2] & 0x1D1D1D1D1D1D1D1DLL;
                    *((uint64 *)&wide_43 + 1) = vector_23.m256i_i64[3] & *((uint64 *)&wide_17 + 1);
                    *(uint128 *)vector_23.m256i_i8 = wide_42;
                    *(uint128 *)&vector_23.m256i_u64[2] = wide_43;
                    *(uint64 *)&wide_44 = wide_66 ^ vector_24.m256i_i64[0];
                    *((uint64 *)&wide_44 + 1) = *((uint64 *)&wide_66 + 1) ^ vector_24.m256i_i64[1];
                    *(uint64 *)&wide_45 = wide_67 ^ vector_24.m256i_i64[2];
                    *((uint64 *)&wide_45 + 1) = *((uint64 *)&wide_67 + 1) ^ vector_24.m256i_i64[3];
                    *(uint128 *)vector_24.m256i_i8 = wide_44;
                    *(uint128 *)&vector_24.m256i_u64[2] = wide_45;
                    *(uint64 *)&wide_46 = wide_44 ^ wide_42;
                    *((uint64 *)&wide_46 + 1) = vector_24.m256i_i64[1] ^ vector_23.m256i_i64[1];
                    *(uint128 *)vector_23.m256i_i8 = wide_46;
                    *(uint128 *)&vector_23.m256i_u64[2] =
                        JOIN128(vector_24.m256i_u64[3], wide_45) ^ JOIN128(vector_23.m256i_u64[3], wide_43);
                    vector_25 = v256_pcmpgtb(vector_27, vector_24);
                    vector_26 = v256_paddb(vector_23, vector_23);
                    *(uint64 *)&wide_47 = vector_25.m256i_i64[0] & 0x1D1D1D1D1D1D1D1DLL;
                    *((uint64 *)&wide_47 + 1) = vector_25.m256i_i64[1] & *((uint64 *)&wide_16 + 1);
                    *(uint64 *)&wide_48 = vector_25.m256i_i64[2] & 0x1D1D1D1D1D1D1D1DLL;
                    *((uint64 *)&wide_48 + 1) = vector_25.m256i_i64[3] & *((uint64 *)&wide_17 + 1);
                    *(uint128 *)vector_25.m256i_i8 = wide_47;
                    *(uint128 *)&vector_25.m256i_u64[2] = wide_48;
                    *(uint64 *)&wide_51 = wide_20 ^ vector_26.m256i_i64[0];
                    *((uint64 *)&wide_51 + 1) = *((uint64 *)&wide_18 + 1) ^ vector_26.m256i_i64[1];
                    *(uint64 *)&wide_52 = wide_21 ^ vector_26.m256i_i64[2];
                    *((uint64 *)&wide_52 + 1) = *((uint64 *)&wide_19 + 1) ^ vector_26.m256i_i64[3];
                    wide_49 = wide_51;
                    wide_50 = wide_52;
                    *(uint64 *)&wide_53 = wide_20 ^ vector_26.m256i_i64[0] ^ wide_47;
                    *((uint64 *)&wide_53 + 1) = *((uint64 *)&wide_49 + 1) ^ vector_25.m256i_i64[1];
                    *(uint128 *)&pointer_6[i] = wide_53;
                    *(uint128 *)&pointer_6[i + 16] = JOIN128(*((uint64 *)&wide_50 + 1), (uint64)wide_21 ^ vector_26.m256i_i64[2]) ^
                                                     JOIN128(vector_25.m256i_u64[3], wide_48);
                }
            }
            value_94 = na;
            value_96 = value_356;
            value_97 = 0;
            do {
                value_98 = *(uint64 *)&vector_65.m256_f32[value_97 / 4];
                vector_11 = (Vec128)value_98;
                if ((value_93 & 0x80u) == 0LL)
                    vector_11 = AS(Vec128, 0u);
                wide_8 = 0u;
                if ((value_93 & 0x40) != 0)
                    wide_8 = *(uint64 *)&vector_65.m256_f32[value_97 / 4];
                wide_9 = 0u;
                if ((value_93 & 0x20) != 0)
                    wide_9 = *(uint64 *)&vector_65.m256_f32[value_97 / 4];
                wide_10 = 0u;
                if ((value_93 & 0x10) != 0)
                    wide_10 = *(uint64 *)&vector_65.m256_f32[value_97 / 4];
                wide_2 = 0u;
                if ((value_93 & 8) != 0)
                    wide_2 = *(uint64 *)&vector_65.m256_f32[value_97 / 4];
                wide_3 = 0u;
                if ((value_93 & 4) != 0)
                    wide_3 = *(uint64 *)&vector_65.m256_f32[value_97 / 4];
                wide_11 = 0u;
                if ((value_93 & 2) != 0)
                    wide_11 = *(uint64 *)&vector_65.m256_f32[value_97 / 4];
                if ((value_93 & 1) == 0)
                    value_98 = 0;
                vector_4 = v_paddb(vector_11, vector_11);
                vector_5 = v_pcmpgtb((Vec128)0LL, vector_11);
                wide_4 = *(uint128 *)&vector_4 ^ wide_8;
                vector_6 = v_pcmpgtb((Vec128)0LL, (Vec128)(*(uint128 *)&vector_4 ^ wide_8));
                vector_7 = (Vec128)(*(uint128 *)&PUT_DOWN(v_paddb((Vec128)(wide_4 ^ qr_code_block_ab9140 & *(uint128 *)&vector_5),
                                                                  (Vec128)(wide_4 ^ qr_code_block_ab9140 & *(uint128 *)&vector_5))) ^
                                    wide_9);
                vector_8 = (Vec128)(*(uint128 *)&PUT_DOWN(
                                        v_paddb((Vec128)(*(uint128 *)&vector_7 ^ qr_code_block_ab9140 & *(uint128 *)&vector_6),
                                                (Vec128)(*(uint128 *)&vector_7 ^ qr_code_block_ab9140 & *(uint128 *)&vector_6))) ^
                                    wide_10);
                wide_5 = *(uint128 *)&vector_8 ^ qr_code_block_ab9140 & *(uint128 *)&PUT_DOWN(v_pcmpgtb((Vec128)0LL, vector_7));
                vector_9 = (Vec128)(*(uint128 *)&PUT_DOWN(v_paddb((Vec128)wide_5, (Vec128)wide_5)) ^ wide_2);
                wide_6 = *(uint128 *)&vector_9 ^ qr_code_block_ab9140 & *(uint128 *)&PUT_DOWN(v_pcmpgtb((Vec128)0LL, vector_8));
                vector_10 = (Vec128)(*(uint128 *)&PUT_DOWN(v_paddb((Vec128)wide_6, (Vec128)wide_6)) ^ wide_3);
                wide_7 = *(uint128 *)&vector_10 ^ qr_code_block_ab9140 & *(uint128 *)&PUT_DOWN(v_pcmpgtb((Vec128)0LL, vector_9));
                vector_3 = v_pcmpgtb((Vec128)0LL, vector_10);
                vector_2 = (Vec128)(wide_11 ^ *(uint128 *)&PUT_DOWN(v_paddb((Vec128)wide_7, (Vec128)wide_7)));
                vector_3.m128i_i64[0] = v_paddb((Vec128)(*(uint128 *)&vector_2 ^ qr_code_block_ab9140 & *(uint128 *)&vector_3),
                                                (Vec128)(*(uint128 *)&vector_2 ^ qr_code_block_ab9140 & *(uint128 *)&vector_3))
                                            .m128i_u64[0];
                wide_1 = qr_code_block_ab9140 & *(uint128 *)&PUT_DOWN(v_pcmpgtb((Vec128)0LL, vector_2));
                vector_1.m128i_i64[0] = *(uint64 *)&pointer_6[value_97] ^ value_98 ^ vector_3.m128i_i64[0] ^ wide_1;
                *(uint64 *)&pointer_6[value_97] = vector_1.m128i_i64[0];
                value_97 += 8LL;
            } while (value_96 != value_97);
            value_95 = value_96;
            if ((uint32)value_96 != (uint32)na)
                goto LABEL_118;
        LABEL_95:
            value_91 = value_350;
            value_48 = value_360;
            text_1 = (char *)wide_107;
            pointer_7 = pointer_11;
            value_90 = value_349 + 1;
        } while (value_349 + 1 != value_350);
        value_88 = value_371;
        value_89 = value_352;
        value_78 = value_358;
        value_127 = value_368;
        value_128 = 0;
        value_129 = value_355;
        do {
            value_130 = 0;
            value_131 = pointer_7[value_128];
            if (value_127 == value_128)
                value_130 = value_78;
            ++value_128;
            value_132 = value_129 - value_130;
            AT(uint8, value_371, value_132) = value_131;
            value_129 = value_89 + value_132;
        } while (value_91 != value_128);
    LABEL_138:
        value_133 = value_355;
        if (value_348 || value_355 + value_369 < 0x80) {
            value_134 = value_353;
            value_79 = na;
            value_135 = value_363;
            value_136 = value_364;
            value_137 = 0;
            goto LABEL_149;
        }
        value_79 = na;
        value_138 = value_356;
        value_136 = value_364;
        if (value_48 < 0) {
            value_135 = value_363;
            value_140 = value_361;
            value_141 = 0;
            do {
                wide_12 = *(uint128 *)&text_1[value_141 + 15];
                vector_1 = *(Vec128 *)&text_1[value_141 - 1];
                wide_13 = *(uint128 *)&text_1[value_141 + 47];
                wide_1 = *(uint128 *)&text_1[value_141 + 31];
                wide_14 = *(uint128 *)&text_1[value_141 + 79];
                vector_2 = *(Vec128 *)&text_1[value_141 + 63];
                wide_15 = *(uint128 *)&text_1[value_141 + 111];
                vector_3 = *(Vec128 *)&text_1[value_141 + 95];
                *(Vec128 *)(value_136 + value_141 - 96) = vector_1;
                *(uint128 *)(value_136 + value_141 - 96 + 16) = wide_12;
                *(uint128 *)(value_136 + value_141 - 64) = wide_1;
                *(uint128 *)(value_136 + value_141 - 64 + 16) = wide_13;
                *(Vec128 *)(value_136 + value_141 - 32) = vector_2;
                *(uint128 *)(value_136 + value_141 - 32 + 16) = wide_14;
                AT(Vec128, value_136, value_141) = vector_3;
                *(uint128 *)(value_136 + value_141 + 16) = wide_15;
                value_141 += 128;
            } while (value_140 != value_141);
            if ((uint32)value_140 != (uint32)na) {
                value_139 = value_361;
                if ((na & 0x78) == 0) {
                    value_134 = value_353 + value_366;
                    value_137 = value_361;
                    goto LABEL_149;
                }
                goto LABEL_146;
            }
        } else {
            value_135 = value_363;
            value_139 = 0;
        LABEL_146:
            value_142 = value_365;
            value_134 = value_138 + value_353;
            do {
                AT(uint64, value_142, value_139) = *(uint64 *)&pointer_6[value_139];
                value_139 += 8LL;
            } while (value_138 != value_139);
            value_136 = value_364;
            value_133 = value_355;
            value_137 = value_138;
            if ((uint32)value_138 != (uint32)na) {
            LABEL_149:
                pointer_8 = (uint8 *)(value_88 + value_134);
                do {
                    value_143 = pointer_6[value_137++];
                    *pointer_8 = value_143;
                    pointer_8 += value_135;
                } while (value_79 != value_137);
            }
        }
        value_84 = value_133 + 1;
        value_81 = value_136 + 1;
        pointer_11 += LOW_INT32(vector_67.m256_f32[0]);
        value_83 = value_353 + 1;
        value_82 = value_365 + 1;
    } while ((uint32)value_84 != value_89);
LABEL_172:
    pointer_9 = s;
    initializeFunctionModules_77400((void *)(uint32)value_339, s);
    if ((uint32)value_339 >= 2) {
        value_145 = (uint8)((uint8)value_339 / 7u + 2) * (-25 * (uint8)((uint8)value_339 / 7u + 2) + 10);
        value_146 = value_367 + value_145 + 83;
        value_147 = value_367 + value_145 + 119;
        if ((uint32)value_339 >= 7)
            value_147 = value_146;
        value_341 = value_147;
    }
    if ((uint32)(value_341 - 208) >= 0x7301)
        goto LABEL_389;
    value_148 = *s;
    if ((uint8)(*s - 21) >= 0x9Du)
    LABEL_383:
        ((void __noreturn (*)())assert_fail)("qrcodegen_getSize", "../vendor/qrcodegen/qrcodegen.c", 758,
                                             "(qrcodegen_VERSION_MIN * 4 + 17) <= result && result <= (qrcodegen_VERSION_MAX * 4 + 17)",
                                             *(double *)vector_1.m128i_i64);
    nb = *s;
    LOW32(value_149) = value_148 - 1;
    LOW32(value_349) = value_149;
    value_342 = value_341 & 0x7FF8;
    value_150 = 0;
    do {
        if ((uint32)value_149 == 6)
            LOW32(value_149) = 5;
        if ((uint32)value_149 >= value_148)
        LABEL_376:
            ((void __noreturn (*)())assert_fail)("getModuleBounded", "../vendor/qrcodegen/qrcodegen.c", 774,
                                                 "21 <= qrsize && qrsize <= 177 && 0 <= x && x < qrsize && 0 <= y && y < qrsize",
                                                 *(double *)vector_1.m128i_i64);
        value_151 = value_349;
        value_152 = 0;
        do {
            value_154 = value_152;
            if ((((uint8)value_149 + 1) & 2) == 0)
                value_154 = value_151;
            if (value_154 >= value_148)
                goto LABEL_376;
            value_155 = value_148 * value_154;
            value_156 = (uint32)(value_155 + value_149) >> 3;
            value_157 = pointer_9[value_156 + 1];
            if (_bittest(&value_157, ((uint8)value_155 + (uint8)value_149) & 7) || value_150 >= value_342) {
                pointer_10 = s;
            } else {
                value_158 = 1 << ((value_155 + value_149) & 7);
                value_144 = value_158;
                LOW8(value_144) = value_157 & ~(uint8)value_158;
                value_159 = *(uint8 *)(value_371 + (value_150 >> 3));
                value_160 = value_158 | value_157;
                value_161 = value_144;
                if (_bittest(&value_159, ~(uint8)value_150 & 7))
                    value_161 = value_160;
                pointer_10 = s;
                ++value_150;
                s[value_156 + 1] = value_161;
            }
            value_162 = value_149 - 1 + value_155;
            value_163 = value_162 >> 3;
            value_164 = (uint8)pointer_10[value_163 + 1];
            if (_bittest(&value_164, value_162 & 7) || value_150 >= value_342) {
                pointer_9 = s;
            } else {
                value_165 = value_162 & 7;
                value_144 = (uint32)(1 << value_165);
                value_166 = *(uint8 *)(value_371 + (value_150 >> 3));
                LOW8(value_144) = value_164 & ~(uint8)value_144;
                value_167 = (1 << value_165) | value_164;
                pointer_9 = s;
                value_153 = _bittest(&value_166, ~(uint8)value_150 & 7);
                value_168 = value_144;
                if (value_153)
                    value_168 = value_167;
                ++value_150;
                s[value_163 + 1] = value_168;
            }
            ++value_152;
            value_153 = value_151-- != 0;
        } while (value_153);
        value_87 = (int)value_149 <= 2;
        value_149 = (uint32)(value_149 - 2);
    } while (!value_87);
    if (value_150 != value_342)
        ((void __noreturn (*)())assert_fail)("drawCodewords", "../vendor/qrcodegen/qrcodegen.c", 601, "i == dataLen * 8", value_144,
                                             value_149, *(double *)vector_1.m128i_i64);
    value_169 = value_148 - 7;
    value_170 = 7;
    value_171 = 7 * value_148 + 6;
    do {
        value_172 = value_171;
        value_173 = value_171;
        value_171 += 2 * value_148;
        pointer_9[(value_173 >> 3) + 1] &= ~(uint8)(1 << (value_172 & 7));
        value_174 = 6 * value_148 + value_170;
        value_170 += 2;
        pointer_9[(value_174 >> 3) + 1] &= ~(uint8)(1 << (value_174 & 7));
    } while (value_170 < value_169);
    value_175 = -4;
    value_176 = -7;
    value_177 = -value_148;
    LOW32(value_349) = value_148 - 8;
    value_178 = value_148 * (uint32)value_349;
    do {
        value_179 = value_175 + 3;
        value_180 = -value_175;
        if (value_175 > 0)
            value_180 = value_175;
        if (nb >= 8u && value_179 < value_148 && value_180 < 5)
            pointer_9[(((uint32)value_349 + value_148 * value_179) >> 3) + 1] &= ~(uint8)(1 << ((value_349 + value_148 * value_179) & 7));
        for (j = 0; j != 8; ++j) {
            value_181 = 3 - j;
            if ((int)(3 - j) < 0)
                value_181 = j - 3;
            if (value_180 > value_181)
                value_181 = value_180;
            if (value_181 == 4 || value_181 == 2) {
                if (value_179 < value_148 && j < value_148)
                    s[((value_177 + j) >> 3) + 1] &= ~(uint8)(1 << ((value_177 + j) & 7));
                if ((int)(j + value_169) >= 0 && value_179 < value_148 && j + value_169 < value_148)
                    s[((value_176 + j) >> 3) + 1] &= ~(uint8)(1 << ((value_176 + j) & 7));
                if (j < value_148 && value_175 + (uint32)value_148 - 4 < value_148)
                    s[((value_178 + j) >> 3) + 1] &= ~(uint8)(1 << ((value_178 + j) & 7));
            }
        }
        pointer_9 = s;
        ++value_175;
        value_176 += value_148;
        value_178 += value_148;
        value_177 += value_148;
    } while (value_175 != 5);
    if ((uint32)value_339 != 1) {
        value_182 = ((uint64)(613566757 * value_362) >> 32) + ((uint32)(value_339 - ((uint64)(613566757 * value_362) >> 32)) >> 1);
        value_183 = value_182 & 0xFFFFFFFC;
        value_184 = value_182 >> 2;
        value_185 = value_184 + 2;
        value_186 = value_184 + 2;
        value_349 = (uint32)(value_184 + 1);
        value_187 = value_351;
        value_188 = 2 * ((3 * (int)value_184 + LOW32(vector_66.m256_f32[0])) / (value_183 + 4));
        do {
            *((uint8 *)&value_347 + value_186-- + 3) = value_187;
            value_187 -= value_188;
        } while (value_186 > 1);
        value_189 = 0;
        LOW8(vector_65.m256_f32[0]) = 6;
        value_351 = value_185;
        value_190 =
            (uint32)(((uint64)(613566757 * value_362) >> 32) + ((uint32)(value_339 - ((uint64)(613566757 * value_362) >> 32)) >> 1)) >> 2;
        value_191 = value_190 + 2;
        value_192 = value_190 + 1;
        value_343 = value_191;
        do {
            value_193 = value_349 ^ value_189;
            value_194 = 0;
            do {
                if ((uint32)value_189 | (uint32)value_194 && value_189 | value_194 ^ value_192 && value_194 | value_193) {
                    value_195 = *((uint8 *)vector_65.m256_f32 + value_194);
                    value_196 = value_195 - 1;
                    if (value_196 >= value_148)
                        goto LABEL_377;
                    value_197 = *((uint8 *)vector_65.m256_f32 + value_189);
                    if (!*((uint8 *)vector_65.m256_f32 + value_189))
                        goto LABEL_377;
                    value_198 = value_197 - 1;
                    if (value_197 - 1 >= (uint32)value_148)
                        goto LABEL_377;
                    value_199 = value_148 * value_196;
                    value_200 = value_193;
                    s[((uint32)(value_199 + value_198) >> 3) + 1] &= ~(uint8)(1 << ((value_199 + value_198) & 7));
                    if ((uint8)value_197 >= nb)
                        goto LABEL_377;
                    s[((uint32)(value_199 + value_197) >> 3) + 1] &= ~(uint8)(1 << ((value_199 + value_197) & 7));
                    value_201 = value_197 + 1;
                    if (value_197 + 1 >= (uint32)value_148)
                        goto LABEL_377;
                    s[((uint32)(value_201 + value_199) >> 3) + 1] &= ~(uint8)(1 << ((value_201 + value_199) & 7));
                    if (value_195 >= nb)
                        goto LABEL_377;
                    value_202 = value_195 + 1;
                    value_203 = value_148 * value_195;
                    s[((uint32)(value_203 + value_198) >> 3) + 1] &= ~(uint8)(1 << ((value_203 + value_198) & 7));
                    s[((uint32)(value_203 + value_197) >> 3) + 1] |= 1 << ((value_203 + value_197) & 7);
                    s[((uint32)(value_201 + value_203) >> 3) + 1] &= ~(uint8)(1 << ((value_201 + value_203) & 7));
                    if (value_202 >= value_148)
                        goto LABEL_377;
                    value_204 = value_148 * value_202;
                    value_205 = value_204 + value_198;
                    value_206 = value_204 + value_197;
                    value_207 = value_201 + value_204;
                    value_193 = value_200;
                    value_191 = value_343;
                    value_208 = value_205;
                    value_209 = 1 << (value_205 & 7);
                    pointer_9 = s;
                    s[(value_208 >> 3) + 1] &= ~(uint8)value_209;
                    s[(value_206 >> 3) + 1] &= ~(uint8)(1 << (value_206 & 7));
                    s[(value_207 >> 3) + 1] &= ~(uint8)(1 << (value_207 & 7));
                }
                ++value_194;
            } while (value_191 != value_194);
            ++value_189;
        } while (value_189 != value_351);
        if ((uint32)value_339 >= 7) {
            value_210 = (2 * (((uint32)value_339 << 7) ^ (7973 * ((uint32)value_339 >> 5)))) ^
                        (7973 * ((((uint32)value_339 << 7) ^ (7973 * ((uint32)value_339 >> 5))) >> 11));
            value_211 =
                (2 * ((2 * value_210) ^ (7973 * (value_210 >> 11)))) ^ (7973 * (((2 * value_210) ^ (7973 * (value_210 >> 11))) >> 11));
            value_212 = (value_362 << 12) | (2 * ((2 * value_211) ^ (7973 * (value_211 >> 11)))) ^
                                                (7973 * (((2 * value_211) ^ (7973 * (value_211 >> 11))) >> 11));
            if (value_212 >= 0x40000)
                ((void __noreturn (*)())assert_fail)("drawLightFunctionModules", "../vendor/qrcodegen/qrcodegen.c", 501, "bits >> 18 == 0",
                                                     1, *(double *)vector_1.m128i_i64);
            if (nb < 0xBu)
            LABEL_377:
                ((void __noreturn (*)())assert_fail)("setModuleBounded", "../vendor/qrcodegen/qrcodegen.c", 783,
                                                     "21 <= qrsize && qrsize <= 177 && 0 <= x && x < qrsize && 0 <= y && y < qrsize", 1,
                                                     *(double *)vector_1.m128i_i64);
            value_213 = value_148 - 11;
            value_214 = 0;
            value_215 = value_148 * (value_148 - 10);
            value_216 = value_148 * (value_148 - 9);
            value_217 = value_148 * value_213;
            do {
                value_218 = value_213 >> 3;
                value_219 = pointer_9[value_218 + 1];
                value_220 = (1 << (value_213 & 7)) | value_219;
                value_221 = value_219 & ~(uint8)(1 << (value_213 & 7));
                if ((value_212 & 1) != 0)
                    value_221 = value_220;
                pointer_9[value_218 + 1] = value_221;
                value_222 = (uint32)(value_217 + value_214) >> 3;
                value_223 = pointer_9[value_222 + 1];
                value_224 = value_223 & ~(uint8)(1 << ((value_217 + value_214) & 7));
                value_225 = (1 << ((value_217 + value_214) & 7)) | value_223;
                if ((value_212 & 1) == 0)
                    value_225 = value_224;
                pointer_9[value_222 + 1] = value_225;
                value_226 = (value_213 + 1) >> 3;
                value_227 = pointer_9[value_226 + 1];
                value_228 = value_227 & ~(uint8)(1 << ((value_213 + 1) & 7));
                value_229 = (1 << ((value_213 + 1) & 7)) | value_227;
                if ((value_212 & 2) == 0)
                    value_229 = value_228;
                pointer_9[value_226 + 1] = value_229;
                value_230 = (uint32)(value_215 + value_214) >> 3;
                value_231 = pointer_9[value_230 + 1];
                value_232 = value_231 & ~(uint8)(1 << ((value_215 + value_214) & 7));
                value_233 = (1 << ((value_215 + value_214) & 7)) | value_231;
                if ((value_212 & 2) == 0)
                    value_233 = value_232;
                pointer_9[value_230 + 1] = value_233;
                value_234 = (value_213 + 2) >> 3;
                value_235 = pointer_9[value_234 + 1];
                value_236 = value_235 & ~(uint8)(1 << ((value_213 + 2) & 7));
                value_237 = (1 << ((value_213 + 2) & 7)) | value_235;
                if ((value_212 & 4) == 0)
                    value_237 = value_236;
                pointer_9[value_234 + 1] = value_237;
                value_238 = (uint32)(value_216 + value_214) >> 3;
                value_239 = pointer_9[value_238 + 1];
                value_240 = value_239 & ~(uint8)(1 << ((value_216 + value_214) & 7));
                value_241 = (1 << ((value_216 + value_214) & 7)) | value_239;
                if ((value_212 & 4) == 0)
                    value_241 = value_240;
                value_212 >>= 3;
                ++value_214;
                value_213 += value_148;
                pointer_9[value_238 + 1] = value_241;
            } while (value_214 != 6);
        }
    }
    value_242 = value_371;
    initializeFunctionModules_77400((void *)value_339, value_371);
    if ((uint32)value_354 != -1)
        goto LABEL_373;
    vector_29.m128i_i32[0] = 7;
    vector_29.m128i_i32[1] = 7;
    vector_29.m128i_i32[2] = 7;
    vector_29.m128i_i32[3] = 7;
    LOW32(wide_68) = 7;
    DWORD1(wide_68) = 7;
    DWORD2(wide_68) = 7;
    HIGH32(wide_68) = 7;
    vector_1 = vector_29;
    LOW32(wide_69) = 1;
    DWORD1(wide_69) = 1;
    DWORD2(wide_69) = 1;
    HIGH32(wide_69) = 1;
    LOW32(wide_70) = 1;
    DWORD1(wide_70) = 1;
    DWORD2(wide_70) = 1;
    HIGH32(wide_70) = 1;
    wide_1 = wide_69;
    value_243 = 0x7FFFFFFFFFFFFFFFLL;
    value_244 = 0;
    value_354 = 0xFFFFFFFFLL;
    *(Vec128 *)vector_67.m256_f32 = vector_29;
    *(uint128 *)&vector_67.m256_f32[4] = wide_68;
    *(uint128 *)vector_66.m256_f32 = wide_69;
    *(uint128 *)&vector_66.m256_f32[4] = wide_70;
    while (2) {
        value_355 = value_243;
        ((int64 (*)())applyMask_780a0)(value_242, pointer_9, (uint32)value_244, *(double *)vector_1.m128i_i64, *(double *)&wide_1);
        value_353 = value_244;
        drawFormatBits_78360((void *)value_347, (uint32)value_244, pointer_9);
        value_245 = *pointer_9;
        if ((uint8)(value_245 - 21) >= 0x9Du)
            goto LABEL_383;
        wide_73 = *(uint128 *)vector_67.m256_f32;
        wide_74 = *(uint128 *)&vector_67.m256_f32[4];
        wide_75 = *(uint128 *)vector_66.m256_f32;
        wide_76 = *(uint128 *)&vector_66.m256_f32[4];
        value_246 = 3 * value_245;
        value_247 = 0;
        value_248 = 0;
        value_249 = 0;
        wide_1 = 0u;
        nc = *pointer_9;
        do {
            value_251 = value_245;
            value_252 = value_247;
            value_253 = 0;
            value_254 = 0;
            value_255 = 0;
            memset(&vector_65, 0, 28);
            value_344 = value_247;
            do {
                value_257 = value_248;
                value_259 = pointer_9[(value_252 >> 3) + 1] & (1 << (value_252 & 7));
                if (((value_254 ^ (value_259 != 0)) & 1) != 0) {
                    vector_1.m128i_i64[0] = *(uint64 *)vector_65.m256_f32;
                    value_258 = value_255 == 0;
                    value_260 = 0;
                    if (value_258)
                        value_260 = nc;
                    *(uint64 *)&vector_65.m256_f32[5] = *(uint64 *)&vector_65.m256_f32[4];
                    value_255 = value_253 + value_260;
                    *(uint128 *)&vector_65.m256_f32[1] = *(uint128 *)vector_65.m256_f32;
                    LOW32(vector_65.m256_f32[0]) = value_255;
                    if (!value_254) {
                        if (LOW_INT32(vector_65.m256_f32[1]) > value_246)
                            goto LABEL_375;
                        value_256 = 0;
                        value_261 = 0;
                        if (LOW_INT32(vector_65.m256_f32[1]) > 0 && LOW32(vector_65.m256_f32[2]) == LOW32(vector_65.m256_f32[1])) {
                            value_256 = 0;
                            value_261 = 0;
                            if (*(uint64 *)&vector_65.m256_f32[3] ==
                                    JOIN64(LOW32(vector_65.m256_f32[1]), 3 * LOW32(vector_65.m256_f32[1])) &&
                                LOW32(vector_65.m256_f32[5]) == LOW32(vector_65.m256_f32[1])) {
                                value_261 = value_255 >= 4 * LOW32(vector_65.m256_f32[1]) &&
                                            LOW_INT32(vector_65.m256_f32[6]) >= LOW_INT32(vector_65.m256_f32[1]);
                                value_256 = LOW_INT32(vector_65.m256_f32[6]) >= 4 * LOW32(vector_65.m256_f32[1]) &&
                                            value_255 >= LOW_INT32(vector_65.m256_f32[1]);
                            }
                        }
                        value_257 += 40 * (value_256 + value_261);
                    }
                    value_258 = value_259 == 0;
                    value_253 = 1;
                    value_248 = value_257;
                    value_254 = !value_258;
                } else if (value_253 == 4) {
                    value_253 = 5;
                    value_248 = value_257 + 3;
                } else {
                    value_263 = __OFSUB__(value_253, 5);
                    value_262 = value_253 - 5 < 0;
                    ++value_253;
                    value_248 = (value_262 == value_263) + value_257;
                }
                ++value_252;
                --value_251;
            } while (value_251);
            if (value_254) {
                value_245 = nc;
                value_258 = value_255 == 0;
                value_264 = 0;
                if (value_258)
                    value_264 = nc;
                *(uint64 *)&vector_65.m256_f32[5] = *(uint64 *)&vector_65.m256_f32[4];
                value_255 = value_253 + value_264;
                value_253 = 0;
                *(uint128 *)&vector_65.m256_f32[1] = *(uint128 *)vector_65.m256_f32;
                LOW32(vector_65.m256_f32[0]) = value_255;
            } else {
                value_245 = nc;
            }
            vector_1.m128i_i64[0] = *(uint64 *)vector_65.m256_f32;
            value_265 = 0;
            if (!value_255)
                value_265 = value_245;
            *(uint64 *)&vector_65.m256_f32[5] = *(uint64 *)&vector_65.m256_f32[4];
            *(uint128 *)&vector_65.m256_f32[1] = *(uint128 *)vector_65.m256_f32;
            if (LOW_INT32(vector_65.m256_f32[1]) > value_246)
            LABEL_375:
                ((void __noreturn (*)())assert_fail)("finderPenaltyCountPatterns", "../vendor/qrcodegen/qrcodegen.c", 720,
                                                     "n <= qrsize * 3", *(double *)vector_1.m128i_i64);
            value_250 = 0;
            value_266 = 0;
            if (LOW_INT32(vector_65.m256_f32[1]) > 0 && LOW32(vector_65.m256_f32[2]) == LOW32(vector_65.m256_f32[1])) {
                value_250 = 0;
                value_266 = 0;
                if (*(uint64 *)&vector_65.m256_f32[3] == JOIN64(LOW32(vector_65.m256_f32[1]), 3 * LOW32(vector_65.m256_f32[1])) &&
                    LOW32(vector_65.m256_f32[5]) == LOW32(vector_65.m256_f32[1])) {
                    value_267 = value_265 + value_245 + value_253;
                    value_266 = value_267 >= 4 * LOW32(vector_65.m256_f32[1]) &&
                                LOW_INT32(vector_65.m256_f32[6]) >= LOW_INT32(vector_65.m256_f32[1]);
                    value_250 = LOW_INT32(vector_65.m256_f32[6]) >= 4 * LOW32(vector_65.m256_f32[1]) &&
                                value_267 >= LOW_INT32(vector_65.m256_f32[1]);
                }
            }
            ++value_249;
            value_248 += 40 * (value_250 + value_266);
            value_247 = value_245 + value_344;
        } while (value_249 != value_245);
        value_268 = 0;
        do {
            value_270 = value_245;
            value_271 = value_268;
            value_272 = 0;
            value_273 = 0;
            value_274 = 0;
            memset(&vector_65, 0, 28);
            do {
                value_276 = pointer_9[(value_271 >> 3) + 1] & (1 << (value_271 & 7));
                if (((value_273 ^ (value_276 != 0)) & 1) != 0) {
                    vector_1.m128i_i64[0] = *(uint64 *)vector_65.m256_f32;
                    value_258 = value_274 == 0;
                    value_277 = 0;
                    if (value_258)
                        value_277 = nc;
                    *(uint64 *)&vector_65.m256_f32[5] = *(uint64 *)&vector_65.m256_f32[4];
                    value_274 = value_272 + value_277;
                    *(uint128 *)&vector_65.m256_f32[1] = *(uint128 *)vector_65.m256_f32;
                    LOW32(vector_65.m256_f32[0]) = value_274;
                    if (!value_273) {
                        if (LOW_INT32(vector_65.m256_f32[1]) > value_246)
                            goto LABEL_375;
                        value_275 = 0;
                        value_278 = 0;
                        if (LOW_INT32(vector_65.m256_f32[1]) > 0 && LOW32(vector_65.m256_f32[2]) == LOW32(vector_65.m256_f32[1])) {
                            value_275 = 0;
                            value_278 = 0;
                            if (*(uint64 *)&vector_65.m256_f32[3] ==
                                    JOIN64(LOW32(vector_65.m256_f32[1]), 3 * LOW32(vector_65.m256_f32[1])) &&
                                LOW32(vector_65.m256_f32[5]) == LOW32(vector_65.m256_f32[1])) {
                                value_278 = value_274 >= 4 * LOW32(vector_65.m256_f32[1]) &&
                                            LOW_INT32(vector_65.m256_f32[6]) >= LOW_INT32(vector_65.m256_f32[1]);
                                value_275 = LOW_INT32(vector_65.m256_f32[6]) >= 4 * LOW32(vector_65.m256_f32[1]) &&
                                            value_274 >= LOW_INT32(vector_65.m256_f32[1]);
                            }
                        }
                        value_248 += 40 * (value_275 + value_278);
                    }
                    value_272 = 1;
                    value_273 = value_276 != 0;
                } else if (value_272 == 4) {
                    value_248 += 3LL;
                    value_272 = 5;
                } else {
                    value_263 = __OFSUB__(value_272, 5);
                    value_262 = value_272 - 5 < 0;
                    ++value_272;
                    value_248 += value_262 == value_263;
                }
                value_271 += nc;
                --value_270;
            } while (value_270);
            if (value_273) {
                value_245 = nc;
                value_258 = value_274 == 0;
                value_279 = 0;
                if (value_258)
                    value_279 = nc;
                *(uint64 *)&vector_65.m256_f32[5] = *(uint64 *)&vector_65.m256_f32[4];
                value_274 = value_272 + value_279;
                value_272 = 0;
                *(uint128 *)&vector_65.m256_f32[1] = *(uint128 *)vector_65.m256_f32;
                LOW32(vector_65.m256_f32[0]) = value_274;
            } else {
                value_245 = nc;
            }
            vector_1.m128i_i64[0] = *(uint64 *)vector_65.m256_f32;
            value_280 = 0;
            if (!value_274)
                value_280 = value_245;
            *(uint64 *)&vector_65.m256_f32[5] = *(uint64 *)&vector_65.m256_f32[4];
            *(uint128 *)&vector_65.m256_f32[1] = *(uint128 *)vector_65.m256_f32;
            if (LOW_INT32(vector_65.m256_f32[1]) > value_246)
                goto LABEL_375;
            value_269 = 0;
            value_281 = 0;
            if (LOW_INT32(vector_65.m256_f32[1]) > 0 && LOW32(vector_65.m256_f32[2]) == LOW32(vector_65.m256_f32[1])) {
                value_269 = 0;
                value_281 = 0;
                if (*(uint64 *)&vector_65.m256_f32[3] == JOIN64(LOW32(vector_65.m256_f32[1]), 3 * LOW32(vector_65.m256_f32[1])) &&
                    LOW32(vector_65.m256_f32[5]) == LOW32(vector_65.m256_f32[1])) {
                    value_282 = value_280 + value_245 + value_272;
                    value_281 = value_282 >= 4 * LOW32(vector_65.m256_f32[1]) &&
                                LOW_INT32(vector_65.m256_f32[6]) >= LOW_INT32(vector_65.m256_f32[1]);
                    value_269 = LOW_INT32(vector_65.m256_f32[6]) >= 4 * LOW32(vector_65.m256_f32[1]) &&
                                value_282 >= LOW_INT32(vector_65.m256_f32[1]);
                }
            }
            ++value_268;
            value_248 += 40 * (value_269 + value_281);
        } while (value_268 != value_245);
        if ((uint8)value_245 >= 2u) {
            value_323 = value_245 - 1;
            value_324 = 0;
            value_325 = 1;
            value_326 = value_245;
            value_327 = (value_245 - 1) & ~((int)(value_245 - 1) >> 31);
            do {
                ++value_324;
                if ((uint8)value_245 > 1u) {
                    value_328 = value_325;
                    value_329 = value_323;
                    value_330 = value_326;
                    do {
                        value_331 = pointer_9[((value_328 - 1) >> 3) + 1] & (1 << ((value_328 - 1) & 7));
                        value_332 = pointer_9[(value_328 >> 3) + 1];
                        if ((value_331 != 0) == _bittest(&value_332, value_328 & 7)) {
                            value_333 = pointer_9[(value_330 >> 3) + 1];
                            if ((value_331 != 0) == _bittest(&value_333, value_330 & 7)) {
                                value_334 = pointer_9[((value_330 + 1) >> 3) + 1];
                                if ((value_331 != 0) == _bittest(&value_334, (value_330 + 1) & 7))
                                    value_248 += 3LL;
                            }
                        }
                        ++value_330;
                        ++value_328;
                        --value_329;
                    } while (value_329);
                    value_245 = nc;
                }
                value_326 += value_245;
                value_325 += value_245;
            } while (value_324 != value_327);
        }
        value_283 = 0;
        LOW32(value_284) = 0;
        value_285 = 0;
        value_356 = value_248;
        LOW32(value_360) = value_245 & 0xFFFFFFF8;
        LOW32(pointer_11) = value_245 & 0xFFFFFFE0;
        while (2) {
            if ((uint8)value_245 < 8u) {
                value_286 = 0;
                goto LABEL_349;
            }
            value_287 = 0;
            LOW32(value_350) = value_283;
            LOW32(value_357) = value_284;
            vector_1.m128i_i32[0] = value_245 * value_283;
            if ((uint8)value_245 < 0x20u) {
            LABEL_346:
                *(uint128 *)vector_57.m256i_i8 = value_285;
                vector_57.m256i_i64[2] = 0;
                vector_57.m256i_i64[3] = 0;
                vector_58.m256i_i32[0] = vector_1.m128i_i32[0];
                vector_58.m256i_i32[1] = vector_1.m128i_i32[0];
                vector_58.m256i_i32[2] = vector_1.m128i_i32[0];
                vector_58.m256i_i32[3] = vector_1.m128i_i32[0];
                vector_58.m256i_i32[4] = vector_1.m128i_i32[0];
                vector_58.m256i_i32[5] = vector_1.m128i_i32[0];
                vector_58.m256i_i32[6] = vector_1.m128i_i32[0];
                vector_58.m256i_i32[7] = vector_1.m128i_i32[0];
                do {
                    value_308 = value_287;
                    value_287 += 8;
                    vector_59.m256i_i32[0] = value_308;
                    vector_59.m256i_i32[1] = value_308;
                    vector_59.m256i_i32[2] = value_308;
                    vector_59.m256i_i32[3] = value_308;
                    vector_59.m256i_i32[4] = value_308;
                    vector_59.m256i_i32[5] = value_308;
                    vector_59.m256i_i32[6] = value_308;
                    vector_59.m256i_i32[7] = value_308;
                    vector_60 = v256_paddd((Vec256)block_ae9080, v256_paddd(vector_58, vector_59));
                    vector_61 = v256_psrld(vector_60, 3);
                    wide_101 = *(uint128 *)vector_61.m256i_i8;
                    *(uint64 *)&wide_102 = *(uint64 *)vector_67.m256_f32 & vector_60.m256i_i64[0];
                    *((uint64 *)&wide_102 + 1) = *((uint64 *)&wide_73 + 1) & vector_60.m256i_i64[1];
                    *(uint64 *)&wide_103 = *(uint64 *)&vector_67.m256_f32[4] & vector_60.m256i_i64[2];
                    *((uint64 *)&wide_103 + 1) = *((uint64 *)&wide_74 + 1) & vector_60.m256i_i64[3];
                    *(uint128 *)vector_60.m256i_i8 = wide_102;
                    *(uint128 *)&vector_60.m256i_u64[2] = wide_103;
                    value_309 = (uint32)wide_101;
                    value_310 = DWORD1(wide_101);
                    value_311 = DWORD2(wide_101);
                    value_312 = HIGH32(wide_101);
                    wide_104 = *(uint128 *)&vector_61.m256i_u64[2];
                    vector_62 =
                        v256_pmovzxbd(v_pinsrb(v_pinsrb(v_pinsrb(v_pinsrb(v_pinsrb(v_pinsrb(v_pinsrb((Vec128)pointer_9[value_309 + 1],
                                                                                                     (Vec128)pointer_9[value_310 + 1], 1),
                                                                                            (Vec128)pointer_9[value_311 + 1], 2),
                                                                                   (Vec128)pointer_9[value_312 + 1], 3),
                                                                          (Vec128)pointer_9[(uint32)wide_104 + 1], 4),
                                                                 (Vec128)pointer_9[DWORD1(wide_104) + 1], 5),
                                                        (Vec128)pointer_9[DWORD2(wide_104) + 1], 6),
                                               (Vec128)pointer_9[HIGH32(wide_104) + 1], 7));
                    vector_3 = *(Vec128 *)vector_62.m256i_i8;
                    vector_63 = v256_psrlvd(vector_62, vector_60);
                    *(uint64 *)&wide_105 = wide_75 & vector_63.m256i_i64[0];
                    *((uint64 *)&wide_105 + 1) = *((uint64 *)&wide_75 + 1) & vector_63.m256i_i64[1];
                    *(uint64 *)&wide_106 = wide_76 & vector_63.m256i_i64[2];
                    *((uint64 *)&wide_106 + 1) = *((uint64 *)&wide_76 + 1) & vector_63.m256i_i64[3];
                    *(uint128 *)vector_63.m256i_i8 = wide_105;
                    *(uint128 *)&vector_63.m256i_u64[2] = wide_106;
                    vector_2.m128i_i64[0] = wide_105;
                    vector_57 = v256_paddd(vector_63, vector_57);
                } while ((uint32)value_360 != value_287);
                value_283 = value_350;
                LOW32(value_284) = value_357;
                value_286 = value_360;
                vector_64 = v_paddd(*(Vec128 *)vector_57.m256i_i8, *(Vec128 *)&vector_57.m256i_u64[2]);
                vector_1 = v_paddd(vector_64, v_pshufd(vector_64, 238));
                wide_1 = (int128)AS(long, v_pshufd(vector_1, 85));
                vector_1.m128i_i64[0] = v_paddd(vector_1, (Vec128)wide_1).m128i_u64[0];
                value_285 = vector_1.m128i_i32[0];
                if ((uint32)value_360 != value_245) {
                LABEL_349:
                    value_313 = value_245 - value_286;
                    value_314 = value_284 + value_286;
                    do {
                        value_315 = pointer_9[(value_314 >> 3) + 1];
                        value_285 += _bittest(&value_315, value_314++ & 7);
                        --value_313;
                    } while (value_313);
                }
            } else {
                wide_107 = value_245 * value_283;
                vector_30.m256i_i32[0] = value_245 * value_283;
                vector_30.m256i_i32[1] = value_245 * value_283;
                vector_30.m256i_i32[2] = value_245 * value_283;
                vector_30.m256i_i32[3] = value_245 * value_283;
                vector_30.m256i_i32[4] = value_245 * value_283;
                vector_30.m256i_i32[5] = value_245 * value_283;
                vector_30.m256i_i32[6] = value_245 * value_283;
                vector_30.m256i_i32[7] = value_245 * value_283;
                vector_3 = *(Vec128 *)vector_30.m256i_i8;
                vector_1.m128i_i64[0] = 0x1900000018LL;
                *(uint128 *)vector_31.m256i_i8 = value_285;
                vector_31.m256i_i64[2] = 0;
                vector_31.m256i_i64[3] = 0;
                *(uint128 *)vector_32.m256i_i8 = 0u;
                vector_32.m256i_i64[2] = 0;
                vector_32.m256i_i64[3] = 0;
                value_288 = 0;
                *(uint128 *)vector_33.m256i_i8 = 0u;
                vector_33.m256i_i64[2] = 0;
                vector_33.m256i_i64[3] = 0;
                *(uint128 *)vector_34.m256i_i8 = 0u;
                vector_34.m256i_i64[2] = 0;
                vector_34.m256i_i64[3] = 0;
                do {
                    value_289 = value_288;
                    value_288 += 32;
                    vector_35.m256i_i32[0] = value_289;
                    vector_35.m256i_i32[1] = value_289;
                    vector_35.m256i_i32[2] = value_289;
                    vector_35.m256i_i32[3] = value_289;
                    vector_35.m256i_i32[4] = value_289;
                    vector_35.m256i_i32[5] = value_289;
                    vector_35.m256i_i32[6] = value_289;
                    vector_35.m256i_i32[7] = value_289;
                    vector_36 = v256_paddd(vector_30, vector_35);
                    vector_37 = v256_paddd(vector_36, (Vec256)block_ae7e60);
                    vector_38 = v256_paddd(vector_36, (Vec256)qr_code_block_aec060);
                    vector_39 = v256_paddd((Vec256)block_ae9080, vector_36);
                    vector_40 = v256_paddd(vector_36, (Vec256)qr_code_block_ae9620);
                    vector_41 = v256_psrld(vector_39, 3);
                    wide_77 = *(uint128 *)vector_41.m256i_i8;
                    vector_42 = v256_psrld(vector_40, 3);
                    wide_78 = *(uint128 *)vector_42.m256i_i8;
                    *(uint64 *)&wide_79 = vector_39.m256i_i64[0] & *(uint64 *)vector_67.m256_f32;
                    *((uint64 *)&wide_79 + 1) = vector_39.m256i_i64[1] & *((uint64 *)&wide_73 + 1);
                    *(uint64 *)&wide_80 = vector_39.m256i_i64[2] & *(uint64 *)&vector_67.m256_f32[4];
                    *((uint64 *)&wide_80 + 1) = vector_39.m256i_i64[3] & *((uint64 *)&wide_74 + 1);
                    *(uint128 *)vector_39.m256i_i8 = wide_79;
                    *(uint128 *)&vector_39.m256i_u64[2] = wide_80;
                    *(uint64 *)&wide_81 = *(uint64 *)vector_67.m256_f32 & vector_40.m256i_i64[0];
                    *((uint64 *)&wide_81 + 1) = *((uint64 *)&wide_73 + 1) & vector_40.m256i_i64[1];
                    *(uint64 *)&wide_82 = *(uint64 *)&vector_67.m256_f32[4] & vector_40.m256i_i64[2];
                    *((uint64 *)&wide_82 + 1) = *((uint64 *)&wide_74 + 1) & vector_40.m256i_i64[3];
                    *(uint128 *)vector_40.m256i_i8 = wide_81;
                    *(uint128 *)&vector_40.m256i_u64[2] = wide_82;
                    value_290 = (uint32)wide_77;
                    value_291 = DWORD1(wide_77);
                    value_292 = DWORD2(wide_77);
                    value_293 = HIGH32(wide_77);
                    wide_83 = *(uint128 *)&vector_41.m256i_u64[2];
                    value_294 = (uint32)wide_83;
                    value_295 = DWORD1(wide_83);
                    value_296 = DWORD2(wide_83);
                    value_297 = HIGH32(wide_83);
                    vector_43 = v256_psrld(vector_37, 3);
                    wide_84 = *(uint128 *)vector_43.m256i_i8;
                    vector_44 = v256_psrld(vector_38, 3);
                    wide_85 = *(uint128 *)vector_44.m256i_i8;
                    *(uint64 *)&wide_86 = vector_37.m256i_i64[0] & *(uint64 *)vector_67.m256_f32;
                    *((uint64 *)&wide_86 + 1) = vector_37.m256i_i64[1] & *((uint64 *)&wide_73 + 1);
                    *(uint64 *)&wide_87 = vector_37.m256i_i64[2] & *(uint64 *)&vector_67.m256_f32[4];
                    *((uint64 *)&wide_87 + 1) = vector_37.m256i_i64[3] & *((uint64 *)&wide_74 + 1);
                    *(uint128 *)vector_37.m256i_i8 = wide_86;
                    *(uint128 *)&vector_37.m256i_u64[2] = wide_87;
                    *(uint64 *)&wide_88 = *(uint64 *)vector_67.m256_f32 & vector_38.m256i_i64[0];
                    *((uint64 *)&wide_88 + 1) = *((uint64 *)&wide_73 + 1) & vector_38.m256i_i64[1];
                    *(uint64 *)&wide_89 = *(uint64 *)&vector_67.m256_f32[4] & vector_38.m256i_i64[2];
                    *((uint64 *)&wide_89 + 1) = *((uint64 *)&wide_74 + 1) & vector_38.m256i_i64[3];
                    *(uint128 *)vector_38.m256i_i8 = wide_88;
                    *(uint128 *)&vector_38.m256i_u64[2] = wide_89;
                    wide_90 = *(uint128 *)&vector_43.m256i_u64[2];
                    value_298 = (uint32)wide_84;
                    value_299 = DWORD1(wide_84);
                    value_300 = (uint32)wide_90;
                    value_345 = DWORD2(wide_84);
                    value_340 = HIGH32(wide_84);
                    value_301 = (uint8)s[value_290 + 1];
                    value_302 = DWORD1(wide_90);
                    vector_45 = v_pinsrb((Vec128)value_301, (Vec128)(uint8)s[value_291 + 1], 1);
                    value_303 = DWORD2(wide_90);
                    vector_46 = v_pinsrb(vector_45, (Vec128)(uint8)s[value_292 + 1], 2);
                    value_304 = HIGH32(wide_90);
                    vector_47 = v_pinsrb(vector_46, (Vec128)(uint8)s[value_293 + 1], 3);
                    wide_91 = *(uint128 *)&vector_44.m256i_u64[2];
                    vector_48 =
                        v_pinsrb(v_pinsrb(v_pinsrb(vector_47, (Vec128)(uint8)s[value_294 + 1], 4), (Vec128)(uint8)s[value_295 + 1], 5),
                                 (Vec128)(uint8)s[value_296 + 1], 6);
                    value_351 = HIGH32(wide_85);
                    LOW32(value_298) = (uint8)s[value_298 + 1];
                    *(Vec128 *)vector_44.m256i_i8 = v_pinsrb(vector_48, (Vec128)(uint8)s[value_297 + 1], 7);
                    value_349 = (uint32)wide_91;
                    value_305 = (uint32)wide_78;
                    vector_49 = v_pinsrb(v_pinsrb(v_pinsrb(v_pinsrb((Vec128)(uint32)value_298, (Vec128)(uint8)s[value_299 + 1], 1),
                                                           (Vec128)(uint8)s[value_345 + 1], 2),
                                                  (Vec128)(uint8)s[value_340 + 1], 3),
                                         (Vec128)(uint8)s[value_300 + 1], 4);
                    value_346 = DWORD1(wide_78);
                    value_306 = DWORD2(wide_78);
                    vector_50 = v_pinsrb(v_pinsrb(vector_49, (Vec128)(uint8)s[value_302 + 1], 5), (Vec128)(uint8)s[value_303 + 1], 6);
                    value_307 = HIGH32(wide_78);
                    wide_92 = *(uint128 *)&vector_42.m256i_u64[2];
                    vector_51 = v256_psrlvd(v256_pmovzxbd(*(Vec128 *)vector_44.m256i_i8), vector_39);
                    vector_52 = v256_psrlvd(v256_pmovzxbd(v_pinsrb(vector_50, (Vec128)(uint8)s[value_304 + 1], 7)), vector_37);
                    vector_53 =
                        v256_psrlvd(v256_pmovzxbd(v_pinsrb(
                                        v_pinsrb(v_pinsrb(v_pinsrb(v_pinsrb(v_pinsrb(v_pinsrb((Vec128)(uint8)s[(uint32)wide_85 + 1],
                                                                                              (Vec128)(uint8)s[DWORD1(wide_85) + 1], 1),
                                                                                     (Vec128)(uint8)s[DWORD2(wide_85) + 1], 2),
                                                                            (Vec128)(uint8)s[HIGH32(wide_85) + 1], 3),
                                                                   (Vec128)(uint8)s[(uint32)wide_91 + 1], 4),
                                                          (Vec128)(uint8)s[DWORD1(wide_91) + 1], 5),
                                                 (Vec128)(uint8)s[DWORD2(wide_91) + 1], 6),
                                        (Vec128)(uint8)s[HIGH32(wide_91) + 1], 7)),
                                    vector_38);
                    pointer_9 = s;
                    vector_54 = v256_psrlvd(
                        v256_pmovzxbd(v_pinsrb(v_pinsrb(v_pinsrb(v_pinsrb(v_pinsrb(v_pinsrb(v_pinsrb((Vec128)(uint8)s[value_305 + 1],
                                                                                                     (Vec128)(uint8)s[value_346 + 1], 1),
                                                                                            (Vec128)(uint8)s[value_306 + 1], 2),
                                                                                   (Vec128)(uint8)s[value_307 + 1], 3),
                                                                          (Vec128)(uint8)s[(uint32)wide_92 + 1], 4),
                                                                 (Vec128)(uint8)s[DWORD1(wide_92) + 1], 5),
                                                        (Vec128)(uint8)s[DWORD2(wide_92) + 1], 6),
                                               (Vec128)(uint8)s[HIGH32(wide_92) + 1], 7)),
                        vector_40);
                    wide_75 = *(uint128 *)vector_66.m256_f32;
                    wide_76 = *(uint128 *)&vector_66.m256_f32[4];
                    *(uint64 *)&wide_93 = vector_51.m256i_i64[0] & *(uint64 *)vector_66.m256_f32;
                    *((uint64 *)&wide_93 + 1) = vector_51.m256i_i64[1] & *((uint64 *)&wide_75 + 1);
                    *(uint64 *)&wide_94 = vector_51.m256i_i64[2] & *(uint64 *)&vector_66.m256_f32[4];
                    *((uint64 *)&wide_94 + 1) = vector_51.m256i_i64[3] & *((uint64 *)&wide_76 + 1);
                    *(uint128 *)vector_51.m256i_i8 = wide_93;
                    *(uint128 *)&vector_51.m256i_u64[2] = wide_94;
                    *(uint64 *)&wide_95 = vector_52.m256i_i64[0] & *(uint64 *)vector_66.m256_f32;
                    *((uint64 *)&wide_95 + 1) = vector_52.m256i_i64[1] & *((uint64 *)&wide_75 + 1);
                    *(uint64 *)&wide_96 = vector_52.m256i_i64[2] & *(uint64 *)&vector_66.m256_f32[4];
                    *((uint64 *)&wide_96 + 1) = vector_52.m256i_i64[3] & *((uint64 *)&wide_76 + 1);
                    *(uint128 *)vector_52.m256i_i8 = wide_95;
                    *(uint128 *)&vector_52.m256i_u64[2] = wide_96;
                    *(uint64 *)&wide_97 = *(uint64 *)vector_66.m256_f32 & vector_53.m256i_i64[0];
                    *((uint64 *)&wide_97 + 1) = *((uint64 *)&wide_75 + 1) & vector_53.m256i_i64[1];
                    *(uint64 *)&wide_98 = *(uint64 *)&vector_66.m256_f32[4] & vector_53.m256i_i64[2];
                    *((uint64 *)&wide_98 + 1) = *((uint64 *)&wide_76 + 1) & vector_53.m256i_i64[3];
                    *(uint128 *)vector_53.m256i_i8 = wide_97;
                    *(uint128 *)&vector_53.m256i_u64[2] = wide_98;
                    *(uint64 *)&wide_3 = wide_97;
                    *(uint64 *)&wide_99 = *(uint64 *)vector_66.m256_f32 & vector_54.m256i_i64[0];
                    *((uint64 *)&wide_99 + 1) = *((uint64 *)&wide_75 + 1) & vector_54.m256i_i64[1];
                    *(uint64 *)&wide_100 = *(uint64 *)&vector_66.m256_f32[4] & vector_54.m256i_i64[2];
                    *((uint64 *)&wide_100 + 1) = *((uint64 *)&wide_76 + 1) & vector_54.m256i_i64[3];
                    *(uint128 *)vector_54.m256i_i8 = wide_99;
                    *(uint128 *)&vector_54.m256i_u64[2] = wide_100;
                    *(uint64 *)&wide_2 = wide_99;
                    vector_31 = v256_paddd(vector_51, vector_31);
                    vector_32 = v256_paddd(vector_52, vector_32);
                    vector_33 = v256_paddd(vector_53, vector_33);
                    wide_71 = *(uint128 *)vector_33.m256i_i8;
                    vector_34 = v256_paddd(vector_54, vector_34);
                    wide_72 = *(uint128 *)vector_34.m256i_i8;
                } while ((uint32)pointer_11 != value_288);
                value_245 = nc;
                vector_55 = v256_paddd(vector_34, v256_paddd(vector_33, v256_paddd(vector_32, vector_31)));
                vector_56 = v_paddd(*(Vec128 *)vector_55.m256i_i8, *(Vec128 *)&vector_55.m256i_u64[2]);
                wide_1 = (int128)AS(long, v_paddd(vector_56, v_pshufd(vector_56, 238)));
                vector_2 = v_pshufd((Vec128)wide_1, 85);
                *(uint64 *)&wide_1 = v_paddd((Vec128)wide_1, vector_2).m128i_u64[0];
                value_285 = wide_1;
                if ((uint32)pointer_11 != nc) {
                    vector_1.m128i_i64[0] = wide_107;
                    value_248 = value_356;
                    value_283 = value_350;
                    LOW32(value_284) = value_357;
                    value_287 = (int)pointer_11;
                    value_286 = (int)pointer_11;
                    if ((nc & 0x18) == 0)
                        goto LABEL_349;
                    goto LABEL_346;
                }
                value_248 = value_356;
                value_283 = value_350;
                LOW32(value_284) = value_357;
            }
            ++value_283;
            value_284 = value_245 + (uint32)value_284;
            if (value_283 != value_245)
                continue;
            break;
        }
        value_316 = value_245 * value_245;
        value_317 = 20LL * (int)value_285;
        value_318 = 5LL * (uint32)(2 * value_316);
        value_319 = value_317 - value_318;
        value_87 = value_318 < value_317;
        value_320 = value_318 - value_317;
        if (value_87)
            value_320 = value_319;
        value_321 = value_316 + value_320 - 1;
        if (HIGH32(value_321))
            value_322 = value_321 / value_316;
        else
            value_322 = (uint32)value_321 / (uint32)value_316;
        value_335 = value_354;
        if (value_322 - 1 >= 0xA)
            ((void __noreturn (*)())assert_fail)("getPenaltyScore", "../vendor/qrcodegen/qrcodegen.c", 709, "0 <= k && k <= 9", value_284,
                                                 *(double *)vector_1.m128i_i64, *(double *)&wide_1, *(double *)vector_2.m128i_i64,
                                                 *(double *)vector_3.m128i_i64, *(double *)&wide_71, *(double *)&wide_72,
                                                 *(double *)&wide_2, *(double *)&wide_3);
        value_243 = value_355;
        value_336 = value_248 + (uint32)(10 * value_322 - 10);
        if (value_336 >= 0x2732B9)
            ((void __noreturn (*)())assert_fail)("getPenaltyScore", "../vendor/qrcodegen/qrcodegen.c", 711,
                                                 "0 <= result && result <= 2568888L", value_284, *(double *)vector_1.m128i_i64,
                                                 *(double *)&wide_1, *(double *)vector_2.m128i_i64, *(double *)vector_3.m128i_i64,
                                                 *(double *)&wide_71, *(double *)&wide_72, *(double *)&wide_2, *(double *)&wide_3);
        value_337 = value_353;
        value_242 = value_371;
        if (value_336 < value_355) {
            value_243 = value_336;
            value_335 = (uint32)value_353;
        }
        value_354 = value_335;
        ((int64 (*)())applyMask_780a0)(value_371, pointer_9, (uint32)value_353, *(double *)vector_1.m128i_i64, *(double *)&wide_1);
        value_244 = (uint32)(value_337 + 1);
        if ((uint32)value_244 != 8)
            continue;
        break;
    }
LABEL_373:
    value_338 = value_354;
    if ((uint32)value_354 >= 8)
        ((void __noreturn (*)())assert_fail)("qrcodegen_encodeSegmentsAdvanced", "../vendor/qrcodegen/qrcodegen.c", 283,
                                             "0 <= (int)mask && (int)mask <= 7", *(double *)vector_1.m128i_i64);
    ((int64 (*)())applyMask_780a0)(value_371, pointer_9, (uint32)value_354, *(double *)vector_1.m128i_i64, *(double *)&wide_1);
    drawFormatBits_78360((void *)value_347, value_338, pointer_9);
    return 1;
}

// Packs a string of digits into a numeric QR data segment.
int64 qrcodegen_makeNumeric_76b00(int64 arg_1, const char *text_1, void *pointer_1) {
    uint64 value_1;
    uint32 value_2, value_5, value_16;
    char value_3, value_8, value_13;
    int value_4, value_6, value_9, value_10, value_11, value_12, value_14;
    uint8 value_7;
    bool value_15;
    char *text_2;

    if (!text_1)
        assert_fail("qrcodegen_makeNumeric", "../vendor/qrcodegen/qrcodegen.c", 894, "digits != NULL");
    value_1 = strlen(text_1);
    *(uint32 *)arg_1 = 1;
    if (value_1 > 0x2666)
        assert_fail("qrcodegen_makeNumeric", "../vendor/qrcodegen/qrcodegen.c", 899, "bitLen != LENGTH_OVERFLOW");
    AT(uint32, arg_1, 4) = value_1;
    value_2 = (10 * (int)value_1 + 2) / 3u;
    if (value_1)
        memset(pointer_1, 0, (value_2 + 7) >> 3);
    value_3 = *text_1;
    if (*text_1) {
        value_16 = value_2;
        text_2 = text_1 + 1;
        value_4 = 0;
        value_5 = 0;
        value_6 = 0;
        do {
            value_7 = value_3 - 48;
            if (value_7 >= 0xAu) {
                AT(uint32, arg_1, 16) = value_6;
                assert_fail("qrcodegen_makeNumeric", "../vendor/qrcodegen/qrcodegen.c", 909, "'0' <= c && c <= '9'");
            }
            ++value_4;
            value_5 = value_7 + 10 * value_5;
            if (value_4 == 3) {
                if (value_5 > 0x3FF) {
                    AT(uint32, arg_1, 16) = value_6;
                LABEL_24:
                    assert_fail("appendBitsToBuffer", "../vendor/qrcodegen/qrcodegen.c", 189,
                                "0 <= numBits && numBits <= 16 && (unsigned long)val >> numBits == 0");
                }
                value_8 = ~(uint8)value_6 & 7;
                *((uint8 *)pointer_1 + (value_6 >> 3)) |= value_5 >> 9 << value_8;
                *((uint8 *)pointer_1 + ((value_6 + 1) >> 3)) |= ((value_5 >> 8) & 1) << (~(value_6 + 1) & 7);
                *((uint8 *)pointer_1 + ((value_6 + 2) >> 3)) |= ((value_5 >> 7) & 1) << (~(value_6 + 2) & 7);
                *((uint8 *)pointer_1 + ((value_6 + 3) >> 3)) |= ((value_5 >> 6) & 1) << (~(value_6 + 3) & 7);
                *((uint8 *)pointer_1 + ((value_6 + 4) >> 3)) |= ((value_5 >> 5) & 1) << (~(value_6 + 4) & 7);
                *((uint8 *)pointer_1 + ((value_6 + 5) >> 3)) |= ((value_5 >> 4) & 1) << (~(value_6 + 5) & 7);
                value_9 = (value_5 >> 2) & 1;
                *((uint8 *)pointer_1 + ((value_6 + 6) >> 3)) |= ((value_5 >> 3) & 1) << (~(value_6 + 6) & 7);
                value_10 = ((value_5 >> 1) & 1) << value_8;
                value_4 = 0;
                *((uint8 *)pointer_1 + ((value_6 + 7) >> 3)) |= value_9 << (~(value_6 + 7) & 7);
                *((uint8 *)pointer_1 + ((value_6 + 8) >> 3)) |= value_10;
                value_11 = value_6 + 9;
                value_6 += 10;
                *((uint8 *)pointer_1 + (value_11 >> 3)) |= (value_7 & 1) << (~(uint8)value_11 & 7);
                value_5 = 0;
            }
            value_3 = *text_2++;
        } while (value_3);
        AT(uint32, arg_1, 16) = value_6;
        if (value_4 <= 0) {
            if (value_6 == value_16)
                goto LABEL_19;
        LABEL_21:
            assert_fail("qrcodegen_makeNumeric", "../vendor/qrcodegen/qrcodegen.c", 920, "result.bitLength == bitLen");
        }
        value_12 = 3 * value_4;
        if ((uint64)value_5 >> (3 * (uint8)value_4 + 1))
            goto LABEL_24;
        value_2 = value_16;
        do {
            value_13 = value_6;
            value_14 = value_6++;
            *((uint8 *)pointer_1 + (value_14 >> 3)) |= ((value_5 >> value_12) & 1) << (~value_13 & 7);
            value_15 = value_12 == -1 || value_12 == 0;
            --value_12;
        } while (!value_15);
    } else {
        value_6 = 0;
    }
    AT(uint32, arg_1, 16) = value_6;
    if (value_6 != value_2)
        goto LABEL_21;
LABEL_19:
    AT(uint64, arg_1, 8) = pointer_1;
    return arg_1;
}

// Packs text into an alphanumeric QR data segment.
uint32 *qrcodegen_makeAlphanumeric_76e90(uint32 *pointer_1, const char *text_1, void *pointer_2) {
    uint64 value_2, value_3;
    char value_4, value_11;
    int value_5, value_7, value_8, value_9, value_12, value_13, value_14, value_15, value_16;
    uint32 value_6, value_10;
    uint32 *value_1;
    char *text_2;
    void *pointer_3;

    if (!text_1)
        assert_fail("qrcodegen_makeAlphanumeric", "../vendor/qrcodegen/qrcodegen.c", 928, "text != NULL");
    value_1 = pointer_1;
    value_2 = strlen(text_1);
    *pointer_1 = 2;
    if (value_2 > 0x1745)
        assert_fail("qrcodegen_makeAlphanumeric", "../vendor/qrcodegen/qrcodegen.c", 933, "bitLen != LENGTH_OVERFLOW");
    pointer_1[1] = value_2;
    value_3 = (11 * value_2 + 1) >> 1;
    if (value_3)
        memset(pointer_2, 0, (value_3 + 7) >> 3);
    value_4 = *text_1;
    if (*text_1) {
        text_2 = text_1 + 1;
        value_5 = 0;
        value_6 = 0;
        value_7 = 0;
        value_16 = value_3;
        do {
            value_8 = value_5;
            pointer_3 = memchr("0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ $%*+-./:", value_4, 0x2Eu);
            if (!pointer_3) {
                pointer_1[4] = value_7;
                assert_fail("qrcodegen_makeAlphanumeric", "../vendor/qrcodegen/qrcodegen.c", 943, "temp != NULL");
            }
            value_9 = 9 * value_6;
            value_10 = (uint32)pointer_3 - AS(uint32, "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ $%*+-./:");
            value_5 = 1;
            value_6 = 5 * value_9 + value_10;
            if (value_8 == 1) {
                if (value_6 > 0x7FF) {
                    pointer_1[4] = value_7;
                LABEL_22:
                    assert_fail("appendBitsToBuffer", "../vendor/qrcodegen/qrcodegen.c", 189,
                                "0 <= numBits && numBits <= 16 && (unsigned long)val >> numBits == 0");
                }
                value_11 = ~(uint8)value_7 & 7;
                *((uint8 *)pointer_2 + (value_7 >> 3)) |= value_6 >> 10 << value_11;
                *((uint8 *)pointer_2 + ((value_7 + 1) >> 3)) |= ((value_6 >> 9) & 1) << (~(value_7 + 1) & 7);
                *((uint8 *)pointer_2 + ((value_7 + 2) >> 3)) |= ((value_6 >> 8) & 1) << (~(value_7 + 2) & 7);
                *((uint8 *)pointer_2 + ((value_7 + 3) >> 3)) |= ((value_6 >> 7) & 1) << (~(value_7 + 3) & 7);
                *((uint8 *)pointer_2 + ((value_7 + 4) >> 3)) |= ((value_6 >> 6) & 1) << (~(value_7 + 4) & 7);
                *((uint8 *)pointer_2 + ((value_7 + 5) >> 3)) |= ((value_6 >> 5) & 1) << (~(value_7 + 5) & 7);
                *((uint8 *)pointer_2 + ((value_7 + 6) >> 3)) |= ((value_6 >> 4) & 1) << (~(value_7 + 6) & 7);
                *((uint8 *)pointer_2 + ((value_7 + 7) >> 3)) |= ((value_6 >> 3) & 1) << (~(value_7 + 7) & 7);
                *((uint8 *)pointer_2 + ((value_7 + 8) >> 3)) |= ((value_6 >> 2) & 1) << value_11;
                *((uint8 *)pointer_2 + ((value_7 + 9) >> 3)) |= ((value_6 >> 1) & 1) << (~(value_7 + 9) & 7);
                value_12 = value_7 + 10;
                value_7 += 11;
                value_13 = (value_6 & 1) << (~(uint8)value_12 & 7);
                value_6 = 0;
                *((uint8 *)pointer_2 + (value_12 >> 3)) |= value_13;
                value_5 = 0;
            }
            value_4 = *text_2++;
        } while (value_4);
        pointer_1[4] = value_7;
        if (value_8 == 1) {
            value_1 = pointer_1;
            LOW32(value_3) = value_16;
            goto LABEL_18;
        }
        LOW32(value_3) = value_16;
        if (value_6 > 0x3F)
            goto LABEL_22;
        *((uint8 *)pointer_2 + (value_7 >> 3)) |= value_6 >> 5 << (~(uint8)value_7 & 7);
        *((uint8 *)pointer_2 + ((value_7 + 1) >> 3)) |= ((value_6 >> 4) & 1) << (~(value_7 + 1) & 7);
        *((uint8 *)pointer_2 + ((value_7 + 2) >> 3)) |= ((value_6 >> 3) & 1) << (~(value_7 + 2) & 7);
        *((uint8 *)pointer_2 + ((value_7 + 3) >> 3)) |= ((value_6 >> 2) & 1) << (~(value_7 + 3) & 7);
        *((uint8 *)pointer_2 + ((value_7 + 4) >> 3)) |= ((value_6 >> 1) & 1) << (~(value_7 + 4) & 7);
        value_14 = value_7 + 5;
        value_7 += 6;
        value_15 = (value_6 & 1) << (~(uint8)value_14 & 7);
        value_1 = pointer_1;
        *((uint8 *)pointer_2 + (value_14 >> 3)) |= value_15;
    } else {
        value_7 = 0;
    }
    value_1[4] = value_7;
LABEL_18:
    if (value_7 != (uint32)value_3)
        assert_fail("qrcodegen_makeAlphanumeric", "../vendor/qrcodegen/qrcodegen.c", 954, "result.bitLength == bitLen");
    *((uint64 *)value_1 + 1) = pointer_2;
    return value_1;
}

// ============================================================================
//  Drawing The Grid
// ============================================================================

// Returns how many data codewords a QR version and error level can hold.
int64 getNumDataCodewords(uint32 arg_1, int arg_2) {
    uint32 value_1, value_4;
    int value_2, value_3;

    if (arg_2 < 0)
        assert_fail("getNumDataCodewords", "../vendor/qrcodegen/qrcodegen.c", 332, "0 <= e && e < 4");
    if (arg_1 >= 0x29)
        assert_fail("getNumRawDataModules", "../vendor/qrcodegen/qrcodegen.c", 343,
                    "qrcodegen_VERSION_MIN <= ver && ver <= qrcodegen_VERSION_MAX");
    value_1 = arg_1 * (16 * arg_1 + 128);
    if (arg_1 < 2) {
        value_4 = value_1 + 64;
    } else {
        value_2 = (uint8)((uint8)arg_1 / 7u + 2) * (-25 * (uint8)((uint8)arg_1 / 7u + 2) + 10);
        value_3 = value_1 + value_2 + 83;
        value_4 = value_1 + value_2 + 119;
        if (arg_1 >= 7)
            value_4 = value_3;
    }
    if (value_4 - 208 >= 0x7301)
        assert_fail("getNumRawDataModules", "../vendor/qrcodegen/qrcodegen.c", 351, "208 <= result && result <= 29648");
    return (value_4 >> 3) - qr_code_data_b008f0[41 * arg_2 + arg_1] * qr_code_data_b00840[41 * arg_2 + arg_1];
}

// Clears a QR grid and marks the function pattern areas of a version.
int64 initializeFunctionModules(void *pointer_1, int64 arg_1) {
    int64 value_1, value_2, value_5, value_32, value_34, value_36, value_39, value_40, result, value_53, value_54, value_59, value_60,
        value_63;
    int64 value_64, value_65, value_66, value_67, value_68, value_69, value_70;
    int value_3, value_4, value_6, value_9, value_12, value_13, value_27, value_29, value_45, value_47, value_48, value_56, value_58;
    char value_7, value_24, value_42, value_61;
    uint32 value_8, value_10, value_11, value_14, value_15, value_16, value_17, value_18, value_19, value_20, value_21, value_22, value_23,
        value_25;
    uint32 value_26, value_28, value_30, value_31, value_33, value_35, value_37, value_38, value_43, value_44, value_46, value_49, value_50,
        value_51;
    uint32 value_52, value_57, value_62;
    Vec256 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_12,
        vector_13, vector_14;
    Vec256 vector_16;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7;
    Vec128 vector_15, vector_17, vector_18, vector_19, vector_20;
    uint64 value_41;
    uint8 value_55;
    uint8 *pointer_2;
    uint8 buffer_1[7];

    value_1 = (uint32)pointer_1;
    value_2 = arg_1;
    value_3 = 0;
    value_4 = 4 * (uint32)pointer_1 + 17;
    memset((void *)arg_1, 0, ((uint32)((4 * value_1 + 17) * (4 * value_1 + 17) + 7) >> 3) + 1);
    *(uint8 *)arg_1 = value_4;
    if ((uint8)(4 * (uint8)pointer_1 - 4) > 0x9Cu)
        goto LABEL_79;
    value_5 = (uint8)value_4;
    value_70 = (uint32)(4 * (uint32)pointer_1);
    value_6 = 6;
    do {
        if ((uint8)value_4 == value_3 || (uint8)value_4 <= 6u)
            goto LABEL_79;
        value_7 = value_6;
        value_8 = value_6;
        ++value_3;
        value_6 += (uint8)value_4;
        *(uint8 *)(value_2 + (value_8 >> 3) + 1) |= 1 << (value_7 & 7);
    } while (value_4 != value_3);
    value_9 = 0;
    do {
        if ((uint8)value_4 == value_9)
            goto LABEL_79;
        value_10 = 6 * (uint8)value_4 + value_9++;
        *(uint8 *)(value_2 + (value_10 >> 3) + 1) |= 1 << (value_10 & 7);
    } while (value_4 != value_9);
    value_11 = 0;
    value_12 = 0;
    value_67 = value_1;
    do {
        if ((uint8)value_4 == value_12)
            goto LABEL_79;
        ++value_12;
        value_13 = 1 << (value_11 & 7);
        *(uint8 *)(value_2 + (value_11 >> 3) + 1) |= value_13;
        *(uint8 *)(value_2 + ((value_11 + 1) >> 3) + 1) |= 1 << ((value_11 + 1) & 7);
        *(uint8 *)(value_2 + ((value_11 + 2) >> 3) + 1) |= 1 << ((value_11 + 2) & 7);
        *(uint8 *)(value_2 + ((value_11 + 3) >> 3) + 1) |= 1 << ((value_11 + 3) & 7);
        *(uint8 *)(value_2 + ((value_11 + 4) >> 3) + 1) |= 1 << ((value_11 + 4) & 7);
        *(uint8 *)(value_2 + ((value_11 + 5) >> 3) + 1) |= 1 << ((value_11 + 5) & 7);
        *(uint8 *)(value_2 + ((value_11 + 6) >> 3) + 1) |= 1 << ((value_11 + 6) & 7);
        *(uint8 *)(value_2 + ((value_11 + 7) >> 3) + 1) |= 1 << ((value_11 + 7) & 7);
        value_14 = value_11 + 8;
        value_11 += (uint8)value_4;
        *(uint8 *)(value_2 + (value_14 >> 3) + 1) |= value_13;
    } while (value_12 != 9);
    value_64 = 2 * (uint32)(uint8)value_4;
    value_15 = 0;
    value_16 = value_70 + 16;
    value_17 = value_70 + 9;
    value_18 = value_70 + 10;
    value_19 = value_70 + 12;
    value_20 = value_70 + 13;
    value_21 = value_70 + 14;
    value_22 = value_70 + 15;
    value_23 = value_70 + 16;
    LOW32(value_69) = value_70 + 11;
    do {
        if (value_15 >= (uint32)value_5)
            goto LABEL_79;
        if ((int)value_70 < -9)
            goto LABEL_79;
        if (value_17 >= (uint32)value_5)
            goto LABEL_79;
        *(uint8 *)(value_2 + ((value_23 - 7) >> 3) + 1) |= 1 << ((value_23 - 7) & 7);
        if (value_18 >= (uint32)value_5)
            goto LABEL_79;
        *(uint8 *)(value_2 + ((value_23 - 6) >> 3) + 1) |= 1 << ((value_23 - 6) & 7);
        if ((uint32)value_69 >= (uint32)value_5)
            goto LABEL_79;
        *(uint8 *)(value_2 + ((value_23 - 5) >> 3) + 1) |= 1 << ((value_23 - 5) & 7);
        if (value_19 >= (uint32)value_5)
            goto LABEL_79;
        *(uint8 *)(value_2 + ((value_23 - 4) >> 3) + 1) |= 1 << ((value_23 - 4) & 7);
        if (value_20 >= (uint32)value_5)
            goto LABEL_79;
        *(uint8 *)(value_2 + ((value_23 - 3) >> 3) + 1) |= 1 << ((value_23 - 3) & 7);
        if (value_21 >= (uint32)value_5)
            goto LABEL_79;
        *(uint8 *)(value_2 + ((value_23 - 2) >> 3) + 1) |= 1 << ((value_23 - 2) & 7);
        if (value_22 >= (uint32)value_5)
            goto LABEL_79;
        *(uint8 *)(value_2 + ((value_23 - 1) >> 3) + 1) |= 1 << ((value_23 - 1) & 7);
        if (value_16 >= (uint32)value_5)
            goto LABEL_79;
        value_24 = value_23;
        value_25 = value_23;
        ++value_15;
        value_23 += value_5;
        *(uint8 *)(value_2 + (value_25 >> 3) + 1) |= 1 << (value_24 & 7);
    } while (value_15 != 9);
    value_26 = value_67;
    value_27 = 0;
    value_28 = value_5 * value_17;
    do {
        if (value_17 + value_27 >= (uint32)value_5)
            goto LABEL_79;
        ++value_27;
        value_29 = 1 << (value_28 & 7);
        *(uint8 *)(value_2 + (value_28 >> 3) + 1) |= value_29;
        *(uint8 *)(value_2 + ((value_28 + 1) >> 3) + 1) |= 1 << ((value_28 + 1) & 7);
        *(uint8 *)(value_2 + ((value_28 + 2) >> 3) + 1) |= 1 << ((value_28 + 2) & 7);
        *(uint8 *)(value_2 + ((value_28 + 3) >> 3) + 1) |= 1 << ((value_28 + 3) & 7);
        *(uint8 *)(value_2 + ((value_28 + 4) >> 3) + 1) |= 1 << ((value_28 + 4) & 7);
        *(uint8 *)(value_2 + ((value_28 + 5) >> 3) + 1) |= 1 << ((value_28 + 5) & 7);
        *(uint8 *)(value_2 + ((value_28 + 6) >> 3) + 1) |= 1 << ((value_28 + 6) & 7);
        *(uint8 *)(value_2 + ((value_28 + 7) >> 3) + 1) |= 1 << ((value_28 + 7) & 7);
        value_30 = value_28 + 8;
        value_28 += value_5;
        *(uint8 *)(value_2 + (value_30 >> 3) + 1) |= value_29;
    } while (value_27 != 8);
    value_31 = 0;
    if (value_26 != 1) {
        value_32 = value_26 / 7 + 1;
        value_33 = (3 * (value_26 / 7) + 8 * value_26 + 11) / (4 * (value_26 / 7) + 4);
        if (value_26 < 0x69) {
        LABEL_29:
            value_34 = value_32;
        LABEL_39:
            value_41 = value_34 + 1;
            value_42 = 2 * value_33;
            do {
                buffer_1[--value_41] = value_18;
                LOW8(value_18) = value_18 - value_42;
            } while (value_41 > 1);
        LABEL_41:
            value_31 = value_26 / 7 + 2;
            buffer_1[0] = 6;
            goto LABEL_42;
        }
        value_35 = -2 * value_33;
        if (value_26 >= 0x379) {
            value_38 = -2 * value_33;
            LOW8(value_38) = -64 * value_33;
            value_36 = value_32 & 0x3FFFFF80;
            vector_1 = v256_pbroadcastb((Vec128)value_35);
            vector_2 = v256_pmaddubsw(vector_1, (Vec256)qr_code_block_ae81e0);
            vector_3 = v256_psllw(vector_1, 5);
            vector_4 = v256_pmullw(vector_1, (Vec256)block_aed120);
            *(uint64 *)&wide_1 = vector_3.m256i_i64[0] & 0xE0E0E0E0E0E0E0E0LL;
            *((uint64 *)&wide_1 + 1) = vector_3.m256i_i64[1] & 0xE0E0E0E0E0E0E0E0LL;
            *(uint64 *)&wide_2 = vector_3.m256i_i64[2] & 0xE0E0E0E0E0E0E0E0LL;
            *((uint64 *)&wide_2 + 1) = vector_3.m256i_i64[3] & 0xE0E0E0E0E0E0E0E0LL;
            *(uint128 *)vector_5.m256i_i8 = wide_1;
            *(uint128 *)&vector_5.m256i_u64[2] = wide_2;
            value_37 = value_18 + value_36 * value_35;
            vector_6 = v256_pbroadcastb(v_paddb((Vec128)value_38, (Vec128)value_38));
            *(uint64 *)&wide_3 = vector_4.m256i_i64[0] & 0xFF00FF00FF00FFLL;
            *((uint64 *)&wide_3 + 1) = vector_4.m256i_i64[1] & 0xFF00FF00FF00FFLL;
            *(uint64 *)&wide_4 = vector_4.m256i_i64[2] & 0xFF00FF00FF00FFLL;
            *((uint64 *)&wide_4 + 1) = vector_4.m256i_i64[3] & 0xFF00FF00FF00FFLL;
            *(uint128 *)vector_4.m256i_i8 = wide_3;
            *(uint128 *)&vector_4.m256i_u64[2] = wide_4;
            pointer_2 = &buffer_1[value_26 / 7 - 30];
            value_39 = 0;
            vector_7 = v256_psllw(vector_2, 8);
            *(uint64 *)&wide_5 = wide_3 | vector_7.m256i_i64[0];
            *((uint64 *)&wide_5 + 1) = vector_4.m256i_i64[1] | vector_7.m256i_i64[1];
            *(uint64 *)&wide_6 = wide_4 | vector_7.m256i_i64[2];
            *((uint64 *)&wide_6 + 1) = vector_4.m256i_i64[3] | vector_7.m256i_i64[3];
            *(uint128 *)vector_4.m256i_i8 = wide_5;
            *(uint128 *)&vector_4.m256i_u64[2] = wide_6;
            vector_8 = v256_paddb(v256_pbroadcastb((Vec128)value_18), vector_4);
            vector_9 = v256_paddb(vector_6, vector_5);
            vector_10 = v256_paddb(vector_9, vector_5);
            do {
                vector_11 = v256_paddb(vector_8, vector_5);
                vector_12 = v256_paddb(vector_8, vector_6);
                vector_13 = v256_paddb(vector_8, vector_9);
                vector_14 = v256_pshufb(vector_8, (Vec256)qr_code_block_aeab00);
                vector_8 = v256_paddb(vector_8, vector_10);
                *(Vec256 *)&pointer_2[value_39] = v256_permq(vector_14, 78);
                *(Vec256 *)&pointer_2[value_39 - 32] = v256_permq(v256_pshufb(vector_11, (Vec256)qr_code_block_aeab00), 78);
                *(Vec256 *)&pointer_2[value_39 - 64] = v256_permq(v256_pshufb(vector_12, (Vec256)qr_code_block_aeab00), 78);
                *(Vec256 *)&pointer_2[value_39 - 96] = v256_permq(v256_pshufb(vector_13, (Vec256)qr_code_block_aeab00), 78);
                value_39 -= 128;
            } while (-(int64)((uint32)value_32 & 0xFFFFFF80) != value_39);
            if ((uint32)value_36 == (uint32)value_32)
                goto LABEL_41;
            if ((((uint8)(value_26 / 7) + 1) & 0x70) == 0) {
                value_32 = ((uint8)(value_26 / 7) + 1) & 0x7F;
                LOW8(value_18) = value_36 * value_35 + value_18;
                goto LABEL_29;
            }
        } else {
            value_36 = 0;
            value_37 = value_18;
        }
        value_40 = -value_36;
        value_34 = ((uint8)(value_26 / 7) + 1) & 0xF;
        vector_15 = v_pbroadcastb((Vec128)value_35);
        vector_16 = v256_pmullw(v256_pmovzxbw(vector_15), (Vec256)block_aead60);
        wide_7 = *(uint128 *)&PUT_DOWN(v_psllw(vector_15, 4)) & qr_code_block_ab7cb0;
        LOW8(value_18) = value_35 * ((value_26 / 7 + 1) & 0xF0) + value_18;
        vector_17.m128i_i64[0] = vector_16.m256i_i64[0] & 0xFF00FF00FF00FFLL;
        vector_17.m128i_i64[1] = vector_16.m256i_i64[1] & 0xFF00FF00FF00FFLL;
        vector_18.m128i_i64[0] = vector_16.m256i_i64[2] & 0xFF00FF00FF00FFLL;
        vector_18.m128i_i64[1] = vector_16.m256i_i64[3] & 0xFF00FF00FF00FFLL;
        vector_19 = v_paddb(v_pbroadcastb((Vec128)value_37), v_packuswb(vector_17, vector_18));
        do {
            vector_20 = v_pshufb(vector_19, (Vec128)block_ab8d60);
            vector_19 = v_paddb(vector_19, (Vec128)wide_7);
            *(Vec128 *)&buffer_1[value_26 / 7 - 14 + value_40] = vector_20;
            value_40 -= 16;
        } while (-(int64)((uint32)value_32 & 0xFFFFFFF0) != value_40);
        if ((value_32 & 0x3FFFFFF0) == (uint32)value_32)
            goto LABEL_41;
        goto LABEL_39;
    }
LABEL_42:
    result = value_31 - 1;
    value_66 = result;
    if (value_31) {
        value_54 = 0;
        value_65 = value_31;
        do {
            value_68 = value_54;
            value_63 = value_66 ^ value_54;
            result = 0;
            do {
                value_69 = result;
                if ((uint32)value_54 | (uint32)result && value_68 | value_66 ^ value_69 && value_69 | value_63) {
                    value_55 = buffer_1[value_68];
                    value_56 = (uint8)buffer_1[value_69];
                    value_57 = value_55 + value_5 * (value_56 - 2) + 2;
                    value_58 = -2;
                    while (value_56 + value_58 < (uint32)value_5) {
                        if (value_55 < 2u)
                            break;
                        value_59 = value_5;
                        if ((uint32)value_55 - 2 >= (uint32)value_5)
                            break;
                        value_60 = value_2;
                        *(uint8 *)(value_2 + ((value_57 - 4) >> 3) + 1) |= 1 << ((value_57 - 4) & 7);
                        if ((uint32)value_55 - 1 >= (uint32)value_59)
                            break;
                        *(uint8 *)(value_2 + ((value_57 - 3) >> 3) + 1) |= 1 << ((value_57 - 3) & 7);
                        if ((uint32)value_59 <= value_55)
                            break;
                        *(uint8 *)(value_2 + ((value_57 - 2) >> 3) + 1) |= 1 << ((value_57 - 2) & 7);
                        if ((uint32)value_55 + 1 >= (uint32)value_59)
                            break;
                        *(uint8 *)(value_2 + ((value_57 - 1) >> 3) + 1) |= 1 << ((value_57 - 1) & 7);
                        if ((uint32)value_55 + 2 >= (uint32)value_59)
                            break;
                        value_61 = value_57;
                        value_62 = value_57;
                        ++value_58;
                        value_57 += value_59;
                        *(uint8 *)(value_60 + (value_62 >> 3) + 1) |= 1 << (value_61 & 7);
                        value_2 = value_60;
                        value_5 = value_59;
                        if (value_58 == 3)
                            goto LABEL_65;
                    }
                LABEL_79:
                    assert_fail("setModuleBounded", "../vendor/qrcodegen/qrcodegen.c", 783,
                                "21 <= qrsize && qrsize <= 177 && 0 <= x && x < qrsize && 0 <= y && y < qrsize");
                }
            LABEL_65:
                LOW32(value_54) = value_68;
                result = value_69 + 1;
            } while (value_69 + 1 != value_65);
            value_54 = value_68 + 1;
        } while (value_68 + 1 != value_65);
    }
    if ((uint32)value_67 > 6) {
        value_43 = value_70 + 6;
        if ((int)value_70 < -6)
            goto LABEL_79;
        if (value_43 >= (uint32)value_5)
            goto LABEL_79;
        value_44 = value_70 + 7;
        *(uint8 *)(value_2 + (value_43 >> 3) + 1) |= 1 << (value_43 & 6);
        if (value_44 >= (uint32)value_5)
            goto LABEL_79;
        value_45 = value_70;
        *(uint8 *)(value_2 + (value_44 >> 3) + 1) |= 1 << (value_44 & 7);
        value_46 = value_45 + 8;
        if (value_46 >= (uint32)value_5)
            goto LABEL_79;
        value_47 = value_70;
        *(uint8 *)(value_2 + (value_46 >> 3) + 1) |= 1 << (value_70 & 4);
        if (value_47 < -6)
            goto LABEL_79;
        if (value_43 >= (uint32)value_5)
            goto LABEL_79;
        *(uint8 *)(value_2 + ((value_43 + (uint32)value_5) >> 3) + 1) |= 1 << ((value_43 + value_5) & 7);
        *(uint8 *)(value_2 + ((value_44 + (uint32)value_5) >> 3) + 1) |= 1 << ((value_44 + value_5) & 4);
        *(uint8 *)(value_2 + ((value_46 + (uint32)value_5) >> 3) + 1) |= 1 << ((value_46 + value_5) & 5);
        if ((int)value_70 < -6)
            goto LABEL_79;
        if (value_43 >= (uint32)value_5)
            goto LABEL_79;
        value_48 = value_64;
        *(uint8 *)(value_2 + ((value_43 + (uint32)value_64) >> 3) + 1) |= 1 << ((value_43 + value_64) & 4);
        *(uint8 *)(value_2 + ((value_44 + value_48) >> 3) + 1) |= 1 << ((value_44 + value_48) & 5);
        *(uint8 *)(value_2 + ((value_46 + value_48) >> 3) + 1) |= 1 << ((value_46 + value_48) & 6);
        if ((int)value_70 < -6)
            goto LABEL_79;
        if (value_43 >= (uint32)value_5)
            goto LABEL_79;
        *(uint8 *)(value_2 + ((value_43 + 3 * (uint32)value_5) >> 3) + 1) |= 1 << ((value_43 + 3 * value_5) & 5);
        *(uint8 *)(value_2 + ((value_44 + 3 * (uint32)value_5) >> 3) + 1) |= 1 << ((value_44 + 3 * value_5) & 6);
        *(uint8 *)(value_2 + ((value_46 + 3 * (uint32)value_5) >> 3) + 1) |= 1 << ((value_46 + 3 * value_5) & 7);
        if ((int)value_70 < -6)
            goto LABEL_79;
        if (value_43 >= (uint32)value_5)
            goto LABEL_79;
        *(uint8 *)(value_2 + ((value_43 + 4 * (uint32)value_5) >> 3) + 1) |= 1 << ((value_43 + 4 * value_5) & 6);
        *(uint8 *)(value_2 + ((value_44 + 4 * (uint32)value_5) >> 3) + 1) |= 1 << ((value_44 + 4 * value_5) & 7);
        *(uint8 *)(value_2 + ((value_46 + 4 * (uint32)value_5) >> 3) + 1) |= 1 << ((value_46 + 4 * value_5) & 4);
        if ((int)value_70 < -6)
            goto LABEL_79;
        if (value_43 >= (uint32)value_5)
            goto LABEL_79;
        value_49 = value_43 + 5 * value_5;
        value_50 = value_5 * value_43;
        *(uint8 *)(value_2 + (value_49 >> 3) + 1) |= 1 << (value_49 & 7);
        *(uint8 *)(value_2 + ((value_44 + 5 * (uint32)value_5) >> 3) + 1) |= 1 << ((value_44 + 5 * value_5) & 4);
        *(uint8 *)(value_2 + ((value_46 + 5 * (uint32)value_5) >> 3) + 1) |= 1 << ((value_46 + 5 * value_5) & 5);
        *(uint8 *)(value_2 + (value_50 >> 3) + 1) |= (uint8)(1 << (value_50 & 6)) | (uint8)(2 << (value_50 & 6));
        *(uint8 *)(value_2 + ((value_50 + 2) >> 3) + 1) |= 1 << ((value_50 + 2) & 4);
        *(uint8 *)(value_2 + ((value_50 + 3) >> 3) + 1) |= 1 << ((value_50 + 3) & 5);
        *(uint8 *)(value_2 + ((value_50 + 4) >> 3) + 1) |= 1 << ((value_50 + 4) & 6);
        *(uint8 *)(value_2 + ((value_50 + 5) >> 3) + 1) |= 1 << ((value_50 + 5) & 7);
        if (value_44 >= (uint32)value_5)
            goto LABEL_79;
        value_51 = value_5 * value_44;
        *(uint8 *)(value_2 + (value_51 >> 3) + 1) |= 1 << (value_51 & 7);
        *(uint8 *)(value_2 + ((value_51 + 1) >> 3) + 1) |= 1 << ((value_51 + 1) & 4);
        *(uint8 *)(value_2 + ((value_51 + 2) >> 3) + 1) |= 1 << ((value_51 + 2) & 5);
        *(uint8 *)(value_2 + ((value_51 + 3) >> 3) + 1) |= 1 << ((value_51 + 3) & 6);
        *(uint8 *)(value_2 + ((value_51 + 4) >> 3) + 1) |= 1 << ((value_51 + 4) & 7);
        *(uint8 *)(value_2 + ((value_51 + 5) >> 3) + 1) |= 1 << ((value_51 + 5) & 4);
        if (value_46 >= (uint32)value_5)
            goto LABEL_79;
        value_52 = value_5 * value_46;
        *(uint8 *)(value_2 + (value_52 >> 3) + 1) |=
            (uint8)(1 << (value_52 & 4)) | (2 << (value_52 & 4)) | (4 << (value_52 & 4)) | (8 << (value_52 & 4));
        *(uint8 *)(value_2 + ((value_52 + 4) >> 3) + 1) |= 1 << ((value_52 + 4) & 4);
        value_53 = (value_52 + 5) >> 3;
        result = (uint32)(1 << ((value_52 + 5) & 5));
        *(uint8 *)(value_2 + value_53 + 1) |= result;
    }
    return result;
}

// Inverts the data modules of a QR grid with one of the eight mask patterns.
int64 applyMask(uint8 *pointer_1, uint8 *pointer_2, int arg_1) {
    int64 result, value_11, value_23;
    uint32 value_1, value_6, value_8, value_18, value_19, value_20, value_22;
    int value_2, value_3, value_12, value_21, value_24, value_25, value_26;
    char value_4, value_5, value_9, value_10, value_13, value_14;
    uint16 value_7;
    uint8 value_15, value_16;
    bool value_17;
    uint8 *pointer_3;

    if (arg_1 < 0)
        assert_fail("applyMask", "../vendor/qrcodegen/qrcodegen.c", 611, "0 <= (int)mask && (int)mask <= 7");
    if (!pointer_2)
        assert_fail("qrcodegen_getSize", "../vendor/qrcodegen/qrcodegen.c", 755, "qrcode != NULL");
    result = *pointer_2;
    if ((uint8)(result - 21) >= 0x9Du)
        assert_fail("qrcodegen_getSize", "../vendor/qrcodegen/qrcodegen.c", 758,
                    "(qrcodegen_VERSION_MIN * 4 + 17) <= result && result <= (qrcodegen_VERSION_MAX * 4 + 17)");
    value_1 = 0;
    value_2 = 1;
    value_3 = 0;
    value_26 = 0;
    value_23 = *pointer_2;
    do {
        value_4 = 0;
        value_5 = 0;
        value_6 = 0;
        value_7 = value_1;
        value_24 = value_2;
        value_25 = value_3;
        value_8 = 0;
        do {
            value_18 = *pointer_1;
            if ((uint8)(value_18 - 21) > 0x9Cu || value_8 >= value_18 || value_1 >= value_18)
                assert_fail("getModuleBounded", "../vendor/qrcodegen/qrcodegen.c", 774,
                            "21 <= qrsize && qrsize <= 177 && 0 <= x && x < qrsize && 0 <= y && y < qrsize");
            value_19 = value_8 + value_1 * value_18;
            value_20 = value_19 & 7;
            value_21 = pointer_1[(value_19 >> 3) + 1];
            if (!_bittest(&value_21, value_20)) {
                value_22 = 3 * (value_6 / 3);
                value_10 = value_1 ^ 1;
                switch ((uint8)value_1 ^ 1) {
                case 0:
                    value_9 = value_1 + value_8;
                    goto LABEL_8;
                case 1:
                    goto LABEL_9;
                case 2:
                    value_10 = (uint8)value_8 % 3u == 0;
                    goto LABEL_9;
                case 3:
                    value_10 = -3 * (value_7 / 3u) + (uint16)value_1 + (uint16)value_8 == 0;
                    goto LABEL_9;
                case 4:
                    value_9 = (value_1 >> 1) + (uint8)value_8 / 3u;
                    goto LABEL_8;
                case 5:
                    value_10 = ((value_6 % 3) | value_6 & 1) == 0;
                    goto LABEL_9;
                case 6:
                    value_9 = value_5 - value_22;
                    goto LABEL_8;
                case 7:
                    value_9 = value_1 + value_4 - value_22;
                LABEL_8:
                    value_10 = value_9 ^ 1;
                LABEL_9:
                    pointer_3 = pointer_2;
                    value_11 = (value_26 + value_8) >> 3;
                    value_12 = pointer_2[value_11 + 1];
                    value_2 = value_24;
                    value_13 = value_10 ^ _bittest(&value_12, (value_26 + value_8) & 7);
                    value_14 = 1 << ((value_26 + value_8) & 7);
                    value_15 = value_12 | value_14;
                    value_16 = value_12 & ~value_14;
                    value_17 = (value_13 & 1) == 0;
                    pointer_2 = pointer_3;
                    if (!value_17)
                        value_16 = value_15;
                    result = value_23;
                    pointer_3[value_11 + 1] = value_16;
                    value_3 = value_25;
                    break;
                }
            }
            ++value_8;
            ++value_7;
            value_6 += value_1;
            value_5 += value_3;
            value_4 += value_2;
        } while ((uint32)result != value_8);
        ++value_1;
        value_3 += 2;
        ++value_2;
        value_26 += result;
    } while (value_1 != (uint32)result);
    return result;
}

// Draws the error level and mask format bits into a QR grid.
int64 drawFormatBits(void *pointer_1, int64 arg_1, int64 arg_2) {
    int value_1, value_2, value_3, value_4, value_5, value_6, value_7, value_8, value_25, value_43, value_52, value_68, value_78, value_80;
    int value_84, value_90, value_97, value_102, value_107, value_112, value_117, value_118, value_119, value_129, value_130, value_132;
    uint32 value_9, value_10, value_23, value_55, value_62, value_85, value_91, value_123, value_128;
    int64 value_11, value_12, value_13, value_14, value_18, value_47, value_50, value_58, value_63, value_66, value_67, value_79, value_87,
        value_92;
    int64 value_96, value_101, value_106, value_111, result, value_120, value_121, value_122, value_131;
    char value_15, value_16, value_19, value_20, value_21, value_22, value_24, value_26, value_27, value_28, value_29, value_30, value_31,
        value_32;
    char value_33, value_34, value_35, value_36, value_37, value_38, value_39, value_40, value_41, value_42, value_44, value_45, value_46,
        value_48;
    char value_49, value_51, value_53, value_54, value_56, value_57, value_59, value_60, value_61, value_64, value_65, value_69, value_70,
        value_71;
    char value_72, value_73, value_74, value_75, value_76, value_77, value_81, value_82, value_83, value_86, value_88, value_89, value_93,
        value_94;
    char value_95, value_98, value_99, value_100, value_103, value_104, value_105, value_108, value_109, value_110, value_113, value_114,
        value_115, value_116;
    char value_124, value_125, value_126, value_127, value_133;
    uint8 value_17;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7;
    Vec256 vector_1, vector_2, vector_3, vector_4;

    if ((int)arg_1 < 0)
        assert_fail("drawFormatBits", "../vendor/qrcodegen/qrcodegen.c", 521, "0 <= (int)mask && (int)mask <= 7");
    value_1 = arg_1 | (8 * qr_code_data_ab6380[(int)pointer_1]);
    value_2 = value_1 << 10;
    value_3 = (2 * ((2 * value_1) ^ (1335 * (value_1 >> 9)))) ^ (1335 * (((2 * value_1) ^ (1335 * (value_1 >> 9))) >> 9));
    value_4 = (2 * ((2 * value_3) ^ (1335 * (value_3 >> 9)))) ^ (1335 * (((2 * value_3) ^ (1335 * (value_3 >> 9))) >> 9));
    value_5 = (2 * ((2 * value_4) ^ (1335 * (value_4 >> 9)))) ^ (1335 * (((2 * value_4) ^ (1335 * (value_4 >> 9))) >> 9));
    value_6 = (2 * ((2 * value_5) ^ (1335 * (value_5 >> 9)))) ^ (1335 * (((2 * value_5) ^ (1335 * (value_5 >> 9))) >> 9));
    value_7 = (2 * value_6) ^ (1335 * (value_6 >> 9));
    value_8 = 1335 * (value_7 >> 9);
    value_9 = value_8 ^ (2 * value_7);
    value_10 = value_9 | value_2;
    if (value_10 > 0x7FFF)
        assert_fail("drawFormatBits", "../vendor/qrcodegen/qrcodegen.c", 528, "bits >> 15 == 0");
    value_11 = *(uint8 *)arg_2;
    if ((uint8)(value_11 - 21) >= 0x9Du)
        assert_fail("setModuleBounded", "../vendor/qrcodegen/qrcodegen.c", 783,
                    "21 <= qrsize && qrsize <= 177 && 0 <= x && x < qrsize && 0 <= y && y < qrsize");
    value_128 = value_8 ^ (2 * value_7);
    value_12 = (uint32)(value_11 + 8) >> 3;
    value_129 = value_8 & 1;
    value_13 = (uint32)(3 * value_11 + 8) >> 3;
    value_127 = (3 * value_11) & 7;
    value_126 = (4 * value_11) & 4;
    value_122 = (uint32)(5 * value_11 + 8) >> 3;
    AT(uint8, arg_2, 2) = (value_8 & 1) + (AT(uint8, arg_2, 2) & 0xFE);
    value_14 = (uint32)(4 * value_11 + 8) >> 3;
    value_15 = *(uint8 *)(arg_2 + value_12 + 1);
    value_125 = (5 * value_11) & 7;
    value_16 = (7 * value_11) & 7;
    value_121 = (uint32)(7 * value_11 + 8) >> 3;
    value_17 = value_9;
    value_18 = (uint32)(2 * value_11 + 8) >> 3;
    value_19 = value_15 & __ROL1__(-2, value_11);
    value_20 = value_15 | (1 << (value_11 & 7));
    value_21 = (value_9 >> 1) & 0x80;
    value_133 = value_17 >> 7;
    value_22 = (2 * value_11) & 6;
    value_118 = value_11 - 1;
    value_124 = (value_11 - 1) & 7;
    value_119 = value_11 - 2;
    value_120 = value_11 + ((uint32)(value_11 - 1) >> 3);
    value_23 = value_10 ^ 0x5412;
    value_131 = value_11 + ((uint32)(value_11 - 2) >> 3);
    if ((((uint8)value_10 ^ 0x12) & 2) == 0)
        value_20 = value_19;
    *(uint8 *)(arg_2 + value_12 + 1) = value_20;
    value_24 = *(uint8 *)(arg_2 + value_18 + 1);
    value_25 = 1 << value_22;
    wide_1 = value_128;
    value_26 = value_24 & ~(uint8)(1 << value_22);
    value_27 = value_25 | value_24;
    DWORD1(wide_1) = value_10;
    *(uint128 *)vector_1.m256i_i8 = wide_1;
    vector_1.m256i_i64[2] = 0;
    vector_1.m256i_i64[3] = 0;
    value_28 = value_26;
    value_29 = value_27;
    vector_2 = v256_permd((Vec256)qr_code_block_aed700, vector_1);
    *(uint64 *)&wide_4 = vector_2.m256i_i64[0];
    *((uint64 *)&wide_4 + 1) = vector_2.m256i_i64[1];
    *(uint64 *)&wide_5 = vector_2.m256i_i64[2] ^ 0x5412;
    *((uint64 *)&wide_5 + 1) = vector_2.m256i_i64[3] ^ 0x5412;
    wide_2 = wide_4;
    wide_3 = wide_5;
    *(uint128 *)vector_3.m256i_i8 = 0u;
    vector_3.m256i_i64[2] = 0;
    vector_3.m256i_i64[3] = 0;
    if ((value_128 & 4) == 0)
        value_29 = value_28;
    *(uint64 *)&wide_6 = wide_4 & 0x8000000100LL;
    *((uint64 *)&wide_6 + 1) = *((uint64 *)&wide_2 + 1) & 0x200000000040LL;
    *(uint64 *)&wide_7 = wide_5 & 0x80000001000LL;
    *((uint64 *)&wide_7 + 1) = *((uint64 *)&wide_3 + 1) & 0x20000000400LL;
    *(uint128 *)vector_4.m256i_i8 = wide_6;
    *(uint128 *)&vector_4.m256i_u64[2] = wide_7;
    *(uint8 *)(arg_2 + value_18 + 1) = value_29;
    value_30 = *(uint8 *)(arg_2 + value_13 + 1);
    value_31 = (1 << value_127) | value_30;
    value_32 = mm256_movemask_ps((Vec256)v256_pcmpeqd(vector_4, vector_3));
    if ((value_128 & 8) == 0)
        value_31 = value_30 & ~(uint8)(1 << value_127);
    *(uint8 *)(arg_2 + value_13 + 1) = value_31;
    value_33 = *(uint8 *)(arg_2 + value_14 + 1);
    value_34 = (1 << value_126) | value_33;
    if ((value_23 & 0x10) == 0)
        value_34 = value_33 & ~(uint8)(1 << value_126);
    *(uint8 *)(arg_2 + value_14 + 1) = value_34;
    value_35 = *(uint8 *)(arg_2 + value_122 + 1);
    value_36 = (1 << value_125) | value_35;
    if ((value_128 & 0x20) == 0)
        value_36 = value_35 & ~(uint8)(1 << value_125);
    *(uint8 *)(arg_2 + value_122 + 1) = value_36;
    value_37 = *(uint8 *)(arg_2 + value_121 + 1);
    value_38 = (1 << value_16) | value_37;
    if ((value_128 & 0x40) == 0)
        value_38 = value_37 & ~(uint8)(1 << value_16);
    *(uint8 *)(arg_2 + value_121 + 1) = value_38;
    value_39 = *(uint8 *)(arg_2 + value_11 + 1);
    value_123 = value_10 ^ 0x5412;
    *(uint8 *)(arg_2 + value_11 + 2) = value_133 + (*(uint8 *)(arg_2 + value_11 + 2) & 0xFE);
    *(uint8 *)(arg_2 + value_11 + 1) = (value_23 >= 0x4000) | (2 * ((value_32 & 8) == 0)) | value_21 | value_39 & 0x40 |
                                       (32 * (value_32 >= 0)) | (16 * ((value_32 & 0x40) == 0)) | (8 * ((value_32 & 0x20) == 0)) |
                                       (4 * ((value_32 & 0x10) == 0));
    value_40 = *(uint8 *)(arg_2 + value_120 + 1);
    value_41 = value_40 & ~(uint8)(1 << value_124);
    value_42 = (1 << value_124) | value_40;
    value_43 = 1 << ((value_11 - 2) & 7);
    if (!value_129)
        value_42 = value_41;
    *(uint8 *)(arg_2 + value_120 + 1) = value_42;
    value_44 = *(uint8 *)(arg_2 + value_131 + 1);
    value_45 = value_44 & ~(uint8)value_43;
    value_46 = value_43 | value_44;
    if ((value_23 & 2) == 0)
        value_46 = value_45;
    *(uint8 *)(arg_2 + value_131 + 1) = value_46;
    value_130 = value_11 - 3;
    value_47 = value_11 + ((uint32)(value_11 - 3) >> 3);
    value_48 = *(uint8 *)(arg_2 + value_47 + 1);
    value_49 = (1 << ((value_11 - 3) & 7)) | value_48;
    if ((value_128 & 4) == 0)
        value_49 = value_48 & ~(uint8)(1 << ((value_11 - 3) & 7));
    value_132 = value_11 - 4;
    *(uint8 *)(arg_2 + value_47 + 1) = value_49;
    value_50 = value_11 + ((uint32)(value_11 - 4) >> 3);
    value_51 = *(uint8 *)(arg_2 + value_50 + 1);
    value_52 = 1 << ((value_11 - 4) & 7);
    value_53 = value_51 & ~(uint8)value_52;
    value_54 = value_52 | value_51;
    value_55 = value_11 - 5;
    value_56 = value_53;
    value_57 = value_54;
    if ((value_128 & 8) == 0)
        value_57 = value_56;
    *(uint8 *)(arg_2 + value_50 + 1) = value_57;
    value_58 = value_11 + (value_55 >> 3);
    value_59 = *(uint8 *)(arg_2 + value_58 + 1);
    value_60 = value_59 & ~(uint8)(1 << (value_55 & 7));
    value_61 = (1 << (value_55 & 7)) | value_59;
    value_62 = value_11 - 6;
    if ((value_23 & 0x10) == 0)
        value_61 = value_60;
    *(uint8 *)(arg_2 + value_58 + 1) = value_61;
    value_63 = value_11 + (value_62 >> 3);
    value_64 = *(uint8 *)(arg_2 + value_63 + 1);
    value_65 = (1 << (value_62 & 7)) | value_64;
    if ((value_128 & 0x20) == 0)
        value_65 = value_64 & ~(uint8)(1 << (value_62 & 7));
    *(uint8 *)(arg_2 + value_63 + 1) = value_65;
    value_66 = value_11 + ((uint32)(value_11 - 8) >> 3);
    value_67 = value_11 + ((uint32)(value_11 - 7) >> 3);
    value_68 = 1 << ((value_11 - 7) & 7);
    value_69 = *(uint8 *)(arg_2 + value_67 + 1);
    value_70 = value_69 & ~(uint8)value_68;
    value_71 = value_68 | value_69;
    value_72 = __ROL1__(-2, value_11);
    value_73 = value_70;
    value_74 = value_71;
    if ((value_32 & 4) != 0)
        value_74 = value_73;
    *(uint8 *)(arg_2 + value_67 + 1) = value_74;
    value_75 = *(uint8 *)(arg_2 + value_66 + 1);
    value_76 = value_75 & value_72;
    value_77 = value_75 | (1 << (value_11 & 7));
    if ((value_32 & 2) != 0)
        value_77 = value_76;
    value_78 = value_11 * (value_11 - 7);
    *(uint8 *)(arg_2 + value_66 + 1) = value_77;
    value_79 = (uint32)(value_78 + 8) >> 3;
    value_80 = 1 << (value_78 & 7);
    LOW8(value_78) = *(uint8 *)(arg_2 + value_79 + 1);
    value_81 = value_78 & ~(uint8)value_80;
    LOW8(value_78) = value_80 | value_78;
    value_82 = value_81;
    value_83 = value_78;
    if ((value_32 & 1) != 0)
        value_83 = value_82;
    value_84 = value_11 * value_62;
    *(uint8 *)(arg_2 + value_79 + 1) = value_83;
    value_85 = value_84 + 8;
    value_86 = value_84 & 7;
    value_87 = value_85 >> 3;
    value_88 = *(uint8 *)(arg_2 + value_87 + 1);
    value_89 = (1 << value_86) | value_88;
    if (value_32 < 0)
        value_89 = value_88 & ~(uint8)(1 << value_86);
    value_90 = value_11 * value_55;
    *(uint8 *)(arg_2 + value_87 + 1) = value_89;
    value_91 = value_90 + 8;
    LOW8(value_90) = value_90 & 7;
    value_92 = value_91 >> 3;
    value_93 = *(uint8 *)(arg_2 + value_92 + 1);
    value_94 = value_93 & ~(uint8)(1 << value_90);
    value_95 = (1 << value_90) | value_93;
    if ((value_32 & 0x40) != 0)
        value_95 = value_94;
    *(uint8 *)(arg_2 + value_92 + 1) = value_95;
    value_96 = (uint32)(value_11 * value_132 + 8) >> 3;
    value_97 = 1 << ((value_11 * value_132) & 7);
    value_98 = *(uint8 *)(arg_2 + value_96 + 1);
    value_99 = value_98 & ~(uint8)value_97;
    value_100 = value_97 | value_98;
    if ((value_32 & 0x20) != 0)
        value_100 = value_99;
    *(uint8 *)(arg_2 + value_96 + 1) = value_100;
    value_101 = (uint32)(value_11 * value_130 + 8) >> 3;
    value_102 = 1 << ((value_11 * value_130) & 7);
    value_103 = *(uint8 *)(arg_2 + value_101 + 1);
    value_104 = value_103 & ~(uint8)value_102;
    value_105 = value_102 | value_103;
    if ((value_32 & 0x10) != 0)
        value_105 = value_104;
    *(uint8 *)(arg_2 + value_101 + 1) = value_105;
    value_106 = (uint32)(value_11 * value_119 + 8) >> 3;
    value_107 = 1 << ((value_11 * value_119) & 7);
    value_108 = *(uint8 *)(arg_2 + value_106 + 1);
    value_109 = value_108 & ~(uint8)value_107;
    value_110 = value_107 | value_108;
    if ((value_32 & 8) != 0)
        value_110 = value_109;
    *(uint8 *)(arg_2 + value_106 + 1) = value_110;
    value_111 = (uint32)(value_11 * value_118 + 8) >> 3;
    value_112 = 1 << ((value_11 * value_118) & 7);
    value_113 = *(uint8 *)(arg_2 + value_111 + 1);
    value_114 = value_113 & ~(uint8)value_112;
    value_115 = value_112 | value_113;
    value_116 = value_114;
    if (value_123 >= 0x4000)
        value_116 = value_115;
    value_117 = value_11 * (value_11 - 8);
    *(uint8 *)(arg_2 + value_111 + 1) = value_116;
    result = (uint32)(value_117 + 8) >> 3;
    *(uint8 *)(arg_2 + result + 1) |= 1 << (value_117 & 7);
    return result;
}

// Returns how many data codewords a QR version and error level can hold.
int64 getNumDataCodewords_772f0(uint32 arg_1, int arg_2) {
    uint32 value_1, value_4;
    int value_2, value_3;

    if (arg_2 < 0)
        assert_fail("getNumDataCodewords", "../vendor/qrcodegen/qrcodegen.c", 332, "0 <= e && e < 4");
    if (arg_1 >= 0x29)
        assert_fail("getNumRawDataModules", "../vendor/qrcodegen/qrcodegen.c", 343,
                    "qrcodegen_VERSION_MIN <= ver && ver <= qrcodegen_VERSION_MAX");
    value_1 = arg_1 * (16 * arg_1 + 128);
    if (arg_1 < 2) {
        value_4 = value_1 + 64;
    } else {
        value_2 = (uint8)((uint8)arg_1 / 7u + 2) * (-25 * (uint8)((uint8)arg_1 / 7u + 2) + 10);
        value_3 = value_1 + value_2 + 83;
        value_4 = value_1 + value_2 + 119;
        if (arg_1 >= 7)
            value_4 = value_3;
    }
    if (value_4 - 208 >= 0x7301)
        assert_fail("getNumRawDataModules", "../vendor/qrcodegen/qrcodegen.c", 351, "208 <= result && result <= 29648");
    return (value_4 >> 3) - qr_code_data_b466f0[41 * arg_2 + arg_1] * qr_code_data_b46640[41 * arg_2 + arg_1];
}

// Clears a QR grid and marks the function pattern areas of a version.
int64 initializeFunctionModules_77400(void *pointer_1, int64 arg_1) {
    int64 value_1, value_2, value_5, value_32, value_34, value_36, value_39, value_40, result, value_53, value_54, value_59, value_60,
        value_63;
    int64 value_64, value_65, value_66, value_67, value_68, value_69, value_70;
    int value_3, value_4, value_6, value_9, value_12, value_13, value_27, value_29, value_45, value_47, value_48, value_56, value_58;
    char value_7, value_24, value_42, value_61;
    uint32 value_8, value_10, value_11, value_14, value_15, value_16, value_17, value_18, value_19, value_20, value_21, value_22, value_23,
        value_25;
    uint32 value_26, value_28, value_30, value_31, value_33, value_35, value_37, value_38, value_43, value_44, value_46, value_49, value_50,
        value_51;
    uint32 value_52, value_57, value_62;
    Vec256 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_12,
        vector_13, vector_14;
    Vec256 vector_16;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7;
    Vec128 vector_15, vector_17, vector_18, vector_19, vector_20;
    uint64 value_41;
    uint8 value_55;
    uint8 *pointer_2;
    uint8 buffer_1[7];

    value_1 = (uint32)pointer_1;
    value_2 = arg_1;
    value_3 = 0;
    value_4 = 4 * (uint32)pointer_1 + 17;
    memset((void *)arg_1, 0, ((uint32)((4 * value_1 + 17) * (4 * value_1 + 17) + 7) >> 3) + 1);
    *(uint8 *)arg_1 = value_4;
    if ((uint8)(4 * (uint8)pointer_1 - 4) > 0x9Cu)
        goto LABEL_79;
    value_5 = (uint8)value_4;
    value_70 = (uint32)(4 * (uint32)pointer_1);
    value_6 = 6;
    do {
        if ((uint8)value_4 == value_3 || (uint8)value_4 <= 6u)
            goto LABEL_79;
        value_7 = value_6;
        value_8 = value_6;
        ++value_3;
        value_6 += (uint8)value_4;
        *(uint8 *)(value_2 + (value_8 >> 3) + 1) |= 1 << (value_7 & 7);
    } while (value_4 != value_3);
    value_9 = 0;
    do {
        if ((uint8)value_4 == value_9)
            goto LABEL_79;
        value_10 = 6 * (uint8)value_4 + value_9++;
        *(uint8 *)(value_2 + (value_10 >> 3) + 1) |= 1 << (value_10 & 7);
    } while (value_4 != value_9);
    value_11 = 0;
    value_12 = 0;
    value_67 = value_1;
    do {
        if ((uint8)value_4 == value_12)
            goto LABEL_79;
        ++value_12;
        value_13 = 1 << (value_11 & 7);
        *(uint8 *)(value_2 + (value_11 >> 3) + 1) |= value_13;
        *(uint8 *)(value_2 + ((value_11 + 1) >> 3) + 1) |= 1 << ((value_11 + 1) & 7);
        *(uint8 *)(value_2 + ((value_11 + 2) >> 3) + 1) |= 1 << ((value_11 + 2) & 7);
        *(uint8 *)(value_2 + ((value_11 + 3) >> 3) + 1) |= 1 << ((value_11 + 3) & 7);
        *(uint8 *)(value_2 + ((value_11 + 4) >> 3) + 1) |= 1 << ((value_11 + 4) & 7);
        *(uint8 *)(value_2 + ((value_11 + 5) >> 3) + 1) |= 1 << ((value_11 + 5) & 7);
        *(uint8 *)(value_2 + ((value_11 + 6) >> 3) + 1) |= 1 << ((value_11 + 6) & 7);
        *(uint8 *)(value_2 + ((value_11 + 7) >> 3) + 1) |= 1 << ((value_11 + 7) & 7);
        value_14 = value_11 + 8;
        value_11 += (uint8)value_4;
        *(uint8 *)(value_2 + (value_14 >> 3) + 1) |= value_13;
    } while (value_12 != 9);
    value_64 = 2 * (uint32)(uint8)value_4;
    value_15 = 0;
    value_16 = value_70 + 16;
    value_17 = value_70 + 9;
    value_18 = value_70 + 10;
    value_19 = value_70 + 12;
    value_20 = value_70 + 13;
    value_21 = value_70 + 14;
    value_22 = value_70 + 15;
    value_23 = value_70 + 16;
    LOW32(value_69) = value_70 + 11;
    do {
        if (value_15 >= (uint32)value_5)
            goto LABEL_79;
        if ((int)value_70 < -9)
            goto LABEL_79;
        if (value_17 >= (uint32)value_5)
            goto LABEL_79;
        *(uint8 *)(value_2 + ((value_23 - 7) >> 3) + 1) |= 1 << ((value_23 - 7) & 7);
        if (value_18 >= (uint32)value_5)
            goto LABEL_79;
        *(uint8 *)(value_2 + ((value_23 - 6) >> 3) + 1) |= 1 << ((value_23 - 6) & 7);
        if ((uint32)value_69 >= (uint32)value_5)
            goto LABEL_79;
        *(uint8 *)(value_2 + ((value_23 - 5) >> 3) + 1) |= 1 << ((value_23 - 5) & 7);
        if (value_19 >= (uint32)value_5)
            goto LABEL_79;
        *(uint8 *)(value_2 + ((value_23 - 4) >> 3) + 1) |= 1 << ((value_23 - 4) & 7);
        if (value_20 >= (uint32)value_5)
            goto LABEL_79;
        *(uint8 *)(value_2 + ((value_23 - 3) >> 3) + 1) |= 1 << ((value_23 - 3) & 7);
        if (value_21 >= (uint32)value_5)
            goto LABEL_79;
        *(uint8 *)(value_2 + ((value_23 - 2) >> 3) + 1) |= 1 << ((value_23 - 2) & 7);
        if (value_22 >= (uint32)value_5)
            goto LABEL_79;
        *(uint8 *)(value_2 + ((value_23 - 1) >> 3) + 1) |= 1 << ((value_23 - 1) & 7);
        if (value_16 >= (uint32)value_5)
            goto LABEL_79;
        value_24 = value_23;
        value_25 = value_23;
        ++value_15;
        value_23 += value_5;
        *(uint8 *)(value_2 + (value_25 >> 3) + 1) |= 1 << (value_24 & 7);
    } while (value_15 != 9);
    value_26 = value_67;
    value_27 = 0;
    value_28 = value_5 * value_17;
    do {
        if (value_17 + value_27 >= (uint32)value_5)
            goto LABEL_79;
        ++value_27;
        value_29 = 1 << (value_28 & 7);
        *(uint8 *)(value_2 + (value_28 >> 3) + 1) |= value_29;
        *(uint8 *)(value_2 + ((value_28 + 1) >> 3) + 1) |= 1 << ((value_28 + 1) & 7);
        *(uint8 *)(value_2 + ((value_28 + 2) >> 3) + 1) |= 1 << ((value_28 + 2) & 7);
        *(uint8 *)(value_2 + ((value_28 + 3) >> 3) + 1) |= 1 << ((value_28 + 3) & 7);
        *(uint8 *)(value_2 + ((value_28 + 4) >> 3) + 1) |= 1 << ((value_28 + 4) & 7);
        *(uint8 *)(value_2 + ((value_28 + 5) >> 3) + 1) |= 1 << ((value_28 + 5) & 7);
        *(uint8 *)(value_2 + ((value_28 + 6) >> 3) + 1) |= 1 << ((value_28 + 6) & 7);
        *(uint8 *)(value_2 + ((value_28 + 7) >> 3) + 1) |= 1 << ((value_28 + 7) & 7);
        value_30 = value_28 + 8;
        value_28 += value_5;
        *(uint8 *)(value_2 + (value_30 >> 3) + 1) |= value_29;
    } while (value_27 != 8);
    value_31 = 0;
    if (value_26 != 1) {
        value_32 = value_26 / 7 + 1;
        value_33 = (3 * (value_26 / 7) + 8 * value_26 + 11) / (4 * (value_26 / 7) + 4);
        if (value_26 < 0x69) {
        LABEL_29:
            value_34 = value_32;
        LABEL_39:
            value_41 = value_34 + 1;
            value_42 = 2 * value_33;
            do {
                buffer_1[--value_41] = value_18;
                LOW8(value_18) = value_18 - value_42;
            } while (value_41 > 1);
        LABEL_41:
            value_31 = value_26 / 7 + 2;
            buffer_1[0] = 6;
            goto LABEL_42;
        }
        value_35 = -2 * value_33;
        if (value_26 >= 0x379) {
            value_38 = -2 * value_33;
            LOW8(value_38) = -64 * value_33;
            value_36 = value_32 & 0x3FFFFF80;
            vector_1 = v256_pbroadcastb((Vec128)value_35);
            vector_2 = v256_pmaddubsw(vector_1, (Vec256)qr_code_block_ae81e0);
            vector_3 = v256_psllw(vector_1, 5);
            vector_4 = v256_pmullw(vector_1, (Vec256)block_aed120);
            *(uint64 *)&wide_1 = vector_3.m256i_i64[0] & 0xE0E0E0E0E0E0E0E0LL;
            *((uint64 *)&wide_1 + 1) = vector_3.m256i_i64[1] & 0xE0E0E0E0E0E0E0E0LL;
            *(uint64 *)&wide_2 = vector_3.m256i_i64[2] & 0xE0E0E0E0E0E0E0E0LL;
            *((uint64 *)&wide_2 + 1) = vector_3.m256i_i64[3] & 0xE0E0E0E0E0E0E0E0LL;
            *(uint128 *)vector_5.m256i_i8 = wide_1;
            *(uint128 *)&vector_5.m256i_u64[2] = wide_2;
            value_37 = value_18 + value_36 * value_35;
            vector_6 = v256_pbroadcastb(v_paddb((Vec128)value_38, (Vec128)value_38));
            *(uint64 *)&wide_3 = vector_4.m256i_i64[0] & 0xFF00FF00FF00FFLL;
            *((uint64 *)&wide_3 + 1) = vector_4.m256i_i64[1] & 0xFF00FF00FF00FFLL;
            *(uint64 *)&wide_4 = vector_4.m256i_i64[2] & 0xFF00FF00FF00FFLL;
            *((uint64 *)&wide_4 + 1) = vector_4.m256i_i64[3] & 0xFF00FF00FF00FFLL;
            *(uint128 *)vector_4.m256i_i8 = wide_3;
            *(uint128 *)&vector_4.m256i_u64[2] = wide_4;
            pointer_2 = &buffer_1[value_26 / 7 - 30];
            value_39 = 0;
            vector_7 = v256_psllw(vector_2, 8);
            *(uint64 *)&wide_5 = wide_3 | vector_7.m256i_i64[0];
            *((uint64 *)&wide_5 + 1) = vector_4.m256i_i64[1] | vector_7.m256i_i64[1];
            *(uint64 *)&wide_6 = wide_4 | vector_7.m256i_i64[2];
            *((uint64 *)&wide_6 + 1) = vector_4.m256i_i64[3] | vector_7.m256i_i64[3];
            *(uint128 *)vector_4.m256i_i8 = wide_5;
            *(uint128 *)&vector_4.m256i_u64[2] = wide_6;
            vector_8 = v256_paddb(v256_pbroadcastb((Vec128)value_18), vector_4);
            vector_9 = v256_paddb(vector_6, vector_5);
            vector_10 = v256_paddb(vector_9, vector_5);
            do {
                vector_11 = v256_paddb(vector_8, vector_5);
                vector_12 = v256_paddb(vector_8, vector_6);
                vector_13 = v256_paddb(vector_8, vector_9);
                vector_14 = v256_pshufb(vector_8, (Vec256)qr_code_block_aeab00);
                vector_8 = v256_paddb(vector_8, vector_10);
                *(Vec256 *)&pointer_2[value_39] = v256_permq(vector_14, 78);
                *(Vec256 *)&pointer_2[value_39 - 32] = v256_permq(v256_pshufb(vector_11, (Vec256)qr_code_block_aeab00), 78);
                *(Vec256 *)&pointer_2[value_39 - 64] = v256_permq(v256_pshufb(vector_12, (Vec256)qr_code_block_aeab00), 78);
                *(Vec256 *)&pointer_2[value_39 - 96] = v256_permq(v256_pshufb(vector_13, (Vec256)qr_code_block_aeab00), 78);
                value_39 -= 128;
            } while (-(int64)((uint32)value_32 & 0xFFFFFF80) != value_39);
            if ((uint32)value_36 == (uint32)value_32)
                goto LABEL_41;
            if ((((uint8)(value_26 / 7) + 1) & 0x70) == 0) {
                value_32 = ((uint8)(value_26 / 7) + 1) & 0x7F;
                LOW8(value_18) = value_36 * value_35 + value_18;
                goto LABEL_29;
            }
        } else {
            value_36 = 0;
            value_37 = value_18;
        }
        value_40 = -value_36;
        value_34 = ((uint8)(value_26 / 7) + 1) & 0xF;
        vector_15 = v_pbroadcastb((Vec128)value_35);
        vector_16 = v256_pmullw(v256_pmovzxbw(vector_15), (Vec256)block_aead60);
        wide_7 = *(uint128 *)&PUT_DOWN(v_psllw(vector_15, 4)) & qr_code_block_ab7cb0;
        LOW8(value_18) = value_35 * ((value_26 / 7 + 1) & 0xF0) + value_18;
        vector_17.m128i_i64[0] = vector_16.m256i_i64[0] & 0xFF00FF00FF00FFLL;
        vector_17.m128i_i64[1] = vector_16.m256i_i64[1] & 0xFF00FF00FF00FFLL;
        vector_18.m128i_i64[0] = vector_16.m256i_i64[2] & 0xFF00FF00FF00FFLL;
        vector_18.m128i_i64[1] = vector_16.m256i_i64[3] & 0xFF00FF00FF00FFLL;
        vector_19 = v_paddb(v_pbroadcastb((Vec128)value_37), v_packuswb(vector_17, vector_18));
        do {
            vector_20 = v_pshufb(vector_19, (Vec128)block_ab8d60);
            vector_19 = v_paddb(vector_19, (Vec128)wide_7);
            *(Vec128 *)&buffer_1[value_26 / 7 - 14 + value_40] = vector_20;
            value_40 -= 16;
        } while (-(int64)((uint32)value_32 & 0xFFFFFFF0) != value_40);
        if ((value_32 & 0x3FFFFFF0) == (uint32)value_32)
            goto LABEL_41;
        goto LABEL_39;
    }
LABEL_42:
    result = value_31 - 1;
    value_66 = result;
    if (value_31) {
        value_54 = 0;
        value_65 = value_31;
        do {
            value_68 = value_54;
            value_63 = value_66 ^ value_54;
            result = 0;
            do {
                value_69 = result;
                if ((uint32)value_54 | (uint32)result && value_68 | value_66 ^ value_69 && value_69 | value_63) {
                    value_55 = buffer_1[value_68];
                    value_56 = (uint8)buffer_1[value_69];
                    value_57 = value_55 + value_5 * (value_56 - 2) + 2;
                    value_58 = -2;
                    while (value_56 + value_58 < (uint32)value_5) {
                        if (value_55 < 2u)
                            break;
                        value_59 = value_5;
                        if ((uint32)value_55 - 2 >= (uint32)value_5)
                            break;
                        value_60 = value_2;
                        *(uint8 *)(value_2 + ((value_57 - 4) >> 3) + 1) |= 1 << ((value_57 - 4) & 7);
                        if ((uint32)value_55 - 1 >= (uint32)value_59)
                            break;
                        *(uint8 *)(value_2 + ((value_57 - 3) >> 3) + 1) |= 1 << ((value_57 - 3) & 7);
                        if ((uint32)value_59 <= value_55)
                            break;
                        *(uint8 *)(value_2 + ((value_57 - 2) >> 3) + 1) |= 1 << ((value_57 - 2) & 7);
                        if ((uint32)value_55 + 1 >= (uint32)value_59)
                            break;
                        *(uint8 *)(value_2 + ((value_57 - 1) >> 3) + 1) |= 1 << ((value_57 - 1) & 7);
                        if ((uint32)value_55 + 2 >= (uint32)value_59)
                            break;
                        value_61 = value_57;
                        value_62 = value_57;
                        ++value_58;
                        value_57 += value_59;
                        *(uint8 *)(value_60 + (value_62 >> 3) + 1) |= 1 << (value_61 & 7);
                        value_2 = value_60;
                        value_5 = value_59;
                        if (value_58 == 3)
                            goto LABEL_65;
                    }
                LABEL_79:
                    assert_fail("setModuleBounded", "../vendor/qrcodegen/qrcodegen.c", 783,
                                "21 <= qrsize && qrsize <= 177 && 0 <= x && x < qrsize && 0 <= y && y < qrsize");
                }
            LABEL_65:
                LOW32(value_54) = value_68;
                result = value_69 + 1;
            } while (value_69 + 1 != value_65);
            value_54 = value_68 + 1;
        } while (value_68 + 1 != value_65);
    }
    if ((uint32)value_67 > 6) {
        value_43 = value_70 + 6;
        if ((int)value_70 < -6)
            goto LABEL_79;
        if (value_43 >= (uint32)value_5)
            goto LABEL_79;
        value_44 = value_70 + 7;
        *(uint8 *)(value_2 + (value_43 >> 3) + 1) |= 1 << (value_43 & 6);
        if (value_44 >= (uint32)value_5)
            goto LABEL_79;
        value_45 = value_70;
        *(uint8 *)(value_2 + (value_44 >> 3) + 1) |= 1 << (value_44 & 7);
        value_46 = value_45 + 8;
        if (value_46 >= (uint32)value_5)
            goto LABEL_79;
        value_47 = value_70;
        *(uint8 *)(value_2 + (value_46 >> 3) + 1) |= 1 << (value_70 & 4);
        if (value_47 < -6)
            goto LABEL_79;
        if (value_43 >= (uint32)value_5)
            goto LABEL_79;
        *(uint8 *)(value_2 + ((value_43 + (uint32)value_5) >> 3) + 1) |= 1 << ((value_43 + value_5) & 7);
        *(uint8 *)(value_2 + ((value_44 + (uint32)value_5) >> 3) + 1) |= 1 << ((value_44 + value_5) & 4);
        *(uint8 *)(value_2 + ((value_46 + (uint32)value_5) >> 3) + 1) |= 1 << ((value_46 + value_5) & 5);
        if ((int)value_70 < -6)
            goto LABEL_79;
        if (value_43 >= (uint32)value_5)
            goto LABEL_79;
        value_48 = value_64;
        *(uint8 *)(value_2 + ((value_43 + (uint32)value_64) >> 3) + 1) |= 1 << ((value_43 + value_64) & 4);
        *(uint8 *)(value_2 + ((value_44 + value_48) >> 3) + 1) |= 1 << ((value_44 + value_48) & 5);
        *(uint8 *)(value_2 + ((value_46 + value_48) >> 3) + 1) |= 1 << ((value_46 + value_48) & 6);
        if ((int)value_70 < -6)
            goto LABEL_79;
        if (value_43 >= (uint32)value_5)
            goto LABEL_79;
        *(uint8 *)(value_2 + ((value_43 + 3 * (uint32)value_5) >> 3) + 1) |= 1 << ((value_43 + 3 * value_5) & 5);
        *(uint8 *)(value_2 + ((value_44 + 3 * (uint32)value_5) >> 3) + 1) |= 1 << ((value_44 + 3 * value_5) & 6);
        *(uint8 *)(value_2 + ((value_46 + 3 * (uint32)value_5) >> 3) + 1) |= 1 << ((value_46 + 3 * value_5) & 7);
        if ((int)value_70 < -6)
            goto LABEL_79;
        if (value_43 >= (uint32)value_5)
            goto LABEL_79;
        *(uint8 *)(value_2 + ((value_43 + 4 * (uint32)value_5) >> 3) + 1) |= 1 << ((value_43 + 4 * value_5) & 6);
        *(uint8 *)(value_2 + ((value_44 + 4 * (uint32)value_5) >> 3) + 1) |= 1 << ((value_44 + 4 * value_5) & 7);
        *(uint8 *)(value_2 + ((value_46 + 4 * (uint32)value_5) >> 3) + 1) |= 1 << ((value_46 + 4 * value_5) & 4);
        if ((int)value_70 < -6)
            goto LABEL_79;
        if (value_43 >= (uint32)value_5)
            goto LABEL_79;
        value_49 = value_43 + 5 * value_5;
        value_50 = value_5 * value_43;
        *(uint8 *)(value_2 + (value_49 >> 3) + 1) |= 1 << (value_49 & 7);
        *(uint8 *)(value_2 + ((value_44 + 5 * (uint32)value_5) >> 3) + 1) |= 1 << ((value_44 + 5 * value_5) & 4);
        *(uint8 *)(value_2 + ((value_46 + 5 * (uint32)value_5) >> 3) + 1) |= 1 << ((value_46 + 5 * value_5) & 5);
        *(uint8 *)(value_2 + (value_50 >> 3) + 1) |= (uint8)(1 << (value_50 & 6)) | (uint8)(2 << (value_50 & 6));
        *(uint8 *)(value_2 + ((value_50 + 2) >> 3) + 1) |= 1 << ((value_50 + 2) & 4);
        *(uint8 *)(value_2 + ((value_50 + 3) >> 3) + 1) |= 1 << ((value_50 + 3) & 5);
        *(uint8 *)(value_2 + ((value_50 + 4) >> 3) + 1) |= 1 << ((value_50 + 4) & 6);
        *(uint8 *)(value_2 + ((value_50 + 5) >> 3) + 1) |= 1 << ((value_50 + 5) & 7);
        if (value_44 >= (uint32)value_5)
            goto LABEL_79;
        value_51 = value_5 * value_44;
        *(uint8 *)(value_2 + (value_51 >> 3) + 1) |= 1 << (value_51 & 7);
        *(uint8 *)(value_2 + ((value_51 + 1) >> 3) + 1) |= 1 << ((value_51 + 1) & 4);
        *(uint8 *)(value_2 + ((value_51 + 2) >> 3) + 1) |= 1 << ((value_51 + 2) & 5);
        *(uint8 *)(value_2 + ((value_51 + 3) >> 3) + 1) |= 1 << ((value_51 + 3) & 6);
        *(uint8 *)(value_2 + ((value_51 + 4) >> 3) + 1) |= 1 << ((value_51 + 4) & 7);
        *(uint8 *)(value_2 + ((value_51 + 5) >> 3) + 1) |= 1 << ((value_51 + 5) & 4);
        if (value_46 >= (uint32)value_5)
            goto LABEL_79;
        value_52 = value_5 * value_46;
        *(uint8 *)(value_2 + (value_52 >> 3) + 1) |=
            (uint8)(1 << (value_52 & 4)) | (2 << (value_52 & 4)) | (4 << (value_52 & 4)) | (8 << (value_52 & 4));
        *(uint8 *)(value_2 + ((value_52 + 4) >> 3) + 1) |= 1 << ((value_52 + 4) & 4);
        value_53 = (value_52 + 5) >> 3;
        result = (uint32)(1 << ((value_52 + 5) & 5));
        *(uint8 *)(value_2 + value_53 + 1) |= result;
    }
    return result;
}

// ============================================================================
//  Built Again For Game 1.003.001
// ============================================================================

// Inverts the data modules of a QR grid with one of the eight mask patterns.
int64 applyMask_780a0(uint8 *pointer_1, uint8 *pointer_2, int arg_1) {
    int64 result, value_11, value_23;
    uint32 value_1, value_6, value_8, value_18, value_19, value_20, value_22;
    int value_2, value_3, value_12, value_21, value_24, value_25, value_26;
    char value_4, value_5, value_9, value_10, value_13, value_14;
    uint16 value_7;
    uint8 value_15, value_16;
    bool value_17;
    uint8 *pointer_3;

    if (arg_1 < 0)
        assert_fail("applyMask", "../vendor/qrcodegen/qrcodegen.c", 611, "0 <= (int)mask && (int)mask <= 7");
    if (!pointer_2)
        assert_fail("qrcodegen_getSize", "../vendor/qrcodegen/qrcodegen.c", 755, "qrcode != NULL");
    result = *pointer_2;
    if ((uint8)(result - 21) >= 0x9Du)
        assert_fail("qrcodegen_getSize", "../vendor/qrcodegen/qrcodegen.c", 758,
                    "(qrcodegen_VERSION_MIN * 4 + 17) <= result && result <= (qrcodegen_VERSION_MAX * 4 + 17)");
    value_1 = 0;
    value_2 = 1;
    value_3 = 0;
    value_26 = 0;
    value_23 = *pointer_2;
    do {
        value_4 = 0;
        value_5 = 0;
        value_6 = 0;
        value_7 = value_1;
        value_24 = value_2;
        value_25 = value_3;
        value_8 = 0;
        do {
            value_18 = *pointer_1;
            if ((uint8)(value_18 - 21) > 0x9Cu || value_8 >= value_18 || value_1 >= value_18)
                assert_fail("getModuleBounded", "../vendor/qrcodegen/qrcodegen.c", 774,
                            "21 <= qrsize && qrsize <= 177 && 0 <= x && x < qrsize && 0 <= y && y < qrsize");
            value_19 = value_8 + value_1 * value_18;
            value_20 = value_19 & 7;
            value_21 = pointer_1[(value_19 >> 3) + 1];
            if (!_bittest(&value_21, value_20)) {
                value_22 = 3 * (value_6 / 3);
                value_10 = value_1 ^ 1;
                switch ((uint8)value_1 ^ 1) {
                case 0:
                    value_9 = value_1 + value_8;
                    goto LABEL_8;
                case 1:
                    goto LABEL_9;
                case 2:
                    value_10 = (uint8)value_8 % 3u == 0;
                    goto LABEL_9;
                case 3:
                    value_10 = -3 * (value_7 / 3u) + (uint16)value_1 + (uint16)value_8 == 0;
                    goto LABEL_9;
                case 4:
                    value_9 = (value_1 >> 1) + (uint8)value_8 / 3u;
                    goto LABEL_8;
                case 5:
                    value_10 = ((value_6 % 3) | value_6 & 1) == 0;
                    goto LABEL_9;
                case 6:
                    value_9 = value_5 - value_22;
                    goto LABEL_8;
                case 7:
                    value_9 = value_1 + value_4 - value_22;
                LABEL_8:
                    value_10 = value_9 ^ 1;
                LABEL_9:
                    pointer_3 = pointer_2;
                    value_11 = (value_26 + value_8) >> 3;
                    value_12 = pointer_2[value_11 + 1];
                    value_2 = value_24;
                    value_13 = value_10 ^ _bittest(&value_12, (value_26 + value_8) & 7);
                    value_14 = 1 << ((value_26 + value_8) & 7);
                    value_15 = value_12 | value_14;
                    value_16 = value_12 & ~value_14;
                    value_17 = (value_13 & 1) == 0;
                    pointer_2 = pointer_3;
                    if (!value_17)
                        value_16 = value_15;
                    result = value_23;
                    pointer_3[value_11 + 1] = value_16;
                    value_3 = value_25;
                    break;
                }
            }
            ++value_8;
            ++value_7;
            value_6 += value_1;
            value_5 += value_3;
            value_4 += value_2;
        } while ((uint32)result != value_8);
        ++value_1;
        value_3 += 2;
        ++value_2;
        value_26 += result;
    } while (value_1 != (uint32)result);
    return result;
}

// Draws the error level and mask format bits into a QR grid.
int64 drawFormatBits_78360(void *pointer_1, int64 arg_1, int64 arg_2) {
    int value_1, value_2, value_3, value_4, value_5, value_6, value_7, value_8, value_25, value_43, value_52, value_68, value_78, value_80;
    int value_84, value_90, value_97, value_102, value_107, value_112, value_117, value_118, value_119, value_129, value_130, value_132;
    uint32 value_9, value_10, value_23, value_55, value_62, value_85, value_91, value_123, value_128;
    int64 value_11, value_12, value_13, value_14, value_18, value_47, value_50, value_58, value_63, value_66, value_67, value_79, value_87,
        value_92;
    int64 value_96, value_101, value_106, value_111, result, value_120, value_121, value_122, value_131;
    char value_15, value_16, value_19, value_20, value_21, value_22, value_24, value_26, value_27, value_28, value_29, value_30, value_31,
        value_32;
    char value_33, value_34, value_35, value_36, value_37, value_38, value_39, value_40, value_41, value_42, value_44, value_45, value_46,
        value_48;
    char value_49, value_51, value_53, value_54, value_56, value_57, value_59, value_60, value_61, value_64, value_65, value_69, value_70,
        value_71;
    char value_72, value_73, value_74, value_75, value_76, value_77, value_81, value_82, value_83, value_86, value_88, value_89, value_93,
        value_94;
    char value_95, value_98, value_99, value_100, value_103, value_104, value_105, value_108, value_109, value_110, value_113, value_114,
        value_115, value_116;
    char value_124, value_125, value_126, value_127, value_133;
    uint8 value_17;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7;
    Vec256 vector_1, vector_2, vector_3, vector_4;

    if ((int)arg_1 < 0)
        assert_fail("drawFormatBits", "../vendor/qrcodegen/qrcodegen.c", 521, "0 <= (int)mask && (int)mask <= 7");
    value_1 = arg_1 | (8 * qr_code_data_ab6380[(int)pointer_1]);
    value_2 = value_1 << 10;
    value_3 = (2 * ((2 * value_1) ^ (1335 * (value_1 >> 9)))) ^ (1335 * (((2 * value_1) ^ (1335 * (value_1 >> 9))) >> 9));
    value_4 = (2 * ((2 * value_3) ^ (1335 * (value_3 >> 9)))) ^ (1335 * (((2 * value_3) ^ (1335 * (value_3 >> 9))) >> 9));
    value_5 = (2 * ((2 * value_4) ^ (1335 * (value_4 >> 9)))) ^ (1335 * (((2 * value_4) ^ (1335 * (value_4 >> 9))) >> 9));
    value_6 = (2 * ((2 * value_5) ^ (1335 * (value_5 >> 9)))) ^ (1335 * (((2 * value_5) ^ (1335 * (value_5 >> 9))) >> 9));
    value_7 = (2 * value_6) ^ (1335 * (value_6 >> 9));
    value_8 = 1335 * (value_7 >> 9);
    value_9 = value_8 ^ (2 * value_7);
    value_10 = value_9 | value_2;
    if (value_10 > 0x7FFF)
        assert_fail("drawFormatBits", "../vendor/qrcodegen/qrcodegen.c", 528, "bits >> 15 == 0");
    value_11 = *(uint8 *)arg_2;
    if ((uint8)(value_11 - 21) >= 0x9Du)
        assert_fail("setModuleBounded", "../vendor/qrcodegen/qrcodegen.c", 783,
                    "21 <= qrsize && qrsize <= 177 && 0 <= x && x < qrsize && 0 <= y && y < qrsize");
    value_128 = value_8 ^ (2 * value_7);
    value_12 = (uint32)(value_11 + 8) >> 3;
    value_129 = value_8 & 1;
    value_13 = (uint32)(3 * value_11 + 8) >> 3;
    value_127 = (3 * value_11) & 7;
    value_126 = (4 * value_11) & 4;
    value_122 = (uint32)(5 * value_11 + 8) >> 3;
    AT(uint8, arg_2, 2) = (value_8 & 1) + (AT(uint8, arg_2, 2) & 0xFE);
    value_14 = (uint32)(4 * value_11 + 8) >> 3;
    value_15 = *(uint8 *)(arg_2 + value_12 + 1);
    value_125 = (5 * value_11) & 7;
    value_16 = (7 * value_11) & 7;
    value_121 = (uint32)(7 * value_11 + 8) >> 3;
    value_17 = value_9;
    value_18 = (uint32)(2 * value_11 + 8) >> 3;
    value_19 = value_15 & __ROL1__(-2, value_11);
    value_20 = value_15 | (1 << (value_11 & 7));
    value_21 = (value_9 >> 1) & 0x80;
    value_133 = value_17 >> 7;
    value_22 = (2 * value_11) & 6;
    value_118 = value_11 - 1;
    value_124 = (value_11 - 1) & 7;
    value_119 = value_11 - 2;
    value_120 = value_11 + ((uint32)(value_11 - 1) >> 3);
    value_23 = value_10 ^ 0x5412;
    value_131 = value_11 + ((uint32)(value_11 - 2) >> 3);
    if ((((uint8)value_10 ^ 0x12) & 2) == 0)
        value_20 = value_19;
    *(uint8 *)(arg_2 + value_12 + 1) = value_20;
    value_24 = *(uint8 *)(arg_2 + value_18 + 1);
    value_25 = 1 << value_22;
    wide_1 = value_128;
    value_26 = value_24 & ~(uint8)(1 << value_22);
    value_27 = value_25 | value_24;
    DWORD1(wide_1) = value_10;
    *(uint128 *)vector_1.m256i_i8 = wide_1;
    vector_1.m256i_i64[2] = 0;
    vector_1.m256i_i64[3] = 0;
    value_28 = value_26;
    value_29 = value_27;
    vector_2 = v256_permd((Vec256)qr_code_block_aed700, vector_1);
    *(uint64 *)&wide_4 = vector_2.m256i_i64[0];
    *((uint64 *)&wide_4 + 1) = vector_2.m256i_i64[1];
    *(uint64 *)&wide_5 = vector_2.m256i_i64[2] ^ 0x5412;
    *((uint64 *)&wide_5 + 1) = vector_2.m256i_i64[3] ^ 0x5412;
    wide_2 = wide_4;
    wide_3 = wide_5;
    *(uint128 *)vector_3.m256i_i8 = 0u;
    vector_3.m256i_i64[2] = 0;
    vector_3.m256i_i64[3] = 0;
    if ((value_128 & 4) == 0)
        value_29 = value_28;
    *(uint64 *)&wide_6 = wide_4 & 0x8000000100LL;
    *((uint64 *)&wide_6 + 1) = *((uint64 *)&wide_2 + 1) & 0x200000000040LL;
    *(uint64 *)&wide_7 = wide_5 & 0x80000001000LL;
    *((uint64 *)&wide_7 + 1) = *((uint64 *)&wide_3 + 1) & 0x20000000400LL;
    *(uint128 *)vector_4.m256i_i8 = wide_6;
    *(uint128 *)&vector_4.m256i_u64[2] = wide_7;
    *(uint8 *)(arg_2 + value_18 + 1) = value_29;
    value_30 = *(uint8 *)(arg_2 + value_13 + 1);
    value_31 = (1 << value_127) | value_30;
    value_32 = mm256_movemask_ps((Vec256)v256_pcmpeqd(vector_4, vector_3));
    if ((value_128 & 8) == 0)
        value_31 = value_30 & ~(uint8)(1 << value_127);
    *(uint8 *)(arg_2 + value_13 + 1) = value_31;
    value_33 = *(uint8 *)(arg_2 + value_14 + 1);
    value_34 = (1 << value_126) | value_33;
    if ((value_23 & 0x10) == 0)
        value_34 = value_33 & ~(uint8)(1 << value_126);
    *(uint8 *)(arg_2 + value_14 + 1) = value_34;
    value_35 = *(uint8 *)(arg_2 + value_122 + 1);
    value_36 = (1 << value_125) | value_35;
    if ((value_128 & 0x20) == 0)
        value_36 = value_35 & ~(uint8)(1 << value_125);
    *(uint8 *)(arg_2 + value_122 + 1) = value_36;
    value_37 = *(uint8 *)(arg_2 + value_121 + 1);
    value_38 = (1 << value_16) | value_37;
    if ((value_128 & 0x40) == 0)
        value_38 = value_37 & ~(uint8)(1 << value_16);
    *(uint8 *)(arg_2 + value_121 + 1) = value_38;
    value_39 = *(uint8 *)(arg_2 + value_11 + 1);
    value_123 = value_10 ^ 0x5412;
    *(uint8 *)(arg_2 + value_11 + 2) = value_133 + (*(uint8 *)(arg_2 + value_11 + 2) & 0xFE);
    *(uint8 *)(arg_2 + value_11 + 1) = (value_23 >= 0x4000) | (2 * ((value_32 & 8) == 0)) | value_21 | value_39 & 0x40 |
                                       (32 * (value_32 >= 0)) | (16 * ((value_32 & 0x40) == 0)) | (8 * ((value_32 & 0x20) == 0)) |
                                       (4 * ((value_32 & 0x10) == 0));
    value_40 = *(uint8 *)(arg_2 + value_120 + 1);
    value_41 = value_40 & ~(uint8)(1 << value_124);
    value_42 = (1 << value_124) | value_40;
    value_43 = 1 << ((value_11 - 2) & 7);
    if (!value_129)
        value_42 = value_41;
    *(uint8 *)(arg_2 + value_120 + 1) = value_42;
    value_44 = *(uint8 *)(arg_2 + value_131 + 1);
    value_45 = value_44 & ~(uint8)value_43;
    value_46 = value_43 | value_44;
    if ((value_23 & 2) == 0)
        value_46 = value_45;
    *(uint8 *)(arg_2 + value_131 + 1) = value_46;
    value_130 = value_11 - 3;
    value_47 = value_11 + ((uint32)(value_11 - 3) >> 3);
    value_48 = *(uint8 *)(arg_2 + value_47 + 1);
    value_49 = (1 << ((value_11 - 3) & 7)) | value_48;
    if ((value_128 & 4) == 0)
        value_49 = value_48 & ~(uint8)(1 << ((value_11 - 3) & 7));
    value_132 = value_11 - 4;
    *(uint8 *)(arg_2 + value_47 + 1) = value_49;
    value_50 = value_11 + ((uint32)(value_11 - 4) >> 3);
    value_51 = *(uint8 *)(arg_2 + value_50 + 1);
    value_52 = 1 << ((value_11 - 4) & 7);
    value_53 = value_51 & ~(uint8)value_52;
    value_54 = value_52 | value_51;
    value_55 = value_11 - 5;
    value_56 = value_53;
    value_57 = value_54;
    if ((value_128 & 8) == 0)
        value_57 = value_56;
    *(uint8 *)(arg_2 + value_50 + 1) = value_57;
    value_58 = value_11 + (value_55 >> 3);
    value_59 = *(uint8 *)(arg_2 + value_58 + 1);
    value_60 = value_59 & ~(uint8)(1 << (value_55 & 7));
    value_61 = (1 << (value_55 & 7)) | value_59;
    value_62 = value_11 - 6;
    if ((value_23 & 0x10) == 0)
        value_61 = value_60;
    *(uint8 *)(arg_2 + value_58 + 1) = value_61;
    value_63 = value_11 + (value_62 >> 3);
    value_64 = *(uint8 *)(arg_2 + value_63 + 1);
    value_65 = (1 << (value_62 & 7)) | value_64;
    if ((value_128 & 0x20) == 0)
        value_65 = value_64 & ~(uint8)(1 << (value_62 & 7));
    *(uint8 *)(arg_2 + value_63 + 1) = value_65;
    value_66 = value_11 + ((uint32)(value_11 - 8) >> 3);
    value_67 = value_11 + ((uint32)(value_11 - 7) >> 3);
    value_68 = 1 << ((value_11 - 7) & 7);
    value_69 = *(uint8 *)(arg_2 + value_67 + 1);
    value_70 = value_69 & ~(uint8)value_68;
    value_71 = value_68 | value_69;
    value_72 = __ROL1__(-2, value_11);
    value_73 = value_70;
    value_74 = value_71;
    if ((value_32 & 4) != 0)
        value_74 = value_73;
    *(uint8 *)(arg_2 + value_67 + 1) = value_74;
    value_75 = *(uint8 *)(arg_2 + value_66 + 1);
    value_76 = value_75 & value_72;
    value_77 = value_75 | (1 << (value_11 & 7));
    if ((value_32 & 2) != 0)
        value_77 = value_76;
    value_78 = value_11 * (value_11 - 7);
    *(uint8 *)(arg_2 + value_66 + 1) = value_77;
    value_79 = (uint32)(value_78 + 8) >> 3;
    value_80 = 1 << (value_78 & 7);
    LOW8(value_78) = *(uint8 *)(arg_2 + value_79 + 1);
    value_81 = value_78 & ~(uint8)value_80;
    LOW8(value_78) = value_80 | value_78;
    value_82 = value_81;
    value_83 = value_78;
    if ((value_32 & 1) != 0)
        value_83 = value_82;
    value_84 = value_11 * value_62;
    *(uint8 *)(arg_2 + value_79 + 1) = value_83;
    value_85 = value_84 + 8;
    value_86 = value_84 & 7;
    value_87 = value_85 >> 3;
    value_88 = *(uint8 *)(arg_2 + value_87 + 1);
    value_89 = (1 << value_86) | value_88;
    if (value_32 < 0)
        value_89 = value_88 & ~(uint8)(1 << value_86);
    value_90 = value_11 * value_55;
    *(uint8 *)(arg_2 + value_87 + 1) = value_89;
    value_91 = value_90 + 8;
    LOW8(value_90) = value_90 & 7;
    value_92 = value_91 >> 3;
    value_93 = *(uint8 *)(arg_2 + value_92 + 1);
    value_94 = value_93 & ~(uint8)(1 << value_90);
    value_95 = (1 << value_90) | value_93;
    if ((value_32 & 0x40) != 0)
        value_95 = value_94;
    *(uint8 *)(arg_2 + value_92 + 1) = value_95;
    value_96 = (uint32)(value_11 * value_132 + 8) >> 3;
    value_97 = 1 << ((value_11 * value_132) & 7);
    value_98 = *(uint8 *)(arg_2 + value_96 + 1);
    value_99 = value_98 & ~(uint8)value_97;
    value_100 = value_97 | value_98;
    if ((value_32 & 0x20) != 0)
        value_100 = value_99;
    *(uint8 *)(arg_2 + value_96 + 1) = value_100;
    value_101 = (uint32)(value_11 * value_130 + 8) >> 3;
    value_102 = 1 << ((value_11 * value_130) & 7);
    value_103 = *(uint8 *)(arg_2 + value_101 + 1);
    value_104 = value_103 & ~(uint8)value_102;
    value_105 = value_102 | value_103;
    if ((value_32 & 0x10) != 0)
        value_105 = value_104;
    *(uint8 *)(arg_2 + value_101 + 1) = value_105;
    value_106 = (uint32)(value_11 * value_119 + 8) >> 3;
    value_107 = 1 << ((value_11 * value_119) & 7);
    value_108 = *(uint8 *)(arg_2 + value_106 + 1);
    value_109 = value_108 & ~(uint8)value_107;
    value_110 = value_107 | value_108;
    if ((value_32 & 8) != 0)
        value_110 = value_109;
    *(uint8 *)(arg_2 + value_106 + 1) = value_110;
    value_111 = (uint32)(value_11 * value_118 + 8) >> 3;
    value_112 = 1 << ((value_11 * value_118) & 7);
    value_113 = *(uint8 *)(arg_2 + value_111 + 1);
    value_114 = value_113 & ~(uint8)value_112;
    value_115 = value_112 | value_113;
    value_116 = value_114;
    if (value_123 >= 0x4000)
        value_116 = value_115;
    value_117 = value_11 * (value_11 - 8);
    *(uint8 *)(arg_2 + value_111 + 1) = value_116;
    result = (uint32)(value_117 + 8) >> 3;
    *(uint8 *)(arg_2 + result + 1) |= 1 << (value_117 & 7);
    return result;
}

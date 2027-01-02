// ============================================================================
//  Runtime
//  Basic helpers of the payload: symbol names, strings, time, memory thunks
//  and small object routines.
//
//  In this file:
//    Symbol Names                                 3
//    Strings And Buffers                          6
//    Network Helpers                              3
//    Time                                         5
//    Memory Thunks                                9
//    Held Objects                                 6
//    Small Helpers                                3
//    Built Again For Game 1.003.001               11
// ============================================================================

#include "functions.h"

// ============================================================================
//  Symbol Names
// ============================================================================

// Hashes a symbol name and encodes it as the 11 character NID string.
int64 compute_symbol_nid(int64 text, int64 text_2) {
    uint64 value_1, value_5, value_6, k, value_22;
    int value_2, value_16, value_21, value_23, value_24;
    int64 i, value_3, j, value_9, value_10, value_11, value_12, value_13, value_20, n, ii, jj, value_25, value_26;
    int64 value_27, value_28;
    uint32 value_4, value_7, value_8, value_14, value_15, value_17, value_18, value_19, m, value_29;
    int128 wide_1;
    uint8 *pointer_1;
    uint8 *pointer_2;
    uint8 *pointer_3;
    uint8 buffer_1[8];
    uint64 buffer_2[3];
    uint8 buffer_3[104];

    wide_1 = runtime_block_ab6340;
    value_28 = 3285377520LL;
    value_29 = 0;
    value_1 = -1;
    value_2 = -8;
    do
        value_2 += 8;
    while (*(uint8 *)(text + value_1++ + 1) != 0);
    HIGH32(value_28) = value_2;
    value_29 += value_1 >> 29;
    if (value_1 < 0x40) {
        value_3 = 0;
    } else {
        for (i = 0; i != 64; ++i)
            buffer_3[i] = AT(uint8, text, i);
        sha1_transform_block(&wide_1, buffer_3);
        value_3 = 64;
        if (value_1 >= 0x80) {
            value_4 = 191;
            do {
                sha1_transform_block(&wide_1, text + value_4 - 127);
                value_5 = value_4;
                value_4 += 64;
            } while (value_1 > value_5);
            value_3 = value_4 - 127;
        }
    }
    value_6 = value_1 - value_3;
    if (value_6) {
        for (j = 0; j != value_6; ++j)
            buffer_3[j] = *(uint8 *)(value_3 + text + j);
    }
    value_7 = HIGH32(value_28);
    value_8 = HIGH32(value_28) >> 7;
    HIGH32(value_28) += 128;
    if (value_8 >= 0x1FFFFFF)
        ++value_29;
    value_9 = (value_7 >> 3) & 0x3F;
    if ((uint32)value_9 < 0x30) {
        value_10 = 0;
    } else {
        pointer_1 = &buffer_3[value_9];
        value_10 = (uint32)(64 - value_9);
        value_11 = 0;
        do {
            pointer_1[value_11] = runtime_data_ab8670[value_11];
            ++value_11;
        } while (value_10 != value_11);
        sha1_transform_block(&wide_1, buffer_3);
        value_9 = 0;
        if ((uint32)value_10 == 16)
            goto LABEL_24;
    }
    pointer_2 = &buffer_3[value_9];
    value_12 = 0;
    do {
        pointer_2[value_12] = runtime_data_ab8670[value_10 + value_12];
        value_13 = value_10 + value_12++ + 1;
    } while (value_13 != 16);
LABEL_24:
    value_14 = HIGH32(value_28);
    value_15 = value_29;
    value_16 = 0;
    for (k = 0; k != 8; ++k) {
        value_17 = value_14;
        if (k < 4)
            value_17 = value_15;
        buffer_1[k] = value_17 >> (~(uint8)value_16 & 0x18);
        value_16 += 8;
    }
    value_18 = HIGH32(value_28);
    value_19 = HIGH32(value_28) >> 3;
    HIGH32(value_28) += 8;
    if (value_19 >= 0x1FFFFFFF)
        ++value_29;
    value_20 = (value_18 >> 3) & 0x3F;
    if ((uint32)value_20 == 63) {
        buffer_3[value_20] = 0x80;
        sha1_transform_block(&wide_1, buffer_3);
    } else {
        buffer_3[(value_18 >> 3) & 0x3F] = 0x80;
    }
    for (m = HIGH32(value_28); (WORD2(value_28) & 0x1F8) != 0x1C0; m = HIGH32(value_28)) {
        HIGH32(value_28) = m + 8;
        if (m >= 0xFFFFFFF8)
            ++value_29;
        value_27 = (m >> 3) & 0x3F;
        buffer_3[value_27] = 0;
        if ((uint32)value_27 == 63)
            sha1_transform_block(&wide_1, buffer_3);
    }
    HIGH32(value_28) = m + 64;
    if (m >= 0xFFFFFFC0)
        ++value_29;
    for (n = 0; n != 8; ++n)
        buffer_3[n + 56] = buffer_1[n];
    sha1_transform_block(&wide_1, buffer_3);
    value_21 = 0;
    for (ii = 0; ii != 20; ++ii) {
        *((uint8 *)buffer_2 + ii) = *((uint8 *)&wide_1 + ((uint32)ii & 0xFFFFFFFC) + ((uint8)(~(uint8)value_21 & 0x18) >> 3));
        value_21 += 8;
    }
    buffer_2[0] = swap_bytes64(buffer_2[0]);
    for (jj = 0; jj != 8; ++jj)
        *((uint8 *)&buffer_2[1] + jj) = 0;
    value_22 = -4;
    pointer_3 = (uint8 *)buffer_2 + 2;
    do {
        value_23 = *pointer_3;
        value_24 = *(pointer_3 - 1) << 8;
        value_25 = ((uint32)(value_24 + value_23) >> 6) & 0x3F;
        value_26 = (((*(pointer_3 - 2) << 16) | (uint32)value_24) >> 12) & 0x3F;
        *(uint8 *)(text_2 + value_22 + 4) = aAbcdefghijklmn[*(pointer_3 - 2) >> 2];
        *(uint8 *)(text_2 + value_22 + 5) = aAbcdefghijklmn[value_26];
        *(uint8 *)(text_2 + value_22 + 6) = aAbcdefghijklmn[value_25];
        *(uint8 *)(text_2 + value_22 + 7) = aAbcdefghijklmn[value_23 & 0x3F];
        value_22 += 4LL;
        pointer_3 += 3;
    } while (value_22 < 7);
    AT(uint8, text_2, 11) = 0;
    return text_2;
}

// SHA-1 compression of one 64 byte block into the five state words.
int64 sha1_transform_block(uint32 *pointer_1, int64 arg_1) {
    int value_1, value_2, value_3, value_4, value_5, value_6, value_7, value_8, value_9, value_10, value_11, value_12, value_13, value_14;
    int value_15, value_16, value_17, value_18, value_19, value_20, value_21, value_22, value_23, value_24, value_25, value_26, value_27,
        value_28;
    int value_29, value_30, value_31, value_32, value_33, value_34, value_35, value_36, value_37, value_38, value_39, value_40, value_41,
        value_42;
    int value_43, value_44, value_45, value_46, value_47, value_48, value_49, value_50, value_51, value_52, value_53, value_54, value_55,
        value_56;
    int value_57, value_58, value_59, value_60, value_61, value_62, value_63, value_64, value_65, value_66, value_67, value_68, value_69,
        value_70;
    int value_71, value_72, value_73, value_74, value_75, value_76, value_77, value_78, value_79, value_80, value_81, value_82, value_83,
        value_84;
    int value_85, value_86, value_87, value_88, value_89, value_90, value_91, value_92, value_93, value_94, value_95, value_96, value_97,
        value_98;
    int value_99, value_100, value_101, value_102, value_103, value_104, value_105, value_106, value_107, value_108, value_109, value_110,
        value_111, value_112;
    int value_113, value_114, value_115, value_116, value_117, value_118, value_119, value_120, value_121, value_122, value_123, value_124,
        value_125, value_126;
    int value_127, value_128, value_129, value_130, value_131, value_132, value_133, value_134, value_135, value_136, value_137, value_138,
        value_139, value_140;
    int value_141, value_142, value_143, value_144, value_145, value_146, value_147, value_148, value_149, value_150, value_151, value_152,
        value_153, value_154;
    int value_155, value_156, value_157, value_158, value_159, value_160, value_161, value_162, value_163, value_164, value_165, value_166,
        value_167, value_168;
    int value_169, value_170, value_171, value_172, value_173, value_174, value_175, value_176, value_177, value_178, value_179, value_180,
        value_181, value_182;
    int value_183, value_184, value_185, value_186, value_187, value_188, value_189, value_190, value_191, value_192, value_193, value_194,
        value_195, value_196;
    int value_197, value_198, value_199, value_200, value_201, value_202, value_203, value_204, value_205, value_206, value_207, value_208,
        value_209, value_210;
    int value_211, value_212, value_213, value_214, value_215, value_216, value_217, value_218, value_219, value_220, value_221, value_222,
        value_223, value_224;
    int value_225, value_226, value_227, value_228, value_229, value_230, value_231, value_232, value_233, value_234, value_235, value_236,
        value_237, value_238;
    int value_239, value_240, value_241, value_242, value_243;
    int64 i, result, value_244, value_245, value_246;
    uint32 *pointer_2;
    uint32 *pointer_3;

    value_1 = *pointer_1;
    value_2 = pointer_1[1];
    value_3 = pointer_1[2];
    value_4 = pointer_1[3];
    pointer_3 = pointer_1;
    value_5 = pointer_1[4];
    for (i = 0; i != 16; ++i)
        *(&value_225 + i) = swap_bytes32(*(uint32 *)(arg_1 + 4 * i));
    value_6 = value_225 + (value_4 & ~value_2 | value_2 & value_3) + value_5 + __ROR4__(value_1, 27) + 1518500249;
    value_243 = value_5;
    value_7 = __ROR4__(value_2, 2);
    value_242 = value_4;
    value_8 = __ROR4__(value_6, 27) + value_226 + value_4 + (value_3 & ~value_1 | value_1 & value_7) + 1518500249;
    value_9 = __ROR4__(value_1, 2);
    LOW32(value_245) = value_3;
    LOW32(value_246) = value_2;
    value_10 = __ROR4__(value_8, 27) + value_227 + value_3 + (value_7 & ~value_6 | value_6 & value_9) + 1518500249;
    value_11 = __ROR4__(value_6, 2);
    LOW32(value_244) = value_1;
    value_12 = __ROR4__(value_10, 27) + (value_9 & ~value_8 | value_8 & value_11) + value_228 + value_7 + 1518500249;
    value_13 = __ROR4__(value_8, 2);
    value_14 = __ROR4__(value_12, 27) + (value_11 & ~value_10 | value_10 & value_13) + value_229 + value_9 + 1518500249;
    value_15 = __ROR4__(value_10, 2);
    value_16 = __ROR4__(value_14, 27) + (value_13 & ~value_12 | value_12 & value_15) + value_230 + value_11 + 1518500249;
    value_17 = __ROR4__(value_12, 2);
    value_18 = __ROR4__(value_16, 27) + (value_15 & ~value_14 | value_14 & value_17) + value_231 + value_13 + 1518500249;
    value_19 = __ROR4__(value_14, 2);
    value_20 = __ROR4__(value_18, 27) + (value_17 & ~value_16 | value_16 & value_19) + value_232 + value_15 + 1518500249;
    value_21 = __ROR4__(value_16, 2);
    value_22 = __ROR4__(value_20, 27) + (value_19 & ~value_18 | value_18 & value_21) + value_233 + value_17 + 1518500249;
    value_23 = __ROR4__(value_18, 2);
    value_24 = __ROR4__(value_22, 27) + (value_21 & ~value_20 | value_20 & value_23) + value_234 + value_19 + 1518500249;
    value_25 = __ROR4__(value_20, 2);
    value_26 = __ROR4__(value_24, 27) + (value_23 & ~value_22 | value_22 & value_25) + value_235 + value_21 + 1518500249;
    value_27 = __ROR4__(value_22, 2);
    value_28 = __ROR4__(value_26, 27) + (value_25 & ~value_24 | value_24 & value_27) + value_236 + value_23 + 1518500249;
    value_29 = __ROR4__(value_24, 2);
    value_30 = __ROR4__(value_28, 27) + (value_27 & ~value_26 | value_26 & value_29) + value_237 + value_25 + 1518500249;
    value_31 = __ROR4__(value_26, 2);
    value_32 = __ROR4__(value_30, 27) + (value_29 & ~value_28 | value_28 & value_31) + value_238 + value_27 + 1518500249;
    value_33 = __ROR4__(value_28, 2);
    value_34 = __ROR4__(value_32, 27) + (value_31 & ~value_30 | value_30 & value_33) + value_239 + value_29 + 1518500249;
    value_35 = __ROR4__(value_30, 2);
    value_36 = __ROR4__(value_34, 27) + (value_33 & ~value_32 | value_32 & value_35) + value_240 + value_31 + 1518500249;
    value_37 = __ROR4__(value_32, 2);
    value_202 = __ROR4__(value_227 ^ value_225 ^ value_238 ^ value_233, 31);
    value_38 = __ROR4__(value_36, 27) + (value_35 & ~value_34 | value_34 & value_37) + value_202 + value_33 + 1518500249;
    value_39 = __ROR4__(value_34, 2);
    value_198 = __ROR4__(value_228 ^ value_226 ^ value_239 ^ value_234, 31);
    value_40 = __ROR4__(value_38, 27) + (value_37 & ~value_36 | value_36 & value_39) + value_198 + value_35 + 1518500249;
    value_41 = __ROR4__(value_36, 2);
    value_218 = __ROR4__(value_229 ^ value_227 ^ value_240 ^ value_235, 31);
    value_42 = __ROR4__(value_40, 27) + (value_39 & ~value_38 | value_38 & value_41) + value_218 + value_37 + 1518500249;
    value_43 = __ROR4__(value_38, 2);
    value_44 = __ROR4__(value_202 ^ value_236 ^ value_230 ^ value_228, 31);
    value_45 = __ROR4__(value_42, 27) + (value_41 & ~value_40 | value_40 & value_43) + value_44 + value_39 + 1518500249;
    value_46 = __ROR4__(value_40, 2);
    value_47 = __ROR4__(value_198 ^ value_237 ^ value_231 ^ value_229, 31);
    value_48 = __ROR4__(value_45, 27) + (value_42 ^ value_43 ^ value_46) + value_47 + value_41 + 1859775393;
    value_49 = __ROR4__(value_42, 2);
    value_50 = __ROR4__(value_218 ^ value_238 ^ value_232 ^ value_230, 31);
    value_51 = __ROR4__(value_48, 27) + (value_45 ^ value_46 ^ value_49) + value_50 + value_43 + 1859775393;
    value_52 = __ROR4__(value_45, 2);
    value_53 = __ROR4__(value_44 ^ value_239 ^ value_233 ^ value_231, 31);
    value_54 = __ROR4__(value_51, 27) + (value_48 ^ value_49 ^ value_52) + value_53 + value_46 + 1859775393;
    value_55 = __ROR4__(value_48, 2);
    value_223 = __ROR4__(value_47 ^ value_240 ^ value_234 ^ value_232, 31);
    value_56 = __ROR4__(value_54, 27) + (value_51 ^ value_52 ^ value_55) + value_223 + value_49 + 1859775393;
    value_57 = __ROR4__(value_51, 2);
    value_193 = __ROR4__(value_50 ^ value_202 ^ value_235 ^ value_233, 31);
    value_58 = __ROR4__(value_56, 27) + (value_54 ^ value_55 ^ value_57) + value_193 + value_52 + 1859775393;
    value_59 = __ROR4__(value_54, 2);
    value_195 = __ROR4__(value_53 ^ value_198 ^ value_236 ^ value_234, 31);
    value_60 = __ROR4__(value_58, 27) + (value_56 ^ value_57 ^ value_59) + value_195 + value_55 + 1859775393;
    value_61 = __ROR4__(value_56, 2);
    value_221 = __ROR4__(value_223 ^ value_218 ^ value_237 ^ value_235, 31);
    value_62 = __ROR4__(value_60, 27) + (value_58 ^ value_59 ^ value_61) + value_221 + value_57 + 1859775393;
    value_63 = __ROR4__(value_58, 2);
    value_181 = __ROR4__(value_193 ^ value_44 ^ value_238 ^ value_236, 31);
    value_64 = __ROR4__(value_62, 27) + (value_60 ^ value_61 ^ value_63) + value_181 + value_59 + 1859775393;
    value_65 = __ROR4__(value_60, 2);
    value_184 = __ROR4__(value_195 ^ value_47 ^ value_239 ^ value_237, 31);
    value_66 = __ROR4__(value_64, 27) + (value_62 ^ value_63 ^ value_65) + value_184 + value_61 + 1859775393;
    value_67 = __ROR4__(value_62, 2);
    value_212 = __ROR4__(value_221 ^ value_50 ^ value_240 ^ value_238, 31);
    value_68 = __ROR4__(value_66, 27) + (value_64 ^ value_65 ^ value_67) + value_212 + value_63 + 1859775393;
    value_69 = __ROR4__(value_64, 2);
    value_178 = __ROR4__(value_181 ^ value_53 ^ value_202 ^ value_239, 31);
    value_70 = __ROR4__(value_68, 27) + (value_66 ^ value_67 ^ value_69) + value_178 + value_65 + 1859775393;
    value_71 = __ROR4__(value_66, 2);
    value_187 = __ROR4__(value_184 ^ value_223 ^ value_198 ^ value_240, 31);
    value_72 = __ROR4__(value_70, 27) + (value_68 ^ value_69 ^ value_71) + value_187 + value_67 + 1859775393;
    value_73 = __ROR4__(value_68, 2);
    value_190 = __ROR4__(value_212 ^ value_193 ^ value_218 ^ value_202, 31);
    value_74 = __ROR4__(value_72, 27) + (value_70 ^ value_71 ^ value_73) + value_190 + value_69 + 1859775393;
    value_75 = __ROR4__(value_70, 2);
    value_215 = __ROR4__(value_178 ^ value_195 ^ value_44 ^ value_198, 31);
    value_76 = __ROR4__(value_74, 27) + (value_72 ^ value_73 ^ value_75) + value_215 + value_71 + 1859775393;
    value_77 = __ROR4__(value_72, 2);
    value_199 = __ROR4__(value_187 ^ value_221 ^ value_47 ^ value_218, 31);
    value_78 = __ROR4__(value_76, 27) + (value_74 ^ value_75 ^ value_77) + value_199 + value_73 + 1859775393;
    value_79 = __ROR4__(value_74, 2);
    value_206 = __ROR4__(value_190 ^ value_181 ^ value_50 ^ value_44, 31);
    value_80 = __ROR4__(value_78, 27) + (value_76 ^ value_77 ^ value_79) + value_206 + value_75 + 1859775393;
    value_81 = __ROR4__(value_76, 2);
    value_82 = __ROR4__(value_215 ^ value_184 ^ value_53 ^ value_47, 31);
    value_83 = __ROR4__(value_80, 27) + (value_78 ^ value_79 ^ value_81) + value_82 + value_77 + 1859775393;
    value_84 = __ROR4__(value_78, 2);
    value_209 = __ROR4__(value_199 ^ value_212 ^ value_223 ^ value_50, 31);
    value_85 = __ROR4__(value_83, 27) + (value_80 ^ value_81 ^ value_84) + value_209 + value_79 + 1859775393;
    value_86 = __ROR4__(value_80, 2);
    value_219 = __ROR4__(value_206 ^ value_178 ^ value_193 ^ value_53, 31);
    value_87 = __ROR4__(value_85, 27) + (value_83 ^ value_84 ^ value_86) + value_219 + value_81 + 1859775393;
    value_88 = __ROR4__(value_83, 2);
    value_203 = __ROR4__(value_82 ^ value_187 ^ value_195 ^ value_223, 31);
    value_89 = __ROR4__(value_87, 27) + (value_85 ^ value_86 ^ value_88) + value_203 + value_84 + 1859775393;
    value_90 = __ROR4__(value_85, 2);
    value_91 = __ROR4__(value_209 ^ value_190 ^ value_221 ^ value_193, 31);
    value_92 = __ROR4__(value_89, 27) + (value_90 & value_87 | value_88 & (value_90 | value_87)) + value_91 + value_86 - 1894007588;
    value_93 = __ROR4__(value_87, 2);
    value_196 = __ROR4__(value_219 ^ value_215 ^ value_181 ^ value_195, 31);
    value_94 = __ROR4__(value_92, 27) + (value_93 & value_89 | value_90 & (value_93 | value_89)) + value_196 + value_88 - 1894007588;
    value_95 = __ROR4__(value_89, 2);
    value_96 = __ROR4__(value_203 ^ value_199 ^ value_184 ^ value_221, 31);
    value_97 = __ROR4__(value_94, 27) + (value_95 & value_92 | value_93 & (value_95 | value_92)) + value_96 + value_90 - 1894007588;
    value_98 = __ROR4__(value_92, 2);
    value_182 = __ROR4__(value_91 ^ value_206 ^ value_212 ^ value_181, 31);
    value_99 = __ROR4__(value_97, 27) + (value_98 & value_94 | value_95 & (value_98 | value_94)) + value_182 + value_93 - 1894007588;
    value_100 = __ROR4__(value_94, 2);
    value_185 = __ROR4__(value_196 ^ value_82 ^ value_178 ^ value_184, 31);
    value_101 = __ROR4__(value_99, 27) + (value_100 & value_97 | value_98 & (value_100 | value_97)) + value_185 + value_95 - 1894007588;
    value_102 = __ROR4__(value_97, 2);
    value_103 = __ROR4__(value_96 ^ value_209 ^ value_187 ^ value_212, 31);
    value_104 = __ROR4__(value_101, 27) + (value_102 & value_99 | value_100 & (value_102 | value_99)) + value_103 + value_98 - 1894007588;
    value_105 = __ROR4__(value_99, 2);
    value_179 = __ROR4__(value_182 ^ value_219 ^ value_190 ^ value_178, 31);
    value_106 =
        __ROR4__(value_104, 27) + (value_105 & value_101 | value_102 & (value_105 | value_101)) + value_179 + value_100 - 1894007588;
    value_107 = __ROR4__(value_101, 2);
    value_108 = __ROR4__(value_185 ^ value_203 ^ value_215 ^ value_187, 31);
    value_109 =
        __ROR4__(value_106, 27) + (value_107 & value_104 | value_105 & (value_107 | value_104)) + value_108 + value_102 - 1894007588;
    value_110 = __ROR4__(value_104, 2);
    value_191 = __ROR4__(value_103 ^ value_91 ^ value_199 ^ value_190, 31);
    value_111 =
        __ROR4__(value_109, 27) + (value_110 & value_106 | value_107 & (value_110 | value_106)) + value_191 + value_105 - 1894007588;
    value_112 = __ROR4__(value_106, 2);
    value_188 = __ROR4__(value_179 ^ value_196 ^ value_206 ^ value_215, 31);
    value_113 =
        __ROR4__(value_111, 27) + (value_112 & value_109 | value_110 & (value_112 | value_109)) + value_188 + value_107 - 1894007588;
    value_114 = __ROR4__(value_109, 2);
    value_200 = __ROR4__(value_108 ^ value_96 ^ value_82 ^ value_199, 31);
    value_115 =
        __ROR4__(value_113, 27) + (value_114 & value_111 | value_112 & (value_114 | value_111)) + value_200 + value_110 - 1894007588;
    value_116 = __ROR4__(value_111, 2);
    value_207 = __ROR4__(value_191 ^ value_182 ^ value_209 ^ value_206, 31);
    value_117 =
        __ROR4__(value_115, 27) + (value_116 & value_113 | value_114 & (value_116 | value_113)) + value_207 + value_112 - 1894007588;
    value_118 = __ROR4__(value_113, 2);
    value_216 = __ROR4__(value_188 ^ value_185 ^ value_219 ^ value_82, 31);
    value_119 =
        __ROR4__(value_117, 27) + (value_118 & value_115 | value_116 & (value_118 | value_115)) + value_216 + value_114 - 1894007588;
    value_120 = __ROR4__(value_115, 2);
    value_210 = __ROR4__(value_200 ^ value_103 ^ value_203 ^ value_209, 31);
    value_121 =
        __ROR4__(value_119, 27) + (value_120 & value_117 | value_118 & (value_120 | value_117)) + value_210 + value_116 - 1894007588;
    value_122 = __ROR4__(value_117, 2);
    value_213 = __ROR4__(value_207 ^ value_179 ^ value_91 ^ value_219, 31);
    value_123 =
        __ROR4__(value_121, 27) + (value_122 & value_119 | value_120 & (value_122 | value_119)) + value_213 + value_118 - 1894007588;
    value_124 = __ROR4__(value_119, 2);
    value_204 = __ROR4__(value_216 ^ value_108 ^ value_196 ^ value_203, 31);
    value_125 =
        __ROR4__(value_123, 27) + (value_124 & value_121 | value_122 & (value_124 | value_121)) + value_204 + value_120 - 1894007588;
    value_126 = __ROR4__(value_121, 2);
    value_127 = value_96;
    value_222 = __ROR4__(value_210 ^ value_191 ^ value_96 ^ value_91, 31);
    value_128 =
        __ROR4__(value_125, 27) + (value_126 & value_123 | value_124 & (value_126 | value_123)) + value_222 + value_122 - 1894007588;
    value_129 = __ROR4__(value_123, 2);
    value_130 = __ROR4__(value_213 ^ value_188 ^ value_182 ^ value_196, 31);
    value_131 =
        __ROR4__(value_128, 27) + (value_129 & value_125 | value_126 & (value_129 | value_125)) + value_130 + value_124 - 1894007588;
    value_132 = __ROR4__(value_125, 2);
    value_197 = __ROR4__(value_204 ^ value_200 ^ value_185 ^ value_127, 31);
    value_133 =
        __ROR4__(value_131, 27) + (value_132 & value_128 | value_129 & (value_132 | value_128)) + value_197 + value_126 - 1894007588;
    value_134 = __ROR4__(value_128, 2);
    value_194 = __ROR4__(value_222 ^ value_207 ^ value_103 ^ value_182, 31);
    value_135 =
        __ROR4__(value_133, 27) + (value_134 & value_131 | value_132 & (value_134 | value_131)) + value_194 + value_129 - 1894007588;
    value_136 = __ROR4__(value_131, 2);
    value_186 = __ROR4__(value_130 ^ value_216 ^ value_179 ^ value_185, 31);
    value_137 = __ROR4__(value_135, 27) + (value_133 ^ value_134 ^ value_136) + value_186 + value_132 - 899497514;
    value_138 = __ROR4__(value_133, 2);
    value_139 = __ROR4__(value_197 ^ value_210 ^ value_108 ^ value_103, 31);
    value_140 = __ROR4__(value_137, 27) + (value_135 ^ value_136 ^ value_138) + value_139 + value_134 - 899497514;
    value_141 = __ROR4__(value_135, 2);
    value_183 = __ROR4__(value_194 ^ value_213 ^ value_191 ^ value_179, 31);
    value_142 = __ROR4__(value_140, 27) + (value_137 ^ value_138 ^ value_141) + value_183 + value_136 - 899497514;
    value_143 = __ROR4__(value_137, 2);
    value_144 = __ROR4__(value_186 ^ value_204 ^ value_188 ^ value_108, 31);
    value_145 = __ROR4__(value_142, 27) + (value_140 ^ value_141 ^ value_143) + value_144 + value_138 - 899497514;
    value_146 = __ROR4__(value_140, 2);
    value_224 = value_139;
    value_180 = __ROR4__(value_139 ^ value_222 ^ value_200 ^ value_191, 31);
    value_147 = __ROR4__(value_145, 27) + (value_142 ^ value_143 ^ value_146) + value_180 + value_141 - 899497514;
    value_148 = __ROR4__(value_142, 2);
    value_192 = __ROR4__(value_183 ^ value_130 ^ value_207 ^ value_188, 31);
    value_149 = __ROR4__(value_147, 27) + (value_145 ^ value_146 ^ value_148) + value_192 + value_143 - 899497514;
    value_150 = __ROR4__(value_145, 2);
    value_220 = value_144;
    value_201 = __ROR4__(value_144 ^ value_197 ^ value_216 ^ value_200, 31);
    value_151 = __ROR4__(value_149, 27) + (value_147 ^ value_148 ^ value_150) + value_201 + value_146 - 899497514;
    value_152 = __ROR4__(value_147, 2);
    value_208 = __ROR4__(value_180 ^ value_194 ^ value_210 ^ value_207, 31);
    value_153 = __ROR4__(value_151, 27) + (value_149 ^ value_150 ^ value_152) + value_208 + value_148 - 899497514;
    value_154 = __ROR4__(value_149, 2);
    value_217 = __ROR4__(value_192 ^ value_186 ^ value_213 ^ value_216, 31);
    value_155 = __ROR4__(value_153, 27) + (value_151 ^ value_152 ^ value_154) + value_217 + value_150 - 899497514;
    value_156 = __ROR4__(value_151, 2);
    value_241 = __ROR4__(value_201 ^ value_139 ^ value_204 ^ value_210, 31);
    value_157 = __ROR4__(value_155, 27) + (value_153 ^ value_154 ^ value_156) + value_241 + value_152 - 899497514;
    value_158 = __ROR4__(value_153, 2);
    value_214 = __ROR4__(value_208 ^ value_183 ^ value_222 ^ value_213, 31);
    value_159 = __ROR4__(value_157, 27) + (value_155 ^ value_156 ^ value_158) + value_214 + value_154 - 899497514;
    value_160 = __ROR4__(value_155, 2);
    value_189 = __ROR4__(value_217 ^ value_144 ^ value_130 ^ value_204, 31);
    value_161 = __ROR4__(value_159, 27) + (value_157 ^ value_158 ^ value_160) + value_189 + value_156 - 899497514;
    value_162 = __ROR4__(value_157, 2);
    value_163 = __ROR4__(value_241 ^ value_180 ^ value_197 ^ value_222, 31);
    value_164 = __ROR4__(value_161, 27) + (value_159 ^ value_160 ^ value_162) + value_163 + value_158 - 899497514;
    value_165 = __ROR4__(value_159, 2);
    value_205 = __ROR4__(value_214 ^ value_192 ^ value_194 ^ value_130, 31);
    value_211 = __ROR4__(value_164, 27) + (value_161 ^ value_162 ^ value_165) + value_205 + value_160 - 899497514;
    value_166 = __ROR4__(value_161, 2);
    value_167 = __ROR4__(value_189 ^ value_201 ^ value_186 ^ value_197, 31);
    value_168 = __ROR4__(value_211, 27) + (value_164 ^ value_165 ^ value_166) + value_167 + value_162 - 899497514;
    value_169 = __ROR4__(value_164, 2);
    value_236 = __ROR4__(value_163 ^ value_208 ^ value_224 ^ value_194, 31);
    value_237 = __ROR4__(value_205 ^ value_217 ^ value_183 ^ value_186, 31);
    value_170 = __ROR4__(value_211, 2);
    value_171 = __ROR4__(value_168, 2);
    value_238 = __ROR4__(value_167 ^ value_241 ^ value_220 ^ value_224, 31);
    value_239 = __ROR4__(value_236 ^ value_214 ^ value_183 ^ value_180, 31);
    value_172 = __ROR4__(value_168, 27) + (value_211 ^ value_166 ^ value_169) + value_236 + value_165 - 899497514;
    value_173 = __ROR4__(value_172, 27) + (value_168 ^ value_169 ^ value_170) + value_237 + value_166 - 899497514;
    value_174 = __ROR4__(value_173, 27) + (value_172 ^ value_170 ^ value_171) + value_169 + value_238 - 899497514;
    value_175 = __ROR4__(value_172, 2);
    value_176 = __ROR4__(value_174, 27) + (value_173 ^ value_171 ^ value_175) + value_170 + value_239;
    value_177 = __ROR4__(value_173, 2);
    pointer_2 = pointer_3;
    *pointer_3 = __ROR4__(value_176 - 899497514, 27) + (value_174 ^ value_175 ^ value_177) + value_171 +
                 __ROR4__(value_237 ^ value_189 ^ value_220 ^ value_192, 31) + value_244 - 899497514;
    pointer_2[1] = value_246 + value_176 - 899497514;
    result = (uint32)(value_245 + __ROR4__(value_174, 2));
    pointer_2[2] = result;
    pointer_2[3] = value_242 + value_177;
    pointer_2[4] = value_243 + value_175;
    return result;
}

// Turns a symbol name into its NID and looks it up in the given module handle.
int64 resolve_symbol_by_name(uint32 arg_1, uint32 arg_2, int64 text) {
    uint8 buffer_1[36];

    compute_symbol_nid(text, buffer_1);
    return resolve_nid_in_process(arg_1, arg_2, buffer_1);
}

// ============================================================================
//  Strings And Buffers
// ============================================================================

// Thunk to the case insensitive string compare.
int j_strcasecmp(const char *a, const char *b) {
    return strcasecmp(a, b);
}

// Sort callback comparing two pairs of integers.
int64 compare_int_pairs(uint32 *pointer_1, uint32 *pointer_2) {
    uint32 value_1;
    int64 result;

    if (*pointer_1 != *pointer_2)
        return 2 * (uint32)(*pointer_1 >= *pointer_2) - 1;
    value_1 = pointer_2[1];
    result = 0xFFFFFFFFLL;
    if (pointer_1[1] <= value_1)
        return pointer_1[1] < value_1;
    return result;
}

// Appends bytes to a growing buffer.
int64 append_to_buffer(void *pointer_1, int64 arg_1, int64 arg_2) {
    uint64 value_1;
    int64 result;

    value_1 = *((uint64 *)pointer_1 + 2);
    result = arg_2 + *((uint64 *)pointer_1 + 1);
    if (result > value_1) {
        value_1 = 2 * result + 64;
        result = realloc_thunk(*(uint64 *)pointer_1, value_1);
        if (!result) {
            *((uint64 *)pointer_1 + 2) = 0;
            return result;
        }
        *(uint64 *)pointer_1 = result;
        *((uint64 *)pointer_1 + 2) = value_1;
    }
    if (value_1) {
        result = (int64)memcpy((void *)(*((uint64 *)pointer_1 + 1) + *(uint64 *)pointer_1), (void *)arg_1, arg_2);
        *((uint64 *)pointer_1 + 1) += arg_2;
    }
    return result;
}

// Converts a short UTF-8 text to 16 bit characters.
int64 utf8_to_utf16(void *pointer_1, int64 arg_1) {
    uint32 value_1, value_3;
    uint64 value_2;
    int64 result, value_4, value_6;
    int value_5;
    char value_7;
    char *text_1;

    LOW8(value_1) = *(uint8 *)arg_1;
    if (*(uint8 *)arg_1) {
        value_2 = 0;
        LOW32(result) = 0;
        while (1) {
            LOW16(value_1) = (uint8)value_1;
            if ((value_1 & 0x80u) != 0)
                break;
        LABEL_10:
            *((uint16 *)pointer_1 + value_2) = value_1;
            LOW32(result) = result + 1;
            LOW8(value_1) = AT(uint8, arg_1, 1);
            if ((uint8)value_1) {
                ++arg_1;
                if (value_2++ < 0x1E)
                    continue;
            }
            goto LABEL_16;
        }
        value_3 = 1;
        if ((value_1 & 0xE0) == 0xC0 || (value_3 = 2, (value_1 & 0xF0) == 0xE0)) {
            value_1 = (0x3Fu >> value_3) & (uint8)value_1;
            value_4 = value_3;
            value_5 = value_3 + 1;
            value_6 = arg_1 + value_4;
            text_1 = (char *)(arg_1 + 1);
            while (1) {
                value_7 = *text_1;
                if ((*text_1 & 0xC0) != 0x80)
                    break;
                ++text_1;
                --value_5;
                LOW16(value_1) = ((uint16)value_1 << 6) | value_7 & 0x3F;
                if (value_5 <= 1) {
                    arg_1 = value_6;
                    goto LABEL_10;
                }
            }
        }
        LOW32(result) = value_2;
    } else {
        LOW32(result) = 0;
    }
LABEL_16:
    result = (uint32)result;
    *((uint16 *)pointer_1 + (uint32)result) = 0;
    return result;
}

// Sort callback comparing two strings through pointers.
int64 compare_string_pointers(uint64 *pointer_1, uint64 *pointer_2) {
    return strcmp(*pointer_1, *pointer_2);
}

// Finds a substring ignoring case.
const char *sys_strcasestr(char *s1, char *s2) {
    uint64 value_2, value_3;
    char *value_1;

    value_1 = s1;
    value_2 = strlen(s2);
    if (!*s1)
        return 0;
    value_3 = value_2;
    while (strncasecmp(value_1, s2, value_3)) {
        if (*++value_1 == 0)
            return 0;
    }
    return value_1;
}

// ============================================================================
//  Network Helpers
// ============================================================================

// Opens a local TCP socket that either connects to or binds a port.
int64 open_local_port_socket(int16 _DI, int arg_1) {
    int value_1, value_3, value_5, addr_4, optlen;
    uint32 value_2, value_4;
    int64 addr_8;
    uint16 addr[2];
    uint32 fds[2];
    int optval[7];

    addr[0] = 512;
    *(uint16 *)((char *)&addr + 2) = __builtin_bswap16(_DI);
    addr_4 = 16777343;
    addr_8 = 0;
    value_1 = socket(2, 1, 0);
    optval[0] = 0;
    if (value_1 < 0)
        return (uint32)-1;
    value_2 = value_1;
    if (!arg_1) {
        value_4 = fcntl(value_1, 3, 0);
        fds[0] = value_2;
        fds[1] = 4;
        optlen = 4;
        fcntl(value_2, 4, value_4 | 4);
        if (connect(value_2, addr, 0x10u)) {
            value_5 = *__error();
            optval[0] = value_5;
            if (value_5 == 36) {
                if (poll(fds, 1u, 2000) != 1 || getsockopt(value_2, 0xFFFF, 4103, optval, &optlen)) {
                    optval[0] = 60;
                    goto LABEL_5;
                }
                value_5 = optval[0];
            }
            if (value_5)
                goto LABEL_5;
        }
        fcntl(value_2, 4, value_4);
        return value_2;
    }
    if (bind(value_1, addr, 0x10u)) {
        optval[0] = *__error();
    LABEL_5:
        close(value_2);
        value_3 = optval[0];
        *__error() = value_3;
        return (uint32)-1;
    }
    return value_2;
}

// Resolves a host and service into a list of socket addresses. Careful: this C does not know where the original
// gets rsi from; the ELF uses the exact code.
// clang-format off
// LEOSTRIP: removed (DNS / address lookup).
int64  sys_getaddrinfo(void *pointer_1, int64 arg_1, int64 arg_2, int64 arg_3) {
    return -1;
}
// clang-format on

// Frees a list of resolved addresses.
int64 sys_freeaddrinfo(uint64 *ptr_) {
    int64 result, value_1, value_2;
    uint64 *pointer_1;
    uint64 *pointer_2;

    if (ptr_) {
        pointer_1 = ptr_;
        do {
            value_1 = pointer_1[3];
            pointer_2 = (uint64 *)pointer_1[5];
            if (value_1)
                ((long (*)())free_thunk)(value_1);
            value_2 = pointer_1[4];
            if (value_2)
                ((long (*)())free_thunk)(value_2);
            result = AS(int64, ((int64 (*)())free_thunk)(pointer_1));
            pointer_1 = pointer_2;
        } while (pointer_2);
    }
    return result;
}

// ============================================================================
//  Time
// ============================================================================

// Thunk to the imported local time function.
void *localtime_s(const void *t, void *tm) {
    return localtime_s(t, tm);
}

// Returns the monotonic clock in milliseconds.
int64 get_monotonic_ms(void) {
    int64 tp, tp_8;

    clock_gettime(4, &tp);
    return 1000 * tp + tp_8 / 1000000;
}

// Converts a time into the caller's calendar structure.
int64 sys_gmtime_r(uint64 *pointer_1, int64 arg_1) {
    int64 value_1;

    value_1 = arg_1;
    if ((int)convert_seconds_to_tm((void *)*pointer_1, arg_1) < 0) {
        *__error() = 84;
        return 0;
    } else {
        AT(uint32, arg_1, 32) = 0;
        AT(uint128, arg_1, 40) = 0u;
    }
    return value_1;
}

// Splits seconds since 1970 into calendar fields.
int64 convert_seconds_to_tm(void *pointer_1, int64 arg_1) {
    uint32 value_1, value_5, value_12, value_13;
    int64 value_2, value_3, value_4, value_6, value_8, value_10, value_11, value_14, value_17, value_22, value_24;
    int value_7, value_9, value_15, value_16, value_18, value_19, value_20, value_21, value_23, value_25;

    value_1 = -1;
    if ((char *)pointer_1 - 0xF1427FFE1D7B01LL >= (char *)0xFE1D7B0001E284FFLL) {
        value_2 = (int64)pointer_1 - 951868800;
        value_3 = value_2 / 86400;
        value_4 = value_2 % 86400;
        value_5 = value_4 + 86400;
        value_6 = value_4 >> 31;
        if ((int)value_4 >= 0)
            value_5 = value_4;
        value_7 = value_6 + value_3 + 3;
        value_8 = value_6 + value_3;
        value_9 = value_7 % 7 + 7;
        if (value_7 % 7 >= 0)
            value_9 = value_7 % 7;
        value_10 = value_8 / 146097;
        value_11 = value_8 % 146097;
        value_12 = value_11 + 146097;
        if ((int)value_11 >= 0)
            value_12 = value_11;
        value_13 = 3;
        if (value_12 - 146096 >= 0x8EAC)
            value_13 = value_12 / 0x8EAC;
        value_14 = value_11 >> 31;
        value_15 = -36524 * value_13 + value_12;
        value_16 = 24;
        if ((uint32)(value_15 - 36525) >= 0x5B5)
            value_16 = value_15 / 1461;
        value_17 = value_10 + value_14;
        value_18 = -1461 * value_16 + value_15;
        value_19 = 3;
        if ((uint32)(value_18 - 1460) >= 0x16D)
            value_19 = value_18 / 365;
        value_20 = -365 * value_19 + value_18;
        value_21 = value_20 - 306;
        if (value_20 < 306)
            value_21 = (value_19 == 0 && (value_16 != 0 || value_13 == 0)) + value_20 + 59;
        value_22 = (int)(value_19 + 100 * value_13 + 4 * value_16) + 400 * value_17;
        LOW32(value_17) = 0;
        if (value_20 >= 31) {
            value_23 = 31;
            value_17 = 0;
            do {
                value_20 -= value_23;
                value_23 = runtime_data_3499a70[++value_17];
            } while (value_20 >= value_23);
        }
        value_24 = value_22 - (((uint32)value_17 < 0xA) - 1LL);
        if ((uint64)(value_24 - 2147483548) >= 0xFFFFFFFF00000000LL) {
            value_25 = value_17 - 12;
            if ((uint32)value_17 < 0xA)
                value_25 = value_17;
            AT(uint32, arg_1, 20) = value_24 + 100;
            AT(uint32, arg_1, 16) = value_25 + 2;
            AT(uint32, arg_1, 12) = value_20 + 1;
            AT(uint32, arg_1, 24) = value_9;
            AT(uint32, arg_1, 28) = value_21;
            AT(uint32, arg_1, 8) = value_5 / 0xE10;
            AT(uint32, arg_1, 4) = value_5 / 0x3C - 60 * ((uint32)((143165577 * (value_5 / 0x3CuLL)) >> 32) >> 1);
            *(uint32 *)arg_1 = value_5 % 0x3C;
            return 0;
        }
    }
    return value_1;
}

// Converts a time into a static calendar structure.
void *sys_gmtime(const void *t) {
    void *value_1;

    value_1 = &runtime_data_54b1770;
    if ((int)convert_seconds_to_tm(*(void **)t, &runtime_data_54b1770) < 0) {
        *__error() = 84;
        return 0;
    } else {
        runtime_int_54b1790 = 0;
        runtime_block_54b1798 = 0u;
    }
    return value_1;
}

// ============================================================================
//  Memory Thunks
// ============================================================================

// Thunk to malloc.
void *malloc_thunk(uint64 n) {
    return malloc(n);
}

// Thunk to free.
void free_thunk(void *p) {
    free(p);
}

// Thunk to free.
void drwav_free_thunk(void *p) {
    free_thunk(p);
}

// Thunk to realloc.
void *realloc_thunk(void *p, uint64 n) {
    return realloc(p, n);
}

// Thunk to malloc.
void *malloc_thunk_wav(uint64 n) {
    return malloc_thunk(n);
}

// Thunk to realloc.
void *realloc_thunk_wav(void *p, uint64 n) {
    return realloc_thunk(p, n);
}

// Thunk to malloc.
void *malloc_thunk_flac(uint64 n) {
    return malloc_thunk(n);
}

// Thunk to realloc.
void *realloc_thunk_flac(void *p, uint64 n) {
    return realloc_thunk(p, n);
}

// Thunk to free.
void free_thunk_flac(void *p) {
    free_thunk(p);
}

// ============================================================================
//  Held Objects
// ============================================================================

// Probably: clears a counter in an object.
void reset_wait_count(int64 arg_1) {
    AT(uint32, arg_1, 1176) = 0;
}

// Probably: runs a routine on an embedded object if the counter is zero.
int64 call_object_method_unless_held(int64 arg_1) {
    int64 result;

    if (!AT(uint32, arg_1, 1176))
        return library_171f30(arg_1 + 8, 0, 0);
    return result;
}

// Probably: runs another routine on an embedded object if the counter is zero.
int64 call_second_method_unless_held(int64 arg_1) {
    int64 result;

    if (!AT(uint32, arg_1, 1176))
        return library_1725b0(arg_1 + 8);
    return result;
}

// Probably: raises the counter in an object.
void increment_hold_count(int64 arg_1) {
    ++AT(uint32, arg_1, 1176);
}

// Probably: returns 0 if held and ready, else 35.
int64 check_object_ready(int64 arg_1) {
    int64 result;

    result = 35;
    if (AT(uint32, arg_1, 1176) && AT(uint8, arg_1, 588) && !AT(uint32, arg_1, 328))
        return 0;
    return result;
}

// Probably: returns a 48 byte block of an object if it is valid.
int64 get_object_data_block(void *pointer_1, int64 arg_1) {
    if (arg_1)
        *(uint32 *)arg_1 = 48;
    if (*((uint8 *)pointer_1 + 588) && !*((uint32 *)pointer_1 + 82))
        return (int64)pointer_1 + 8;
    else
        return 0;
}

// ============================================================================
//  Small Helpers
// ============================================================================

// Probably: handler that only stores the low 32 bits of a value into a global. Careful: this C does not know
// where the original gets esp from; the ELF uses the exact code.
void store_return_value_global(int64 arg_1) {

    start_payload(arg_1);
}

// Empty function.
void do_nothing(void) {
    ;
}

// Prints an assertion failure message and aborts.
void __noreturn assert_fail(const char *text, const char *text_2, int arg_1, const char *text_3) {
    if (!text) {
        fprintf(__stderrp, "Assertion failed: (%s), file %s, line %d.\n", text_3, text_2, arg_1);
        abort();
    }
    fprintf(__stderrp, "Assertion failed: (%s), function %s, file %s, line %d.\n", text_3, text, text_2, arg_1);
    abort();
}

// ============================================================================
//  Built Again For Game 1.003.001
// ============================================================================

// Opens a local TCP socket that either connects to or binds a port.
int64 open_local_port_socket_92fb0(int16 _DI, int arg_1) {
    int value_1, value_3, value_5, addr_4, optlen;
    uint32 value_2, value_4;
    int64 addr_8;
    uint16 addr[2];
    uint32 fds[2];
    int optval[7];

    addr[0] = 512;
    *(uint16 *)((char *)&addr + 2) = __builtin_bswap16(_DI);
    addr_4 = 16777343;
    addr_8 = 0;
    value_1 = socket(2, 1, 0);
    optval[0] = 0;
    if (value_1 < 0)
        return (uint32)-1;
    value_2 = value_1;
    if (!arg_1) {
        value_4 = fcntl(value_1, 3, 0);
        fds[0] = value_2;
        fds[1] = 4;
        optlen = 4;
        fcntl(value_2, 4, value_4 | 4);
        if (connect(value_2, addr, 0x10u)) {
            value_5 = *__error();
            optval[0] = value_5;
            if (value_5 == 36) {
                if (poll(fds, 1u, 2000) != 1 || getsockopt(value_2, 0xFFFF, 4103, optval, &optlen)) {
                    optval[0] = 60;
                    goto LABEL_5;
                }
                value_5 = optval[0];
            }
            if (value_5)
                goto LABEL_5;
        }
        fcntl(value_2, 4, value_4);
        return value_2;
    }
    if (bind(value_1, addr, 0x10u)) {
        optval[0] = *__error();
    LABEL_5:
        close(value_2);
        value_3 = optval[0];
        *__error() = value_3;
        return (uint32)-1;
    }
    return value_2;
}

// Thunk to the case insensitive string compare.
int j_strcasecmp_981e0(const char *a, const char *b) {
    return strcasecmp(a, b);
}

// Sort callback comparing two pairs of integers.
int64 compare_int_pairs_a5bc0(uint32 *pointer_1, uint32 *pointer_2) {
    uint32 value_1;
    int64 result;

    if (*pointer_1 != *pointer_2)
        return 2 * (uint32)(*pointer_1 >= *pointer_2) - 1;
    value_1 = pointer_2[1];
    result = 0xFFFFFFFFLL;
    if (pointer_1[1] <= value_1)
        return pointer_1[1] < value_1;
    return result;
}

// Appends bytes to a growing buffer.
int64 append_to_buffer_b8a10(void *pointer_1, int64 arg_1, int64 arg_2) {
    uint64 value_1;
    int64 result;

    value_1 = *((uint64 *)pointer_1 + 2);
    result = arg_2 + *((uint64 *)pointer_1 + 1);
    if (result > value_1) {
        value_1 = 2 * result + 64;
        result = realloc_thunk(*(uint64 *)pointer_1, value_1);
        if (!result) {
            *((uint64 *)pointer_1 + 2) = 0;
            return result;
        }
        *(uint64 *)pointer_1 = result;
        *((uint64 *)pointer_1 + 2) = value_1;
    }
    if (value_1) {
        result = (int64)memcpy((void *)(*((uint64 *)pointer_1 + 1) + *(uint64 *)pointer_1), (void *)arg_1, arg_2);
        *((uint64 *)pointer_1 + 1) += arg_2;
    }
    return result;
}

// Probably: clears a counter in an object.
void reset_wait_count_c8fc0(int64 arg_1) {
    AT(uint32, arg_1, 1176) = 0;
}

// Probably: runs a routine on an embedded object if the counter is zero.
int64 call_object_method_unless_held_c8fd0(int64 arg_1) {
    int64 result;

    if (!AT(uint32, arg_1, 1176))
        return library_171f30(arg_1 + 8, 0, 0);
    return result;
}

// Probably: runs another routine on an embedded object if the counter is zero.
int64 call_second_method_unless_held_c8ff0(int64 arg_1) {
    int64 result;

    if (!AT(uint32, arg_1, 1176))
        return library_1725b0(arg_1 + 8);
    return result;
}

// Probably: raises the counter in an object.
void increment_hold_count_c9010(int64 arg_1) {
    ++AT(uint32, arg_1, 1176);
}

// Probably: returns 0 if held and ready, else 35.
int64 check_object_ready_c9020(int64 arg_1) {
    int64 result;

    result = 35;
    if (AT(uint32, arg_1, 1176) && AT(uint8, arg_1, 588) && !AT(uint32, arg_1, 328))
        return 0;
    return result;
}

// Probably: returns a 48 byte block of an object if it is valid.
int64 get_object_data_block_c9050(void *pointer_1, int64 arg_1) {
    if (arg_1)
        *(uint32 *)arg_1 = 48;
    if (*((uint8 *)pointer_1 + 588) && !*((uint32 *)pointer_1 + 82))
        return (int64)pointer_1 + 8;
    else
        return 0;
}

// Converts a short UTF-8 text to 16 bit characters.
int64 utf8_to_utf16_d2e10(void *pointer_1, int64 arg_1) {
    uint32 value_1, value_3;
    uint64 value_2;
    int64 result, value_4, value_6;
    int value_5;
    char value_7;
    char *text_1;

    LOW8(value_1) = *(uint8 *)arg_1;
    if (*(uint8 *)arg_1) {
        value_2 = 0;
        LOW32(result) = 0;
        while (1) {
            LOW16(value_1) = (uint8)value_1;
            if ((value_1 & 0x80u) != 0)
                break;
        LABEL_10:
            *((uint16 *)pointer_1 + value_2) = value_1;
            LOW32(result) = result + 1;
            LOW8(value_1) = AT(uint8, arg_1, 1);
            if ((uint8)value_1) {
                ++arg_1;
                if (value_2++ < 0x1E)
                    continue;
            }
            goto LABEL_16;
        }
        value_3 = 1;
        if ((value_1 & 0xE0) == 0xC0 || (value_3 = 2, (value_1 & 0xF0) == 0xE0)) {
            value_1 = (0x3Fu >> value_3) & (uint8)value_1;
            value_4 = value_3;
            value_5 = value_3 + 1;
            value_6 = arg_1 + value_4;
            text_1 = (char *)(arg_1 + 1);
            while (1) {
                value_7 = *text_1;
                if ((*text_1 & 0xC0) != 0x80)
                    break;
                ++text_1;
                --value_5;
                LOW16(value_1) = ((uint16)value_1 << 6) | value_7 & 0x3F;
                if (value_5 <= 1) {
                    arg_1 = value_6;
                    goto LABEL_10;
                }
            }
        }
        LOW32(result) = value_2;
    } else {
        LOW32(result) = 0;
    }
LABEL_16:
    result = (uint32)result;
    *((uint16 *)pointer_1 + (uint32)result) = 0;
    return result;
}

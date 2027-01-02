// ============================================================================
//  Mp3
//  Decoding of MP3 (minimp3, CC0).
//
//  In this file:
//    Mp3                                          9
// ============================================================================

#include "functions.h"

// ============================================================================
//  Mp3
// ============================================================================

// Clears the header byte of the MP3 decoder state.
void reset_mp3_decoder(int64 arg_1) {
    AT(uint8, arg_1, 6152) = 0;
}

// minimp3: decodes one MP3 frame into samples.
int64 mp3dec_decode_frame(int64 arg_1, float *pointer_1, uint32 arg_2, int64 arg_3, uint32 *pointer_2) {
    Vec128 vector_1, vector_2, vector_3, vector_46, vector_47, vector_48, vector_49, vector_50, vector_51, vector_52, vector_53, vector_54,
        vector_55, vector_56;
    Vec128 vector_57, vector_58, vector_59, vector_60, vector_61, vector_62, vector_63, vector_64, vector_65, vector_66, vector_67,
        vector_68, vector_69, vector_70;
    Vec128 vector_71, vector_72, vector_73, vector_74, vector_75, vector_76, vector_77, vector_78, vector_79, vector_80, vector_81,
        vector_82, vector_83, vector_84;
    Vec128 vector_85, vector_86, vector_87, vector_88, vector_89, vector_90, vector_91, vector_92, vector_93, vector_94, vector_95,
        vector_96, vector_97, vector_98;
    Vec128 vector_99, vector_100, vector_101, vector_102, vector_103, vector_104, vector_105, vector_106, vector_107, vector_108,
        vector_109, vector_110, vector_111, vector_112;
    Vec128 vector_113, vector_114, vector_115, vector_116, vector_117, vector_118, vector_119, vector_120, vector_121, vector_122,
        vector_123;
    int value_1, value_10, value_11, value_12, value_15, value_16, value_21, value_22, value_23, value_24, value_25, memcmp_2, value_30,
        value_37;
    int value_42, value_50, value_51, value_53, value_55, value_57, value_61, value_62, value_64, value_65, value_66, value_67, value_68,
        value_70;
    int value_72, value_73, value_75, value_76, value_82, value_84, value_85, value_86, value_87, value_88, value_92, value_94, value_98,
        value_99;
    int value_100, value_103, value_105, value_107, value_114, value_120, value_121, value_122, value_128, value_129, value_133, value_134,
        value_135, value_136;
    int value_141, value_142, value_148, value_149, value_150, value_151, value_152, value_158, value_165, value_170, value_172, value_173,
        value_176, value_177;
    int value_188, value_195, value_198, value_199, value_202, value_204, value_206, value_209, value_213, value_214, value_215, value_218,
        value_219, value_220;
    int value_221, value_223, value_224, value_225, value_227, value_228, value_229, value_232, value_233, value_234, value_237, value_240,
        value_242, value_243;
    int value_244, value_245, value_248, value_249, value_251, value_252, value_255, value_261, value_262, value_264, value_265, value_266,
        value_269, value_273;
    int value_274, value_281, value_282, value_283, value_286, value_293, value_297, value_308, value_309, value_311, value_312, value_313,
        value_315, value_319;
    int value_320, value_321, value_323, value_333, value_347, value_351, value_353, value_359, value_366, value_369, value_372, value_374,
        value_375, value_380;
    int value_383, value_386, value_389, value_392, value_393, value_399, value_402, value_403, value_404, value_405, value_409, value_410,
        value_416, value_417;
    int value_418, value_424, value_425, value_426, value_439, value_440, value_442, value_445, value_447, value_450, value_455, value_456,
        value_458, value_465;
    int value_468, value_470, value_473, value_484;
    int64 value_2, value_3, value_27, value_29, value_32, value_38, result, value_56, value_63, value_78, value_93, value_101, value_109,
        value_116;
    int64 value_124, value_137, value_144, value_154, value_160, value_164, value_169, value_174, value_178, value_179, value_180,
        value_181, value_182, value_183;
    int64 value_184, value_185, value_189, i, value_197, value_200, value_205, value_211, value_212, value_222, value_226, value_230,
        value_238, value_239;
    int64 value_253, value_258, value_278, value_290, value_295, value_305, value_314, value_316, value_325, value_330, value_331,
        value_334, value_336, value_338;
    int64 value_339, value_342, value_343, value_348, value_350, value_352, value_355, value_357, value_360, value_364, value_365,
        value_382, value_388, value_394;
    int64 value_396, value_397, value_398, value_406, value_407, value_412, value_420, value_428, value_434, value_435, value_436,
        value_438, value_441, value_443;
    int64 value_446, value_454, value_462, value_466, value_467, value_478, value_481, value_483, value_485, value_486, value_487,
        value_488, value_489, value_490;
    int64 value_492, value_494, value_501, value_502;
    uint32 value_4, value_6, value_7, value_9, value_17, value_18, value_19, value_36, value_43, value_46, value_48, value_49, value_59,
        value_69;
    uint32 value_74, value_77, value_80, value_81, value_83, value_89, value_90, value_96, value_97, value_102, value_106, value_108,
        value_110, value_112;
    uint32 value_113, value_115, value_117, value_119, value_123, value_125, value_127, value_130, value_139, value_140, value_143,
        value_145, value_147, value_153;
    uint32 value_155, value_157, value_159, value_161, value_163, value_167, value_171, value_175, value_190, value_191, value_192,
        value_193, value_194, value_207;
    uint32 value_208, value_241, value_246, value_247, value_250, value_260, value_263, value_268, value_270, value_271, value_280,
        value_285, value_292, value_294;
    uint32 value_296, value_299, value_300, value_301, value_307, value_328, value_354, value_362, value_363, value_367, value_370,
        value_371, value_377, value_381;
    uint32 value_384, value_385, value_390, value_391, value_400, value_408, value_411, value_413, value_415, value_419, value_421,
        value_423, value_427, value_429;
    uint32 value_431, value_448, value_449, value_451, value_452, value_453, value_457, value_459, value_460, value_461, value_463,
        value_469, value_471;
    char value_5, value_20, value_26, value_31, value_34, value_39, value_44, value_45, value_60, value_79, value_91, value_95, value_104,
        value_111;
    char value_118, value_126, value_131, value_132, value_138, value_146, value_156, value_162, value_187, value_201, value_203, value_217,
        value_267, value_322;
    char value_324, value_326, value_327, value_345, value_346, value_356, value_368, value_376, value_378, value_379, value_387, value_395,
        value_401, value_414;
    char value_422, value_430, value_444, value_472, value_474, value_475, value_476, value_477, value_480, value_496, value_497, value_498,
        value_499;
    bool value_8, value_47, value_52, value_168, value_495;
    uint8 value_13, value_14, value_33, value_35, value_40, value_41, value_196, value_235, value_329, value_349, value_479;
    uint64 value_28, value_71, value_210, value_216, value_231, value_254, value_256, value_257, value_272, value_275, value_276, value_277,
        value_284, value_287;
    uint64 value_288, value_289, value_302, value_303, value_304, value_310, value_317, value_318, value_335, value_337, value_340,
        value_341, value_361, value_373;
    uint64 value_433, value_437, value_464, value_482, value_491, value_493;
    int64 value_54, value_58, value_186, value_344, value_358, value_432, value_500, value_503;
    uint16 value_166;
    Vec128 si128, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_12, vector_13, vector_14,
        vector_15, vector_16;
    Vec128 vector_17, vector_18, vector_19, vector_20, vector_21, vector_22, vector_23, vector_24, vector_25, vector_26, vector_27,
        vector_28, vector_29, vector_30;
    Vec128 vector_31, vector_32, vector_33, vector_34, vector_35, vector_36, vector_37, vector_38, vector_39, vector_40, vector_41,
        vector_42, vector_43, vector_44;
    Vec128 vector_45;
    float amount_1, amount_2, amount_3, amount_4, amount_5, amount_6, amount_7, amount_8, amount_9, amount_10, amount_11, amount_12,
        amount_13, amount_14;
    float amount_15, amount_16, amount_17, amount_18, amount_19, amount_20, amount_21, amount_22, amount_23, amount_24;
    int value_236, value_259, value_279, value_291, value_298, value_306, value_332;
    uint64 *pointer_3;
    float *pointer_4;
    float *pointer_5;
    uint8 *pointer_6;
    char *text_1;
    uint8 *pointer_7;
    uint32 *pointer_8;
    uint8 *pointer_9;
    char *text_2;
    char *text_3;
    uint32 *pointer_10;
    int64 *j;
    int64 *pointer_11;
    int64 *pointer_12;
    uint8 *pointer_13;
    uint8 *pointer_14;
    uint8 *pointer_15;
    int64 *pointer_16;
    uint8 *pointer_17;
    int64 *pointer_18;
    uint8 *pointer_19;
    float *pointer_20;
    uint8 *pointer_21;
    char *text_4;
    uint8 *pointer_22;
    uint8 *pointer_23;
    uint8 *pointer_24;
    uint8 *pointer_25;
    uint8 *pointer_26;
    uint8 *pointer_27;
    uint8 *pointer_28;
    uint8 *pointer_29;
    uint32 *pointer_30;
    int64 *pointer_31;
    char *text_5;
    uint32 *pointer_32;
    uint32 *pointer_33;
    uint32 *pointer_34;
    Vec128 *pointer_35;
    uint32 *pointer_36;
    int64 *pointer_37;
    uint8 *pointer_38;
    char *text_6;
    uint8 *pointer_39;
    uint8 *pointer_40;
    uint8 *pointer_41;
    int64 *pointer_42;
    int64 *pointer_43;
    float *pointer_44;
    uint8 *pointer_45;
    uint8 *pointer_46;
    Vec128 *pointer_47;
    uint32 *pointer_48;
    int64 *pointer_49;
    Vec128 buffer_1[178];
    uint32 buffer_2[576];
    uint8 buffer_3[2304];
    float buffer_4[40];
    uint8 buffer_5[8528];
    uint8 buffer_6[12];
    uint8 buffer_7[64];
    uint8 buffer_8[78];
    uint8 *pointer_50;
    uint64 *pointer_51;
    uint32 *pointer_52;
    int64 *pointer_53;
    uint8 *pointer_54;
    float *pointer_55;
    int64 *pointer_56;

    pointer_52 = pointer_2;
    value_488 = arg_3;
    pointer_3 = (uint64 *)arg_2;
    pointer_4 = pointer_1;
    value_501 = arg_1;
    memset();
    if ((int)pointer_3 < 5) {
        memset();
        LOW32(value_2) = (uint32)pointer_3;
        goto LABEL_88;
    }
    if (AT(uint8, value_501, 6152) == 0xFF && *(uint8 *)pointer_1 == 0xFF) {
        value_43 = *((uint8 *)pointer_1 + 1);
        value_44 = ~*((uint8 *)pointer_1 + 1);
        value_45 = *((uint8 *)pointer_1 + 1) & 6;
        if (value_45) {
            if ((*((uint8 *)pointer_1 + 1) & 0xFE) == 226 || (~*((uint8 *)pointer_1 + 1) & 0xF0) == 0) {
                value_46 = *((uint8 *)pointer_1 + 2);
                if ((~*((uint8 *)pointer_4 + 2) & 0xF0) != 0 && (value_46 & 0xC) != 0xC &&
                    (uint8)(value_43 ^ AT(uint8, value_501, 6153)) <= 1u && (((uint8)value_46 ^ AT(uint8, value_501, 6154)) & 0xC) == 0 &&
                    AT(uint8, value_501, 6154) < 0x10u == (uint8)value_46 < 0x10u) {
                    value_47 = (value_44 & 6) == 0;
                    value_48 = 384;
                    if (!value_47)
                        value_48 = 0x480u >> ((value_43 & 0xE) == 2);
                    LOW32(value_2) = 0;
                    value_49 =
                        250 * value_48 * mp3_data_184940[45 * ((value_43 >> 3) & 1) + 15 * (((value_43 >> 1) & 3) - 1) + (value_46 >> 4)] /
                        (*(uint32 *)((char *)mp3_data_184930 + (value_46 & 0xC)) >> ((value_43 & 8) == 0) >> ((value_43 & 0x10) == 0));
                    value_50 = value_49 & 0x7FFFFFC;
                    value_51 = 0;
                    value_52 = value_45 == 6;
                    if (!value_52)
                        value_50 = value_49;
                    if (!value_50)
                        value_50 = AT(uint32, value_501, 6148);
                    LOW8(value_51) = value_52;
                    value_53 = 3 * value_51 + 1;
                    if ((value_46 & 2) == 0)
                        value_53 = 0;
                    value_54 = (uint32)(value_50 + value_53);
                    if ((uint32)value_54 == (uint32)pointer_3) {
                        value_54 = (uint32)pointer_3;
                        goto LABEL_109;
                    }
                    if ((int)value_54 + 4 <= (int)pointer_3 && *((uint8 *)pointer_4 + (int)value_54) == 0xFF) {
                        value_472 = *((uint8 *)pointer_4 + (int)value_54 + 1);
                        if ((value_472 & 6) != 0 &&
                            ((*((uint8 *)pointer_4 + (int)value_54 + 1) & 0xFE) == 226 ||
                             (~*((uint8 *)pointer_4 + (int)value_54 + 1) & 0xF0) == 0) &&
                            (uint8)(value_472 ^ value_43) <= 1u) {
                            value_473 = *((uint8 *)pointer_4 + (int)value_54 + 2);
                            if ((value_473 & 0xFFFFFFF0) != 0xF0 && (value_473 & 0xC) != 0xC) {
                                value_474 = (uint8)value_46 < 0x10u;
                                value_475 = value_473 ^ value_46;
                                value_476 = (uint8)value_473 < 0x10u;
                                if ((value_475 & 0xC) == 0 && value_476 == value_474 && (uint32)value_54) {
                                LABEL_109:
                                    value_56 = (int)value_2;
                                    pointer_7 = (char *)pointer_4 + (int)value_2;
                                    pointer_51 = (uint64 *)(value_501 + 6152);
                                    memcpy_import();
                                    pointer_8 = pointer_52;
                                    *pointer_52 = value_2 + value_54;
                                    pointer_8[1] = value_2;
                                    pointer_8[2] = (pointer_7[3] < 0xC0u) + 1;
                                    pointer_8[3] = *(uint32 *)((char *)mp3_data_184930 + (pointer_7[2] & 0xC)) >>
                                                   ((pointer_7[1] & 8) == 0) >> ((pointer_7[1] & 0x10) == 0);
                                    value_57 = ((uint8)pointer_7[1] >> 1) & 3;
                                    pointer_8[4] = 4 - value_57;
                                    pointer_8[5] = 2 * mp3_data_184940[45 * (((uint8)pointer_7[1] >> 3) & 1) - 15 +
                                                                       15 * (((uint8)pointer_7[1] >> 1) & 3) + ((uint8)pointer_7[2] >> 4)];
                                    if (!value_488) {
                                        result = 384;
                                        if ((~pointer_7[1] & 6) != 0)
                                            return 0x480u >> ((pointer_7[1] & 0xE) == 2);
                                        return result;
                                    }
                                    value_58 = value_54;
                                    pointer_9 = pointer_7 + 4;
                                    value_500 = value_58;
                                    value_503 = (uint32)(8 * value_58 - 32);
                                    value_59 = (uint8)pointer_7[1];
                                    value_60 = ~pointer_7[1];
                                    value_61 = (16 * value_60) & 0x10;
                                    value_502 = (int64)(pointer_7 + 4);
                                    LOW32(pointer_55) = value_59;
                                    if ((uint8)value_57 == 1) {
                                        value_62 = 0;
                                        LOW8(pointer_53) = pointer_7[3];
                                        value_63 = (uint32)((uint8)pointer_53 < 0xC0u) + 1;
                                        value_64 = ((uint8)pointer_7[2] >> 2) & 3;
                                        value_65 = ((value_59 & 0x10) != 0) + ((value_59 >> 3) & 1);
                                        value_66 = (value_64 + 3 * value_65 == 0) + value_64 + 3 * value_65 - 1;
                                        pointer_50 = pointer_7;
                                        if ((value_59 & 8) != 0) {
                                            value_63 = (uint32)(2 * value_63);
                                            if ((value_61 | 9) <= (int)value_503)
                                                value_62 = ((uint8)pointer_9[((uint32)value_61 >> 3) + 1] >> 7) +
                                                           2 * (uint8)pointer_9[(uint32)value_61 >> 3];
                                            value_67 = value_61 + value_63 + 16;
                                            value_68 = 0;
                                            LOW32(value_490) = value_62;
                                            if (value_67 <= (int)value_503)
                                                value_68 = ((pointer_9[(value_61 | 9u) >> 3] & 0x7F) << value_63) |
                                                           ((uint8)pointer_9[((value_61 | 9u) >> 3) + 1] >> (16 - (value_63 | 8)));
                                        } else {
                                            value_67 = value_63 + value_61 + 8;
                                            value_68 = 0;
                                            value_69 = 0;
                                            if (value_67 <= (int)value_503)
                                                value_69 = ((uint8)pointer_9[(uint32)value_61 >> 3] << (((uint8)pointer_53 < 0xC0u) + 1)) |
                                                           ((uint8)pointer_9[((uint32)value_61 >> 3) + 1] >>
                                                            (16 - ((((uint8)pointer_53 < 0xC0u) + 1) | 8)));
                                            LOW32(value_490) = value_69 >> (((uint8)pointer_53 < 0xC0u) + 1);
                                        }
                                        value_491 = value_66;
                                        value_493 = (uint64)&mp3_data_1849a0 + 23 * value_66;
                                        value_492 = 5 * (uint32)((value_59 & 8) == 0) + 4;
                                        LOW8(value_489) = ((uint8)(value_59 & 8) >> 2) + 6;
                                        value_72 = 0;
                                        text_2 = &value_477;
                                        value_73 = value_68;
                                        while (1) {
                                            value_74 = 16 * value_73;
                                            if ((uint8)pointer_53 < 0xC0u)
                                                value_74 = value_68;
                                            value_76 = 0;
                                            if (value_67 + 12 <= (int)value_503) {
                                                value_77 = value_67 & 7;
                                                value_78 = value_67 >> 3;
                                                value_79 = value_77 + 4;
                                                value_80 = ((0xFFu >> (value_67 & 7)) & (uint8)pointer_9[value_78]) << (value_77 + 4);
                                                value_81 = (uint8)pointer_9[value_78 + 1];
                                                if (value_77 < 5) {
                                                    value_79 = value_77 + 12;
                                                } else {
                                                    value_80 |= value_81 << (value_77 - 4);
                                                    value_81 = (uint8)pointer_9[value_78 + 2];
                                                }
                                                value_76 = value_80 | (value_81 >> (16 - value_79));
                                            }
                                            LOW32(pointer_54) = value_76;
                                            *(uint16 *)(text_2 - 23) = value_76;
                                            value_82 = value_67 + 21;
                                            if (value_67 + 21 <= (int)value_503) {
                                                value_75 = value_67 + 12;
                                                value_83 = (((uint8)pointer_9[value_75 >> 3] & (0xFFu >> (value_75 & 7)))
                                                            << ((value_75 & 7) + 1)) |
                                                           ((uint8)pointer_9[(value_75 >> 3) + 1] >> (value_75 & 7 ^ 7));
                                                *(uint16 *)(text_2 - 21) = value_83;
                                                if (value_83 > 0x120)
                                                    goto LABEL_508;
                                            } else {
                                                *(uint16 *)(text_2 - 21) = 0;
                                            }
                                            value_84 = value_67 + 29;
                                            LOW16(value_85) = 0;
                                            LOW8(value_86) = 0;
                                            if (value_84 <= (int)value_503) {
                                                value_87 = value_82 >> 3;
                                                value_88 = value_82 & 7;
                                                value_89 = (uint8)pointer_9[value_87] & (0xFFu >> value_88);
                                                if (value_88) {
                                                    value_90 = value_89 << value_88;
                                                    value_89 = (uint8)pointer_9[value_87 + 1];
                                                    value_91 = ((value_88 - 1) & 0xF8) - value_88;
                                                } else {
                                                    value_91 = -8;
                                                    value_90 = 0;
                                                }
                                                value_86 = value_90 | (value_89 >> (value_91 + 8));
                                            }
                                            *(text_2 - 17) = value_86;
                                            value_92 = value_84 + value_492;
                                            if (value_84 + (int)value_492 <= (int)value_503) {
                                                value_93 = value_84 >> 3;
                                                value_94 = value_84 & 7;
                                                value_95 = value_94 + value_492;
                                                value_96 = (uint8)pointer_9[value_93] & (0xFFu >> value_94);
                                                value_97 = 0;
                                                if ((uint32)(value_94 + value_492) >= 9) {
                                                    value_96 = (uint8)pointer_9[value_93 + 1];
                                                    value_95 -= 8;
                                                    value_97 = ((uint8)pointer_9[value_93] & (0xFFu >> value_94)) << value_95;
                                                }
                                                value_85 = value_97 | (value_96 >> (8 - value_95));
                                            }
                                            *(uint16 *)(text_2 - 19) = value_85;
                                            *(uint64 *)(text_2 - 31) = value_493;
                                            *((uint16 *)text_2 - 7) = 22;
                                            value_98 = value_92 + 1;
                                            if (value_92 < (int)value_503 &&
                                                ((uint8)pointer_9[value_92 >> 3] & (0xFFu >> (value_92 & 7))) >> (value_92 & 7 ^ 7)) {
                                                if (value_92 + 3 > (int)value_503) {
                                                    *(text_2 - 16) = 0;
                                                    goto LABEL_508;
                                                }
                                                value_99 = value_98 >> 3;
                                                value_100 = value_98 & 7;
                                                value_101 = value_99;
                                                value_102 = (uint8)pointer_9[value_99] & (0xFFu >> value_100);
                                                if (value_100 == 7) {
                                                    value_103 = 2 * value_102;
                                                    value_102 = (uint8)pointer_9[value_101 + 1];
                                                    value_104 = 1;
                                                } else {
                                                    value_104 = value_100 + 2;
                                                    value_103 = 0;
                                                }
                                                value_128 = value_103 | (value_102 >> (8 - value_104));
                                                *(text_2 - 16) = value_128;
                                                if (!(uint8)value_128)
                                                    goto LABEL_508;
                                                value_129 = value_92 + 4;
                                                LOW8(value_130) = 0;
                                                if (value_92 + 4 <= (int)value_503)
                                                    value_130 = ((uint8)pointer_9[(value_92 + 3) >> 3] & (0xFFu >> ((value_92 + 3) & 7))) >>
                                                                ((value_92 + 3) & 7 ^ 7);
                                                *(text_2 - 15) = value_130;
                                                *(uint16 *)(text_2 - 9) = -249;
                                                if ((uint8)value_128 == 2) {
                                                    value_131 = 30;
                                                    text_3 = (char *)&mp3_data_184ba0;
                                                    value_132 = value_489;
                                                    if (!(uint8)value_130) {
                                                        *(text_2 - 9) = 8;
                                                        value_131 = 39;
                                                        value_132 = 0;
                                                        text_3 = (char *)&mp3_data_184a60;
                                                    }
                                                    value_74 &= 0xF0Fu;
                                                    *(uint64 *)(text_2 - 31) = &text_3[40 * value_491];
                                                    *(text_2 - 14) = value_132;
                                                    *(text_2 - 13) = value_131;
                                                }
                                                value_133 = value_92 + 14;
                                                LOW8(value_134) = 0;
                                                value_135 = 0;
                                                if (value_92 + 14 <= (int)value_503) {
                                                    value_494 = value_63;
                                                    value_136 = value_129 & 7;
                                                    value_137 = value_129 >> 3;
                                                    value_138 = value_136 + 2;
                                                    value_139 = ((0xFFu >> (value_129 & 7)) & AT(uint8, value_502, value_137))
                                                                << (value_136 + 2);
                                                    value_140 = *(uint8 *)(value_502 + value_137 + 1);
                                                    if (value_136 == 7) {
                                                        value_139 |= 2 * value_140;
                                                        value_140 = *(uint8 *)(value_502 + value_137 + 2);
                                                    } else {
                                                        value_138 = value_136 + 10;
                                                    }
                                                    value_135 = value_139 | (value_140 >> (16 - value_138));
                                                    LOW8(value_59) = (uint8)pointer_55;
                                                    LOW32(value_63) = value_494;
                                                }
                                                value_141 = value_92 + 17;
                                                if (value_92 + 17 <= (int)value_503) {
                                                    value_142 = value_133 >> 3;
                                                    value_143 = value_133 & 7;
                                                    value_144 = value_142;
                                                    value_145 = AT(uint8, value_502, value_142) & (0xFFu >> value_143);
                                                    if (value_143 < 6) {
                                                        value_146 = value_143 + 3;
                                                        value_147 = 0;
                                                    } else {
                                                        value_146 = value_143 - 5;
                                                        value_147 = value_145 << value_146;
                                                        value_145 = *(uint8 *)(value_502 + value_144 + 1);
                                                    }
                                                    value_134 = value_147 | (value_145 >> (8 - value_146));
                                                    LOW8(value_59) = (uint8)pointer_55;
                                                }
                                                *(text_2 - 6) = value_134;
                                                value_148 = value_92 + 20;
                                                LOW8(value_149) = 0;
                                                LOW8(value_150) = 0;
                                                if (value_92 + 20 <= (int)value_503) {
                                                    LOW32(value_494) = value_72;
                                                    value_151 = value_63;
                                                    value_152 = value_141 >> 3;
                                                    value_153 = value_141 & 7;
                                                    value_154 = value_152;
                                                    value_155 = AT(uint8, value_502, value_152) & (0xFFu >> value_153);
                                                    if (value_153 < 6) {
                                                        value_156 = value_153 + 3;
                                                        value_157 = 0;
                                                    } else {
                                                        value_156 = value_153 - 5;
                                                        value_157 = value_155 << value_156;
                                                        value_155 = *(uint8 *)(value_502 + value_154 + 1);
                                                    }
                                                    value_150 = value_157 | (value_155 >> (8 - value_156));
                                                    LOW8(value_59) = (uint8)pointer_55;
                                                    LOW32(value_63) = value_151;
                                                    value_72 = value_494;
                                                }
                                                *(text_2 - 5) = value_150;
                                                value_120 = value_92 + 23;
                                                pointer_9 = (uint8 *)value_502;
                                                if (value_120 <= (int)value_503) {
                                                    value_158 = value_148 >> 3;
                                                    value_159 = value_148 & 7;
                                                    value_160 = value_158;
                                                    value_161 = AT(uint8, value_502, value_158) & (0xFFu >> value_159);
                                                    if (value_159 < 6) {
                                                        value_162 = value_159 + 3;
                                                        value_163 = 0;
                                                    } else {
                                                        value_162 = value_159 - 5;
                                                        value_163 = value_161 << value_162;
                                                        value_161 = *(uint8 *)(value_502 + value_160 + 1);
                                                    }
                                                    value_149 = value_163 | (value_161 >> (8 - value_162));
                                                }
                                                value_106 = 32 * value_135;
                                                *(text_2 - 4) = value_149;
                                            } else {
                                                *((uint16 *)text_2 - 8) = 0;
                                                LOW8(value_105) = 0;
                                                value_106 = 0;
                                                if (value_92 + 16 <= (int)value_503) {
                                                    LOW32(value_494) = value_72;
                                                    value_107 = value_63;
                                                    value_108 = value_98 & 7;
                                                    value_109 = value_98 >> 3;
                                                    value_110 = (0xFFu >> (value_98 & 7)) & (uint8)pointer_9[value_109];
                                                    value_111 = value_108 + 7;
                                                    value_112 = value_110 << (value_108 + 7);
                                                    value_113 = (uint8)pointer_9[value_109 + 1];
                                                    if (value_108 < 2) {
                                                        value_111 = value_108 + 15;
                                                    } else {
                                                        value_112 |= value_113 << (value_108 - 1);
                                                        value_113 = (uint8)pointer_9[value_109 + 2];
                                                    }
                                                    value_106 = value_112 | (value_113 >> (16 - value_111));
                                                    LOW8(value_59) = (uint8)pointer_55;
                                                    LOW32(value_63) = value_107;
                                                    value_72 = value_494;
                                                }
                                                value_114 = value_92 + 20;
                                                if (value_92 + 20 <= (int)value_503) {
                                                    value_115 = value_92 & 7;
                                                    value_116 = (value_92 + 16) >> 3;
                                                    value_117 = (uint8)pointer_9[value_116] & (0xFFu >> value_115);
                                                    if (value_115 < 5) {
                                                        value_118 = value_115 + 4;
                                                        value_119 = 0;
                                                    } else {
                                                        value_118 = value_115 - 4;
                                                        value_119 = value_117 << value_118;
                                                        value_117 = (uint8)pointer_9[value_116 + 1];
                                                    }
                                                    value_105 = value_119 | (value_117 >> (8 - value_118));
                                                }
                                                *(text_2 - 9) = value_105;
                                                value_120 = value_92 + 23;
                                                LOW8(value_121) = 0;
                                                if (value_120 <= (int)value_503) {
                                                    value_122 = value_114 >> 3;
                                                    value_123 = value_114 & 7;
                                                    value_124 = value_122;
                                                    value_125 = (uint8)pointer_9[value_122] & (0xFFu >> value_123);
                                                    if (value_123 < 6) {
                                                        value_126 = value_123 + 3;
                                                        value_127 = 0;
                                                    } else {
                                                        value_126 = value_123 - 5;
                                                        value_127 = value_125 << value_126;
                                                        value_125 = (uint8)pointer_9[value_124 + 1];
                                                    }
                                                    value_121 = value_127 | (value_125 >> (8 - value_126));
                                                }
                                                *(text_2 - 8) = value_121;
                                                *(text_2 - 7) = -1;
                                            }
                                            *(text_2 - 12) = value_106 >> 10;
                                            *(text_2 - 11) = (value_106 >> 5) & 0x1F;
                                            *(text_2 - 10) = value_106 & 0x1F;
                                            if ((value_59 & 8) != 0) {
                                                value_165 = value_120 + 1;
                                                LOW8(value_164) = 0;
                                                if (value_120 < (int)value_503)
                                                    LOW32(value_164) = ((uint8)pointer_9[value_120 >> 3] & (0xFFu >> (value_120 & 7))) >>
                                                                       (value_120 & 7 ^ 7);
                                            } else {
                                                value_164 = (uint16)value_85 >= 0x1F4u;
                                                value_165 = value_120;
                                            }
                                            value_166 = (uint16)pointer_54;
                                            *(text_2 - 3) = value_164;
                                            LOW8(value_164) = 0;
                                            LOW8(value_167) = 0;
                                            if (value_165 < (int)value_503)
                                                value_167 =
                                                    ((uint8)pointer_9[value_165 >> 3] & (0xFFu >> (value_165 & 7))) >> (value_165 & 7 ^ 7);
                                            *(text_2 - 2) = value_167;
                                            value_67 = value_165 + 2;
                                            if ((int)value_503 >= value_165 + 2)
                                                LOW32(value_164) =
                                                    ((uint8)pointer_9[(value_165 + 1) >> 3] & (0xFFu >> ((value_165 + 1) & 7))) >>
                                                    ((value_165 + 1) & 7 ^ 7);
                                            value_72 += value_166;
                                            *(text_2 - 1) = value_164;
                                            *text_2 = (value_74 >> 12) & 0xF;
                                            value_73 = 16 * value_74;
                                            text_2 += 32;
                                            value_68 = value_73;
                                            value_63 = (uint32)(value_63 - 1);
                                            if (!(uint32)value_63) {
                                                value_168 = (int)value_503 < value_67;
                                                value_503 = (uint32)(value_503 - value_67);
                                                if (!value_168 && value_67 + value_72 <= 8 * ((int)value_490 + (int)value_500) - 32) {
                                                    value_169 = value_501;
                                                    value_170 = AT(uint32, value_501, 6144);
                                                    if (value_170 >= (int)value_490)
                                                        value_170 = value_490;
                                                    value_171 = 0;
                                                    value_172 = (int)value_503 / 8;
                                                    value_173 = value_170;
                                                    memcpy_import();
                                                    value_174 = value_169;
                                                    memcpy_import();
                                                    pointer_49 = &buffer_1[0].m128i_i64[1];
                                                    buffer_1[0].m128i_i32[0] = 0;
                                                    value_175 = 8 * (value_173 + value_172);
                                                    buffer_1[0].m128i_i32[1] = value_175;
                                                    value_168 = AT(uint32, value_169, 6144) < (int)value_490;
                                                    value_495 = AT(uint32, value_169, 6144) >= (int)value_490;
                                                    if (value_168) {
                                                    LABEL_617:
                                                        value_469 = value_175 >> 3;
                                                        value_470 = 511;
                                                        if ((int)(value_469 - value_171) < 511)
                                                            value_470 = value_469 - value_171;
                                                        if ((int)(value_469 - value_171) > 0)
                                                            memmove();
                                                        value_468 = value_495;
                                                        AT(uint32, value_174, 6144) = value_470;
                                                    LABEL_622:
                                                        value_471 = 384;
                                                        if ((~AT(uint8, value_174, 6153) & 6) != 0)
                                                            value_471 = 0x480u >> ((AT(uint8, value_174, 6153) & 0xE) == 2);
                                                        return value_468 * value_471;
                                                    }
                                                    value_177 = value_169 + 2304;
                                                    value_483 = value_169 + 2304;
                                                    value_176 = 0;
                                                    LOW8(value_177) = 1;
                                                    pointer_10 = pointer_52;
                                                    while (2) {
                                                        value_484 = value_177;
                                                        memset();
                                                        value_179 = (uint32)pointer_10[2];
                                                        value_482 = 32LL * (int)value_179 * value_176;
                                                        j = &buffer_1[value_482 / 0x10 + 176].m128i_i64[1];
                                                        value_486 = value_179;
                                                        si128 = mm_load_si128((const Vec128 *)&mp3_block_16bdf0);
                                                        vector_4 = mm_load_si128((const Vec128 *)&mp3_block_16c420);
                                                        vector_5 = AS(Vec128, 0);
                                                        vector_6 = mm_load_si128((const Vec128 *)&block_16c3c0);
                                                        vector_7 = mm_load_si128((const Vec128 *)&mp3_block_16b8f0);
                                                        value_180 = block_16c1e0;
                                                        amount_1 = *(float *)&mp3_int_16c544;
                                                        pointer_56 = &buffer_1[value_482 / 0x10 + 176].m128i_i64[1];
                                                        if ((int)value_179 > 0) {
                                                            LOW32(value_181) = buffer_1[0].m128i_i32[0];
                                                            value_182 = 0;
                                                        LABEL_214:
                                                            value_183 = 32 * value_182;
                                                            value_184 = (BYTE1(j[4 * value_182 + 2]) == 0) -
                                                                        ((BYTE2(j[4 * value_182 + 2]) == 0) - 1LL);
                                                            value_185 = LOW16(j[4 * value_182 + 1]);
                                                            value_503 = (int64)&mp3_data_184ce0 + 27 * value_184 + value_184;
                                                            value_186 = BYTE5(j[4 * value_182 + 3]);
                                                            value_47 = (AT(uint8, value_174, 6153) & 8) == 0;
                                                            value_487 = 32 * value_182;
                                                            value_485 = value_182;
                                                            if (value_47) {
                                                                value_187 =
                                                                    (value_182 != 0) & ((uint8)(AT(uint8, value_174, 6155) & 0x10) >> 4);
                                                                value_188 = *(uint16 *)((char *)j + value_183 + 12) >> value_187;
                                                                value_189 = 0;
                                                                if (value_187)
                                                                    value_189 = 12;
                                                                do {
                                                                    value_190 = value_188;
                                                                    value_191 = mp3_data_184d40[value_189 + 3];
                                                                    value_192 = mp3_data_184d40[value_189 + 2];
                                                                    value_193 = mp3_data_184d40[value_189 + 1];
                                                                    value_194 = mp3_data_184d40[value_189];
                                                                    value_189 += 4;
                                                                    value_188 -= value_194 * value_193 * value_191 * value_192;
                                                                } while (value_188 >= 0);
                                                                value_499 = value_190 % value_191;
                                                                value_498 = value_190 / value_191 % value_192;
                                                                value_497 = value_190 / (value_191 * value_192) % value_193;
                                                                value_496 = value_190 / (value_193 * value_191 * value_192) % value_194;
                                                                value_503 += (uint32)value_189 & 0xFFFFFFFC;
                                                                value_195 = -16;
                                                                pointer_11 = &value_478;
                                                                pointer_12 = pointer_56;
                                                                value_183 = value_487;
                                                            } else {
                                                                value_195 = *((uint8 *)j + value_183 + 31);
                                                                value_196 = mp3_data_16b590[*(uint16 *)((char *)j + value_183 + 12)];
                                                                value_496 = value_196 >> 2;
                                                                value_497 = value_196 >> 2;
                                                                value_498 = value_196 & 3;
                                                                value_499 = value_196 & 3;
                                                                pointer_12 = j;
                                                                pointer_11 = &value_478;
                                                            }
                                                            pointer_51 = (uint64 *)((char *)pointer_12 + value_183);
                                                            value_492 = value_185 + (int)value_181;
                                                            pointer_13 = &buffer_5[39 * value_485 + 8448];
                                                            pointer_54 = (char *)pointer_12 + value_183 + 18;
                                                            value_500 = value_186;
                                                            LOW32(value_502) = value_186 + 1;
                                                            for (i = 0; i != 4; ++i) {
                                                                value_197 = AT(uint8, value_503, i);
                                                                if (!AT(uint8, value_503, i))
                                                                    break;
                                                                if ((value_195 & 8) != 0) {
                                                                    memcpy_import();
                                                                } else {
                                                                    value_198 = (uint8) * (&value_496 + i);
                                                                    if (*(&value_496 + i)) {
                                                                        value_199 = ~(-1 << value_198);
                                                                        if (value_195 >= 0)
                                                                            value_199 = -1;
                                                                        value_200 = 0;
                                                                        do {
                                                                            value_204 = buffer_1[0].m128i_i32[0];
                                                                            buffer_1[0].m128i_i32[0] += value_198;
                                                                            value_202 = 0;
                                                                            if (buffer_1[0].m128i_i32[0] <= buffer_1[0].m128i_i32[1]) {
                                                                                value_205 = value_204 >> 3;
                                                                                value_206 = value_204 & 7;
                                                                                value_207 = value_206 + value_198;
                                                                                value_208 = *((uint8 *)pointer_49 + value_205) &
                                                                                            (0xFFu >> value_206);
                                                                                value_209 = 0;
                                                                                if ((uint32)(value_206 + value_198) < 9) {
                                                                                    value_201 = value_206 + value_198;
                                                                                } else {
                                                                                    pointer_14 = (uint8 *)pointer_49 + value_205 + 1;
                                                                                    value_209 = 0;
                                                                                    do {
                                                                                        value_201 = value_207 - 8;
                                                                                        value_209 |= value_208 << (value_207 - 8);
                                                                                        value_208 = *pointer_14++;
                                                                                        value_168 = value_207 <= 0x10;
                                                                                        value_207 -= 8;
                                                                                    } while (!value_168);
                                                                                }
                                                                                value_202 = value_209 | (value_208 >> (8 - value_201));
                                                                            }
                                                                            value_203 = value_202;
                                                                            if (value_202 == value_199)
                                                                                value_203 = -1;
                                                                            pointer_13[value_200] = value_203;
                                                                            *((uint8 *)pointer_11 + value_200++) = value_202;
                                                                        } while (value_200 != value_197);
                                                                        goto LABEL_223;
                                                                    }
                                                                    memset();
                                                                    memset();
                                                                }
                                                                amount_1 = *(float *)&mp3_int_16c544;
                                                                value_180 = block_16c1e0;
                                                                vector_7 = mm_load_si128((const Vec128 *)&mp3_block_16b8f0);
                                                                vector_6 = mm_load_si128((const Vec128 *)&block_16c3c0);
                                                                vector_5 = AS(Vec128, 0);
                                                                vector_4 = mm_load_si128((const Vec128 *)&mp3_block_16c420);
                                                                si128 = mm_load_si128((const Vec128 *)&mp3_block_16bdf0);
                                                            LABEL_223:
                                                                pointer_13 += value_197;
                                                                pointer_11 = (int64 *)((char *)pointer_11 + value_197);
                                                                value_195 *= 2;
                                                            }
                                                            *((uint8 *)pointer_11 + 2) = 0;
                                                            *(uint16 *)pointer_11 = 0;
                                                            pointer_15 = pointer_54;
                                                            value_210 = (uint8)*pointer_54;
                                                            value_211 = value_501;
                                                            if (*pointer_54) {
                                                                pointer_16 = pointer_56;
                                                                value_212 = value_487;
                                                                value_213 = BYTE1(pointer_56[(uint64)value_487 / 8 + 3]) << (2 - value_500);
                                                                value_214 = BYTE2(pointer_56[(uint64)value_487 / 8 + 3]) << (2 - value_500);
                                                                pointer_17 = &buffer_6[(uint8) * (pointer_54 - 1) - 6];
                                                                value_215 = BYTE3(pointer_56[(uint64)value_487 / 8 + 3]) << (2 - value_500);
                                                                value_216 = 0;
                                                                value_217 = value_502;
                                                                do {
                                                                    pointer_17[value_216 - 2] += value_213;
                                                                    pointer_17[value_216 - 1] += value_214;
                                                                    pointer_17[value_216] += value_215;
                                                                    value_216 += 3LL;
                                                                } while (value_216 < value_210);
                                                            } else {
                                                                pointer_16 = pointer_56;
                                                                value_212 = value_487;
                                                                value_217 = value_502;
                                                                if (BYTE4(pointer_56[(uint64)value_487 / 8 + 3])) {
                                                                    *(uint64 *)&buffer_6[3] =
                                                                        mm_add_epi8(mm_loadl_epi64((const Vec128 *)&buffer_6[3]),
                                                                                    (Vec128)mp3_block_16b2d0)
                                                                            .m128i_u64[0];
                                                                    buffer_6[11] += 3;
                                                                    LOW8(amount_12) += 2;
                                                                }
                                                            }
                                                            value_218 = 2 * ((AT(uint8, value_211, 6155) & 0xE0) == 96) -
                                                                        *((uint8 *)pointer_16 + value_212 + 14) + 258;
                                                            amount_2 = *(float *)&mp3_int_16c750;
                                                            do {
                                                                value_219 = 120;
                                                                if (value_218 < 120)
                                                                    value_219 = value_218;
                                                                amount_2 =
                                                                    amount_2 * (float)((float)(0x40000000u >> ((uint32)value_219 >> 2)) *
                                                                                       mp3_data_16b940[value_219 & 3]);
                                                                value_168 = value_218 <= value_219;
                                                                value_218 -= value_219;
                                                            } while (!value_168);
                                                            value_220 = (uint8) * (pointer_15 - 1);
                                                            value_47 = value_220 + (uint32)value_210 == 0;
                                                            value_221 = value_220 + value_210;
                                                            value_181 = value_492;
                                                            if (!value_47) {
                                                                value_222 = 0;
                                                                do {
                                                                    value_223 = (uint8)buffer_6[value_222 - 8] << value_217;
                                                                    amount_3 = amount_2;
                                                                    do {
                                                                        value_224 = 120;
                                                                        if (value_223 < 120)
                                                                            value_224 = value_223;
                                                                        vector_3.m128_i32[1] = 0;
                                                                        vector_3.m128_f32[0] =
                                                                            (float)(0x40000000u >> ((uint32)value_224 >> 2)) *
                                                                            mp3_data_16b940[value_224 & 3];
                                                                        amount_3 = amount_3 * vector_3.m128_f32[0];
                                                                        value_168 = value_223 <= value_224;
                                                                        value_223 -= value_224;
                                                                    } while (!value_168);
                                                                    buffer_4[value_222++] = amount_3;
                                                                } while (value_222 != value_221);
                                                            }
                                                            value_225 = *(uint16 *)((char *)pointer_16 + value_212 + 10);
                                                            value_493 = *pointer_51;
                                                            pointer_18 = pointer_49;
                                                            vector_1 = (Vec128)mm_loadl_epi64(buffer_1);
                                                            vector_8 = mm_srai_epi32(
                                                                mm_add_epi32(mm_srli_epi32(mm_srai_epi32((Vec128)vector_1, 0x1Fu), 0x1Du),
                                                                             (Vec128)vector_1),
                                                                3u);
                                                            value_226 = mm_cvtsi128_si32(vector_8);
                                                            pointer_19 = (uint8 *)pointer_49 + value_226;
                                                            vector_2 = (Vec128)mm_shuffle_epi32(vector_8, 85);
                                                            value_227 = mm_cvtsi128_si32((Vec128)vector_2);
                                                            value_228 = 0;
                                                            value_229 = 0;
                                                            if ((int)value_226 < value_227)
                                                                value_229 = *pointer_19;
                                                            value_230 = value_227;
                                                            value_231 = (uint64)pointer_49 + value_227;
                                                            if ((uint64)(pointer_19 + 1) < value_231)
                                                                value_228 = pointer_19[1];
                                                            value_232 = 0;
                                                            value_233 = 0;
                                                            if ((uint64)(pointer_19 + 2) < value_231)
                                                                value_233 = pointer_19[2];
                                                            if ((uint64)(pointer_19 + 3) < value_231)
                                                                value_232 = pointer_19[3];
                                                            pointer_20 = (float *)&buffer_2[576 * value_485];
                                                            value_234 =
                                                                value_232 | (((value_229 << 16) | (value_228 << 8) | value_233) << 8);
                                                            value_235 = mm_cvtsi128_si32((Vec128)vector_1);
                                                            value_236 = value_234 << (value_235 & 7);
                                                            value_237 = value_235 | 0xFFFFFFF8;
                                                            pointer_21 = pointer_19 + 4;
                                                            vector_1.m128_u64[0] = 0;
                                                            value_481 = value_230;
                                                            if (!value_225) {
                                                                value_225 = 0;
                                                            LABEL_353:
                                                                pointer_55 = buffer_4;
                                                                goto LABEL_354;
                                                            }
                                                            if (value_237 + 8 * (pointer_21 - (uint8 *)pointer_49) - 24 > value_181)
                                                                goto LABEL_353;
                                                            value_502 = (int64)pointer_49 + value_230 - 1;
                                                            pointer_55 = buffer_4;
                                                            value_238 = 0;
                                                            pointer_53 = pointer_49;
                                                        LABEL_269:
                                                            value_239 = *((uint8 *)pointer_51 + value_238 + 19);
                                                            value_490 = value_238;
                                                            value_491 = *((uint8 *)pointer_51 + value_238 + 22);
                                                            text_4 = (char *)&mp3_data_184d60 + 2 * mp3_data_185e70[value_239];
                                                            if ((uint32)value_239 <= 0xF) {
                                                                value_240 = value_225;
                                                                while (1) {
                                                                    value_241 = *(uint8 *)value_493++;
                                                                    value_242 = value_241 >> 1;
                                                                    value_243 = value_242;
                                                                    LOW32(value_494) = value_240;
                                                                    if (value_240 < value_242)
                                                                        value_243 = value_240;
                                                                    vector_1.m128_u64[0] = *(uint32 *)pointer_55++;
                                                                    pointer_22 = pointer_21;
                                                                    while (value_237 + 8 * (pointer_22 - (uint8 *)pointer_18) - 24 <=
                                                                           value_181) {
                                                                        value_244 = *(int16 *)&text_4[2 * ((uint32)value_236 >> 27)];
                                                                        if (value_244 < 0) {
                                                                            value_245 = 5;
                                                                            do {
                                                                                value_236 <<= value_245;
                                                                                value_237 += value_245;
                                                                                value_245 = value_244 & 7;
                                                                                value_244 = *(int16 *)&text_4[2 * (((uint32)value_236 >>
                                                                                                                    -(value_244 & 7)) -
                                                                                                                   (value_244 >> 3))];
                                                                            } while (value_244 < 0);
                                                                        }
                                                                        value_246 = value_236 << SBYTE1(value_244);
                                                                        value_247 = value_237 + ((uint32)value_244 >> 8);
                                                                        value_248 = value_244 & 0xF;
                                                                        *pointer_20 =
                                                                            *(float *)&mp3_data_185eb0[(value_248 |
                                                                                                        (value_246 >> 27) & 0xFFFFFFF0) ^
                                                                                                       0x10] *
                                                                            vector_1.m128_f32[0];
                                                                        value_249 = value_248 != 0;
                                                                        value_250 = value_246 << value_249;
                                                                        value_251 = value_249 + value_247;
                                                                        value_252 = (uint8)value_244 >> 4;
                                                                        vector_2.m128_u64[0] =
                                                                            mp3_data_185eb0[(value_252 | (value_250 >> 27) & 0xFFFFFFF0) ^
                                                                                            0x10];
                                                                        vector_2.m128_f32[0] = vector_2.m128_f32[0] * vector_1.m128_f32[0];
                                                                        value_253 = value_252 != 0;
                                                                        value_236 = value_250 << value_253;
                                                                        pointer_20[1] = vector_2.m128_f32[0];
                                                                        value_237 = value_253 + value_251;
                                                                        if ((uint64)pointer_22 >= value_231 || value_237 < 0) {
                                                                            pointer_21 = pointer_22;
                                                                        } else {
                                                                            value_254 = value_502 - (uint64)pointer_22;
                                                                            value_255 = 7;
                                                                            if ((uint32)value_237 < 7)
                                                                                value_255 = value_237;
                                                                            if (value_254 >= (uint32)(value_237 - value_255 + 7) >> 3)
                                                                                value_254 = (uint32)(value_237 - value_255 + 7) >> 3;
                                                                            if (value_254 < 7) {
                                                                                pointer_21 = pointer_22;
                                                                                do {
                                                                                LABEL_291:
                                                                                    value_259 = value_236;
                                                                                    value_260 = value_237;
                                                                                    value_261 = *pointer_21++ << value_237;
                                                                                    value_236 = value_259 | value_261;
                                                                                    value_237 -= 8;
                                                                                } while (value_260 >= 8 && (uint64)pointer_21 < value_231);
                                                                                goto LABEL_275;
                                                                            }
                                                                            value_256 = value_254 + 1;
                                                                            value_257 = value_256 & 0x3FFFFFF8;
                                                                            pointer_21 = &pointer_22[value_257];
                                                                            vector_9 = mm_cvtsi32_si128(value_237);
                                                                            value_237 -= 8 * value_257;
                                                                            vector_10 = mm_add_epi32(mm_shuffle_epi32(vector_9, 0), si128);
                                                                            vector_11 = mm_cvtsi32_si128(value_236);
                                                                            vector_12 = AS(Vec128, 0);
                                                                            value_258 = 0;
                                                                            do {
                                                                                vector_13 = mm_unpacklo_epi16(
                                                                                    mm_unpacklo_epi8(
                                                                                        mm_cvtsi32_si128(*(uint32 *)&pointer_22[value_258]),
                                                                                        vector_5),
                                                                                    vector_5);
                                                                                vector_14 = mm_unpacklo_epi16(
                                                                                    mm_unpacklo_epi8(
                                                                                        mm_cvtsi32_si128(
                                                                                            *(uint32 *)&pointer_22[value_258 + 4]),
                                                                                        vector_5),
                                                                                    vector_5);
                                                                                vector_15 = mm_cvttps_epi32((Vec128)mm_add_epi32(
                                                                                    mm_slli_epi32(vector_10, 0x17u), vector_6));
                                                                                vector_11 = mm_or_si128(
                                                                                    vector_11,
                                                                                    mm_unpacklo_epi32(
                                                                                        mm_shuffle_epi32(mm_mul_epu32(vector_13, vector_15),
                                                                                                         232),
                                                                                        mm_shuffle_epi32(
                                                                                            mm_mul_epu32(mm_shuffle_epi32(vector_15, 245),
                                                                                                         mm_shuffle_epi32(vector_13, 245)),
                                                                                            232)));
                                                                                vector_16 = mm_cvttps_epi32((Vec128)mm_add_epi32(
                                                                                    mm_slli_epi32(mm_add_epi32(vector_10, vector_4), 0x17u),
                                                                                    vector_6));
                                                                                vector_12 = mm_or_si128(
                                                                                    vector_12,
                                                                                    mm_unpacklo_epi32(
                                                                                        mm_shuffle_epi32(mm_mul_epu32(vector_14, vector_16),
                                                                                                         232),
                                                                                        mm_shuffle_epi32(
                                                                                            mm_mul_epu32(mm_shuffle_epi32(vector_16, 245),
                                                                                                         mm_shuffle_epi32(vector_14, 245)),
                                                                                            232)));
                                                                                value_258 += 8;
                                                                                vector_10 = mm_add_epi32(vector_10, vector_7);
                                                                            } while (value_257 != value_258);
                                                                            vector_17 = mm_or_si128(vector_12, vector_11);
                                                                            vector_3 = (Vec128)mm_or_si128(mm_shuffle_epi32(vector_17, 238),
                                                                                                           vector_17);
                                                                            vector_2 = (Vec128)mm_or_si128(
                                                                                mm_shuffle_epi32((Vec128)vector_3, 85), (Vec128)vector_3);
                                                                            value_236 = mm_cvtsi128_si32((Vec128)vector_2);
                                                                            if (value_256 != value_257)
                                                                                goto LABEL_291;
                                                                        }
                                                                    LABEL_275:
                                                                        pointer_20 += 2;
                                                                        pointer_22 = pointer_21;
                                                                        if (!--value_243)
                                                                            goto LABEL_295;
                                                                    }
                                                                    pointer_21 = pointer_22;
                                                                LABEL_295:
                                                                    value_240 = value_494 - value_242;
                                                                    if ((int)value_494 > value_242) {
                                                                        value_168 = (int)value_491 <= 0;
                                                                        value_491 = (uint32)(value_491 - 1);
                                                                        if (!value_168)
                                                                            continue;
                                                                    }
                                                                LABEL_349:
                                                                    value_225 = value_240;
                                                                    if (value_240 > 0) {
                                                                        value_238 = value_490 + 1;
                                                                        if (value_237 + 8 * (pointer_21 - (uint8 *)pointer_18) - 24 <=
                                                                            value_181)
                                                                            goto LABEL_269;
                                                                    }
                                                                LABEL_354:
                                                                    value_294 = 1 - value_225;
                                                                    pointer_25 = (uint8 *)&mp3_data_16c470;
                                                                    if (!BYTE6(pointer_56[(uint64)value_487 / 8 + 3]))
                                                                        pointer_25 = (uint8 *)&mp3_data_185e50;
                                                                    value_295 = (int64)pointer_18 + value_481 - 1;
                                                                    while (2) {
                                                                        value_296 = pointer_25[(uint32)value_236 >> 28];
                                                                        if ((value_296 & 8) == 0)
                                                                            value_296 = pointer_25[(value_296 >> 3) +
                                                                                                   (uint64)((uint32)(16 * value_236) >>
                                                                                                            -(value_296 & 3))];
                                                                        value_297 = value_296 & 7;
                                                                        value_236 <<= value_297;
                                                                        value_298 = value_237 + value_297;
                                                                        pointer_27 = (uint8 *)value_493;
                                                                        if (value_298 + 8 * (pointer_21 - (uint8 *)pointer_18) - 24 <=
                                                                            value_181) {
                                                                            value_299 = value_294 - 1;
                                                                            if (value_299) {
                                                                                if (value_296 < 0x80)
                                                                                    goto LABEL_364;
                                                                            LABEL_371:
                                                                                vector_2.m128_u64[0] = vector_1.m128_u64[0];
                                                                                if (value_236 < 0)
                                                                                    vector_2.m128_u64[0] = vector_1.m128_u64[0] ^ value_180;
                                                                                *pointer_20 = vector_2.m128_f32[0];
                                                                                value_236 *= 2;
                                                                                ++value_298;
                                                                                if ((value_296 & 0x40) != 0)
                                                                                    goto LABEL_374;
                                                                            LABEL_365:
                                                                                value_294 = value_299 - 1;
                                                                                if (value_294)
                                                                                    goto LABEL_366;
                                                                            LABEL_377:
                                                                                value_301 = *pointer_27;
                                                                                if (value_301 < 2)
                                                                                    break;
                                                                                ++pointer_27;
                                                                                value_294 = value_301 >> 1;
                                                                                vector_1.m128_u64[0] = *(uint32 *)pointer_55++;
                                                                                if ((value_296 & 0x20) != 0)
                                                                                    goto LABEL_379;
                                                                            LABEL_367:
                                                                                if ((value_296 & 0x10) == 0)
                                                                                    goto LABEL_385;
                                                                            LABEL_382:
                                                                                vector_2.m128_u64[0] = vector_1.m128_u64[0];
                                                                                if (value_236 < 0)
                                                                                    vector_2.m128_u64[0] = vector_1.m128_u64[0] ^ value_180;
                                                                                pointer_20[3] = vector_2.m128_f32[0];
                                                                                value_236 *= 2;
                                                                                ++value_298;
                                                                                goto LABEL_385;
                                                                            }
                                                                            value_300 = *(uint8 *)value_493;
                                                                            if (value_300 < 2)
                                                                                break;
                                                                            pointer_27 = (uint8 *)(value_493 + 1);
                                                                            value_299 = value_300 >> 1;
                                                                            vector_1.m128_u64[0] = *(uint32 *)pointer_55++;
                                                                            if (value_296 >= 0x80)
                                                                                goto LABEL_371;
                                                                        LABEL_364:
                                                                            if ((value_296 & 0x40) == 0)
                                                                                goto LABEL_365;
                                                                        LABEL_374:
                                                                            vector_2.m128_u64[0] = vector_1.m128_u64[0];
                                                                            if (value_236 < 0)
                                                                                vector_2.m128_u64[0] = vector_1.m128_u64[0] ^ value_180;
                                                                            pointer_20[1] = vector_2.m128_f32[0];
                                                                            value_236 *= 2;
                                                                            ++value_298;
                                                                            value_294 = value_299 - 1;
                                                                            if (!value_294)
                                                                                goto LABEL_377;
                                                                        LABEL_366:
                                                                            if ((value_296 & 0x20) == 0)
                                                                                goto LABEL_367;
                                                                        LABEL_379:
                                                                            vector_2.m128_u64[0] = vector_1.m128_u64[0];
                                                                            if (value_236 < 0)
                                                                                vector_2.m128_u64[0] = vector_1.m128_u64[0] ^ value_180;
                                                                            pointer_20[2] = vector_2.m128_f32[0];
                                                                            value_236 *= 2;
                                                                            ++value_298;
                                                                            if ((value_296 & 0x10) != 0)
                                                                                goto LABEL_382;
                                                                        LABEL_385:
                                                                            value_493 = (uint64)pointer_27;
                                                                            if (value_298 < 0 || (uint64)pointer_21 >= value_231) {
                                                                                pointer_26 = pointer_21;
                                                                            } else {
                                                                                value_302 = value_295 - (uint64)pointer_21;
                                                                                if (value_295 - (int64)pointer_21 >=
                                                                                    (uint64)((uint32)value_298 >> 3))
                                                                                    value_302 = (uint32)value_298 >> 3;
                                                                                if (value_302 >= 7) {
                                                                                    value_303 = value_302 + 1;
                                                                                    value_304 = value_303 & 0x3FFFFFF8;
                                                                                    pointer_26 = &pointer_21[value_304];
                                                                                    vector_37 = mm_cvtsi32_si128(value_298);
                                                                                    value_298 -= 8 * value_304;
                                                                                    vector_38 =
                                                                                        mm_add_epi32(mm_shuffle_epi32(vector_37, 0), si128);
                                                                                    vector_39 = mm_cvtsi32_si128(value_236);
                                                                                    vector_40 = AS(Vec128, 0);
                                                                                    value_305 = 0;
                                                                                    do {
                                                                                        vector_41 = mm_unpacklo_epi16(
                                                                                            mm_unpacklo_epi8(
                                                                                                mm_cvtsi32_si128(
                                                                                                    *(uint32 *)&pointer_21[value_305]),
                                                                                                vector_5),
                                                                                            vector_5);
                                                                                        vector_42 = mm_unpacklo_epi16(
                                                                                            mm_unpacklo_epi8(
                                                                                                mm_cvtsi32_si128(
                                                                                                    *(uint32 *)&pointer_21[value_305 + 4]),
                                                                                                vector_5),
                                                                                            vector_5);
                                                                                        vector_43 = mm_cvttps_epi32((Vec128)mm_add_epi32(
                                                                                            mm_slli_epi32(vector_38, 0x17u), vector_6));
                                                                                        vector_39 = mm_or_si128(
                                                                                            vector_39,
                                                                                            mm_unpacklo_epi32(
                                                                                                mm_shuffle_epi32(
                                                                                                    mm_mul_epu32(vector_41, vector_43),
                                                                                                    232),
                                                                                                mm_shuffle_epi32(
                                                                                                    mm_mul_epu32(
                                                                                                        mm_shuffle_epi32(vector_43, 245),
                                                                                                        mm_shuffle_epi32(vector_41, 245)),
                                                                                                    232)));
                                                                                        vector_44 = mm_cvttps_epi32((Vec128)mm_add_epi32(
                                                                                            mm_slli_epi32(mm_add_epi32(vector_38, vector_4),
                                                                                                          0x17u),
                                                                                            vector_6));
                                                                                        vector_40 = mm_or_si128(
                                                                                            vector_40,
                                                                                            mm_unpacklo_epi32(
                                                                                                mm_shuffle_epi32(
                                                                                                    mm_mul_epu32(vector_42, vector_44),
                                                                                                    232),
                                                                                                mm_shuffle_epi32(
                                                                                                    mm_mul_epu32(
                                                                                                        mm_shuffle_epi32(vector_44, 245),
                                                                                                        mm_shuffle_epi32(vector_42, 245)),
                                                                                                    232)));
                                                                                        value_305 += 8;
                                                                                        vector_38 = mm_add_epi32(vector_38, vector_7);
                                                                                    } while (value_304 != value_305);
                                                                                    vector_45 = mm_or_si128(vector_40, vector_39);
                                                                                    vector_3 = (Vec128)mm_or_si128(
                                                                                        mm_shuffle_epi32(vector_45, 238), vector_45);
                                                                                    vector_2 = (Vec128)mm_or_si128(
                                                                                        mm_shuffle_epi32((Vec128)vector_3, 85),
                                                                                        (Vec128)vector_3);
                                                                                    value_236 = mm_cvtsi128_si32((Vec128)vector_2);
                                                                                    if (value_303 != value_304)
                                                                                        goto LABEL_394;
                                                                                } else {
                                                                                    pointer_26 = pointer_21;
                                                                                    do {
                                                                                    LABEL_394:
                                                                                        value_306 = value_236;
                                                                                        value_307 = value_298;
                                                                                        value_308 = *pointer_26++ << value_298;
                                                                                        value_236 = value_306 | value_308;
                                                                                        value_298 -= 8;
                                                                                    } while (value_307 >= 8 &&
                                                                                             (uint64)pointer_26 < value_231);
                                                                                }
                                                                            }
                                                                            pointer_20 += 4;
                                                                            pointer_21 = pointer_26;
                                                                            value_237 = value_298;
                                                                            continue;
                                                                        }
                                                                        break;
                                                                    }
                                                                    buffer_1[0].m128i_i32[0] = value_181;
                                                                    value_182 = value_485 + 1;
                                                                    value_174 = value_501;
                                                                    j = pointer_56;
                                                                    if (value_485 + 1 == value_486)
                                                                        goto LABEL_397;
                                                                    goto LABEL_214;
                                                                }
                                                            }
                                                            value_262 = mp3_data_1867a0[value_239];
                                                            LOW32(value_503) = 32 - value_262;
                                                            LOW32(pointer_54) = value_262 + 7;
                                                            value_240 = value_225;
                                                        LABEL_299:
                                                            value_263 = *(uint8 *)value_493++;
                                                            value_264 = value_263 >> 1;
                                                            LOW32(value_489) = value_264;
                                                            LOW32(value_494) = value_240;
                                                            if (value_240 < value_264)
                                                                value_264 = value_240;
                                                            LOW32(value_500) = value_264;
                                                            vector_1.m128_u64[0] = *(uint32 *)pointer_55++;
                                                            pointer_23 = pointer_21;
                                                            while (1) {
                                                                if (value_237 + 8 * (pointer_23 - (uint8 *)pointer_18) - 24 > value_181) {
                                                                    pointer_21 = pointer_23;
                                                                LABEL_347:
                                                                    value_240 = value_494 - value_489;
                                                                    if ((int)value_494 <= (int)value_489)
                                                                        goto LABEL_349;
                                                                    value_168 = (int)value_491 <= 0;
                                                                    value_491 = (uint32)(value_491 - 1);
                                                                    if (value_168)
                                                                        goto LABEL_349;
                                                                    goto LABEL_299;
                                                                }
                                                                value_265 = *(int16 *)&text_4[2 * ((uint32)value_236 >> 27)];
                                                                if (value_265 < 0) {
                                                                    value_266 = 5;
                                                                    do {
                                                                        value_236 <<= value_266;
                                                                        value_237 += value_266;
                                                                        value_266 = value_265 & 7;
                                                                        value_265 =
                                                                            *(int16 *)&text_4[2 * (((uint32)value_236 >> -(value_265 & 7)) -
                                                                                                   (value_265 >> 3))];
                                                                    } while (value_265 < 0);
                                                                }
                                                                value_236 <<= SBYTE1(value_265);
                                                                value_267 = 1;
                                                                value_237 += (uint32)value_265 >> 8;
                                                                do {
                                                                    value_270 = value_265 & 0xF;
                                                                    if (value_270 != 15) {
                                                                        vector_3.m128_u64[0] = mp3_data_185eb0
                                                                            [(value_270 | ((uint32)value_236 >> 27) & 0xFFFFFFF0) ^ 0x10];
                                                                        vector_3.m128_f32[0] = vector_3.m128_f32[0] * vector_1.m128_f32[0];
                                                                        value_268 = value_237;
                                                                        goto LABEL_310;
                                                                    }
                                                                    value_271 = (uint32)value_236 >> value_503;
                                                                    value_236 <<= value_262;
                                                                    value_268 = value_262 + value_237;
                                                                    if (value_262 + value_237 < 0 || (uint64)pointer_23 >= value_231) {
                                                                        pointer_24 = pointer_23;
                                                                    } else {
                                                                        value_272 = value_502 - (uint64)pointer_23;
                                                                        value_273 = (uint32)pointer_54 + value_237;
                                                                        value_274 = 7;
                                                                        if (value_268 < 7)
                                                                            value_274 = value_268;
                                                                        value_275 = (uint32)(value_273 - value_274) >> 3;
                                                                        if (value_272 >= value_275)
                                                                            value_272 = value_275;
                                                                        if (value_272 < 7) {
                                                                            pointer_24 = pointer_23;
                                                                            do {
                                                                            LABEL_324:
                                                                                value_279 = value_236;
                                                                                value_280 = value_268;
                                                                                value_281 = *pointer_24++ << value_268;
                                                                                value_236 = value_279 | value_281;
                                                                                value_268 -= 8;
                                                                            } while (value_280 >= 8 && (uint64)pointer_24 < value_231);
                                                                            goto LABEL_326;
                                                                        }
                                                                        value_276 = value_272 + 1;
                                                                        value_277 = value_276 & 0x3FFFFFF8;
                                                                        pointer_24 = &pointer_23[value_277];
                                                                        vector_18 = mm_cvtsi32_si128(value_268);
                                                                        value_268 -= 8 * value_277;
                                                                        vector_19 = mm_add_epi32(mm_shuffle_epi32(vector_18, 0), si128);
                                                                        vector_20 = mm_cvtsi32_si128(value_236);
                                                                        vector_21 = AS(Vec128, 0);
                                                                        value_278 = 0;
                                                                        do {
                                                                            vector_22 = mm_unpacklo_epi16(
                                                                                mm_unpacklo_epi8(
                                                                                    mm_cvtsi32_si128(*(uint32 *)&pointer_23[value_278]),
                                                                                    vector_5),
                                                                                vector_5);
                                                                            vector_23 = mm_unpacklo_epi16(
                                                                                mm_unpacklo_epi8(
                                                                                    mm_cvtsi32_si128(*(uint32 *)&pointer_23[value_278 + 4]),
                                                                                    vector_5),
                                                                                vector_5);
                                                                            vector_24 = mm_cvttps_epi32((Vec128)mm_add_epi32(
                                                                                mm_slli_epi32(vector_19, 0x17u), vector_6));
                                                                            vector_20 = mm_or_si128(
                                                                                vector_20,
                                                                                mm_unpacklo_epi32(
                                                                                    mm_shuffle_epi32(mm_mul_epu32(vector_22, vector_24),
                                                                                                     232),
                                                                                    mm_shuffle_epi32(
                                                                                        mm_mul_epu32(mm_shuffle_epi32(vector_24, 245),
                                                                                                     mm_shuffle_epi32(vector_22, 245)),
                                                                                        232)));
                                                                            vector_25 = mm_cvttps_epi32((Vec128)mm_add_epi32(
                                                                                mm_slli_epi32(mm_add_epi32(vector_19, vector_4), 0x17u),
                                                                                vector_6));
                                                                            vector_21 = mm_or_si128(
                                                                                vector_21,
                                                                                mm_unpacklo_epi32(
                                                                                    mm_shuffle_epi32(mm_mul_epu32(vector_23, vector_25),
                                                                                                     232),
                                                                                    mm_shuffle_epi32(
                                                                                        mm_mul_epu32(mm_shuffle_epi32(vector_25, 245),
                                                                                                     mm_shuffle_epi32(vector_23, 245)),
                                                                                        232)));
                                                                            value_278 += 8;
                                                                            vector_19 = mm_add_epi32(vector_19, vector_7);
                                                                        } while (value_277 != value_278);
                                                                        vector_26 = mm_or_si128(vector_21, vector_20);
                                                                        vector_27 =
                                                                            mm_or_si128(mm_shuffle_epi32(vector_26, 238), vector_26);
                                                                        value_236 = mm_cvtsi128_si32(
                                                                            mm_or_si128(mm_shuffle_epi32(vector_27, 85), vector_27));
                                                                        if (value_276 != value_277)
                                                                            goto LABEL_324;
                                                                    }
                                                                LABEL_326:
                                                                    value_270 = value_271 + 15;
                                                                    if ((int)(value_271 + 15) > 128) {
                                                                        value_282 = 8 * value_270;
                                                                        if (value_270 >= 0x400)
                                                                            value_282 = value_271 + 15;
                                                                        value_283 = (2 * (uint8)value_282) & 0x40;
                                                                        amount_4 = (float)((value_282 & 0x3F) - value_283) /
                                                                                   (float)(value_283 + (value_282 & 0x7FFFFFC0));
                                                                        vector_2.m128_i32[1] = 0;
                                                                        vector_2.m128_f32[0] =
                                                                            (float)((float)((float)((float)((float)(amount_4 * amount_1) +
                                                                                                            *(float *)&mp3_int_16c704) *
                                                                                                    amount_4) +
                                                                                            *(float *)&int_16c594) *
                                                                                    *(float *)&mp3_data_185eb0
                                                                                        [((uint32)(value_282 + value_283) >> 6) + 16]) *
                                                                            mp3_data_16d1e0[value_270 < 0x400];
                                                                    } else {
                                                                        vector_2.m128_u64[0] = mp3_data_185eb0[value_271 + 31];
                                                                    }
                                                                    vector_3.m128_i32[1] = 0;
                                                                    vector_2.m128_f32[0] = vector_2.m128_f32[0] * vector_1.m128_f32[0];
                                                                    vector_3.m128_f32[0] =
                                                                        (float)((value_236 >> 31) | 1) * vector_2.m128_f32[0];
                                                                    pointer_23 = pointer_24;
                                                                LABEL_310:
                                                                    *pointer_20 = vector_3.m128_f32[0];
                                                                    value_269 = value_270 != 0;
                                                                    value_236 <<= value_269;
                                                                    value_237 = value_268 + value_269;
                                                                    ++pointer_20;
                                                                    value_265 = (uint32)value_265 >> 4;
                                                                    value_47 = (value_267 & 1) == 0;
                                                                    value_267 = 0;
                                                                } while (!value_47);
                                                                if (value_237 < 0 || (uint64)pointer_23 >= value_231) {
                                                                    pointer_21 = pointer_23;
                                                                    value_181 = value_492;
                                                                    pointer_18 = pointer_53;
                                                                } else {
                                                                    value_284 = value_502 - (uint64)pointer_23;
                                                                    value_285 = value_268 - ((value_270 == 0) - 1);
                                                                    value_286 = 7;
                                                                    if ((uint32)value_237 < 7)
                                                                        value_286 = value_237;
                                                                    value_287 = (value_285 - value_286 + 7) >> 3;
                                                                    if (value_284 >= value_287)
                                                                        value_284 = value_287;
                                                                    if (value_284 >= 7) {
                                                                        value_288 = value_284 + 1;
                                                                        value_289 = value_288 & 0x3FFFFFF8;
                                                                        pointer_21 = &pointer_23[value_289];
                                                                        vector_28 = mm_cvtsi32_si128(value_237);
                                                                        value_237 -= 8 * value_289;
                                                                        vector_29 = mm_add_epi32(mm_shuffle_epi32(vector_28, 0), si128);
                                                                        vector_30 = mm_cvtsi32_si128(value_236);
                                                                        vector_31 = AS(Vec128, 0);
                                                                        value_290 = 0;
                                                                        value_181 = value_492;
                                                                        pointer_18 = pointer_53;
                                                                        do {
                                                                            vector_32 = mm_unpacklo_epi16(
                                                                                mm_unpacklo_epi8(
                                                                                    mm_cvtsi32_si128(*(uint32 *)&pointer_23[value_290]),
                                                                                    vector_5),
                                                                                vector_5);
                                                                            vector_33 = mm_unpacklo_epi16(
                                                                                mm_unpacklo_epi8(
                                                                                    mm_cvtsi32_si128(*(uint32 *)&pointer_23[value_290 + 4]),
                                                                                    vector_5),
                                                                                vector_5);
                                                                            vector_34 = mm_cvttps_epi32((Vec128)mm_add_epi32(
                                                                                mm_slli_epi32(vector_29, 0x17u), vector_6));
                                                                            vector_30 = mm_or_si128(
                                                                                vector_30,
                                                                                mm_unpacklo_epi32(
                                                                                    mm_shuffle_epi32(mm_mul_epu32(vector_32, vector_34),
                                                                                                     232),
                                                                                    mm_shuffle_epi32(
                                                                                        mm_mul_epu32(mm_shuffle_epi32(vector_34, 245),
                                                                                                     mm_shuffle_epi32(vector_32, 245)),
                                                                                        232)));
                                                                            vector_35 = mm_cvttps_epi32((Vec128)mm_add_epi32(
                                                                                mm_slli_epi32(mm_add_epi32(vector_29, vector_4), 0x17u),
                                                                                vector_6));
                                                                            vector_31 = mm_or_si128(
                                                                                vector_31,
                                                                                mm_unpacklo_epi32(
                                                                                    mm_shuffle_epi32(mm_mul_epu32(vector_33, vector_35),
                                                                                                     232),
                                                                                    mm_shuffle_epi32(
                                                                                        mm_mul_epu32(mm_shuffle_epi32(vector_35, 245),
                                                                                                     mm_shuffle_epi32(vector_33, 245)),
                                                                                        232)));
                                                                            value_290 += 8;
                                                                            vector_29 = mm_add_epi32(vector_29, vector_7);
                                                                        } while (value_289 != value_290);
                                                                        vector_36 = mm_or_si128(vector_31, vector_30);
                                                                        vector_3 = (Vec128)mm_or_si128(mm_shuffle_epi32(vector_36, 238),
                                                                                                       vector_36);
                                                                        vector_2 = (Vec128)mm_or_si128(
                                                                            mm_shuffle_epi32((Vec128)vector_3, 85), (Vec128)vector_3);
                                                                        value_236 = mm_cvtsi128_si32((Vec128)vector_2);
                                                                        if (value_288 != value_289)
                                                                            goto LABEL_343;
                                                                    } else {
                                                                        pointer_21 = pointer_23;
                                                                        value_181 = value_492;
                                                                        pointer_18 = pointer_53;
                                                                        do {
                                                                        LABEL_343:
                                                                            value_291 = value_236;
                                                                            value_292 = value_237;
                                                                            value_293 = *pointer_21++ << value_237;
                                                                            value_236 = value_291 | value_293;
                                                                            value_237 -= 8;
                                                                        } while (value_292 >= 8 && (uint64)pointer_21 < value_231);
                                                                    }
                                                                }
                                                                pointer_23 = pointer_21;
                                                                LOW32(value_500) = value_500 - 1;
                                                                if (!(uint32)value_500)
                                                                    goto LABEL_347;
                                                            }
                                                        }
                                                    LABEL_397:
                                                        value_309 = AT(uint8, value_174, 6155);
                                                        if ((value_309 & 0x10) == 0) {
                                                            if ((value_309 & 0xFFFFFFE0) == 0x60) {
                                                                value_310 = -4;
                                                                do {
                                                                    vector_46 = *(Vec128 *)&buffer_3[4 * value_310 + 16];
                                                                    vector_47 = *(Vec128 *)&buffer_2[value_310 + 4];
                                                                    vector_48 = *(Vec128 *)&buffer_2[value_310 + 8];
                                                                    *(Vec128 *)&buffer_2[value_310 + 4] = mm_add_ps(vector_47, vector_46);
                                                                    *(Vec128 *)&buffer_3[4 * value_310 + 16] =
                                                                        mm_sub_ps(vector_47, vector_46);
                                                                    vector_1 = *(Vec128 *)&buffer_3[4 * value_310 + 32];
                                                                    vector_2 = mm_add_ps(vector_48, vector_1);
                                                                    *(Vec128 *)&buffer_2[value_310 + 8] = vector_2;
                                                                    vector_3 = mm_sub_ps(vector_48, vector_1);
                                                                    *(Vec128 *)&buffer_3[4 * value_310 + 32] = vector_3;
                                                                    value_310 += 8LL;
                                                                } while (value_310 < 0x239);
                                                            }
                                                            goto LABEL_468;
                                                        }
                                                        value_311 = buffer_1[value_482 / 0x10 + 177].m128i_u8[9];
                                                        value_312 = buffer_1[value_482 / 0x10 + 177].m128i_u8[10];
                                                        value_313 = 0;
                                                        value_314 = *j;
                                                        *(uint32 *)buffer_6 = -1;
                                                        value_478 = -1;
                                                        value_315 = value_311 + value_312;
                                                        vector_2.m128_u64[0] = 0;
                                                        if (value_311 + value_312) {
                                                            value_316 = 0;
                                                            pointer_28 = buffer_3;
                                                            do {
                                                                value_317 = AT(uint8, value_314, value_316);
                                                                if (AT(uint8, value_314, value_316)) {
                                                                    value_318 = 0;
                                                                    while (1) {
                                                                        vector_1.m128_u64[0] = *(uint32 *)&pointer_28[4 * value_318];
                                                                        if (vector_1.m128_f32[0] != 0.0)
                                                                            break;
                                                                        vector_1.m128_u64[0] = *(uint32 *)&pointer_28[4 * value_318 + 4];
                                                                        if (vector_1.m128_f32[0] != 0.0)
                                                                            break;
                                                                        value_318 += 2LL;
                                                                        if (value_318 >= value_317)
                                                                            goto LABEL_413;
                                                                    }
                                                                    *(uint32 *)&buffer_6[4 * ((uint32)value_316 % 3) - 8] = value_316;
                                                                LABEL_413:
                                                                    value_174 = value_501;
                                                                } else {
                                                                    value_317 = 0;
                                                                }
                                                                pointer_28 += 4 * value_317;
                                                                ++value_316;
                                                            } while (value_316 != value_315);
                                                        }
                                                        if ((uint8)value_311) {
                                                            value_319 = HIGH32(value_478);
                                                            if ((int)value_478 > HIGH_INT32(value_478))
                                                                value_319 = value_478;
                                                            if (value_319 <= *(int *)buffer_6)
                                                                value_319 = *(uint32 *)buffer_6;
                                                            *(uint32 *)buffer_6 = value_319;
                                                            HIGH32(value_478) = value_319;
                                                            LOW32(value_478) = value_319;
                                                        }
                                                        LOW8(value_313) = value_312 != 0;
                                                        value_320 = 2 * value_313 + 1;
                                                        value_321 = value_315 - value_320;
                                                        if ((int)value_478 >= value_321 - value_320)
                                                            value_322 = ((char)(16 * AT(uint8, value_174, 6153)) >> 7) & 3;
                                                        else
                                                            value_322 = buffer_5[value_321 - value_320 + 8487];
                                                        j = pointer_56;
                                                        buffer_5[value_321 + 8487] = value_322;
                                                        if ((uint8)value_312) {
                                                            value_323 = value_321 + 1 - value_320;
                                                            if (HIGH_INT32(value_478) >= value_323)
                                                                value_324 = ((char)(16 * AT(uint8, value_174, 6153)) >> 7) & 3;
                                                            else
                                                                value_324 = buffer_5[value_323 + 8487];
                                                            buffer_5[value_321 + 8488] = value_324;
                                                            value_325 = value_321 + 2LL;
                                                            if (*(int *)buffer_6 >= (int)value_325 - value_320)
                                                                value_326 = ((char)(16 * AT(uint8, value_174, 6153)) >> 7) & 3;
                                                            else
                                                                value_326 = buffer_5[(int)value_325 - value_320 + 8487];
                                                            buffer_5[value_325 + 8487] = value_326;
                                                        }
                                                        pointer_29 = (uint8 *)*j;
                                                        value_327 = AT(uint8, value_174, 6153);
                                                        value_328 = 7;
                                                        if ((value_327 & 8) == 0)
                                                            value_328 = 64;
                                                        value_329 = *pointer_29;
                                                        if (!*pointer_29) {
                                                        LABEL_468:
                                                            if ((int)value_486 > 0) {
                                                                value_344 = 0;
                                                                do {
                                                                    pointer_31 = j;
                                                                    value_345 = *((uint8 *)j + 16);
                                                                    value_346 = ((AT(uint8, value_174, 6154) >> 2) & 3) +
                                                                                    3 * (((AT(uint8, value_174, 6153) & 0x10) != 0) +
                                                                                         ((AT(uint8, value_174, 6153) >> 3) & 1)) ==
                                                                                2;
                                                                    value_347 = (2 * (value_345 != 0)) << value_346;
                                                                    value_47 = *((uint8 *)pointer_31 + 18) == 0;
                                                                    pointer_56 = pointer_31;
                                                                    if (value_47) {
                                                                        pointer_34 = &buffer_2[576 * value_344];
                                                                        value_353 = 31;
                                                                    } else {
                                                                        value_503 = (2 * (uint32)(value_345 != 0)) << value_346;
                                                                        text_5 = (char *)&(&pointer_49)[288 * value_344 + 370] +
                                                                                 (uint32)(72 * value_347);
                                                                        value_348 = *((uint8 *)pointer_31 + 17);
                                                                        value_349 = *(uint8 *)(*pointer_31 + value_348);
                                                                        if (value_349) {
                                                                            value_350 = value_348 + *pointer_31;
                                                                            pointer_32 = buffer_5;
                                                                            pointer_33 = text_5;
                                                                            do {
                                                                                if (value_349 != 1) {
                                                                                    value_351 = value_349 & 0xFE;
                                                                                    do {
                                                                                        *pointer_32 = *pointer_33;
                                                                                        pointer_32[1] = pointer_33[value_349];
                                                                                        pointer_32[2] = pointer_33[2 * value_349];
                                                                                        pointer_32[3] = pointer_33[1];
                                                                                        pointer_32[4] = pointer_33[value_349 + 1];
                                                                                        vector_1.m128_u64[0] =
                                                                                            (uint32)pointer_33[2 * value_349 + 1];
                                                                                        pointer_32[5] = vector_1.m128_i32[0];
                                                                                        pointer_32 += 6;
                                                                                        pointer_33 += 2;
                                                                                        value_351 -= 2;
                                                                                    } while (value_351);
                                                                                }
                                                                                value_352 = 2 * (uint32)value_349;
                                                                                if ((value_349 & 1) != 0) {
                                                                                    *pointer_32 = *pointer_33;
                                                                                    pointer_32[1] = pointer_33[value_349];
                                                                                    vector_1.m128_u64[0] = (uint32)pointer_33[value_352];
                                                                                    pointer_32[2] = vector_1.m128_i32[0];
                                                                                    pointer_32 += 3;
                                                                                    ++pointer_33;
                                                                                }
                                                                                pointer_33 += value_352;
                                                                                value_349 = AT(uint8, value_350, 3);
                                                                                value_350 += 3;
                                                                            } while (value_349);
                                                                        }
                                                                        pointer_34 = &buffer_2[576 * value_344];
                                                                        memcpy_import();
                                                                        if (!value_345) {
                                                                            value_355 = value_501 + 1152 * value_344;
                                                                            value_356 = *((uint8 *)pointer_56 + 15);
                                                                            value_347 = value_503;
                                                                            goto LABEL_489;
                                                                        }
                                                                        value_347 = value_503;
                                                                        value_353 = value_503 - 1;
                                                                    }
                                                                    vector_58 = (Vec128)mp3_block_16b6e0;
                                                                    vector_59 = (Vec128)mp3_block_16b780;
                                                                    vector_60 = (Vec128)mp3_block_16bbf0;
                                                                    vector_61 = (Vec128)mp3_block_16b790;
                                                                    pointer_35 = (Vec128 *)(pointer_34 + 22);
                                                                    value_354 = value_353 + 1;
                                                                    do {
                                                                        vector_62 = pointer_35[-3];
                                                                        vector_63 = pointer_35[-1];
                                                                        vector_64 = *pointer_35;
                                                                        vector_65 = mm_shuffle_ps(pointer_35[-2], pointer_35[-2], 27);
                                                                        pointer_35[-1] = mm_sub_ps(mm_mul_ps(vector_63, vector_58),
                                                                                                   mm_mul_ps(vector_65, vector_59));
                                                                        vector_66 = mm_add_ps(mm_mul_ps(vector_65, vector_58),
                                                                                              mm_mul_ps(vector_63, vector_59));
                                                                        pointer_35[-2] = mm_shuffle_ps(vector_66, vector_66, 27);
                                                                        vector_67 = mm_shuffle_ps(vector_62, vector_62, 27);
                                                                        vector_3 = mm_sub_ps(mm_mul_ps(vector_64, vector_60),
                                                                                             mm_mul_ps(vector_67, vector_61));
                                                                        *pointer_35 = vector_3;
                                                                        vector_2 = mm_mul_ps(vector_64, vector_61);
                                                                        vector_68 = mm_add_ps(mm_mul_ps(vector_67, vector_60), vector_2);
                                                                        vector_1 = mm_shuffle_ps(vector_68, vector_68, 27);
                                                                        pointer_35[-3] = vector_1;
                                                                        pointer_35 = (Vec128 *)((char *)pointer_35 + 72);
                                                                        --value_354;
                                                                    } while (value_354 > 1);
                                                                    value_355 = value_501 + 1152 * value_344;
                                                                    value_356 = *((uint8 *)pointer_56 + 15);
                                                                    if (value_345) {
                                                                        value_503 = (int64) & (&pointer_49)[288 * value_344];
                                                                        value_357 = value_501 + 1152 * value_344;
                                                                        value_358 = value_344;
                                                                        value_359 = value_347;
                                                                        *(double *)vector_1.m128_u64 = L3_imdct36(
                                                                            (int64)pointer_34, value_357, (int64)&mp3_data_186140,
                                                                            value_347, *(double *)vector_1.m128_u64,
                                                                            *(double *)vector_2.m128_u64, *(double *)vector_3.m128_u64);
                                                                        value_347 = value_359;
                                                                        value_344 = value_358;
                                                                        value_360 = (uint32)(72 * value_347) + value_503 + 2960;
                                                                        value_355 += (uint32)(36 * value_347);
                                                                        if (value_356 == 2)
                                                                            goto LABEL_490;
                                                                        goto LABEL_487;
                                                                    }
                                                                LABEL_489:
                                                                    value_360 = (int64)pointer_34;
                                                                    if (value_356 == 2) {
                                                                    LABEL_490:
                                                                        value_503 = value_344;
                                                                        value_362 = 33 - value_347;
                                                                        do {
                                                                            memcpy_import();
                                                                            memcpy_import();
                                                                            vector_69 = (Vec128)LOW32(amount_13);
                                                                            vector_70 = (Vec128)LOW32(amount_13);
                                                                            vector_71 = (Vec128)LOW32(amount_19);
                                                                            vector_72 = (Vec128)LOW32(amount_19);
                                                                            vector_72.m128_f32[0] = amount_19 + amount_16;
                                                                            amount_6 = *(float *)&mp3_int_16c56c;
                                                                            vector_70.m128_f32[0] =
                                                                                (float)(amount_13 + *(float *)&buffer_6[4]) *
                                                                                *(float *)&mp3_int_16c56c;
                                                                            vector_73 = mm_xor_ps(vector_72, (Vec128)block_16c1e0);
                                                                            amount_7 = *(float *)&int_16c700;
                                                                            vector_69.m128_f32[0] = amount_13 - *(float *)&buffer_6[4];
                                                                            vector_71.m128_f32[0] =
                                                                                (float)(amount_19 - amount_16) * *(float *)&mp3_int_16c56c;
                                                                            vector_73.m128_f32[0] =
                                                                                (float)(vector_73.m128_f32[0] * *(float *)&int_16c700) -
                                                                                *(float *)&value_478;
                                                                            vector_74 = (Vec128)LOW32(amount_22);
                                                                            vector_75 =
                                                                                mm_unpacklo_ps((Vec128)(uint32)value_478, vector_70);
                                                                            vector_74.m128_f32[0] =
                                                                                amount_22 -
                                                                                (float)((float)(amount_13 - *(float *)&buffer_6[4]) *
                                                                                        *(float *)&int_16c700);
                                                                            vector_76 = mm_unpacklo_ps((Vec128)LOW32(amount_22), vector_74);
                                                                            vector_74.m128_f32[0] =
                                                                                vector_74.m128_f32[0] - vector_71.m128_f32[0];
                                                                            vector_70.m128_f32[0] =
                                                                                vector_70.m128_f32[0] + vector_73.m128_f32[0];
                                                                            vector_77 =
                                                                                mm_sub_ps(mm_unpacklo_ps(vector_72, vector_73), vector_75);
                                                                            amount_8 = *(float *)&mp3_int_16c724;
                                                                            amount_9 = vector_74.m128_f32[0] * *(float *)&mp3_int_16c724;
                                                                            vector_78 =
                                                                                mm_add_ps(mm_unpacklo_ps(vector_69, vector_71), vector_76);
                                                                            vector_79 = (Vec128)AT(uint64, value_355, 24);
                                                                            vector_75.m128_f32[0] =
                                                                                (float)(vector_70.m128_f32[0] * *(float *)&mp3_int_16c948) +
                                                                                (float)(mm_shuffle_ps(vector_78, vector_78, 85)
                                                                                            .m128_f32[0] *
                                                                                        *(float *)&mp3_int_16ca50);
                                                                            vector_80 = mm_add_ps(
                                                                                mm_mul_ps(mm_shuffle_ps(mm_movelh_ps(vector_70, vector_77),
                                                                                                        vector_77, 226),
                                                                                          (Vec128)mp3_block_16b640),
                                                                                mm_mul_ps(vector_78, (Vec128)mp3_block_16b170));
                                                                            AT(uint32, value_355, 24) = vector_75.m128_i32[0];
                                                                            vector_81 = (Vec128)AT(uint32, value_355, 32);
                                                                            vector_82 = mm_shuffle_ps(vector_77, vector_77, 85);
                                                                            amount_10 = *(float *)&mp3_int_16c754;
                                                                            vector_82.m128_f32[0] =
                                                                                (float)(vector_82.m128_f32[0] * *(float *)&mp3_int_16c754) +
                                                                                amount_9;
                                                                            vector_83 =
                                                                                mm_mul_ps(mm_shuffle_ps(mm_movelh_ps(vector_74, vector_78),
                                                                                                        vector_78, 226),
                                                                                          (Vec128)mp3_block_16c230);
                                                                            vector_84 = mm_mul_ps(vector_77, (Vec128)mp3_block_16bc70);
                                                                            mm_storel_ps(
                                                                                (double *)(value_360 + 40),
                                                                                mm_add_ps(
                                                                                    mm_mul_ps(mm_shuffle_ps(vector_79, vector_79, 225),
                                                                                              (Vec128)mp3_block_16bcf0),
                                                                                    mm_mul_ps(vector_80, (Vec128)mp3_block_16bc70)));
                                                                            vector_85 = mm_add_ps(vector_84, vector_83);
                                                                            mm_storel_ps((double *)(value_355 + 28), vector_85);
                                                                            AT(Vec128, value_360, 24) =
                                                                                mm_add_ps(mm_mul_ps(mm_shuffle_ps(vector_79, vector_81, 4),
                                                                                                    (Vec128)mp3_block_16b360),
                                                                                          mm_mul_ps(mm_shuffle_ps(vector_80, vector_82, 1),
                                                                                                    (Vec128)mp3_block_16c340));
                                                                            vector_86 = (Vec128)LOW32(amount_14);
                                                                            vector_87 = (Vec128)LOW32(amount_20);
                                                                            vector_88 = (Vec128)LOW32(amount_20);
                                                                            vector_88.m128_f32[0] = amount_20 + amount_17;
                                                                            vector_76.m128_f32[0] =
                                                                                (float)(amount_14 + *(float *)&buffer_6[8]) * amount_6;
                                                                            vector_89 = mm_unpacklo_ps(vector_83, vector_88);
                                                                            vector_90 = mm_xor_ps(vector_88, (Vec128)block_16c1e0);
                                                                            vector_86.m128_f32[0] = amount_14 - *(float *)&buffer_6[8];
                                                                            vector_87.m128_f32[0] =
                                                                                (float)(amount_20 - amount_17) * amount_6;
                                                                            vector_91 = vector_86;
                                                                            vector_91.m128_f32[0] =
                                                                                (float)(amount_14 - *(float *)&buffer_6[8]) * amount_7;
                                                                            vector_90.m128_f32[0] =
                                                                                (float)(vector_90.m128_f32[0] * amount_7) -
                                                                                *((float *)&value_478 + 1);
                                                                            vector_92 = (Vec128)LOW32(amount_23);
                                                                            vector_92.m128_f32[0] = amount_23 - vector_91.m128_f32[0];
                                                                            vector_93 = vector_90;
                                                                            vector_94 = mm_sub_ps(
                                                                                vector_89,
                                                                                mm_unpacklo_ps(vector_91, (Vec128)HIGH32(value_478)));
                                                                            vector_91.m128_f32[0] =
                                                                                (float)(amount_23 - vector_91.m128_f32[0]) -
                                                                                vector_87.m128_f32[0];
                                                                            vector_93.m128_f32[0] =
                                                                                vector_90.m128_f32[0] - vector_76.m128_f32[0];
                                                                            vector_90.m128_f32[0] =
                                                                                vector_90.m128_f32[0] + vector_76.m128_f32[0];
                                                                            vector_95 = mm_shuffle_ps(
                                                                                mm_shuffle_ps(vector_94, vector_90, 1), vector_90, 226);
                                                                            vector_96 = mm_add_ps(
                                                                                mm_unpacklo_ps(vector_92, (Vec128)LOW32(amount_23)),
                                                                                mm_unpacklo_ps(vector_87, vector_86));
                                                                            vector_97 =
                                                                                mm_add_ps(mm_mul_ps(vector_95, (Vec128)mp3_block_16b890),
                                                                                          mm_mul_ps(vector_96, (Vec128)mp3_block_16c4d0));
                                                                            vector_98 =
                                                                                mm_add_ps(mm_mul_ps(vector_95, (Vec128)mp3_block_16c430),
                                                                                          mm_mul_ps(vector_96, (Vec128)mp3_block_16c4e0));
                                                                            mm_storel_ps((double *)(value_355 + 24), vector_97);
                                                                            vector_99 = mm_shuffle_ps(vector_85, vector_85, 0);
                                                                            vector_99.m128_f32[0] = vector_75.m128_f32[0];
                                                                            vector_100 =
                                                                                mm_add_ps(mm_mul_ps(vector_99, (Vec128)mp3_block_16c240),
                                                                                          mm_mul_ps(vector_98, (Vec128)mp3_block_16bb60));
                                                                            vector_101 = vector_93;
                                                                            vector_101.m128_f32[0] =
                                                                                (float)(vector_93.m128_f32[0] * amount_10) +
                                                                                (float)(vector_91.m128_f32[0] * amount_8);
                                                                            amount_11 = *(float *)&mp3_int_16c82c;
                                                                            vector_93.m128_f32[0] =
                                                                                (float)(vector_93.m128_f32[0] * amount_8) +
                                                                                (float)(vector_91.m128_f32[0] * *(float *)&mp3_int_16c82c);
                                                                            mm_storel_ps((double *)(value_360 + 64),
                                                                                         mm_shuffle_ps(vector_100, vector_100, 225));
                                                                            AT(uint32, value_355, 32) = vector_93.m128_i32[0];
                                                                            vector_102 = mm_unpacklo_ps(vector_85, vector_85);
                                                                            vector_102.m128_f32[0] = vector_75.m128_f32[0];
                                                                            vector_103 = (Vec128)mp3_block_16b360;
                                                                            AT(Vec128, value_360, 48) =
                                                                                mm_add_ps(mm_mul_ps(vector_102, (Vec128)mp3_block_16b360),
                                                                                          mm_mul_ps(mm_shuffle_ps(vector_98, vector_101, 4),
                                                                                                    (Vec128)mp3_block_16c340));
                                                                            vector_104 = (Vec128)LOW32(amount_15);
                                                                            vector_105 = (Vec128)LOW32(amount_15);
                                                                            vector_106 = (Vec128)LOW32(amount_21);
                                                                            vector_107 = (Vec128)LOW32(amount_21);
                                                                            vector_107.m128_f32[0] = amount_21 + amount_18;
                                                                            vector_105.m128_f32[0] =
                                                                                (float)(amount_15 + amount_12) * *(float *)&mp3_int_16c56c;
                                                                            vector_108 = mm_xor_ps(vector_107, (Vec128)block_16c1e0);
                                                                            vector_104.m128_f32[0] = amount_15 - amount_12;
                                                                            vector_109 = vector_104;
                                                                            vector_109.m128_f32[0] =
                                                                                (float)(amount_15 - amount_12) * amount_7;
                                                                            vector_110 = (Vec128)LOW32(amount_24);
                                                                            vector_108.m128_f32[0] =
                                                                                (float)(vector_108.m128_f32[0] * amount_7) -
                                                                                *(float *)buffer_6;
                                                                            vector_110.m128_f32[0] = amount_24 - vector_109.m128_f32[0];
                                                                            vector_111 = mm_unpacklo_ps(vector_109, vector_108);
                                                                            vector_108.m128_f32[0] =
                                                                                vector_108.m128_f32[0] - vector_105.m128_f32[0];
                                                                            vector_107.m128_f32[0] =
                                                                                (float)(amount_21 + amount_18) - *(float *)buffer_6;
                                                                            vector_112 = mm_shuffle_ps(
                                                                                mm_add_ps(mm_unpacklo_ps(vector_105, vector_105),
                                                                                          vector_111),
                                                                                vector_107, 1);
                                                                            vector_113 = mm_shuffle_ps(vector_97, vector_112, 129);
                                                                            vector_106.m128_f32[0] =
                                                                                (float)(amount_21 - amount_18) * *(float *)&mp3_int_16c56c;
                                                                            vector_114 =
                                                                                mm_unpacklo_ps((Vec128)LOW32(amount_24), vector_110);
                                                                            vector_110.m128_f32[0] =
                                                                                vector_110.m128_f32[0] - vector_106.m128_f32[0];
                                                                            vector_115 = mm_add_ps(mm_unpacklo_ps(vector_104, vector_106),
                                                                                                   vector_114);
                                                                            vector_116 = mm_add_ps(
                                                                                mm_mul_ps(mm_shuffle_ps(vector_112, vector_107, 226),
                                                                                          (Vec128)mp3_block_16b640),
                                                                                mm_mul_ps(vector_115, (Vec128)mp3_block_16b170));
                                                                            AT(Vec128, value_355, 16) = mm_add_ps(
                                                                                mm_mul_ps(vector_113, (Vec128)mp3_block_16ba90),
                                                                                mm_mul_ps(mm_shuffle_ps(vector_116, vector_115, 20),
                                                                                          (Vec128)mp3_block_16be90));
                                                                            vector_117 = vector_108;
                                                                            vector_117.m128_f32[0] =
                                                                                (float)(vector_108.m128_f32[0] *
                                                                                        *(float *)&mp3_int_16c754) +
                                                                                (float)(vector_110.m128_f32[0] * amount_8);
                                                                            AT(float, value_355, 32) =
                                                                                (float)(vector_108.m128_f32[0] * amount_8) +
                                                                                (float)(vector_110.m128_f32[0] * amount_11);
                                                                            *(Vec128 *)value_355 = mm_add_ps(
                                                                                mm_mul_ps(mm_shuffle_ps(vector_97, vector_93, 4),
                                                                                          vector_103),
                                                                                mm_mul_ps(mm_shuffle_ps(vector_116, vector_117, 1),
                                                                                          (Vec128)mp3_block_16c340));
                                                                            --value_362;
                                                                            value_360 += 72;
                                                                            value_355 += 36;
                                                                        } while (value_362 > 1);
                                                                        value_361 = block_16c1e0;
                                                                        value_344 = value_503;
                                                                        goto LABEL_493;
                                                                    }
                                                                LABEL_487:
                                                                    L3_imdct36(value_360, value_355,
                                                                               (int64)&mp3_data_186140 + 72 * (value_356 == 3),
                                                                               32 - value_347, *(double *)vector_1.m128_u64,
                                                                               *(double *)vector_2.m128_u64, *(double *)vector_3.m128_u64);
                                                                    value_361 = block_16c1e0;
                                                                LABEL_493:
                                                                    pointer_36 = pointer_34 + 35;
                                                                    value_363 = -2;
                                                                    pointer_37 = pointer_56;
                                                                    do {
                                                                        value_364 = (uint32) * (pointer_36 - 14);
                                                                        value_365 = (uint32) * (pointer_36 - 12);
                                                                        value_366 = *(pointer_36 - 10);
                                                                        *(pointer_36 - 16) ^= value_361;
                                                                        vector_2.m128_u64[0] = value_364 ^ value_361;
                                                                        *(pointer_36 - 14) = vector_2.m128_i32[0];
                                                                        vector_3.m128_u64[0] = value_365 ^ value_361;
                                                                        *(pointer_36 - 12) = vector_3.m128_i32[0];
                                                                        *(pointer_36 - 10) = value_366 ^ value_361;
                                                                        *(pointer_36 - 8) ^= value_361;
                                                                        *(pointer_36 - 6) ^= value_361;
                                                                        *(pointer_36 - 4) ^= value_361;
                                                                        *(pointer_36 - 2) ^= value_361;
                                                                        vector_1.m128_u64[0] = (uint32)*pointer_36 ^ value_361;
                                                                        *pointer_36 = vector_1.m128_i32[0];
                                                                        value_363 += 2;
                                                                        pointer_36 += 36;
                                                                    } while (value_363 < 0x1E);
                                                                    ++value_344;
                                                                    j = pointer_37 + 4;
                                                                    value_174 = value_501;
                                                                } while (value_344 != value_486);
                                                            }
                                                            pointer_10 = pointer_52;
                                                            value_178 = value_488;
                                                            L3_decode_scalefactors_and_huffman(value_483, buffer_2, 0x12u,
                                                                                               (uint32)pointer_52[2], value_488, buffer_5,
                                                                                               *(double *)vector_1.m128_u64);
                                                            value_488 = 1152LL * (int)pointer_10[2] + value_178;
                                                            value_176 = 1;
                                                            value_177 = 0;
                                                            if ((((uint8)(pointer_50[1] & 8) >> 3) & (uint8)value_484) == 0) {
                                                                value_175 = buffer_1[0].m128i_u32[1];
                                                                value_171 = (uint32)(buffer_1[0].m128i_i32[0] + 7) >> 3;
                                                                goto LABEL_617;
                                                            }
                                                            continue;
                                                        }
                                                        break;
                                                    }
                                                    LOW32(value_503) = *((uint16 *)j + 22) & 1;
                                                    vector_1.m128_u64[0] = *((uint32 *)&mp3_data_16d1e8 + ((value_309 & 0x20) == 0));
                                                    value_330 = 0;
                                                    pointer_30 = buffer_2;
                                                    while (2) {
                                                        if ((int)value_330 <= *(uint32 *)&buffer_6[4 * ((uint32)value_330 % 3) - 8] ||
                                                            (value_331 = (uint8)buffer_5[value_330 + 8487],
                                                             value_328 <= (uint32)value_331)) {
                                                            j = pointer_56;
                                                            if ((value_309 & 0x20) != 0) {
                                                                value_334 = value_329;
                                                                LOW32(value_335) = 0;
                                                                if ((uint8)value_334 >= 4u) {
                                                                    value_335 = 0;
                                                                    do {
                                                                        vector_49 = *(Vec128 *)&pointer_30[value_335];
                                                                        vector_3 = *(Vec128 *)&pointer_30[value_335 + 576];
                                                                        *(Vec128 *)&pointer_30[value_335] = mm_add_ps(vector_49, vector_3);
                                                                        vector_2 = mm_sub_ps(vector_49, vector_3);
                                                                        *(Vec128 *)&pointer_30[value_335 + 576] = vector_2;
                                                                        value_335 += 4LL;
                                                                    } while (value_335 < (uint32)(value_334 - 3));
                                                                    j = pointer_56;
                                                                }
                                                                if ((int)value_335 < (int)value_334) {
                                                                    value_336 = (uint32)value_335;
                                                                    value_337 = value_334 - (uint32)value_335;
                                                                    if (value_337 >= 8) {
                                                                        value_341 = value_337 & 0xFFFFFFFFFFFFFFF8LL;
                                                                        value_335 = (value_337 & 0xFFFFFFFFFFFFFFF8LL) + (uint32)value_335;
                                                                        value_342 = (int64)&pointer_30[value_336 + 580];
                                                                        value_343 = 0;
                                                                        do {
                                                                            vector_54 = *(Vec128 *)(value_342 + 4 * value_343 - 2320);
                                                                            vector_55 = *(Vec128 *)(value_342 + 4 * value_343 - 2304);
                                                                            vector_56 = *(Vec128 *)(value_342 + 4 * value_343 - 16);
                                                                            vector_57 = *(Vec128 *)(value_342 + 4 * value_343);
                                                                            *(Vec128 *)(value_342 + 4 * value_343 - 2320) =
                                                                                mm_add_ps(vector_54, vector_56);
                                                                            *(Vec128 *)(value_342 + 4 * value_343 - 2304) =
                                                                                mm_add_ps(vector_55, vector_57);
                                                                            vector_2 = mm_sub_ps(vector_54, vector_56);
                                                                            vector_3 = mm_sub_ps(vector_55, vector_57);
                                                                            *(Vec128 *)(value_342 + 4 * value_343 - 16) = vector_2;
                                                                            *(Vec128 *)(value_342 + 4 * value_343) = vector_3;
                                                                            value_343 += 8;
                                                                        } while (value_341 != value_343);
                                                                        value_47 = value_337 == value_341;
                                                                        value_174 = value_501;
                                                                        j = pointer_56;
                                                                        if (value_47)
                                                                            goto LABEL_435;
                                                                    } else {
                                                                        value_335 = (uint32)value_335;
                                                                        value_174 = value_501;
                                                                        j = pointer_56;
                                                                    }
                                                                    do {
                                                                        vector_2.m128_u64[0] = (uint32)pointer_30[value_335];
                                                                        vector_3.m128_u64[0] = (uint32)pointer_30[value_335 + 576];
                                                                        *(float *)&pointer_30[value_335] =
                                                                            *(float *)&pointer_30[value_335] + vector_3.m128_f32[0];
                                                                        vector_2.m128_f32[0] = vector_2.m128_f32[0] - vector_3.m128_f32[0];
                                                                        pointer_30[value_335++ + 576] = vector_2.m128_i32[0];
                                                                    } while (value_334 != value_335);
                                                                }
                                                            }
                                                        } else {
                                                            if ((value_327 & 8) != 0) {
                                                                vector_3 = (Vec128)mp3_data_186100[2 * value_331];
                                                                vector_2 = (Vec128)mp3_data_186100[2 * value_331 + 1];
                                                            } else {
                                                                value_332 = (uint32)(value_331 + 1) >> 1 << value_503;
                                                                vector_2 = (Vec128)(uint32)int_16c594;
                                                                do {
                                                                    value_333 = 120;
                                                                    if (value_332 < 120)
                                                                        value_333 = value_332;
                                                                    vector_2.m128_f32[0] =
                                                                        vector_2.m128_f32[0] *
                                                                        (float)((float)(0x40000000u >> ((uint32)value_333 >> 2)) *
                                                                                mp3_data_16b940[value_333 & 3]);
                                                                    value_168 = value_332 <= value_333;
                                                                    value_332 -= value_333;
                                                                } while (!value_168);
                                                                if ((value_331 & 1) != 0) {
                                                                    vector_3 = vector_2;
                                                                    vector_2 = (Vec128)(uint32)int_16c594;
                                                                } else {
                                                                    vector_3 = (Vec128)(uint32)int_16c594;
                                                                }
                                                                value_174 = value_501;
                                                            }
                                                            j = pointer_56;
                                                            vector_3.m128_f32[0] = vector_3.m128_f32[0] * vector_1.m128_f32[0];
                                                            vector_2.m128_f32[0] = vector_2.m128_f32[0] * vector_1.m128_f32[0];
                                                            value_338 = value_329;
                                                            if (value_329 < 8u) {
                                                                value_339 = 0;
                                                                goto LABEL_461;
                                                            }
                                                            value_339 = value_329 & 0xF8;
                                                            vector_50 = mm_shuffle_ps(vector_2, vector_2, 0);
                                                            vector_51 = mm_shuffle_ps(vector_3, vector_3, 0);
                                                            value_340 = 0;
                                                            do {
                                                                vector_52 = *(Vec128 *)&pointer_30[value_340 / 4];
                                                                vector_53 = *(Vec128 *)&pointer_30[value_340 / 4 + 4];
                                                                *(Vec128 *)&pointer_30[value_340 / 4 + 576] =
                                                                    mm_mul_ps(vector_50, vector_52);
                                                                *(Vec128 *)&pointer_30[value_340 / 4 + 580] =
                                                                    mm_mul_ps(vector_50, vector_53);
                                                                *(Vec128 *)&pointer_30[value_340 / 4] = mm_mul_ps(vector_52, vector_51);
                                                                *(Vec128 *)&pointer_30[value_340 / 4 + 4] = mm_mul_ps(vector_53, vector_51);
                                                                value_340 += 32LL;
                                                            } while (((4 * (uint32)value_338) & 0xFFFFFFE0) != value_340);
                                                            for (j = pointer_56; value_338 != value_339; ++value_339) {
                                                            LABEL_461:
                                                                amount_5 = *(float *)&pointer_30[value_339];
                                                                *(float *)&pointer_30[value_339 + 576] = vector_2.m128_f32[0] * amount_5;
                                                                *(float *)&pointer_30[value_339] = amount_5 * vector_3.m128_f32[0];
                                                            }
                                                        }
                                                    LABEL_435:
                                                        pointer_30 += pointer_29[value_330];
                                                        value_330 = (uint32)(value_330 + 1);
                                                        value_329 = pointer_29[value_330];
                                                        if (!value_329)
                                                            goto LABEL_468;
                                                        continue;
                                                    }
                                                }
                                            LABEL_508:
                                                *(uint8 *)pointer_51 = 0;
                                                return 0;
                                            }
                                        }
                                    }
                                    value_70 = (uint8)pointer_7[3] >> 6;
                                    if (value_70 == 3) {
                                        value_71 = 0;
                                    } else if (value_70 == 1) {
                                        value_71 = (((uint8)pointer_7[3] >> 2) & 0xCu) + 4;
                                    } else {
                                        value_71 = 32;
                                    }
                                    if ((value_60 & 6) != 0) {
                                        if ((value_59 & 8) != 0) {
                                            value_368 = (pointer_7[2] >> 2) & 3;
                                            value_369 = mp3_data_184940[15 * (((value_59 >> 1) & 3) - 1) + 45 + ((uint8)pointer_7[2] >> 4)];
                                            value_370 = (uint32)(2 * value_369) >> (value_70 != 3);
                                            value_47 = value_369 == 0;
                                            value_371 = 192;
                                            if (!value_47)
                                                value_371 = value_370;
                                            if (value_371 > 0x37) {
                                                value_372 = 3 * (value_371 >= 0x60) + 27;
                                                value_367 = 27;
                                                if (value_368 != 1)
                                                    value_367 = value_372;
                                                pointer_38 = (uint8 *)&mp3_data_1865f8;
                                            } else {
                                                value_367 = 4 * (value_368 == 2) + 8;
                                                pointer_38 = (uint8 *)&mp3_data_186604;
                                            }
                                        } else {
                                            pointer_38 = (uint8 *)&mp3_data_1865ef;
                                            value_367 = 30;
                                        }
                                    } else {
                                        pointer_38 = (uint8 *)&mp3_data_1865ec;
                                        value_367 = 32;
                                    }
                                    value_479 = value_367;
                                    if ((int)value_71 >= (int)value_367)
                                        value_71 = value_367;
                                    value_480 = value_71;
                                    value_500 = value_367;
                                    pointer_54 = (char *)pointer_4 + value_56 + 5;
                                    text_6 = (char *)&mp3_data_186590;
                                    value_373 = 0;
                                    value_374 = 0;
                                    value_375 = 0;
                                    do {
                                        if (value_373 == value_375) {
                                            value_375 += pointer_38[2];
                                            value_374 = pointer_38[1];
                                            text_6 = (char *)&mp3_data_186590 + *pointer_38;
                                            pointer_38 += 3;
                                        }
                                        value_380 = value_374 + value_61;
                                        value_381 = 0;
                                        if (value_374 + value_61 <= (int)value_503) {
                                            value_382 = value_61 >> 3;
                                            value_383 = value_61 & 7;
                                            value_384 = value_374 + value_383;
                                            value_385 = AT(uint8, value_502, value_382) & (0xFFu >> value_383);
                                            value_386 = 0;
                                            if (value_374 + value_383 < 9) {
                                                value_387 = value_374 + value_383;
                                            } else {
                                                pointer_39 = &pointer_54[value_382];
                                                value_386 = 0;
                                                do {
                                                    value_387 = value_384 - 8;
                                                    value_386 |= value_385 << (value_384 - 8);
                                                    value_385 = *pointer_39++;
                                                    value_168 = value_384 <= 0x10;
                                                    value_384 -= 8;
                                                } while (!value_168);
                                            }
                                            value_381 = value_386 | (value_385 >> (8 - value_387));
                                        }
                                        value_378 = text_6[value_381];
                                        buffer_7[2 * value_373] = value_378;
                                        if (value_373 >= value_71) {
                                            value_61 = value_380;
                                        } else {
                                            value_61 = value_380 + value_374;
                                            value_377 = 0;
                                            if (value_380 + value_374 <= (int)value_503) {
                                                value_388 = value_380 >> 3;
                                                value_389 = value_380 & 7;
                                                value_390 = value_389 + value_374;
                                                value_391 = AT(uint8, value_502, value_388) & (0xFFu >> value_389);
                                                value_392 = 0;
                                                if (value_389 + value_374 < 9) {
                                                    value_376 = value_389 + value_374;
                                                } else {
                                                    pointer_40 = &pointer_54[value_388];
                                                    value_392 = 0;
                                                    do {
                                                        value_376 = value_390 - 8;
                                                        value_392 |= value_391 << (value_390 - 8);
                                                        value_391 = *pointer_40++;
                                                        value_168 = value_390 <= 0x10;
                                                        value_390 -= 8;
                                                    } while (!value_168);
                                                }
                                                value_377 = value_392 | (value_391 >> (8 - value_376));
                                            }
                                            value_378 = text_6[value_377];
                                        }
                                        value_379 = value_378;
                                        if (!(uint8)value_71)
                                            value_379 = 0;
                                        buffer_7[2 * value_373++ + 1] = value_379;
                                    } while (value_373 != value_500);
                                    value_393 = value_500;
                                    value_394 = (uint32)(2 * value_500);
                                    value_395 = (uint8)pointer_55 & 6;
                                    value_396 = 0;
                                    value_397 = value_501;
                                    value_398 = value_502;
                                    do {
                                        LOW8(value_402) = 4 * (buffer_7[value_396] == 0) + 2;
                                        if (buffer_7[value_396] && value_395 != 6) {
                                            value_403 = value_61 + 2;
                                            LOW8(value_402) = 0;
                                            if (value_61 + 2 <= (int)value_503) {
                                                value_404 = value_61 >> 3;
                                                value_405 = value_61 & 7;
                                                value_406 = value_404;
                                                value_400 = AT(uint8, value_398, value_404) & (0xFFu >> value_405);
                                                if (value_405 == 7) {
                                                    value_399 = 2 * value_400;
                                                    value_400 = *(uint8 *)(value_398 + value_406 + 1);
                                                    value_401 = 1;
                                                } else {
                                                    value_401 = value_405 + 2;
                                                    value_399 = 0;
                                                }
                                                value_402 = value_399 | (value_400 >> (8 - value_401));
                                            }
                                            value_61 = value_403;
                                        }
                                        buffer_8[value_396++] = value_402;
                                    } while (value_394 != value_396);
                                    pointer_41 = buffer_8;
                                    value_407 = 0;
                                    do {
                                        if (*(pointer_41 - 64)) {
                                            value_408 = 0x13u >> *pointer_41;
                                            value_409 = value_61 + 6;
                                            LOW16(value_410) = 0;
                                            if (value_61 + 6 <= (int)value_503) {
                                                value_411 = value_61 & 7;
                                                value_412 = value_61 >> 3;
                                                value_413 = AT(uint8, value_398, value_412) & (0xFFu >> value_411);
                                                if (value_411 < 3) {
                                                    value_414 = value_411 + 6;
                                                    value_415 = 0;
                                                } else {
                                                    value_414 = value_411 - 2;
                                                    value_415 = value_413 << value_414;
                                                    value_413 = *(uint8 *)(value_398 + value_412 + 1);
                                                }
                                                value_410 = value_415 | (value_413 >> (8 - value_414));
                                            }
                                            value_416 = 3 * (uint8) * (pointer_41 - 64) - 6;
                                            vector_118.m128_i32[1] = 0;
                                            vector_118.m128_f32[0] = (float)(int)((uint32)0x200000LL >> ((uint16)value_410 / 3u)) *
                                                                     mp3_data_186610[value_416 + (uint16)value_410 % 3u];
                                            *(uint32 *)&buffer_6[value_407 - 8] = vector_118.m128_i32[0];
                                            if ((value_408 & 2) != 0) {
                                                value_61 += 12;
                                                LOW16(value_417) = 0;
                                                if (value_61 <= (int)value_503) {
                                                    value_418 = value_409 >> 3;
                                                    value_419 = value_409 & 7;
                                                    value_420 = value_418;
                                                    value_421 = AT(uint8, value_398, value_418) & (0xFFu >> value_419);
                                                    if (value_419 < 3) {
                                                        value_422 = value_419 + 6;
                                                        value_423 = 0;
                                                    } else {
                                                        value_422 = value_419 - 2;
                                                        value_423 = value_421 << value_422;
                                                        value_421 = *(uint8 *)(value_398 + value_420 + 1);
                                                    }
                                                    value_417 = value_423 | (value_421 >> (8 - value_422));
                                                }
                                                vector_118.m128_i32[1] = 0;
                                                vector_118.m128_f32[0] = (float)(int)((uint32)0x200000LL >> ((uint16)value_417 / 3u)) *
                                                                         mp3_data_186610[value_416 + (uint16)value_417 % 3u];
                                            } else {
                                                value_61 += 6;
                                            }
                                            *(uint32 *)&buffer_6[value_407 - 4] = vector_118.m128_i32[0];
                                            if ((value_408 & 1) != 0) {
                                                value_424 = value_61 + 6;
                                                LOW16(value_425) = 0;
                                                value_397 = value_501;
                                                if (value_61 + 6 <= (int)value_503) {
                                                    value_426 = value_61 >> 3;
                                                    value_427 = value_61 & 7;
                                                    value_428 = value_426;
                                                    value_429 = AT(uint8, value_398, value_426) & (0xFFu >> value_427);
                                                    if (value_427 < 3) {
                                                        value_430 = value_427 + 6;
                                                        value_431 = 0;
                                                    } else {
                                                        value_430 = value_427 - 2;
                                                        value_431 = value_429 << value_430;
                                                        value_429 = *(uint8 *)(value_398 + value_428 + 1);
                                                    }
                                                    value_425 = value_431 | (value_429 >> (8 - value_430));
                                                }
                                                vector_118.m128_i32[1] = 0;
                                                vector_118.m128_f32[0] = (float)(int)((uint32)0x200000LL >> ((uint16)value_425 / 3u)) *
                                                                         mp3_data_186610[(uint16)value_425 % 3u + value_416];
                                                value_61 = value_424;
                                            } else {
                                                value_397 = value_501;
                                            }
                                        } else {
                                            *(uint64 *)&buffer_6[value_407 - 8] = 0;
                                            vector_118.m128_u64[0] = 0;
                                        }
                                        *(uint32 *)&buffer_6[value_407] = vector_118.m128_i32[0];
                                        value_407 += 12;
                                        ++pointer_41;
                                    } while (3LL * (uint32)(8 * value_393) != value_407);
                                    value_432 = value_500;
                                    if ((uint32)value_71 < (uint32)value_500) {
                                        value_433 = value_71;
                                        value_434 = ((uint8)value_500 - (uint8)value_71) & 3;
                                        if ((((uint8)value_500 - (uint8)value_71) & 3) != 0) {
                                            value_433 = value_71;
                                            do {
                                                buffer_7[2 * value_433++ + 1] = 0;
                                                --value_434;
                                            } while (value_434);
                                        }
                                        if (value_71 - value_432 <= 0xFFFFFFFFFFFFFFFCLL) {
                                            do {
                                                buffer_7[2 * value_433 + 1] = 0;
                                                buffer_7[2 * value_433 + 3] = 0;
                                                buffer_7[2 * value_433 + 5] = 0;
                                                buffer_7[2 * value_433 + 7] = 0;
                                                value_433 += 4LL;
                                            } while (value_432 != value_433);
                                        }
                                    }
                                    value_435 = 0;
                                    memset();
                                    pointer_56 = (int64 *)(value_397 + 2304);
                                    pointer_42 = &value_478;
                                    value_436 = 0;
                                LABEL_579:
                                    value_491 = (uint64)pointer_42;
                                    value_489 = value_435;
                                    value_490 = value_436;
                                    pointer_55 = (float *)&buffer_2[(int)value_436];
                                    value_492 = (int)pointer_52[4];
                                    value_437 = value_479;
                                    value_500 = 2 * (uint32)value_479;
                                    value_494 = value_492 | 1;
                                    value_438 = (uint32)value_492 | 1;
                                    value_439 = 576;
                                    pointer_43 = 0;
                                    value_493 = value_479;
                                    while (1) {
                                        pointer_53 = pointer_43;
                                        if (value_437)
                                            break;
                                    LABEL_580:
                                        pointer_43 = (int64 *)((char *)pointer_53 + 1);
                                        value_437 = value_493;
                                        if (pointer_53 == (int64 *)"T\x1B") {
                                            value_436 = (uint32)(value_490 + 4 * value_438);
                                            if ((uint32)value_436 == 12) {
                                                memcpy_import();
                                                value_174 = value_501;
                                                value_464 = value_491;
                                                if (value_493) {
                                                    value_465 = 24 * value_493;
                                                    value_466 = 0;
                                                    pointer_47 = (Vec128 *)buffer_2;
                                                    do {
                                                        vector_119 = (Vec128) * (uint32 *)(value_464 + value_466 + 12);
                                                        vector_120 = mm_shuffle_ps((Vec128)AT(uint32, value_464, value_466),
                                                                                   (Vec128)AT(uint32, value_464, value_466), 0);
                                                        vector_121 = pointer_47[1];
                                                        vector_122 = pointer_47[2];
                                                        *pointer_47 = mm_mul_ps(*pointer_47, vector_120);
                                                        vector_123 = mm_shuffle_ps(vector_119, vector_119, 0);
                                                        pointer_47[144] = mm_mul_ps(pointer_47[144], vector_123);
                                                        pointer_47[1] = mm_mul_ps(vector_121, vector_120);
                                                        pointer_47[145] = mm_mul_ps(pointer_47[145], vector_123);
                                                        pointer_47[2] = mm_mul_ps(vector_122, vector_120);
                                                        vector_118 = mm_mul_ps(pointer_47[146], vector_123);
                                                        pointer_47[146] = vector_118;
                                                        value_466 += 24;
                                                        pointer_47 = (Vec128 *)((char *)pointer_47 + 72);
                                                    } while (value_465 != (uint32)value_466);
                                                }
                                                pointer_48 = pointer_52;
                                                value_467 = value_488;
                                                L3_decode_scalefactors_and_huffman(pointer_56, buffer_2, 0xCu, (uint32)pointer_52[2],
                                                                                   value_488, buffer_5, *(double *)vector_118.m128_u64);
                                                memset();
                                                value_436 = 0;
                                                value_488 = 768LL * (int)pointer_48[2] + value_467;
                                            } else {
                                                value_174 = value_501;
                                            }
                                            if (value_61 > (int)value_503)
                                                goto LABEL_508;
                                            value_435 = value_489 + 1;
                                            pointer_42 = (int64 *)(value_491 + 4);
                                            if (value_489 == 2) {
                                                value_468 = 1;
                                                goto LABEL_622;
                                            }
                                            goto LABEL_579;
                                        }
                                    }
                                    pointer_44 = &pointer_55[value_494 * (uint64)pointer_43];
                                    value_440 = value_61;
                                    value_441 = 0;
                                    while (1) {
                                        value_442 = (uint8)buffer_7[value_441];
                                        if (!buffer_7[value_441])
                                            goto LABEL_583;
                                        if ((uint8)value_442 > 0x10u) {
                                            value_451 = 2 << (value_442 - 17);
                                            value_452 = value_451 - (value_451 >> 3);
                                            value_61 = value_452 + value_440 + 3;
                                            value_453 = 0;
                                            if (value_61 <= (int)value_503) {
                                                value_454 = value_440 >> 3;
                                                value_455 = value_440 & 7;
                                                value_456 = value_455 + value_452 + 3;
                                                value_457 = AT(uint8, value_502, value_454) & (0xFFu >> value_455);
                                                value_458 = 0;
                                                if (value_456 >= 9) {
                                                    pointer_46 = &pointer_54[value_454];
                                                    value_459 = value_451 + value_455 - (value_451 >> 3) + 11;
                                                    value_458 = 0;
                                                    do {
                                                        value_458 |= value_457 << (value_459 - 16);
                                                        value_457 = *pointer_46++;
                                                        value_459 -= 8;
                                                    } while (value_459 > 0x10);
                                                    LOW8(value_456) = value_459 - 8;
                                                }
                                                value_453 = value_458 | (value_457 >> (8 - value_456));
                                            }
                                            if ((int)value_492 >= 0) {
                                                value_460 = value_451 + 1;
                                                value_461 = value_451 >> 1;
                                                value_462 = 0;
                                                if ((uint32)value_492 >= 2) {
                                                    do {
                                                        pointer_44[value_462] = (float)(int)(value_453 % value_460 - value_461);
                                                        value_463 = value_453 / value_460 % value_460;
                                                        value_453 = value_453 / value_460 / value_460;
                                                        pointer_44[value_462 + 1] = (float)(int)(value_463 - value_461);
                                                        value_462 += 2;
                                                    } while (value_438 - 1 != value_462);
                                                }
                                                vector_118.m128_i32[1] = 0;
                                                vector_118.m128_f32[0] = (float)(int)(value_453 % value_460 - value_461);
                                                pointer_44[value_462] = vector_118.m128_f32[0];
                                            }
                                            goto LABEL_584;
                                        }
                                        if ((int)value_492 >= 0) {
                                            value_443 = 0;
                                            do {
                                                value_61 = value_440 + value_442;
                                                value_445 = 0;
                                                if (value_440 + value_442 <= (int)value_503) {
                                                    value_446 = value_440 >> 3;
                                                    value_447 = value_440 & 7;
                                                    value_448 = value_447 + value_442;
                                                    value_449 = AT(uint8, value_502, value_446) & (0xFFu >> value_447);
                                                    value_450 = 0;
                                                    if (value_448 < 9) {
                                                        value_444 = value_448;
                                                    } else {
                                                        pointer_45 = &pointer_54[value_446];
                                                        value_450 = 0;
                                                        do {
                                                            value_444 = value_448 - 8;
                                                            value_450 |= value_449 << (value_448 - 8);
                                                            value_449 = *pointer_45++;
                                                            value_168 = value_448 <= 0x10;
                                                            value_448 -= 8;
                                                        } while (!value_168);
                                                    }
                                                    value_445 = value_450 | (value_449 >> (8 - value_444));
                                                }
                                                vector_118.m128_i32[1] = 0;
                                                vector_118.m128_f32[0] = (float)((-1 << (value_442 - 1)) + 1 + value_445);
                                                pointer_44[value_443++] = vector_118.m128_f32[0];
                                                value_440 = value_61;
                                            } while (value_443 != value_438);
                                        } else {
                                        LABEL_583:
                                            value_61 = value_440;
                                        }
                                    LABEL_584:
                                        pointer_44 += value_439;
                                        value_439 = 18 - value_439;
                                        ++value_441;
                                        value_440 = value_61;
                                        if (value_441 == value_500)
                                            goto LABEL_580;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    memset();
    value_503 = (int64)pointer_3;
    value_493 = (uint32)pointer_3;
    value_1 = 12;
    value_2 = 0;
    pointer_55 = pointer_4;
    value_3 = (uint32)((uint32)pointer_3 - 4);
    pointer_5 = pointer_4;
    value_502 = value_3;
    while (1) {
        if (*(uint8 *)pointer_5 != 0xFF)
            goto LABEL_6;
        value_4 = *((uint8 *)pointer_5 + 1);
        value_5 = *((uint8 *)pointer_5 + 1) & 6;
        if (!value_5)
            goto LABEL_6;
        if ((*((uint8 *)pointer_5 + 1) & 0xFE) != 226 && (~*((uint8 *)pointer_5 + 1) & 0xF0) != 0)
            goto LABEL_6;
        value_6 = *((uint8 *)pointer_5 + 2);
        if ((~*((uint8 *)pointer_5 + 2) & 0xF0) == 0 || (value_6 & 0xC) == 0xC)
            goto LABEL_6;
        value_7 = 250 * (0x480u >> ((value_4 & 0xE) == 2));
        if ((~*((uint8 *)pointer_5 + 1) & 6) == 0)
            value_7 = 96000;
        value_8 = 0;
        value_9 = mp3_data_184940[45 * ((value_4 >> 3) & 1) + 15 * (((value_4 >> 1) & 3) - 1) + (value_6 >> 4)] * value_7 /
                  (*(uint32 *)((char *)mp3_data_184930 + (value_6 & 0xC)) >> ((value_4 & 8) == 0) >> ((value_4 & 0x10) == 0));
        value_10 = value_9 & 0x7FFFFFC;
        value_11 = 0;
        if (value_5 != 6)
            value_10 = value_9;
        if (!value_10)
            value_10 = AT(uint32, value_501, 6148);
        LOW8(value_11) = value_5 == 6;
        value_12 = 3 * value_11 + 1;
        if ((value_6 & 2) == 0)
            value_12 = 0;
        value_500 = (uint32)(value_10 + value_12);
        value_3 = value_502;
        if (!value_10) {
            value_27 = value_502 - value_2;
            value_28 = 4;
            value_29 = 8;
            value_30 = value_1;
            while (1) {
                if (value_29 >= value_27)
                    goto LABEL_82;
                value_10 = 0;
                if (*((uint8 *)pointer_5 + value_28) == 0xFF) {
                    value_31 = *((uint8 *)pointer_5 + value_28 + 1) & 6;
                    if (value_31) {
                        if ((*((uint8 *)pointer_5 + value_28 + 1) & 0xFE) == 226 || (~*((uint8 *)pointer_5 + value_28 + 1) & 0xF0) == 0) {
                            value_32 = value_3;
                            value_33 = *((uint8 *)pointer_5 + value_28 + 2);
                            if ((~value_33 & 0xF0) == 0)
                                goto LABEL_59;
                            if ((value_33 & 0xC) == 0xC)
                                goto LABEL_59;
                            value_34 = *((uint8 *)pointer_5 + 1);
                            if ((uint8)(*((uint8 *)pointer_5 + value_28 + 1) ^ value_34) > 1u)
                                goto LABEL_59;
                            value_35 = *((uint8 *)pointer_5 + 2);
                            if (((value_33 ^ value_35) & 0xC) != 0)
                                goto LABEL_59;
                            if (value_35 < 0x10u != value_33 < 0x10u)
                                goto LABEL_64;
                            value_36 = (~value_34 & 6) != 0 ? -1 : 0xFFFFFFFC;
                            if ((value_35 & 2) == 0)
                                value_36 = 0;
                            value_37 = 3 * (value_31 == 6) + 1;
                            value_10 = 0;
                            if ((value_33 & 2) == 0)
                                value_37 = 0;
                            if ((int)(value_36 + value_30 + value_37) <= (int)value_503) {
                                value_38 = (uint32)value_28 + value_36 + value_37;
                                value_3 = value_502;
                                if (*((uint8 *)pointer_5 + value_38 + value_28) == 0xFF) {
                                    value_39 = *((uint8 *)pointer_5 + value_38 + value_28 + 1);
                                    if ((value_39 & 6) != 0 && ((*((uint8 *)pointer_5 + value_38 + value_28 + 1) & 0xFE) == 226 ||
                                                                (~*((uint8 *)pointer_5 + value_38 + value_28 + 1) & 0xF0) == 0)) {
                                        value_40 = value_39 ^ value_34;
                                        value_3 = value_502;
                                        value_10 = 0;
                                        if (value_40 > 1u)
                                            goto LABEL_60;
                                        value_41 = *((uint8 *)pointer_5 + value_38 + value_28 + 2);
                                        if ((value_41 & 0xF0) == 0xF0 || (value_41 & 0xC) == 0xC)
                                            goto LABEL_60;
                                        value_32 = value_502;
                                        if (value_35 < 0x10u == value_41 < 0x10u) {
                                            value_3 = value_502;
                                            if (((value_35 ^ value_41) & 0xC) == 0) {
                                                value_42 = value_28 + value_36;
                                                AT(uint32, value_501, 6148) = value_42;
                                                value_10 = value_42;
                                                value_500 = (uint32)value_28;
                                            }
                                            goto LABEL_60;
                                        }
                                    LABEL_59:
                                        value_3 = value_32;
                                        goto LABEL_60;
                                    }
                                LABEL_64:
                                    value_3 = value_502;
                                    value_10 = 0;
                                }
                            } else {
                                value_3 = value_502;
                            }
                        }
                    }
                }
            LABEL_60:
                value_8 = value_10 == 0;
                if (value_28 <= 0x8FE) {
                    ++value_28;
                    value_30 += 2;
                    value_29 += 2;
                    if (!value_10)
                        continue;
                }
                break;
            }
        }
        if (value_8 || (int)value_2 + (int)value_500 > (int)value_503)
            goto LABEL_82;
        LOW32(value_494) = value_2 + value_500;
        pointer_6 = (uint8 *)(value_493 - value_2);
        value_13 = *((uint8 *)pointer_5 + 1);
        value_14 = *((uint8 *)pointer_5 + 2);
        value_15 = 0;
        value_16 = 0;
        LOW32(value_492) = value_10;
        pointer_53 = (int64 *)(value_493 - value_2);
    LABEL_24:
        LOW32(pointer_54) = value_15;
        value_17 = value_13;
        value_18 = 0x480u >> ((value_13 & 0xE) == 2);
        if ((~(uint8)value_17 & 6) == 0)
            value_18 = 384;
        value_19 = 250 * value_18 * mp3_data_184940[45 * ((value_17 >> 3) & 1) + 15 * (((value_17 >> 1) & 3) - 1) + (value_14 >> 4)] /
                   (mp3_data_184930[(value_14 >> 2) & 3] >> ((value_17 & 8) == 0) >> ((value_17 & 0x10) == 0));
        value_20 = ~(uint8)value_17;
        value_21 = value_19 & 0x7FFFFFC;
        value_22 = 0;
        if ((value_20 & 6) != 0)
            value_21 = value_19;
        if (!value_21)
            value_21 = value_10;
        value_23 = value_16;
        LOW8(value_22) = (value_20 & 6) == 0;
        value_24 = 3 * value_22 + 1;
        if ((value_14 & 2) == 0)
            value_24 = 0;
        value_25 = value_23 + value_24;
        if ((int64)pointer_6 < value_21 + value_25 + 4 ||
            (value_16 = value_21 + value_25, text_1 = (char *)pointer_5 + value_16, (value_26 = *text_1) == 0) && !text_1[1] &&
                !text_1[2] && !text_1[3]) {
        LABEL_81:
            value_3 = value_502;
            if ((uint32)pointer_54)
                goto LABEL_85;
            goto LABEL_82;
        }
        if ((uint32)value_503 - value_16 - (uint32)value_2 == 128) {
            memcmp_2 = memcmp();
            pointer_6 = (uint8 *)pointer_53;
            if (!memcmp_2)
                goto LABEL_81;
            value_26 = *text_1;
        }
        if (value_26 == -1) {
            value_13 = text_1[1];
            if ((value_13 & 6) != 0 && ((text_1[1] & 0xFE) == 226 || (~text_1[1] & 0xF0) == 0)) {
                value_14 = text_1[2];
                if ((~value_14 & 0xF0) != 0)
                    break;
            }
        }
        value_3 = value_502;
    LABEL_82:
        if (!value_2 && (uint32)value_500 == (uint32)value_503) {
            value_500 = value_503;
        LABEL_85:
            value_54 = value_500;
            value_55 = value_2 + value_500;
            goto LABEL_107;
        }
        AT(uint32, value_501, 6148) = 0;
    LABEL_6:
        ++value_2;
        pointer_5 = (float *)((char *)pointer_5 + 1);
        ++value_1;
        if (value_2 == value_3) {
            LOW32(value_2) = value_503;
            goto LABEL_88;
        }
    }
    value_3 = value_502;
    if ((value_14 & 0xC) == 0xC || (uint8)(value_13 ^ *((uint8 *)pointer_5 + 1)) > 1u ||
        ((value_14 ^ *((uint8 *)pointer_5 + 2)) & 0xC) != 0 || *((uint8 *)pointer_5 + 2) < 0x10u != value_14 < 0x10u) {
        goto LABEL_82;
    }
    value_15 = (uint32)pointer_54 - 1;
    value_10 = value_492;
    if ((uint32)pointer_54 != -9)
        goto LABEL_24;
    value_54 = value_500;
    value_55 = value_494;
LABEL_107:
    pointer_4 = pointer_55;
    if ((uint32)value_54 && value_55 <= (int)value_503)
        goto LABEL_109;
LABEL_88:
    *pointer_52 = value_2;
    return 0;
}

// Probably: minimp3 layer 3 granule decoding with scale factors and Huffman data.
int64 L3_decode_scalefactors_and_huffman(int64 arg_1, int64 arg_2, uint32 arg_3, int64 arg_4, int64 arg_5, int64 arg_6, double amount_1) {
    int64 value_1, value_2, value_3, value_4, value_7, value_8, value_9, value_10, value_11, value_12, value_13, value_14, value_15,
        value_16;
    int64 value_17, value_18, value_19, value_20, value_21, value_23, value_24, value_25, value_26, value_27, value_28, value_29, value_30,
        value_31;
    int64 value_32, value_33, value_34, value_35, value_36, value_37, value_38, value_39, value_40, result, value_42, value_43, value_44,
        value_45;
    int64 value_46, value_47, value_48, value_49, value_51, value_52, value_53, value_54, value_55, value_56, value_57, value_59, value_60,
        value_61;
    int64 value_62, value_63, value_64, value_65, value_66, value_67, value_68, value_69, value_70, value_71;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_12,
        vector_13, vector_14;
    Vec128 vector_15, vector_16, vector_17, vector_18, vector_19, vector_20, vector_21, vector_22, vector_23, vector_24, vector_25,
        vector_26, vector_27, vector_28;
    Vec128 vector_29, vector_30, vector_31, vector_32, vector_33, vector_34, vector_35, vector_36, vector_37, vector_38, vector_39,
        vector_40, vector_41, vector_42;
    Vec128 vector_43, vector_44, vector_45, vector_46, vector_47, vector_48, vector_49, vector_50, vector_51, vector_52, vector_53,
        vector_54, vector_55, vector_56;
    Vec128 vector_57, vector_58, vector_59, vector_60, vector_61, vector_62, vector_63, vector_64, vector_65, vector_66, vector_67,
        vector_68, vector_69, vector_70;
    Vec128 vector_71, vector_72, vector_73, vector_74, vector_75, vector_76, vector_77, vector_78, vector_79, vector_80, vector_81,
        vector_82, vector_83, vector_84;
    Vec128 vector_85, vector_86, vector_87, vector_88, vector_89, vector_90, vector_91, vector_92, vector_93, vector_94, vector_95,
        vector_96, vector_97, vector_98;
    Vec128 vector_99, vector_100, vector_101, vector_102, vector_103, vector_104, vector_105, vector_106, vector_107, vector_108,
        vector_109, vector_110, vector_111, vector_112;
    Vec128 vector_113, vector_114, vector_115, vector_116, vector_117, vector_118, vector_119, vector_120, vector_121, vector_122,
        vector_123, vector_124, vector_125, vector_126;
    Vec128 vector_127, vector_128, vector_129, vector_130, vector_131, vector_132, vector_133, vector_134, vector_135, vector_136,
        vector_137, vector_138, vector_139, vector_140;
    Vec128 vector_141, vector_142, vector_143, vector_144, vector_145, vector_146, vector_147, vector_148, vector_149, vector_150,
        vector_151, vector_152, vector_153, vector_154;
    Vec128 vector_155, vector_156, vector_157, vector_158, vector_159, vector_160, vector_161, vector_162, vector_163, vector_164,
        vector_165, vector_166, vector_167, vector_168;
    Vec128 vector_169, vector_170, vector_171, vector_172, vector_173, vector_174, vector_175, vector_176, vector_177, vector_178,
        vector_179, vector_180, vector_181, vector_182;
    Vec128 vector_183, vector_184, vector_185, vector_186, vector_187, vector_188, vector_189, vector_190, vector_191, vector_192,
        vector_193, vector_194, vector_195, vector_196;
    Vec128 vector_197, vector_198, vector_199, vector_200, vector_201, vector_202, vector_203, vector_204, vector_205, vector_206,
        vector_207, vector_208, vector_209, vector_210;
    Vec128 vector_211, vector_213, vector_214, vector_215, vector_216, vector_217, vector_218, vector_219, vector_220, vector_221,
        vector_222, vector_223, vector_224, vector_225;
    Vec128 vector_226, vector_227, vector_228, vector_229, vector_230, vector_231, vector_232, vector_233, vector_234, vector_235,
        vector_236, vector_237, vector_238, vector_239;
    Vec128 vector_240, vector_241, vector_242, vector_243, vector_244;
    uint64 value_5, value_6, value_41, value_50, value_58;
    int value_22;
    double amount_2;
    Vec128 vector_212;
    uint32 *pointer_1;
    int16 *pointer_2;
    int16 *pointer_3;
    uint32 *pointer_4;
    int16 *pointer_5;
    float *pointer_6;
    int16 *pointer_7;
    uint32 *pointer_8;
    float *pointer_9;
    int16 *pointer_10;
    float *pointer_11;

    value_71 = arg_6;
    value_1 = arg_3;
    value_56 = arg_2;
    if ((int)arg_4 <= 0) {
        value_2 = arg_4;
    } else {
        value_2 = arg_4;
        value_3 = 0;
        vector_1 = (Vec128)mp3_block_16b2e0;
        vector_2 = (Vec128)mp3_block_16b0d0;
        vector_3 = (Vec128)mp3_block_16b7a0;
        vector_4 = (Vec128)mp3_block_16c450;
        vector_5 = (Vec128)mp3_block_16c360;
        vector_6 = (Vec128)mp3_block_16bb70;
        vector_7 = (Vec128)mp3_block_16b920;
        do {
            if ((int)value_1 > 0) {
                value_4 = arg_2 + 2304 * value_3;
                value_5 = 0;
                do {
                    vector_34 = *(Vec128 *)(value_4 + 4 * value_5 + 1152);
                    vector_35 = *(Vec128 *)(value_4 + 4 * value_5 + 2232);
                    vector_36 = mm_add_ps(*(Vec128 *)(value_4 + 4 * value_5 + 1080), vector_34);
                    vector_37 = mm_sub_ps(*(Vec128 *)(value_4 + 4 * value_5 + 1080), vector_34);
                    vector_38 = mm_add_ps(*(Vec128 *)(value_4 + 4 * value_5), vector_35);
                    vector_39 = mm_mul_ps(vector_37, (Vec128)mp3_block_16c440);
                    vector_40 = mm_mul_ps(mm_sub_ps(*(Vec128 *)(value_4 + 4 * value_5), vector_35), (Vec128)mp3_block_16c0a0);
                    vector_213 = mm_add_ps(vector_36, vector_38);
                    vector_221 = mm_mul_ps(mm_sub_ps(vector_38, vector_36), (Vec128)mp3_block_16b580);
                    vector_229 = mm_add_ps(vector_39, vector_40);
                    vector_237 = mm_mul_ps(mm_sub_ps(vector_40, vector_39), (Vec128)mp3_block_16b580);
                    vector_41 = *(Vec128 *)(value_4 + 4 * value_5 + 1224);
                    vector_42 = *(Vec128 *)(value_4 + 4 * value_5 + 2160);
                    vector_43 = mm_add_ps(*(Vec128 *)(value_4 + 4 * value_5 + 1008), vector_41);
                    vector_44 = mm_sub_ps(*(Vec128 *)(value_4 + 4 * value_5 + 1008), vector_41);
                    vector_45 = mm_add_ps(*(Vec128 *)(value_4 + 4 * value_5 + 72), vector_42);
                    vector_46 = mm_mul_ps(vector_44, (Vec128)mp3_block_16bf70);
                    vector_47 = mm_mul_ps(mm_sub_ps(*(Vec128 *)(value_4 + 4 * value_5 + 72), vector_42), (Vec128)mp3_block_16be00);
                    vector_214 = mm_add_ps(vector_43, vector_45);
                    vector_222 = mm_mul_ps(mm_sub_ps(vector_45, vector_43), (Vec128)mp3_block_16b6f0);
                    vector_230 = mm_add_ps(vector_46, vector_47);
                    vector_238 = mm_mul_ps(mm_sub_ps(vector_47, vector_46), (Vec128)mp3_block_16b6f0);
                    vector_48 = *(Vec128 *)(value_4 + 4 * value_5 + 1296);
                    vector_49 = *(Vec128 *)(value_4 + 4 * value_5 + 2088);
                    vector_50 = mm_add_ps(*(Vec128 *)(value_4 + 4 * value_5 + 936), vector_48);
                    vector_51 = mm_sub_ps(*(Vec128 *)(value_4 + 4 * value_5 + 936), vector_48);
                    vector_52 = mm_add_ps(*(Vec128 *)(value_4 + 4 * value_5 + 144), vector_49);
                    vector_53 = mm_mul_ps(vector_51, (Vec128)mp3_block_16baa0);
                    vector_54 = mm_mul_ps(mm_sub_ps(*(Vec128 *)(value_4 + 4 * value_5 + 144), vector_49), (Vec128)mp3_block_16b900);
                    vector_215 = mm_add_ps(vector_50, vector_52);
                    vector_223 = mm_mul_ps(mm_sub_ps(vector_52, vector_50), (Vec128)mp3_block_16bc80);
                    vector_231 = mm_add_ps(vector_53, vector_54);
                    vector_239 = mm_mul_ps(mm_sub_ps(vector_54, vector_53), (Vec128)mp3_block_16bc80);
                    vector_55 = *(Vec128 *)(value_4 + 4 * value_5 + 1368);
                    vector_56 = *(Vec128 *)(value_4 + 4 * value_5 + 2016);
                    vector_57 = mm_add_ps(*(Vec128 *)(value_4 + 4 * value_5 + 864), vector_55);
                    vector_58 = mm_sub_ps(*(Vec128 *)(value_4 + 4 * value_5 + 864), vector_55);
                    vector_59 = mm_add_ps(*(Vec128 *)(value_4 + 4 * value_5 + 216), vector_56);
                    vector_60 = mm_mul_ps(vector_58, (Vec128)mp3_block_16c040);
                    vector_61 = mm_mul_ps(mm_sub_ps(*(Vec128 *)(value_4 + 4 * value_5 + 216), vector_56), (Vec128)mp3_block_16bab0);
                    vector_216 = mm_add_ps(vector_57, vector_59);
                    vector_224 = mm_mul_ps(mm_sub_ps(vector_59, vector_57), (Vec128)mp3_block_16c250);
                    vector_232 = mm_add_ps(vector_60, vector_61);
                    vector_240 = mm_mul_ps(mm_sub_ps(vector_61, vector_60), (Vec128)mp3_block_16c250);
                    vector_62 = *(Vec128 *)(value_4 + 4 * value_5 + 1440);
                    vector_63 = *(Vec128 *)(value_4 + 4 * value_5 + 1944);
                    vector_64 = mm_add_ps(*(Vec128 *)(value_4 + 4 * value_5 + 792), vector_62);
                    vector_65 = mm_sub_ps(*(Vec128 *)(value_4 + 4 * value_5 + 792), vector_62);
                    vector_66 = mm_add_ps(*(Vec128 *)(value_4 + 4 * value_5 + 288), vector_63);
                    vector_67 = mm_mul_ps(vector_65, (Vec128)mp3_block_16b8a0);
                    vector_68 = mm_mul_ps(mm_sub_ps(*(Vec128 *)(value_4 + 4 * value_5 + 288), vector_63), (Vec128)mp3_block_16bc90);
                    vector_217 = mm_add_ps(vector_64, vector_66);
                    vector_225 = mm_mul_ps(mm_sub_ps(vector_66, vector_64), (Vec128)mp3_block_16c2b0);
                    vector_233 = mm_add_ps(vector_67, vector_68);
                    vector_241 = mm_mul_ps(mm_sub_ps(vector_68, vector_67), (Vec128)mp3_block_16c2b0);
                    vector_69 = *(Vec128 *)(value_4 + 4 * value_5 + 1512);
                    vector_70 = *(Vec128 *)(value_4 + 4 * value_5 + 1872);
                    vector_71 = mm_add_ps(*(Vec128 *)(value_4 + 4 * value_5 + 720), vector_69);
                    vector_72 = mm_sub_ps(*(Vec128 *)(value_4 + 4 * value_5 + 720), vector_69);
                    vector_73 = mm_add_ps(*(Vec128 *)(value_4 + 4 * value_5 + 360), vector_70);
                    vector_74 = mm_mul_ps(vector_72, (Vec128)mp3_block_16b1e0);
                    vector_75 = mm_mul_ps(mm_sub_ps(*(Vec128 *)(value_4 + 4 * value_5 + 360), vector_70), (Vec128)mp3_block_16b910);
                    vector_218 = mm_add_ps(vector_71, vector_73);
                    vector_226 = mm_mul_ps(mm_sub_ps(vector_73, vector_71), (Vec128)mp3_block_16bca0);
                    vector_234 = mm_add_ps(vector_74, vector_75);
                    vector_242 = mm_mul_ps(mm_sub_ps(vector_75, vector_74), (Vec128)mp3_block_16bca0);
                    vector_76 = *(Vec128 *)(value_4 + 4 * value_5 + 1584);
                    vector_77 = *(Vec128 *)(value_4 + 4 * value_5 + 1800);
                    vector_78 = mm_add_ps(*(Vec128 *)(value_4 + 4 * value_5 + 648), vector_76);
                    vector_79 = mm_sub_ps(*(Vec128 *)(value_4 + 4 * value_5 + 648), vector_76);
                    vector_80 = mm_add_ps(*(Vec128 *)(value_4 + 4 * value_5 + 432), vector_77);
                    vector_81 = mm_mul_ps(vector_79, (Vec128)mp3_block_16bac0);
                    vector_82 = mm_mul_ps(mm_sub_ps(*(Vec128 *)(value_4 + 4 * value_5 + 432), vector_77), (Vec128)mp3_block_16b650);
                    vector_219 = mm_add_ps(vector_78, vector_80);
                    vector_227 = mm_mul_ps(mm_sub_ps(vector_80, vector_78), (Vec128)mp3_block_16b9b0);
                    vector_235 = mm_add_ps(vector_81, vector_82);
                    vector_243 = mm_mul_ps(mm_sub_ps(vector_82, vector_81), (Vec128)mp3_block_16b9b0);
                    vector_83 = *(Vec128 *)(value_4 + 4 * value_5 + 1656);
                    vector_84 = *(Vec128 *)(value_4 + 4 * value_5 + 1728);
                    vector_85 = mm_add_ps(*(Vec128 *)(value_4 + 4 * value_5 + 576), vector_83);
                    vector_86 = mm_sub_ps(*(Vec128 *)(value_4 + 4 * value_5 + 576), vector_83);
                    vector_87 = mm_add_ps(*(Vec128 *)(value_4 + 4 * value_5 + 504), vector_84);
                    vector_88 = mm_sub_ps(*(Vec128 *)(value_4 + 4 * value_5 + 504), vector_84);
                    vector_220 = mm_add_ps(vector_85, vector_87);
                    vector_89 = mm_mul_ps(vector_86, (Vec128)mp3_block_16c350);
                    vector_90 = mm_mul_ps(vector_88, (Vec128)mp3_block_16bf80);
                    vector_228 = mm_mul_ps(mm_sub_ps(vector_87, vector_85), (Vec128)mp3_block_16b660);
                    vector_236 = mm_add_ps(vector_89, vector_90);
                    vector_244 = mm_mul_ps(mm_sub_ps(vector_90, vector_89), (Vec128)mp3_block_16b660);
                    value_6 = value_4 + 4 * value_5;
                    value_7 = 0;
                    do {
                        vector_91 = vector_4;
                        vector_92 = vector_3;
                        vector_93 = vector_2;
                        vector_94 = vector_1;
                        vector_95 = *(Vec128 *)((char *)&vector_217 + value_7);
                        vector_96 = *(Vec128 *)((char *)&vector_218 + value_7);
                        vector_97 = *(Vec128 *)((char *)&vector_219 + value_7);
                        vector_98 = *(Vec128 *)((char *)&vector_220 + value_7);
                        vector_99 = mm_sub_ps(*(Vec128 *)((char *)&vector_213 + value_7), vector_98);
                        vector_100 = mm_add_ps(*(Vec128 *)((char *)&vector_213 + value_7), vector_98);
                        vector_101 = mm_sub_ps(*(Vec128 *)((char *)&vector_214 + value_7), vector_97);
                        vector_102 = mm_add_ps(*(Vec128 *)((char *)&vector_214 + value_7), vector_97);
                        vector_103 = mm_sub_ps(*(Vec128 *)((char *)&vector_215 + value_7), vector_96);
                        vector_104 = mm_add_ps(*(Vec128 *)((char *)&vector_215 + value_7), vector_96);
                        vector_105 = mm_sub_ps(*(Vec128 *)((char *)&vector_216 + value_7), vector_95);
                        vector_106 = mm_add_ps(*(Vec128 *)((char *)&vector_216 + value_7), vector_95);
                        vector_107 = mm_sub_ps(vector_100, vector_106);
                        vector_108 = mm_add_ps(vector_106, vector_100);
                        vector_109 = mm_sub_ps(vector_102, vector_104);
                        vector_110 = mm_add_ps(vector_104, vector_102);
                        *(Vec128 *)((char *)&vector_213 + value_7) = mm_add_ps(vector_110, vector_108);
                        *(Vec128 *)((char *)&vector_217 + value_7) = mm_mul_ps(mm_sub_ps(vector_108, vector_110), vector_6);
                        vector_111 = mm_add_ps(vector_105, vector_103);
                        vector_112 = mm_mul_ps(mm_add_ps(vector_103, vector_101), vector_6);
                        vector_113 = mm_add_ps(vector_101, vector_99);
                        vector_114 = mm_sub_ps(vector_111, mm_mul_ps(vector_113, vector_7));
                        vector_115 = mm_add_ps(mm_mul_ps(vector_114, (Vec128)mp3_block_16b260), vector_113);
                        vector_116 = mm_sub_ps(vector_99, vector_112);
                        vector_117 = mm_add_ps(vector_112, vector_99);
                        vector_118 = mm_add_ps(vector_117, vector_115);
                        vector_119 = mm_sub_ps(vector_117, vector_115);
                        vector_120 = mm_sub_ps(vector_114, mm_mul_ps(vector_115, vector_7));
                        vector_1 = vector_94;
                        vector_2 = vector_93;
                        vector_3 = vector_92;
                        vector_4 = vector_91;
                        vector_121 = (Vec128)mp3_block_16bb80;
                        vector_122 = mm_mul_ps(mm_add_ps(vector_109, vector_107), vector_6);
                        *(Vec128 *)((char *)&vector_214 + value_7) = mm_mul_ps(vector_118, vector_1);
                        *(Vec128 *)((char *)&vector_215 + value_7) = mm_mul_ps(mm_add_ps(vector_107, vector_122), vector_2);
                        *(Vec128 *)((char *)&vector_216 + value_7) = mm_mul_ps(mm_sub_ps(vector_116, vector_120), vector_3);
                        *(Vec128 *)((char *)&vector_218 + value_7) = mm_mul_ps(mm_add_ps(vector_116, vector_120), vector_4);
                        *(Vec128 *)((char *)&vector_219 + value_7) = mm_mul_ps(mm_sub_ps(vector_107, vector_122), vector_5);
                        *(Vec128 *)((char *)&vector_220 + value_7) = mm_mul_ps(vector_119, vector_121);
                        value_7 += 128;
                    } while ((uint32)value_7 != 512);
                    vector_123 = vector_238;
                    vector_124 = mm_add_ps(vector_237, vector_238);
                    if ((int64)value_5 > (int)value_1 - 3) {
                        mm_storel_ps((double *)value_6, vector_213);
                        mm_storel_ps((double *)(value_6 + 72), mm_add_ps(vector_229, vector_124));
                        vector_8 = vector_222;
                        mm_storel_ps((double *)(value_6 + 144), mm_add_ps(vector_221, vector_222));
                        vector_9 = vector_230;
                        mm_storel_ps((double *)(value_6 + 216), mm_add_ps(vector_124, vector_230));
                        vector_10 = vector_239;
                        vector_11 = mm_add_ps(vector_123, vector_239);
                        AT(uint64, value_6, 288) = vector_214.m128_u64[0];
                        mm_storel_ps((double *)(value_6 + 360), mm_add_ps(vector_9, vector_11));
                        vector_12 = vector_223;
                        mm_storel_ps((double *)(value_6 + 432), mm_add_ps(vector_8, vector_223));
                        vector_13 = vector_231;
                        mm_storel_ps((double *)(value_6 + 504), mm_add_ps(vector_11, vector_231));
                        vector_14 = vector_240;
                        vector_15 = mm_add_ps(vector_10, vector_240);
                        AT(uint64, value_6, 576) = vector_215.m128_u64[0];
                        mm_storel_ps((double *)(value_6 + 648), mm_add_ps(vector_13, vector_15));
                        vector_16 = vector_224;
                        mm_storel_ps((double *)(value_6 + 720), mm_add_ps(vector_12, vector_224));
                        vector_17 = vector_232;
                        mm_storel_ps((double *)(value_6 + 792), mm_add_ps(vector_15, vector_232));
                        vector_18 = vector_241;
                        vector_19 = mm_add_ps(vector_14, vector_241);
                        AT(uint64, value_6, 864) = vector_216.m128_u64[0];
                        mm_storel_ps((double *)(value_6 + 936), mm_add_ps(vector_17, vector_19));
                        vector_20 = vector_225;
                        mm_storel_ps((double *)(value_6 + 1008), mm_add_ps(vector_16, vector_225));
                        vector_21 = vector_233;
                        mm_storel_ps((double *)(value_6 + 1080), mm_add_ps(vector_19, vector_233));
                        vector_22 = vector_242;
                        vector_23 = mm_add_ps(vector_18, vector_242);
                        AT(uint64, value_6, 1152) = vector_217.m128_u64[0];
                        mm_storel_ps((double *)(value_6 + 1224), mm_add_ps(vector_21, vector_23));
                        vector_24 = vector_226;
                        mm_storel_ps((double *)(value_6 + 1296), mm_add_ps(vector_20, vector_226));
                        vector_25 = vector_234;
                        mm_storel_ps((double *)(value_6 + 1368), mm_add_ps(vector_23, vector_234));
                        vector_26 = vector_243;
                        vector_27 = mm_add_ps(vector_22, vector_243);
                        AT(uint64, value_6, 1440) = vector_218.m128_u64[0];
                        mm_storel_ps((double *)(value_6 + 1512), mm_add_ps(vector_25, vector_27));
                        vector_28 = vector_227;
                        mm_storel_ps((double *)(value_6 + 1584), mm_add_ps(vector_24, vector_227));
                        vector_29 = vector_235;
                        mm_storel_ps((double *)(value_6 + 1656), mm_add_ps(vector_27, vector_235));
                        vector_30 = vector_244;
                        vector_31 = mm_add_ps(vector_26, vector_244);
                        AT(uint64, value_6, 1728) = vector_219.m128_u64[0];
                        mm_storel_ps((double *)(value_6 + 1800), mm_add_ps(vector_29, vector_31));
                        vector_32 = vector_228;
                        mm_storel_ps((double *)(value_6 + 1872), mm_add_ps(vector_28, vector_228));
                        vector_33 = vector_236;
                        mm_storel_ps((double *)(value_6 + 1944), mm_add_ps(vector_31, vector_236));
                        AT(uint64, value_6, 2016) = vector_220.m128_u64[0];
                        mm_storel_ps((double *)(value_6 + 2088), mm_add_ps(vector_33, vector_30));
                        mm_storel_ps((double *)(value_6 + 2160), vector_32);
                        mm_storel_ps((double *)(value_6 + 2232), vector_30);
                    } else {
                        *(Vec128 *)value_6 = vector_213;
                        AT(Vec128, value_6, 72) = mm_add_ps(vector_229, vector_124);
                        vector_125 = vector_222;
                        AT(Vec128, value_6, 144) = mm_add_ps(vector_221, vector_222);
                        vector_126 = vector_230;
                        AT(Vec128, value_6, 216) = mm_add_ps(vector_124, vector_230);
                        vector_127 = vector_239;
                        vector_128 = mm_add_ps(vector_123, vector_239);
                        AT(Vec128, value_6, 288) = vector_214;
                        AT(Vec128, value_6, 360) = mm_add_ps(vector_126, vector_128);
                        vector_129 = vector_223;
                        AT(Vec128, value_6, 432) = mm_add_ps(vector_125, vector_223);
                        vector_130 = vector_231;
                        AT(Vec128, value_6, 504) = mm_add_ps(vector_128, vector_231);
                        vector_131 = vector_240;
                        vector_132 = mm_add_ps(vector_127, vector_240);
                        AT(Vec128, value_6, 576) = vector_215;
                        AT(Vec128, value_6, 648) = mm_add_ps(vector_130, vector_132);
                        vector_133 = vector_224;
                        AT(Vec128, value_6, 720) = mm_add_ps(vector_129, vector_224);
                        vector_134 = vector_232;
                        AT(Vec128, value_6, 792) = mm_add_ps(vector_132, vector_232);
                        vector_135 = vector_241;
                        vector_136 = mm_add_ps(vector_131, vector_241);
                        AT(Vec128, value_6, 864) = vector_216;
                        AT(Vec128, value_6, 936) = mm_add_ps(vector_134, vector_136);
                        vector_137 = vector_225;
                        AT(Vec128, value_6, 1008) = mm_add_ps(vector_133, vector_225);
                        vector_138 = vector_233;
                        AT(Vec128, value_6, 1080) = mm_add_ps(vector_136, vector_233);
                        vector_139 = vector_242;
                        vector_140 = mm_add_ps(vector_135, vector_242);
                        AT(Vec128, value_6, 1152) = vector_217;
                        AT(Vec128, value_6, 1224) = mm_add_ps(vector_138, vector_140);
                        vector_141 = vector_226;
                        AT(Vec128, value_6, 1296) = mm_add_ps(vector_137, vector_226);
                        vector_142 = vector_234;
                        AT(Vec128, value_6, 1368) = mm_add_ps(vector_140, vector_234);
                        vector_143 = vector_243;
                        vector_144 = mm_add_ps(vector_139, vector_243);
                        AT(Vec128, value_6, 1440) = vector_218;
                        AT(Vec128, value_6, 1512) = mm_add_ps(vector_142, vector_144);
                        vector_145 = vector_227;
                        AT(Vec128, value_6, 1584) = mm_add_ps(vector_141, vector_227);
                        vector_146 = vector_235;
                        AT(Vec128, value_6, 1656) = mm_add_ps(vector_144, vector_235);
                        vector_147 = vector_244;
                        vector_148 = mm_add_ps(vector_143, vector_244);
                        AT(Vec128, value_6, 1728) = vector_219;
                        AT(Vec128, value_6, 1800) = mm_add_ps(vector_146, vector_148);
                        vector_149 = vector_228;
                        AT(Vec128, value_6, 1872) = mm_add_ps(vector_145, vector_228);
                        vector_150 = vector_236;
                        AT(Vec128, value_6, 1944) = mm_add_ps(vector_148, vector_236);
                        AT(Vec128, value_6, 2016) = vector_220;
                        AT(Vec128, value_6, 2088) = mm_add_ps(vector_150, vector_147);
                        AT(Vec128, value_6, 2160) = vector_149;
                        AT(Vec128, value_6, 2232) = vector_147;
                    }
                    value_5 += 4LL;
                } while (value_5 < (uint32)value_1);
            }
            ++value_3;
        } while (value_3 != (uint32)arg_4);
    }
    value_70 = arg_1;
    memcpy_import();
    memset();
    value_69 = value_1;
    value_8 = value_2;
    if ((int)value_1 > 0) {
        value_47 = (int)value_2 - 1LL;
        value_9 = 576 * (int)value_2 - 576;
        value_50 = (uint32)value_69;
        value_58 = 2LL * (int)value_2;
        value_10 = 126LL * (int)value_2;
        value_49 = 32 * (int)value_2;
        value_51 = 4 * value_49;
        value_11 = ((int64)(int)value_2 << 7) - 2;
        value_12 = 66LL * (int)value_2;
        value_13 = 68LL * (int)value_2 - 2;
        value_14 = 62LL * (int)value_2;
        value_15 = 2LL * (int)value_8 - 2 + 2LL * (int)value_8;
        value_16 = value_14 + 2LL * (int)value_8 - 2;
        value_17 = value_9 + 271;
        value_18 = value_71 + 4324;
        value_48 = 576 * (int)value_8 - 576;
        value_19 = value_9 + 307;
        value_20 = 1084;
        value_68 = 1228;
        pointer_9 = (float *)(2LL * (int)value_8);
        value_21 = 0;
        value_46 = value_8;
        value_57 = arg_5;
        do {
            value_60 = value_14;
            value_61 = value_12;
            value_59 = value_11;
            value_64 = value_16;
            value_63 = value_15;
            value_65 = value_17;
            value_66 = value_19;
            value_67 = value_20;
            pointer_8 = (uint32 *)value_18;
            value_62 = value_13;
            pointer_7 = (int16 *)value_10;
            value_22 = value_8;
            pointer_1 = (uint32 *)(value_56 + 4 * value_21);
            value_23 = value_49;
            pointer_10 = (int16 *)(arg_5 + 2 * value_49 * value_21);
            value_24 = value_21 << 8;
            pointer_2 = &pointer_10[value_47];
            value_25 = value_71;
            *(uint32 *)(value_71 + value_24 + 4080) = pointer_1[288];
            value_26 = value_48;
            *(uint32 *)(value_25 + value_24 + 4084) = pointer_1[value_48 + 288];
            *(uint32 *)(value_25 + value_24 + 4088) = *pointer_1;
            *(uint32 *)(value_25 + value_24 + 4092) = pointer_1[value_26];
            *(uint32 *)(value_25 + value_24 + 4336) = pointer_1[289];
            *(uint32 *)(value_25 + value_24 + 4340) = pointer_1[value_26 + 289];
            value_45 = value_21;
            *(uint32 *)(value_25 + value_24 + 4344) = pointer_1[1];
            *(uint64 *)&amount_2 = (uint32)pointer_1[value_26 + 1];
            *(uint32 *)(value_25 + value_24 + 4348) = LOW32(amount_2);
            pointer_11 = (float *)(value_25 + (value_21 << 8) + 240);
            mp3d_synth_scale_sample(pointer_2, value_8, (float *)(value_25 + (value_21 << 8) + 244), amount_2);
            mp3d_synth_scale_sample(&pointer_2[value_23], value_22, (float *)(value_25 + (value_21 << 8) + 500), amount_2);
            pointer_3 = pointer_10;
            mp3d_synth_scale_sample(pointer_10, value_22, pointer_11, amount_2);
            mp3d_synth_scale_sample(&pointer_3[value_23], value_22, (float *)(value_25 + (value_21 << 8) + 496), amount_2);
            vector_151 = (Vec128)mp3_block_16c460;
            vector_152 = (Vec128)mp3_block_16bea0;
            value_27 = value_68;
            value_28 = value_66;
            pointer_4 = pointer_8;
            value_29 = value_67;
            value_30 = value_65;
            value_31 = value_63;
            pointer_11 = pointer_9;
            value_32 = value_64;
            value_52 = value_60;
            value_53 = value_62;
            value_54 = value_61;
            value_55 = value_59;
            pointer_5 = pointer_7;
            value_33 = 0;
            do {
                pointer_10 = pointer_5;
                value_44 = value_29;
                value_43 = value_30;
                value_34 = value_56;
                *(pointer_4 - 65) = *(uint32 *)(value_56 + value_27 - 4);
                *(pointer_4 - 64) = *(uint32 *)(value_34 + 4 * value_28 - 4);
                *(pointer_4 - 63) = AT(uint32, value_34, value_27);
                *(pointer_4 - 62) = *(uint32 *)(value_34 + 4 * value_28);
                *(pointer_4 - 1) = AT(uint32, value_34, value_29);
                *pointer_4 = *(uint32 *)(value_34 + 4 * value_30);
                *(pointer_4 - 127) = *(uint32 *)(value_34 + value_29 - 4);
                *(pointer_4 - 126) = *(uint32 *)(value_34 + 4 * value_30 - 4);
                vector_153 = mm_shuffle_ps((Vec128) * (uint32 *)((char *)&mp3_data_1861d0 + value_33),
                                           (Vec128) * (uint32 *)((char *)&mp3_data_1861d0 + value_33), 0);
                vector_154 = mm_shuffle_ps((Vec128) * (uint32 *)((char *)&mp3_data_1861d0 + value_33 + 4),
                                           (Vec128) * (uint32 *)((char *)&mp3_data_1861d0 + value_33 + 4), 0);
                vector_155 = *(Vec128 *)(pointer_4 - 1025);
                vector_156 = *(Vec128 *)(pointer_4 - 961);
                vector_157 = mm_mul_ps(*(Vec128 *)(pointer_4 - 65), vector_154);
                vector_158 = *(Vec128 *)(pointer_4 - 897);
                vector_159 = mm_mul_ps(*(Vec128 *)(pointer_4 - 65), vector_153);
                vector_160 = mm_shuffle_ps((Vec128) * (uint32 *)((char *)&mp3_data_1861d0 + value_33 + 8),
                                           (Vec128) * (uint32 *)((char *)&mp3_data_1861d0 + value_33 + 8), 0);
                vector_161 = mm_mul_ps(vector_153, vector_155);
                vector_162 = mm_shuffle_ps((Vec128) * (uint32 *)((char *)&mp3_data_1861d0 + value_33 + 12),
                                           (Vec128) * (uint32 *)((char *)&mp3_data_1861d0 + value_33 + 12), 0);
                vector_163 = mm_mul_ps(vector_154, vector_155);
                vector_164 = mm_mul_ps(*(Vec128 *)(pointer_4 - 129), vector_162);
                vector_165 = mm_mul_ps(*(Vec128 *)(pointer_4 - 129), vector_160);
                vector_166 = mm_mul_ps(vector_160, vector_156);
                vector_167 = mm_shuffle_ps((Vec128) * (uint32 *)((char *)&mp3_data_1861d0 + value_33 + 16),
                                           (Vec128) * (uint32 *)((char *)&mp3_data_1861d0 + value_33 + 16), 0);
                vector_168 = mm_shuffle_ps((Vec128) * (uint32 *)((char *)&mp3_data_1861d0 + value_33 + 20),
                                           (Vec128) * (uint32 *)((char *)&mp3_data_1861d0 + value_33 + 20), 0);
                vector_169 = mm_mul_ps(vector_162, vector_156);
                vector_170 = mm_mul_ps(*(Vec128 *)(pointer_4 - 193), vector_168);
                vector_171 = mm_add_ps(vector_161, vector_157);
                vector_172 = mm_mul_ps(*(Vec128 *)(pointer_4 - 193), vector_167);
                vector_173 = mm_mul_ps(vector_167, vector_158);
                vector_174 = mm_mul_ps(vector_168, vector_158);
                vector_175 = mm_sub_ps(vector_159, vector_163);
                vector_176 = mm_shuffle_ps((Vec128) * (uint32 *)((char *)&mp3_data_1861d0 + value_33 + 24),
                                           (Vec128) * (uint32 *)((char *)&mp3_data_1861d0 + value_33 + 24), 0);
                vector_177 = mm_add_ps(vector_166, vector_164);
                vector_178 = mm_shuffle_ps((Vec128) * (uint32 *)((char *)&mp3_data_1861d0 + value_33 + 28),
                                           (Vec128) * (uint32 *)((char *)&mp3_data_1861d0 + value_33 + 28), 0);
                vector_179 = *(Vec128 *)(pointer_4 - 833);
                vector_180 = mm_sub_ps(vector_169, vector_165);
                vector_181 = mm_mul_ps(*(Vec128 *)(pointer_4 - 257), vector_178);
                vector_182 = mm_mul_ps(*(Vec128 *)(pointer_4 - 257), vector_176);
                vector_183 = mm_add_ps(vector_173, vector_170);
                vector_184 = mm_mul_ps(vector_176, vector_179);
                vector_185 = mm_mul_ps(vector_178, vector_179);
                vector_186 = mm_sub_ps(vector_172, vector_174);
                vector_187 = mm_shuffle_ps((Vec128) * (uint32 *)((char *)&mp3_data_1861d0 + value_33 + 32),
                                           (Vec128) * (uint32 *)((char *)&mp3_data_1861d0 + value_33 + 32), 0);
                vector_188 = mm_shuffle_ps((Vec128) * (uint32 *)((char *)&mp3_data_1861d0 + value_33 + 36),
                                           (Vec128) * (uint32 *)((char *)&mp3_data_1861d0 + value_33 + 36), 0);
                vector_189 = *(Vec128 *)(pointer_4 - 769);
                vector_190 = mm_sub_ps(vector_185, vector_182);
                vector_191 = mm_mul_ps(*(Vec128 *)(pointer_4 - 321), vector_187);
                vector_192 = mm_add_ps(mm_mul_ps(vector_187, vector_189), mm_mul_ps(*(Vec128 *)(pointer_4 - 321), vector_188));
                vector_193 = mm_sub_ps(vector_191, mm_mul_ps(vector_188, vector_189));
                vector_194 = mm_add_ps(vector_177, vector_171);
                vector_195 = mm_shuffle_ps((Vec128) * (uint32 *)((char *)&mp3_data_1861d0 + value_33 + 40),
                                           (Vec128) * (uint32 *)((char *)&mp3_data_1861d0 + value_33 + 40), 0);
                vector_196 = mm_shuffle_ps((Vec128) * (uint32 *)((char *)&mp3_data_1861d0 + value_33 + 44),
                                           (Vec128) * (uint32 *)((char *)&mp3_data_1861d0 + value_33 + 44), 0);
                vector_197 = mm_add_ps(vector_180, vector_175);
                vector_198 = *(Vec128 *)(pointer_4 - 705);
                vector_199 = mm_mul_ps(*(Vec128 *)(pointer_4 - 385), vector_195);
                vector_200 = mm_add_ps(vector_186, vector_197);
                vector_201 = mm_add_ps(mm_mul_ps(vector_195, vector_198), mm_mul_ps(*(Vec128 *)(pointer_4 - 385), vector_196));
                vector_202 = mm_sub_ps(mm_mul_ps(vector_196, vector_198), vector_199);
                vector_203 = mm_add_ps(mm_add_ps(vector_184, vector_181), mm_add_ps(vector_183, vector_194));
                vector_204 = mm_shuffle_ps((Vec128) * (uint32 *)((char *)&mp3_data_1861d0 + value_33 + 48),
                                           (Vec128) * (uint32 *)((char *)&mp3_data_1861d0 + value_33 + 48), 0);
                vector_205 = mm_shuffle_ps((Vec128) * (uint32 *)((char *)&mp3_data_1861d0 + value_33 + 52),
                                           (Vec128) * (uint32 *)((char *)&mp3_data_1861d0 + value_33 + 52), 0);
                vector_206 = *(Vec128 *)(pointer_4 - 641);
                vector_207 = mm_mul_ps(*(Vec128 *)(pointer_4 - 449), vector_204);
                vector_208 = mm_add_ps(mm_mul_ps(vector_204, vector_206), mm_mul_ps(*(Vec128 *)(pointer_4 - 449), vector_205));
                vector_209 = mm_sub_ps(vector_207, mm_mul_ps(vector_205, vector_206));
                vector_210 = mm_shuffle_ps((Vec128) * (uint32 *)((char *)&mp3_data_1861d0 + value_33 + 56),
                                           (Vec128) * (uint32 *)((char *)&mp3_data_1861d0 + value_33 + 56), 0);
                vector_211 = mm_shuffle_ps((Vec128) * (uint32 *)((char *)&mp3_data_1861d0 + value_33 + 60),
                                           (Vec128) * (uint32 *)((char *)&mp3_data_1861d0 + value_33 + 60), 0);
                vector_212 = mm_packs_epi32(
                    mm_cvtps_epi32(mm_max_ps(
                        mm_min_ps(mm_add_ps(mm_sub_ps(mm_mul_ps(vector_211, *(Vec128 *)(pointer_4 - 577)),
                                                      mm_mul_ps(*(Vec128 *)(pointer_4 - 513), vector_210)),
                                            mm_add_ps(vector_209,
                                                      mm_add_ps(vector_202, mm_add_ps(vector_193, mm_add_ps(vector_190, vector_200))))),
                                  vector_152),
                        vector_151)),
                    mm_cvtps_epi32(
                        mm_max_ps(mm_min_ps(mm_add_ps(mm_add_ps(mm_mul_ps(vector_210, *(Vec128 *)(pointer_4 - 577)),
                                                                mm_mul_ps(*(Vec128 *)(pointer_4 - 513), vector_211)),
                                                      mm_add_ps(vector_208, mm_add_ps(vector_201, mm_add_ps(vector_192, vector_203)))),
                                            vector_152),
                                  vector_151)));
                value_35 = value_57;
                AT(uint16, value_57, value_31) = mm_extract_epi16(vector_212, 1);
                AT(uint16, value_35, value_32) = mm_extract_epi16(vector_212, 5);
                pointer_6 = pointer_11;
                *(uint16 *)((char *)pointer_11 + value_35) = mm_cvtsi128_si32(vector_212);
                value_36 = value_27;
                value_37 = value_52;
                AT(uint16, value_35, value_52) = mm_extract_epi16(vector_212, 4);
                value_38 = value_53;
                AT(uint16, value_35, value_53) = mm_extract_epi16(vector_212, 3);
                value_39 = value_55;
                AT(uint16, value_35, value_55) = mm_extract_epi16(vector_212, 7);
                value_40 = value_54;
                AT(uint16, value_35, value_54) = mm_extract_epi16(vector_212, 2);
                *(int16 *)((char *)pointer_10 + value_35) = mm_extract_epi16(vector_212, 6);
                value_33 += 64;
                pointer_5 = &pointer_10[value_58 / 0xFFFFFFFFFFFFFFFELL];
                value_55 = value_39 - value_58;
                value_54 = value_58 + value_40;
                value_53 = value_58 + value_38;
                value_52 = value_37 - value_58;
                value_32 -= value_58;
                pointer_11 = (float *)((char *)pointer_6 + value_58);
                value_30 = value_43 - 18;
                value_29 = value_44 - 72;
                value_31 += value_58;
                pointer_4 -= 4;
                value_28 += 18;
                value_27 = value_36 + 72;
            } while (value_33 != 960);
            value_21 = value_45 + 2;
            value_10 = (int64)&pointer_7[(uint64)value_51 / 2];
            value_11 = value_51 + value_59;
            value_12 = value_51 + value_61;
            value_13 = value_51 + value_62;
            value_14 = value_51 + value_60;
            value_16 = value_51 + value_64;
            pointer_9 = (float *)((char *)pointer_9 + value_51);
            value_15 = value_51 + value_63;
            value_17 = value_65 + 2;
            value_20 = value_67 + 8;
            value_18 = (int64)(pointer_8 + 128);
            value_19 = value_66 + 2;
            value_68 += 8;
            LOW32(value_8) = value_46;
            arg_5 = value_57;
        } while (value_45 + 2 < value_50);
    }
    if ((uint32)value_8 != 1)
        return memcpy_import();
    result = value_71 + 4LL * (uint32)((uint32)value_69 << 6) + 40;
    value_41 = -12;
    value_42 = value_70;
    do {
        *(uint32 *)(value_42 + 4 * value_41 + 48) = *(uint32 *)(result + 4 * value_41 + 8);
        *(uint32 *)(value_42 + 4 * value_41 + 56) = *(uint32 *)(result + 4 * value_41 + 16);
        *(uint32 *)(value_42 + 4 * value_41 + 64) = *(uint32 *)(result + 4 * value_41 + 24);
        *(uint32 *)(value_42 + 4 * value_41 + 72) = *(uint32 *)(result + 4 * value_41 + 32);
        *(uint32 *)(value_42 + 4 * value_41 + 80) = *(uint32 *)(result + 4 * value_41 + 40);
        *(uint32 *)(value_42 + 4 * value_41 + 88) = *(uint32 *)(result + 4 * value_41 + 48);
        value_41 += 12LL;
    } while (value_41 < 0x3B4);
    return result;
}

// Parses RIFF, tags and Xing or VBRI headers before decoding an MP3 file.
int64 mp3dec_iterate_start_info(uint8 *pointer_1, uint64 arg_1, uint128 *pointer_2) {
    uint64 value_1, value_2, value_5, value_6, value_7, value_8, value_13, value_14, value_16, value_18, value_26, value_27, value_29,
        value_30;
    uint64 value_32, value_33, value_35, value_36, value_40, value_41, value_42, value_43, value_44;
    int64 value_3, value_4, value_9, value_10, value_11, value_12, value_19, value_20, value_21, value_22, value_24, value_25;
    int memcmp_2, memcmp_3, value_28, value_34, value_37, value_38, value_39;
    bool value_15, value_17, value_31;
    uint32 value_23;
    int128 wide_1, wide_2, wide_3;
    uint8 *pointer_3;
    uint8 *pointer_4;
    uint8 *pointer_5;
    uint128 *pointer_6;
    uint8 buffer_1[6668];
    uint32 buffer_2[4];
    uint128 *pointer_7;
    uint8 *pointer_8;

    pointer_8 = pointer_1;
    value_41 = arg_1;
    if (!pointer_1)
        goto LABEL_87;
    value_1 = arg_1;
    pointer_3 = pointer_1;
    if (arg_1 < 0xC) {
        value_2 = arg_1;
    LABEL_4:
        value_1 = value_2;
        if (value_2 >= 0xA)
            goto LABEL_8;
        goto LABEL_21;
    }
    if (!(uint32)memcmp() && !(uint32)memcmp()) {
        value_16 = arg_1 - 12;
        if (arg_1 - 12 >= 8) {
            pointer_7 = pointer_2;
            pointer_5 = pointer_1 + 12;
            value_17 = 0;
            while (1) {
                value_2 = *((uint32 *)pointer_5 + 1);
                if (value_16 - 8 < value_2)
                    value_2 = value_16 - 8;
                if (!(uint32)memcmp() && value_2 >= 2)
                    value_17 = *((uint16 *)pointer_5 + 4) == 85;
                if (!(uint32)memcmp())
                    break;
                value_18 = value_2 + (value_2 & 1) + 8;
                if (value_16 < value_18)
                    value_18 = value_16;
                pointer_5 += value_18;
                value_16 -= value_18;
                LOW32(value_6) = 0;
                if (value_16 < 8)
                    return (uint32)value_6;
            }
            pointer_3 = pointer_5 + 8;
            pointer_8 = pointer_3;
            value_41 = value_2;
            pointer_2 = pointer_7;
            if (value_17)
                goto LABEL_4;
        }
    LABEL_87:
        LOW32(value_6) = 0;
        return (uint32)value_6;
    }
LABEL_8:
    while (!(uint32)memcmp()) {
        value_3 = pointer_3[9] & 0x7F;
        value_4 = value_3 + (((pointer_3[6] & 0x7F) << 21) | ((pointer_3[7] & 0x7F) << 14) | ((uint8)(pointer_3[8] & 0x7F) << 7)) + 10;
        if ((pointer_3[5] & 0x10) == 0)
            value_4 = value_3 + (((pointer_3[6] & 0x7F) << 21) | ((pointer_3[7] & 0x7F) << 14) | ((uint8)(pointer_3[8] & 0x7F) << 7));
        value_5 = value_4 + 10;
        if (value_1 < value_5)
            value_5 = value_1;
        pointer_3 += value_5;
        value_1 -= value_5;
        if (value_1 <= 9) {
            pointer_8 = pointer_3;
        LABEL_15:
            value_41 = value_1;
            goto LABEL_21;
        }
    }
    pointer_8 = pointer_3;
    value_41 = value_1;
    if (value_1 < 0x80) {
    LABEL_19:
        if (value_1 < 0x20)
            goto LABEL_21;
        goto LABEL_20;
    }
    if (!(uint32)memcmp()) {
        value_1 -= 128LL;
        value_41 = value_1;
        goto LABEL_19;
    }
LABEL_20:
    if (!(uint32)memcmp()) {
        value_14 = *(uint32 *)&pointer_3[value_1 - 20] + (uint64)(((uint8)pointer_3[value_1 - 9] >> 2) & 0xFFFFFFE0);
        if (value_14 >= 0x20) {
            value_15 = value_1 < value_14;
            value_1 -= value_14;
            if (!value_15)
                goto LABEL_15;
        }
    }
LABEL_21:
    wide_3 = 0;
    wide_2 = 0;
    wide_1 = 0;
    LOW32(value_6) = 0;
    memset();
    value_40 = 0;
    decode_next_mp3_block(buffer_2, &pointer_8, &value_40, buffer_1, &wide_1, 0);
    value_7 = buffer_2[0];
    if (!buffer_2[0])
        return (uint32)value_6;
    LOW32(wide_2) = value_38;
    WORD2(wide_2) = value_37;
    WORD3(wide_2) = 16;
    BYTE8(wide_2) = 0;
    HIGH32(wide_2) = value_39;
    value_8 = buffer_2[2] - (int64)buffer_2[3];
    pointer_7 = pointer_2;
    value_35 = value_40;
    value_43 = buffer_2[0];
    if (value_39 == 3) {
        pointer_4 = &pointer_3[value_40 - value_8];
        value_9 = 32;
        if (value_37 == 1)
            value_9 = 17;
        value_10 = 8LL * (value_37 != 1) + 9;
        if (value_38 >= 32000)
            value_10 = value_9;
        if ((uint32)value_8 >= 0x28 && !(uint32)memcmp()) {
            value_13 = 1;
            goto LABEL_63;
        }
        if (value_10 + 12 <= value_8) {
            value_42 = value_8;
            value_11 = value_10 | 4;
            if (!(uint32)memcmp())
                goto LABEL_54;
            memcmp_2 = memcmp();
            value_8 = value_42;
            if (!memcmp_2)
                goto LABEL_55;
        }
        if (value_10 + 14 > value_8) {
        LABEL_35:
            value_44 = 0;
            value_13 = 0;
        LABEL_65:
            value_7 = value_43;
            goto LABEL_66;
        }
        value_42 = value_8;
        value_12 = value_10 | 6;
        if ((uint32)memcmp()) {
            memcmp_3 = memcmp();
            value_11 = value_12;
            value_8 = value_42;
            if (memcmp_3)
                goto LABEL_35;
        LABEL_55:
            value_19 = value_11 + 8;
            value_13 = 1;
            if ((pointer_4[value_11 + 7] & 1) != 0 && value_11 + 12 <= value_8)
                value_13 = ((uint64)swap_bytes32(*(uint32 *)&pointer_4[value_19]) << 32) | 1;
            value_20 = (((uint8)pointer_4[value_11 + 7] << 29 >> 31) & 0x64) + 2 * (pointer_4[value_11 + 7] & 2) +
                       4 * (pointer_4[value_11 + 7] & 1) + (((uint8)pointer_4[value_11 + 7] >> 1) & 4u);
            if (value_19 + value_20 + 24 <= value_8) {
                value_21 = value_20 + value_19;
                if (pointer_4[value_21]) {
                    value_22 = (16 * (uint8)pointer_4[value_21 + 21]) | ((uint8)pointer_4[value_21 + 22] >> 4);
                    value_23 = ((pointer_4[value_21 + 22] & 0xF) << 8) | (uint8)pointer_4[value_21 + 23];
                    value_15 = value_23 < 0x211;
                    value_24 = value_23 - 529;
                    if (value_15)
                        value_24 = 0;
                    value_25 = value_22 + (value_24 << 32) + 529;
                    goto LABEL_64;
                }
            }
        LABEL_63:
            value_25 = 0;
        LABEL_64:
            value_44 = value_25;
            goto LABEL_65;
        }
        value_11 = value_12;
    LABEL_54:
        value_8 = value_42;
        goto LABEL_55;
    }
    value_44 = 0;
    value_13 = 0;
LABEL_66:
    value_26 = 0;
    value_36 = value_13;
    if ((value_13 & 1) != 0)
        value_8 = 0;
    value_42 = value_8;
    if ((value_13 & 1) == 0)
        value_26 = value_7;
    do {
        value_6 = value_26;
        decode_next_mp3_block(buffer_2, &pointer_8, &value_40, buffer_1, &wide_1, 0);
        value_26 = value_6 + buffer_2[0];
    } while (buffer_2[0]);
    value_27 = value_43 * HIGH32(value_36);
    if (value_27 > value_6) {
        value_28 = -1;
        if (value_27 - value_6 < 0xFFFFFFFF)
            value_28 = value_27 - value_6;
        HIGH32(wide_3) = value_28;
    }
    value_29 = value_35 - value_42;
    pointer_6 = pointer_7;
    if (value_6 > (uint32)value_44) {
        LOW32(wide_3) = value_44;
        value_6 -= (uint32)value_44;
    }
    value_30 = HIGH32(value_44) + (uint32)value_44;
    value_31 = value_27 <= value_30;
    value_32 = value_27 - value_30;
    if (value_31)
        value_32 = value_6;
    value_33 = value_32 - value_6;
    if (value_32 >= value_6)
        value_32 = value_6;
    if ((uint64) - (int64)value_33 > HIGH32(value_44))
        value_32 = value_6;
    *(uint64 *)&wide_1 = &pointer_3[value_29];
    value_34 = -1;
    if (value_32 < 0xFFFFFFFF)
        value_34 = value_32;
    *((uint64 *)&wide_1 + 1) = value_41 - value_29;
    DWORD1(wide_3) = value_34;
    pointer_7[1] = wide_2;
    *pointer_6 = wide_1;
    pointer_6[2] = wide_3;
    LOW8(value_6) = value_32 != 0;
    return (uint32)value_6;
}

// Finds the next frame in the buffer, decodes it and reports samples.
int64 decode_next_mp3_block(int64 arg_1, uint64 *pointer_1, uint64 *pointer_2, int64 arg_2, int64 arg_3, int64 arg_4) {
    uint64 value_1, value_2, value_4, value_6, value_7, value_8, value_10, value_11, value_14, value_17, value_18, value_23, value_25,
        value_28;
    int value_3, mp3dec_decode_frame_2, value_5, value_9, value_19, value_21;
    int64 value_12, value_13, value_16, value_22, value_24, value_26, value_27;
    bool value_15, value_20;
    char *text_1;
    uint32 *pointer_3;
    uint32 *a5a;

    value_1 = *pointer_2;
    value_2 = pointer_1[1];
    if (*pointer_2 >= value_2) {
    LABEL_33:
        value_18 = value_2 - value_1;
        if (value_2 > value_1) {
            if (a5a) {
                if (*(uint8 *)(*pointer_1 + value_1)) {
                LABEL_36:
                    *a5a += value_18;
                } else {
                    value_22 = value_1 + *pointer_1 + 1;
                    value_23 = value_2 + ~value_1;
                    value_24 = 0;
                    while (value_23 != value_24) {
                        value_25 = value_24 + 1;
                        value_15 = *(uint8 *)(value_22 + value_24++) == 0;
                        if (!value_15) {
                            if (value_25 < value_18)
                                goto LABEL_36;
                            break;
                        }
                    }
                }
            }
            *pointer_2 = value_2;
        }
        AT(uint128, arg_1, 16) = 0;
        *(uint128 *)arg_1 = 0;
        return arg_1;
    }
    pointer_3 = (uint32 *)(arg_1 + 8);
    value_3 = 0;
    while (1) {
        value_4 = value_2 - value_1;
        text_1 = (char *)0x10000LL;
        if (value_4 < 0x10000)
            text_1 = (char *)value_4;
        AT(uint128, arg_1, 16) = 0;
        *(uint128 *)arg_1 = 0;
        mp3dec_decode_frame_2 = mp3dec_decode_frame(arg_2, (float *)(*pointer_1 + value_1), (uint32)text_1, arg_4, pointer_3);
        value_5 = AT(uint32, arg_1, 20);
        if (!value_5 || (value_6 = AT(uint32, arg_1, 8), (int)value_6 <= 0)) {
            value_10 = (uint64)(text_1 - 4096);
            if (value_4 < 0x10001)
                value_10 = value_4;
            value_11 = *pointer_2;
            if (a5a && value_10) {
                if (*(uint8 *)(*pointer_1 + value_11)) {
                LABEL_18:
                    *a5a += value_10;
                } else {
                    value_16 = 0;
                    while (value_10 - 1 != value_16) {
                        value_17 = value_16 + 1;
                        value_15 = *(uint8 *)(value_11 + *pointer_1 + 1 + value_16++) == 0;
                        if (!value_15) {
                            if (value_17 < value_10)
                                goto LABEL_18;
                            break;
                        }
                    }
                }
            }
            value_1 = value_10 + value_11;
            *pointer_2 = value_1;
            ++value_3;
            goto LABEL_20;
        }
        value_7 = *pointer_2;
        value_8 = AT(int, arg_1, 12);
        value_1 = *pointer_2 + value_6;
        *pointer_2 = value_1;
        value_9 = AT(uint32, arg_3, 16);
        if (!value_9 || value_5 == value_9 && AT(uint32, arg_1, 24) == AT(uint32, arg_3, 28))
            break;
        if (a5a) {
            if (*(uint8 *)(*pointer_1 + value_7)) {
            LABEL_12:
                *a5a += value_6;
            } else {
                value_12 = value_7 + *pointer_1 + 1;
                value_13 = 0;
                while (value_6 - 1 != value_13) {
                    value_14 = value_13 + 1;
                    value_15 = *(uint8 *)(value_12 + value_13++) == 0;
                    if (!value_15) {
                        if (value_14 < value_6)
                            goto LABEL_12;
                        break;
                    }
                }
            }
        }
    LABEL_20:
        value_2 = pointer_1[1];
        if (value_1 >= value_2 || value_3 > 1)
            goto LABEL_33;
    }
    if (a5a && (uint32)value_8) {
        if (*(uint8 *)(*pointer_1 + value_7)) {
        LABEL_42:
            *a5a += value_8;
        } else {
            value_26 = value_7 + *pointer_1 + 1;
            value_27 = 0;
            while (value_8 - 1 != value_27) {
                value_28 = value_27 + 1;
                value_15 = *(uint8 *)(value_26 + value_27++) == 0;
                if (!value_15) {
                    if (value_28 < value_8)
                        goto LABEL_42;
                    break;
                }
            }
        }
    }
    value_19 = AT(uint32, arg_1, 24);
    if (value_19 == 1) {
        value_21 = 384;
    } else if (value_19 == 3) {
        value_20 = value_5 < 32000;
        value_21 = 1152;
        if (value_20)
            value_21 = 576;
    } else {
        value_21 = 1152;
    }
    *(uint32 *)arg_1 = value_21;
    AT(uint8, arg_1, 4) = arg_4 != 0 && mp3dec_decode_frame_2 == 0;
    return arg_1;
}

// Copies decoded samples to the caller, decoding more frames as needed.
int64 read_decoded_mp3_samples(int64 arg_1, uint32 *pointer_1, int64 arg_2) {
    uint32 value_1, value_2, value_3, value_6, value_12, value_16, value_18, value_19, value_21;
    int value_4, value_5, value_17;
    int64 value_7, value_8, value_10, value_11, value_15;
    int16 value_9, value_13, value_14;
    char value_20;
    uint64 buffer_1[2];
    uint64 *pointer_2;

    buffer_1[0] = *(uint64 *)arg_1;
    buffer_1[1] = AT(uint64, arg_1, 8);
    value_1 = 0;
    if (pointer_1[1671] < AT(uint32, arg_1, 36)) {
        pointer_2 = (uint64 *)(pointer_1 + 1668);
        while (1) {
            decode_next_mp3_block(&value_19, buffer_1, pointer_2, pointer_1, arg_1, arg_2);
            value_2 = value_19;
            if (!value_19)
                return 0;
            value_3 = AT(uint16, arg_1, 20);
            if (value_20) {
                memset();
                pointer_1[1672] += value_2;
            } else if (value_21 <= value_3) {
                if (value_21 < value_3) {
                    value_8 = value_19;
                    if ((value_19 & 1) != 0) {
                        value_8 = value_19 - 1LL;
                        value_9 = *(uint16 *)(arg_2 + 2LL * value_19 - 2);
                        value_10 = 2 * (value_19 - 1);
                        *(uint16 *)(arg_2 + 2 * value_10 + 2) = value_9;
                        *(uint16 *)(arg_2 + 2 * value_10) = value_9;
                    }
                    if (value_2 != 1) {
                        value_11 = value_8 - 2;
                        value_12 = 2 * value_8 - 4;
                        do {
                            value_13 = *(uint16 *)(arg_2 + 2LL * (uint32)(value_11 + 1));
                            *(uint16 *)(arg_2 + 2LL * (value_12 + 3)) = value_13;
                            *(uint16 *)(arg_2 + 2LL * (value_12 + 2)) = value_13;
                            value_14 = *(uint16 *)(arg_2 + 2LL * (uint32)value_11);
                            *(uint16 *)(arg_2 + 2LL * (value_12 + 1)) = value_14;
                            *(uint16 *)(arg_2 + 2LL * value_12) = value_14;
                            value_11 -= 2;
                            value_12 -= 4;
                            LOW32(value_8) = value_8 - 2;
                        } while ((uint32)value_8);
                    }
                }
            } else {
                if (value_19 == 1) {
                    value_7 = 0;
                } else {
                    value_15 = value_19 & 0xFFFFFFFE;
                    value_16 = 3;
                    value_7 = 0;
                    do {
                        *(uint16 *)(arg_2 + 2 * value_7) =
                            (*(int16 *)(arg_2 + 2LL * (value_16 - 3)) + *(int16 *)(arg_2 + 2LL * (value_16 - 2))) / 2;
                        *(uint16 *)(arg_2 + 2 * value_7 + 2) =
                            (*(int16 *)(arg_2 + 2LL * (value_16 - 1)) + *(int16 *)(arg_2 + 2LL * value_16)) / 2;
                        value_7 += 2;
                        value_16 += 4;
                    } while (value_15 != value_7);
                }
                if ((value_2 & 1) != 0)
                    *(uint16 *)(arg_2 + 2 * value_7) =
                        (*(int16 *)(arg_2 + 2LL * (uint32)(2 * value_7)) + *(int16 *)(arg_2 + 2LL * (uint32)(2 * value_7) + 2)) / 2;
            }
            value_4 = AT(uint32, arg_1, 32);
            value_5 = pointer_1[1670];
            value_6 = value_2;
            if (value_4 - value_5 < value_2)
                value_6 = AT(uint32, arg_1, 32) - value_5;
            pointer_1[1670] = value_6 + value_5;
            if (value_2 > value_4 - value_5)
                break;
            if (pointer_1[1671] >= AT(uint32, arg_1, 36))
                return 0;
        }
        value_17 = pointer_1[1671];
        value_18 = AT(uint32, arg_1, 36) - value_17;
        value_1 = value_2 - value_6;
        if (value_1 >= value_18)
            value_1 = value_18;
        if (value_4 != value_5) {
            memmove();
            value_17 = pointer_1[1671];
        }
        pointer_1[1671] = value_1 + value_17;
    }
    return value_1;
}

// minimp3: 36-point inverse transform of the layer 3 bands.
double L3_imdct36(int64 arg_1, int64 arg_2, int64 arg_3, int arg_4, double amount_1, double amount_2, double amount_3) {
    int64 value_1, value_2;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_12,
        vector_13, vector_14;
    Vec128 vector_15, vector_16, vector_17, vector_18, vector_19, vector_20, vector_21, vector_22, vector_23, vector_24, vector_25,
        vector_26, vector_27, vector_28;
    Vec128 vector_29, vector_30, vector_31, vector_32, vector_33, vector_34, vector_35, vector_36, vector_37, vector_38, vector_39,
        vector_40, vector_41, vector_42;
    Vec128 vector_43, vector_44, vector_45, vector_46, vector_47, vector_48, vector_49, vector_50, vector_51, vector_52, vector_53,
        vector_54, vector_55, vector_56;
    Vec128 vector_57, vector_58, vector_59, vector_60, vector_61, vector_62;
    int128 wide_1;
    float amount_4, amount_5, amount_6, amount_7, amount_8, amount_9, amount_10, amount_11, amount_12, amount_13, amount_14;

    if (arg_4 > 0) {
        value_1 = 0;
        do {
            vector_1 = (Vec128) * (uint32 *)(arg_1 + 2 * value_1 + 4);
            *((Vec128 *)&value_2 - 5) = vector_1;
            wide_1 = *(uint32 *)(arg_1 + 2 * value_1 + 8);
            *((uint128 *)&value_2 - 6) = wide_1;
            vector_1.m128_f32[0] = vector_1.m128_f32[0] + *(float *)&wide_1;
            vector_2 = (Vec128) * (uint32 *)(arg_1 + 2 * value_1 + 16);
            LOW32(wide_1) = *(uint32 *)(arg_1 + 2 * value_1 + 12);
            vector_3 = vector_2;
            vector_3.m128_f32[0] = vector_2.m128_f32[0] - *(float *)&wide_1;
            *((Vec128 *)&value_2 - 8) = vector_3;
            vector_2.m128_f32[0] = vector_2.m128_f32[0] + *(float *)&wide_1;
            vector_4 = (Vec128) * (uint64 *)(arg_1 + 2 * value_1 + 20);
            vector_5 = (Vec128) * (uint64 *)(arg_1 + 2 * value_1 + 36);
            *((Vec128 *)&value_2 - 4) = vector_5;
            amount_4 = mm_shuffle_ps(vector_5, vector_5, 85).m128_f32[0] + vector_5.m128_f32[0];
            vector_6 = (Vec128) * (uint32 *)(arg_1 + 2 * value_1 + 52);
            amount_5 = *(float *)(arg_1 + 2 * value_1 + 56);
            vector_7 = vector_6;
            vector_6.m128_f32[0] = vector_6.m128_f32[0] + amount_5;
            amount_6 = vector_1.m128_f32[0] + amount_4;
            vector_8 = vector_1;
            vector_1.m128_f32[0] = vector_1.m128_f32[0] - amount_4;
            amount_7 = amount_4 - vector_6.m128_f32[0];
            vector_9 = mm_shuffle_ps(mm_movelh_ps(vector_8, vector_4), vector_4, 226);
            vector_1.m128_f32[0] = vector_1.m128_f32[0] - vector_6.m128_f32[0];
            vector_10 = mm_shuffle_ps(mm_shuffle_ps(vector_6, vector_4, 212), vector_4, 82);
            vector_4.m128_f32[0] = vector_4.m128_f32[0] - mm_shuffle_ps(vector_4, vector_4, 85).m128_f32[0];
            *((Vec128 *)&value_2 - 1) = vector_4;
            vector_11 = (Vec128) * (uint64 *)(arg_1 + 2 * value_1 + 44);
            *((Vec128 *)&value_2 - 3) = vector_11;
            vector_12 = mm_shuffle_ps(vector_11, vector_11, 85);
            vector_13 = vector_12;
            vector_13.m128_f32[0] = vector_12.m128_f32[0] + vector_11.m128_f32[0];
            vector_7.m128_f32[0] = vector_7.m128_f32[0] - amount_5;
            *((Vec128 *)&value_2 - 2) = vector_7;
            vector_14 = mm_xor_ps(vector_13, (Vec128)block_16c1e0);
            amount_8 = *(float *)(arg_1 + 2 * value_1);
            vector_14.m128_f32[0] = (float)(vector_14.m128_f32[0] * *(float *)&int_16c700) - amount_8;
            vector_13.m128_f32[0] = (float)(vector_12.m128_f32[0] + vector_11.m128_f32[0]) - amount_8;
            vector_15 = (Vec128) * (uint64 *)(arg_1 + 2 * value_1 + 28);
            vector_16 = mm_sub_ps(mm_shuffle_ps(vector_15, vector_15, 85), vector_15);
            vector_17 = (Vec128) * (uint32 *)(arg_1 + 2 * value_1 + 60);
            amount_9 = *(float *)(arg_1 + 2 * value_1 + 64) - vector_17.m128_f32[0];
            vector_18 =
                mm_add_ps(mm_shuffle_ps(mm_movelh_ps(vector_17, vector_15), vector_15, 226),
                          mm_shuffle_ps(mm_shuffle_ps((Vec128) * (uint32 *)(arg_1 + 2 * value_1 + 64), vector_15, 212), vector_15, 82));
            vector_6.m128_f32[0] = mm_shuffle_ps(vector_18, vector_18, 85).m128_f32[0];
            vector_19 = vector_2;
            vector_2.m128_f32[0] = vector_2.m128_f32[0] - vector_6.m128_f32[0];
            vector_6.m128_f32[0] = vector_6.m128_f32[0] - vector_18.m128_f32[0];
            vector_2.m128_f32[0] = vector_2.m128_f32[0] - vector_18.m128_f32[0];
            vector_20 = mm_sub_ps(mm_xor_ps(vector_18, (Vec128)block_16c1e0), mm_shuffle_ps(vector_19, vector_19, 0));
            vector_19.m128_f32[0] = vector_2.m128_f32[0] * *(float *)&int_16c700;
            vector_2.m128_f32[0] = vector_2.m128_f32[0] + vector_13.m128_f32[0];
            vector_21 = vector_13;
            vector_21.m128_f32[0] = vector_13.m128_f32[0] - vector_19.m128_f32[0];
            vector_22 = mm_mul_ps(vector_20, (Vec128)mp3_block_16b410);
            vector_13.m128_f32[0] = mm_shuffle_ps(vector_22, vector_22, 85).m128_f32[0];
            vector_23 = vector_14;
            vector_23.m128_f32[0] = vector_14.m128_f32[0] - vector_22.m128_f32[0];
            vector_22.m128_f32[0] = vector_22.m128_f32[0] + vector_14.m128_f32[0];
            vector_24 = vector_22;
            vector_23.m128_f32[0] = vector_23.m128_f32[0] + vector_13.m128_f32[0];
            vector_6.m128_f32[0] = vector_6.m128_f32[0] * *(float *)&mp3_int_16c774;
            vector_14.m128_f32[0] = (float)(vector_14.m128_f32[0] - vector_13.m128_f32[0]) + vector_6.m128_f32[0];
            vector_24.m128_f32[0] = vector_22.m128_f32[0] - vector_6.m128_f32[0];
            *((Vec128 *)&value_2 - 7) = vector_24;
            amount_10 = amount_6 * *(float *)&mp3_int_16c59c;
            amount_11 = amount_7 * *(float *)&mp3_int_16c778;
            vector_25 = mm_mul_ps(mm_add_ps(vector_10, vector_9), (Vec128)mp3_block_16b180);
            vector_9.m128_f32[0] = (float)(amount_11 - vector_25.m128_f32[0]) - amount_10;
            vector_6.m128_f32[0] = mm_shuffle_ps(vector_25, vector_25, 85).m128_f32[0];
            amount_12 = (float)(amount_10 - vector_25.m128_f32[0]) - vector_6.m128_f32[0];
            vector_25.m128_f32[0] = (float)(vector_25.m128_f32[0] + amount_11) - vector_6.m128_f32[0];
            vector_1.m128_f32[0] = vector_1.m128_f32[0] * *(float *)&mp3_int_16c56c;
            vector_26 = vector_24;
            vector_26.m128_f32[0] = vector_24.m128_f32[0] - vector_9.m128_f32[0];
            vector_27 = vector_21;
            vector_27.m128_f32[0] = vector_21.m128_f32[0] + vector_1.m128_f32[0];
            vector_28 = mm_unpacklo_ps(vector_26, vector_27);
            vector_29 = vector_23;
            vector_29.m128_f32[0] = vector_23.m128_f32[0] - vector_25.m128_f32[0];
            vector_30 = vector_14;
            vector_30.m128_f32[0] = vector_14.m128_f32[0] + amount_12;
            vector_31 = mm_movelh_ps(vector_28, mm_unpacklo_ps(vector_29, vector_30));
            vector_14.m128_f32[0] = vector_14.m128_f32[0] - amount_12;
            vector_25.m128_f32[0] = vector_25.m128_f32[0] + vector_23.m128_f32[0];
            vector_21.m128_f32[0] = vector_21.m128_f32[0] - vector_1.m128_f32[0];
            vector_32 = (Vec128) * (uint32 *)(arg_1 + 2 * value_1 + 68);
            vector_33 = mm_movelh_ps(mm_unpacklo_ps(vector_2, vector_14), mm_unpacklo_ps(vector_25, vector_21));
            vector_34 = *((Vec128 *)&value_2 - 1);
            vector_34.m128_f32[0] = (float)(vector_34.m128_f32[0] * *(float *)&int_16c700) + vector_32.m128_f32[0];
            vector_32.m128_f32[0] = vector_32.m128_f32[0] - AS_FLOAT(*((uint128 *)&value_2 - 1));
            vector_35 = mm_sub_ps(
                mm_shuffle_ps(mm_movelh_ps(*((Vec128 *)&value_2 - 5), *((Vec128 *)&value_2 - 4)), *((Vec128 *)&value_2 - 4), 226),
                mm_shuffle_ps(mm_shuffle_ps(*((Vec128 *)&value_2 - 6), *((Vec128 *)&value_2 - 4), 212), *((Vec128 *)&value_2 - 4), 82));
            vector_36 = mm_shuffle_ps(vector_35, vector_35, 85);
            vector_23.m128_f32[0] = vector_35.m128_f32[0] - vector_36.m128_f32[0];
            vector_37 = *((Vec128 *)&value_2 - 2);
            vector_36.m128_f32[0] = vector_36.m128_f32[0] - vector_37.m128_f32[0];
            vector_38 = mm_mul_ps(mm_add_ps(mm_shuffle_ps(vector_37, vector_37, 0), vector_35), (Vec128)mp3_block_16b410);
            vector_23.m128_f32[0] = vector_23.m128_f32[0] * *(float *)&mp3_int_16c774;
            vector_36.m128_f32[0] = vector_36.m128_f32[0] + vector_35.m128_f32[0];
            vector_24.m128_f32[0] = vector_36.m128_f32[0] * *(float *)&int_16c700;
            vector_36.m128_f32[0] = vector_36.m128_f32[0] + vector_32.m128_f32[0];
            vector_39 = vector_32;
            vector_39.m128_f32[0] = vector_32.m128_f32[0] - vector_24.m128_f32[0];
            vector_1.m128_f32[0] = mm_shuffle_ps(vector_38, vector_38, 85).m128_f32[0];
            vector_40 = vector_34;
            vector_41 = vector_34;
            vector_41.m128_f32[0] = (float)(vector_34.m128_f32[0] - vector_1.m128_f32[0]) + vector_23.m128_f32[0];
            vector_40.m128_f32[0] = (float)(vector_34.m128_f32[0] - vector_38.m128_f32[0]) + vector_1.m128_f32[0];
            vector_38.m128_f32[0] = (float)(vector_38.m128_f32[0] + vector_34.m128_f32[0]) - vector_23.m128_f32[0];
            vector_23.m128_f32[0] = (float)(amount_9 + vector_16.m128_f32[0]) * *(float *)&mp3_int_16c59c;
            vector_42 = *((Vec128 *)&value_2 - 8);
            vector_1.m128_f32[0] = amount_9 + vector_42.m128_f32[0];
            amount_13 = (float)(amount_9 - vector_16.m128_f32[0]) - vector_42.m128_f32[0];
            vector_43 =
                mm_mul_ps(mm_sub_ps(mm_unpacklo_ps(vector_12, vector_16),
                                    mm_shuffle_ps(mm_movelh_ps(vector_42, *((Vec128 *)&value_2 - 3)), *((Vec128 *)&value_2 - 3), 226)),
                          (Vec128)mp3_block_16b930);
            vector_44 = mm_shuffle_ps(vector_43, vector_43, 85);
            vector_42.m128_f32[0] = (float)(vector_44.m128_f32[0] - vector_43.m128_f32[0]) - vector_23.m128_f32[0];
            vector_1.m128_f32[0] = vector_1.m128_f32[0] * *(float *)&mp3_int_16c91c;
            amount_14 = amount_13 * *(float *)&mp3_int_16c56c;
            vector_23.m128_f32[0] = (float)(vector_23.m128_f32[0] - vector_43.m128_f32[0]) - vector_1.m128_f32[0];
            vector_44.m128_f32[0] = (float)(vector_44.m128_f32[0] + vector_43.m128_f32[0]) - vector_1.m128_f32[0];
            vector_45 = vector_41;
            vector_45.m128_f32[0] = vector_41.m128_f32[0] + vector_23.m128_f32[0];
            vector_41.m128_f32[0] = vector_41.m128_f32[0] - vector_23.m128_f32[0];
            vector_46 = vector_40;
            vector_46.m128_f32[0] = vector_40.m128_f32[0] - vector_44.m128_f32[0];
            vector_44.m128_f32[0] = vector_44.m128_f32[0] + vector_40.m128_f32[0];
            vector_47 = vector_39;
            vector_47.m128_f32[0] = vector_39.m128_f32[0] + amount_14;
            vector_39.m128_f32[0] = vector_39.m128_f32[0] - amount_14;
            vector_48 = vector_38;
            vector_48.m128_f32[0] = vector_38.m128_f32[0] - vector_42.m128_f32[0];
            vector_49 = mm_movelh_ps(mm_unpacklo_ps(vector_48, mm_xor_ps(vector_47, (Vec128)block_16c1e0)),
                                     mm_unpacklo_ps(vector_46, mm_xor_ps(vector_45, (Vec128)block_16c1e0)));
            vector_50 = mm_movelh_ps(mm_unpacklo_ps(vector_36, mm_xor_ps(vector_41, (Vec128)block_16c1e0)),
                                     mm_unpacklo_ps(vector_44, mm_xor_ps(vector_39, (Vec128)block_16c1e0)));
            vector_51 = AT(Vec128, arg_2, value_1);
            vector_52 = mm_add_ps(mm_mul_ps(vector_49, (Vec128)mp3_block_16b1f0), mm_mul_ps(vector_31, (Vec128)mp3_block_16bd30));
            vector_53 = *(Vec128 *)arg_3;
            vector_54 = mm_sub_ps(mm_mul_ps(vector_31, (Vec128)mp3_block_16b1f0), mm_mul_ps(vector_49, (Vec128)mp3_block_16bd30));
            vector_55 = AT(Vec128, arg_3, 36);
            AT(Vec128, arg_2, value_1) = vector_54;
            *(Vec128 *)(arg_1 + 2 * value_1) = mm_sub_ps(mm_mul_ps(vector_51, vector_53), mm_mul_ps(vector_52, vector_55));
            vector_56 = mm_add_ps(mm_mul_ps(vector_51, vector_55), mm_mul_ps(vector_53, vector_52));
            *(Vec128 *)(arg_1 + 2 * value_1 + 56) = mm_shuffle_ps(vector_56, vector_56, 27);
            vector_57 = *(Vec128 *)(arg_2 + value_1 + 16);
            vector_58 = mm_add_ps(mm_mul_ps(vector_50, (Vec128)mp3_block_16b9c0), mm_mul_ps(vector_33, (Vec128)mp3_block_16b7b0));
            vector_59 = AT(Vec128, arg_3, 16);
            vector_60 = mm_sub_ps(mm_mul_ps(vector_33, (Vec128)mp3_block_16b9c0), mm_mul_ps(vector_50, (Vec128)mp3_block_16b7b0));
            vector_61 = AT(Vec128, arg_3, 52);
            *(Vec128 *)(arg_2 + value_1 + 16) = vector_60;
            *(Vec128 *)(arg_1 + 2 * value_1 + 16) = mm_sub_ps(mm_mul_ps(vector_57, vector_59), mm_mul_ps(vector_58, vector_61));
            vector_62 = mm_add_ps(mm_mul_ps(vector_57, vector_61), mm_mul_ps(vector_59, vector_58));
            *(Vec128 *)(arg_1 + 2 * value_1 + 40) = mm_shuffle_ps(vector_62, vector_62, 27);
            vector_42.m128_f32[0] = vector_42.m128_f32[0] + vector_38.m128_f32[0];
            vector_9.m128_f32[0] = vector_9.m128_f32[0] + *((float *)&value_2 - 28);
            vector_61.m128_f32[0] =
                (float)(vector_9.m128_f32[0] * *(float *)&mp3_int_16c77c) + (float)(vector_42.m128_f32[0] * *(float *)&mp3_int_16c63c);
            *(uint64 *)&amount_1 = *(uint32 *)(arg_2 + value_1 + 32);
            *(float *)(arg_2 + value_1 + 32) =
                (float)(vector_9.m128_f32[0] * *(float *)&mp3_int_16c63c) + (float)(vector_42.m128_f32[0] * *(float *)&mp3_int_16c980);
            *(float *)(arg_1 + 2 * value_1 + 32) =
                (float)(AT(float, arg_3, 32) * *(float *)&amount_1) - (float)(AT(float, arg_3, 68) * vector_61.m128_f32[0]);
            *(float *)&amount_1 =
                (float)(*(float *)&amount_1 * AT(float, arg_3, 68)) + (float)(vector_61.m128_f32[0] * AT(float, arg_3, 32));
            *(uint32 *)(arg_1 + 2 * value_1 + 36) = LOW32(amount_1);
            value_1 += 36;
            --arg_4;
        } while (arg_4);
    }
    return amount_1;
}

// Probably: minimp3 synthesis of one sample with clipping to 16 bits.
int16 mp3d_synth_scale_sample(int16 *pointer_1, int arg_1, float *pointer_2, double amount_1) {
    float amount_2, amount_3;
    int16 result, value_1;

    amount_2 =
        (float)(pointer_2[448] * *(float *)&mp3_int_16c5d8) +
        (float)((float)((float)(pointer_2[512] - pointer_2[384]) * *(float *)&mp3_int_16c5d4) +
                (float)((float)((float)(pointer_2[320] + pointer_2[576]) * *(float *)&mp3_int_16c9e4) +
                        (float)((float)((float)(pointer_2[640] - pointer_2[256]) * *(float *)&mp3_int_16c6b8) +
                                (float)((float)((float)(pointer_2[192] + pointer_2[704]) * *(float *)&mp3_int_16c618) +
                                        (float)((float)((float)(pointer_2[768] - pointer_2[128]) * *(float *)&mp3_int_16ca1c) +
                                                (float)((float)((float)(pointer_2[64] + pointer_2[832]) * *(float *)&mp3_int_16c8d0) +
                                                        (float)((float)(pointer_2[896] - *pointer_2) * *(float *)&mp3_int_16c8cc)))))));
    result = 0x7FFF;
    value_1 = 0x7FFF;
    if (amount_2 < *(float *)&mp3_int_16c5a0) {
        value_1 = 0x8000;
        if (*(float *)&mp3_int_16c6bc < amount_2)
            value_1 = (int)(float)(amount_2 + *(float *)&int_16c700) + ((int16)(int)(float)(amount_2 + *(float *)&int_16c700) >> 15);
    }
    *pointer_1 = value_1;
    amount_3 = (float)(pointer_2[2] * *(float *)&int_16c660) +
               (float)((float)(pointer_2[130] * *(float *)&mp3_int_16ca28) +
                       (float)((float)(pointer_2[258] * *(float *)&mp3_int_16ca24) +
                               (float)((float)(pointer_2[386] * *(float *)&mp3_int_16c5fc) +
                                       (float)((float)(pointer_2[514] * *(float *)&mp3_int_16ca20) +
                                               (float)((float)(pointer_2[642] * *(float *)&mp3_int_16c9e8) +
                                                       (float)((float)(pointer_2[770] * *(float *)&mp3_int_16c780) +
                                                               (float)(pointer_2[898] * *(float *)&mp3_int_16c848)))))));
    if (amount_3 < *(float *)&mp3_int_16c5a0) {
        result = 0x8000;
        if (*(float *)&mp3_int_16c6bc < amount_3)
            result = (int)(float)(amount_3 + *(float *)&int_16c700) + ((int16)(int)(float)(amount_3 + *(float *)&int_16c700) >> 15);
    }
    pointer_1[16 * arg_1] = result;
    return result;
}

// Decodes MP3 data into blocks and submits them to a voice.
char stream_mp3_to_voice(int64 arg_1) {
    int64 value_1, value_2, value_4, value_7, value_8, value_9, value_10, value_11, value_12, value_13;
    int decoded_mp3_samples, value_14;
    uint32 value_3, value_6;
    int8 value_5;
    Vec128 vector_1;
    int128 wide_1, wide_2;
    Vec128 *pointer_1;
    uint32 buffer_1[6];

    value_1 = arg_1;
    pointer_1 = *(Vec128 **)(arg_1 + 16);
    value_13 = AT(uint64, arg_1, 8);
    value_14 = AT(uint16, value_13, 124);
    while (pop_finished_mixer_buffer(AT(uint32, arg_1, 4), &value_9))
        ;
    value_11 = 9LL * (uint32)(value_14 << 8);
    LOW8(decoded_mp3_samples) = value_13;
    value_2 = value_13 + 152;
    value_3 = 0;
    value_12 = arg_1;
    do {
        if (pointer_1[419].m128i_i8[8])
            break;
        LOW8(decoded_mp3_samples) = get_mixer_channel_state(AT(uint32, value_1, 4), buffer_1);
        if (!(uint8)decoded_mp3_samples)
            break;
        LOW8(decoded_mp3_samples) = buffer_1[0];
        if (buffer_1[0] >= pointer_1[418].m128i_i32[2])
            break;
        value_4 = pointer_1[420].m128i_i64[0] + 2 * value_11 * pointer_1[418].m128i_u32[3];
        LOW8(decoded_mp3_samples) = pointer_1[419].m128i_i32[1] < 2u;
        if (pointer_1[419].m128i_i32[1] >= 2u) {
        LABEL_20:
            value_1 = value_12;
            if ((uint8)decoded_mp3_samples && !pointer_1[419].m128i_i8[8])
                return decoded_mp3_samples;
        } else {
            value_5 = pointer_1[419].m128i_i8[8];
            value_6 = value_3;
            while (!value_5) {
                decoded_mp3_samples =
                    read_decoded_mp3_samples(value_2, pointer_1, value_4 + 2LL * (uint32)(value_14 * pointer_1[419].m128i_i32[0]));
                if (!decoded_mp3_samples) {
                    value_7 = pointer_1[418].m128i_u32[0];
                    if (pointer_1[418].m128i_i32[0] && !AT(uint8, value_13, 200)) {
                        value_8 = value_13;
                        AT(uint8, value_13, 200) = 1;
                        write_log_line_cc1cc("sound %s: broken MP3, %u ms cannot be read and stay silent", (const char *)value_8,
                                             1000 * value_7 / (uint64)AT(uint32, value_8, 120));
                    }
                    decoded_mp3_samples = 0;
                    if (AT(uint8, value_12, 49) && pointer_1[417].m128i_i32[3]) {
                        memset();
                        decoded_mp3_samples =
                            read_decoded_mp3_samples(value_2, pointer_1, value_4 + 2LL * (uint32)(value_14 * pointer_1[419].m128i_i32[0]));
                    }
                }
                pointer_1[419].m128i_i8[8] = decoded_mp3_samples == 0;
                value_5 = decoded_mp3_samples == 0;
                vector_1 = mm_add_epi32(mm_insert_epi32(mm_load_si128((const Vec128 *)&block_16b7d0), decoded_mp3_samples, 0),
                                        mm_loadl_epi64(pointer_1 + 419));
                pointer_1[419].m128i_i64[0] = vector_1.m128i_i64[0];
                value_3 = value_6 + 1;
                LOW8(decoded_mp3_samples) = (uint32)mm_extract_epi32(vector_1, 1) < 2;
                if ((uint8)decoded_mp3_samples) {
                    if (value_6++ < 5)
                        continue;
                }
                goto LABEL_20;
            }
            value_3 = value_6;
            value_1 = value_12;
        }
        wide_2 = 0;
        wide_1 = 0;
        value_10 = 0;
        value_9 = value_4;
        decoded_mp3_samples = pointer_1[419].m128i_i32[0];
        DWORD1(wide_1) = decoded_mp3_samples;
        if (decoded_mp3_samples) {
            queue_mixer_buffer(AT(uint32, value_1, 4), (int128 *)&value_9);
            decoded_mp3_samples = (uint32)(pointer_1[418].m128i_i32[3] + 1) / pointer_1[418].m128i_i32[2];
            pointer_1[418].m128i_i32[3] = (uint32)(pointer_1[418].m128i_i32[3] + 1) % pointer_1[418].m128i_i32[2];
        }
        pointer_1[419].m128i_i64[0] = 0;
    } while (value_3 < 6);
    return decoded_mp3_samples;
}
